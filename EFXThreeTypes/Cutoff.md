# Complete EFX with three types and a bounded number of extra goods

**Theorem (computer-assisted).** Let there be $n\ge1$ agents and at most $n+7$ goods of at most three types. Suppose every agent has nonnegative additive values, constant on each type. There is a complete allocation that is envy-free up to any good, including removal of a good worth zero.

The number of agents is unrestricted. A type consists of goods that have equal value to each agent. There is no bound on the number of different valuation rows. The result does not cover arbitrary numbers of goods of three types or general additive EFX.

For context, [Chaudhury, Garg and Mehlhorn](https://arxiv.org/abs/2002.05119) prove EFX for three agents with unrestricted additive goods, and [Cui, Wang and Wei](https://arxiv.org/abs/2612.20620) treat at most four extra goods for arbitrary monotone valuations. The verification below includes the smaller cases independently. For $n=1$ give all goods to the sole agent. For $m\le n$ use singletons. For $m=n+1$, let the first $n-1$ agents take a favorite remaining good, then give both remaining goods to the last agent. Each singleton holder chose before both goods of that pair.

## Why only finitely many agent counts matter

Fix the excess $k=m-n\ge2$ and a maximum of $t$ types. If there is a counterexample, choose one with the fewest agents for these parameters. We may take every entry strictly positive and all type values distinct within each row. Indeed every allocation has a strict violation, and sufficiently small perturbations within the type model preserve one such violation for each of the finitely many allocations. Name each agent's favorite type.

For a count vector $d$ with $2\le |d|=\sum_j d_j\le k$ write
$$
 R(d)=\{i:v_i\cdot d>\max_j v_{ij}\}.
$$
Here the maximum is over the types present in the original instance. Call $d$ eligible if $|R(d)|\le k-|d|+2$.

**Cover lemma.** The sets $R(d)$ for eligible $d$ cover every agent in the minimal counterexample.

Remove agent $i$ and one copy of her favorite. The remaining problem has the same excess, hence a complete EFX allocation by minimality. All bundles are nonempty since valuations are positive and some bundle has size at least two. Restore $i$ with just her favorite. Nobody can object to this singleton. Hence $i$ must object to some old bundle after a deletion. Let $d$ be its remainder. Its size is at least two by the choice of favorite, and at most $k$ by counting the extra goods.

There are at most $1+k-|d|$ nonsingleton bundles in the reduced allocation, since one uses $|d|$ extra goods and each other nonsingleton uses at least one. Every remaining member of $R(d)$ must hold a nonsingleton. If such a member held a singleton, its value to her would be strictly below that of the remainder, contradicting EFX. Counting $i$ as well proves eligibility and the cover lemma.

In particular, for any fixed $t,k$ a counterexample, if one exists, occurs with at most
$$
 \sum_{\ell=2}^k (k-\ell+2)\binom{t+\ell-1}{\ell}
$$
agents. This already reduces the entire fixed-parameter existence question to finitely many tests. For each finite size one can use exact linear feasibility, choosing a strict violation for each allocation and scaling the positive margins to at least one. The bound can be reduced substantially for three types.

## The three-type bound

If no type is the favorite of more than $k$ agents then $n\le3k$. Otherwise take a type with more than $k$ supporters. It cannot occur in any eligible vector, since adding even one other good to it gives every supporter strictly more than her favorite. Thus the eligible vectors in the cover use only the other two coordinates. If fewer than two other types are present, append zero coordinates and extend the valuations there by arbitrary positive numbers when using the geometry below.

Take an inclusion-minimal subcover. Each selected point $(x,y)$ has a private agent who belongs to its rejection set and to no other selected rejection set. That agent's positive linear functional is strictly larger at this point than at every other selected point. Consequently no two points are coordinatewise comparable. In increasing order of $x$, their $y$ coordinates strictly decrease. Moreover, the positive ratios
$$
 (y_j-y_{j+1})/(x_{j+1}-x_j)
$$
strictly increase. Indeed the private agent at an interior point must have her ratio of first to second coordinate value strictly above the preceding slope magnitude and strictly below the following one.

Each point covers at most $k+2-x-y$ agents. Maximize the sum of these weights over such chains in the integer triangle $2\le x+y\le k$, $x,y\ge0$. The following recurrence uses the previous horizontal increment and vertical drop, initially $(1,0)$. The chain can always end at the current point. Strict increase of the horizontal coordinate makes the recurrence finite.

```python
from functools import cache
def bound(k):
    pts=[(x,l-x) for l in range(2,k+1) for x in range(l+1)]
    @cache
    def best(x,y,dx,dy):
        return k+2-x-y+max([0]+[best(a,b,a-x,y-b) for a,b in pts
              if a>x and b<y and (y-b)*dx>dy*(a-x)])
    return max(best(x,y,1,0) for x,y in pts)
assert [bound(k) for k in range(2,8)] == [4,7,10,13,16,19]
```

Thus in both cases $n\le3k$ for each excess from two to seven. It remains to check only $2\le n\le 3k$, at most 21 agents.

## Reducing the finite checks to matching

We use the [valuation cones and symmetry argument](Search.md) with a different allocation search. Each agent's possible valuation rows form a cone represented by integer rays. Initially all cones are the nonnegative orthant. Intersecting with the plane of coordinate sum one gives a polygon. All-zero rows are included throughout. A node denotes the product of the agents' cones.

For each candidate multiset of nonempty bundles exhausting the supplies, form a bipartite graph between agents and bundle positions. An agent can take a bundle if, on **every** ray of her cone, it is worth at least every bundle after every possible one-good deletion. A perfect matching certifies the whole node by linearity. The verifier recomputes all these inequalities on the original bundle vectors, checks the supply totals and checks that the owners form a permutation. Equal bundles still occupy different positions.

If there is no certifying matching yet, the search uses matchings at interior representatives to find a comparison that cuts a cone. It splits the polygon along the corresponding plane using the clipping formula in the linked note. Every cut is asserted to have points on both strict sides. For a block of $h$ agents with the same cone, only $h+1$ assignments of the two halves need checking, since any other assignment is a permutation within the block. The set of possible profiles is invariant under those permutations, and permuting all matched bundles back preserves EFX. Pruning of candidate partitions and the choice of cut affect speed only. A missing candidate causes an assertion failure rather than a certified leaf. Every successful return is justified either by a direct leaf check or by the coverage of all children.

We use all positive sorted triples summing to $n+k$. A profile with fewer types is obtained by splitting types into identical subtypes. A permutation of the three coordinates sorts their supplies without changing any comparisons.

## Replay

The table counts all 1,434 sorted positive supply cases and all 76,176,398 verified leaves. A leaf represents a region of real-valued profiles, including its boundary.

| Extra goods | Agent counts | Triples | Leaves |
| ---: | ---: | ---: | ---: |
| 2 | 2–6 | 15 | 1,187 |
| 3 | 2–9 | 51 | 25,779 |
| 4 | 2–12 | 119 | 250,953 |
| 5 | 2–15 | 230 | 2,063,872 |
| 6 | 2–18 | 395 | 9,443,628 |
| 7 | 2–21 | 624 | 64,390,979 |

Save the C++ block as `hall.cpp`. Compile with `g++ -std=c++17 -O3 hall.cpp -o hall` and keep assertions enabled. The next Python block uses the current directory. A positive second argument to the executable selects the largest type count for a single batch. Zero runs every triple. Each line of output lists the agent count, the three supplies, the number of candidate partitions and the leaf count.

```python
from itertools import combinations_with_replacement
from pathlib import Path
import os
import subprocess

exe = Path("hall.exe" if os.name == "nt" else "hall").resolve()
expected = {2: (15, 1187), 3: (51, 25779), 4: (119, 250953), 5: (230, 2063872), 6: (395, 9443628), 7: (624, 64390979)}
for k in range(2,8):
    cases = leaves = 0
    for n in range(2,3*k+1):
        output = subprocess.check_output([str(exe),str(n),"0",str(k)],text=True)
        rows = [tuple(map(int,line.split())) for line in output.splitlines()]
        wanted = {(n,c,b,a) for a,b,c in combinations_with_replacement(range(1,n+k),3)
                  if a+b+c == n+k}
        assert {row[:4] for row in rows} == wanted and len(rows) == len(wanted)
        assert all(p>0 and h>0 for _,_,_,_,p,h in rows)
        cases += len(rows)
        leaves += sum(row[-1] for row in rows)
    print(k,cases,leaves)
    assert (cases,leaves) == expected[k]
```

The verifier needs only small integer arithmetic for geometry. Every generated bundle is nonempty and has size at most eight. Every test normal therefore has coordinates of absolute value at most eight. Each primitive vertex is a normalized cross product of two bounding normals, so every coordinate is at most 128. Every dot product has magnitude at most 3,072 and the interpolation before reduction has coordinates at most twice 3,072 times 128. Even summing one dot product per vertex fits signed 32-bit arithmetic, since there are at most $17^3$ test normals plus the initial coordinate bounds and each bounding line contributes at most one polygon side. The graph masks use at most 21 bits. The leaf counter uses a signed 64-bit integer.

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
constexpr int N=21;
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
void solve(Box box,const vector<int>& ids){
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
int main(int argc,char**argv){
    assert(argc==4);
    n=atoi(argv[1]);
    assert(n>=2&&n<=N);
    int k=atoi(argv[3]);assert(k>=2&&k<=7);
    int m=n+k;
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
        Cone all({{1,0,0},{0,1,0},{0,0,1}});
        Box box;box.fill(&all);
        leaves=0;
        solve(box,ids);
        cout<<n<<" "<<a<<" "<<b<<" "<<m-a-b<<" "<<parts.size()<<" "<<leaves<<endl;
    }
}
```
