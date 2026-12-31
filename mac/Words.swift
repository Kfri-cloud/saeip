import Foundation
import SQLite3

let resources = Bundle.main.resourceURL!
func resource(_ f:String)->URL { resources.appendingPathComponent(f) }
func load<T:Decodable>(_ f:String)->T {
    try! JSONDecoder().decode(T.self,from:Data(contentsOf:resource(f+".json")))
}
final class Words {
    let entries:[[String]] = load("terms")
    let lex:[String:[String]] = load("lex")
    var ko:OpaquePointer?, en:OpaquePointer?
    lazy var pattern:NSRegularExpression = {
        let keys=lex.keys.filter{$0.count>1}.sorted{$0.count>$1.count}.map{NSRegularExpression.escapedPattern(for:$0)}
        return try! NSRegularExpression(pattern:"(?<![A-Za-z0-9_])("+keys.joined(separator:"|")+")(?![A-Za-z0-9_])")
    }()
    init(){
        sqlite3_open_v2(resource("korean.sqlite3").path,&ko,SQLITE_OPEN_READONLY,nil)
        sqlite3_open_v2(resource("english.sqlite3").path,&en,SQLITE_OPEN_READONLY,nil)
    }
    deinit { sqlite3_close(ko);sqlite3_close(en) }
    func rows(_ db:OpaquePointer?,_ sql:String,_ word:String)->[[String]] {
        var stmt:OpaquePointer?
        guard sqlite3_prepare_v2(db,sql,-1,&stmt,nil)==SQLITE_OK else{return []}
        defer {sqlite3_finalize(stmt)}
        sqlite3_bind_text(stmt,1,word,-1,unsafeBitCast(-1,to:sqlite3_destructor_type.self))
        var out=[[String]]()
        while sqlite3_step(stmt)==SQLITE_ROW {
            out.append((0..<sqlite3_column_count(stmt)).map{ i in
                if let value=sqlite3_column_text(stmt,i){return String(cString:value)}
                return ""
            })
        }
        return out
    }
    func search(_ raw:String,_ cat:String)->[(String,String)] {
        let q=raw.lowercased().trimmingCharacters(in:.whitespacesAndNewlines.union(CharacterSet(charactersIn:",.!?;")))
        guard !q.isEmpty,q.count<=100 else{return []}
        var out=[(String,String)](), near=[(String,String)]()
        if cat != "영어 공부" {
            for r in entries where cat=="전체" || r[0].hasPrefix(cat) || (cat=="머신러닝" && r[0]=="수학·통계") {
                let names=([r[1],r[2],r[3]]+r[6].components(separatedBy:",")).map{$0.lowercased().replacingOccurrences(of:" ",with:"")}
                let key=q.replacingOccurrences(of:" ",with:"")
                let line=("\(r[1])  ·  \(r[2])    [\(r[0])]\n\(r[3])\n\(r[4])"+(r[5].isEmpty ? "" : "\n예) "+r[5]),r[2])
                if names.contains(key){out.append(line)}
                else if near.count<8 && names.contains(where:{$0.hasPrefix(key)}){near.append(line)}
            }
        }
        if cat=="전체" || cat=="영어 공부" {
            for r in rows(en,"select word,meaning,example from cards where word=?",q){
                out.append(("\(r[0])  ·  \(r[1])\n\(r[2])",r[0]))
            }
            let results=rows(ko,"select ko,gloss from entries where ko=?1 union all select ko,gloss from meanings m join entries e on m.id=e.id where m.en=?1 order by 1 limit 20",q)
            for r in results {out.append(("\(r[0])  ·  \(r[1])",q.range(of:"[가-힣]",options:.regularExpression)==nil ? q : r[1].components(separatedBy:";")[0]))}
            if out.isEmpty,let r=rows(en,"select phones from sounds where word=? limit 1",q).first {
                out.append(("\(q)  ·  발음 기호 (CMU)\n\(r[0])",q))
            }
        }
        return out.isEmpty ? near : out
    }
    func spoken(_ text:String,_ mode:String,_ english:Bool)->String {
        let result=NSMutableString(string:text)
        if mode != "영어 공부" {
            for m in pattern.matches(in:text,range:NSRange(location:0,length:result.length)).reversed(){
                let k=result.substring(with:m.range)
                if let item=lex[k],mode != "일반" || k.uppercased()==k {
                    result.replaceCharacters(in:m.range,with:item[english ? 1 : 0])
                }
            }
        }
        return (result as String).replacingOccurrences(of:"[()（）]",with:", ",options:.regularExpression)
    }
}
