// Enumeration-only sanity checks for SignedTilingsAndTheCovenMeyerowitzCondition.md (signed tilings of Z).
// g++ -O2 -std=c++17 signed_tiling_check.cpp -o signed_tiling_check
#include <bits/stdc++.h>
using namespace std;
typedef long long ll;
typedef __int128 LL;
typedef vector<ll> Poly; // coefficients, index = degree

static Poly trim(Poly a){ while(a.size()>1 && a.back()==0) a.pop_back(); return a; }
static Poly mul(const Poly&a,const Poly&b){ Poly c(a.size()+b.size()-1,0); for(size_t i=0;i<a.size();i++) if(a[i]) for(size_t j=0;j<b.size();j++) c[i+j]+=a[i]*b[j]; return trim(c); }
// exact division by monic b; returns quotient, sets rem
static Poly divmonic(Poly a,const Poly&b,Poly&rem){ a=trim(a); int db=b.size()-1; if((int)a.size()-1<db){rem=a; return Poly{0};} Poly q(a.size()-db,0); for(int i=a.size()-1;i>=db;i--){ ll c=a[i]; q[i-db]=c; if(c) for(int j=0;j<=db;j++) a[i-db+j]-=c*b[j]; } a.resize(db>0?db:1); rem=trim(a); return trim(q); }
static bool iszero(const Poly&a){ for(ll v:a) if(v) return false; return true; }
static map<int,Poly> cyc;
static Poly Phi(int d){ if(cyc.count(d)) return cyc[d]; Poly x(d+1,0); x[0]=-1; x[d]=1; for(int e=1;e<d;e++) if(d%e==0){ Poly r; x=divmonic(x,Phi(e),r);} return cyc[d]=x; }
static bool primepower(int q,int&p){ if(q<2) return false; for(int f=2;f*f<=q;f++) if(q%f==0){ while(q%f==0) q/=f; p=f; return q==1;} p=q; return true; }

// integer solvability of M y = b (M: r x c), by column Hermite reduction
static bool OVF=false;
static LL ab(LL x){return x<0?-x:x;}
static bool intSolvable(vector<vector<LL>> M, vector<LL> b){
  int r=M.size(), c=M[0].size(); int col=0; vector<int> pivc(r,-1); const LL LIM=((LL)1)<<100;
  for(int i=0;i<r && col<c;i++){
    while(true){
      int best=-1; for(int j=col;j<c;j++) if(M[i][j]!=0 && (best<0 || ab(M[i][j])<ab(M[i][best]))) best=j;
      if(best<0) break;
      if(best!=col) for(int k=0;k<r;k++) swap(M[k][col],M[k][best]);
      bool done=true; LL pv=M[i][col];
      for(int j=col+1;j<c;j++) if(M[i][j]!=0){ LL q=M[i][j]/pv; // floor-ish nearest
          LL rem=M[i][j]-q*pv; if(2*ab(rem)>ab(pv)){ if((rem>0)==(pv>0)) q++; else q--; }
          for(int k=0;k<r;k++){ M[k][j]-=q*M[k][col]; if(ab(M[k][j])>LIM) OVF=true; }
          if(M[i][j]!=0) done=false; }
      if(done) break;
    }
    if(M[i][col]==0) continue;
    pivc[i]=col; col++;
  }
  vector<LL> res=b;
  for(int i=0;i<r;i++){
    if(pivc[i]<0){ if(res[i]!=0) return false; continue; }
    int pc=pivc[i]; LL piv=M[i][pc]; if(res[i]%piv!=0) return false; LL t=res[i]/piv;
    for(int k=0;k<r;k++) res[k]-=t*M[k][pc];
  }
  return true;
}

// S_A by residue counts: Phi_{p^j} | A iff each class mod p^{j-1} splits evenly mod p^j
static bool phiPPdivides(const vector<ll>&A,ll p,ll pj){ ll pj1=pj/p; map<ll,map<ll,int>> cnt; for(ll a:A){ ll r=((a%pj)+pj)%pj; cnt[r%pj1][r]++; } for(auto&kv:cnt){ if((ll)kv.second.size()!=p) return false; int c0=-1; for(auto&w:kv.second){ if(c0<0)c0=w.second; else if(w.second!=c0) return false; } } return true; }

