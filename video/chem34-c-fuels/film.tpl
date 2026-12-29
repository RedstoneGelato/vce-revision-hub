<!doctype html>
<html lang="en-AU">
<head>
<meta charset="utf-8">
<title>Fuels: fossil fuels and biofuels</title>
<script src="assets/gsap.min.js"></script>
<style>
@font-face { font-family: "Space Grotesk"; src: url("assets/fonts/space-grotesk-latin-wght-normal.woff2") format("woff2"); font-weight: 300 700; }
@font-face { font-family: "Inter"; src: url("assets/fonts/inter-latin-wght-normal.woff2") format("woff2"); font-weight: 100 900; }
:root { --bg: #f5f6f3; --ink: #17211f; --soft: #4c5a57; --line: #c3cbc6; --bio: #0f7a6c; --fossil: #8a4b1f; --water: #7fb3d6; }
* { margin: 0; box-sizing: border-box; }
html, body { width: 1920px; height: 1080px; overflow: hidden; background: var(--bg); }
#root, .scene { position: absolute; inset: 0; background: var(--bg); }
svg { position: absolute; inset: 0; width: 1920px; height: 1080px; font: 500 38px Inter, sans-serif; fill: var(--ink); }
.h { font: 600 68px "Space Grotesk", sans-serif; letter-spacing: -1px; }
.h2 { font: 600 50px "Space Grotesk", sans-serif; }
.l { font-size: 40px; font-weight: 600; } .s { font-size: 36px; fill: var(--soft); }
.bio { fill: var(--bio); } .fos { fill: var(--fossil); }
.mid { text-anchor: middle; } .end { text-anchor: end; }
.sub { font-size: .78em; baseline-shift: -.22em; } .sup { font-size: .78em; baseline-shift: .4em; }
.arrow { fill: none; stroke-width: 7; stroke-linecap: round; }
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
    <path d="M1160 545V470q0-22 22-22t22 22" fill="none" stroke="#4c5a57" stroke-width="7"/><path d="M1130 545V470q0-22 22-22" fill="none" stroke="#4c5a57" stroke-width="7"/>
  </g>
  <g id="reservoir">
    <path d="M130 930Q180 830 380 830T650 930Q560 985 380 985T130 930Z" fill="#8a4b1f"/>
    <path d="M400 840V610H690" fill="none" stroke="#8a4b1f" stroke-width="16" stroke-linejoin="round"/>
  </g>
  <g id="landfill">
    <path d="M1390 520Q1440 380 1560 370T1790 520Z" fill="#0f7a6c"/>
    <g fill="#cfe5e0"><rect x="1462" y="466" width="44" height="26" rx="5" transform="rotate(-14 1484 479)"/><rect x="1530" y="410" width="30" height="46" rx="8" transform="rotate(18 1545 433)"/><circle cx="1630" cy="446" r="17"/><rect x="1690" y="468" width="50" height="24" rx="5" transform="rotate(12 1715 480)"/><circle cx="1562" cy="488" r="13"/></g>
    <path d="M1580 510V610H1230" fill="none" stroke="#0f7a6c" stroke-width="16" stroke-linejoin="round"/>
  </g>
</defs></svg>

<section id="s-pool" class="clip scene" data-scene="pool" data-track-index="0"><svg>
  <text x="120" y="150" class="s">VCE Chemistry, Units 3 and 4</text>
  <text x="120" y="232" class="h">Fuels: fossil fuels and biofuels</text>
  <use href="#site"/>
  <text x="960" y="630" class="mid l">Council pool</text>
  <g data-in="1:natural gas"><use href="#reservoir"/><text x="390" y="920" class="mid l" fill="#fff">Natural gas</text></g>
  <g data-in="1:biogas"><use href="#landfill"/><text x="1640" y="350" class="mid l bio">Biogas from landfill</text></g>
  <g data-in="2:methane"><text x="1230" y="800" class="mid l">Main fuel in both: methane, CH_4_</text></g>
  <g data-in="2:carbon"><text x="1230" y="865" class="mid l">Both release CO_2_ when they burn</text></g>
  <g data-in="3"><text x="1230" y="985" class="mid h">So why is only one renewable?</text></g>
</svg></section>

<section id="s-time" class="clip scene" data-scene="time" data-track-index="0"><svg>
  <g data-in="0" data-out="3"><text x="120" y="190" class="h">A fuel reacts to release useful energy</text></g>
  <g data-in="0:burning" data-out="3"><text x="120" y="290" class="h2">fuel + oxygen<tspan x="590">products + </tspan><tspan fill="#b4530f">energy</tspan></text><path d="M475 274H560" class="arrow" stroke="#17211f" marker-end="url(#ai)"/></g>
  <g data-in="1"><text x="160" y="470" class="s">How long the resource takes to form (each large step is 1000 times longer)</text>
    <path d="M160 700H1780" stroke="#4c5a57" stroke-width="6" marker-end="url(#ai)"/>
    <path d="M240 685V715M840 685V715M1440 685V715" stroke="#4c5a57" stroke-width="6"/>
    <text x="240" y="770" class="mid s">1 year</text><text x="840" y="770" class="mid s">1000 years</text><text x="1440" y="770" class="mid s">1 million years</text></g>
  <g data-in="1:millions"><rect id="fossilbar" x="1440" y="640" width="300" height="46" rx="8" fill="#8a4b1f"/></g>
  <g data-in="1:Coal"><text x="1590" y="560" class="mid l fos">Fossil fuels</text></g>
  <g data-in="1:Coal"><text x="1590" y="615" class="mid s">coal, natural gas, petrol</text></g>
  <g data-in="2"><text x="160" y="560" class="l bio">Biofuels</text><text x="160" y="615" class="s">from crops and waste</text></g>
  <g data-in="2:within"><rect x="180" y="640" width="120" height="46" rx="8" fill="#0f7a6c"/></g>
  <g data-in="3:Renewable"><text x="120" y="170" class="h bio">Renewable</text></g>
  <g data-in="3:natural"><text x="120" y="250" class="h2">Natural processes can replace the resource</text></g>
  <g data-in="3:within"><text x="120" y="318" class="h2">within a relatively short period of time</text></g>
  <g data-in="4:Renewable"><text id="myth" x="160" y="940" class="h2">Renewable = zero emissions</text></g>
  <path id="strike" d="M150 924H850" stroke="#a8361f" stroke-width="9" stroke-linecap="round"/>
  <g data-in="4:zero"><text x="900" y="940" class="h2" fill="#a8361f">Not the same thing</text></g>
</svg></section>

<section id="s-three" class="clip scene" data-scene="three" data-track-index="0"><svg>
  <g data-in="0"><text x="120" y="190" class="h">Three biofuels to know</text></g>
  <g data-in="0:biofuels"><text x="120" y="320" class="s">Made from</text><text x="760" y="320" class="s">Process</text><text x="1420" y="320" class="s">Fuel</text>
    <path d="M120 350H1800M120 560H1800M120 770H1800" stroke="#c3cbc6" stroke-width="3"/></g>
  <g class="dim">
    <g data-in="1:organic"><text x="120" y="445" class="l">Organic waste</text><text x="120" y="500" class="s">manure, food scraps</text></g>
    <g data-in="1:without"><path d="M530 445H700" class="arrow" stroke="#4c5a57" marker-end="url(#ai)"/><text x="760" y="445" class="l">Anaerobic digestion</text><text x="760" y="500" class="s">bacteria, no oxygen</text></g>
    <g data-in="1"><path d="M1200 445H1360" class="arrow" stroke="#4c5a57" marker-end="url(#ai)"/><text x="1420" y="445" class="l bio">Biogas</text><text x="1420" y="500" class="s">mainly CH_4_, plus CO_2_</text></g>
  </g>
  <g class="dim">
    <g data-in="2:plant"><text x="120" y="655" class="l">Plant oils</text><text x="120" y="710" class="s">or animal fats</text></g>
    <g data-in="2:reaction"><path d="M530 655H700" class="arrow" stroke="#4c5a57" marker-end="url(#ai)"/><text x="760" y="655" class="l">Transesterification</text><text x="760" y="710" class="s">you will meet it in Unit 4</text></g>
    <g data-in="2"><path d="M1200 655H1360" class="arrow" stroke="#4c5a57" marker-end="url(#ai)"/><text x="1420" y="655" class="l bio">Biodiesel</text><text x="1420" y="710" class="s">for diesel engines</text></g>
  </g>
  <g data-in="3:fermenting"><text x="120" y="865" class="l">Sugars</text><text x="120" y="920" class="s">sugar cane, wheat</text>
    <path d="M530 865H700" class="arrow" stroke="#4c5a57" marker-end="url(#ai)"/><text x="760" y="865" class="l">Fermentation</text><text x="760" y="920" class="s">yeast, no oxygen</text></g>
  <g data-in="3"><path d="M1200 865H1360" class="arrow" stroke="#4c5a57" marker-end="url(#ai)"/><text x="1420" y="865" class="l bio">Bioethanol</text><text x="1420" y="920" class="s">C_2_H_5_OH</text></g>
</svg></section>

<section id="s-ferment" class="clip scene" data-scene="ferment" data-track-index="0"><svg>
  <g data-in="0"><text x="120" y="130" class="h2">Fermentation of glucose</text></g>
  <g id="pbonds">{{PBONDS}}</g>
  <g data-in="0:glucose"><g id="ghost">{{GLUCOSE}}</g><g id="flying">{{FLYING}}</g></g>
  <g data-in="1:thirty"><path d="M725 480H880" class="arrow" stroke="#4c5a57" marker-end="url(#ai)"/><text x="800" y="430" class="mid s">30–35 °C</text></g>
  <g data-in="1:yeast"><text x="800" y="555" class="mid s">yeast</text></g><g data-in="1"><text x="800" y="600" class="mid s">no oxygen</text></g>
  <g data-in="0:glucose"><text x="430" y="850" class="mid h2">C_6_H_12_O_6_(aq)</text></g>
  <g data-in="1:turn"><path d="M745 834H855" class="arrow" stroke="#17211f" stroke-width="6" marker-end="url(#ai)"/></g>
  <g data-in="1:two ethanol"><text x="1125" y="850" class="mid h2">2C_2_H_5_OH(aq)</text></g>
  <g data-in="1:two carbon"><text x="1375" y="850" class="mid h2">+</text><text x="1580" y="850" class="mid h2">2CO_2_(g)</text></g>
  <g data-in="2"><text x="430" y="960" class="mid l">6 C<tspan dx="34">12 H</tspan><tspan dx="34">6 O</tspan></text><text x="800" y="960" class="mid l bio">=</text><text x="1345" y="960" class="mid l">6 C<tspan dx="34">12 H</tspan><tspan dx="34">6 O</tspan><tspan class="bio" dx="50">balanced</tspan></text></g>
</svg></section>

<section id="s-distil" class="clip scene" data-scene="distil" data-track-index="0"><svg>
  <g data-in="0"><text x="120" y="150" class="h">Why distil the mixture?</text></g>
  <path d="M215 330V890Q215 920 245 920H730Q760 920 760 890V330" fill="none" stroke="#4c5a57" stroke-width="8" stroke-linecap="round"/>
  <g data-in="0">{{DOTS}}</g>
  <g data-in="0:fifteen" data-out="2"><circle cx="232" cy="262" r="17" fill="#0f7a6c"/><text x="265" y="275" class="l bio">about 15% ethanol</text></g>
  <g data-in="0:mostly"><circle cx="232" cy="980" r="17" fill="#a9cbe2"/><text x="265" y="993" class="l">mostly water</text></g>
  <g data-in="1:Ethanol"><path d="M960 330V920" stroke="#4c5a57" stroke-width="8" stroke-linecap="round"/><text x="960" y="290" class="mid s">Boiling point</text></g>
  <g data-in="1:seventy"><path d="M940 700H980" stroke="#0f7a6c" stroke-width="10" stroke-linecap="round"/><text x="1005" y="715" class="h2 bio">78 °C</text><text x="1005" y="762" class="s">ethanol</text></g>
  <g data-in="1:one hundred"><path d="M940 440H980" stroke="#3f7fa8" stroke-width="10" stroke-linecap="round"/><text x="1005" y="455" class="h2" fill="#2f6a90">100 °C</text><text x="1005" y="502" class="s">water</text></g>
  <g data-in="2"><path d="M1305 550V760Q1305 790 1335 790H1660Q1690 790 1690 760V550" fill="none" stroke="#4c5a57" stroke-width="8" stroke-linecap="round"/></g>
  <g data-in="2:concentrated"><text x="1497" y="860" class="mid l bio">Concentrated ethanol</text></g><g data-in="2:usable"><text x="1497" y="912" class="mid s">burns well enough to use as a fuel</text></g>
</svg></section>

<section id="s-energy" class="clip scene" data-scene="energy" data-track-index="0"><svg>
  <g data-in="0"><text x="120" y="150" class="h">Energy released by each gram</text></g>
  <g data-in="0:Data"><text x="120" y="215" class="s">Heat of combustion in kJ g^−1^, VCE Chemistry Data Book</text></g>
  <path d="M480 262V798" stroke="#4c5a57" stroke-width="5"/>
  <g data-in="1"><text x="450" y="318" class="end l">Natural gas</text></g><rect class="bar" data-at="1:fifty" x="483" y="270" width="1080" height="72" fill="#8a4b1f"/><g data-in="1:fifty" data-lag="0.6"><text x="1585" y="323" class="h2">54</text></g>
  <g data-in="1:petrol"><text x="450" y="426" class="end l">Petrol</text></g><rect class="bar" data-at="1:forty" x="483" y="378" width="900" height="72" fill="#8a4b1f"/><g data-in="1:forty" data-lag="0.6"><text x="1405" y="431" class="h2">45</text></g>
  <g data-in="2"><text x="450" y="534" class="end l">Biodiesel</text></g><rect class="bar" data-at="2:thirty" x="483" y="486" width="740" height="72" fill="#0f7a6c"/><g data-in="2:thirty" data-lag="0.6"><text x="1245" y="539" class="h2">about 37</text></g>
  <g data-in="2:bioethanol"><text x="450" y="642" class="end l">Bioethanol</text></g><rect class="bar" data-at="2:twenty" x="483" y="594" width="594" height="72" fill="#0f7a6c"/><g data-in="2:twenty" data-lag="0.6"><text x="1099" y="647" class="h2">29.7</text></g>
  <g data-in="3"><text x="450" y="750" class="end l">Biogas</text></g><rect class="bar" data-at="3:fourteen" x="483" y="702" width="280" height="72" fill="#0f7a6c"/><rect class="bar" data-at="3:twenty" x="763" y="702" width="200" height="72" fill="url(#hatch)"/><g data-in="3:twenty" data-lag="0.6"><text x="985" y="755" class="h2">14–24</text></g>
  <g data-in="3:carbon"><text x="1165" y="750" class="s">contains CO_2_, which does not burn</text></g>
  <g data-in="4:Forty"><text x="120" y="930" class="h2">45 ÷ 29.7 = 1.52</text></g>
  <g data-in="5"><text x="120" y="985" class="s">Same energy, by mass:</text></g>
  <g data-in="5:one"><rect x="760" y="850" width="360" height="62" fill="#8a4b1f"/><text x="780" y="894" font-weight="600" fill="#fff">1 kg petrol</text></g>
  <g data-in="5:one"><rect x="760" y="930" width="547" height="62" fill="#0f7a6c"/><text x="780" y="974" font-weight="600" fill="#fff">about 1.5 kg bioethanol</text></g>
</svg></section>

<section id="s-carbon" class="clip scene" data-scene="carbon" data-track-index="0"><svg>
  <g data-in="0"><text x="120" y="150" class="h">Where does the carbon come from?</text></g>
  <g data-in="0:biofuel"><text x="520" y="250" class="mid h2 bio">Biofuel</text><text x="520" y="315" class="mid l">CO_2_ in the air</text></g>
  <g data-in="0:burns"><text x="790" y="710" class="mid l">fuel burns</text></g>
  <g data-in="0:plants"><text x="250" y="710" class="mid l">plants grow</text><text x="250" y="756" class="mid s">photosynthesis</text></g>
  <g data-in="0:releases"><path d="M737 645A230 230 0 0 0 640 372" class="arrow" stroke="#0f7a6c" marker-end="url(#ab)"/></g>
  <g data-in="0:absorbed"><path d="M400 372A230 230 0 0 0 303 645" class="arrow" stroke="#0f7a6c" marker-end="url(#ab)"/></g>
  <g data-in="0:through"><path d="M395 760A230 230 0 0 0 645 760" class="arrow" stroke="#0f7a6c" marker-end="url(#ab)"/></g>
  <g data-in="0:absorbed"><text x="520" y="565" class="mid l bio">carbon cycles</text><text x="520" y="612" class="mid s">recently absorbed</text></g>
  <g data-in="1"><text x="1420" y="250" class="mid h2 fos">Fossil fuel</text><path d="M1080 600H1780" stroke="#8d958c" stroke-width="6"/></g>
  <g data-in="1:carbon"><rect x="1220" y="680" width="400" height="110" rx="12" fill="#8a4b1f"/><text x="1420" y="725" class="mid" font-weight="600" fill="#fff">carbon locked away</text></g>
  <g data-in="1:millions"><text x="1420" y="768" class="mid" font-size="34" fill="#fff">for millions of years</text></g>
  <g data-in="1:releases"><path d="M1420 665V345" class="arrow" stroke="#8a4b1f" stroke-width="12" marker-end="url(#af)"/><text x="1420" y="315" class="mid l">extra CO_2_ in the air</text></g>
  <g data-in="2:zero"><text x="120" y="880" class="h2">Less CO_2_ overall, but not zero</text></g>
  <g font-weight="600"><g data-in="3"><text x="120" y="965" class="l fos">farming</text></g><g data-in="3:fertiliser"><text x="370" y="965" class="l fos">fertiliser</text></g><g data-in="3:transport"><text x="640" y="965" class="l fos">transport</text></g><g data-in="3:distillation"><text x="920" y="965" class="l fos">distillation</text></g></g>
  <g data-in="3:energy"><text x="1185" y="965" class="s">all use energy, often from fossil fuels</text></g>
</svg></section>

<section id="s-answer" class="clip scene" data-scene="answer" data-track-index="0">
<svg id="ask"><use href="#site"/><use href="#reservoir"/><use href="#landfill"/>
  <text x="390" y="920" class="mid l" fill="#fff">Natural gas</text><text x="1640" y="350" class="mid l bio">Biogas from landfill</text>
  <text x="120" y="170" class="h">Compare the two fuels</text>
  <text x="120" y="250" class="h2"><tspan data-in="0:renewability">renewability,</tspan><tspan data-in="0:energy"> energy content,</tspan></text><text x="120" y="318" class="h2"><tspan data-in="0:greenhouse">greenhouse gas emissions</tspan></text>
  <g data-in="1"><text x="1020" y="850" class="mid h">Pause and try it</text></g>
  <path d="M760 910H1280" stroke="#c3cbc6" stroke-width="14" stroke-linecap="round"/><path id="count" d="M760 910H1280" stroke="#0f7a6c" stroke-width="14" stroke-linecap="round"/>
</svg>
<svg id="table">
  <text x="120" y="150" class="h2">Which fuel should heat the pool?</text>
  <text x="520" y="250" class="l fos">Natural gas</text><text x="1160" y="250" class="l bio">Biogas</text>
  <path d="M120 280H1800M120 470H1800M120 660H1800M120 850H1800" stroke="#c3cbc6" stroke-width="3"/>
  <g data-in="2"><text x="120" y="360" class="l">Renewability</text></g>
  <g data-in="2:non"><text x="520" y="360" class="l">Non-renewable</text></g><g data-in="2:millions"><text x="520" y="414" class="s">formed over millions of years</text></g>
  <g data-in="2:Biogas"><text x="1160" y="360" class="l">Renewable</text></g><g data-in="2:because"><text x="1160" y="414" class="s">landfill waste keeps producing it</text></g>
  <g data-in="3"><text x="120" y="550" class="l">Energy content</text></g>
  <g data-in="3:fifty"><text x="520" y="550" class="l">54 kJ g^−1^</text></g>
  <g data-in="3:fourteen"><text x="1160" y="550" class="l">14–24 kJ g^−1^</text></g><g data-in="3:so more"><text x="1160" y="604" class="s">more is needed for the same heat</text></g>
  <g data-in="4"><text x="120" y="740" class="l">Emissions</text></g>
  <g data-in="4:Both"><text x="520" y="740" class="l">Releases CO_2_</text><text x="1160" y="740" class="l">Releases CO_2_</text></g>
  <g data-in="4:Both"><text x="520" y="794" class="s">carbon locked away until now</text></g>
  <g data-in="4:recently"><text x="1160" y="794" class="s">recent carbon; captures methane too</text></g>
  <g data-in="5"><text x="120" y="940" class="l">Judgement</text></g>
  <g data-in="5:biogas"><text x="520" y="940" class="h2 bio">Biogas is the more sustainable choice</text></g><g data-in="5:If"><text x="520" y="996" class="s">if the supply is reliable</text></g>
</svg></section>

<section id="s-end" class="clip scene" data-scene="end" data-track-index="0">
<svg id="recipe"><text x="120" y="190" class="s">For any comparison question</text>
  <g data-in="0"><text x="120" y="330" class="h">Name each criterion</text></g><g data-in="0:Cover"><text x="120" y="470" class="h">Cover both fuels</text></g>
  <g data-in="0:Use"><text x="120" y="610" class="h">Use the data</text></g><g data-in="0:finish"><text x="120" y="750" class="h">Finish with a judgement</text></g></svg>
<svg id="close"><use href="#site"/><use href="#landfill"/><text x="960" y="630" class="mid l">Council pool</text><text x="1640" y="350" class="mid l bio">Biogas from landfill</text>
  <text x="120" y="160" class="h">Why is biogas renewable?</text>
  <g data-in="1:because it burns"><text x="120" y="255" class="h2">Because it burns cleanly</text></g><path id="strike2" d="M112 239H705" stroke="#a8361f" stroke-width="9" stroke-linecap="round"/>
  <g data-in="1:because nature"><text x="960" y="880" class="mid h bio">Because nature can replace it quickly</text></g></svg>
</section>
</div>

<script>
const T = {{TIMINGS}};
const tl = gsap.timeline({ paused: true });
// at("energy", "3:carbon") = when the voice reaches "carbon" in line 3 of that scene, by its share of that sentence's characters
const at = (id, cue) => {
  const [n, word] = String(cue).split(":"), l = T.lines[T.scenes.find(s => s.id === id).line + +n];
  const i = word ? l.text.indexOf(word) : 0;
  if (!l || i < 0) throw new Error(`cue ${id} ${cue}`);
  const s = l.sentences.findLast(s => s.at <= i);
  return Math.max(0, s.start + (s.end - s.start) * (i - s.at) / s.len - 0.1);
};
const line = (sel, t, d) => { const n = document.querySelector(sel).getTotalLength(); tl.set(sel, { strokeDasharray: n, strokeDashoffset: n, opacity: 0 }, 0).set(sel, { opacity: 1 }, t).to(sel, { strokeDashoffset: 0, duration: d, ease: "power2.inOut" }, t); };
for (const s of T.scenes) {
  const el = document.getElementById("s-" + s.id);
  for (const e of el.querySelectorAll("[data-in]")) {
    const t = at(s.id, e.dataset.in) + +(e.dataset.lag || 0);
    tl.fromTo(e, { opacity: 0 }, { opacity: 1, duration: 0.45, ease: "power2.out" }, t);
    if (e.dataset.out) tl.to(e, { opacity: 0, duration: 0.3 }, at(s.id, e.dataset.out));
  }
  for (const e of el.querySelectorAll(".bar")) tl.fromTo(e, { attr: { width: 0 } }, { attr: { width: +e.getAttribute("width") }, duration: 0.8, ease: "power3.out" }, at(s.id, e.dataset.at));
}
line("#strike", at("time", "4:zero"), 0.5);
tl.to("#s-three .dim", { opacity: 0.3, duration: 0.5 }, at("three", "3:Let"));
// fermentation: a copy of glucose's 24 atoms rearranges into the products
const go = at("ferment", "1:turn");
tl.to("#ghost", { opacity: 0.3, duration: 0.6 }, go).to("#ghost", { opacity: 1, duration: 0.5 }, at("ferment", "2"));
gsap.utils.toArray("#flying .atom").forEach((e, i) => tl.to(e, { x: +e.dataset.dx, y: +e.dataset.dy, duration: 2.4, ease: "power2.inOut" }, go + i * 0.05));
tl.fromTo("#pbonds", { opacity: 0 }, { opacity: 1, duration: 0.5 }, go + 3.6);
// distillation: ethanol (and a little water) moves across
gsap.utils.toArray(".rise").forEach((e, i) => { const t = at("distil", "2") + 0.3 + i * 0.13; tl.to(e, { y: 205 - e.getAttribute("cy"), duration: 0.7, ease: "power1.in" }, t).to(e, { x: +e.dataset.dx, duration: 1.1, ease: "power1.inOut" }, t + 0.5).to(e, { y: +e.dataset.dy, duration: 0.7, ease: "power2.in" }, t + 1.5); });
// exam answer: prompt with a pause bar, then the table
const l1 = T.lines[T.scenes.find(s => s.id === "answer").line + 1], l2 = at("answer", "2");
line("#count", l1.end, l2 - l1.end - 0.3);
tl.fromTo("#table", { opacity: 0 }, { opacity: 1, duration: 0.4 }, l2 - 0.4).to("#ask", { opacity: 0, duration: 0.3 }, l2 - 0.4);
const c = at("end", "1") - 0.2;
tl.to("#recipe", { opacity: 0, duration: 0.3 }, c).fromTo("#close", { opacity: 0 }, { opacity: 1, duration: 0.4 }, c);
line("#strike2", at("end", "1:but because"), 0.5);
tl.set({}, {}, T.duration);
window.__timelines = window.__timelines || {};
window.__timelines["main"] = tl;
</script>
</body>
</html>
