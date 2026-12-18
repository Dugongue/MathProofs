// Search for three-term identities  alpha*A + beta*B = gamma*C  in Q[x, D, z]
// where A, B, C are pairwise coprime products of the ten linear forms
//   X_i = x + i z (i=0..3),  Y_i = x + D + i z (i=0..3),  D,  z,
// homogeneous of a common degree n.  (Dehomogenise z = 1, D = y - x.)
// Detection: evaluation at random points mod p = 2^61-1, projective hashing
// after eliminating the pivot A; candidates re-verified at fresh points.
// Mason-Stothers on a generic line gives n <= (#lines used) - 2 <= 8,
// so degrees 1..8 make the list complete.
// g++ -O2 -std=c++17 xy_identity.cpp -o xy_identity
#include <bits/stdc++.h>
using namespace std;
typedef unsigned long long u64; typedef __uint128_t u128;
const u64 P = (1ULL<<61)-1;
static inline u64 mulm(u64 a,u64 b){u128 r=(u128)a*b; u64 lo=(u64)(r&P), hi=(u64)(r>>61); u64 s=lo+hi; if(s>=P)s-=P; return s;}
static inline u64 addm(u64 a,u64 b){u64 s=a+b; if(s>=P)s-=P; return s;}
static inline u64 subm(u64 a,u64 b){return a>=b?a-b:a+P-b;}
u64 powm(u64 a,u64 e){u64 r=1;while(e){if(e&1)r=mulm(r,a);a=mulm(a,a);e>>=1;}return r;}
u64 inv(u64 a){return powm(a,P-2);}
const int NF=10;
const char* NAME[NF]={"x","(x+1)","(x+2)","(x+3)","y","(y+1)","(y+2)","(y+3)","D","z"};
mt19937_64 rng(12345);
int n;
vector<array<int,NF>> E;
void gen(int k,int left,array<int,NF>&e){ if(k==NF-1){e[k]=left;E.push_back(e);return;} for(int a=0;a<=left;a++){e[k]=a;gen(k+1,left-a,e);} }
struct Pts{ vector<array<u64,3>> p; };
Pts mkpts(int M){Pts s; for(int i=0;i<M;i++){array<u64,3> q; for(auto&v:q) v=rng()%P; s.p.push_back(q);} return s;}
vector<u64> lineval(const array<u64,3>&q){ // values of the 10 forms at (x,D,z)
  vector<u64> L(NF); u64 x=q[0],D=q[1],z=q[2];
  for(int i=0;i<4;i++){ L[i]=addm(x,mulm(i,z)); L[4+i]=addm(addm(x,D),mulm(i,z)); }
  L[8]=D; L[9]=z; return L; }
vector<vector<u64>> evalall(const Pts&s){
  int M=s.p.size(); vector<vector<u64>> V(E.size(), vector<u64>(M));
  for(int t=0;t<M;t++){ auto L=lineval(s.p[t]); vector<vector<u64>> pw(NF, vector<u64>(n+1)); for(int f=0;f<NF;f++){pw[f][0]=1; for(int a=1;a<=n;a++) pw[f][a]=mulm(pw[f][a-1],L[f]);}
    for(size_t k=0;k<E.size();k++){u64 v=1; for(int f=0;f<NF;f++) if(E[k][f]) v=mulm(v,pw[f][E[k][f]]); V[k][t]=v;} }
  return V; }
int mask(const array<int,NF>&e){int m=0; for(int f=0;f<NF;f++) if(e[f]) m|=1<<f; return m;}
bool dep3(const vector<u64>&a,const vector<u64>&b,const vector<u64>&c){ // rank<=2 test via elimination
  int M=a.size(); vector<vector<u64>> R={a,b,c}; int r=0;
  for(int col=0;col<M&&r<3;col++){ int piv=-1; for(int i=r;i<3;i++) if(R[i][col]){piv=i;break;} if(piv<0) continue; swap(R[r],R[piv]); u64 iv=inv(R[r][col]);
    for(int i=0;i<3;i++) if(i!=r && R[i][col]){ u64 f=mulm(R[i][col],iv); for(int j=0;j<M;j++) R[i][j]=subm(R[i][j],mulm(f,R[r][j])); } r++; }
  return r<=2; }
string term(const array<int,NF>&e){ string s; for(int f=0;f<NF;f++) if(e[f]){ s+=NAME[f]; if(e[f]>1) s+="^"+to_string(e[f]); } if(s.empty()) s="1"; return s; }
int main(int argc,char**argv){
  int nmax = argc>1?atoi(argv[1]):6;
  for(n=1;n<=nmax;n++){
    E.clear(); array<int,NF> e{}; gen(0,n,e);
    int dim=(n+1)*(n+2)/2, M=max(dim+3,10);
    Pts s1=mkpts(M), s2=mkpts(M);
    auto V=evalall(s1); auto V2=evalall(s2);
    int N=E.size(); vector<int> mk(N); for(int k=0;k<N;k++) mk[k]=mask(E[k]);
    const int H=5; // hashed coordinates after normalisation
    long found=0, nontriv=0;
    vector<pair<u64,int>> buf; buf.reserve(N);
    vector<u64> c0(N), pref(N);
    for(int a=0;a<N;a++){
      buf.clear(); u64 ia0=inv(V[a][0]);
      // candidates B>a disjoint from a; compute W = V_B - (V_B0/V_A0) V_A on coords 1..H+1, normalise by W[1] (batch inverse)
      vector<int> idx; for(int b=a+1;b<N;b++) if(!(mk[a]&mk[b])) idx.push_back(b);
      int K=idx.size(); if(K<2) continue;
      vector<array<u64,H+1>> W(K); vector<u64> pre(K+1); pre[0]=1;
      for(int t=0;t<K;t++){ int b=idx[t]; u64 c=mulm(V[b][0],ia0); for(int j=0;j<=H;j++) W[t][j]=subm(V[b][j+1],mulm(c,V[a][j+1])); if(W[t][0]==0) W[t][0]=1; pre[t+1]=mulm(pre[t],W[t][0]); }
      u64 run=inv(pre[K]);
      for(int t=K-1;t>=0;t--){ u64 iw=mulm(run,pre[t]); run=mulm(run,W[t][0]); u64 h=1469598103934665603ULL; for(int j=1;j<=H;j++){ u64 v=mulm(W[t][j],iw); h^=v; h*=1099511628211ULL; } buf.push_back({h,idx[t]}); }
      sort(buf.begin(),buf.end());
      for(size_t i=0;i<buf.size();){ size_t j=i; while(j<buf.size()&&buf[j].first==buf[i].first) j++;
        for(size_t u=i;u<j;u++) for(size_t v=u+1;v<j;v++){ int b=buf[u].second,c=buf[v].second; if(mk[b]&mk[c]) continue;
          if(dep3(V[a],V[b],V[c]) && dep3(V2[a],V2[b],V2[c])){ found++;
            int um=mk[a]|mk[b]|mk[c]; bool onlyx=!(um&0x1F0), onlyy=!(um&0x10F);
            if(!onlyx && !onlyy){ nontriv++; printf("deg %d  %s | %s | %s\n",n,term(E[a]).c_str(),term(E[b]).c_str(),term(E[c]).c_str()); } } }
        i=j; }
    }
    printf("degree %d: %ld identities, %ld not in one variable\n",n,found,nontriv); fflush(stdout);
  }
}
