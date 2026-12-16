# Independent replay of the disk inequalities

This program implements the four numerical tests in [Zhang and Yang, Lemma 9 and Appendix A](https://hexagonmath.org/pdf/2612.02294v1#page=9). It uses their formulas, error estimates and grids. The [packing proof](Packing.md) uses the resulting inequalities. For an independent check on the angular constants, run the rational program below alongside the file atlas493.py from [Finite checks](Checks.md). Compile the last program as C++17 with assertions enabled. No downloaded executable or precomputed table is needed.

Use grid denominator $N=20000$, integration denominator $H=100N$ and value denominator $P=10^8$. The integer array for radius $t/100$ stores a lower integral sum for the circular segment primitive. Rounding the ordinates and using right endpoints cost at most $4P/H+1=201$ units including final truncation. For the two-primitive formula of Lemma 8, adding the angular and square root truncation errors keeps the total below 500. In the branch with twice a difference, the two nonnegative primitive errors have the same sign and their difference is bounded by 201. In the remaining nonzero branch the error is bounded by twice 201 plus two units. Integer division then encloses the normalized area above and below. All products use signed 64-bit arithmetic, including the intermediate angular numerator, whose magnitude is below $2\cdot10^{17}$.

The first calculation uses the monotone upper corner of each square. The two weighted tests split parameter rectangles until upper and lower corners chosen by the weight signs certify the inequality. The cap calculation registers each square at the first compatible cap interval. A prefix maximum gives the best compatible upper area for every integer budget. The loops over the two smallest budgets cover all triples by monotonicity. The outputs agree with all four extrema reported in Appendix A, including the two counts of retained leaves.

The weighted lines give the piece count, number of retained leaves, maximum left side and allowed right side in units of $1/(1000P)$. The other two maxima are in units of $1/P$.

## atlas_angles.py

~~~text
Uncovered fraction strictly above 0.000000128
Word counting passed for every labelled graph on 2 through 5 vertices
Disk constants checked by rational intervals
~~~

~~~python
from math import comb
from fractions import Fraction as Q
from atlas493 import pi0, pi1
P = 10**8
# theta = pi/2 - arcsin(1/3)
def term(i):
    return Q(comb(2*i,i),4**i*(2*i+1)*3**(2*i+1))
s = sum(term(i) for i in range(12))
lo,hi = pi0/2 - s - Q(9,8)*term(12), pi1/2 - s
for x,y,r in [(pi0,pi1,314159265),(lo,hi,123095941),
              (lo/(2*pi1),hi/(2*pi0),19591327)]:
    assert r <= P*x < P*y < r+1
assert 8*35355339**2<P**2<8*35355340**2
print('Disk constants checked by rational intervals')
~~~

## atlas_disk.cpp

~~~text
Two 72905301
Weighted 3 1167506 2738291361 2738291386
Weighted 4 1495665 8208079360 8208079411
Cap 38369946
~~~

~~~cpp
// Independent integer checks of Zhang and Yang, Lemma 9, following Appendix A.
// Compile in C++17 with assertions enabled.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
#include <array>
#include <utility>
using namespace std;
using Z = long long;
constexpr Z P=100000000, N=20000, pi0=314159265;
using Weight=pair<int,int>;
vector<Z> G[101];
void prepare(int t) {
    Z r=t*20000, y=r, total=0;
    G[t].push_back(0);
    for(Z x=1;x<=r;x++) {
        while(y*y+x*x>r*r) --y;
        total+=y;
        if(x%100==0) G[t].push_back(total/20000);
    }
}
Z area(int t,Z d,Z s,bool up) {
    Z r=200*t, g=G[t][min(d,r)], f=G[t][min(abs(s),r)]*(s<0?-1:1);
    Z A;
    if(9*d*d+9*s*s-6*d*s<=8*r*r)
        A=f-g+(123095941*r*r+35355339*(d*d+s*s-6*d*s))/(N*N);
    else if(3*s<=d) A=0;
    else if(s>3*d) A=2*(f-g);
    else A=pi0*r*r/(N*N)-2*g;
    assert(A>=-500 && A<=7*P);
    return up?1+(A+500)*P/(2*pi0):max(0LL,(A-500)*P/(2*(pi0+1)));
}
void two() {
    Z peak=0;
    for(int i=0;i<1000;i++) for(int j=0;j<1000;j++) {
        Z s=min(N,((i+j+2)*20LL*1733+999)/1000);
        peak=max(peak,area(100,i*20,N,true)+area(100,j*20,s,true));
    }
    cout<<"Two "<<peak<<endl;
    assert(peak<=P-19591328-7400000);
}
void weighted(int k,int dmax,int smax,vector<Weight> weights,Z deficit) {
    Z bound=0,peak=0,leaves=0;
    for(auto [t,w]:weights) bound+=w*t*t;
    bound=(P-19591328)*bound/10000-1000*deficit;
    vector<array<int,4>> pending{{0,dmax,-dmax,smax}};
    while(!pending.empty()) {
        auto [a,b,c,d]=pending.back();
        pending.pop_back();
        if(b+d<0) continue;
        Z value=0;
        for(auto [t,w]:weights)
            value+=w*(w>0?area(t,a,d,true):area(t,b,c,false));
        value*=k;
        if(value<=bound) {
            peak=max(peak,value);
            ++leaves;
        } else {
            assert(max(b-a,d-c)>1);
            if(b-a>=d-c) {
                int m=(a+b)/2;
                pending.push_back({a,m,c,d});
                pending.push_back({m,b,c,d});
            } else {
                int m=(c+d)/2;
                pending.push_back({a,b,c,m});
                pending.push_back({a,b,m,d});
            }
        }
    }
    cout<<"Weighted "<<k<<" "<<leaves<<" "<<peak<<" "<<bound<<endl;
}
void cap() {
    constexpr int L=4000;
    vector<vector<pair<int,int>>> incoming(840);
    for(int d=0;d<840;d++) for(int s=max(-840,-d-2);s<2000;s++) {
        int first=max(0,(s*1000+1732)/1733-d-2);
        if(first>=840) continue;
        assert(s*1000<=1733*(d+first+2));
        assert(!first || s*1000>1733*(d+first+1));
        int q=L*area(100,10*d+10,10*s,false)/P;
        int z=area(70,10*d,10*s+10,true);
        assert(0<=q && q<=L);
        incoming[first].push_back({q,z});
    }
    vector<int> B(L+1);
    Z peak=0;
    for(int c=0;c<840;c++) {
        for(auto [q,z]:incoming[c]) B[q]=max(B[q],z);
        for(int i=1;i<=L;i++) B[i]=max(B[i],B[i-1]);
        int Q=L*(P-19591327-area(100,10*c+10,N,false))/P;
        assert(0<=Q && Q<=L);
        int best=0;
        for(int i=0;i*3<=Q;i++) for(int j=i;2*j<=Q-i;j++)
            best=max(best,B[i]+B[j]+B[Q-i-j]);
        peak=max(peak,area(70,10*c,N,true)+best);
    }
    cout<<"Cap "<<peak<<endl;
    assert(100*(peak+1000000)<=(P-19591328)*49);
}
int main(){
    for(int t:{20,25,30,35,55,70,85,100}) prepare(t);
    two();
    weighted(3,6720,16000,{{25,-5},{30,-8},{55,346},{85,-986},{100,654}},900000);
    weighted(4,5000,12000,{{20,-65},{30,103},{35,382},{70,-948},{100,515}},150000);
    cap();
}
~~~

[Overview and companion proofs](README.md)
