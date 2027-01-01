import AppKit
import AVFoundation

struct Reply:Decodable {let status:String; let text:String?; let bold:[String]?;let word:String?}
let script=try! String(contentsOf:resource("reader.js"),encoding:.utf8)
    .replacingOccurrences(of:"\\",with:"\\\\").replacingOccurrences(of:"\"",with:"\\\"")
func bridge(_ action:String,_ session:String,_ center:Bool)->NSAppleScript? {
    let js=script+"('\(action)','\(session)',\(center))"
    return NSAppleScript(source:"tell application id \"com.google.Chrome\"\nif (count of windows) is 0 then return \"{}\"\nreturn execute active tab of front window javascript \"\(js)\"\nend tell")
}
let rateChoices=["0.75×","0.9×","0.95×","1×","1.1×","1.25×"]
func restoredRate(_ value:String?)->String {
    guard let value=value else {return "1×"}
    if rateChoices.contains(value){return value}
    if ["1.5×","1.75×","2×"].contains(value){return "1.25×"}
    return "1×"
}
let words=Words()
if CommandLine.arguments.contains("--test"){
    for (q,c,w) in [("deadlock","컴공","교착"),("분산","머신러닝","variance"),("inflation","상식","인플레이션"),("beautiful","영어 공부","아름"),("사과","전체","apple"),("apple","영어 공부","사과")]{
        precondition(words.search(q,c).contains{$0.0.contains(w)},q)
    }
    precondition(words.spoken("pwd 실행","컴공",false).contains("더블유"))
    print("Dictionary and pronunciation tests passed")
    exit(0)
}

