// Sanity check for the countdown-game -> 3-heap invariant game reduction.
// For random small countdown games, build the 3-heap move set (heaps S,S',C),
// compute the outcome (P/N/D) of the start position by exact retrograde
// analysis on the finite set reachable from it, and compare with the
// countdown winner computed by direct recursion. Enumeration only.
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <map>
#include <set>
#include <array>
#include <queue>
#include <algorithm>
typedef long long ll;
typedef std::array<ll,3> V3;
struct Tr{int s,d,t;};
int main(int argc,char**argv){
  int trials=argc>1?atoi(argv[1]):200; unsigned seed=argc>2?atoi(argv[2]):12345; srand(seed);
  int agree=0,disagree=0,draws=0,wins1=0;
  for(int tr=0;tr<trials;tr++){
    int nS=2+rand()%2; std::vector<Tr> T;
    for(int s=0;s<nS;s++){int k=1+rand()%3; for(int i=0;i<k;i++)T.push_back({s,1+rand()%3,rand()%nS});}
    // symbols: states 0..nS-1, intermediates (s,d), zero-claims z_s
    std::map<std::pair<int,int>,int> inter; int nsym=nS;
    for(auto&t:T){auto key=std::make_pair(t.s,t.d); if(!inter.count(key))inter[key]=nsym++;}
    int zbase=nsym; nsym+=nS;
    if(nsym>13){tr--;continue;}
    std::vector<ll> v(nsym); for(int i=0;i<nsym;i++)v[i]=1LL<<(2*(i+1)); // powers of 4
    ll k=1LL<<(2*(nsym+1));
    std::vector<V3> M; std::vector<int> tsrc,tdst;
    auto addT=[&](int a,int b,ll dc){M.push_back({v[b]-v[a],v[a]-v[b],dc});tsrc.push_back(a);tdst.push_back(b);};
    for(auto&kv:inter){int s=kv.first.first,d=kv.first.second; addT(s,kv.second,-d);}
    for(auto&t:T)addT(inter[{t.s,t.d}],t.t,0);
    for(int s=0;s<nS;s++)addT(s,zbase+s,0);
    int nT=M.size();
    for(int s=0;s<nS;s++){ll u=v[zbase+s];M.push_back({-u,-(k-u),-1});}
    std::set<ll> J; // cheat values
    for(int i=0;i<nT;i++)for(int r=0;r<nsym;r++)if(r!=tsrc[i]){ll j=v[r]+v[tdst[i]]-v[tsrc[i]]; if(j>=0&&j<=k)J.insert(j);}
    for(ll j:J)M.push_back({-j,-(k-j),0});
    // countdown winner by recursion: win1[s][c]
    int c0=1+rand()%10; int s0=0;
    std::vector<std::vector<int>> win(nS,std::vector<int>(c0+1,0));
    for(int c=0;c<=c0;c++)for(int s=0;s<nS;s++){
      if(c==0){win[s][c]=1;continue;}
      bool any=false; std::set<int> ds; for(auto&t:T)if(t.s==s&&t.d<=c)ds.insert(t.d);
      for(int d:ds){bool all=true; for(auto&t:T)if(t.s==s&&t.d==d&&!win[t.t][c-d])all=false; if(all)any=true;}
      win[s][c]=any;}
    // reachable set
    // truncated set: honest positions (all symbols, C<=c0) plus two layers of
    // options; options outside the set are unknown, so P/N labels are sound.
    std::map<V3,int> id; std::vector<V3> pos; std::vector<int> layer;
    V3 st={v[s0],k-v[s0],(ll)c0};
    auto add=[&](V3 b,int L){if(!id.count(b)){id[b]=pos.size();pos.push_back(b);layer.push_back(L);}};
    add(st,0);
    for(int s=0;s<nsym;s++)for(ll c=0;c<=c0;c++)add({v[s],k-v[s],c},0);
    for(int L=1;L<=2;L++){int cur=pos.size(); for(int i=0;i<cur;i++){if(layer[i]!=L-1)continue; for(auto&m:M){V3 b={pos[i][0]+m[0],pos[i][1]+m[1],pos[i][2]+m[2]}; if(b[0]<0||b[1]<0||b[2]<0)continue; add(b,L);}}}
    int n=pos.size(); std::vector<std::vector<int>> opt(n); std::vector<char> leaks(n,0);
    for(int i=0;i<n;i++)for(auto&m:M){V3 b={pos[i][0]+m[0],pos[i][1]+m[1],pos[i][2]+m[2]}; if(b[0]<0||b[1]<0||b[2]<0)continue; auto it=id.find(b); if(it==id.end())leaks[i]=1; else opt[i].push_back(it->second);}
    std::vector<int> stt(n,0); bool ch=true; // 1 P 2 N
    while(ch){ch=false; for(int i=0;i<n;i++){if(stt[i])continue; bool allN=!leaks[i],someP=false; for(int j:opt[i]){if(stt[j]==1)someP=true; if(stt[j]!=2)allN=false;} if(someP){stt[i]=2;ch=true;} else if(allN){stt[i]=1;ch=true;}}}
    int out=stt[0]; if(out==0)draws++;
    bool ok=(out==2)==(win[s0][c0]==1) && out!=0;
    if(win[s0][c0])wins1++; if(ok)agree++; else {disagree++; printf("mismatch trial %d: game=%d countdown=%d\n",tr,out,win[s0][c0]);}
  }
  printf("trials=%d agree=%d disagree=%d uncertified=%d firstPlayerWins=%d\n",trials,agree,disagree,draws,wins1);
}