int main(){
  // ---- Check 1: k=1, T1 <=> signed periodic tiling, explicit B = sigma_N / P
  int maxel=12; long nT1=0,nAll=0,nB=0,nNoSol=0;
  for(int mask=1;mask<(1<<maxel);mask+=2){ // 0 in A
    vector<ll> A; Poly AP(maxel,0); for(int i=0;i<maxel;i++) if(mask>>i&1){A.push_back(i); AP[i]=1;} AP=trim(AP);
    int m=A.size(); nAll++;
    vector<int> S; ll prodv=1; ll N0=1;
    for(int q=2;q<=4*maxel;q++){ int p; if(!primepower(q,p)) continue; if(phiPPdivides(A,p,q)){ S.push_back(q); prodv*=p; N0=N0/__gcd(N0,(ll)q)*q; } }
    bool T1=(prodv==m);
    if(T1){ nT1++;
      // P = prod Phi_d, d|N0, d>1, Phi_d | A ; B = sigma_N0 / P
      Poly sig(N0,1); Poly P{1};
      for(int d=2;d<=N0;d++) if(N0%d==0){ Poly r; divmonic(AP,Phi(d),r); if(iszero(r)) P=mul(P,Phi(d)); }
      Poly r; Poly B=divmonic(sig,P,r); if(!iszero(r)){ printf("B not integral!\n"); return 1;}
      Poly AB=mul(AP,B); vector<ll> red(N0,0); for(size_t i=0;i<AB.size();i++) red[i%N0]+=AB[i];
      bool ok=true; for(ll v:red) if(v!=1) ok=false; if(ok) nB++; else { printf("FAIL B mask=%d\n",mask); }
    } else {
      // no integer solution for periods N<=24
      bool any=false; for(int N=1;N<=24 && !any;N++){ vector<vector<LL>> M(N,vector<LL>(N,0)); for(int n=0;n<N;n++) for(ll t:A) M[n][((n-t)%N+N)%N]+=1; vector<LL> b(N,1); if(intSolvable(M,b)) any=true; }
      if(!any) nNoSol++; else printf("non-T1 set with signed solution! mask=%d\n",mask);
    }
  }
  printf("overflow flag %d\n",(int)OVF); printf("k=1: sets %ld, T1 %ld, explicit B verified %ld, non-T1 with no solution up to N=24: %ld\n",nAll,nT1,nB,nNoSol);

  // ---- Example {0,1,3,4,6,7}: does it tile Z_18 (0/1)? brute force; signed complement
  { vector<int> A={0,1,3,4,6,7}; int N=18; int cnt=0; for(int mask=0;mask<(1<<N);mask++){ if(__builtin_popcount(mask)!=3) continue; vector<int> c(N,0); for(int t=0;t<N;t++) if(mask>>t&1) for(int a:A) c[(a+t)%N]++; bool ok=true; for(int v:c) if(v!=1) ok=false; if(ok) cnt++; }
    printf("{0,1,3,4,6,7}: 0/1 complements in Z_18: %d\n",cnt);
    vector<int> b(18,0); int pos[]={0,2,4,6,8,10}, neg[]={3,5,7}; for(int x:pos) b[x]=1; for(int x:neg) b[x]=-1; bool ok=true; for(int n=0;n<18;n++){ int s=0; for(int a:A) s+=b[((n-a)%18+18)%18]; if(s!=1) ok=false; } printf("signed complement of period 18 valid: %d\n",ok); }

  // ---- Check 2: k=2, gcd criterion vs integer solvability (periods N<=30)
  { const ll PR=1000000007LL; auto pw=[&](ll a,ll e){ll r=1;a%=PR;if(a<0)a+=PR;while(e){if(e&1)r=r*a%PR;a=a*a%PR;e>>=1;}return r;};
    auto pgcd=[&](vector<ll> a, vector<ll> b){ auto tr=[&](vector<ll>&v){while(v.size()>1&&v.back()==0)v.pop_back();}; tr(a);tr(b); while(!(b.size()==1&&b[0]==0)){ // a mod b
        vector<ll> r=a; ll inv=pw(b.back(),PR-2); while(r.size()>=b.size() && !(r.size()==1&&r[0]==0)){ ll c=r.back()*inv%PR; int sh=r.size()-b.size(); for(size_t j=0;j<b.size();j++){ r[sh+j]=(r[sh+j]-c*b[j])%PR; if(r[sh+j]<0) r[sh+j]+=PR;} r.pop_back(); tr(r); if(r.empty()) {r.push_back(0);} }
        a=b; b=r; tr(b);} ll inv=pw(a.back(),PR-2); for(auto&v:a) v=v*inv%PR; return a; };
    int maxe=6; long tot=0, agree=0, crit=0; vector<int> badN;
    for(int m1=1;m1<(1<<maxe);m1+=2) for(int m2=m1;m2<(1<<maxe);m2+=2){
      vector<ll> A1,A2; vector<ll> p1(maxe,0),p2(maxe,0); for(int i=0;i<maxe;i++){ if(m1>>i&1){A1.push_back(i);p1[i]=1;} if(m2>>i&1){A2.push_back(i);p2[i]=1;} }
      vector<ll> g=pgcd(p1,p2); Poly G(g.size()); for(size_t i=0;i<g.size();i++){ ll v=g[i]; if(v>PR/2) v-=PR; G[i]=v; }
      // G(1), S_G
      ll G1=0; for(ll v:G) G1+=v; ll prodv=1; for(int q=2;q<=64;q++){ int p; if(!primepower(q,p)) continue; Poly r; divmonic(G,Phi(q),r); if(iszero(r)) prodv*=p; }
      bool C=(G1==prodv);
      int found=-1; for(int N=1;N<=30 && found<0;N++){ vector<vector<LL>> M(N,vector<LL>(2*N,0)); for(int n=0;n<N;n++){ for(ll t:A1) M[n][((n-t)%N+N)%N]+=1; for(ll t:A2) M[n][N+((n-t)%N+N)%N]+=1; } vector<LL> b(N,1); if(intSolvable(M,b)) found=N; }
      tot++; if(C) crit++; if(C==(found>0)) agree++; else printf("MISMATCH A1=%d A2=%d crit=%d found=%d G1=%lld\n",m1,m2,(int)C,found,G1);
    }
    printf("k=2 pairs: %ld, criterion true %ld, agree with search(N<=30) %ld\n",tot,crit,agree);
  }

  // ---- Check 3: Monte Carlo of P(T1) for random m-sets, compare with exact local-factor product
  { mt19937_64 rng(12345); for(int m: {3,4,6}){ long hits=0, trials=1000000; ll W=(1LL<<40);
      vector<int> primes; for(int p=2;p<=m;p++){ bool pr=true; for(int f=2;f*f<=p;f++) if(p%f==0) pr=false; if(pr && m%p==0) primes.push_back(p);}
      for(long t=0;t<trials;t++){ vector<ll> A; set<ll> s; while((int)s.size()<m) s.insert(rng()%W); A.assign(s.begin(),s.end()); ll prodv=1; bool ok=true;
        for(int p:primes){ int vm=0; int mm=m; while(mm%p==0){mm/=p;vm++;} int cntj=0; ll pj=p; for(int j=1; pj<=W*p && j<45; j++, pj*=p){ if(phiPPdivides(A,p,pj)) cntj++; if(pj> (ll)4e18/p) break;} if(cntj!=vm) ok=false; }
        if(ok) hits++; }
      printf("m=%d: MonteCarlo P(T1) = %.5f\n",m,(double)hits/trials); } }
  return 0;
}
