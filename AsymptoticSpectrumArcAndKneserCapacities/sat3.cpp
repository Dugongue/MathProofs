// Enumeration-only search.  Field F = GF(2^m) (polynomial basis) or Z_p.
// Look for a partition F\{0} = S u T (T = -T) and scalars a,b,c,d in F^* with
//  (P) for every x != 0, at least one of x, a x, b x lies in T;
//  (N) no nonzero (x,y,z) with x + c y + d z = 0 has all nonzero coordinates in T.
// Then Cay(F,S) has alpha(G^3) >= q and its complement alpha >= q^2 (see REPORT).
// Solved by a small DPLL with clause watching by brute propagation (instances are tiny).
#include <bits/stdc++.h>
using namespace std;
int q, m, p; bool bin;
int poly;
int mul(int x,int y){
  if(!bin) return (int)((long)x*y%p);
  int r=0; while(y){ if(y&1) r^=x; y>>=1; x<<=1; if(x&q) x^=poly; } return r; }
int add(int x,int y){ return bin? (x^y) : (x+y)%p; }
int neg(int x){ return bin? x : (p-x)%p; }
// variables: t[x] for x=1..q-1 : 1 means x in T. Symmetry T=-T enforced by tying x and -x.
vector<int> rep; // rep[x] = canonical of {x,-x}
vector<vector<int>> posC, negC; // clauses over canonical vars: pos: OR t ; neg: OR !t
vector<int> val; // -1 unknown, 0,1
vector<vector<int>> occP, occN;
long nodes;
bool consistent(){
  for(auto &c:posC){ bool sat=false,und=false; for(int v:c){ if(val[v]==1){sat=true;break;} if(val[v]<0) und=true;} if(!sat&&!und) return false; }
  for(auto &c:negC){ bool sat=false,und=false; for(int v:c){ if(val[v]==0){sat=true;break;} if(val[v]<0) und=true;} if(!sat&&!und) return false; }
  return true; }
bool propagate(vector<int>&trail){
  bool ch=true; while(ch){ ch=false;
    for(auto &c:posC){ int cnt=0,last=-1; bool sat=false; for(int v:c){ if(val[v]==1){sat=true;break;} if(val[v]<0){cnt++;last=v;} } if(sat) continue; if(cnt==0) return false; if(cnt==1){ val[last]=1; trail.push_back(last); ch=true; } }
    for(auto &c:negC){ int cnt=0,last=-1; bool sat=false; for(int v:c){ if(val[v]==0){sat=true;break;} if(val[v]<0){cnt++;last=v;} } if(sat) continue; if(cnt==0) return false; if(cnt==1){ val[last]=0; trail.push_back(last); ch=true; } }
  } return true; }
vector<int> vars;
bool dpll(){
  nodes++; if(nodes>2000000) return false;
  vector<int> trail; if(!propagate(trail)){ for(int v:trail) val[v]=-1; return false; }
  int pick=-1; for(int v:vars) if(val[v]<0){pick=v;break;}
  if(pick<0) return true;
  for(int b=0;b<2;b++){ val[pick]=b; if(dpll()) return true; val[pick]=-1; }
  for(int v:trail) val[v]=-1; return false; }
int main(int argc,char**argv){
  string mode=argv[1]; int arg=atoi(argv[2]);
  if(mode=="bin"){ bin=true; m=arg; q=1<<m; int polys[]={0,3,7,11,19,37,67,131,285,529}; poly=polys[m]; }
  else { bin=false; p=arg; q=p; }
  rep.assign(q,0); for(int x=1;x<q;x++) rep[x]=min(x,neg(x));
  vars.clear(); for(int x=1;x<q;x++) if(rep[x]==x) vars.push_back(x);
  long tried=0, sols=0;
  for(int a=1;a<q;a++)for(int b=a;b<q;b++)for(int c=1;c<q;c++)for(int d=c;d<q;d++){
    if(a==1||b==1) continue; // otherwise clause {x,ax,bx} degenerate handled anyway; keep general? skip trivial
    // quick necessary: 1+c+d != 0
    if(add(add(1,c),d)==0) continue;
    posC.clear(); negC.clear();
    for(int x=1;x<q;x++){ vector<int> c0={rep[x],rep[mul(a,x)],rep[mul(b,x)]}; sort(c0.begin(),c0.end()); c0.erase(unique(c0.begin(),c0.end()),c0.end()); posC.push_back(c0);}
    bool bad=false;
    for(int y=0;y<q&&!bad;y++)for(int z=0;z<q;z++){ if(!y&&!z) continue; int x=neg(add(mul(c,y),mul(d,z)));
      vector<int> c0; for(int w:{x,y,z}) if(w) c0.push_back(rep[w]); sort(c0.begin(),c0.end()); c0.erase(unique(c0.begin(),c0.end()),c0.end()); if(c0.empty()){bad=true;break;} negC.push_back(c0);}
    if(bad) continue;
    tried++; val.assign(q,-1); nodes=0;
    if(dpll()){ sols++; printf("q=%d a=%d b=%d c=%d d=%d T=",q,a,b,c,d); for(int x=1;x<q;x++) if(val[rep[x]]==1) printf(" %d",x); printf("\n"); fflush(stdout); if(sols>=3) return 0; }
  }
  printf("q=%d tried %ld sols %ld\n",q,tried,sols);
}
