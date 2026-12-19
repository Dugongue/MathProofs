// Independent check of the explicit constructions: for every k in [28, 400], build the point multiset
// (Barker patterns with multiplicities solving the load equations, plus listed extra patterns),
// and verify directly: every pattern nonempty, all patterns pairwise intersect, every block load <= k,
// and total number of points = floor(23k/7) - [k mod 21 in E].  Integer arithmetic only.
#include <bits/stdc++.h>
using namespace std;
typedef long long ll;
const int NV=14;
int Bm[NV] = {7680, 2209, 4152, 4544, 804, 2132, 1122, 1164, 9489, 658, 2314, 8777, 12295, 10400};
struct W { vector<int> extras; vector<pair<int,int>> slack; };
int main(){
    map<int,W> w;
    w[0]={{},{}}; w[3]={{},{{13,6}}}; w[4]={{},{{13,1}}}; w[5]={{617,713,2633},{}}; w[8]={{},{{13,2}}};
    w[9]={{617,659,713,2633},{}}; w[10]={{617,617,713,713,2633,2633},{}}; w[12]={{},{{13,3}}};
    w[13]={{},{{4,1},{8,1},{10,1}}}; w[16]={{},{{13,4}}}; w[17]={{},{{5,1},{7,1},{11,1}}}; w[20]={{},{{13,5}}};
    w[1]={{615,659,713,2633},{{3,1},{12,1}}}; w[2]={{},{{13,11}}}; w[6]={{},{{13,12}}}; w[7]={{},{{13,7}}};
    w[11]={{},{{13,8}}}; w[14]={{617,617,659,713,713,2633,2633},{}}; w[15]={{},{{13,9}}};
    w[18]={{615,666,713,2633},{{12,1}}}; w[19]={{},{{13,10}}};
    set<int> E={1,2,6,7,11,14,15,18,19};
    // exact inverse of M (rationals with common denominator) via fraction-free Gauss-Jordan on long double-free ints
    // Solve M m = b by Cramer-free elimination with rationals (num/den in long long, small sizes).
    auto solve=[&](vector<ll> b, vector<ll>& m)->bool{
        // augmented matrix of rationals
        vector<vector<pair<ll,ll>>> A(NV, vector<pair<ll,ll>>(NV+1));
        auto norm=[](pair<ll,ll> x){ if(x.second<0){x.first=-x.first;x.second=-x.second;} ll g=__gcd(llabs(x.first),x.second); if(!g)g=1; return make_pair(x.first/g,x.second/g); };
        for(int v=0;v<NV;v++){ for(int j=0;j<NV;j++) A[v][j]={(Bm[j]>>v)&1,1}; A[v][NV]={b[v],1}; }
        for(int c=0;c<NV;c++){
            int p=c; while(A[p][c].first==0) p++; swap(A[p],A[c]);
            auto piv=A[c][c];
            for(int j=0;j<=NV;j++) A[c][j]=norm({A[c][j].first*piv.second, A[c][j].second*piv.first});
            for(int r=0;r<NV;r++) if(r!=c && A[r][c].first){ auto f=A[r][c];
                for(int j=0;j<=NV;j++){ auto x=A[r][j], y=A[c][j]; // x - f*y
                    ll n = x.first*(f.second*y.second) - f.first*y.first*x.second; ll d = x.second*f.second*y.second; A[r][j]=norm({n,d}); } }
        }
        m.assign(NV,0);
        for(int i=0;i<NV;i++){ if(A[i][NV].second!=1) return false; m[i]=A[i][NV].first; }
        return true;
    };
    int bad=0;
    for(int k=28;k<=400;k++){
        int r=k%21; W& x=w[r];
        vector<ll> b(NV,k);
        for(auto& s: x.slack) b[s.first]-=s.second;
        for(int e: x.extras) for(int v=0;v<NV;v++) if(e>>v&1) b[v]--;
        vector<ll> m; if(!solve(b,m)){ printf("k=%d nonintegral\n",k); bad++; continue; }
        vector<pair<int,ll>> pts; // pattern, multiplicity
        for(int j=0;j<NV;j++){ if(m[j]<0){ printf("k=%d negative\n",k); bad++; } pts.push_back({Bm[j],m[j]}); }
        for(int e: x.extras) pts.push_back({e,1});
        ll N=0; vector<ll> load(NV,0);
        for(auto& p: pts){ if(p.second<=0) continue; if(p.first==0){bad++;} N+=p.second; for(int v=0;v<NV;v++) if(p.first>>v&1) load[v]+=p.second; }
        for(auto& p: pts) for(auto& q: pts) if(p.second>0 && q.second>0 && !(p.first&q.first)){ printf("k=%d disjoint patterns\n",k); bad++; }
        for(int v=0;v<NV;v++) if(load[v]>k){ printf("k=%d overload\n",k); bad++; }
        ll target = (23LL*k)/7 - (E.count(r)?1:0);
        if(N!=target){ printf("k=%d N=%lld target=%lld\n",k,N,target); bad++; }
    }
    printf("checked k=28..400, failures=%d\n",bad);
}
