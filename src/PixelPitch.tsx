import { useId } from 'react'

// Özgün piksel çizimleri. Aynı renkli komşu hücreler tek SVG yolunda birleşir.
function spritePaths(rows: string[]) {
  const paths: Record<string, string> = {}
  rows.forEach((row, y) => {
    for (let x = 0; x < row.length;) {
      const color = row[x]
      let end = x + 1
      while (row[end] === color) end++
      if (color !== '.') paths[color] = (paths[color] ?? '') + `M${x} ${y}h${end - x}v1H${x}Z`
      x = end
    }
  })
  return Object.entries(paths)
}
const palette: Record<string, string> = {
  o: '#091522', h: '#2c2434', s: '#d9906b', l: '#ffd0a0', r: '#d72638',
  R: '#ff5c68', d: '#8e2441', w: '#f4edda', g: '#a0b5bf', b: '#253b51', y: '#ffd166',
}
const ready = spritePaths([
  '..........oooo..........',
  '.........ohhhho.........',
  '.........ohhhho.........',
  '.........osllso.........',
  '.........oslllo.........',
  '..........osso..........',
  '.........odrrdo.........',
  '.......oorrRRrroo.......',
  '......orrrrRRrrrro......',
  '.....owwrrowworrwwo.....',
  '....owworoowwoorowwo....',
  '...oyworoorrRroorowyo...',
  '...oyyo..orrRro..oyyo...',
  '....oo...odrrdo...oo....',
  '.........oddddo.........',
  '.........owwwwo.........',
  '........owwggwwo........',
  '........owwoowwo........',
  '.......owwo..owwo.......',
  '.......owwo..owwo.......',
  '.......oggo..oggo.......',
  '......obbo....obbo......',
  '......obbo....obbo......',
  '.....owwbo....obwwo.....',
  '.....ooooo....ooooo.....',
])
const set = spritePaths([
  '........................',
  '........................',
  '..........oooo..........',
  '.........ohhhho.........',
  '.........ohhhho.........',
  '.........osllso.........',
  '.........oslllo.........',
  '..........osso..........',
  '........oodrrdoo........',
  '......oorrrRRrrroo......',
  '....oowwrrrRRrrrwwoo....',
  '..ooywwwroowworwwwyoo...',
  '..oyyooorrrRRrrroooyyo..',
  '...oo...odrrrdo....oo...',
  '........odddddo.........',
  '.......owwwwwwwo........',
  '......owwgooogwwo.......',
  '.....owwgo...ogwwo......',
  '.....owwo.....owwo......',
  '......oggo...oggo.......',
  '......obbo...obbo.......',
  '.....obbbo...obbbo......',
  '....owwwbo...obwwwo.....',
  '....oooooo...oooooo.....',
])
// Tüm atlayış aynı sprite'ın yatay aynasıdır; hedefe göre rastgele çizim yoktur.
const dive = spritePaths([
  '....................................',
  '..............................oyyo..',
  '............................oowwyo..',
  '...........................owwwoo...',
  '..................oooo....owwwo.....',
  '.................ohhhho..owwwo......',
  '.................ohhhho.orrrro......',
  '..............oo.osllloorrRro.......',
  '...........oowwro.ossoorrRRro.......',
  '.........oowwrrrroorrrrRRRro........',
  '....ooooowwwgrrrrRRRRrrrrdo.........',
  '..oowwggwwwggoooddddddddoo..........',
  '.obbbgooooooo...oorrrroo............',
  '.obboo............owwwo.............',
  '..oo...............owwwoo...........',
  '....................owwyyoo.........',
  '.....................ooyyyo.........',
  '.......................ooo..........',
])
const ball = spritePaths([
  '..oooo..', '.owwwwo.', 'owwggwwo', 'owgoogwo',
  'owgoogwo', 'owwggwwo', '.owwwwo.', '..oooo..',
])
const word = spritePaths([
  'www...www..w...w..www...www..w...w..www.',
  'w..w.w...w.w..w..w.....w...w.ww..w.w...w',
  'w..w.w...w.w.w...w.....w...w.w.w.w.w...w',
  'w..w.w...w.ww.....www..wwwww.w..ww.wwwww',
  'w..w.w...w.w.w.......w.w...w.w...w.w...w',
  'w..w.w...w.w..w......w.w...w.w...w.w...w',
  'www...www..w...w..www..w...w.w...w.w...w',
])
function Pixels({ paths }: { paths: [string, string][] }) {
  return paths.map(([color, d]) => <path key={color} d={d} fill={palette[color]} />)
}

