// Turan's sensitivity conjecture for graph properties, lazy exhaustive search for larger n.
// Claim checked: no nonconstant graph property f on n vertices has s(f) <= T (default T = n-2).
// WLOG f(empty) = 0 (replace f by 1-f). Let X be a 1-class with the fewest edges, m = e(X).
// Then every class with < m edges is 0. Removing an edge of X gives a 0-class, so s(X) >= m, so m <= T.
// For each such X we run DFS with unit propagation over isomorphism classes, generated lazily.
// A branch is closed only by a violated constraint s(G) <= T at some class G whose neighbourhood
// colours are all known, so "NONE" is a proof for that n. If a branch has no constraint violated and no
// touched class is left uncoloured, the program prints UNDECIDED (the lazy search is incomplete).
// Build: g++ -O2 -std=c++17 turan_lazy.cpp -o turan_lazy ; run: ./turan_lazy n [T]
#include <bits/stdc++.h>
using namespace std;
typedef unsigned long long u64;
int n, E, T; int eu[64], ev[64], eid[12][12];
// ---------- canonical form by individualisation-refinement ----------
static inline bool adj(u64 g,int a,int b){ return g>>eid[a][b]&1; }
// refine ordered partition (vector of cells) to equitable
void refine(u64 g, vector<vector<int>>& cells){
    bool changed=true;
    while(changed){ changed=false;
        for(size_t ci=0; ci<cells.size(); ci++){
            // split every cell by number of neighbours in cell ci
            vector<vector<int>> nc; bool any=false;
            for(size_t cj=0; cj<cells.size(); cj++){
                auto& C=cells[cj];
                if(C.size()==1){ nc.push_back(C); continue; }
                vector<pair<int,int>> kv; for(int v:C){int k=0; for(int w:cells[ci]) if(w!=v && adj(g,v,w)) k++; kv.push_back({k,v});}
                sort(kv.begin(),kv.end());
                size_t s=0; vector<vector<int>> parts;
                for(size_t i=0;i<kv.size();i++){ if(i==0||kv[i].first!=kv[i-1].first) parts.push_back({}); parts.back().push_back(kv[i].second);}
                if(parts.size()>1) any=true;
                for(auto&p:parts) nc.push_back(p);
                (void)s;
            }
            if(any){ cells=nc; changed=true; break; }
        }
    }
}
u64 best; bool haveBest;
void ir(u64 g, vector<vector<int>> cells){
    refine(g,cells);
    int target=-1; for(size_t i=0;i<cells.size();i++) if(cells[i].size()>1){target=i;break;}
    if(target<0){
        int pos[12]; for(size_t i=0;i<cells.size();i++) pos[cells[i][0]]=i;
        u64 h=0; for(int e=0;e<E;e++) if(g>>e&1) h|=1ULL<<eid[pos[eu[e]]][pos[ev[e]]];
        if(!haveBest||h<best){best=h;haveBest=true;} return;
    }
    // twin shortcut: if all vertices of the target cell are mutual twins, individualise only one
    auto& C=cells[target]; bool twins=true;
    for(size_t i=1;i<C.size()&&twins;i++) for(int w=0;w<n;w++){ if(w==C[0]||w==C[i]) continue; if(adj(g,C[0],w)!=adj(g,C[i],w)){twins=false;break;} }
    size_t lim = twins? 1 : C.size();
    for(size_t i=0;i<lim;i++){
        vector<vector<int>> nc; for(size_t j=0;j<cells.size();j++){
            if((int)j==target){ nc.push_back({C[i]}); vector<int> rest; for(size_t k=0;k<C.size();k++) if(k!=i) rest.push_back(C[k]); nc.push_back(rest);} else nc.push_back(cells[j]); }
        ir(g,nc);
    }
}
u64 canon(u64 g){ vector<vector<int>> cells(1); for(int v=0;v<n;v++) cells[0].push_back(v); haveBest=false; ir(g,cells); return best; }
// ---------- lazy class graph ----------
unordered_map<u64, vector<pair<u64,int>>> nbCache;
const vector<pair<u64,int>>& nbrs(u64 g){
    auto it=nbCache.find(g); if(it!=nbCache.end()) return it->second;
    map<u64,int> cnt; for(int e=0;e<E;e++) cnt[canon(g^(1ULL<<e))]++;
    vector<pair<u64,int>> v(cnt.begin(),cnt.end()); return nbCache[g]=v;
}
int m; unordered_map<u64,int> colr; vector<u64> trail;
int colour(u64 g){ if(__builtin_popcountll(g)<m) return 0; auto it=colr.find(g); return it==colr.end()? -1 : it->second; }
long long nodes=0, undecided=0;
bool setc(u64 g,int c, vector<u64>& q){ int cur=colour(g); if(cur!=-1) return cur==c; colr[g]=c; trail.push_back(g); q.push_back(g); return true; }
void undo(size_t mk){ while(trail.size()>mk){ colr.erase(trail.back()); trail.pop_back(); } }
// examine class x; return false on contradiction
bool examine(u64 x, vector<u64>& q){
    int cx=colour(x); int w0=0,w1=0;
    for(auto& [h,w]:nbrs(x)){ int c=colour(h); if(c==0) w0+=w; else if(c==1) w1+=w; }
    if(cx==-1){ bool can0=w1<=T, can1=w0<=T; if(!can0&&!can1) return false;
        if(!can0) return setc(x,1,q); if(!can1) return setc(x,0,q); return true; }
    int opp= cx==0? w1:w0; if(opp>T) return false;
    for(auto& [h,w]:nbrs(x)) if(colour(h)==-1 && opp+w>T) if(!setc(h,cx,q)) return false;
    return true;
}
bool propagate(vector<u64>& q){
    while(!q.empty()){ u64 g=q.back(); q.pop_back();
        if(!examine(g,q)) return false;
        for(auto& [h,w]:nbrs(g)) if(!examine(h,q)) return false;
    }
    return true;
}
bool dfs(){ // returns true if a branch stays open (undecided)
    nodes++;
    // pick an uncoloured class adjacent to a coloured (explicitly) class with max pressure
    u64 pick=0; int bestP=-1;
    for(u64 g:trail) for(auto& [h,w]:nbrs(g)) if(colour(h)==-1){
        int w0=0,w1=0; for(auto& [y,ww]:nbrs(h)){int c=colour(y); if(c==0)w0+=ww; else if(c==1)w1+=ww;}
        int p=max(w0,w1); if(p>bestP){bestP=p;pick=h;} }
    if(bestP<0){ undecided++; return true; }
    for(int c=0;c<2;c++){ size_t mk=trail.size(); vector<u64> q;
        int cc = getenv("FLIP")? 1-c : c; bool ok=setc(pick,cc,q)&&propagate(q);
        if(ok && dfs()){ undo(mk); return true; }
        undo(mk); }
    return false;
}
int main(int argc,char**argv){
    n=atoi(argv[1]); E=0; for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){eu[E]=i;ev[E]=j;eid[i][j]=eid[j][i]=E;E++;}
    T= argc>2? atoi(argv[2]) : n-2;
    // enumerate classes with <= T edges by BFS on edge count (adding edges)
    vector<vector<u64>> layer(T+1); layer[0].push_back(canon(0));
    for(int k=0;k<T;k++){ set<u64> s; for(u64 g:layer[k]) for(int e=0;e<E;e++) if(!(g>>e&1)) s.insert(canon(g|(1ULL<<e))); layer[k+1].assign(s.begin(),s.end()); }
    long long cases=0; bool open=false; long long lo= argc>3? atoll(argv[3]):0, hi= argc>4? atoll(argv[4]):(1LL<<60); long long gidx=-1;
    for(int k=1;k<=T && !open;k++) for(u64 X:layer[k]){ gidx++; if(gidx<lo||gidx>=hi) continue;
        m=k; colr.clear(); trail.clear(); vector<u64> q; cases++;
        bool ok=setc(X,1,q)&&propagate(q);
        if(ok && dfs()){ open=true; printf("UNDECIDED at X=%llx (m=%d)\n",X,k); break; }
        fprintf(stderr,"X#%lld m=%d nodes=%lld touched=%zu\n",gidx,k,nodes,nbCache.size());
    }
    { long long tot=0; for(int k=1;k<=T;k++) tot+=layer[k].size(); printf("total candidate X (all ranges) = %lld\n",tot);}
    printf("n=%d T=%d candidate minimal 1-classes=%lld nodes=%lld classes touched=%zu\n",n,T,cases,nodes,nbCache.size());
    if(!open) printf("NONE: every nonconstant graph property on %d vertices has sensitivity >= %d\n",n,T+1);
}
