# Three types and up to nine more goods than agents

**Theorem (computer-assisted).** For any positive number $n$ of agents and any $m\le n+9$ indivisible goods of at most three types, there exists a complete EFX allocation for nonnegative additive valuations. Each agent can have her own valuation row, constant on copies of each type. Removing even a good worth zero must eliminate envy of the remaining bundle.

For comparison, [Atashbar](https://hexagonmath.org/pdf/2612.00537v1) uses valuation cones for fixed population sizes. [Cui, Wang and Wei](https://arxiv.org/abs/2612.20620) give the four-extra-good result for arbitrary monotone valuations. The proof here handles three types independently. It uses a bound on the smallest failing population and then tests only profiles that can survive the removal of individual agents. A matching certifies many valuations at once. The three-type question at arbitrary excess remains unresolved here.

## A smallest failing population

For one agent give her all the goods. For $m\le n$ use singletons. At $m=n+1$ let $n-1$ agents take favorites successively and give the final pair to the remaining agent.

Fix $k=m-n$ between two and nine. Suppose a counterexample with at most three types exists. Choose one with the fewest agents, allowing the supplies and valuations to vary. We can suppose there are three positive supplies, splitting a type into identical subtypes if necessary. We can assume all entries positive, with no ties between distinct counts in any row for count vectors of size at most $m$. Indeed, choose a strict violation for each of finitely many allocations. All persist under sufficiently small perturbations, including perturbations away from the finitely many equality planes. We call such rows generic.

Let $s$ denote the vector of three supplies, $f_c$ the number of agents with favorite type $c$, and $v_i$ agent $i$'s valuation row. For a count vector $d$ let
$$
 R(d)=\{i:v_i\cdot d>\max_c v_{ic}\}.
$$

**Removal argument.** Remove any agent $i$ and one copy of her favorite. The reduced problem has the same excess, so has a complete EFX allocation by minimality. All bundles are nonempty by positivity, since some bundle has at least two items. Restore $i$ with her favorite as a singleton. No other agent can object to a singleton after deletion. Thus $i$ must object to some old bundle after a deletion. Denote the resulting count vector by $d$ and its size by $\ell$.

Then $i\in R(d)$ and $2\le\ell\le k$. The bundle producing $d$ accounts for $\ell$ extra goods. Hence there are at most $1+k-\ell$ nonsingletons in the reduced allocation. Every remaining agent in $R(d)$ must have a nonsingleton to meet the comparison against $d$. Consequently
$$
 |R(d)|\le k-\ell+2.
$$
Such remainders must cover all agents in the sense that each person belongs to at least one of their sets $R(d)$. The witnessing reduced allocations can be different for different people.

## Supply restrictions on a witness

Write $J$ for the support of $d$, $F=\sum_{c\in J}f_c$, and $U=\sum_{c\in J}s_c$.

* Every agent favoring a type in $J$ belongs to $R(d)$, since values are positive and $\ell\ge2$. Thus $F\le k-\ell+2$.
* No copy of any type in $J$ can be a singleton in the reduced allocation. Its owner would prefer $d$. The nonsingletons contain at most $2k-\ell+1$ goods, since they contain all $k$ extras and at most $1+k-\ell$ initial goods. At most one further copy from $J$ was removed with $i$, and even this requires $F>0$. Thus $U\le 2k-\ell+1+\mathbf1_{F>0}$.

For a pure remainder $d=\ell e_c$, let $r=\max(0,F-1)$. At least $r$ supporters of $c$ remain. Pick $r$ of them. Each must obtain value at least that of $\ell$ favorites. This takes at least $\ell$ goods, and equality in size requires all $\ell$ goods to be copies of $c$ because the favorite is strict. There is also a bundle of size $\ell+1$ containing at least $\ell$ copies of $c$. Thus
$$
 k\ge r(\ell-1)+1.
$$
If $h$ of these $r$ supporters receive more than $\ell$ goods then $h\le k-r(\ell-1)$. The $r-h$ bundles of size exactly $\ell$ and the witnessing bundle are distinct. Counting their copies gives
$$
 U\ge\ell\max(1,r\ell+1-k).
$$

## Bounding the number of agents

If each type is the favorite of at most $k$ agents then $n\le3k$. Otherwise fix a type with more than $k$ supporters. No witness can use it by the bound on $F$. Represent the possible remainders by points $(x,y)$ on the other two coordinates. Their capacities are $k+2-x-y$.

Choose an inclusion-minimal cover of the agents by witness sets $R(d)$. Each selected point has a private agent belonging to none of the other selected sets. For that agent the point has strictly higher value than any other selected point. Thus the points in order of increasing $x$ have strictly decreasing $y$ and no repeated abscissas. Moreover the ratios of vertical drop to horizontal step increase strictly. At each interior point the private agent's ratio of the first coordinate value to the second must be strictly above the incoming ratio and strictly below the outgoing ratio.

The sum of the capacities bounds the size of the union. The following recurrence maximizes the sum over such chains, even allowing points whose copies are unavailable. The initial step has ratio zero. Every extension increases $x$, so the recurrence terminates.

```python
from functools import cache
def bound(k):
    pts=[(x,l-x) for l in range(2,k+1) for x in range(l+1)]
    @cache
    def best(x,y,dx,dy):
        return k+2-x-y+max([0]+[best(a,b,a-x,y-b) for a,b in pts
              if a>x and b<y and (y-b)*dx>dy*(a-x)])
    return max(best(x,y,1,0) for x,y in pts)
assert [bound(k) for k in range(2,10)] == [4,7,10,13,16,19,22,26]
```

In particular $n\le3k$ also in this case. The same calculation with the restricted witness list sometimes excludes smaller populations.

## Finite verification

For each $k$ we test $2\le n\le3k$ and all positive supply triples summing to $n+k$ up to type permutations. The verifier enumerates every triple of favorite counts, sorting agents by favorite. If all can receive favorites and $n\ge k$, give out the favorites and put the extra goods in different bundles. Every one-good remainder is empty or a singleton. Otherwise form the witness list using the necessary conditions above. The code allows one extra unit in the upper bound on $U$, which can only enlarge this list.

**Representing valuations.** Normalize the three nonnegative values in a row to have sum one. For a favorite $c$ with other types $a,b$, the initial polygon has successive vertices along the rays
$$
 e_c,\ e_c+e_a,\ (1,1,1),\ e_c+e_b.
$$
Indeed, scaling the favorite to one instead would give the unit square in the remaining entries. We keep primitive integer rays in cyclic order. A node of the search describes one such polygon or a clipped subpolygon for each agent.

**Excluding a smallest counterexample.** For each witness candidate $d$ and each agent with favorite $c$, evaluate $d-e_c$ against all the rays of her polygon. A positive result somewhere is necessary for possible membership in $R(d)$. If there is a positive result and no negative result, membership is forced by genericity and linearity. Ignore a candidate when its forced membership exceeds its capacity. If the union of the possible members of the surviving candidates misses anyone, the removal argument rules out a smallest counterexample at this node. This is the test `safe`. Separately, `chain` applies the restricted chain bound when a favorite has more than $k$ supporters.

**Certifying an allocation.** For a fixed multiset of bundles, connect each agent to every bundle that she can receive while passing all EFX comparisons for every ray of her polygon. A perfect matching suffices throughout the node, by linearity. The function `verify` directly checks the assignment, supply and all comparisons against the original bundle counts and rays. Auxiliary matching tests, filtering the candidate partitions, and ranking partitions at the sum of the rays guide the search. Failure to find a matching never certifies a node.

**Subdivision.** At any unresolved node the program requires a comparison plane $v\cdot d=0$ with rays on both strict sides in some agent's polygon. Intersect with both closed half spaces. For consecutive rays $a,b$ of opposite signs insert the primitive ray along
$$
 |a\cdot d| b + |b\cdot d| a .
$$
This is the crossing point up to normalization. For a block of $h$ agents sharing the polygon, try all $h+1$ counts on one side, putting the remaining agents on the other side. This covers all possibilities up to permutations within the block, which preserve the existence of EFX. Each split fixes the sign of one more comparison for generic rows of that block. There are only finitely many comparisons. The program must finish every branch by a matching or an exclusion, or it stops with a failed assertion.

**Integer ranges.** Every nonempty bundle in these partitions has size at most ten. All plane normals, including the initial constraints, have entries of magnitude at most ten. Polygon vertices arise from two independent boundary planes, so primitive coordinates are at most 200 by the cross product formula. Hence absolute dot products are at most 6000, and coordinates during clipping before reduction are at most 2,400,000. A convex polygon has at most one edge per bounding plane, giving at most $21^3+4$ rays even counting redundant directions in this bound. The sums of dot products fit signed 32-bit integers. Masks use at most 27 bits. Counts of terminal nodes use signed 64-bit integers.

## Reproduction

Extract the C++ block to `sharp.cpp` and both Python blocks in order to `Nine.py`. Use GCC with `g++ -std=c++17 -O3 sharp.cpp -o sharp` and run `python Nine.py` from that directory with assertions enabled in both languages. Independent pairs $(n,k)$ can be run in parallel. Each output line gives $n$, the three supplies in descending order, the candidate partition count, the number of matching leaves, and the number of exclusions or direct favorite assignments. The last two columns count terminal nodes after symmetry reduction.

| Extra goods | Population and supply cases | Matching leaves | Exclusions or favorite assignments |
| ---: | ---: | ---: | ---: |
| 2 | 15 | 112 | 258 |
| 3 | 51 | 2,115 | 1,570 |
| 4 | 119 | 21,086 | 6,575 |
| 5 | 230 | 127,862 | 27,032 |
| 6 | 395 | 652,613 | 101,256 |
| 7 | 624 | 4,081,669 | 748,291 |
| 8 | 927 | 15,802,596 | 2,604,637 |
| 9 | 1,316 | 97,153,866 | 20,385,316 |

All cases completed with assertions enabled. These counts describe the search tree and depend on its branching order.

```python
import itertools
import os
from pathlib import Path
import subprocess

def check(k,n,lines):
    expected={(n,c,b,a) for a,b,c in
              itertools.combinations_with_replacement(range(1,n+k),3)
              if a+b+c==n+k}
    rows=[tuple(map(int,line.split())) for line in lines]
    assert len(rows)==len(expected) and {r[:4] for r in rows}==expected
    assert all(len(r)==7 and min(r[4:])>=0 and r[5]+r[6]>0 for r in rows)
    return len(rows),sum(r[5] for r in rows),sum(r[6] for r in rows)

def totals(k,run):
    results=[check(k,n,run(k,n)) for n in range(2,3*k+1)]
    return tuple(map(sum,zip(*results)))

def fresh(k,n):
    exe=Path("sharp.exe" if os.name=="nt" else "sharp").resolve()
    return subprocess.check_output([str(exe),str(n),"0",str(k)]).splitlines()

expected={
    2: (15, 112, 258),
    3: (51, 2115, 1570),
    4: (119, 21086, 6575),
    5: (230, 127862, 27032),
    6: (395, 652613, 101256),
    7: (624, 4081669, 748291),
    8: (927, 15802596, 2604637),
    9: (1316, 97153866, 20385316),
}
for k in range(2,10):
    result=totals(k,fresh)
    print(k,result,flush=True)
    assert result==expected[k]
```

```cpp
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#ifdef NDEBUG
#error Assertions must be enabled
#endif
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;

// Primitive vertices in cyclic order, up to positive scaling.
using V=array<int,3>;
int dot(V a,V b){return a[0]*b[0]+a[1]*b[1]+a[2]*b[2];}
V primitive(V a){
    int g=gcd(gcd(a[0],a[1]),a[2]);
    if(g)for(int& v:a)v/=g;
    return a;
}
using Rays=vector<V>;
Rays clip(const Rays& r,V d,int sign){
    Rays out;
    for(size_t i=0;i<r.size();i++){
        V a=r[i],b=r[(i+1)%r.size()];
        int p=sign*dot(a,d),q=sign*dot(b,d);
        if(p>=0)out.push_back(a);
        if((p<0&&q>0)||(p>0&&q<0)){
            V v;
            for(int j=0;j<3;j++)v[j]=abs(p)*b[j]+abs(q)*a[j];
            out.push_back(primitive(v));
        }
    }
    return out;
}
// Candidate allocations and the linear tests used to rank them.
constexpr int N=30;
int n;
V supply;
struct Partition{
    array<V,N> x;
    array<vector<int>,N> tests;
};
map<V,int> idx;
vector<V> normals;
vector<Partition> parts;
int id(V d){
    d=primitive(d);
    int k=idx.emplace(d,idx.size()).first->second;
    if(k==(int)normals.size())normals.push_back(d);
    return k;
}
void generate(Partition& p,V left,int r){
    if(r==n){
        if(left!=V{})return;
        for(int i=0;i<n;i++){
            auto& t=p.tests[i]; t.clear();
            for(int j=0;j<n;j++)for(int k=0;k<3;k++)if(p.x[j][k]){
                V d;
                for(int a=0;a<3;a++)d[a]=p.x[i][a]-p.x[j][a]+(a==k);
                if(*max_element(d.begin(),d.end())>=1 && *min_element(d.begin(),d.end())<0)
                    t.push_back(id(d));
                else if(*min_element(d.begin(),d.end())<0)return;
            }
            sort(t.begin(),t.end());
            t.erase(unique(t.begin(),t.end()),t.end());
        }
        parts.push_back(p);
        return;
    }
    int limit=left[0]+left[1]+left[2]-(n-r-1);
    for(int a=0;a<=min(limit,left[0]);a++)
    for(int b=0;b<=min(limit-a,left[1]);b++)
    for(int c=0;c<=min(limit-a-b,left[2]);c++){
        if(!a&&!b&&!c)continue;
        V x={a,b,c};
        if(r&&p.x[r-1]>x)continue;
        p.x[r]=x;
        generate(p,{left[0]-a,left[1]-b,left[2]-c},r+1);
    }
}
struct Cone{
    Rays r;
    vector<unsigned char> status;
    Cone(Rays a):r(a){
        for(auto d:normals){
            int lo=0,hi=0,sum=0;
            for(V w:r){
                int z=dot(d,w);
                lo=min(lo,z);hi=max(hi,z);sum+=z;
            }
            status.push_back(lo>=0?0:hi<=0?3:sum<0?2:1);
        }
    }
};
using Box=array<const Cone*,N>;
using Arr=array<int,N>;
bool aug(int i,const Arr& adj,Arr& owner,int& used){
    while(int todo=adj[i]&~used){
        int j=__builtin_ctz(todo);
        used|=1<<j;
        if(owner[j]<0||aug(owner[j],adj,owner,used)){
            owner[j]=i;return true;
        }
    }
    return false;
}
bool match(const Arr& adj,Arr& owner){
    owner.fill(-1);
    for(int i=0;i<n;i++){
        int used=0;
        if(!aug(i,adj,owner,used))return false;
    }
    return true;
}
long long leaves;
void verify(const Box& box,const Partition& p,const Arr& o){
    V total{};
    int seen=0;
    for(int j=0;j<n;j++){
        int i=o[j];
        assert(i>=0&&i<n);
        seen|=1<<i;
        for(int t=0;t<3;t++){
            assert(p.x[j][t]>=0);
            total[t]+=p.x[j][t];
        }
        for(auto w:box[i]->r)
        for(int a=0;a<n;a++)for(int t=0;t<3;t++)if(p.x[a][t])
            assert(dot(w,p.x[j])>=dot(w,p.x[a])-w[t]);
    }
    assert(seen==(1<<n)-1&&total==supply);
    leaves++;
}
struct Check { V d; int cap; };
vector<Check> checks;
int excess,fav[N];
long long skips;
bool safe(const Box& box){
    if(n<=excess)return false;
    unsigned covered=0;
    for(auto &test:checks){
        unsigned maybe=0;
        int need=0;
        for(int a=0,b=0;a<n;a=b){
            b=a+1;
            while(b<n&&box[a]==box[b])b++;
            V z=test.d;
            z[fav[a]]--;
            int lo=0,hi=0;
            for(auto w:box[a]->r){
                int t=dot(z,w);
                lo=min(lo,t);
                hi=max(hi,t);
            }
            if(hi>0){
                maybe|=(1u<<b)-(1u<<a);
                if(lo>=0)need+=b-a;
            }
            if(need>test.cap)break;
        }
        if(need<=test.cap)covered|=maybe;
        if(covered==(1u<<n)-1)return false;
    }
    return true;
}
void solve(Box box,const vector<int>& ids){
    if(safe(box)){skips++;return;}

    int best=1000000,agent=-1,cut=-1;
    vector<int> keep;
    for(int q:ids){
        const auto& p=parts[q];
        Arr certain{},center{},possible{},o;
        for(int i=0;i<n;i++){
            if(i&&box[i]==box[i-1]){
                certain[i]=certain[i-1];center[i]=center[i-1];possible[i]=possible[i-1];
                continue;
            }
            int s=0;
            for(int j=0;j<n;j++){
                if(!j||p.x[j]!=p.x[j-1]){
                    s=0;
                    for(int d:p.tests[j]){
                        s=max(s,int(box[i]->status[d]));
                        if(s==3)break;
                    }
                }
                if(s<3)possible[i]|=1<<j;
                if(s<2)center[i]|=1<<j;
                if(!s)certain[i]|=1<<j;
            }
        }
        if(match(certain,o)){verify(box,p,o);return;}
        if(!match(possible,o))continue;
        keep.push_back(q);
        if(!match(center,o))continue;
        int count=0,who=-1,dir=-1;
        for(int j=0;j<n;j++)
        for(int d:p.tests[j])if(box[o[j]]->status[d]){
            count++;
            who=o[j];dir=d;
        }
        if(count<best){agent=who;cut=dir;best=count;}
    }
    assert(agent>=0);
    const Cone *p=box[agent];
    assert(p->status[cut]==1);
    Cone l(clip(p->r,normals[cut],1)),r(clip(p->r,normals[cut],-1));
    int a=agent,b=agent+1;
    while(a&&box[a-1]==p)a--;
    while(b<n&&box[b]==p)b++;
    for(int k=a;k<=b;k++){
        for(int i=a;i<b;i++)box[i]=i<k?&l:&r;
        solve(box,keep);
    }
}
int chain(int u,int v,int x=0,int y=0,int dx=-1,int dy=0){
    int best=0;
    for(const auto& t:checks){
        int a=t.d[u],b=t.d[v];
        if(dx>=0&&(a<=x||b>=y||(y-b)*dx<=dy*(a-x)))continue;
        best=max(best,t.cap+chain(u,v,a,b,dx<0?1:a-x,dx<0?0:y-b));
    }
    return best;
}
void start(const vector<int>& ids){
    Cone A({{1,0,0},{1,1,0},{1,1,1},{1,0,1}});
    Cone B({{0,1,0},{1,1,0},{1,1,1},{0,1,1}});
    Cone C({{0,0,1},{1,0,1},{1,1,1},{0,1,1}});
    for(int a=0;a<=n;a++)for(int b=0;b<=n-a;b++){
        Box box{};
        for(int i=0;i<n;i++){
            box[i]=i<a?&A:i<a+b?&B:&C;
            fav[i]=i<a?0:i<a+b?1:2;
        }
        V f={a,b,n-a-b};
        if(n>=excess&&a<=supply[0]&&b<=supply[1]&&n-a-b<=supply[2]){
            skips++;continue;
        }
        checks.clear();
        for(int x=0;x<=min(supply[0],excess);x++)
        for(int y=0;y<=min(supply[1],excess-x);y++)
        for(int z=0;z<=min(supply[2],excess-x-y);z++){
            int l=x+y+z,cap=excess-l+2;
            if(l<2)continue;
            int fans=(x?a:0)+(y?b:0)+(z?n-a-b:0);
            if(fans>cap)continue;
            int used=(x?supply[0]:0)+(y?supply[1]:0)+(z?supply[2]:0);
            if(used>2*excess-l+2+(fans>0))continue;
            if(max({x,y,z})==l){
                int r=max(0,fans-1);
                if(r*(l-1)+1>excess)continue;
                if(l*max(1,r*l+1-excess)>used)continue;
            }
            checks.push_back({{x,y,z},cap});
        }
        int hi=max_element(f.begin(),f.end())-f.begin();
        if(f[hi]>excess&&chain((hi+1)%3,(hi+2)%3)<n){
            skips++;continue;
        }
        solve(box,ids);
    }
}
int main(int argc,char**argv){
    assert(argc==4);
    n=atoi(argv[1]);
    assert(n>=2&&n<=N);
    int k=atoi(argv[3]);assert(k>=2&&k<=10);
    excess=k; int m=n+k;
    for(int a=(m+2)/3;a<=m-2;a++)
    for(int b=(m-a+1)/2;b<=min(m-a-1,a);b++){
        supply={a,b,m-a-b};
        int task=atoi(argv[2]);
        if(task>0&&task!=a)continue;
        parts.clear();idx.clear();normals.clear();
        Partition p{};
        generate(p,supply,0);
        vector<int> ids(parts.size());
        iota(ids.begin(),ids.end(),0);
        leaves=skips=0;
        start(ids);
        cout<<n<<" "<<a<<" "<<b<<" "<<m-a-b<<" "<<parts.size()<<" "<<leaves<<" "<<skips<<endl;
    }
}
```
