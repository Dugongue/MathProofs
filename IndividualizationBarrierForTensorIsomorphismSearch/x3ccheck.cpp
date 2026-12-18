// Sanity check (enumeration only) of the Exact-Weight reduction in Theorem 4:
// X3C instance (|U|=3t, sets S_1..S_r)  ->  code C in F_q^{r+s}, s=r+1:
//   sum_{j: e in S_j} x_j = y_1 (all e),  y_1=...=y_s ;  target weight t+s.
// Claim: exact cover exists  <=>  C has a word of Hamming weight exactly t+s.
// Brute force over all vectors for q in {2,3}, small random instances.
// Build: g++ -O2 -std=c++17 x3ccheck.cpp -o x3ccheck
#include <cstdio>
#include <vector>
#include <random>
using namespace std;
int main(){
  mt19937 rng(7); long long inst=0, mism=0, yes=0;
  for(int q: {2,3}) for(int trial=0; trial<400; trial++){
    int t=2, U=3*t; int r=3+rng()%2; // r in {3,4}
    vector<vector<int>> S(r);
    for(int j=0;j<r;j++){ vector<int> el; while((int)el.size()<3){ int e=rng()%U; bool dup=false; for(int z:el) if(z==e) dup=true; if(!dup) el.push_back(e);} S[j]=el; }
    // exact cover by brute force
    bool cover=false;
    for(int mask=0; mask<(1<<r); mask++){ if(__builtin_popcount(mask)!=t) continue; vector<int> cnt(U,0);
      for(int j=0;j<r;j++) if(mask>>j&1) for(int e:S[j]) cnt[e]++;
      bool ok=true; for(int e=0;e<U;e++) if(cnt[e]!=1) ok=false; if(ok) cover=true; }
    int s=r+1, L=r+s; long long total=1; for(int i=0;i<L;i++) total*=q;
    bool found=false;
    for(long long v=0; v<total && !found; v++){ vector<int> x(L); long long u=v; int w=0;
      for(int i=0;i<L;i++){ x[i]=u%q; u/=q; if(x[i]) w++; }
      if(w!=t+s) continue;
      bool ok=true; for(int i=r+1;i<L;i++) if(x[i]!=x[r]) ok=false;
      for(int e=0;e<U && ok;e++){ int sm=0; for(int j=0;j<r;j++) for(int z:S[j]) if(z==e) sm+=x[j]; if((sm-x[r])%q!=0) ok=false; }
      if(ok) found=true; }
    inst++; if(cover) yes++; if(cover!=found){ mism++; printf("MISMATCH q=%d\n",q);} }
  printf("instances=%lld yes=%lld mismatches=%lld\n",inst,yes,mism);
}
