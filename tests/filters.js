const html=require('fs').readFileSync('Dashboard.html','utf8')
const nodes={}
const document={getElementById:id=>nodes[id]??={value:''},querySelectorAll:()=>[]}
eval(html.split('<script>')[1].split('</script>')[0]+
`for(const [g,f,n] of [['','',60],['','both',6],['A','first',2],['B','low',9]]){
el('group').value=g;el('filterRows').value=f; draw();
require('assert').strictEqual(el('rows').innerHTML.split('<tr>').length-1,n)
console.log('PASS',g||'All',f||'Everyone',n)
}`)
