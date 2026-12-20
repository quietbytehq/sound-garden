const fs=require('node:fs'),assert=require('node:assert/strict')
const html=fs.readFileSync('src/index.html','utf8')
const lessons=JSON.parse(html.split('id="lessons">')[1].split('</script>')[0])
const script=html.split('<script>')[1].split('</script>')[0]
new Function(script)
assert(!/https?:|fetch\(|XMLHttpRequest|<script[^>]* src=/i.test(html))
const order=lessons.map(x=>x.l).join('')
assert.equal(order,'satipn')
const {art,paths,scene}=new Function(script.slice(script.indexOf('const art='),script.indexOf('const tabs='))+';return {art,paths,scene}')()
let count=0
for(const [i,d] of lessons.entries()){
 assert(paths[d.l].length)
 assert(d.pair.length===2 && d.pair.every(w=>w.startsWith(d.l)&&art[w]))
 assert(!d.other.startsWith(d.l)&&art[d.other])
 for(const w of d.words){
  if(i>=2)assert([...w].every(l=>order.slice(0,i+1).includes(l)))
  count++
 }
 if(process.argv.includes('--preview')&&i<2){
  const svg=scene(d).slice('<div class="scene">'.length,-6).replace('<svg ','<svg xmlns="http://www.w3.org/2000/svg" width="700" height="250" color="#153e3a" ').replace('><svg x=', '><rect width="700" height="250" fill="#cbeffb"/><svg x=')
  fs.writeFileSync('docs/'+d.l+'.svg',svg)
 }
}
assert.equal(count,22)
console.log('PASS: JS syntax, offline references, six lessons, artwork, stroke data and 22 word entries')
