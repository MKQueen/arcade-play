set -eu
mkdir 下载
curl -fsSL --retry 3 https://github.com/MKQueen/game/releases/download/arcade-20261215/petride.zip -o 下载/petride.zip
curl -fsSL --retry 3 https://github.com/MKQueen/game/releases/download/arcade-20261215/petride.apk -o 下载/petride.apk
curl -fsSL --retry 3 https://github.com/MKQueen/game/releases/download/arcade-20261215/motion.zip -o 下载/motion.zip
curl -fsSL --retry 3 https://github.com/MKQueen/game/releases/download/arcade-20261215/motion.apk -o 下载/motion.apk
curl -fsSL --retry 3 https://github.com/MKQueen/game/releases/download/arcade-20261215/poddle.zip -o 下载/poddle.zip
curl -fsSL --retry 3 https://github.com/MKQueen/game/releases/download/arcade-20261215/poddle.apk -o 下载/poddle.apk
curl -fsSL --retry 3 https://github.com/MKQueen/game/releases/download/arcade-20261215/magic.zip -o 下载/magic.zip
curl -fsSL --retry 3 https://github.com/MKQueen/game/releases/download/arcade-20261215/claw.zip -o 下载/claw.zip
curl -fsSL --retry 3 https://github.com/MKQueen/game/releases/download/arcade-20261215/plink.zip -o 下载/plink.zip
curl -fsSL --retry 3 https://github.com/MKQueen/game/releases/download/arcade-20261215/keys.zip -o 下载/keys.zip
echo '0f2f121bdee6d8d4cd7c678f5b2936c7800f964395a58c29ebb33f89ec5388bc  下载/petride.zip' | sha256sum -c -
echo '443f7377134a5de4a3d6db6634d9e72c32176664ff5b96a6310a3578358548ec  下载/petride.apk' | sha256sum -c -
echo '705b97448cdc8b1890689f9a8e74e6beabc16c0b01907a9f5226c33955d5113a  下载/motion.zip' | sha256sum -c -
echo '228ce5f11d8d424fffea8497762ca83884ed626f62fd0925bd9950595e375c65  下载/motion.apk' | sha256sum -c -
echo 'c5e4962774e2e40aaa467cc66e28c6fcc1aa5fe915eae64714b3ad8ad7d787a8  下载/poddle.zip' | sha256sum -c -
echo '79486772fd38a4033b27d2a496d0c1a68738b40209f577f29706af167cbb6102  下载/poddle.apk' | sha256sum -c -
echo '2d7d2c6941d31b912762efda807b1004dbe58e8c4615f0b4528a53c63c01b603  下载/magic.zip' | sha256sum -c -
echo 'f5a10db538c33fe149af9cd9fc73f72538f65763a1b321d1671923c4f617c092  下载/claw.zip' | sha256sum -c -
echo 'c5cc64020f27ee9c6cd15034e9c59b8d7f1de42f5c9c38ae05c60875a33a6fcc  下载/plink.zip' | sha256sum -c -
echo '0f1f24e232a95a528bb699f3bcea7d4bb8c7d64f6b8def81332147b10c543659  下载/keys.zip' | sha256sum -c -
cat > catalog.json <<'EOF'
[["萌宠骑行", "骑行", "秘境冒险网页版，安卓为0.7版", [["petride.zip", 88003873], ["petride.apk", 89161394]]], ["山地骑行合集", "骑行", "越野骑行与泥地骑行，含手机手柄服务", [["riding.zip", 225363647], ["riding.apk", 230139746]]], ["体感六项合集", "体感", "球拍、煎锅、滑板、乱斗、Passage、Ghost。安卓测试端需自建服务器", [["motion.zip", 140330526], ["motion.apk", 16870]]], ["球拍对战", "体感", "Poddle，安卓测试端需配套服务器", [["poddle.zip", 34839578], ["poddle.apk", 16870]]], ["山岭小轮车", "骑行", "Hillpass BMX", [["hill.zip", 22751959]]], ["潮汐公园", "骑行", "Tidepark BMX", [["tide.zip", 1728214]]], ["星光小轮车", "骑行", "Starlight BMX", [["star.zip", 15004247]]], ["环球卡丁车", "竞速", "Globie Kart，离线地图版", [["globe.zip", 166797554]]], ["公路之王", "竞速", "Highway King", [["taxi.zip", 178696]]], ["糖果拉力赛", "竞速", "Bonbon Rally", [["rally.zip", 4362479]]], ["越野国度", "骑行", "网页部署版", [["cross.zip", 206948358]]], ["速降", "竞速", "网页部署版", [["down.zip", 109024219]]], ["泥地骑行", "骑行", "MudRider，本地运行版", [["mud.zip", 3962711]]], ["街头滑板", "竞速", "滑板体验版", [["skate.zip", 51051197]]], ["小小魔法", "体感", "摄像头互动", [["magic.zip", 58423696]]], ["蓝星抓娃娃", "休闲", "街机抓取挑战", [["claw.zip", 15080052]]], ["暴富弹球", "休闲", "弹球挑战", [["plink.zip", 10617615]]], ["余晖", "休闲", "Afterlight", [["after.zip", 96362630]]], ["键盘之路", "休闲", "打字挑战", [["keys.zip", 12245366]]], ["Sunwind", "竞速", "自由驾驶", [["sunwind.zip", 12286618]]], ["向日葵兜风", "竞速", "驾驶体验", [["flower.zip", 24011597]]], ["Messenger", "骑行", "骑行试玩版", [["messenger.zip", 41434564]]], ["体感拳击", "体感", "摄像头互动，需联网", [["boxing.zip", 2619]]]]
EOF
python3 - <<'EOF'
import zipfile,json,re
from pathlib import Path
out=Path('websites')
links={}
def extract(game,archive,prefix,repo):
 if repo!="arcade-play":return
 dest=out/repo/game
 dest.mkdir(exist_ok=True,parents=True)
 base='/'+repo+'/'+game+'/'
 links[game]=base
 z=zipfile.ZipFile('下载/'+archive+'.zip')
 if prefix is None: prefix=min((f for f in z.namelist() if f.endswith('index.html')),key=len)[:-10]
 if game=='hill':prefix='dist/'
 roots={f[len(prefix):].split('/')[0] for f in z.namelist() if f.startswith(prefix)}
 match=re.compile(r"""(["'\x60(])/(?=(?:"""+'|'.join(map(re.escape,filter(bool,roots)))+r""")(?:/|[?#"'\x60)]))""")
 for f in z.namelist():
  if not f.startswith(prefix) or f.endswith('/'):continue
  name=f[len(prefix):]
  if name.endswith(('.py','.command','.map','.sh','.bat','.DS_Store')) or 'node_modules/' in name or 'admin/' in name:continue
  p=dest/name
  p.parent.mkdir(exist_ok=True,parents=True)
  b=z.read(f)
  if p.suffix in ['.html','.js','.css','.mjs']:
   s=b.decode('utf8','replace')
   if game=='mud':s=s.replace('/game/','/')
   if game=='globe':s=s.replace('/30daymapchallenge/2625/','/')
   if game=='keys':s=s.replace('../assets/','./assets/')
   if game=='messenger':s=s.replace('/game/dream','/game/index.html')
   s=match.sub(lambda m:m[1]+base,s)
   b=s.encode()
  p.write_bytes(b)
 (out/repo/'.nojekyll').touch()
