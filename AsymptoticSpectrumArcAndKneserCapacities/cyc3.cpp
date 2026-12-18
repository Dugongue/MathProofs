// Enumeration-only sanity search.
// For N, u with u^2+u+1 = 0 mod N and gcd(u-1,N)=1: search a symmetric set T containing exactly
// one element of each <u>-orbit on Z_N\{0} such that x + u*y + u^2*z != 0 mod N for all x,y,z in T.
#include <bits/stdc++.h>
using namespace std;
int N,u,u2; vector<array<int,3>> orbs; vector<int> orbOf; vector<char> inT; vector<int> Tl;
bool okAdd(){
  for(int x:Tl)for(int y:Tl){ long z=((long)N-(x+(long)u*y)%N)%N; long zz=z*u%N; if(inT[zz]) return false; }
  return true; }
vector<int> pairsA;
bool rec(int i){
  if(i==(int)pairsA.size()) return true;
  auto &O=orbs[pairsA[i]];
  for(int t=0;t<3;t++){ int a=O[t], b=(N-a)%N; inT[a]=inT[b]=1; Tl.push_back(a); Tl.push_back(b);
    if(okAdd() && rec(i+1)) return true;
    inT[a]=inT[b]=0; Tl.pop_back(); Tl.pop_back(); }
  return false; }
int main(int argc,char**argv){ int Nmin=atoi(argv[1]), Nmax=atoi(argv[2]);
  for(N=Nmin;N<=Nmax;N++) for(u=2;u<N;u++){ if(((long)u*u+u+1)%N) continue; if(std::gcd(u-1,N)!=1) continue; if(u>(long)u*u%N) continue;
    u2=(long)u*u%N; orbOf.assign(N,-1); orbs.clear(); pairsA.clear();
    for(int x=1;x<N;x++) if(orbOf[x]<0){ array<int,3> O={x,(int)((long)u*x%N),(int)((long)u2*x%N)}; for(int y:O) orbOf[y]=orbs.size(); orbs.push_back(O);}
    vector<char> used(orbs.size(),0); for(size_t o=0;o<orbs.size();o++) if(!used[o]){ used[o]=1; used[orbOf[(N-orbs[o][0])%N]]=1; pairsA.push_back(o);}
    inT.assign(N,0); Tl.clear(); bool r=rec(0);
    long c=lround(cbrt((double)N)); bool cube=c*c*c==N;
    printf("N=%d u=%d cube=%d : %s",N,u,(int)cube, r?"FOUND T=":"none"); if(r){ sort(Tl.begin(),Tl.end()); for(int t:Tl) printf(" %d",t);} printf("\n"); fflush(stdout);
  }
}
