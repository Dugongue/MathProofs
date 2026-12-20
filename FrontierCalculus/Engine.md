# Reference engine for small frontiers

Save the Python block as `frontiers.py` and run it with Python 3.10 or newer. No external package is required. It prints the seven-grade example, a repeated-capacity example and a price transition. The algorithms enumerate subsets and witness assignments where appropriate. They are intended to check finite cases and generate instruments, with no large-instance performance guarantee.

## Interfaces

* Use lists of equal-length nonnegative integer tuples for resource frontiers. `guarantees(F,G)` means success for F implies success for G. `residual(F,G,d)` returns the uniform supplements in dimension d. `both` uses shared stock by default. `substitute` uses separate consumption by default, with a shared option for squarefree target recipes. `pullback` takes a rectangular nonnegative matrix with output coordinates on its rows.
* `compile_grades(I,p,q,grade)` takes a small set of comparable resource labels, positive finite depths and a monotone integer grade function on subsets. Use 0 for baseline, 1 through p for finite Boolean depths, p+1 for PSPACE, p+2 through p+q+1 for arithmetic depths and p+q+2 for true arithmetic. It returns the common bank of faces and the correction weights for successive depths. Each resource kills all coordinates whose bank labels omit it. `ideals` evaluates a bank, and `classify` expects a nested list with the final entry repeated indefinitely.
* `compress` takes an explicit table of ideal generators indexed by frozen subsets, one tuple per installation, and returns an optimal independent-coordinate bank as proved in [Calculus](Calculus.md). `correction` computes the generator from a general integer row and a matrix of observed linear equations. For each new equation Euclidean column operations on the current kernel basis leave at most one column with nonzero evaluation. They are unimodular, so dropping that column if necessary gives an integral basis for the next kernel.
* `repeated` returns the maximum disjoint task count, selected mixed-recipe indices and the number of doubles at each type. `purchase` minimizes the quadratic prices by exhaustive frontier sums and returns an exact rational cost and an optimal inventory. Use nonnegative demand, positive weights, nonnegative parameter and an edge list of subsets of the zero-based type indices, each with at least two elements. All doubles are implicit. Use integers, rational strings or fractions for exact prices.
* `transform` takes two nonempty rectangular zero-one tables. It returns local Boolean matrices X and Y realizing the target as X times source times transpose of Y, or None if there is no witness. This checks a specified tensor conversion. The grade compiler instead requires a specified constraint language. Neither routine classifies arbitrary programs.

## Worked calls

```python
from frontiers import *

A = [(1,0),(0,1)]
B = [(1,1)]
assert residual(A,B,2) == B
assert deficit(B,(1,0)) == [(0,1)]
assert correction([1,1],[[1,-1]]) == 2
assert classify([12,6,3,1]) == "Sigma3^P"
assert transform([[1,1],[0,1]],[[1,0],[0,1]]) is None
```

## Five-coordinate example

This verifies the shared signed design in [the grades theorem](Grades.md). The built-in demonstration instead uses the six-column independent bank with resource names 1, 2 and 4 for A, B and C.

```python
from frontiers import correction, classify, powerset
rows={'A':[[1,0,0,0,-1],[0,-1,1,-1,-1]],
      'B':[[1,0,0,0,-1],[0,1,0,0,-1],[0,0,0,1,0]],
      'C':[[1,0,0,0,1],[0,1,0,0,-1],[0,0,1,-1,0]]}
signals=[[1,0,0,0,1],[0,1,0,0,1],[0,0,1,1,0]]
profiles={}
for subset in powerset("ABC"):
    matrix = [row for switch in sorted(subset) for row in rows[switch]]
    h = [correction(v,matrix) for v in signals]
    profiles[''.join(sorted(subset))] = [h,classify(h)]
print(profiles)
```

## Implementation

