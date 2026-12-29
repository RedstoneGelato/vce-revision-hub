<!doctype html>
<html lang="en-AU">
<head>
<meta charset="utf-8">
<title>Fuels: fossil fuels and biofuels</title>
<script src="assets/gsap.min.js"></script>
<style>
@font-face { font-family: "Space Grotesk"; src: url("assets/fonts/space-grotesk-latin-wght-normal.woff2") format("woff2"); font-weight: 300 700; }
@font-face { font-family: "Inter"; src: url("assets/fonts/inter-latin-wght-normal.woff2") format("woff2"); font-weight: 100 900; }
:root { --bg: #f5f6f3; --ink: #17211f; --soft: #4c5a57; --bio: #0f7a6c; --fossil: #8a4b1f; --bad: #a8361f; }
* { margin: 0; box-sizing: border-box; }
html, body { width: 1920px; height: 1080px; overflow: hidden; background: var(--bg); }
#root, .scene { position: absolute; inset: 0; background: var(--bg); }
svg { position: absolute; inset: 0; width: 1920px; height: 1080px; font: 500 38px Inter, sans-serif; fill: var(--ink); }
.h { font: 600 68px "Space Grotesk", sans-serif; letter-spacing: -1px; }
.h2 { font: 600 50px "Space Grotesk", sans-serif; }
.big { font: 600 96px "Space Grotesk", sans-serif; letter-spacing: -2px; }
.l { font-size: 40px; font-weight: 600; } .s { font-size: 36px; fill: var(--soft); }
.bio { fill: var(--bio); } .fos { fill: var(--fossil); } .bad { fill: var(--bad); } .w { fill: #fff; } .hot { fill: #b4530f; }
.mid { text-anchor: middle; } .end { text-anchor: end; }
.sub { font-size: .78em; baseline-shift: -.22em; } .sup { font-size: .78em; baseline-shift: .4em; }
.arrow { fill: none; stroke: #4c5a57; stroke-width: 7; stroke-linecap: round; marker-end: url(#ai); }
.ab { stroke: #0f7a6c; marker-end: url(#ab); } .af { stroke: #8a4b1f; marker-end: url(#af); }
.rule { stroke: #c3cbc6; stroke-width: 3; } .ln { fill: none; stroke: #4c5a57; stroke-width: 8; stroke-linecap: round; stroke-linejoin: round; }
.strike { stroke: #a8361f; stroke-width: 9; stroke-linecap: round; }
</style>
</head>
<body>
<div id="root" data-composition-id="main" data-start="0" data-duration="{{DURATION}}" data-width="1920" data-height="1080">
<audio id="voice" src="assets/voice.wav" data-start="0" data-duration="{{DURATION}}" data-track-index="1" data-volume="1"></audio>

<svg width="0" height="0" style="width:0;height:0" aria-hidden="true"><defs>
  <marker id="ab" viewBox="0 0 10 10" refX="7" refY="5" markerWidth="4.5" markerHeight="4.5" orient="auto-start-reverse"><path d="M0 0 10 5 0 10z" fill="#0f7a6c"/></marker>
  <marker id="af" viewBox="0 0 10 10" refX="7" refY="5" markerWidth="4.5" markerHeight="4.5" orient="auto-start-reverse"><path d="M0 0 10 5 0 10z" fill="#8a4b1f"/></marker>
  <marker id="ai" viewBox="0 0 10 10" refX="7" refY="5" markerWidth="4.5" markerHeight="4.5" orient="auto-start-reverse"><path d="M0 0 10 5 0 10z" fill="#4c5a57"/></marker>
  <pattern id="hatch" width="18" height="18" patternUnits="userSpaceOnUse" patternTransform="rotate(45)"><rect width="18" height="18" fill="#cfe5e0"/><rect width="7" height="18" fill="#0f7a6c"/></pattern>
  <g id="site">
    <path d="M0 520H700V660Q700 690 730 690H1190Q1220 690 1220 660V520H1920V1080H0Z" fill="#e3e1d6"/>
    <path d="M700 545H1220V660Q1220 690 1190 690H730Q700 690 700 660Z" fill="#7fb3d6"/>
    <path d="M700 545q26-14 52 0t52 0 52 0 52 0 52 0 52 0 52 0 52 0 52 0 52 0" fill="none" stroke="#f5f6f3" stroke-width="6"/>
    <path d="M0 520H700M1220 520H1920" stroke="#8d958c" stroke-width="6"/>
    <path d="M1160 545V470q0-22 22-22t22 22M1130 545V470q0-22 22-22" fill="none" stroke="#4c5a57" stroke-width="7"/>
  </g>
  <g id="reservoir"><path d="M130 930Q180 830 380 830T650 930Q560 985 380 985T130 930Z" fill="#8a4b1f"/><path d="M400 840V610H690" fill="none" stroke="#8a4b1f" stroke-width="16" stroke-linejoin="round"/></g>
  <g id="bits" fill="#cfe5e0"><rect x="1462" y="466" width="44" height="26" rx="5" transform="rotate(-14 1484 479)"/><rect x="1530" y="410" width="30" height="46" rx="8" transform="rotate(18 1545 433)"/><circle cx="1630" cy="446" r="17"/><rect x="1690" y="468" width="50" height="24" rx="5" transform="rotate(12 1715 480)"/><circle cx="1562" cy="488" r="13"/></g>
  <g id="mound"><path d="M1390 520Q1440 380 1560 370T1790 520Z" fill="#0f7a6c"/><use href="#bits"/></g>
  <g id="landfill"><use href="#mound"/><path d="M1580 520V610H1230" fill="none" stroke="#0f7a6c" stroke-width="16" stroke-linejoin="round"/></g>
  <g id="flame"><path d="M0 0C-40 -6 -58 -46 -34 -86C-28 -66 -16 -62 -10 -74C-16 -112 6 -138 22 -152C18 -120 56 -92 52 -48C49 -16 28 0 0 0Z" fill="#d9822b"/><path d="M4 0C-16 -4 -22 -28 -8 -48C0 -34 14 -40 14 -62C32 -40 32 -4 4 0Z" fill="#f3c45a"/></g>
  <g id="car"><path d="M-160 0V-44Q-160 -64 -134 -68L-90 -116Q-82 -126 -68 -126H42Q58 -126 66 -114L106 -70L142 -62Q160 -58 160 -38V0Z" fill="#5b6a75"/><path d="M-76 -72L-50 -104H-8V-72ZM10 -72V-104H40L66 -72Z" fill="#dfe8ec"/><circle cx="-90" cy="0" r="32" fill="#2b3533"/><circle cx="92" cy="0" r="32" fill="#2b3533"/><circle cx="-90" cy="0" r="12" fill="#c3cbc6"/><circle cx="92" cy="0" r="12" fill="#c3cbc6"/></g>
  <g id="cane" stroke-linecap="round" fill="none"><path d="M0 0V-190M34 0V-215M68 0V-180" stroke="#5f9a4a" stroke-width="13"/><path d="M0 -150Q-26 -190 -52 -190M0 -186Q22 -226 8 -250M34 -170Q70 -200 88 -240M34 -212Q14 -250 -14 -262M68 -140Q100 -160 118 -150M68 -178Q96 -214 122 -214" stroke="#7fb45f" stroke-width="9"/></g>
  <g id="tractor"><path d="M-110 -50H30V-96H-10L-22 -150H-92L-104 -90Z" fill="#a8361f"/><path d="M-82 -138H-32L-22 -98H-92Z" fill="#dfe8ec"/><path d="M8 -96V-140" stroke="#4c5a57" stroke-width="9"/><circle cx="-66" cy="-42" r="50" fill="#2b3533"/><circle cx="-66" cy="-42" r="20" fill="#e0a526"/><circle cx="18" cy="-26" r="28" fill="#2b3533"/><circle cx="18" cy="-26" r="11" fill="#e0a526"/></g>
  <g id="sack"><path d="M-60 0Q-74 -70 -50 -122L-58 -146H58L50 -122Q74 -70 60 0Z" fill="#d8c9a3"/><path d="M-50 -122H50" stroke="#a8925a" stroke-width="7"/><path d="M0 -26V-84M0 -56Q-28 -62 -30 -88M0 -48Q28 -54 30 -80" fill="none" stroke="#5f9a4a" stroke-width="8" stroke-linecap="round"/></g>
  <g id="truck"><rect x="-150" y="-126" width="190" height="104" rx="6" fill="#5b6a75"/><path d="M48 -100H98L132 -62V-22H48Z" fill="#8896a0"/><path d="M62 -86H92L114 -60H62Z" fill="#dfe8ec"/><circle cx="-100" cy="-16" r="26" fill="#2b3533"/><circle cx="82" cy="-16" r="26" fill="#2b3533"/></g>
  <g id="still"><path d="M-54 0Q-66 -70 -26 -88V-150H26V-88Q66 -70 54 0Z" fill="#b8c7d0" stroke="#4c5a57" stroke-width="7"/><path d="M26 -140H70V-60" fill="none" stroke="#4c5a57" stroke-width="7"/></g>
  <g id="yeast"><ellipse rx="44" ry="33" fill="#e9d7a5" stroke="#a8925a" stroke-width="5"/><ellipse cx="42" cy="-26" rx="21" ry="17" fill="#e9d7a5" stroke="#a8925a" stroke-width="5"/><circle cx="-10" cy="2" r="10" fill="#c9ae67"/></g>
  <g id="germ"><rect x="-26" y="-11" width="52" height="22" rx="11" fill="#e0a526"/><circle cx="-10" cy="0" r="4" fill="#17211f"/><circle cx="6" cy="0" r="4" fill="#17211f"/></g>
  <g id="magnet"><rect x="-150" y="-45" width="150" height="90" rx="8" fill="#2457a6"/><rect y="-45" width="150" height="90" rx="8" fill="#c8402b"/><text x="-75" y="16" class="mid l w">S</text><text x="75" y="16" class="mid l w">N</text></g>
  <path id="chain" d="M0 0l40 -24 40 24 40 -24 40 24 40 -24 40 24 40 -24 40 24" fill="none" stroke="#a3780f" stroke-width="12" stroke-linejoin="round" stroke-linecap="round"/>
</defs></svg>

<!-- 1 -->
<section id="s-pool" class="clip scene" data-scene="pool" data-track-index="0"><svg>
  <text x="120" y="150" class="s">VCE Chemistry, Units 3 and 4</text><text x="120" y="232" class="h">Fuels: fossil fuels and biofuels</text>
  <use href="#site"/><text x="960" y="630" class="mid l">Council pool</text>
  <g data-in="1:natural"><use href="#reservoir"/><text x="390" y="920" class="mid l w">Natural gas</text></g>
  <g data-in="2:rubbish"><use href="#mound"/><text x="1590" y="340" class="mid l bio">Rubbish tip</text></g>
  <g data-in="2:pipe"><use href="#landfill"/></g><g data-in="2:called"><text x="1405" y="665" class="mid l bio">Biogas</text></g>
  <g data-in="3:It's a gas" data-out="5">{{mol methane 860 815 0.8}}<text x="960" y="830" class="l">Methane, CH_4_, in both</text></g>
  <g data-in="4:both" data-out="5"><text x="960" y="885" class="l">Both give off CO_2_</text></g>
  <g data-in="5:renewable"><text x="1590" y="285" class="mid h2 bio">renewable</text></g>
  <g data-in="5:non-"><text x="390" y="1045" class="mid h2 fos">non-renewable</text></g>
  <g data-in="5:How"><text x="1260" y="850" class="mid h">Same molecule.</text><text x="1260" y="935" class="mid h">So what is different?</text></g>
</svg></section>

<!-- 2 -->
<section id="s-fuel" class="clip scene" data-scene="fuel" data-track-index="0"><svg>
  <g data-out="4"><text x="120" y="160" class="h">What is a fuel?</text>
    <g data-in="0:Petrol"><use href="#car" transform="translate(370 560) scale(1.35)"/><text x="370" y="670" class="mid l">Petrol</text></g>
    <g data-in="0:Gas"><path d="M820 590H1100" class="ln"/><path d="M880 560H1040" class="ln"/><g fill="#5b8fd0"><path id="jet" d="M0 0Q-18 -30 0 -74Q18 -30 0 0Z" transform="translate(890 548)"/><use href="#jet" x="35"/><use href="#jet" x="70"/><use href="#jet" x="105"/><use href="#jet" x="140"/></g><path d="M840 462H1080V400H840ZM1080 420H1180" class="ln" style="fill:#c3cbc6"/><text x="960" y="670" class="mid l">Gas</text></g>
    <g data-in="0:Wood"><use href="#flame" transform="translate(1550 560) scale(1.35)"/><path d="M1450 595L1650 550M1450 550L1650 595" stroke="#8a4b1f" stroke-width="26" stroke-linecap="round"/><text x="1550" y="670" class="mid l">Wood</text></g>
    <g class="hot"><g data-in="1:heat"><text x="960" y="735" class="mid h2 hot">heat</text></g><g data-in="1:movement"><text x="370" y="735" class="mid h2 hot">movement</text></g><g data-in="1:light"><text x="1550" y="735" class="mid h2 hot">light</text></g></g>
    <g data-in="2:A fuel"><text x="120" y="880" class="h2">Fuel: a substance that reacts to release useful energy</text></g>
    <g data-in="3:combustion"><text x="120" y="965" class="h2">Combustion: <tspan class="hot">burning</tspan>, which means reacting with oxygen</text></g></g>
  <g data-in="4" data-out="9"><text x="120" y="150" class="h">Methane burning, atom by atom</text>
    <g id="cb">{{CBONDS}}</g><g id="wb">{{WBONDS}}</g>
    <clipPath id="onlych4"><rect x="0" y="0" width="480" height="1080"/></clipPath><clipPath id="onlyo2"><rect x="480" y="0" width="1440" height="1080"/></clipPath>
    <g data-in="5"><g id="mghost" clip-path="url(#onlych4)">{{METHANE}}</g></g><g data-in="6:join" ><g id="mghost2" clip-path="url(#onlyo2)">{{METHANE}}</g></g>
    <g id="mfly">{{MFLY}}</g>
    <g data-in="5:We write"><text x="330" y="800" class="mid h2">CH_4_</text></g>
    <g data-in="6:join"><text x="480" y="800" class="mid h2">+</text><text x="640" y="800" class="mid h2">2O_2_</text><path d="M850 460H990" class="arrow"/></g>
    <g data-in="7"><path d="M790 784H930" class="arrow"/></g><g data-in="7:That's"><text x="1100" y="800" class="mid h2">CO_2_</text><text x="1300" y="440" class="mid s">carbon dioxide</text></g>
    <g data-in="7:that makes"><text x="1250" y="800" class="mid h2">+</text><text x="1410" y="800" class="mid h2">2H_2_O</text><text x="1305" y="708" class="mid s">water</text></g>
    <g data-in="8:Every"><text x="120" y="950" class="h2 bio">Same atoms, new partners</text></g></g>
  <g data-in="9" data-out="14"><text x="120" y="150" class="h">Where does the heat come from?</text>
    <g data-in="10:energy" data-out="13"><text x="120" y="270" class="h2">Breaking bonds releases energy</text></g>
    <path id="st1" d="M112 254H915" class="strike"/>
    <g data-in="11:Breaking" data-out="13"><text x="120" y="450" class="h2 bad">Breaking a bond</text><text x="120" y="510" class="l">costs energy</text></g>
    <g data-in="11:Think" data-out="13"><use href="#magnet" x="1100" y="460"/><g id="mag1"><use href="#magnet" x="1402" y="460"/></g></g>
    <g data-in="12" data-out="13"><text x="120" y="760" class="h2 bio">Making a bond</text><text x="120" y="820" class="l">gives energy out</text><use href="#magnet" x="1100" y="770"/><g id="mag2"><use href="#magnet" x="1402" y="770"/></g></g>
    <g data-in="13"><path d="M300 860H1500" class="ln"/></g>
    <g data-in="13:new bonds"><rect x="1000" y="300" width="260" height="556" fill="#0f7a6c"/><text x="1130" y="915" class="mid l">energy given out</text><text x="1130" y="965" class="mid s">making new bonds</text></g>
    <g data-in="13:cost to"><rect x="480" y="520" width="260" height="336" fill="#a8361f"/><text x="610" y="915" class="mid l">energy it cost</text><text x="610" y="965" class="mid s">breaking old bonds</text></g>
    <g data-in="13:That"><path d="M750 520H1420" stroke="#4c5a57" stroke-width="4" stroke-dasharray="14 12"/><path d="M1330 305V505" class="arrow" style="marker-start:url(#ai)"/><use href="#flame" transform="translate(1440 480) scale(.8)"/><text x="1510" y="425" class="h2 hot">the heat</text></g></g>
  <g data-in="14"><text x="120" y="160" class="h">The picture to keep</text></g>
  <g data-in="14:A fuel"><text x="180" y="520" class="h">fuel + oxygen</text><path d="M680 500H840" class="arrow" stroke-width="9"/><text x="890" y="520" class="h">CO_2_ + water</text></g>
  <g data-in="14:we get"><text x="1360" y="520" class="h">+ <tspan class="hot">energy</tspan></text><use href="#flame" transform="translate(1510 430) scale(.9)"/></g>
</svg></section>

<!-- 3 -->
<section id="s-fossil" class="clip scene" data-scene="fossil" data-track-index="0"><svg>
  <g data-out="2"><text x="120" y="160" class="h">Where do fuels come from?</text>
    <g data-in="1:Coal"><path d="M250 560L300 450 420 430 500 500 480 600 340 640Z" fill="#2b3533"/><path d="M300 450L370 520 500 500M370 520L340 640" fill="none" stroke="#5b6a75" stroke-width="6"/><text x="375" y="720" class="mid h2">Coal</text></g>
    <g data-in="1:natural"><use href="#flame" transform="translate(960 630) scale(1.4)"/><text x="960" y="720" class="mid h2">Natural gas</text></g>
    <g data-in="1:petrol"><use href="#car" transform="translate(1545 600) scale(1.2)"/><text x="1545" y="720" class="mid h2">Petrol</text></g>
    <g data-in="1:They're"><text x="960" y="900" class="mid h2 fos">Fossil fuels: made from things that used to be alive</text></g></g>
  <g data-in="2" data-out="4"><text x="120" y="130" class="h">How coal forms</text>
    <clipPath id="under"><rect x="0" y="520" width="1920" height="560"/></clipPath>
    <rect y="520" width="1920" height="560" fill="#cfc7ae"/>
    <g clip-path="url(#under)"><g id="strata"><rect y="80" width="1920" height="150" fill="#b7a781"/><rect y="230" width="1920" height="150" fill="#c5b68f"/><rect y="380" width="1920" height="140" fill="#a99767"/><g data-in="2:they die"><rect y="520" width="1920" height="70" fill="#5a4a2e"/></g><rect id="coal" y="520" width="1920" height="70" fill="#1f2624"/></g></g>
    <g data-in="2:Plants"><g id="plants"><use href="#cane" transform="translate(260 522)"/><use href="#cane" transform="translate(620 522) scale(1.15)"/><use href="#cane" transform="translate(1010 522) scale(.95)"/><use href="#cane" transform="translate(1390 522) scale(1.2)"/><use href="#cane" transform="translate(1690 522)"/></g></g>
    <g data-in="3:More"><text x="1780" y="610" class="end l">mud</text></g><g data-in="3:Then"><text x="1780" y="760" class="end l">more mud</text></g>
    <g data-in="3:buried"><text x="120" y="760" class="l">buried deep, squashed and heated</text></g><g data-in="3:What's"><text x="120" y="1015" class="h2 w">coal</text></g></g>
  <g data-in="4" data-out="6"><text x="120" y="130" class="h">Oil, natural gas and petrol</text>
    <g data-out="5"><rect y="300" width="1920" height="380" fill="#a9cbe2"/><rect y="680" width="1920" height="400" fill="#b7a781"/>
      <g id="plankton" fill="#0f7a6c"><circle cx="240" cy="380" r="9"/><circle cx="420" cy="470" r="7"/><circle cx="600" cy="360" r="8"/><circle cx="790" cy="500" r="9"/><circle cx="980" cy="400" r="7"/><circle cx="1150" cy="480" r="9"/><circle cx="1330" cy="370" r="8"/><circle cx="1500" cy="490" r="7"/><circle cx="1690" cy="410" r="9"/><circle cx="330" cy="560" r="7"/><circle cx="880" cy="590" r="8"/><circle cx="1420" cy="580" r="8"/></g>
      <g data-in="4:tiny"><text x="960" y="430" class="mid l">tiny living things in the sea</text></g><g data-in="4:similar"><path d="M560 900Q960 780 1360 900Q960 980 560 900Z" fill="#8a4b1f"/><text x="960" y="905" class="mid l w">oil and natural gas</text></g></g>
    <g data-in="5:separated"><rect x="220" y="430" width="240" height="330" rx="20" fill="#2b3533"/><text x="340" y="610" class="mid l w">crude oil</text><path d="M490 595H680" class="arrow"/><text x="585" y="555" class="mid s">separate</text>
      <rect x="730" y="430" width="260" height="75" fill="#e0a526"/><text x="860" y="482" class="mid l">petrol</text><rect x="730" y="520" width="260" height="75" fill="#c98f3a"/><rect x="730" y="605" width="260" height="75" fill="#9a6426"/><rect x="730" y="690" width="260" height="70" fill="#5a4a2e"/><text x="860" y="820" class="mid s">other fuels and oils</text></g>
    <g data-in="5:molecules"><g>{{mol octane 1180 560 0.95}}</g><text x="1460" y="720" class="mid s">one molecule found in petrol</text><text x="1460" y="780" class="mid l">only carbon and hydrogen</text></g></g>
  <g data-in="6" data-out="8"><text x="120" y="150" class="h">Millions of years</text>
    <g data-in="7:If one"><text x="120" y="270" class="h2">1 step = 1 year</text><circle cx="200" cy="600" r="16" fill="#17211f"/><text x="200" y="680" class="mid l">today</text></g>
    <g data-in="7:pyramids"><path d="M205 580L300 430" class="ln" stroke-width="4"/><path d="M270 420L330 330 390 420Z" fill="#d8b45a"/><text x="410" y="380" class="l">the pyramids</text><text x="410" y="430" class="s">about 4500 years: a few kilometres</text></g>
    <path id="walk" d="M200 600H1300" stroke="#8a4b1f" stroke-width="12" stroke-linecap="round"/>
    <g data-in="7:Sydney"><circle cx="1300" cy="600" r="16" fill="#8a4b1f"/><text x="1300" y="680" class="mid l">1 million years</text><text x="1300" y="730" class="mid s">Melbourne to Sydney</text></g>
    <g data-in="7:very long"><path d="M1330 600H1800" class="arrow af" stroke-width="12" stroke-dasharray="4 26"/></g><g data-in="7:plants"><text x="1800" y="510" class="end l fos">the plants that made coal:</text><text x="1800" y="560" class="end s">hundreds of times further</text></g></g>
  <g data-in="8"><text x="120" y="150" class="h">Spending what took ages to save</text></g>
  <g data-in="8:still making"><text x="120" y="300" class="l">Formed</text><rect class="bar" data-at="8:still making" x="420" y="255" width="1300" height="70" fill="#8a4b1f"/><text x="450" y="304" class="l w">an enormous amount of time</text></g>
  <g data-in="8:burn"><text x="120" y="410" class="l">Burnt</text><rect x="420" y="365" width="10" height="70" fill="#d9822b"/><text x="455" y="414" class="l">one year</text></g>
  <g data-in="9:bank"><rect x="420" y="510" width="1300" height="230" rx="14" fill="#e3e1d6"/><text x="470" y="585" class="l">Earth's fuel account</text></g>
  <g data-in="9:one cent"><text x="470" y="650" class="s">paid in, each century</text><text x="1670" y="650" class="end l bio">+ 1 cent</text></g>
  <g data-in="9:once"><text x="470" y="705" class="s">spent</text><text x="1670" y="705" class="end l bad">− everything</text></g>
  <g data-in="10:That's"><text x="120" y="880" class="h fos">Non-renewable</text></g><g data-in="10:It means"><text x="120" y="960" class="h2">forms far more slowly than we use it</text></g>
</svg></section>

<!-- 4 -->
<section id="s-renewable" class="clip scene" data-scene="renewable" data-track-index="0"><svg>
  <g data-out="3"><text x="120" y="150" class="h">A fuel you can grow again</text><path d="M0 600H1920V680H0Z" fill="#b7a781"/>
    <g data-in="1:sugar"><g id="crop"><use href="#cane" transform="translate(200 602)"/><use href="#cane" transform="translate(380 602)"/><use href="#cane" transform="translate(560 602)"/><use href="#cane" transform="translate(740 602)"/><use href="#cane" transform="translate(920 602)"/></g></g>
    <g data-in="1:burn"><path d="M1090 500H1290" class="arrow"/><use href="#flame" transform="translate(1420 560) scale(1.2)"/><text x="1500" y="480" class="l">fuel</text><text x="1500" y="530" class="s">burnt this year</text></g>
    <g data-in="1:next"><text x="560" y="655" class="mid l">next season: another crop</text></g>
    <g data-in="2"><text x="120" y="790" class="h bio">Biofuel</text><text x="420" y="790" class="h2">a fuel made from biomass</text></g><g data-in="2:biomass just"><text x="120" y="870" class="l">Biomass: material from things alive now, or very recently</text></g>
    <g class="l bio"><g data-in="2:Crops"><text x="120" y="960" class="h2 bio">crops</text></g><g data-in="2:Food"><text x="370" y="960" class="h2 bio">food scraps</text></g><g data-in="2:Manure"><text x="760" y="960" class="h2 bio">manure</text></g><g data-in="2:Used"><text x="1050" y="960" class="h2 bio">used cooking oil</text></g></g></g>
  <g data-in="3" data-out="6"><text x="120" y="150" class="s">Learn this one nearly word for word</text>
    <g data-in="4"><text x="120" y="260" class="big bio">Renewable</text></g>
    <g data-in="4:replaced"><text x="120" y="370" class="h2">can be replaced by <tspan id="np">natural processes</tspan></text></g><g data-in="4:within"><text x="120" y="440" class="h2">within a <tspan id="st">relatively short period of time</tspan></text></g>
    <g data-in="5:If you"><path d="M160 780H1780" class="arrow" stroke-width="6"/><path d="M240 765V795M840 765V795M1440 765V795" class="ln" stroke-width="6"/><text x="240" y="850" class="mid s">1 year</text><text x="840" y="850" class="mid s">1000 years</text><text x="1440" y="850" class="mid s">1 million years</text><text x="160" y="910" class="s">Time to form (each large step is 1000 times longer)</text>
      <rect x="180" y="720" width="120" height="46" rx="8" fill="#0f7a6c"/><text x="160" y="640" class="l bio">Biofuels</text><text x="160" y="692" class="s">natural, and quick</text></g>
    <g data-in="5:because"><rect x="1440" y="720" width="300" height="46" rx="8" fill="#8a4b1f"/><text x="1740" y="640" class="end l fos">Fossil fuels</text><text x="1740" y="692" class="end s">natural, but far too slow</text></g></g>
  <g data-in="6" data-out="9"><text x="120" y="150" class="h">Two mix-ups to avoid</text>
    <g data-in="7:Renewable"><text x="120" y="330" class="h2">Renewable means reusable</text></g><path id="st2" d="M112 314H790" class="strike"/>
    <g data-in="7:When"><text x="120" y="405" class="l">Burn a litre and that litre is gone.</text></g><g data-in="7:What"><text x="120" y="465" class="l bio">It is the supply that gets renewed.</text></g>
    <g data-in="8:Renewable"><text x="120" y="640" class="h2">Renewable means clean</text></g><path id="st3" d="M112 624H700" class="strike"/>
    <g data-in="8:A renewable"><text x="120" y="715" class="l">A renewable fuel can still give off CO_2_.</text></g><g data-in="8:Those"><text x="120" y="775" class="l bio">These are two separate questions:</text></g>
    <g data-in="8:Can we"><text x="120" y="880" class="h2">Can we replace it?</text></g><g data-in="8:And, what"><text x="700" y="880" class="h2">What does it do to the air?</text></g></g>
  <g data-in="9"><text x="120" y="150" class="h">Back to the puzzle</text></g>
  <g data-in="9"><path d="M960 260V760" class="rule"/></g>
  <g data-in="10:underground"><text x="500" y="330" class="mid h2 fos">Natural gas</text>{{mol methane 500 500 1.1}}</g><g data-in="10:millions"><text x="500" y="700" class="mid l">took millions of years to form</text></g>
  <g data-in="10:The methane from the tip"><text x="1420" y="330" class="mid h2 bio">Biogas</text>{{mol methane 1420 500 1.1}}</g><g data-in="10:being made"><text x="1420" y="700" class="mid l">being made right now</text></g>
  <g data-in="11"><text x="960" y="870" class="mid h">Same molecule</text></g><g data-in="11:What's"><text x="960" y="950" class="mid h2">different source, and different speed</text></g>
</svg></section>

<!-- 5 -->
<section id="s-three" class="clip scene" data-scene="three" data-track-index="0"><svg>
  <g data-out="1"><text x="120" y="160" class="h">Three biofuels to know</text>
    <g data-in="0:for each"><text x="120" y="330" class="l">For each one, ask:</text></g><g data-in="0:What's"><text x="120" y="440" class="h2 bio">What is it made from?</text></g><g data-in="0:how is"><text x="120" y="530" class="h2 bio">How is it made?</text></g></g>
  <g data-in="1" data-out="7"><text x="120" y="150" class="h">1. Biogas</text>
    <path d="M0 620H1920V1080H0Z" fill="#e3e1d6"/><path d="M140 620Q300 330 600 310T1100 620V880H140Z" fill="#8c7a55"/>
    <g data-in="2:Food"><g transform="translate(-1724 130) scale(1.35)"><use href="#bits"/></g><g transform="translate(-1360 110) scale(1.35)"><use href="#bits"/></g><g transform="translate(-1540 -70) scale(1.35)"><use href="#bits"/></g></g>
    <g data-in="2:It gets"><path d="M140 620Q300 330 600 310T1100 620" fill="none" stroke="#5a4a2e" stroke-width="44" stroke-linecap="round"/></g><g data-in="2:there's"><text x="620" y="955" class="mid l">buried, so no oxygen</text></g>
    <g data-in="3"><use href="#germ" x="330" y="690"/><use href="#germ" x="480" y="560"/><use href="#germ" x="620" y="720"/><use href="#germ" x="760" y="570"/><use href="#germ" x="880" y="740"/><use href="#germ" x="540" y="820"/><use href="#germ" x="250" y="800"/><use href="#germ" x="960" y="640"/><text x="1180" y="700" class="l">bacteria feed on the waste</text><path d="M1165 690H1010" class="arrow"/></g>
    <g data-in="3:give"><g id="bub" fill="#0f7a6c"><circle cx="420" cy="300" r="15"/><circle cx="560" cy="260" r="19"/><circle cx="690" cy="290" r="14"/><circle cx="800" cy="330" r="18"/><circle cx="620" cy="215" r="13"/></g><text x="860" y="260" class="h2 bio">gas</text></g>
    <g data-in="4"><text x="1180" y="330" class="h2">Anaerobic digestion</text></g><g data-in="4:Digestion"><text x="1180" y="400" class="s">digestion: bacteria digest the waste</text></g><g data-in="4:Anaerobic"><text x="1180" y="455" class="s">anaerobic: without oxygen</text></g>
    <g data-in="5:sealed"><path d="M1190 800H1390V920H1190ZM1190 800Q1290 740 1390 800" class="ln" style="fill:#c3cbc6"/><text x="1420" y="850" class="l">or in a sealed tank</text><text x="1420" y="902" class="s">with manure or sewage</text></g>
    <g data-in="6"><rect x="1180" y="510" width="390" height="70" fill="#0f7a6c"/><text x="1200" y="559" class="l w">methane</text><rect x="1570" y="510" width="210" height="70" fill="#5b6a75"/><text x="1590" y="559" class="l w">CO_2_</text></g></g>
  <g data-in="7" data-out="10"><text x="120" y="150" class="h">2. Biodiesel</text>
    <g data-in="7:plant"><text x="120" y="290" class="h2">plant oils</text></g><g data-in="7:animal"><text x="440" y="290" class="h2">animal fats</text></g><g data-in="7:Even"><text x="800" y="290" class="h2">old frying oil</text></g>
    <g data-in="8"><path d="M230 440V760" stroke="#5b6a75" stroke-width="26" stroke-linecap="round"/><use href="#chain" x="250" y="455"/><use href="#chain" x="250" y="610"/><use href="#chain" x="250" y="765"/><text x="400" y="870" class="mid l">big and bulky</text><text x="400" y="922" class="mid s">too thick for an engine</text></g>
    <g data-in="8:methanol"><path d="M680 605H960" class="arrow"/><text x="820" y="565" class="mid l">+ methanol</text></g>
    <g data-in="8:smaller"><use href="#chain" x="1090" y="455"/><use href="#chain" x="1090" y="610"/><use href="#chain" x="1090" y="765"/><g fill="#0f7a6c"><circle cx="1085" cy="455" r="16"/><circle cx="1085" cy="610" r="16"/><circle cx="1085" cy="765" r="16"/></g><path d="M1600 470V740" stroke="#5b6a75" stroke-width="26" stroke-linecap="round"/><text x="1250" y="870" class="mid l bio">smaller and runnier</text><text x="1250" y="922" class="mid s">biodiesel</text><text x="1600" y="870" class="mid s">glycerol</text></g>
    <g data-in="9"><text x="820" y="685" class="mid h2 bio" font-size="44" style="font-size:40px">transesterification</text></g></g>
  <g data-in="10" data-out="11"><text x="120" y="150" class="h">3. Bioethanol</text>
    <g data-in="10:Ethanol"><g>{{mol ethanol 1330 520 1.25}}</g><text x="1430" y="700" class="mid l bio">ethanol</text><text x="1430" y="752" class="mid s">the alcohol in beer and wine</text></g>
    <g data-in="10:We take"><use href="#cane" transform="translate(280 610) scale(1.1)"/><text x="330" y="700" class="mid l">sugar</text><path d="M480 520H660" class="arrow"/></g><g data-in="10:give"><use href="#yeast" transform="translate(800 500) scale(1.5)"/><use href="#yeast" transform="translate(880 580)"/><text x="820" y="700" class="mid l">yeast</text><path d="M980 520H1180" class="arrow"/></g></g>
  <g data-in="11"><text x="120" y="160" class="h">Three biofuels to know</text><text x="120" y="290" class="s">Made from</text><text x="760" y="290" class="s">Process</text><text x="1420" y="290" class="s">Fuel</text><path d="M120 320H1800M120 520H1800M120 720H1800" class="rule"/>
    <g class="dim"><text x="120" y="435" class="l">Organic waste</text><path d="M530 422H700" class="arrow"/><text x="760" y="435" class="l">Anaerobic digestion</text><path d="M1200 422H1360" class="arrow"/><text x="1420" y="435" class="l bio">Biogas</text>
      <text x="120" y="635" class="l">Plant oils, animal fats</text><path d="M600 622H700" class="arrow"/><text x="760" y="635" class="l">Transesterification</text><path d="M1200 622H1360" class="arrow"/><text x="1420" y="635" class="l bio">Biodiesel</text></g>
    <text x="120" y="835" class="l">Sugars</text><path d="M530 822H700" class="arrow"/><text x="760" y="835" class="l">Fermentation</text><path d="M1200 822H1360" class="arrow"/><text x="1420" y="835" class="l bio">Bioethanol</text></g>
</svg></section>

<!-- 6 -->
<section id="s-ferment" class="clip scene" data-scene="ferment" data-track-index="0"><svg>
  <g data-out="1"><text x="120" y="130" class="h2">Bioethanol, step by step</text><use href="#cane" transform="translate(300 640) scale(1.4)"/><g data-in="0:Sugar cane"><text x="360" y="730" class="mid l">sugar cane, wheat</text></g><g data-in="0:Out"><path d="M640 520H900" class="arrow"/><text x="960" y="540" class="h">glucose</text><text x="960" y="600" class="s">a simple sugar</text></g></g>
  <g data-in="1" data-out="4"><text x="120" y="130" class="h2">Bioethanol, step by step</text><g transform="translate(0 40)">{{GLUCOSE}}</g><text x="430" y="860" class="mid h2">C_6_H_12_O_6_</text>
    <g data-out="2"><g data-in="1:Six"><text x="900" y="400" class="h2">6 carbons</text></g><g data-in="1:twelve"><text x="900" y="490" class="h2">12 hydrogens</text></g><g data-in="1:six"><text x="900" y="580" class="h2">6 oxygens</text></g></g>
    <g data-in="2"><path d="M960 330V800Q960 830 990 830H1650Q1680 830 1680 800V330" class="ln"/><path d="M964 420H1676V800Q1676 826 1650 826H990Q964 826 964 800Z" fill="#dcebf4"/><text x="1320" y="900" class="mid l">glucose dissolved in water, plus yeast</text></g>
    <g data-in="2:add yeast"><g id="yeasts"><use href="#yeast" transform="translate(1090 700)"/><use href="#yeast" transform="translate(1260 760)"/><use href="#yeast" transform="translate(1420 690)"/><use href="#yeast" transform="translate(1570 750)"/><use href="#yeast" transform="translate(1180 590)"/><use href="#yeast" transform="translate(1520 580)"/></g></g>
    <g data-in="3:An enzyme"><text x="960" y="250" class="l bio">Enzyme: speeds up one particular reaction</text><path d="M1270 470a80 80 0 1 0 110 0l-30 34h-50Z" fill="#0f7a6c"/></g><g data-in="3:these"><path d="M1325 440l34 20v38l-34 20-34-20v-38Z" fill="#e0a526" stroke="#8a6410" stroke-width="5"/><text x="1405" y="475" class="s">glucose fits in</text></g></g>
  <g data-in="4" data-out="7"><text x="120" y="150" class="h">The conditions, and why</text>
    <g data-in="5"><text x="120" y="310" class="h2 bio">No oxygen</text></g><g data-in="5:If yeast"><text x="620" y="310" class="l">with oxygen: glucose</text><path d="M1060 297H1180" class="arrow"/><text x="1220" y="310" class="l">CO_2_ + water</text></g><g data-in="5:no fuel"><text x="1530" y="310" class="l bad">no fuel</text></g>
    <path d="M120 400H1800" class="rule"/>
    <g data-in="6"><text x="120" y="520" class="h2 bio">Warm: 30–35 °C</text><path d="M240 720H1680" stroke="#c3cbc6" stroke-width="40" stroke-linecap="round"/><path d="M880 720H1050" stroke="#0f7a6c" stroke-width="40"/><text x="965" y="665" class="mid l bio">30–35 °C</text></g>
    <g data-in="6:Too cold"><text x="240" y="665" class="l" fill="#2f6a90">too cold</text><text x="240" y="810" class="s">the reaction crawls</text></g><g data-in="6:Too hot"><text x="1680" y="665" class="end l bad">too hot</text><text x="1680" y="810" class="end s">enzymes lose their shape and stop working</text></g>
    <g data-in="6:reaction"><g id="slow"><use href="#yeast" transform="translate(300 720) scale(.7)"/></g></g></g>
  <g data-in="7"><text x="120" y="110" class="h2">What comes out</text></g>
  <g id="react"><g id="pbonds">{{PBONDS}}</g><g data-in="7"><g id="ghost">{{GLUCOSE}}</g><g id="flying">{{GFLY}}</g></g></g>
  <g data-in="7"><path d="M725 440H880" class="arrow"/><text x="800" y="395" class="mid s">yeast</text><text x="800" y="505" class="mid s">no oxygen</text><text x="430" y="790" class="mid h2">C_6_H_12_O_6_(aq)</text></g>
  <g data-in="7:splits"><path d="M745 774H855" class="arrow"/></g><g data-in="7:two molecules of ethanol"><text x="1125" y="790" class="mid h2">2C_2_H_5_OH(aq)</text></g><g data-in="7:two molecules of carbon"><text x="1375" y="790" class="mid h2">+</text><text x="1580" y="790" class="mid h2">2CO_2_(g)</text></g>
  <g data-in="8:puts" data-out="9"><text x="1800" y="900" class="end s">these are the bubbles in bread dough</text></g>
  <g data-in="10"><text x="430" y="890" class="mid l">6 C</text></g><g data-in="10:each ethanol"><text x="1125" y="890" class="mid l">2 × 2 = 4</text></g><g data-in="10:each carbon"><text x="1580" y="890" class="mid l">2 × 1 = 2</text></g><g data-in="10:Four and"><text x="1800" y="890" class="end l bio">6</text></g>
  <g data-in="11:Twelve"><text x="430" y="950" class="mid l">12 H</text></g><g data-in="11:All"><text x="1125" y="950" class="mid l">2 × 6 = 12</text></g><g data-in="11:Good"><text x="1800" y="950" class="end l bio">12</text></g>
  <g data-in="12:Six"><text x="430" y="1010" class="mid l">6 O</text></g><g data-in="12:One in"><text x="1125" y="1010" class="mid l">2 × 1 = 2</text></g><g data-in="12:two in"><text x="1580" y="1010" class="mid l">2 × 2 = 4</text></g><g data-in="12:Six again"><text x="1800" y="1010" class="end l bio">6</text></g>
  <g data-in="12:It bal"><text x="800" y="950" class="mid l bio">balanced</text></g>
</svg></section>

<!-- 7 -->
<section id="s-moles" class="clip scene" data-scene="moles" data-track-index="0"><svg>
  <text x="120" y="150" class="h">How much ethanol do you get?</text><text x="120" y="230" class="h2">C_6_H_12_O_6_</text><path d="M345 214H525" class="arrow"/><text x="560" y="230" class="h2">2C_2_H_5_OH + 2CO_2_</text>
  <g data-in="1"><text x="430" y="410" class="mid h bio">90 g</text><text x="430" y="465" class="mid l">glucose</text></g><g data-in="1:How"><text x="1490" y="465" class="mid l">ethanol</text></g><g data-in="1:How" data-out="6:forty"><text x="1490" y="410" class="mid h">? g</text></g>
  <g data-in="2:The equation" data-out="3"><text x="960" y="620" class="mid h2">The equation counts molecules, not grams.</text></g>
  <g data-in="3" data-out="4"><text x="960" y="740" class="mid h2">1 dozen = 12 things</text><text x="960" y="820" class="mid h2 bio">1 mole = a set, enormous number of things</text></g>
  <g data-in="3:one mole"><text x="480" y="560" class="l">1 mole of glucose</text><text x="480" y="610" class="l">weighs 180 g</text></g>
  <g id="a1"><g data-in="4"><path d="M430 500V730" class="arrow ab"/></g></g><g data-in="4:half of"><text x="395" y="630" class="end l bio">÷ 180</text></g>
  <g data-in="4:We've"><text x="430" y="820" class="mid h">0.5 mol</text><text x="430" y="875" class="mid l">glucose</text></g>
  <g id="a2"><g data-in="5:Every"><path d="M640 800H1270" class="arrow ab"/><text x="955" y="770" class="mid l bio">× 2</text><text x="955" y="855" class="mid s">each glucose gives two ethanols</text></g></g>
  <g data-in="5:one whole"><text x="1490" y="820" class="mid h">1 mol</text><text x="1490" y="875" class="mid l">ethanol</text></g>
  <g id="a3"><g data-in="6"><path d="M1490 740V500" class="arrow ab"/><text x="1530" y="630" class="l bio">× 46</text></g></g><g data-in="6:forty"><text x="1490" y="410" class="mid h bio">46 g</text></g>
  <g data-in="7:Grams" data-out="8"><text x="120" y="985" class="l">grams to moles</text></g><g data-in="7:Use" data-out="8"><text x="790" y="985" class="l">use the ratio</text></g><g data-in="7:Then" data-out="8"><text x="1400" y="985" class="l">moles to grams</text></g>
  <g id="massbar"><rect x="120" y="925" width="859" height="80" fill="#0f7a6c"/><text x="145" y="979" class="l w">46 g ethanol</text></g>
  <g data-in="8:It floated"><rect x="979" y="925" width="821" height="80" fill="#5b6a75"/></g><g data-in="8:Forty"><text x="1004" y="979" class="l w">44 g carbon dioxide</text></g><g data-in="8:And forty"><text x="960" y="1050" class="mid l">46 + 44 = 90 g</text></g>
</svg></section>

<!-- 8 -->
<section id="s-distil" class="clip scene" data-scene="distil" data-track-index="0"><svg>
  <text x="120" y="150" class="h">Why distil the mixture?</text><path d="M215 330V890Q215 920 245 920H730Q760 920 760 890V330" class="ln"/>{{DOTS}}
  <g data-in="1:builds" data-out="5"><circle cx="232" cy="262" r="17" fill="#0f7a6c"/><text x="265" y="275" class="l bio">ethanol</text></g><g data-in="0"><circle cx="232" cy="1000" r="17" fill="#a9cbe2"/><text x="265" y="1013" class="l">water</text></g>
  <g data-out="3"><g data-in="1"><g id="sick"><use href="#yeast" transform="translate(1000 420) scale(1.3)"/><use href="#yeast" transform="translate(1200 480) scale(1.3)"/><use href="#yeast" transform="translate(1400 410) scale(1.3)"/></g><text x="940" y="610" class="l">Yeast is poisoned by the ethanol it makes</text></g>
    <g data-in="2"><text x="940" y="750" class="h bio">about 15% ethanol</text><text x="940" y="805" class="s">the yeast stops here</text></g><g data-in="2:The other"><text x="940" y="910" class="h" fill="#2f6a90">about 85% water</text></g><g data-in="2:And you"><text x="940" y="965" class="s">too wet to run an engine</text></g></g>
  <g data-in="3:You look" data-out="4"><text x="940" y="500" class="h2">What is different about them?</text></g>
  <g data-in="4"><path d="M960 330V920" class="ln"/><text x="960" y="290" class="mid s">Boiling point</text></g><g data-in="4:Ethanol"><path d="M940 700H980" stroke="#0f7a6c" stroke-width="10" stroke-linecap="round"/><text x="1005" y="715" class="h2 bio">78 °C</text><text x="1005" y="762" class="s">ethanol</text></g><g data-in="4:Water"><path d="M940 440H980" stroke="#3f7fa8" stroke-width="10" stroke-linecap="round"/><text x="1005" y="455" class="h2" fill="#2f6a90">100 °C</text><text x="1005" y="502" class="s">water</text></g>
  <g data-in="5"><use href="#flame" transform="translate(440 1058) scale(.85)"/><use href="#flame" transform="translate(560 1058) scale(.85)"/></g>
  <g data-in="5:The ethanol"><path d="M1305 550V760Q1305 790 1335 790H1660Q1690 790 1690 760V550" class="ln"/></g>
  <g data-in="6:cool"><text x="1497" y="510" class="mid s">cooled back to a liquid</text></g><g data-in="6:A much"><text x="1497" y="850" class="mid l bio">much stronger ethanol</text></g>
  <g data-in="7:That's"><text x="940" y="150" class="h bio">Distillation</text></g><g data-in="7:fractional"><text x="1497" y="905" class="mid s">repeated in a tall column:</text><text x="1497" y="955" class="mid l">fractional distillation</text></g>
  <g data-in="8:We had"><text x="640" y="1030" class="h2 hot">Heating this uses energy too</text></g>
</svg></section>

<!-- 9 -->
<section id="s-energy" class="clip scene" data-scene="energy" data-track-index="0"><svg>
  <g data-out="3"><text x="120" y="150" class="h">Comparing fuels fairly</text><g data-in="0:exactly"><rect x="200" y="470" width="110" height="110" rx="10" fill="#8a4b1f"/><text x="255" y="540" class="mid l w">1 g</text><path d="M350 525H500" class="arrow"/><use href="#flame" transform="translate(600 590)"/></g><g data-in="0:how much"><text x="700" y="545" class="h">? kJ</text></g>
    <g data-in="1"><text x="120" y="290" class="h2">Energy per gram, in kJ g^−1^</text></g><g data-in="1:one kilojoule"><path d="M1240 400V600Q1240 640 1280 640H1440Q1480 640 1480 600V400M1480 440Q1570 440 1570 510T1480 580" class="ln"/><rect x="1246" y="460" width="228" height="174" rx="30" fill="#7fb3d6"/><text x="1405" y="720" class="mid l">1 kJ warms a cup of water</text></g><g data-in="1:about one"><text x="1405" y="775" class="mid l hot">by about 1 °C</text></g>
    <g data-in="2"><text x="120" y="920" class="l">All the values are in the VCE Chemistry Data Book. Learn to use them.</text></g></g>
  <g data-in="3" data-out="6"><text x="120" y="150" class="h">Energy released by each gram</text><text x="120" y="215" class="s">Heat of combustion in kJ g^−1^, VCE Chemistry Data Book</text><path d="M480 262V798" class="ln" stroke-width="5"/>
    <text x="450" y="318" class="end l">Natural gas</text><rect class="bar" data-at="3:fifty" x="483" y="270" width="1080" height="72" fill="#8a4b1f"/><g data-in="3:fifty" data-lag="0.6"><text x="1585" y="323" class="h2">54</text></g>
    <g data-in="3:Petrol"><text x="450" y="426" class="end l">Petrol</text></g><rect class="bar" data-at="3:forty" x="483" y="378" width="900" height="72" fill="#8a4b1f"/><g data-in="3:forty" data-lag="0.6"><text x="1405" y="431" class="h2">45</text></g>
    <g data-in="4:Biodiesel"><text x="450" y="534" class="end l">Biodiesel</text></g><rect class="bar" data-at="4:thirty" x="483" y="486" width="740" height="72" fill="#0f7a6c"/><g data-in="4:thirty" data-lag="0.6"><text x="1245" y="539" class="h2">about 37</text></g>
    <g data-in="4:Bioethanol"><text x="450" y="642" class="end l">Bioethanol</text></g><rect class="bar" data-at="4:twenty" x="483" y="594" width="594" height="72" fill="#0f7a6c"/><g data-in="4:twenty" data-lag="0.6"><text x="1099" y="647" class="h2">29.7</text></g>
    <g data-in="4:And biogas"><text x="450" y="750" class="end l">Biogas</text></g><rect class="bar" data-at="4:fourteen" x="483" y="702" width="280" height="72" fill="#0f7a6c"/><rect class="bar" data-at="4:fourteen to" x="763" y="702" width="200" height="72" fill="url(#hatch)"/><g data-in="4:fourteen" data-lag="0.9"><text x="985" y="755" class="h2">14–24</text></g>
    <g data-in="5"><text x="120" y="930" class="h2 bio">The biofuels are all lower. Why?</text></g></g>
  <g data-in="6" data-out="11"><text x="120" y="150" class="h">Why biofuels give less per gram</text>
    <text x="120" y="330" class="l">Ethanol</text>{{mol ethanol 620 320 1}}<g data-in="6:oxygen"><circle cx="796" cy="290" r="46" fill="none" stroke="#b4530f" stroke-width="8"/></g><g data-in="6:You could"><text x="1000" y="310" class="l hot">already “a little bit burnt”</text></g><g data-in="6:That oxygen"><text x="1000" y="362" class="s">the oxygen adds mass but cannot burn</text></g>
    <g data-in="7"><path d="M120 425H1800" class="rule"/><text x="120" y="560" class="l">Petrol</text>{{mol octane 400 550 0.9}}</g><g data-in="7:all of"><text x="1160" y="540" class="l">all carbon and hydrogen</text><text x="1160" y="592" class="s">so all of its mass can burn</text></g>
    <g data-in="8"><path d="M120 670H1800" class="rule"/><text x="120" y="830" class="l">Biogas</text>{{mol methane 480 820 0.75}}{{mol methane 680 820 0.75}}</g><g data-in="8:that carbon"><g id="ride">{{mol co2 900 820 0.85}}</g></g><g data-in="8:Carbon dioxide doesn't"><text x="1060" y="810" class="l">CO_2_ does not burn</text></g><g data-in="9"><text x="1060" y="862" class="s">part of every gram is along for the ride</text></g>
    <g data-in="10"><text x="120" y="985" class="l">More methane: nearer 24 kJ g^−1^.</text></g><g data-in="10:some makes"><text x="860" y="985" class="l">Less methane: nearer 14 kJ g^−1^.</text></g></g>
  <g data-in="11"><text x="120" y="150" class="h">What it means at the pump</text></g>
  <g data-in="12"><text x="120" y="330" class="h">45</text></g><g data-in="12:divide"><text x="230" y="330" class="h">÷ 29.7</text></g><g data-in="12:You get"><text x="480" y="330" class="h bio">≈ 1.5</text></g>
  <g data-in="13:ten"><use href="#car" transform="translate(290 620)"/><rect class="bar" data-at="13:ten" x="520" y="540" width="600" height="96" fill="#8a4b1f"/><text x="550" y="602" class="l w">10 kg petrol</text></g>
  <g data-in="13:fifteen"><use href="#car" transform="translate(290 820)"/><rect class="bar" data-at="13:fifteen" x="520" y="740" width="900" height="96" fill="#0f7a6c"/><text x="550" y="802" class="l w">about 15 kg ethanol</text></g><g data-in="13:just as"><text x="1460" y="705" class="l">same distance</text></g>
</svg></section>

<!-- 10 -->
<section id="s-carbon" class="clip scene" data-scene="carbon" data-track-index="0"><svg>
  <g data-out="2"><text x="120" y="150" class="h">Both give off CO_2_. So what is the difference?</text>
    <g data-in="0:burning ethanol"><use href="#car" transform="translate(620 480) scale(1.5)"/><text x="620" y="600" class="mid l bio">ethanol</text><g fill="#8d958c"><circle cx="350" cy="455" r="26"/><circle cx="290" cy="430" r="34"/><circle cx="215" cy="405" r="42"/></g><text x="250" y="330" class="mid l">CO_2_</text></g>
    <g data-in="0:burning petrol"><use href="#car" transform="translate(1470 480) scale(1.5)"/><text x="1470" y="600" class="mid l fos">petrol</text><g fill="#8d958c"><circle cx="1200" cy="455" r="26"/><circle cx="1140" cy="430" r="34"/><circle cx="1065" cy="405" r="42"/></g><text x="1100" y="330" class="mid l">CO_2_</text></g>
    <g data-in="1:ask"><text x="960" y="820" class="mid h2">Where was that carbon before?</text></g></g>
  <g data-in="2" data-out="7"><text x="120" y="140" class="h">Think of carbon as water in a pool</text>
    <path d="M0 520H700V760Q700 790 730 790H1190Q1220 790 1220 760V520H1920V1080H0Z" fill="#e3e1d6"/><path d="M0 520H700M1220 520H1920" stroke="#8d958c" stroke-width="6"/>
    <rect id="level" x="703" y="600" width="514" height="187" rx="26" fill="#7fb3d6"/><path d="M700 600H1220" stroke="#17211f" stroke-width="4" stroke-dasharray="12 12"/>
    <g data-in="2:is all"><text x="960" y="700" class="mid l">carbon in the air</text><text x="960" y="750" class="mid l">and in living things</text></g>
    <g data-in="3"><text x="345" y="240" class="mid h2 bio">Biofuel: the pump</text><path d="M720 640H420Q360 640 360 580V420Q360 360 420 360H760Q800 360 800 400V560" fill="none" stroke="#0f7a6c" stroke-width="18" stroke-linecap="round"/></g>
    <path id="flow" d="M720 640H420Q360 640 360 580V420Q360 360 420 360H760Q800 360 800 400V560" fill="none" stroke="#cfe5e0" stroke-width="7" stroke-linecap="round" stroke-dasharray="6 34"/>
    <g data-in="3"><circle cx="360" cy="500" r="62" fill="#0f7a6c"/><text x="360" y="512" class="mid s w" style="fill:#fff">pump</text></g>
    <g data-in="3:A plant"><text x="120" y="720" class="s">plants took it in, burning</text><text x="120" y="770" class="s">puts it back</text></g><g data-in="4:level"><text x="120" y="870" class="l bio">level stays about the same</text></g>
    <g data-in="5"><text x="1560" y="240" class="mid h2 fos">Fossil fuel: the hose</text></g><g data-in="5:It was"><rect x="1400" y="830" width="400" height="110" rx="12" fill="#8a4b1f"/><text x="1600" y="898" class="mid l w">locked underground</text></g>
    <g data-in="6:That's someone"><path d="M1600 830V420Q1600 370 1550 370H1200Q1150 370 1150 420V560" fill="none" stroke="#8a4b1f" stroke-width="18" stroke-linecap="round"/></g><path id="flow2" d="M1600 830V420Q1600 370 1550 370H1200Q1150 370 1150 420V560" fill="none" stroke="#f0d9c8" stroke-width="7" stroke-linecap="round" stroke-dasharray="6 34"/>
    <g data-in="6:The level"><text x="960" y="900" class="mid h2 fos">level goes up</text><text x="960" y="955" class="mid s">and stays up</text></g></g>
  <g data-in="7" data-out="9"><text x="120" y="150" class="h">Is a biofuel carbon neutral?</text>
    <g data-in="7:the carbon dioxide it"><rect x="420" y="380" width="380" height="300" fill="#8d958c"/><text x="610" y="545" class="mid l w">CO_2_ given off</text></g><g data-in="7:balanced"><text x="960" y="550" class="mid big">=</text></g><g data-in="7:the carbon dioxide the"><rect x="1120" y="380" width="380" height="300" fill="#0f7a6c"/><text x="1310" y="545" class="mid l w">CO_2_ taken in</text></g>
    <g data-in="8:isn't"><text x="960" y="830" class="mid h2 bad">Close, but not quite true</text></g></g>
  <g data-in="9"><text x="120" y="150" class="h">Before the fuel gets to you</text></g>
  <g data-in="9"><use href="#tractor" transform="translate(330 520) scale(1.3)"/><text x="290" y="600" class="mid l">farming</text></g><g data-in="9:Somebody made"><use href="#sack" transform="translate(720 520) scale(1.2)"/><text x="720" y="600" class="mid l">fertiliser</text></g><g data-in="9:Trucks"><use href="#truck" transform="translate(1170 525) scale(1.3)"/><text x="1160" y="600" class="mid l">transport</text></g><g data-in="9:distilling"><use href="#still" transform="translate(1580 520) scale(1.2)"/><text x="1590" y="600" class="mid l">distilling</text></g>
  <g data-in="10"><path d="M290 330V275" class="arrow af"/><text x="290" y="245" class="mid s">CO_2_</text><path d="M720 330V275" class="arrow af"/><text x="720" y="245" class="mid s">CO_2_</text><path d="M1160 330V275" class="arrow af"/><text x="1160" y="245" class="mid s">CO_2_</text><path d="M1590 330V275" class="arrow af"/><text x="1590" y="245" class="mid s">CO_2_</text><text x="120" y="690" class="s">All use energy, and much of it still comes from fossil fuels</text></g>
  <g data-in="10:So a"><text x="120" y="810" class="l">Fossil fuel</text><rect class="bar" data-at="10:So a" x="430" y="765" width="1150" height="66" fill="#8a4b1f"/><text x="120" y="910" class="l">Biofuel</text><rect class="bar" data-at="10:a lot less" x="430" y="865" width="330" height="66" fill="#0f7a6c"/></g><g data-in="10:But"><text x="790" y="912" class="l">less extra CO_2_, but not zero</text></g><g data-in="10:So a"><text x="430" y="990" class="s">Extra CO_2_ added overall (not to scale)</text></g>
</svg></section>

<!-- 11 -->
<section id="s-tradeoffs" class="clip scene" data-scene="tradeoffs" data-track-index="0"><svg>
  <g data-out="2"><text x="120" y="150" class="h">The other side of the story</text>
    <g data-in="1"><text x="120" y="250" class="h2 bio">Bioethanol needs land</text><path d="M100 640H900V730H100Z" fill="#b7a781"/><use href="#cane" transform="translate(180 642)"/><use href="#cane" transform="translate(400 642)"/><use href="#cane" transform="translate(620 642)"/><text x="500" y="700" class="mid l">growing fuel</text></g>
    <g data-in="1:growing food"><path d="M1020 640H1820V730H1020Z" fill="#b7a781"/><g fill="none" stroke="#c9a227" stroke-width="10" stroke-linecap="round"><path id="wheat" d="M1100 640V470M1100 520l-26-28M1100 520l26-28M1100 480l-20-30M1100 480l20-30"/><use href="#wheat" x="130"/><use href="#wheat" x="260"/><use href="#wheat" x="390"/><use href="#wheat" x="520"/><use href="#wheat" x="630"/></g><text x="1420" y="700" class="mid l">not growing food</text></g>
    <g data-in="1:water"><path d="M160 770Q112 830 112 860A48 48 0 0 0 208 860Q208 830 160 770Z" fill="#3f7fa8"/><text x="230" y="850" class="l">uses water</text></g><g data-in="1:clear"><g fill="#4b7a1e"><path d="M680 870L720 780 760 870Z"/><path d="M750 870L790 780 830 870Z"/></g><path d="M720 870V895M790 870V895" stroke="#8a4b1f" stroke-width="12"/><text x="860" y="850" class="l">clearing forest can do more harm than good</text></g></g>
  <g data-in="2" data-out="5"><text x="120" y="150" class="h">Biogas uses waste</text><path d="M0 700H1920V1080H0Z" fill="#e3e1d6"/><path d="M960 230V1040" class="rule"/>
    <g transform="translate(-1110 180)"><use href="#mound"/></g><text x="480" y="790" class="mid h2">left alone</text>
    <g data-in="3:make methane"><g id="esc" fill="#a8361f"><circle cx="400" cy="500" r="14"/><circle cx="470" cy="450" r="18"/><circle cx="550" cy="480" r="13"/><circle cx="520" cy="390" r="16"/><circle cx="430" cy="360" r="12"/></g><text x="620" y="420" class="l bad">CH_4_ escapes</text></g><g data-in="4:traps"><text x="480" y="860" class="mid l bad">traps far more heat than CO_2_</text></g>
    <g data-in="4:So catching"><g transform="translate(-300 180)"><use href="#mound"/></g><path d="M1290 560V480H1560V560" fill="none" stroke="#0f7a6c" stroke-width="16"/><use href="#flame" transform="translate(1600 640) scale(.9)"/><text x="1420" y="790" class="mid h2 bio">caught and burnt</text><text x="1420" y="860" class="mid l">CO_2_ instead of CH_4_, plus useful heat</text></g></g>
  <g data-in="5"><text x="120" y="150" class="h">Why not use biogas for everything?</text></g>
  <g data-in="5:Natural"><text x="120" y="420" class="l fos">Natural gas</text><path d="M480 405H1700" stroke="#8a4b1f" stroke-width="130"/><text x="1090" y="420" class="mid l w">huge, steady supply</text></g>
  <g data-in="5:A tip"><text x="120" y="690" class="l bio">Biogas</text><path d="M480 678H1700" stroke="#0f7a6c" stroke-width="22"/><text x="1090" y="750" class="mid l">only as much as the rubbish makes</text></g>
</svg></section>

<!-- 12 -->
<section id="s-answer" class="clip scene" data-scene="answer" data-track-index="0"><svg>
  <g data-out="3"><use href="#site"/><use href="#reservoir"/><use href="#landfill"/><text x="390" y="920" class="mid l w">Natural gas</text><text x="1640" y="350" class="mid l bio">Biogas from landfill</text>
    <text x="120" y="150" class="s">Exam-style question</text><g data-in="1"><text x="120" y="230" class="h2">Compare natural gas and biogas for heating the pool.</text></g><g data-in="1:renewability"><text x="120" y="310" class="l">renewability</text></g><g data-in="1:energy"><text x="120" y="365" class="l">energy content</text></g><g data-in="1:greenhouse"><text x="120" y="420" class="l">greenhouse gas emissions</text></g>
    <g data-in="2"><text x="1020" y="850" class="mid h">Pause and have a go</text></g><g data-in="2:I'll"><path d="M760 910H1280" stroke="#c3cbc6" stroke-width="14" stroke-linecap="round"/></g><path id="count" d="M760 910H1280" stroke="#0f7a6c" stroke-width="14" stroke-linecap="round"/></g>
  <g data-in="3" data-out="6"><text x="120" y="150" class="h">An answer that would not do well</text><g data-in="4"><text x="120" y="370" class="h2">“Biogas is better, because it's natural,</text><text x="120" y="440" class="h2">and it's good for the environment.”</text></g>
    <g data-in="5:It's vague"><text x="120" y="620" class="h2 bad">vague: it could be about anything</text></g><g data-in="5:no chemistry"><text x="120" y="710" class="h2 bad">no chemistry</text></g><g data-in="5:no numbers"><text x="120" y="800" class="h2 bad">no numbers</text></g><g data-in="5:it never"><text x="120" y="890" class="h2 bad">nothing about natural gas</text></g></g>
  <g data-in="6"><text x="120" y="110" class="h2">Building a better answer</text></g>
  <g data-in="6:Start"><text x="120" y="210" class="l bio">Renewability</text></g><g data-in="6:both"><g data-out="7"><text x="500" y="210" class="s">say something about both fuels, and mention time</text></g></g>
  <g data-in="7"><text x="500" y="210" style="font-size:36px">Natural gas is non-renewable, because it formed over millions of years.</text></g><g data-in="7:Biogas"><text x="500" y="262" style="font-size:36px">Biogas is renewable, because it is produced continuously, by the</text><text x="500" y="314" style="font-size:36px">anaerobic digestion of waste.</text></g>
  <g data-in="6"><path d="M120 355H1800M120 585H1800M120 865H1800" class="rule"/></g>
  <g data-in="8:energy"><text x="120" y="420" class="l bio">Energy content</text></g><g data-in="8:This"><g data-out="9"><text x="500" y="420" class="s">use the Data Book</text></g></g>
  <g data-in="9"><text x="500" y="420" style="font-size:36px"><tspan class="n1">Natural gas releases 54 kJ g^−1^, but biogas only 14–24 kJ g^−1^,</tspan></text></g><g data-in="9:because"><text x="500" y="476" style="font-size:36px"><tspan class="n2">because it contains CO_2_, which does not burn.</tspan></text></g><g data-in="9:So a"><text x="500" y="532" style="font-size:36px"><tspan class="n3">So a greater mass of biogas is needed to supply the same heat.</tspan></text></g>
  <g data-out="11"><g data-in="10:number"><text x="1800" y="655" class="end l" fill="#2457a6">1. the number</text></g><g data-in="10:reason"><text x="1800" y="710" class="end l bad">2. the reason</text></g><g data-in="10:what it"><text x="1800" y="765" class="end l bio">3. what it means for the pool</text></g></g>
  <g data-in="11"><text x="120" y="650" class="l bio">Emissions</text></g><g data-in="11:Both"><text x="500" y="650" style="font-size:36px">Both release CO_2_ when burnt. But the carbon in biogas was recently part</text></g><g data-in="11:living"><text x="500" y="702" style="font-size:36px">of living things, while the carbon in natural gas was locked underground.</text></g>
  <g data-in="12"><text x="500" y="754" style="font-size:36px">Using landfill gas also stops methane, a much stronger greenhouse gas,</text><text x="500" y="806" style="font-size:36px">from escaping.</text></g>
  <g data-in="13:make"><text x="120" y="930" class="l bio">Judgement</text></g><g data-in="14"><text x="500" y="930" style="font-size:36px">Overall, biogas is the more sustainable choice for the pool,</text></g><g data-in="14:as long"><text x="500" y="982" style="font-size:36px">as long as the tip can supply enough of it.</text></g>
</svg></section>

<!-- 13 -->
<section id="s-recap" class="clip scene" data-scene="recap" data-track-index="0"><svg>
  <g data-out="7"><text x="120" y="150" class="h">Can you explain it yourself?</text></g>
  <g data-in="0:Say" data-out="1"><text x="120" y="330" class="h2">Say each answer out loud before I do.</text></g>
  <g data-in="1" data-out="3"><text x="120" y="360" class="h2">1. What two things define “renewable”?</text><g data-in="2"><text x="120" y="620" class="h2 bio">Replaced by natural processes</text></g><g data-in="2:and that"><text x="120" y="700" class="h2 bio">in a relatively short time</text></g></g>
  <g data-in="3" data-out="5"><text x="120" y="360" class="h2">2. Why distil the ethanol after fermentation?</text><g data-in="4"><text x="120" y="620" class="h2 bio">Yeast stops at about 15%, so it is mostly water.</text></g><g data-in="4:it won't"><text x="120" y="700" class="h2 bio">It must be concentrated to work as a fuel.</text></g></g>
  <g data-in="5" data-out="7"><text x="120" y="360" class="h2">3. Why isn't a biofuel completely carbon neutral?</text><g data-in="6"><text x="120" y="620" class="h2 bio">Growing, moving and processing it take energy,</text></g><g data-in="6:a lot"><text x="120" y="700" class="h2 bio">much of it still from fossil fuels.</text></g></g>
  <path id="q1" d="M126 450H900" class="ln" style="stroke:#0f7a6c;stroke-width:14"/><path id="q2" d="M126 450H900" class="ln" style="stroke:#0f7a6c;stroke-width:14"/><path id="q3" d="M126 450H900" class="ln" style="stroke:#0f7a6c;stroke-width:14"/>
  <g data-in="7" data-out="9"><use href="#site"/><use href="#reservoir"/><use href="#landfill"/><text x="960" y="630" class="mid l">Council pool</text><text x="390" y="900" class="mid l w">Natural gas</text><text x="1590" y="345" class="mid l bio">Biogas</text>
    <g data-out="8"><text x="120" y="180" class="h">Shaky on one? Go back to that part.</text></g><g data-in="8:It's"><text x="120" y="180" class="h">The same methane</text></g><g data-in="8:One lot"><text x="390" y="950" class="mid s" style="fill:#fff">millions of years</text></g><g data-in="8:The other"><text x="1590" y="290" class="mid l bio">being made right now</text></g>
    <g data-in="8:non-"><text x="390" y="1045" class="mid h2 fos">non-renewable</text></g><g data-in="8:and ren"><text x="1590" y="720" class="mid h2 bio">renewable</text></g></g>
  <g data-in="9"><text x="120" y="160" class="s">Next lesson</text><text x="120" y="250" class="h">Where did the energy come from?</text></g><g data-in="9:sunlight"><g id="sun"><circle cx="960" cy="640" r="120" fill="#e0a526"/><path d="M960 470V400M960 810V880M790 640H720M1130 640H1200M840 520L790 470M1080 760L1130 810M840 760L790 810M1080 520L1130 470" stroke="#e0a526" stroke-width="18" stroke-linecap="round"/></g></g>
</svg></section>
</div>

<script>
const T = {{TIMINGS}};
const tl = gsap.timeline({ paused: true });
const lineOf = (id, n) => T.lines[T.scenes.find(s => s.id === id).line + n];
// at("energy", "3:Petrol") = when the voice reaches "Petrol" in line 3 of that scene, by its share of that sentence's characters
const at = (id, cue) => {
  const [n, word] = String(cue).split(":"), l = lineOf(id, +n), i = word ? l.text.indexOf(word) : 0;
  if (!l || i < 0) throw new Error(`cue ${id} ${cue}`);
  const s = l.sentences.findLast(s => s.at <= i);
  return Math.max(0, s.start + (s.end - s.start) * (i - s.at) / s.len - 0.1);
};
const line = (sel, t, d, ease = "power2.inOut") => { const n = document.querySelector(sel).getTotalLength(); tl.set(sel, { strokeDasharray: n, strokeDashoffset: n, opacity: 0 }, 0).set(sel, { opacity: 1 }, t).to(sel, { strokeDashoffset: 0, duration: d, ease }, t); };
const off = (sel, t) => tl.to(sel, { opacity: 0, duration: 0.3 }, t);
for (const s of T.scenes) {
  const el = document.getElementById("s-" + s.id);
  for (const e of el.querySelectorAll("[data-in], [data-out]")) {
    if (e.dataset.in) tl.fromTo(e, { opacity: 0 }, { opacity: 1, duration: 0.45, ease: "power2.out" }, at(s.id, e.dataset.in) + +(e.dataset.lag || 0) + (e.parentNode.tagName === "svg" ? 0.15 : 0));
    if (e.dataset.out) off(e, at(s.id, e.dataset.out) - 0.15);
  }
  for (const e of el.querySelectorAll(".bar")) tl.fromTo(e, { attr: { width: 0 } }, { attr: { width: +e.getAttribute("width") }, duration: 0.8, ease: "power3.out" }, at(s.id, e.dataset.at));
  el.querySelectorAll(".atom").forEach((e, i) => tl.to(e, { x: +e.dataset.dx, y: +e.dataset.dy, duration: 2, ease: "power2.inOut" }, at(s.id, e.dataset.go) + (i % 24) * 0.04));
}
// 2 fuel: flying atoms appear with the molecules they came from
tl.fromTo("#mfly", { opacity: 0 }, { opacity: 1, duration: 0.3 }, at("fuel", "6:join") + 0.3);
tl.to("#mghost, #mghost2", { opacity: 0.3, duration: 0.6 }, at("fuel", "7"));
tl.fromTo("#cb", { opacity: 0 }, { opacity: 1, duration: 0.4 }, at("fuel", "7:The carbon") + 2.3).fromTo("#wb", { opacity: 0 }, { opacity: 1, duration: 0.4 }, at("fuel", "7:And the") + 2.4);
line("#st1", at("fuel", "10:It's"), 0.5); off("#st1", at("fuel", "13") - 0.15);
tl.fromTo("#mag1", { x: 0 }, { x: 230, duration: 2, ease: "power1.in" }, at("fuel", "11:You have"));
tl.fromTo("#mag2", { x: 230 }, { x: 0, duration: 0.5, ease: "power3.in" }, at("fuel", "12:snap"));
// 3 fossil: each new layer pushes the plants deeper
tl.to("#plants", { opacity: 0, y: 40, duration: 0.8 }, at("fossil", "2:they die")).to("#strata", { y: 150, duration: 1.6 }, at("fossil", "3")).to("#strata", { y: 290, duration: 1.4 }, at("fossil", "3:Then")).to("#strata", { y: 440, duration: 2.5 }, at("fossil", "3:Over"));
tl.fromTo("#coal", { opacity: 0 }, { opacity: 1, duration: 1.2 }, at("fossil", "3:squashed"));
tl.fromTo("#plankton", { y: 0 }, { y: 80, duration: 6, ease: "none" }, at("fossil", "4")); line("#walk", at("fossil", "7:A million"), 2.6, "none"); off("#walk", at("fossil", "8") - 0.15);
// 4 renewable
tl.fromTo("#crop", { scaleY: 1, svgOrigin: "560 602" }, { scaleY: 0.05, duration: 0.7 }, at("renewable", "1:cut")).to("#crop", { scaleY: 1, duration: 1.6, ease: "power1.out" }, at("renewable", "1:next"));
tl.to("#np", { fill: "#0f7a6c", duration: 0.3 }, at("renewable", "5:Natural")).to("#st", { fill: "#0f7a6c", duration: 0.3 }, at("renewable", "5:short"));
line("#st2", at("renewable", "7:When") - 0.5, 0.5); line("#st3", at("renewable", "8:A renewable") - 0.5, 0.5); off("#st2, #st3", at("renewable", "9") - 0.15);
// 5 three
tl.fromTo("#bub", { y: 30 }, { y: -40, duration: 9, ease: "none" }, at("three", "3:give")); tl.fromTo("#s-three .dim", { opacity: 1 }, { opacity: 0.3, duration: 0.5 }, at("three", "11:follow"));
// 6 fermentation: a copy of glucose's 24 atoms rearranges into the products, then each element is counted
const go = at("ferment", "7:splits");
tl.fromTo("#yeasts", { y: -12 }, { y: 12, duration: 8, ease: "sine.inOut" }, at("ferment", "2:add")).fromTo("#slow", { x: 0 }, { x: 90, duration: 2.5, ease: "none" }, at("ferment", "6:reaction"));
tl.to("#ghost", { opacity: 0.3, duration: 0.6 }, go).to("#ghost", { opacity: 1, duration: 0.5 }, at("ferment", "9"));
tl.fromTo("#pbonds", { opacity: 0 }, { opacity: 1, duration: 0.5 }, go + 3);
["C", "H", "O"].forEach((el, i) => { const rest = ["C", "H", "O"].filter(x => x !== el).map(x => `#react [data-el="${x}"]`).join(","); tl.to(rest, { opacity: 0.18, duration: 0.4 }, at("ferment", ["10", "11", "12"][i])).to(`#react [data-el="${el}"]`, { opacity: 1, duration: 0.3 }, at("ferment", ["10", "11", "12"][i])); });
tl.to("#react g[stroke]", { opacity: 0.12, duration: 0.4 }, at("ferment", "10"));
tl.to("#react [data-el], #react g[stroke]", { opacity: 1, duration: 0.4 }, at("ferment", "12:It bal"));
// 7 moles: replay the three steps, then the mass bar
[["#a1", "7:Grams"], ["#a2", "7:Use"], ["#a3", "7:Then"]].forEach(([s, c]) => tl.to(s, { opacity: 0.15, duration: 0.2 }, at("moles", c)).to(s, { opacity: 1, duration: 0.5 }, at("moles", c) + 0.25));
tl.fromTo("#massbar", { opacity: 0 }, { opacity: 1, duration: 0.5 }, at("moles", "8"));
// 8 distillation: ethanol builds up to 15 in 100, then it (and a little water) moves across
gsap.utils.toArray(".turn").forEach(e => tl.fromTo(e, { opacity: 0 }, { opacity: 1, duration: 0.4 }, at("distil", "1:builds") + e.dataset.n * 0.42));
tl.to("#sick", { opacity: 0.3, duration: 1 }, at("distil", "2:it gives"));
gsap.utils.toArray(".rise").forEach((e, i) => { const t = at("distil", "5:The ethanol") + 0.3 + i * 0.4; tl.to(e, { y: 205 - e.dataset.cy, duration: 1, ease: "power1.in" }, t).to(e, { x: +e.dataset.dx, duration: 1.5, ease: "power1.inOut" }, t + 0.8).to(e, { y: +e.dataset.dy, duration: 0.8, ease: "power2.in" }, t + 2.2); });
// 9 energy
tl.fromTo("#ride", { x: 0 }, { x: 14, duration: 0.25, yoyo: true, repeat: 5 }, at("energy", "9:along"));
// 10 carbon: the pump circulates, the hose adds
const c3 = at("carbon", "3"), c6 = at("carbon", "6:That's someone"), c7 = at("carbon", "7");
tl.fromTo("#flow", { opacity: 0 }, { opacity: 1, duration: 0.4 }, c3).fromTo("#flow", { strokeDashoffset: 0 }, { strokeDashoffset: -80 * Math.round(c7 - c3), duration: c7 - c3, ease: "none" }, c3);
tl.fromTo("#flow2", { opacity: 0 }, { opacity: 1, duration: 0.4 }, c6).fromTo("#flow2", { strokeDashoffset: 0 }, { strokeDashoffset: -80 * Math.round(c7 - c6), duration: c7 - c6, ease: "none" }, c6);
tl.to("#level", { attr: { y: 535, height: 252 }, duration: c7 - c6 - 0.6, ease: "none" }, c6 + 0.3);
// 11 trade-offs
tl.fromTo("#esc", { y: 60 }, { y: -40, duration: 9, ease: "none" }, at("tradeoffs", "3:make methane"));
// 12 answer
const w = lineOf("answer", 2).end, w2 = at("answer", "3"); line("#count", w, w2 - w - 0.3, "none"); off("#count", w2 - 0.15);
[[".n1", "#2457a6", "number"], [".n2", "#a8361f", "reason"], [".n3", "#0f7a6c", "what it"]].forEach(([s, fill, c]) => tl.to(s, { fill, duration: 0.3 }, at("answer", "10:" + c)).to(s, { fill: "#17211f", duration: 0.4 }, at("answer", "11")));
// 13 recap: a 3-second bar after each question
[1, 3, 5].forEach((n, i) => { const a = lineOf("recap", n).end, b = at("recap", n + 1); line("#q" + (i + 1), a, b - a - 0.2, "none"); off("#q" + (i + 1), b); });
tl.fromTo("#sun", { scale: 0.85, svgOrigin: "960 640" }, { scale: 1, duration: 3, ease: "power1.out" }, at("recap", "9:sunlight"));
tl.set({}, {}, T.duration);
window.__timelines = window.__timelines || {};
window.__timelines["main"] = tl;
</script>
</body>
</html>
