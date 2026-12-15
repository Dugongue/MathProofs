# Exact finite control with overlapping observations

Consider distinct source values $x_i$ with positive masses $p_i$, a finite menu $T_i$ of possible first states for each source, independent additive noise with finite mass function $q$, and a positive effort weight $k$. Take all data rational. The decoder can choose any real estimate at each observation. This is a finite-menu model. Discrete complexity results depend on which quantities are restricted.

## Reducing to a graph

At observation $y$ form the set $S_y$ of inputs with at least one possible state $t$ such that $q(y-t)>0$. Given a choice $t_i$ at each input in this set, put

$$
 (a,b,c)=\sum_{i\in S_y} p_i q(y-t_i)(1,t_i,t_i^2).
$$

The contribution after optimizing the estimate is $c-b^2/a$ if $a>0$, attained at $b/a$. It vanishes for $a=0$. Thus each observation contributes a nonnegative table involving only its possible source inputs. Add unary costs $k p_i(t_i-x_i)^2$. All choices of first states are made once per source and shared across every table.

Join each $S_y$ into a clique. With at most $d$ states per input and a supplied elimination order of induced width $w$, eliminating an input requires at most $d^{w+1}$ assignments per incident table, after the earlier eliminations. Indeed each remaining neighbor is in the current separator and all are joined after elimination. Minimize over the eliminated input for each separator assignment. Add costs of independent eliminated parts, multiply their counts and sum counts at ties. Induction gives the exact minimum and number of optimal first policies in time polynomial in the data size times $d^{O(w+1)}$. All table entries have polynomial bit length for a single tuple. A sum along a minimizing branch uses at most one entry per original term, so exact rational comparison has polynomial bit cost as well.

For the Universal Engine graph interface we introduce one auxiliary variable per nonconstant table whose domain consists of its distinct losses. The constraint fixes that variable from its input tuple. This preserves the count and permits integer unary costs after clearing denominators. Eliminate the auxiliaries first. The replay uses larger explicit tables than direct elimination, still bounded by a polynomial in the number of tuples for each observation. The engine verifies its elimination tables. A separate evaluation checks the returned witness against the observation model.

## A family with a closed formula

Take $n$ equally likely inputs $2i$, $0\le i<n$, menus $2i+\{-1,0,1\}$ and fair noise on $\{-1,1\}$. For every $k>0$,

$$
 nJ_*=\min_{\lceil n/2\rceil\le t\le n,\ t\in\mathbb Z}
       \big[k(n-t)+(2t-n-1)_+\big].
$$

Call zero displacement a center. Two different states can be confused only at distance two. Center observations are odd and moved observations even. With $t$ centers, every consecutive pair of centers contributes exactly one to $nJ$ by conditional variance. The number of such pairs is at least $(2t-n-1)_+$ by counting runs. Fewer than $\lceil n/2\rceil$ centers cannot improve on alternating centers and moves, the latter all of the same sign. For any larger or equal $t$, separate the centers into as many runs as possible, with one move between consecutive runs. Use the same sign for every move. This realizes the lower bound because no moved states are confusable.

For $0<k<1$ all optima have exactly $\lceil n/2\rceil$ centers and no estimation loss. The number of optimal first policies is

$$
 N_{2m+1}=m+1,\qquad
 N_{2m}=3m+1+\frac{m(m^2-1)}6 .
$$

For odd length the centers alternate with the moves, starting and ending with a center. Moves two indices apart forbid the ordered signs $(+,-)$, so the signs are weakly increasing. For even length the extra move can go at either end, giving $2(m+1)$ choices, or in one interior gap. With two consecutive moves their signs must be different, as identical signs would create states two units apart. Across a double move in positions $j,j+1$ of the move list, the two weakly increasing sign strings have lengths $j$ and $m-j$. The boundary $(-,+)$ gives one choice and $(+,-)$ gives $j(m-j)$. Summing over $1\le j<m$ proves the formula. Moves at distance three or more indices apart cannot interact.