```python
"""Finite activation frontiers. Python 3.10+, standard library only."""
from itertools import combinations, product
from math import comb, gcd
from fractions import Fraction


def le(a, b):
    if len(a) != len(b):
        raise ValueError("incompatible dimensions")
    return all(i <= j for i,j in zip(a,b))


def minimal(vectors):
    out = []
    for a in sorted(set(map(tuple, vectors)), key=lambda x:(sum(x),x)):
        if not any(le(b,a) for b in out):
            out.append(a)
    return sorted(out)


def guarantees(F,G):
    return all(any(le(g,f) for g in G) for f in F)


def both(F,G,shared=True):
    op = max if shared else int.__add__
    return minimal(tuple(map(op,f,g)) for f in F for g in G)


def deficit(G,x):
    return minimal(tuple(max(0,a-b) for a,b in zip(g,x)) for g in G)


def residual(F,G,d):
    out = [(0,)*d]
    for f in F:
        out = both(out, deficit(G,f))
    return out


def substitute(F, library, d, shared=False):
    answers = []
    for f in F:
        if len(f) != len(library):
            raise ValueError("one library entry per type required")
        out = [(0,)*d]
        for k,recipes in zip(f,library):
            for _ in range(min(k,1) if shared else k):
                out = both(out,recipes,shared)
        answers.extend(out)
    return minimal(answers)


def pullback(G,M):
    d = len(M[0])
    if any(a<0 for row in M for a in row):
        raise ValueError("negative conversion")
    return minimal(x for g in G for x in product(range(max(g)+1),repeat=d)
                   if le(g,tuple(sum(a*b for a,b in zip(row,x)) for row in M)))


def powerset(s):
    a = sorted(s)
    for i in range(len(a)+1):
        yield from map(frozenset,combinations(a,i))


def compile_grades(resources,p,q,grade):
    # grade(S) is an integer in 0..p+q+2. All rows share filters.
    I = frozenset(resources)
    states = {s:grade(s) for s in powerset(I)}
    for s,k in states.items():
        if k not in range(p+q+3) or any(states[s|{i}]<k for i in I-s):
            raise ValueError("invalid or nonmonotone grade")
    def facets(level):
        return {s for s,k in states.items() if k<level and
                all(states[s|{i}]>=level for i in I-s)}
    masks = [(facets(min(j,p+1)),facets(p+1+min(j,q+1)))
             for j in range(1,max(p,q)+2)]
    bank = sorted(set().union(*(b|a for b,a in masks)),
                  key=lambda s:(len(s),sorted(s)))
    signals = [tuple(1 if t in b else 2 if t in a else 0 for t in bank)
               for b,a in masks]
    return bank, signals


def ideals(bank,signals,S):
    return tuple(gcd(*(v for t,v in zip(bank,row) if S<=t)) for row in signals)


def compress(I, table):
    # Rows indexed by frozenset S. Each contains the requested ideal generators.
    states = list(powerset(I))
    k = len(table[frozenset()])
    if not k or any(len(table[s])!=k or min(table[s])<0 for s in states):
        raise ValueError("inconsistent ideal table")
    bank = []
    for s in states:
        g = tuple(gcd(*(table[t][i] for t in states if s<t)) for i in range(k))
        row = tuple(table[s])
        if any(gcd(a,b)!=a for a,b in zip(row,g)):
            raise ValueError("ideal grows under installation")
        if row!=g:
            bank.append(s)
    return bank, [tuple(table[s][i] for s in bank) for i in range(k)]


def correction(signal, rows):
    # Restrict a lattice basis by one integer equation at a time.
    B = [tuple(int(i==j) for i in range(len(signal))) for j in range(len(signal))]
    def dot(u,v):
        if len(u)!=len(v):
            raise ValueError("incompatible dimensions")
        return sum(a*b for a,b in zip(u,v))
    for row in rows:
        if not B:
            break
        for i in range(1,len(B)):
            while (b:=dot(row,B[i]))!=0:
                q = dot(row,B[0])//b
                B[0],B[i] = B[i],tuple(x-q*y for x,y in zip(B[0],B[i]))
        if dot(row,B[0]):
            B=B[1:]
    return gcd(*(dot(signal,v) for v in B))


def classify(ideals_by_depth):
    h = list(ideals_by_depth)
    if not h or min(h)<0 or any(gcd(i,j)!=j for i,j in zip(h,h[1:])):
        raise ValueError("need nested correction ideals, last entry repeats")
    if h[-1]==0:
        return "true arithmetic"
    a = h.count(0)
    if not a and h[-1]!=1:
        return "PSPACE"
    j = a or sum(v!=1 for v in h)
    if not j:
        return "P"
    if j==1:
        return "c.e.-complete" if a else "NP"
    return ("Sigma" if j%2 else "Pi")+str(j)+("^0" if a else "^P")


def repeated(stock,edges):
    # All doubles are available. Mixed recipes are sets of zero-based indices.
    edges = [set(e) for e in edges]
    r = len(stock)
    if any(len(e)<2 or not e<=set(range(r)) for e in edges):
        raise ValueError("invalid mixed recipe")
    best = (-1,None)
    for S in powerset(range(len(edges))):
        left = [b-sum(i in edges[j] for j in S) for i,b in enumerate(stock)]
        if min(left,default=0)<0:
            continue
        score = len(S)+sum(a//2 for a in left)
        if score>best[0]:
            best = (score,(sorted(S),tuple(a//2 for a in left)))
    return best


def purchase(weights,lam,edges,m):
    # Exact small-instance reference solver. Rational inputs as strings or ints.
    r = len(weights)
    lam = Fraction(lam)
    choices = [tuple(2*int(i==j) for j in range(r)) for i in range(r)]
    choices += [tuple(int(j in e) for j in range(r)) for e in edges]
    stocks = [(0,)*r]
    for _ in range(m):
        stocks = both(stocks,choices,False)
    return min((sum(Fraction(w)*(t+lam*comb(t,2))
                    for w,t in zip(weights,y)),y) for y in stocks)


def transform(R,S):
    # R and S are rectangular zero-one lists. Return local maps or None.
    edges = lambda M:[(i,j) for i,row in enumerate(M)
                      for j,b in enumerate(row) if b]
    source, target = edges(R), edges(S)
    labels = {}
    def search(k):
        if k==len(target):
            return True
        i,j = target[k]
        for a,b in source:
            if all((S[i][v] or not R[a][d]) and (S[u][j] or not R[c][b])
                   for (u,v),(c,d) in labels.items()):
                labels[i,j]=(a,b)
                if search(k+1):
                    return True
                del labels[i,j]
        return False
    if not search(0):
        return None
    X = [[0]*len(R) for _ in S]
    Y = [[0]*len(R[0]) for _ in S[0]]
    for (i,j),(a,b) in labels.items():
        X[i][a] = Y[j][b] = 1
    return X,Y


if __name__=="__main__":
    I = {1,2,4}
    bank, signals = compile_grades(I,2,2,lambda s:min(6,sum(s)))
    for S in sorted(powerset(I),key=sum):
        h = ideals(bank,signals,S)
        print(sorted(S),h,classify(h))
    triangle = [{0,1,2}]
    for n in range(1,7):
        print("stock",n,"capacity",repeated([n]*3,triangle)[0])
    for lam in (0,1,2):
        print("price",lam,purchase([1]*3,lam,triangle,1))
```

