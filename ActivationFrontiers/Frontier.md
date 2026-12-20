# A quantitative invariant and its inverse problem

## Resource convention

An inventory $x\in\mathbb N^r$ specifies which resources are available simultaneously. Unused resources may be ignored. An activating implementation is one that defines the graph of natural multiplication by a fixed existential conjunction on the scalar sort, with natural addition and constants available. This definition permits arbitrary reuse of the installed operations within a formula. Declaring a resource installed and counting its occurrences are different conventions.

Let $\mathcal F$ be the coordinatewise minimal activating inventories. It is a finite antichain by Dickson's lemma. It determines the entire diagram: $x$ activates iff $a\le x$ for some $a\in\mathcal F$. This abstract fact alone gives no discovery algorithm. Below and in [the grouped tensor theorem](Powers.md) we give effective complete tests and inverse constructions.

For nonnegative costs $w$ the minimum added cost at $x$ is

$$
\min_{a\in\mathcal F}\sum_i w_i\max(0,a_i-x_i).
$$

The empty minimum is infinity. For the full Pareto set of additions keep just the minimal positive-part vectors. For deactivation, each $a\le x$ must lose at least one positive coordinate threshold. Thus the minimal deletion vectors are obtained by choosing one $i$ with $a_i>0$ per present $a$, taking the coordinatewise maximum of the demands $(x_i-a_i+1)e_i$ and removing dominated results. If the origin activates there is no deactivation by deletion. These formulas follow by testing each orthant separately. They work with nonconvex frontiers, including points invisible to all positive linear cost choices. For example $(2,2)$ is minimal alongside $(3,0),(0,3)$ but is never cheapest at positive linear prices.

Alternative implementations combine by taking the minimal union. For a task requiring both capabilities from the same reusable inventory, take all pairwise coordinatewise maxima and minimize. For disjoint consumable budgets use sums instead. These composition rules apply when the specified combinations exhaust the implementations. Joint interactions can add new minimal points, as the next theorem illustrates.

## Every finite independence pattern occurs

Use scalar natural variables with addition and order. Set variables range over finite subsets of $\mathbb N$. Allow sumsets, interval pins with scalar endpoints, subset comparisons, extrema (zero by convention on the empty set) and nonempty flags. There is no external union on unknown sets. A vector has a finite list of independent set entries. A named observation reads the union of a prescribed subset of its entries. Readouts can be compared with set variables and reused via equality. There is no other access to the vector entries.

**Theorem.** For every finite simplicial complex $K$ on a ground set of optional resources, containing all singletons and the empty face, there is a library with one free observation and one unary observation per resource such that an installed sublibrary is decidable for existential feasibility exactly when its resource set is a face of $K$. Every nonface defines multiplication, gives computably enumerable completeness and reaches the arithmetical hierarchy under alternating blocks ending existentially.

**Construction.** Use one core coordinate per facet $F$ of $K$ and a distinct private coordinate per resource $i$. The free observation $C$ sees all core coordinates. Observation $O_i$ sees its private coordinate and precisely the cores for which $i\notin F$.

If the installed set $S$ lies in a facet, some core is invisible to every installed optional observation. All readings on a vector can be independently assigned: put the desired core reading there and the optional readings on their respective private coordinates. Thus they are just free set variables. Replacing each variable by its integer interval hull preserves sumset endpoints, emptiness and inclusions because the hull of a sumset is the sum of the hulls. Conversely any interval solution is a finite-set solution. The resulting scalar conditions are Presburger, also with free scalar parameters. Multiplication cannot be defined since the squares are not ultimately periodic.

If $S$ is a nonface, its optional observations cover all cores. Choose a minimal cover and partition it into two nonempty groups (its size is at least two). Each group has a core invisible to the other, by minimality. To enforce $H\subseteq A\cup B$, use a fresh vector, require $H\subseteq C$ and bound every selected reading in the first group by $A$, those in the second by $B$. Every core is bounded by at least one group. Conversely place $A$ and $B$ on respective exclusive cores, other entries empty.

## Exact handling of singleton activators

A single optional union observation together with one fixed union observation can never activate under the stated syntax. Two observations are either nested or have mutually exclusive coordinates, and their feasible readings reduce to containment, equality or independence, all preserved by interval hull. For complexes allowing missing vertices but containing the empty face use the following construction with two fixed observations.

Take one new vertex $*$ and replace the minimal nonfaces $E$ by $E\cup\{*\}$. The resulting complex contains every singleton. Apply the first construction there and install the observation of $*$ permanently. Now a set $S$ of the original resources activates exactly when it contains a forbidden $E$. This also proves that two fixed observations are sufficient and sometimes necessary with one output per optional resource.

