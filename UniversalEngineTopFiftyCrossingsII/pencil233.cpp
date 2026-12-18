// Enumeration-only: pencil rank formula on 2x3x3 tensors over F_3.
// Exact rank by: rank<=2 table of all sums of two rank-one tensors; rank<=3 iff T-R in table;
// otherwise the rank is recorded as 4 (rank >= 4 is what is checked; the formula never exceeds 4 here).
// Inputs: all (I,A), A in M_3(F_3), and random tensors.
// delta: jets at rational points, evaluation at degree-2 points, and an irreducible cubic test.
// g++ -O2 -std=c++17 pencil233.cpp -o pencil233 ; ./pencil233 NRANDOM
#include <cstdio>
#include <vector>
#include <cstdlib>
#include <algorithm>
#include <unordered_set>
#include <set>
#include <random>
using namespace std;
const int p=3, n=3, m=3, E=18; int NU=2;
int md(long long v){ v%=p; if(v<0) v+=p; return (int)v; }
int inv(int a){ return a==1?1:2; }
int rankFp(vector<vector<int>> M){ int R=M.size(),C=M[0].size(),r=0; for(int c=0;c<C&&r<R;c++){int piv=-1;for(int i=r;i<R;i++) if(M[i][c]){piv=i;break;} if(piv<0) continue; swap(M[r],M[piv]); int iv=inv(M[r][c]); for(int i=0;i<R;i++) if(i!=r&&M[i][c]){int f=md((long long)M[i][c]*iv); for(int k=0;k<C;k++) M[i][k]=md(M[i][k]-(long long)f*M[r][k]);} r++;} return r; }
struct G{int a,b;};
G gadd(G x,G y){return {md(x.a+y.a),md(x.b+y.b)};} G gsub(G x,G y){return {md(x.a-y.a),md(x.b-y.b)};}
G gmul(G x,G y){return {md((long long)x.a*y.a+(long long)NU*x.b*y.b),md((long long)x.a*y.b+(long long)x.b*y.a)};}
G ginv(G x){int nr=md((long long)x.a*x.a-(long long)NU*x.b*x.b);int iv=inv(nr);return {md((long long)x.a*iv),md(-(long long)x.b*iv)};}
bool gz(G x){return x.a==0&&x.b==0;}
int rankFq(vector<vector<G>> M){int R=M.size(),C=M[0].size(),r=0;for(int c=0;c<C&&r<R;c++){int piv=-1;for(int i=r;i<R;i++) if(!gz(M[i][c])){piv=i;break;} if(piv<0) continue; swap(M[r],M[piv]); G iv=ginv(M[r][c]); for(int i=0;i<R;i++) if(i!=r&&!gz(M[i][c])){G f=gmul(M[i][c],iv); for(int k=0;k<C;k++) M[i][k]=gsub(M[i][k],gmul(f,M[r][k]));} r++;} return r;}
typedef long long ll;
ll enc(const vector<int>&v){ll c=0;for(int i=E-1;i>=0;i--) c=c*p+v[i];return c;}
vector<int> dec(ll c){vector<int> v(E);for(int i=0;i<E;i++){v[i]=c%p;c/=p;}return v;}
ll addc(ll a, ll b){ ll c=0,mul=1; for(int i=0;i<E;i++){ c+= (ll)md(a%p + b%p)*mul; a/=p; b/=p; mul*=p;} return c; }
ll subc(ll a, ll b){ ll c=0,mul=1; for(int i=0;i<E;i++){ c+= (ll)md(a%p - b%p)*mul; a/=p; b/=p; mul*=p;} return c; }
int formula(const vector<int>&x){
    vector<vector<int>> A0(n,vector<int>(m)),A1(n,vector<int>(m));
    for(int j=0;j<n;j++) for(int k=0;k<m;k++){A0[j][k]=x[(0*n+j)*m+k];A1[j][k]=x[(1*n+j)*m+k];}
    vector<vector<int>> F2(n,vector<int>(2*m)),F3(2*n,vector<int>(m));
    for(int j=0;j<n;j++) for(int k=0;k<m;k++){F2[j][k]=A0[j][k];F2[j][m+k]=A1[j][k];F3[j][k]=A0[j][k];F3[n+j][k]=A1[j][k];}
    int r2=rankFp(F2),r3=rankFp(F3);
    // generic rank: max over points of P^1(F_9) (a nonzero 3x3 minor is a cubic form; P^1(F_9) has 10 points)
    int rho=0; bool dropRat=false, dropQuad=false;
    vector<pair<vector<vector<int>>,vector<vector<int>>>> pts;
    for(int lam=0;lam<=p;lam++){ vector<vector<int>> P0(n,vector<int>(m)),P1(n,vector<int>(m));
        for(int j=0;j<n;j++) for(int k=0;k<m;k++){ if(lam<p){P0[j][k]=md((ll)lam*A0[j][k]+A1[j][k]);P1[j][k]=A0[j][k];} else {P0[j][k]=A0[j][k];P1[j][k]=A1[j][k];} }
        rho=max(rho,rankFp(P0)); pts.push_back({P0,P1}); }
    vector<int> rq;
    for(int ta=0;ta<p;ta++) for(int tb=1;tb<p;tb++){ G th{ta,tb}; vector<vector<G>> M(n,vector<G>(m));
        for(int j=0;j<n;j++) for(int k=0;k<m;k++) M[j][k]=gadd(gmul(th,G{A0[j][k],0}),G{A1[j][k],0});
        int r=rankFq(M); rq.push_back(r); rho=max(rho,r); }
    int delta=0;
    for(auto&pr:pts){ auto&P0=pr.first;auto&P1=pr.second; vector<vector<int>> J2(2*n,vector<int>(2*m,0));
        for(int j=0;j<n;j++) for(int k=0;k<m;k++){J2[j][k]=P0[j][k];J2[n+j][m+k]=P0[j][k];J2[n+j][k]=P1[j][k];}
        int r1=rankFp(P0); if(r1<rho) dropRat=true; delta=max(delta, rho-(rankFp(J2)-r1)); }
    for(int r:rq){ if(r<rho) dropQuad=true; delta=max(delta,rho-r); }
    if(rho==3 && !dropRat && !dropQuad) delta=max(delta,1); // det is an irreducible binary cubic
    return r2+r3-rho+delta;
}
int main(int argc,char**argv){
    int NR=atoi(argv[1]);
    set<ll> ro; vector<int> v(E);
    for(int ia=1;ia<9;ia++) for(int ib=1;ib<27;ib++) for(int ic=1;ic<27;ic++){
        int a[2]={ia%3,ia/3}, b[3]={ib%3,ib/3%3,ib/9}, c[3]={ic%3,ic/3%3,ic/9};
        for(int i=0;i<2;i++) for(int j=0;j<3;j++) for(int k=0;k<3;k++) v[(i*3+j)*3+k]=md(a[i]*b[j]*c[k]);
        ro.insert(enc(v)); }
    vector<ll> R1(ro.begin(),ro.end());
    unordered_set<ll> S2; S2.reserve(2000000); S2.insert(0); for(ll r:R1) S2.insert(r);
    for(size_t i=0;i<R1.size();i++) for(size_t j=i;j<R1.size();j++) S2.insert(addc(R1[i],R1[j]));
    auto rank=[&](ll t)->int{ if(t==0) return 0; if(ro.count(t)) return 1; if(S2.count(t)) return 2;
        for(ll r:R1) if(S2.count(subc(t,r))) return 3;
        return 4; };  // not <= 3; max rank of 2x3x3 is 4
    vector<ll> tests;
    for(int A=0;A<19683;A++){ vector<int> x(E,0); for(int j=0;j<3;j++) x[(0*3+j)*3+j]=1; int t=A; for(int j=0;j<3;j++) for(int k=0;k<3;k++){ x[(1*3+j)*3+k]=t%3; t/=3; } tests.push_back(enc(x)); }
    mt19937_64 rng(12345); for(int i=0;i<NR;i++){ vector<int> x(E); for(int e=0;e<E;e++) x[e]=rng()%3; tests.push_back(enc(x)); }
    ll mism=0; vector<ll> hist(6,0), mh(6,0);
    for(ll t:tests){ int r=rank(t); int f=formula(dec(t)); hist[r]++; if(r!=f){ mism++; mh[r]++; } }
    printf("2x3x3 over F_3: tested=%zu ranks:",tests.size()); for(int i=0;i<6;i++) if(hist[i]) printf(" r%d:%lld",i,hist[i]); printf(" mismatches=%lld\n",mism);
}