class Panel:NSPanel { override var canBecomeKey:Bool {true} }
class App:NSObject, NSApplicationDelegate, AVSpeechSynthesizerDelegate {
    let speech=AVSpeechSynthesizer()
    let tray=NSStatusBar.system.statusItem(withLength:NSStatusItem.variableLength)
    static func panel()->Panel {
        Panel(contentRect:NSRect(x:0,y:0,width:100,height:100),styleMask:[.titled,.nonactivatingPanel,.fullSizeContentView],backing:.buffered,defer:false)
    }
    let bar=App.panel(), book=App.panel(), settings=App.panel()
    let mode=NSPopUpButton(), category=NSPopUpButton(), rate=NSPopUpButton()
    let ko=NSPopUpButton(), en=NSPopUpButton()
    let volume=NSSlider(value:0.9,minValue:0,maxValue:1,target:nil,action:nil)
    let query=NSSearchField(), display=NSTextView()
    let hint=NSTextField(labelWithString:"글을 복사해 듣거나 Chrome에서 읽기를 시작하세요.")
    let center=NSButton(checkboxWithTitle:"읽는 문단을 화면 가운데로",target:nil,action:nil)
    let repeatEnglish=NSButton(checkboxWithTitle:"영어 공부 모드에서 두 번 읽기",target:nil,action:nil)
    let background=NSButton(checkboxWithTitle:"다음 실행 때 메뉴 막대에만 표시",target:nil,action:nil)
    lazy var play=button("▶  읽기 시작",#selector(toggle))
    lazy var pause=button("일시정지",#selector(pauseRead))
    let prefs=UserDefaults.standard
    var copied=false
    var running=false, waiting=false, paused=false, busy=false
    var current:AVSpeechUtterance?, queue=[AVSpeechUtterance]()
    var id=UUID().uuidString, pronunciation="", lastCheck=Date.distantPast
    var langVoices=[[AVSpeechSynthesisVoice]]()
    var selected:String {mode.titleOfSelectedItem ?? "일반"}
    func button(_ title:String,_ action:Selector)->NSButton {
        let b=NSButton(title:title,target:self,action:action)
        b.bezelStyle = .rounded
        return b
    }
    func place(_ view:NSView,_ panel:Panel,_ x:CGFloat,_ y:CGFloat,_ width:CGFloat,_ height:CGFloat=30){
        view.frame=NSRect(x:x,y:y,width:width,height:height)
        panel.contentView!.addSubview(view)
    }
    func setup(_ panel:Panel,_ w:CGFloat,_ h:CGFloat,_ title:String){
        panel.styleMask=[.titled,.nonactivatingPanel,.fullSizeContentView]
        panel.titleVisibility = .hidden
        panel.titlebarAppearsTransparent=true
        panel.title=title
        panel.isFloatingPanel=true
        panel.level = .floating
        panel.isMovableByWindowBackground=true
        panel.hidesOnDeactivate=false
        panel.isReleasedWhenClosed=false
        panel.collectionBehavior=[.canJoinAllSpaces,.fullScreenAuxiliary]
        panel.appearance=NSAppearance(named:.darkAqua)
        panel.backgroundColor=NSColor(srgbRed:0.055,green:0.17,blue:0.15,alpha:1)
        panel.setContentSize(NSSize(width:w,height:h))
        panel.center()
    }
    func label(_ text:String)->NSTextField{
        let l=NSTextField(labelWithString:text)
        l.textColor=NSColor(srgbRed:0.78,green:1,blue:0.55,alpha:1)
        l.font = .boldSystemFont(ofSize:15)
        return l
    }
    func applicationDidFinishLaunching(_ notification:Notification){
        speech.delegate=self
        tray.button?.title="🌱 새잎"
        let menu=NSMenu()
        for (title,action) in [("상단 바 열기",#selector(show)),("읽기 시작 / 정지",#selector(toggle)),("사전",#selector(openBook)),("음성 및 설정",#selector(options)),("Chrome 연결 안내",#selector(help)),("새잎 종료",#selector(quit))] {
            menu.addItem(withTitle:title,action:action,keyEquivalent:"").target=self
        }
        tray.menu=menu
        setup(bar,674,84,"새잎")
        if let f=NSScreen.main?.visibleFrame {bar.setFrameTopLeftPoint(NSPoint(x:f.midX-337,y:f.maxY-10))}
        place(label("새잎"),bar,17,45,44,22)
        play.contentTintColor = .systemGreen
        place(play,bar,59,40,112);place(pause,bar,174,40,86)
        mode.addItems(withTitles:["일반","컴공","영어 공부","머신러닝"])
        rate.addItems(withTitles:rateChoices)
        rate.selectItem(withTitle:"1×")
        place(mode,bar,265,40,110);place(rate,bar,380,40,78)
        place(button("사전",#selector(openBook)),bar,463,40,64)
        place(button("음성 설정",#selector(options)),bar,531,40,90)
        place(button("−",#selector(hide)),bar,626,40,34)
        hint.lineBreakMode = .byTruncatingTail
        hint.textColor = .white
        place(hint,bar,18,10,373,20)
        place(button("복사한 글 듣기",#selector(pasteRead)),bar,395,5,151)
        place(button("연결 방법",#selector(help)),bar,553,5,106)
        setup(book,444,374,"새잎 사전")
        place(label("새잎 사전"),book,18,334,100,23)
        place(button("닫기",#selector(closeBook)),book,359,330,70)
        category.addItems(withTitles:["전체","영어 공부","컴공","머신러닝","상식"])
        category.target=self;category.action = #selector(search)
        place(category,book,14,291,112)
        query.placeholderString="단어 입력 후 Return 또는 Chrome에서 선택"
        query.target=self;query.action = #selector(search)
        place(query,book,132,292,297,26)
        let scroll=NSScrollView()
        scroll.hasVerticalScroller=true
        display.isEditable=false
        display.isVerticallyResizable=true
        display.textContainerInset=NSSize(width:10,height:10)
        display.font = .systemFont(ofSize:15)
        display.textColor = .white
        display.backgroundColor = NSColor(white:0.15,alpha:1)
        place(scroll,book,16,58,412,222)
        display.frame=scroll.bounds;display.autoresizingMask=[.width]
        display.textContainer?.widthTracksTextView=true
        scroll.documentView=display
        place(button("▶ 영어 발음",#selector(pronounce)),book,14,14,112)
        place(button("▶ 풀이 듣기",#selector(explain)),book,132,14,112)
        place(button("멈춤",#selector(stopAudio)),book,353,14,76)
        setup(settings,396,342,"새잎 설정")
        place(label("음성 및 설정"),settings,20,301,200,24)
        place(button("닫기",#selector(closeOptions)),settings,312,298,68)
        for (i,pop) in [ko,en].enumerated(){
            let prefix=i==0 ? "ko" : "en"
            let voices=AVSpeechSynthesisVoice.speechVoices().filter{$0.language.hasPrefix(prefix)}.sorted{$0.quality.rawValue > $1.quality.rawValue}
            langVoices.append(voices)
            pop.addItem(withTitle:"시스템 기본")
            for v in voices { pop.menu?.addItem(withTitle:v.name+" · "+v.language,action:nil,keyEquivalent:"") }
            let y=CGFloat(252-i*40)
            place(NSTextField(labelWithString:i==0 ? "한국어" : "영어"),settings,22,y+5,62,20)
            place(pop,settings,91,y,286)
            if let index=voices.firstIndex(where:{$0.identifier==prefs.string(forKey:prefix)}) {pop.selectItem(at:index+1)}
        }
        place(NSTextField(labelWithString:"음량"),settings,22,180,60,22)
        place(volume,settings,90,178,282,24)
        place(center,settings,20,142,350)
        place(repeatEnglish,settings,20,110,350)
        place(background,settings,20,78,350)
        place(button("▶ 미리 듣기",#selector(preview)),settings,16,23,130)
        place(button("사용 방법",#selector(help)),settings,265,23,110)
        center.state=prefs.object(forKey:"center") as? Bool == false ? .off : .on
        background.state=prefs.bool(forKey:"bg") ? .on : .off
        repeatEnglish.state=prefs.bool(forKey:"repeat") ? .on : .off
        if let v=prefs.object(forKey:"volume") as? Double {volume.doubleValue=v}
        mode.selectItem(withTitle:prefs.string(forKey:"mode") ?? "일반")
        rate.selectItem(withTitle:restoredRate(prefs.string(forKey:"rate")))
        for control:NSControl in [mode,rate,volume,ko,en,background,repeatEnglish,center]{control.target=self;control.action = #selector(save)}
        if background.state != .on {show()}
        if CommandLine.arguments.contains("--ui-test"){
            precondition(rate.itemTitles == ["0.75×","0.9×","0.95×","1×","1.1×","1.25×"])
            for value in ["1.5×","1.75×","2×"] {
                rate.selectItem(withTitle:restoredRate(value))
                precondition(rate.titleOfSelectedItem=="1.25×")
            }
            precondition(restoredRate(nil)=="1×" && rateChoices.allSatisfy{restoredRate($0)==$0})
            print("Six speed choices and legacy speed migration passed")
            copied=true;running=true;poll();precondition(running && copied)
            stop();precondition(!running && !copied)
            openBook();query.stringValue="inflation";category.selectItem(withTitle:"상식");search()
            precondition(display.string.contains("인플레이션"))
            running=true;waiting=true
            let session=id
            liveLookup("GDP")
            precondition(display.string.contains("국내 총생산") && running && waiting && id==session)
            closeBook()
            precondition(running && waiting && id==session)
            mode.selectItem(withTitle:"컴공")
            liveLookup("deadlock")
            precondition(book.isVisible && display.string.contains("교착") && running && waiting && id==session)
            closeBook();running=false;waiting=false
            print("Live word pull, category and playback continuity passed")
            options();closeOptions()
            var compileError:NSDictionary?
            guard bridge("read",id,true)?.compileAndReturnError(&compileError)==true else {fatalError("AppleScript compilation failed. \(String(describing:compileError))")}
            print("Floating bar, dictionary, settings smoke test passed")
            exit(0)
        }
        Timer.scheduledTimer(withTimeInterval:0.34,repeats:true){[weak self] _ in self?.poll()}
    }

    @objc func save(){
        for (i,pop) in [ko,en].enumerated(){
            let j=pop.indexOfSelectedItem-1
            prefs.set(j>=0 ? langVoices[i][j].identifier : nil,forKey:i==0 ? "ko":"en")
        }
        prefs.set(mode.titleOfSelectedItem,forKey:"mode")
        prefs.set(rate.titleOfSelectedItem,forKey:"rate")
        prefs.set(volume.doubleValue,forKey:"volume")
        prefs.set(center.state == .on,forKey:"center")
        prefs.set(background.state == .on,forKey:"bg")
        prefs.set(repeatEnglish.state == .on,forKey:"repeat")
    }
    @objc func show(){bar.orderFrontRegardless()}
    @objc func hide(){bar.orderOut(nil);settings.orderOut(nil);if book.isVisible {closeBook()}}
    @objc func options(){settings.makeKeyAndOrderFront(nil)}
    @objc func closeOptions(){settings.orderOut(nil)}
    func liveLookup(_ term:String){
        if !book.isVisible {
            category.selectItem(withTitle:selected=="일반" ? "전체" : selected)
            if let f=NSScreen.main?.visibleFrame {book.setFrameTopLeftPoint(NSPoint(x:f.maxX-460,y:f.maxY-110))}
            book.orderFrontRegardless()
        }
        query.stringValue=term
        search()
    }
    @objc func openBook(){
        if running && !copied {liveLookup("");return}
        stop()
        category.selectItem(withTitle:selected=="일반" ? "전체" : selected)
        display.string="Chrome에서 단어를 선택하거나 위 검색창에 직접 입력하세요.\n\n상식 사전은 왼쪽 목록에서 상식을 고르세요."
        query.stringValue=""
        pronunciation=""
        book.makeKeyAndOrderFront(nil);book.makeFirstResponder(query)
        if let f=NSScreen.main?.visibleFrame {book.setFrameTopLeftPoint(NSPoint(x:f.maxX-460,y:f.maxY-110))}
    }
    @objc func closeBook(){book.orderOut(nil);if !running {silence();id=UUID().uuidString}}
    @objc func quit(){stop();NSApp.terminate(nil)}
    @objc func help(){
        let alert=NSAlert()
        alert.messageText="Chrome에서 새잎 연결하기"
        alert.informativeText="1. Chrome에서 일반 웹페이지를 여세요.\n2. 보기 → 개발자 → Apple 이벤트의 자바스크립트 허용을 켜세요. 이 설정은 다른 자동화 앱에도 적용됩니다.\n3. 읽기 시작을 누르고 새잎의 Chrome 제어 요청을 허용한 뒤 첫 단어를 드래그하세요.\n\n읽는 중에는 단어를 더블클릭한 뒤 선택한 글자를 다시 눌러 왼쪽으로 당기세요. 읽기를 멈춘 뒤에는 사전을 열고 단어를 선택하세요. 직접 입력은 Chrome 권한 없이도 됩니다.\n\n막대를 숨긴 뒤에는 메뉴 막대의 🌱 새잎을 누르세요."
        NSApp.activate(ignoringOtherApps:true)
        alert.runModal()
    }
    @objc func search(){
        let results=words.search(query.stringValue,category.titleOfSelectedItem ?? "전체")
        display.string=results.isEmpty ? "찾은 항목이 없어요. 전체에서 기본형으로 검색해 보세요." : results.prefix(15).map{$0.0}.joined(separator:"\n\n")
        pronunciation=results.first?.1 ?? String(query.stringValue.prefix(100))
        display.scrollRangeToVisible(NSRange(location:0,length:0))
    }
    @objc func pronounce(){single(pronunciation,true)}
    @objc func explain(){single(String(display.string.components(separatedBy:"\n\n")[0].prefix(600)),false)}
    @objc func preview(){stop();add("안녕하세요. 새잎과 함께 읽어 볼까요?",false,false);add("Let's read together.",true,false);advance()}
    func single(_ s:String,_ english:Bool){if running {stop()}else{silence()};if !s.isEmpty{add(s,english,false);advance()}}
    @objc func stopAudio(){if running {stop()}else{silence()}}
    @objc func silence(){current=nil;queue.removeAll();speech.stopSpeaking(at:.immediate)}
    func add(_ s:String,_ english:Bool,_ bold:Bool){
        let u=AVSpeechUtterance(string:s)
        let idx=english ? 1:0
        let j=(english ? en:ko).indexOfSelectedItem-1
        u.voice=j>=0 ? langVoices[idx][j] : AVSpeechSynthesisVoice(language:english ? "en-US":"ko-KR")
        let rateValue=Float((rate.titleOfSelectedItem ?? "1×").dropLast()) ?? 1
        u.rate=min(AVSpeechUtteranceMaximumSpeechRate,AVSpeechUtteranceDefaultSpeechRate*rateValue*(bold ? 0.91:1))
        u.volume=min(1,volume.floatValue*(bold ? 1.15:1))
        u.pitchMultiplier=bold ? 1.09:1
        u.postUtteranceDelay=bold ? 0.12:0.035
        queue.append(u)
    }
    func read(_ r:Reply){
        guard let line=r.text,!line.isEmpty else{stop();return}
        waiting=false;silence()
        hint.stringValue=String(line.prefix(75))
        let bold=Set((r.bold ?? []).prefix(16))
        let strong=bold.map{NSRegularExpression.escapedPattern(for:$0)}.joined(separator:"|")
        let pattern=(strong.isEmpty ? "" : "("+strong+")|")+"[.!?。！？]+\\s+|\\n+"
        let source=line as NSString
        let re=try! NSRegularExpression(pattern:pattern)
        func chunk(_ range:NSRange,_ emphasis:Bool){
            var s=source.substring(with:range).trimmingCharacters(in:.whitespacesAndNewlines)
            while !s.isEmpty && (copied || queue.count<256) {
                let text=String(s.prefix(400));s.removeFirst(text.count)
                let english=text.range(of:"[가-힣]",options:.regularExpression)==nil && text.range(of:"[A-Za-z]",options:.regularExpression) != nil
                add(words.spoken(text,selected,english),english,emphasis)
            }
        }
        for _ in 0..<(selected=="영어 공부" && repeatEnglish.state == .on ? 2:1) {
            var from=0
            for match in re.matches(in:line,range:NSRange(location:0,length:source.length)){
                let emphasis=bold.contains(source.substring(with:match.range))
                let end=NSMaxRange(match.range)
                chunk(NSRange(location:from,length:(emphasis ? match.range.location:end)-from),false)
                if emphasis {chunk(match.range,true)}
                from=end
            }
            chunk(NSRange(location:from,length:source.length-from),false)
        }
        advance()
    }
    func advance(){
        if paused{return}
        if !queue.isEmpty {current=queue.removeFirst();speech.speak(current!)}
        else if copied {stop();hint.stringValue="복사한 글을 다 읽었습니다."}
        else if running {waiting=true}
    }
    func speechSynthesizer(_ synthesizer:AVSpeechSynthesizer,didFinish utterance:AVSpeechUtterance){
        DispatchQueue.main.async{
            if self.current === utterance {self.current=nil;self.advance()}
        }
    }
    @objc func pauseRead(){
        guard running else{return}
        paused.toggle()
        pause.title=paused ? "계속":"일시정지"
        if paused {speech.pauseSpeaking(at:.immediate)}
        else if current != nil {speech.continueSpeaking()} else {advance()}
    }
    @objc func pasteRead(){
        let text=NSPasteboard.general.string(forType:.string)?.trimmingCharacters(in:.whitespacesAndNewlines) ?? ""
        guard !text.isEmpty else{hint.stringValue="먼저 글을 선택하고 ⌘C로 복사하세요.";return}
        guard text.count<=10000 else{hint.stringValue="한 번에 10,000자까지 선택하세요.";return}
        if book.isVisible {closeBook()}
        stop();copied=true;running=true;play.title="■  읽기 정지"
        read(Reply(status:"line",text:text,bold:nil,word:nil))
    }
    @objc func toggle(){
        if running {stop();return}
        if book.isVisible {closeBook()}
        silence();show();running=true;play.title="■  읽기 정지"
        hint.stringValue="Chrome에서 듣고 싶은 첫 단어를 드래그하세요."
    }
    func stop(){
        let was=running && !copied
        copied=false
        silence();running=false;paused=false;waiting=false
        play.title="▶  읽기 시작";pause.title="일시정지"
        hint.stringValue="읽을 위치를 선택하려면 읽기 시작을 누르세요."
        if was && chromeOpen { _=call("stop") }
        id=UUID().uuidString
    }
    var chromeOpen:Bool{ !NSRunningApplication.runningApplications(withBundleIdentifier:"com.google.Chrome").isEmpty }
    func call(_ action:String)->Reply?{
        var error:NSDictionary?
        guard let data=bridge(action,id,center.state == .on)?.executeAndReturnError(&error).stringValue?.data(using:.utf8) else{return nil}
        return try? JSONDecoder().decode(Reply.self,from:data)
    }
    func poll(){
        if copied || Date() < lastCheck || busy || paused || (!running && !book.isVisible){return}
        if !chromeOpen {
            if running {stop();hint.stringValue="Chrome에서 일반 웹페이지를 먼저 열어 주세요."}
            return
        }
        let front=NSWorkspace.shared.frontmostApplication?.bundleIdentifier
        if front != "com.google.Chrome" && front != Bundle.main.bundleIdentifier {
            if running && current != nil {pauseRead();hint.stringValue="다른 앱으로 이동해 멈췄어요. Chrome에서 계속을 누르세요."}
            return
        }
        busy=true;defer{busy=false}
        let action=running ? (waiting ? "next":(current == nil ? "read":"watch")):"lookup"
        guard let reply=call(action),reply.status != "restricted" else{
            lastCheck=Date().addingTimeInterval(3)
            if running {stop()}
            hint.stringValue="일반 웹페이지와 Chrome 권한을 확인하세요.    →"
            return
        }
        switch reply.status{
        case "line":read(reply)
        case "word":if let word=reply.word,!word.isEmpty,word.count<=90 {liveLookup(word)}
        case "end":stop();hint.stringValue="읽기가 끝났습니다."
        default:break
        }
    }
}
let application=NSApplication.shared
let delegate=App()
application.delegate=delegate
application.setActivationPolicy(.accessory)
application.run()

