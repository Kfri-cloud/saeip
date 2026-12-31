from pathlib import Path
import sqlite3,sys,shutil,json
src,out=map(Path,sys.argv[1:])
out.mkdir(parents=True,exist_ok=True)
for name in ('GENERAL-SOURCES.md','CMU-LICENSE.txt','KOREAN-LICENSE.txt','korean.sqlite3','english.sqlite3'):
    shutil.copyfile(src/name,out/name)
terms=[]
for file in ('terms.txt','general.txt'):
    for line in (src/file).read_text('utf-8-sig').splitlines():
        if not line: continue
        if '|' not in line:
            cat='상식 · '+line[1:] if line.startswith('@') else line
            continue
        row=line.split('|')
        if len(row)==5: row.insert(4,'')
        terms.append([cat]+row)
lex={}
for file,sql in [('keyboard','select token,ko,en from keys'),('keyboard','select combo,ko,en from shortcuts'),('cs','select term,ko,en from pronunciation')]:
    with sqlite3.connect(src/(file+'.sqlite3')) as con:
        for k,v,e in con.execute(sql): lex[k]=[v,e]
for cat,k,e,p,_,__,___ in terms:
    if cat.startswith('상식') and e.isupper(): lex.setdefault(e,[p,e])
assert len(terms)==526 and 'pwd' in lex
for name,obj in [('terms',terms),('lex',lex)]:
    (out/(name+'.json')).write_text(json.dumps(obj,ensure_ascii=False),'utf8')
with sqlite3.connect(out/'korean.sqlite3') as con:
    con.execute('CREATE INDEX IF NOT EXISTS mac_ko on entries(ko)')
    con.execute('CREATE INDEX IF NOT EXISTS mac_en on meanings(en)')
    assert con.execute("SELECT count(*) FROM entries").fetchone()[0]==49849

