// Sanity check only: compute nu and the recursion bound R for given supports
// (cells given as 3-digit strings on the command line).
#include <bits/stdc++.h>
using namespace std;
vector<array<int,3>> C; map<unsigned,int> mR, mN;
int nu(unsigned m){ if(!m) return 0; auto it=mN.find(m); if(it!=mN.end()) return it->second;
  int f=__builtin_ctz(m); unsigned rest=m&~(1u<<f); int best=nu(rest); unsigned keep=0;
  for(unsigned r=rest;r;r&=r-1){int g=__builtin_ctz(r); if(C[g][0]!=C[f][0]&&C[g][1]!=C[f][1]&&C[g][2]!=C[f][2]) keep|=1u<<g;}
  best=max(best,1+nu(keep)); return mN[m]=best;}
unsigned kp(unsigned m,int f,int a,int b){unsigned o=0; for(unsigned r=m;r;r&=r-1){int g=__builtin_ctz(r); if(C[g][a]!=C[f][a]&&C[g][b]!=C[f][b]) o|=1u<<g;} return o;}
int R(unsigned m){ if(!m) return 0; auto it=mR.find(m); if(it!=mR.end()) return it->second; int best=0;
  for(unsigned r=m;r;r&=r-1){int f=__builtin_ctz(r); int mn=INT_MAX; int pr[3][2]={{0,1},{0,2},{1,2}};
    for(auto&p:pr) mn=min(mn,R(kp(m,f,p[0],p[1]))); best=max(best,1+mn);} return mR[m]=best;}
int main(int argc,char**argv){ for(int i=1;i<argc;i++) C.push_back({argv[i][0]-'0',argv[i][1]-'0',argv[i][2]-'0'});
  unsigned m=(1u<<C.size())-1; printf("nu=%d R=%d\n",nu(m),R(m)); }