At $n=100$ and $k=1/25$ this gives $J_*=1/50$ and 20,976 minimizing first policies among $3^{100}$ possibilities. The engine reports 12,414 bag assignments. These formulas concern this family only.

## Replay

Run with Python 3.11 or later, assertions enabled and the Universal Engine modules from EngineArithmetic on the import path. The small tests compare with exhaustive enumeration. Each run additionally checks that a corrupted optimum is rejected.

~~~python
"""Finite control with an unrestricted real decoder."""
from fractions import Fraction as F
from math import lcm
from itertools import product
from copy import deepcopy
import engine

def compile_task(x,p,opts,noise,k):
    n=len(x)
    assert n==len(p)==len(opts) and n and len(set(x))==n and k>0
    assert min(p)>0 and sum(p)==1 and min(noise.values())>0 and sum(noise.values())==1
    assert all(t and len(set(t))==len(t) for t in opts)
    assert all(type(a) in (int,F) for a in [*x,*p,k,*noise,*noise.values(),
                                             *(t for row in opts for t in row)])
    reach={}
    for i,row in enumerate(opts):
        for t in row:
            for v in noise:
                reach.setdefault(t+v,set()).add(i)
    costs=[[k*p[i]*(t-x[i])**2 for t in row] for i,row in enumerate(opts)]
    domains=list(map(len,opts))
    constraints=[]
    for y,S in sorted(reach.items()):
        if len(S)<2:
            continue
        ids=sorted(S)
        vals=[]
        allowed=[]
        for code in product(*(range(domains[i]) for i in ids)):
            a=b=c=F(0)
            for i,j in zip(ids,code):
                t=opts[i][j]
                m=p[i]*noise.get(y-t,0)
                a+=m
                b+=m*t
                c+=m*t*t
            loss=c-b*b/a if a else F(0)
            if loss not in vals:
                vals.append(loss)
            allowed.append([*code,vals.index(loss)])
        if len(vals)==1:
            costs[ids[0]]=[z+vals[0] for z in costs[ids[0]]]
            continue
        constraints.append(dict(scope=[*ids,len(domains)],allowed=allowed))
        domains.append(len(vals))
        costs.append(vals)
    scale=lcm(*(a.denominator for row in costs for a in row))
    task=dict(kind='graphs',domains=domains,constraints=constraints,
              costs=[[int(scale*a) for a in row] for row in costs],
              order=list(range(n,len(domains)))+list(range(n)))
    return task,scale

def run(args):
    task,scale=compile_task(*args)
    result=engine.solve(task)
    assert engine.verify(task,result)
    evidence=result['evidence']['test']
    cert=evidence['certificate']
    bad=deepcopy(result)
    bad['evidence']['test']['certificate']['optimum']+=1
    assert not engine.verify(task,bad)
    x,p,opts,noise,k=args
    def evaluate(t):
        cost=sum(k*q*(a-b)**2 for q,a,b in zip(p,t,x))
        masses={}
        for q,a in zip(p,t):
            for v,r in noise.items():
                masses.setdefault(a+v,[]).append((q*r,a))
        for terms in masses.values():
            g=sum(q*a for q,a in terms)/sum(q for q,a in terms)
            cost+=sum(q*(a-g)**2 for q,a in terms)
        return cost
    value=F(cert['optimum'],scale)
    assert evaluate([row[j] for row,j in zip(opts,cert['witness'])])==value
    if len(x)<=8:
        scores=[evaluate(t) for t in product(*opts)]
        assert min(scores)==value and scores.count(value)==cert['count']
    return value,cert['count'],evidence['work']

def example(n,k):
    x=[2*i for i in range(n)]
    return x,[F(1,n)]*n,[[i-1,i,i+1] for i in x],{-1:F(1,2),1:F(1,2)},k

if __name__=='__main__':
    for n in range(1,8):
        for k in [F(1,25),F(1),F(5)]:
            run(example(n,k))
    print(run(example(100,F(1,25))))
~~~
