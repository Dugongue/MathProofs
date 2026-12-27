// Exhaustive check of Turan's sensitivity conjecture for graph properties on n vertices:
// every nonconstant graph property f has s(f) >= n-1.
// We search for a nonconstant f on isomorphism classes with sensitivity <= n-2 at every graph.
// Build: g++ -O2 -std=c++17 turan_sens.cpp -o turan_sens ; run: ./turan_sens n
#include <bits/stdc++.h>
using namespace std;
int n, E; int eu[64], ev[64]; int eid[8][8];
typedef unsigned long long u64;
// canonical form: minimum over permutations respecting degree order (refined by degree), brute force within
u64 canon(u64 g){
    int deg[8]={0};
    for(int e=0;e<E;e++) if(g>>e&1){deg[eu[e]]++;deg[ev[e]]++;}
    // key per vertex: (degree, sorted neighbour degrees)
    vector<pair<vector<int>,int>> key(n);
    for(int v=0;v<n;v++){vector<int> k; k.push_back(deg[v]); vector<int> nd;
        for(int w=0;w<n;w++) if(w!=v && (g>>eid[v][w]&1)) nd.push_back(deg[w]);
        sort(nd.begin(),nd.end()); for(int x:nd)k.push_back(x); key[v]={k,v};}
    sort(key.begin(),key.end());
    // group boundaries
    vector<int> order(n); for(int i=0;i<n;i++) order[i]=key[i].second;
    vector<int> grpStart; for(int i=0;i<n;i++) if(i==0||key[i].first!=key[i-1].first) grpStart.push_back(i);
    grpStart.push_back(n);
    // enumerate permutations within groups
    u64 best=~0ULL;
    vector<int> perm=order;
    // recursive over groups
    function<void(int)> rec=[&](int gi){
        if(gi+1==(int)grpStart.size()){
            // perm[i] = original vertex placed at position i
            int pos[8]; for(int i=0;i<n;i++) pos[perm[i]]=i;
            u64 h=0; for(int e=0;e<E;e++) if(g>>e&1) h|=1ULL<<eid[pos[eu[e]]][pos[ev[e]]];
            if(h<best)best=h; return;}
        int a=grpStart[gi], b=grpStart[gi+1];
        sort(perm.begin()+a,perm.begin()+b);
        do{ rec(gi+1);} while(next_permutation(perm.begin()+a,perm.begin()+b));
    };
    rec(0);
    return best;
}
int K; vector<u64> rep; unordered_map<u64,int> idx; vector<vector<pair<int,int>>> nb, rv; // nb[g]: (h, #flips g->h); rv[g]: (h, #flips h->g)
vector<int> col; int T; long long nodes=0; bool found=false; vector<int> sol;
// opp[g] = weight of coloured neighbours with different colour; c0[g], c1[g] = weight of neighbours coloured 0/1
vector<int> c0,c1; vector<int> trail;
bool assign(int g,int c, vector<int>& stk){
    if(col[g]!=-1) return col[g]==c;
    col[g]=c; trail.push_back(g);
    for(auto [h,w]:rv[g]){ if(c==0)c0[h]+=w; else c1[h]+=w; }
    stk.push_back(g); return true;
}
bool propagate(vector<int>& stk){
    while(!stk.empty()){
        int g=stk.back(); stk.pop_back();
        // check g and its neighbours
        auto check=[&](int x)->bool{
            if(col[x]==-1){
                bool can0 = c1[x]<=T, can1 = c0[x]<=T;
                if(!can0&&!can1) return false;
                if(!can0){ if(!assign(x,1,stk)) return false; }
                else if(!can1){ if(!assign(x,0,stk)) return false; }
                return true;
            }
            int opp = col[x]==0? c1[x]:c0[x];
            if(opp>T) return false;
            // forced neighbours
            for(auto [h,w]:nb[x]) if(col[h]==-1 && opp+w>T){ if(!assign(h,col[x],stk)) return false; }
            return true;
        };
        if(!check(g)) return false;
        for(auto [h,w]:nb[g]) if(!check(h)) return false;
    }
    return true;
}
void undo(size_t mark){
    while(trail.size()>mark){int g=trail.back();trail.pop_back();int c=col[g];
        for(auto [h,w]:rv[g]){ if(c==0)c0[h]-=w; else c1[h]-=w; } col[g]=-1;}
}
void dfs(){
    if(found) return; nodes++;
    int pick=-1; for(int g=0;g<K;g++) if(col[g]==-1){pick=g;break;}
    if(pick<0){found=true; sol=col; return;}
    for(int c=0;c<2&&!found;c++){
        size_t mark=trail.size(); vector<int> stk;
        if(assign(pick,c,stk) && propagate(stk)) dfs();
        undo(mark);
    }
}
int main(int argc,char**argv){
    n=atoi(argv[1]); E=0; for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){eu[E]=i;ev[E]=j;eid[i][j]=eid[j][i]=E;E++;}
    T = (argc>2)? atoi(argv[2]) : n-2;
    // BFS over classes by edge count
    u64 z=canon(0); rep.push_back(z); idx[z]=0;
    for(size_t q=0;q<rep.size();q++){
        u64 g=rep[q]; map<int,int> cnt;
        for(int e=0;e<E;e++){ u64 h=canon(g^(1ULL<<e)); auto it=idx.find(h); int id;
            if(it==idx.end()){id=rep.size(); rep.push_back(h); idx[h]=id;} else id=it->second; cnt[id]++; }
        nb.push_back({}); for(auto [a,b]:cnt) nb[q].push_back({a,b});
    }
    K=rep.size(); rv.assign(K,{}); for(int g=0;g<K;g++) for(auto [h,w]:nb[g]) rv[h].push_back({g,w});
    printf("n=%d classes=%d threshold s<=%d\n",n,K,T);
    // order of rep is BFS order; partition search by the first class (in this order) coloured 1, with class 0 coloured 0
    long long total=0;
    for(int first=1; first<K && !found; first++){
        col.assign(K,-1); c0.assign(K,0); c1.assign(K,0); trail.clear();
        vector<int> stk; bool ok=true;
        for(int g=0; g<first && ok; g++) ok = assign(g,0,stk);
        if(ok) ok = assign(first,1,stk);
        if(ok) ok = propagate(stk);
        if(getenv("DBG")) fprintf(stderr,"first=%d ok=%d\n",first,(int)ok);
        if(ok) dfs();
        total+=nodes; nodes=0;
    }
    printf("search nodes=%lld\n", total);
    if(found && E<=21){ int mx=0; for(u64 g=0; g<(1ULL<<E); g++){ int fg=sol[idx[canon(g)]], s=0; for(int e=0;e<E;e++) s+= (sol[idx[canon(g^(1ULL<<e))]]!=fg); mx=max(mx,s);} printf("brute-force verified max sensitivity of found property = %d\n",mx);}
    if(found){ int ones=0; for(int g=0;g<K;g++) ones+=sol[g]; printf("FOUND nonconstant property with s<=%d (%d classes true)\n",T,ones);
        for(int g=0;g<K;g++) if(sol[g]) { printf("  true class edges=%d mask=%llx\n", __builtin_popcountll(rep[g]), rep[g]); if(--ones<K-20&&0)break; }
    }
    else printf("NONE: every nonconstant graph property on %d vertices has sensitivity >= %d\n",n,T+1);
}
// (verification of any found solution is done in main by brute force over all 2^E graphs when E<=21)
