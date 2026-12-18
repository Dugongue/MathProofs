// Exhaustive check: is there a choice of linear functionals f_p (p in F_2^k \ {0})
// with f_p(p) = 1 such that for all p != q exactly one of f_p(q), f_q(p) is 1?
// (the "hyperplane tournament" forced by the size-1 and size-2 constraints).
// Usage: tournament_check k
#include <bits/stdc++.h>
using namespace std;
int k, N; int f[64]; long long sols = 0, nodes = 0;
static inline int par(int x){return __builtin_parity(x);}
void dfs(int p){
  nodes++;
  if(p>N){ sols++; return; }
  for(int g=1; g<(1<<k); g++){ if(!par(g&p)) continue; bool ok=true;
    for(int q=1;q<p;q++){ int a=par(g&q), b=par(f[q]&p); if(a==b){ok=false;break;} }
    if(ok){ f[p]=g; dfs(p+1); if(sols>0 && k>3) return; } }
}
int main(int argc,char**argv){ k=atoi(argv[1]); N=(1<<k)-1; dfs(1);
  printf("k=%d: hyperplane tournaments %s (count%s %lld), nodes=%lld\n",k, sols?"EXIST":"DO NOT EXIST", (k>3&&sols)?" stopped at":"", sols, nodes); }
