(function(action,session,center){
 const key="__saeipReaderBeta", empty=()=>JSON.stringify({status:"wait"});
 let state=window[key];
 const clear=()=>{CSS.highlights.delete("saeip-line");document.querySelector("style[data-saeip-mark]")?.remove()};
 if(action==="stop"){if(state?.id===session){clear();delete window[key]}return empty()}
 if(!/^https?:$|^file:$/.test(location.protocol))return JSON.stringify({status:"restricted"});
 const sel=getSelection(),range=sel.rangeCount?sel.getRangeAt(0):null;
 const node=range?.startContainer, start=range?.startOffset, chosen=sel.toString().trim();
 const editable=node?.parentElement?.closest("input,textarea,[contenteditable=true]");
 if(!state||state.id!==session){
   if(action==="next"||action==="watch")return JSON.stringify({status:"end"});
   clear();state=window[key]={id:session,lines:[],pos:-1};
 }
 if(action==="read"&&!state.cleanup){
   state.cleanup=true;
   document.addEventListener("visibilitychange",()=>{if(document.hidden && window[key]===state){clear();delete window[key]}},{once:true});
 }
 if(action!=="next"){
   if(document.querySelector(":active:not(html,body)")||editable)return empty();
   if(!chosen){state.last=null;return empty()}
   if(state.last===node&&state.start===start&&state.word===chosen.slice(0,200))return empty();
   state.last=node;state.start=start;state.word=chosen.slice(0,200);
   if(action==="lookup")return chosen.length<=100?JSON.stringify({status:"word",word:chosen}):empty();
   const el=node.nodeType===1?node:node.parentElement;
   const root=el.closest("article,.markdown-body,[role=main],main")||document.body;
   const saved=range.cloneRange();saved.collapse(true);
   const walk=document.createTreeWalker(root,NodeFilter.SHOW_TEXT);
   let n,block,group,seen=false;
   state.lines=[];state.pos=-1;
   while((n=walk.nextNode())&&state.lines.length<3000){
     if(!seen){if(n===node)seen=true;else if(saved.comparePoint(n,0)<0)continue;else seen=true}
     const p=n.parentElement;
     if(!p||p.closest("script,style,noscript,template,nav,aside,button,textarea,select,[hidden],[aria-hidden=true],.anchor,.octicon,[contenteditable=true]"))continue;
     let b=p.closest("p,li,h1,h2,h3,h4,h5,h6,pre,td,th,dd,dt,blockquote,figcaption")||p.closest("div,section,article,main")||p;
     const from=n===node?start:0, value=n.data.slice(from);
     if(!value.trim()&&!group)continue;
     if(!b.getClientRects().length||getComputedStyle(p).visibility!=="visible"||!p.getClientRects().length)continue;
     if(!value.trim()){if(group)group.text+=" ";continue}
     if(b!==block||group.text.length>1800){
       group={first:n,from,text:"",bold:[]};block=b;state.lines.push(group)
     }
     group.last=n;group.text+=value;
     if(p.closest("b,strong,mark")&&value.trim())group.bold.push(value.trim().slice(0,160))
   }
   if(!state.lines.length)return empty();
 }
 let g;
 do{g=state.lines[++state.pos]}while(g&&(!g.first.isConnected||!g.last.isConnected));
 if(!g){clear();return JSON.stringify({status:"end"})}
 const r=new Range();r.setStart(g.first,g.from);r.setEnd(g.last,g.last.length);
 if(!document.querySelector("style[data-saeip-mark]")){
  const style=document.createElement("style");style.dataset.saeipMark="";
  style.textContent="::highlight(saeip-line){background:#d1fc99;color:#142812}";
  document.head.append(style)
 }
 CSS.highlights.set("saeip-line",new Highlight(r));
 if(center){
   const box=r.getBoundingClientRect(), y=box.top+Math.min(innerHeight*.7,box.height)/2;
   if(Math.abs(y-innerHeight/2)>50)window.scrollBy({top:y-innerHeight/2,behavior:"smooth"})
 }
 return JSON.stringify({status:"line",text:g.text.replace(/\s+/g," ").trim().slice(0,12000),bold:g.bold.slice(0,50)})
})