## Interactive example

Save this self-contained source as `grades.html` and open it locally. The table is precomputed from the five-coordinate example above.

<details>
<summary>HTML source</summary>

```html
<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Three switches, seven grades</title>
<style>
*{box-sizing:border-box}body{background:#f5f3ee;color:#163544;font:16px/1.5 system-ui;margin:auto;max-width:1050px;padding:4vw}h1{font:clamp(32px,5vw,54px) Georgia;margin:.2em 0}small{letter-spacing:2px;font-weight:700;color:#975228}button{font:inherit;font-weight:600;background:white;color:inherit;border:1px solid #b3c4c7;border-radius:8px;padding:10px;cursor:pointer}button:hover{outline:2px solid #08766e}button[aria-pressed=true]{color:white;background:#075e5a}.grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(min(100%,330px),1fr));gap:20px}article{background:white;border-radius:15px;padding:22px}nav{display:flex;gap:8px;margin:14px 0 24px}nav button{flex:1}h2{margin:0 0 12px;font-size:20px}#grade{font:32px Georgia;color:#075e5a;margin:12px 0}table{width:100%;border-collapse:collapse}td,th{text-align:left;padding:7px;border-bottom:1px solid #e5e9e9;font-size:14px}td button{padding:3px 9px;min-width:60px}tr.sel{background:#def3ee}#clue{min-height:72px}code{font:15px monospace}footer{margin:20px 0;font-size:14px}p{max-width:78ch}
</style><small>FRONTIER CALCULUS &nbsp; / &nbsp; INTEGER GAMES</small><h1>Three switches, seven grades</h1>
<p>Each switch adds linear equations on five private integers per test. Change the switches to see which moves matter and how precisely a row is checked.</p>
<nav id="controls"></nav><div class="grid"><article><small>SELECTED GAME</small><div id="grade" aria-live="polite"></div><p id="clue"></p>
<table><thead><tr><th>Block from end</th><th>Correction</th><th>Test</th></tr></thead><tbody id="view"></tbody></table>
<p>Each row uses the signal for the earliest block it touches. Blocks alternate, ending with an existential move.</p>
<h2>Active observations</h2><div id="equations"></div></article>
<article><h2>All installations</h2><table><thead><tr><th>Switches</th><th>Generators</th><th>Grade</th></tr></thead><tbody id="all"></tbody></table><p>A zero generator means exact equality. A generator of two leaves only parity. One lets a row absorb any residual.</p></article></div>
<footer>Fixed mathematical model · The table was computed using integer kernels. Complexity labels classify families of instances, with no assumption that P, NP and PSPACE are distinct. The general proof is informal.</footer>
<script>
const profiles={"": [[1, 1, 1], "P"], "A": [[2, 1, 1], "NP"], "B": [[2, 2, 1], "Pi2^P"], "C": [[0, 2, 2], "c.e.-complete"], "AB": [[2, 2, 2], "PSPACE"], "AC": [[0, 0, 2], "Pi2^0"], "BC": [[0, 0, 0], "true arithmetic"], "ABC": [[0, 0, 0], "true arithmetic"]};
const labels={'P':'P upper bound','NP':'NP-complete','Pi2^P':'Π₂ᴾ-complete','PSPACE':'PSPACE-complete','c.e.-complete':'c.e.-complete','Pi2^0':'Π₂⁰-complete','true arithmetic':'True arithmetic'};
const equations={A:'x = s, z = y + r + s',B:'x = s, y = s, r = 0',C:'x = −s, y = s, z = r'};
const node=id=>document.getElementById(id);
function draw(k){
 const [h,g]=profiles[k];node('grade').textContent=labels[g];
 node('clue').textContent=h[0]===1?'Every variable row can be satisfied by a correction.':h[0]===2?'Only parity matters for '+(h[2]===2?'arbitrarily many blocks.':h[1]===2?'the final two blocks.':'the last existential block.'):'Exact integer constraints reach '+(h[2]===0?'arbitrarily many blocks.':h[1]===0?'the last two blocks.':'the last existential block.');
 node('controls').innerHTML=['A','B','C'].map(a=>'<button aria-pressed="'+k.includes(a)+'" onclick="draw(this.dataset.next)" data-next="'+(k.includes(a)?k.replace(a,''):[...k,a].sort().join(''))+'">'+a+' · '+(k.includes(a)?'On':'Off')+'</button>').join('');
 node('equations').innerHTML=[...k].map(a=>'<div><b>'+a+'</b> &nbsp; <code>'+equations[a]+'</code></div>').join('')||'None';
 node('view').innerHTML=h.map((v,i)=>'<tr><td>'+['1 · x + s','2 · y + s','3+ · z + r'][i]+'</td><td>'+['{0}','ℤ','2ℤ'][v]+'</td><td>'+['Exact','Free','Parity'][v]+'</td></tr>').join('');
 node('all').innerHTML=['','A','B','AB','C','AC','BC','ABC'].map(t=>'<tr class="'+(k===t?'sel':'')+'"><td><button data-key="'+t+'" onclick="draw(this.dataset.key)">'+(t||'None')+'</button></td><td>'+profiles[t][0].join(' · ')+'</td><td>'+labels[profiles[t][1]]+'</td></tr>').join('')}
draw('AB')
</script></html>
```

</details>
