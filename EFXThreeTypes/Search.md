# Complete EFX for three types by splitting groups of agents

There are at most three types of goods. An agent assigns the same value to every copy of a type. Values are nonnegative reals, additive across goods, and may vary freely across agents. We require **complete EFX** even for removal of a good worth zero. Writing $v_i$ for agent $i$'s three values and $X_i$ for her vector of counts, this means all goods are assigned and

$$
v_i\cdot X_i\ \ge\ v_i\cdot X_j-v_{it}
\qquad\text{whenever }X_{jt}>0.
$$

## Results

**Theorem 1 (computer-assisted).** Complete EFX exists for all profiles in these ranges.

| Agents | Maximum total goods | Positive sorted supply triples | Leaves checked |
|---:|---:|---:|---:|
| 4 | 22 | 314 | 1,277,035 |
| 5 | 16 | 123 | 380,676 |
| 6 | 14 | 83 | 188,355 |
| 7 | 13 | 67 | 104,779 |
| 8 | 13 | 67 | 106,040 |

[Atashbar's Theorem 1](https://hexagonmath.org/pdf/2612.00537v1#page=2) gives the respective bounds 15, 12 and 10 for four, five and six agents by splitting cones of valuations. We use that approach and exploit the symmetry of all agents in a common cone at **each** split. The counts include all totals from three up to the stated maximum. For fewer than three goods use singletons. With at least three goods but fewer than three types, split types into identical subtypes until there are three nonempty types.

## Proof by recursive coverage

Take a box $C_1\times\cdots\times C_n$ of polyhedral cones of possible valuation rows. Store each cone by primitive nonnegative integer generators, in cyclic order on intersecting it with the plane where the coordinates sum to one. The zero row belongs to every cone. The initial cone is the nonnegative orthant.

A leaf supplies an allocation. Directly check its nonnegative counts, column totals and the displayed inequalities on every generator of each agent's cone. The inequalities are linear in a single valuation row, so they hold on the entire box.

At an internal node choose a cone $C$ and a plane $v\cdot d=0$ cutting its interior. Keep both closed halves. In a given half keep each generator on its side of the plane, including equality. If consecutive generators $a,b$ are on opposite strict sides, insert

$$
|a\cdot d|\,b+|b\cdot d|\,a
$$

divided by the gcd of its entries. This is polygon clipping on the plane of coordinate sum one, expressed in homogeneous coordinates. All new vertices are either retained vertices or these intersections.

**Agent symmetry.** Suppose a consecutive block of $h$ agents has the same cone $C$. Use $h+1$ children. In child $k$ place the first $k$ of those agents on the positive side and the remaining $h-k$ on the negative side. For any profile in the parent box, choose a side for each row of the block, with either choice on the plane. A permutation within the block places this profile in one child. Permuting the resulting bundles back preserves every EFX inequality, since it relabels both agents in each comparison. This justifies induction from the leaves and avoids $2^h$ labeled cases. Zero values and ties require no perturbation.

Allocation pruning and scores merely select leaves and cutting planes. The search prefers candidates passing at the sum of the generators with few tests still undecided. A failed search exits with an error. Regardless of these choices, a successful run proves coverage because every branch uses both halves up to permutation and every leaf is checked directly.

## Arithmetic and replay

Use C++17 with 32-bit or wider signed integers and assertions enabled. Every coordinate of a test normal has absolute value at most 24 in the runs below. Each primitive generator lies on two independent bounding planes, so its coordinates are bounded by $2\cdot24^2=1152$ by the cross product formula. Dot products are bounded by $3\cdot24\cdot1152=82944$. The unreduced clipping formula uses coordinates at most $2\cdot82944\cdot1152$, inside signed 32-bit range. For supplies $m_1,m_2,m_3$, each test component is between $-m_t$ and $m_t+1$. The number of possible raw normals is at most $\prod_t(2m_t+2)$, at most $18^3$ since the total never exceeds 24. Including the initial three bounding planes still leaves the sum of all generator evaluations within signed 32-bit range. No plane can cut the same branch twice for one agent.

Save the program as `check.cpp` and compile without disabling assertions. Output columns are the number of agents, total goods, sorted supply triple, number of candidates retained initially and number of checked leaves. Each listed run must exit successfully.


```sh
g++ -std=c++17 -O3 check.cpp -o check
./check 4 3 22
./check 5 3 16
./check 6 3 14
./check 7 3 13
./check 8 3 13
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
constexpr int MAXN=8;
using Set=array<unsigned short,3*(MAXN-1)>;
struct Alloc{Set row[MAXN];};
int n;
V supply;
vector<array<V,MAXN>> bundles;
vector<V> normals;
map<V,int> idx;
vector<Alloc> pool;
int id(V d){
    d=primitive(d);
    int k=idx.emplace(d,idx.size()).first->second;
    if(k==(int)normals.size())normals.push_back(d);
    assert(k<65536);return k;
}
void enumerate(V left,vector<V>& X){
    if(int(X.size())<n-1){
        for(int a=0;a<=left[0];a++)
        for(int b=0;b<=left[1];b++)
        for(int c=0;c<=left[2];c++){
            X.push_back({a,b,c});
            enumerate({left[0]-a,left[1]-b,left[2]-c},X);
            X.pop_back();
        }
        return;
    }
    X.push_back(left);
    Alloc z{};
    bool keep=true;
    for(int i=0;i<n&&keep;i++){
        int r=0;
        for(auto y:X)for(int t=0;t<3;t++)if(y[t]){
            V d;
            for(int j=0;j<3;j++)d[j]=X[i][j]-y[j]+(t==j);
            if(*min_element(d.begin(),d.end())>=0)continue;
            if(*max_element(d.begin(),d.end())<=0){keep=false;break;}
            assert(r<int(z.row[i].size()));
            z.row[i][r++]=id(d);
        }
    }
    if(keep){
        pool.push_back(z);
        array<V,MAXN> copyX{};
        copy(X.begin(),X.end(),copyX.begin());
        bundles.push_back(copyX);
    }
    X.pop_back();
}
// Status 0 means valid throughout. Status 3 excludes the interior.
// Crossing tests have status 1 if they pass at the sum of rays, 2 otherwise.
struct Cone{
    Rays r;
    vector<unsigned char> status;
    Cone(Rays a):r(a){
        status.resize(normals.size());
        for(int j=1;j<int(normals.size());j++){
            int lo=0,hi=0,sum=0;
            for(V v:r){
                int z=dot(v,normals[j]);
                lo=min(lo,z);hi=max(hi,z);sum+=z;
            }
            status[j]=lo>=0?0:hi<=0?3:sum<0?2:1;
        }
    }
};
using Box=array<const Cone*,MAXN>;
long long leaves=0;
// Direct verification of a leaf, independent of the candidate scoring.
void verify(const Box& box,int k){
    const auto& x=bundles.at(k);
    V total{};
    for(int i=0;i<n;i++){
        assert(!box[i]->r.empty());
        for(int j=0;j<3;j++){
            assert(x[i][j]>=0);
            total[j]+=x[i][j];
        }
        for(V w:box[i]->r)
        for(int j=0;j<n;j++)
        for(int t=0;t<3;t++)if(x[j][t])
            assert(dot(w,x[i])>=dot(w,x[j])-w[t]);
    }
    assert(total==supply);
}
void solve(Box box,const vector<int>& ids){
    vector<int> next;
    int best=1000,agent=-1,cut=0;
    for(int k:ids){
        const auto& z=pool[k];
        int score=0,i0=-1,d0=0;
        bool possible=true;
        for(int i=0;i<n&&possible;i++){
            auto& st=box[i]->status;
            for(auto d:z.row[i]){
                if(!d)break;
                if(st[d]==3){possible=false;break;}
                if(st[d]){
                    score+=st[d]==2?1000:1;
                    i0=i;d0=d;
                }
            }
        }
        if(!possible)continue;
        if(!score){verify(box,k);leaves++;return;}
        next.push_back(k);
        if(score<best){best=score;agent=i0;cut=d0;}
    }
    if(agent<0){
        cerr<<"Uncovered profile\n";
        for(int i=0;i<n;i++){
            V c{};
            for(auto v:box[i]->r)for(int j=0;j<3;j++)c[j]+=v[j];
            cerr<<c[0]<<" "<<c[1]<<" "<<c[2]<<"\n";
        }
        exit(1);
    }
    const Cone *c=box[agent];
    assert(c->status[cut]==1);
    Cone left(clip(c->r,normals[cut],1)),right(clip(c->r,normals[cut],-1));
    // Permute agents in this block to group those in the same half.
    int a=agent,b=agent+1;
    while(a&&box[a-1]==c)a--;
    while(b<n&&box[b]==c)b++;
    for(int k=a;k<=b;k++){
        for(int i=a;i<b;i++)box[i]=i<k?&left:&right;
        solve(box,next);
    }
}
int main(int argc,char**argv){
    assert(argc==4);
    n=atoi(argv[1]);assert(n>=4&&n<=MAXN&&atoi(argv[3])<=24);
    for(int s=atoi(argv[2]);s<=atoi(argv[3]);s++)
    for(int a=(s+2)/3;a<=s-2;a++)
    for(int b=(s-a+1)/2;b<=min(s-a-1,a);b++){
        bundles.clear();
        supply={a,b,s-a-b};
        leaves=0;pool.clear();normals.clear();idx.clear();id({});
        vector<V>X;
        enumerate(supply,X);
        vector<int> ids(pool.size());
        iota(ids.begin(),ids.end(),0);
        Cone all({{1,0,0},{0,1,0},{0,0,1}});
        Box start;start.fill(&all);
        solve(start,ids);
        cout<<n<<" "<<s<<" "<<a<<" "<<b<<" "<<s-a-b<<" "<<pool.size()<<" "<<leaves<<endl;
    }
}
```
