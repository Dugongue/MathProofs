// Search: Cayley graphs on Z_m^3, E = {d1=0} u D, D symmetric subset of {d1!=0},
// conditions: (i) no nonzero d with d, s d, s^2 d in E (s = cyclic shift), (ii) alpha(G) < m,
// (iii) alpha(G^2) < m^2.  Prints survivors.
#include <bits/stdc++.h>
using namespace std;
int m,N;
vector<array<int,3>> V;
int idx(int a,int b,int c){return ((a%m+m)%m)*m*m+((b%m+m)%m)*m+((c%m+m)%m);}
vector<char> inE;
bool adj(int u,int v){ if(u==v) return false; auto&x=V[u];auto&y=V[v]; return inE[idx(x[0]-y[0],x[1]-y[1],x[2]-y[2])]; }
// alpha(G)>=m ? find transversal independent
bool transG(){ // choose x^a with first coord a
  vector<int> ch;
  function<bool(int)> rec=[&](int a)->bool{ if(a==m) return true; for(int b=0;b<m;b++)for(int c=0;c<m;c++){int v=idx(a,b,c); bool ok=true; for(int w:ch) if(adj(v,w)){ok=false;break;} if(ok){ch.push_back(v); if(rec(a+1)) return true; ch.pop_back();}} return false;};
  return rec(0);
}
bool transG2(){ // independent set of size m^2 in G^2: one word per pair (a,b) of first coords
  int K=m*m; vector<pair<int,int>> ch;
  function<bool(int)> rec=[&](int k)->bool{ if(k==K) return true; int a=k/m,b=k%m;
    for(int x=0;x<m*m;x++)for(int y=0;y<m*m;y++){int u=a*m*m+x, v=b*m*m+y; bool ok=true;
      for(auto&w:ch){ bool cu = (u==w.first)||adj(u,w.first); bool cv=(v==w.second)||adj(v,w.second); if(cu&&cv){ok=false;break;} }
      if(ok){ch.push_back({u,v}); if(rec(k+1)) return true; ch.pop_back();}}
    return false;};
  return rec(0);
}
int main(int argc,char**argv){ m=atoi(argv[1]); N=m*m*m;
  for(int a=0;a<m;a++)for(int b=0;b<m;b++)for(int c=0;c<m;c++) V.push_back({a,b,c});
  // pairs of +-d with d1!=0
  vector<pair<int,int>> pr; vector<char> seen(N,0);
  for(int d=0;d<N;d++){ if(V[d][0]==0||seen[d]) continue; int nd=idx(-V[d][0],-V[d][1],-V[d][2]); seen[d]=seen[nd]=1; pr.push_back({d,nd}); }
  int P=pr.size(); fprintf(stderr,"pairs %d\n",P); long cnt1=0,cnt2=0,cnt3=0;
  for(long mask=0;mask<(1L<<P);mask++){
    inE.assign(N,0); for(int d=0;d<N;d++) if(V[d][0]==0&&d!=0) inE[d]=1;
    for(int i=0;i<P;i++) if(mask>>i&1){inE[pr[i].first]=inE[pr[i].second]=1;}
    bool ok=true; for(int d=1;d<N&&ok;d++){ auto x=V[d]; int s1=idx(x[1],x[2],x[0]), s2=idx(x[2],x[0],x[1]); if(inE[d]&&inE[s1]&&inE[s2]) ok=false; }
    if(!ok) continue; cnt1++;
    if(transG()) continue; cnt2++;
    if(transG2()) continue; cnt3++;
    printf("FOUND mask %ld :",mask); for(int i=0;i<P;i++) if(mask>>i&1) printf(" (%d,%d,%d)",V[pr[i].first][0],V[pr[i].first][1],V[pr[i].first][2]); printf("\n"); fflush(stdout);
  }
  fprintf(stderr,"cond(i) %ld, alpha<m %ld, alpha2<m^2 %ld\n",cnt1,cnt2,cnt3);
}
