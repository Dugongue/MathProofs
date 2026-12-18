// Search for a length-4 certificate on Z/p (deterministic orders), filled top-down round robin.
#include <bits/stdc++.h>
using namespace std;
int p; long long nodes=0; int K=4;
vector<int> P[4];          // prefixes from top
vector<int> pos[4];        // position index in prefix or -1
// L_i(a): if a placed in i: P_i[0..pos]; else P_i ∪ {a}
inline bool inL(int i,int a,int y){ if(pos[i][a]>=0) return pos[i][y]>=0 && pos[i][y]<=pos[i][a]; return y==a || pos[i][y]>=0; }
bool bad(int a){ // exists (x,d)!=(a,0) with x+id in L_i(a)
  for(int d=0;d<p;d++) for(int x=0;x<p;x++){ if(d==0&&x==a) continue; bool ok=true;
     for(int i=0;i<K&&ok;i++) if(!inL(i,a,(x+i*d)%p)) ok=false; if(ok) return true;}
  return false;
}
bool countok(int a){ int lo=0,hi=0; for(int i=0;i<K;i++){ if(pos[i][a]>=0){lo+=pos[i][a];hi+=pos[i][a];} else {lo+=P[i].size(); hi+=p-1;} } return lo<=2*p-2 && 2*p-2<=hi; }
bool found=false; chrono::steady_clock::time_point t0; double lim;
void dfs(){
  nodes++;
  if((nodes&1023)==0){ if(chrono::duration<double>(chrono::steady_clock::now()-t0).count()>lim){ printf("timeout nodes=%lld\n",nodes); exit(0);} }
  // choose order with shortest prefix
  int i=0; for(int j=1;j<K;j++) if(P[j].size()<P[i].size()) i=j;
  if((int)P[i].size()==p){ found=true; printf("FOUND\n"); for(int j=0;j<K;j++){for(int y:P[j])printf("%d ",y);printf("\n");} exit(0);}
  for(int e=0;e<p;e++) if(pos[i][e]<0){
    if(i==0 && P[0].size()==0 && e!=0) continue;
    if(i==0 && P[0].size()==1 && e!=1) continue;
    pos[i][e]=P[i].size(); P[i].push_back(e);
    bool ok=true;
    for(int a=0;a<p&&ok;a++){ if(!countok(a)) ok=false; else if(bad(a)) ok=false; }
    if(ok) dfs();
    P[i].pop_back(); pos[i][e]=-1;
  }
}
int main(int argc,char**argv){ p=atoi(argv[1]); lim=argc>2?atof(argv[2]):100; t0=chrono::steady_clock::now();
  for(int i=0;i<K;i++) pos[i].assign(p,-1);
  dfs(); printf("p=%d none, nodes=%lld\n",p,nodes);
}