export function PixelKeeper({ side }: { side: 'left' | 'right' }) {
  return <>
    <path d="M284 232h72v4h-72zM296 236h48v4h-48z" fill="#0b2630" />
    <g transform="translate(272 136) scale(4)">
      <g className="keeper-frame keeper-ready"><Pixels paths={ready} /></g>
      <g className="keeper-frame keeper-set"><Pixels paths={set} /></g>
    </g>
    <g className="keeper-frame keeper-dive" transform={side === 'right' ? 'translate(248 160) scale(4)' : 'translate(392 160) scale(-4 4)'}>
      <Pixels paths={dive} />
    </g>
  </>
}

export function PixelBall() {
  return <g className="ball-pixels" transform="translate(-12 -12) scale(3)"><Pixels paths={ball} /></g>
}

export default function PixelPitch() {
  const id = useId()
  return <g transform="scale(4)" shapeRendering="crispEdges">
    <defs>
      <pattern id={`${id}-crowd`} width="13" height="7" patternUnits="userSpaceOnUse">
        <path d="M1 1h2v2H1zM8 4h2v2H8z" fill="#526577" />
        <path d="M2 3h2v2H2zM10 1h2v2h-2z" fill="#244756" />
        <path d="M6 2h1v2H6z" fill="#d5b55c" />
        <path d="M11 5h1v1h-1z" fill="#53a4ad" />
      </pattern>
      <pattern id={`${id}-net`} width="4" height="4" patternUnits="userSpaceOnUse">
        <path d="M0 0h4v1H1v3H0z" fill="#3b626b" />
      </pattern>
    </defs>
    <path d="M0 0h160v85H0z" fill="#0b1420" />
    <path d="M0 7h160v9H0z" fill="#111f30" />
    <path d="M0 16h160v33H0z" fill="#1a3040" />
    <path d="M0 24h160v25H0z" fill={`url(#${id}-crowd)`} />
    <path d="M0 23h160v2H0zM0 33h160v2H0zM0 44h160v2H0z" fill="#101f30" />
    <path d="M0 49h160v10H0z" fill="#152936" />
    <path d="M0 50h24v5H0zM137 50h23v5h-23z" fill="#d5b55c" />
    <path d="M0 55h24v2H0zM137 55h23v2h-23z" fill="#8c7143" />
    <path d="M4 51h12v1H4zM143 51h13v1h-13z" fill="#f4edda" />
    <path d="M0 59h160v26H0z" fill="#19433f" />
    <path d="M0 65h160v7H0zM0 79h160v6H0z" fill="#20534a" />
    <path d="M0 59h160v1H0z" fill="#367366" />
    <path d="M0 67h34v1H0zM126 67h34v1h-34zM79 75h2v1h-2z" fill="#75a78d" />
    <path d="M31 60h2v3h-2zM28 63h3v3h-3zM24 66h4v4h-4zM19 70h5v5h-5zM13 75h6v6h-6zM8 81h5v4H8zM127 60h2v3h-2zM129 63h3v3h-3zM132 66h4v4h-4zM136 70h5v5h-5zM141 75h6v6h-6zM147 81h5v4h-5z" fill="#417768" />
    <path d="M65 83h30v1H65zM61 84h4v1h-4zM95 84h4v1h-4z" fill="#75a78d" />
    <path d="M10 7h1v17h-1zM149 7h1v17h-1z" fill="#526577" />
    <path d="M6 4h10v5H6zM144 4h10v5h-10z" fill="#253b51" />
    <path d="M7 5h2v2H7zM10 5h2v2h-2zM13 5h2v2h-2zM145 5h2v2h-2zM148 5h2v2h-2zM151 5h2v2h-2z" fill="#f4edda" />
    <g transform="translate(60 3)" opacity=".65"><Pixels paths={word} /></g>
    <path d="M23 14h114v44H23z" fill="#102630" />
    <path d="M27 18h106v39H27z" fill="#173842" />
    <path d="M23 14h114v44H23z" fill={`url(#${id}-net)`} />
    <path d="M24 15h1v42h-1zM135 15h1v42h-1zM25 16h110v1H25zM23 57h114v1H23z" fill="#6a8a8d" />
    <path d="M22 13h116v2H24v44h-2zM136 15h2v44h-2z" fill="#f4edda" />
    <path d="M22 15h1v44h-1zM138 14h1v45h-1zM24 15h112v1H24z" fill="#a0b5bf" />
    <path d="M21 59h4v1h-4zM135 59h5v1h-5zM77 75h6v1h-6z" fill="#0b2630" />
  </g>
}