for title,group,note,files in json.load(open('catalog.json')):
 g=files[0][0][:-4]
 if g in ['motion','riding','boxing']:continue
 repo='arcade-trails' if g in ['cross','hill','messenger','mud','star','tide','down'] else 'arcade-speed' if g in ['globe','after','skate','flower','rally','taxi','sunwind'] else 'arcade-play'
 extract(g,g,None,repo)
for g,sub in zip(['butter','coast','brawl','passage','ghost'],['frypan-butter-local','suncoast-skate-local','abstract-brawl-web-v1.2.0','passage-web','pose-ghost-demo/dist']):
 extract(g,'motion','game-collection/games/'+sub+'/','arcade-play')
Path('links.json').write_text(json.dumps(links))
for d in out.iterdir():print(d,sum(p.stat().st_size for p in d.rglob('*') if p.is_file())>>20)

EOF
node <<'EOF'
const fs=require('fs'),links=require('./links.json')
for(let id of ['cross','mud','globe','after']){
 if(!links[id])continue;const base=links[id],root='websites'+base
 const dirs=fs.readdirSync(root).filter(s=>fs.statSync(root+s).isDirectory())
 for(let name of fs.readdirSync(root,{recursive:true}).filter(x=>/\.(js|html|css|mjs)$/.test(x))){
 let str=fs.readFileSync(root+name,'utf8')
 let fixed=str.replace(new RegExp('(["\\x60\\x27(])(?:\\.\\./|/|\\./)('+dirs.join('|')+')/','g'),('$1'+base+'$2/'))
 if(name==='index.html'){
 let patch='<script>(()=>{const base="'+base+'";function url(s){if(typeof s!=="string"||!s.startsWith("/")||s.startsWith("//")||s.startsWith(base))return s;return base+s.slice(1)}const f=window.fetch;window.fetch=(s,...a)=>f(url(s),...a);const x=XMLHttpRequest.prototype.open;XMLHttpRequest.prototype.open=function(m,s,...a){return x.call(this,m,url(s),...a)};for(const [p,n] of [[HTMLImageElement,"src"],[HTMLScriptElement,"src"],[HTMLLinkElement,"href"]]){let d=Object.getOwnPropertyDescriptor(p.prototype,n);Object.defineProperty(p.prototype,n,{...d,set(v){d.set.call(this,url(v))}})}})()</script>'
 if(!fixed.includes('function url(s)'))fixed=fixed.replace(/<head[^>]*>/i,m=>m+patch)
 }
 if(fixed!==str)fs.writeFileSync(root+name,fixed)
 }
}

EOF
cp websites/arcade-play/petride/assets/sky-*.jpg websites/arcade-play/keys/assets/