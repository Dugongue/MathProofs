// Exact deterministic decision-tree depth on n = 6 vertices (15 edge variables) of several
// regular-uniform monotone properties, by memoised minimax over all 3^15 partial assignments.
#include <bits/stdc++.h>
using namespace std; const int n=6, E=15; int ea[E],eb[E]; vector<char> f; vector<signed char> memo; int P3[E+1];
int mindeg(int m){int d[n]={0};for(int e=0;e<E;e++)if(m>>e&1){d[ea[e]]++;d[eb[e]]++;}return *min_element(d,d+n);}
int maxdeg(int m){int d[n]={0};for(int e=0;e<E;e++)if(m>>e&1){d[ea[e]]++;d[eb[e]]++;}return *max_element(d,d+n);}
int degen(int m){int best=0; for(int S=1;S<(1<<n);S++){int d[n]={0};for(int e=0;e<E;e++)if((m>>e&1)&&(S>>ea[e]&1)&&(S>>eb[e]&1)){d[ea[e]]++;d[eb[e]]++;} int mn=99; for(int v=0;v<n;v++)if(S>>v&1)mn=min(mn,d[v]); best=max(best,mn);} return best;}
double mad(int m){double best=0; for(int S=1;S<(1<<n);S++){int c=__builtin_popcount(S),e2=0;for(int e=0;e<E;e++)if((m>>e&1)&&(S>>ea[e]&1)&&(S>>eb[e]&1))e2+=2; best=max(best,(double)e2/c);} return best;}
int solve(int code,int lo,int hi){ // lo: forced-ones mask, hi: ones-or-free mask
 if(f[lo]==f[hi]) return 0; signed char &m=memo[code]; if(m>=0) return m; int best=99;
 for(int e=0;e<E;e++){ if((lo>>e&1)||!(hi>>e&1)) continue; if(((code/P3[e])%3)!=2) continue; // free
   int c0=code-2*P3[e], c1=code-1*P3[e]; // digit 2=free, 0=absent, 1=present
   int a=solve(c0,lo,hi&~(1<<e)), b=solve(c1,lo|(1<<e),hi); best=min(best,1+max(a,b)); if(best==1+0)break; }
 return m=best; }
int main(){ int k=0; for(int a=0;a<n;a++)for(int b=a+1;b<n;b++){ea[k]=a;eb[k]=b;k++;} P3[0]=1; for(int i=1;i<=E;i++)P3[i]=P3[i-1]*3;
 vector<pair<string,function<bool(int)>>> props={
  {"min degree >= 2",[](int m){return mindeg(m)>=2;}},{"min degree >= 3",[](int m){return mindeg(m)>=3;}},{"min degree >= 4",[](int m){return mindeg(m)>=4;}},
  {"max degree >= 2",[](int m){return maxdeg(m)>=2;}},{"max degree >= 4",[](int m){return maxdeg(m)>=4;}},
  {"degeneracy >= 3 (nonempty 3-core)",[](int m){return degen(m)>=3;}},{"degeneracy >= 4",[](int m){return degen(m)>=4;}},
  {"max average degree >= 3",[](int m){return mad(m)>=3-1e-9;}},{"max average degree >= 4",[](int m){return mad(m)>=4-1e-9;}}};
 for(auto&pr:props){ f.assign(1<<E,0); for(int m=0;m<(1<<E);m++) f[m]=pr.second(m); memo.assign(P3[E],-1);
   printf("n=6  %-36s D = %d (of 15)\n",pr.first.c_str(),solve(P3[E]-1,0,(1<<E)-1)); fflush(stdout);} }
