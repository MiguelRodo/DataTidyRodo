const $=s=>document.querySelector(s)
document.querySelectorAll('[data-copy]').forEach(button=>button.onclick=async()=>{
 const code=button.closest('.well').querySelector('code')
 try{await navigator.clipboard.writeText(code.textContent);button.textContent='Copied'}
 catch{const range=document.createRange();range.selectNodeContents(code);getSelection().removeAllRanges();getSelection().addRange(range);button.textContent='Selected'}
 setTimeout(()=>button.textContent='Copy R code',1800)
})
if($('#search')){
 const cards=[...document.querySelectorAll('.card')]
 function filter(){
 const q=$('#search').value.trim().toLowerCase(),tag=$('#topic').value
 let n=0
 for(const card of cards){
 card.hidden=!!((tag&&card.dataset.topic!==tag)||!card.dataset.text.includes(q))
 if(!card.hidden)n++
 }
 $('#count').textContent=n+' of '+cards.length+' datasets';$('#empty').hidden=n!==0
 }
 $('#search').oninput=filter;$('#topic').onchange=filter;$('#reset').onclick=()=>{$('#search').value='';$('#topic').value='';filter()};filter()
}
if($('#preview')){
 const rows=JSON.parse($('#rows').textContent),fields=JSON.parse($('#fields').textContent)
 const size=10,body=$('#preview tbody'),col=$('#column'),q=$('#find')
 let page=0,subset=rows.map((_,i)=>i)
 fields.forEach((name,i)=>col.add(new Option(name,String(i))))
 function render(){
 const start=page*size,end=Math.min(subset.length,start+size)
 body.replaceChildren()
 const ids=fields.map((_,i)=>i).filter(i=>col.value===''||i===Number(col.value)||i===0)
 const header=$('#preview thead tr')
 header.replaceChildren()
 for (const label of ['#',...ids.map(i=>fields[i])]) {
  const th=document.createElement('th'); th.textContent=label;header.append(th)
 }
 subset.slice(start,end).forEach(i=>{
 const tr=body.insertRow();tr.insertCell().textContent=i+1
 ids.forEach(j=>tr.insertCell().textContent=rows[i][j]??'NA')
 })
 $('#range').textContent=subset.length?'Rows '+(start+1)+'–'+end+' of '+subset.length:'No matching rows'
 $('#prev').disabled=page===0;$('#next').disabled=end>=subset.length
 }
 function filter(){page=0;const needle=q.value.trim().toLowerCase()
 subset=rows.map((_,i)=>i).filter(i=>(col.value===''?rows[i]:[rows[i][Number(col.value)]]).some(v=>String(v??'NA').toLowerCase().includes(needle)));render()}
 q.oninput=filter;col.onchange=filter;$('#clear').onclick=()=>{q.value='';col.value='';filter()}
 $('#prev').onclick=()=>{page--;render()};$('#next').onclick=()=>{page++;render()};render()
}
const variable=$('#variable')
if(variable){
 const definitions=[...document.querySelectorAll('.dict tbody tr')]
 variable.oninput=()=>{
  const term=variable.value.toLowerCase().trim()
  definitions.forEach(tr=>tr.hidden=!tr.textContent.toLowerCase().includes(term))
  $('#no-fields').hidden=definitions.some(tr=>!tr.hidden)
 }
}
