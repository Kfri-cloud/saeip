from pathlib import Path
import subprocess,tempfile,sys,shutil
chrome=shutil.which('google-chrome') or ('C:/Program Files/Google/Chrome/Application/chrome.exe' if sys.platform=='win32' else '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome')
js=Path(__file__).with_name('reader.js').read_text('utf8')
html="""<!doctype html><meta charset=utf-8><article><h2>skip</h2><p id=one>start CPU <strong>cache</strong>!</p><p><a href="#top">RAM</a> second.</p><p>inflation</p></article>
<script>const run="""+js+""";
let n=document.querySelector('#one').firstChild;
getSelection().setBaseAndExtent(n,6,n,9);
function test(x){if(!x)throw Error('unexpected')}
let go=a=>JSON.parse(run(a,'test',true));
test(go('read').text==='CPU cache!');
test(go('read').status==='wait');
const target=document.querySelector("strong"),txt=target.firstChild;
const rect=target.getBoundingClientRect(),x=rect.left+5,y=rect.top+4;
function mouse(type,dx=0){target.dispatchEvent(new MouseEvent(type,{button:0,buttons:type==='mousedown'?1:0,bubbles:true,cancelable:true,clientX:x+dx,clientY:y}))}
getSelection().setBaseAndExtent(txt,0,txt,5);
mouse('dblclick');test(go('watch').status==='wait');
mouse('mousedown');mouse('mouseup',-5);test(go('watch').status==='wait');
mouse('dblclick');mouse('mousedown');mouse('mouseup',-65);
test(go('watch').word==='cache');test(go('watch').status==='wait');
test(CSS.highlights.has("saeip-line"));
test(go('next').text==='RAM second.');
test(!location.hash && CSS.highlights.has('saeip-line'));
test(go('next').text==='inflation');
test(go('next').status==='end'&&!CSS.highlights.has('saeip-line'));
go('stop');test(go('lookup').word==='cache');
document.body.dataset.result="passed"</script>"""
with tempfile.TemporaryDirectory() as d:
    page=Path(d).resolve()/'test.html'
    page.write_text(html,'utf8')
    p=subprocess.run([chrome,'--user-data-dir='+d+'/temp','--headless=new','--disable-gpu','--no-first-run','--dump-dom',page.as_uri()],capture_output=True,timeout=45)
    assert b'data-result="passed"' in p.stdout,(p.stderr[-600:],p.stdout[:400])
    print('Chrome selection, inline emphasis, anchor safety, highlight and dictionary passed')