## From union to arithmetic

Complete a union equality by adding the two reverse inclusions. For a positive step $s$ enforce an exact progression $P$ from zero to $b$ by
$$
\{0\}\subseteq P,\qquad P+\{s\}\subseteq P\cup\{b+s\},\qquad
P\subseteq\{0\}\cup(P+\{s\}).
$$
Members descend to zero and the maximum must be $b$. For $x,y,z$ choose $a\ge x,y,z,1$ and $m>2a$. Take a progression $Q$ of step $m$ ending at $b$. Require progressions of steps $m+1,m+y$ ending at $b+x,b+z$ inside $Q+[0,a]$. In either progression of step $m+h$ the $j$th residue is $jh\le a$ by induction, since before reduction the next residue is at most $2a<m$. Comparing quotients and remainders gives $b=xm$ and $z=xy$. Conversely these choices work. This is the [window argument of Ganz](https://hexagonmath.org/pdf/2612.00860v1#page=166). Multiplication is a consequence of the constraints. It is never used to specify them.

DPRM supplies every computably enumerable scalar relation. For a complete predicate at an alternating level, take the recursive terminal relation and put all its implementation witnesses in the last existential block. Effective coding of finite sets yields the matching upper bounds. Unrestricted prefix truth has the degree of true arithmetic.

## Optimal size and topology

In the one-free-observation construction with private optional coordinates and no singleton activation, the fewest core coordinates is exactly the number of facets. More precisely, allow arbitrary masks on the cores, with each optional observation also having its own private coordinate. Assume no single observation covers all cores. A library is safe exactly when a core is missed, by the two proofs above. Each core specifies one maximal candidate safe set, namely all resources missing it. Every facet must equal one such candidate. This lower bound is specific to this architecture.

In particular the complex of safe resource sets can have **any finite simplicial topology**. Its minimal nonfaces are the activation recipes, and the complements of its facets are the minimal global disabling sets. This is the hypergraph blocker duality in a concrete observation model. The complex here is a space of resource choices, distinct from the complex of row families sharing a tensor column.

## Arbitrary integer frontiers with unit costs

For a finite antichain of nonzero vectors take one disjoint bundle of distinct resources per vector $a$, with $a_i$ members colored $i$. Make the bundles precisely the minimal nonfaces. A budget $x$ can install any subset containing at most $x_i$ resources of color $i$. It can activate exactly when some bundle fits. This realizes every prescribed finite antichain with unit resource costs. If the origin should activate, permanently install a complete activating bundle. A never-active diagram uses no activating bundle.

This budget theorem allows selection among different resources of the same color. Identical copies of the same tensor follow the more rigid [power law](Powers.md).
## Interactive three-resource diagram

Save the code below as a local HTML file and open it in a browser. It computes minimal purchase and repair vectors for a supplied three-dimensional frontier, initially the triangle network. Use the [tensor calculator](Powers.md#a-finite-algorithm-for-the-universal-engine) to derive the initial frontier from relations.

<details>
<summary>Standalone HTML source</summary>

```html
<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Activation frontiers</title>
<style>
*{box-sizing:border-box}body{font:16px/1.45 system-ui;margin:0;color:#153346;background:#f6f5ef}main{max-width:940px;margin:4vh auto;padding:2vw}h1{font:normal clamp(27px,5vw,46px) Georgia;margin:10px 0}h2{font-size:17px;margin:0 0 14px}small{font-weight:700;letter-spacing:2px;color:#85512f}section{display:grid;grid-template-columns:repeat(auto-fit,minmax(min(100%,330px),1fr));gap:22px;margin:1em 0}article{background:white;padding:22px;border-radius:12px;border:1px solid #dadfdc}label{display:block;margin:12px 0}input{width:100%;accent-color:#006561;padding:7px;font:inherit}button{color:inherit;border:1px solid #b8c6c8;border-radius:5px;padding:8px;background:white;cursor:pointer;font:inherit}button:hover{outline:2px solid #273343}#plot{display:grid;gap:5px;align-items:center;text-align:center}.cell{padding:0;aspect-ratio:1.45;min-width:0;font-size:14px;border:0}.off{background:#d9e9f0}.on{background:#036660;color:#fff}.selected{outline:3px solid #ed843f;outline-offset:-3px}#moves{font:16px/1.65 monospace;overflow-wrap:anywhere}#status{font-size:22px}#err{color:#9e3109}summary{cursor:pointer}hr{margin:20px 0;border:0;border-top:1px solid #d5dadd}
</style><main><small>MATHPROOFS &nbsp; / &nbsp; RESOURCE GEOMETRY</small><h1>Activation frontiers</h1>
<p id="desc">Three triangle matrices on a three-edge cycle. A second copy of any edge or a complete cycle can define multiplication.</p>
<section><article><h2>Copies of B ↑ &nbsp; · &nbsp; Copies of A →</h2><div id="plot"></div><p><span class="on"> &nbsp;✓&nbsp; </span> Active &nbsp; <span class="off"> &nbsp;+n&nbsp; </span> Fewest extra units across all axes</p><p>Choose a cell or use the sliders. Orange marks your inventory.</p></article>
<article><h2>Current inventory</h2><div id="sliders"></div><hr><b id="status"></b><p id="label"></p><div id="moves"></div><p>Each triple lists changes in A, B and C. Every option is minimal under coordinatewise comparison.</p></article></section>
<details><summary>Edit the three-dimensional frontier</summary><p>Enter minimal activating inventories as triples separated by semicolons. Values may range from 0 to 8. This view accepts abstract resource diagrams as well as tensor inventories.</p>
<input aria-label="Frontier triples" id="data" value="2,0,0; 0,2,0; 0,0,2; 1,1,1"><button id="apply">Apply</button> <button id="reset">Reset</button><div id="err" role="alert"></div></details><p id="front"></p>
<script>
const get=id=>document.getElementById(id);
const le=(x,y)=>x.every((v,i)=>v<=y[i]);
const minset=xs=>xs.filter((v,i)=>!xs.some((w,j)=>le(w,v)&&(j<i||!le(v,w))));
function options(F,x){
 const active=F.filter(a=>le(a,x));
 if(!active.length)return [false,minset(F.map(a=>a.map((v,i)=>Math.max(v-x[i],0))))];
 let D=[[0,0,0]];
 for(const a of active)D=minset(D.flatMap(b=>a.flatMap((v,i)=>v?[b.map((z,j)=>j===i?Math.max(z,x[i]-v+1):z)]:[])));
 return [true,D]
}
const triples=X=>X.map(a=>'('+a.join(', ')+')').join('   ');
let x=[1,1,0],F=[[2,0,0],[0,2,0],[0,0,2],[1,1,1]],n=3;
const def=get('data').value,desc=get('desc').textContent;
function draw(){
 const [on,D]=options(F,x);
 get('front').textContent='Frontier   '+triples(F);
 get('status').textContent=on?'Arithmetic active':'Below activation';
 get('label').textContent=on?'Minimal deletions to deactivate':'Minimal additions to activate';
 get('moves').textContent=triples(D)||'No deletion suffices';
 const g=get('plot');g.style.gridTemplateColumns='20px repeat('+(n+1)+',1fr)';g.replaceChildren();
 for(let j=n;j>=0;j--){g.append(Object.assign(document.createElement('b'),{textContent:j}));
 for(let i=0;i<=n;i++){let [v,m]=options(F,[i,j,x[2]]),b=document.createElement('button');
 b.className='cell '+(v?'on':'off')+(i===x[0]&&j===x[1]?' selected':'');
 b.textContent=v?'✓':'+'+Math.min(...m.map(a=>a.reduce((s,t)=>s+t,0)));
 b.title='A '+i+', B '+j+', C '+x[2];b.onclick=()=>{x=[i,j,x[2]];draw()};g.append(b)}}
 for(let i=-1;i<=n;i++)g.append(Object.assign(document.createElement('b'),{textContent:i<0?'':i}));
 x.forEach((v,i)=>{get('s'+i).value=v;get('v'+i).textContent='ABC'[i]+'   '+v})
}
function init(){n=Math.max(3,...F.flat());x=x.map(v=>Math.min(n,v));get('sliders').replaceChildren();
 for(let i=0;i<3;i++){let l=document.createElement('label');l.innerHTML='<b id="v'+i+'"></b><input min="0" max="'+n+'" id="s'+i+'" type="range">';get('sliders').append(l);
 get('s'+i).oninput=e=>{x[i]=+e.target.value;draw()}}
 draw()}
get('apply').onclick=()=>{const rows=get('data').value.split(';').map(s=>s.split(',').map(x=>x.trim()));
 if(rows.length>60||rows.some(a=>a.length!==3||a.some(v=>v.length!==1||!'012345678'.includes(v)))){get('err').textContent='Use 1 to 60 triples of digits from 0 to 8.';return}
 get('err').textContent='';F=minset(rows.map(a=>a.map(Number)));get('desc').textContent=get('data').value===def?desc:'Custom resource diagram. Availability is monotone and purchases have unit price.';init()};
get('reset').onclick=()=>{get('data').value=def;x=[1,1,0];get('apply').click()};init()
</script></main></html>
```

</details>
