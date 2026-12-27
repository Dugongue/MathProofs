// Kernel SFT on Z for a direction set D (arcs n -> n+d, d in D).
// A configuration x in {0,1}^Z is a kernel iff x_n = NOR(x_{n+d} : d in D) for all n.
// With M = max|d|, the constraint at n reads the window [n-M, n+M].
// Vertices: words of length 2M; edge w -> w' for each word of length 2M+1 whose
// centre satisfies the constraint.  Bi-infinite paths = kernels.
// For each nontrivial strongly connected component we print its size, its period
// (gcd of cycle lengths) and one periodic kernel of least period found by BFS.
// Usage: kernel_sft d1 d2 ...      or   kernel_sft --sweep M   (all D within [-M,M])
#include <bits/stdc++.h>
using namespace std;

struct Res { int comps=0; bool mixing=false; vector<pair<int,int>> sz_period; string witness; };

static int gcdi(int a,int b){ while(b){int t=a%b;a=b;b=t;} return a<0?-a:a; }

Res analyse(const vector<int>& D, bool verbose){
    int M=0; for(int d:D) M=max(M,abs(d));
    int L=2*M, V=1<<L;
    // word bit i = x_{n-M+i}, i=0..2M ; constraint at centre i=M
    vector<vector<int>> adj(V);
    for(int w=0; w<(1<<(L+1)); ++w){
        int c=(w>>M)&1; int any=0;
        for(int d:D) any|=(w>>(M+d))&1;
        if(c!=(!any)) continue;
        int from=w&(V-1), to=w>>1;
        adj[from].push_back(to);
    }
    // Tarjan SCC
    vector<int> idx(V,-1),low(V,0),comp(V,-1),st; vector<char> on(V,0); int t=0,nc=0;
    function<void(int)> dfs=[&](int v){ idx[v]=low[v]=t++; st.push_back(v); on[v]=1;
        for(int u:adj[v]){ if(idx[u]<0){dfs(u); low[v]=min(low[v],low[u]);} else if(on[u]) low[v]=min(low[v],idx[u]); }
        if(low[v]==idx[v]){ while(true){int u=st.back(); st.pop_back(); on[u]=0; comp[u]=nc; if(u==v)break;} nc++; } };
    for(int v=0;v<V;++v) if(idx[v]<0) dfs(v);
    Res r;
    for(int c=0;c<nc;++c){
        vector<int> vs; for(int v=0;v<V;++v) if(comp[v]==c) vs.push_back(v);
        bool nontriv = vs.size()>1;
        if(!nontriv){ int v=vs[0]; for(int u:adj[v]) if(u==v) nontriv=true; }
        if(!nontriv) continue;
        // period via BFS levels
        int s=vs[0]; map<int,int> lev; lev[s]=0; deque<int> q{s}; int g=0;
        while(!q.empty()){ int v=q.front(); q.pop_front();
            for(int u:adj[v]) if(comp[u]==c){ if(!lev.count(u)){lev[u]=lev[v]+1; q.push_back(u);} else g=gcdi(g, lev[v]+1-lev[u]); } }
        r.comps++; r.sz_period.push_back({(int)vs.size(), g});
        if(g==1) r.mixing=true;
        // shortest cycle through s
        map<int,int> par; deque<int> q2; for(int u:adj[s]) if(comp[u]==c && !par.count(u)){par[u]=s; q2.push_back(u);}
        int found=-1;
        while(!q2.empty() && found<0){ int v=q2.front(); q2.pop_front(); if(v==s){found=v;break;}
            for(int u:adj[v]) if(comp[u]==c && !par.count(u)){ par[u]=v; q2.push_back(u);} }
        string w;
        if(par.count(s)){ vector<int> cyc; int v=s; do{ cyc.push_back(v); v=par[v]; }while(v!=s);
            reverse(cyc.begin(),cyc.end());
            // each step appends the new last bit of the next state
            for(int v2:cyc) w.push_back('0'+((v2>>(L-1))&1)); }
        if(verbose) printf("  component size %zu period %d  shortest cycle through a vertex: length %zu word %s\n", vs.size(), g, w.size(), w.c_str());
        if(g==1 && r.witness.empty()) r.witness=w;
    }
    return r;
}

// verify a periodic word is a kernel of Z with directions D
bool verify(const string& w, const vector<int>& D){
    int p=w.size(); if(!p) return false;
    for(int n=0;n<p;++n){ int any=0; for(int d:D) any|=w[((n+d)%p+p)%p]-'0';
        if((w[n]-'0')!=(!any)) return false; }
    return true;
}

int main(int argc,char**argv){
    if(argc>=3 && string(argv[1])=="--sweep"){
        int M=atoi(argv[2]); vector<int> cand; for(int d=-M;d<=M;++d) if(d) cand.push_back(d);
        int n=cand.size(), tot=0, mix=0, none=0, per=0;
        for(int mask=1; mask<(1<<n); ++mask){ vector<int> D; bool pos=false,neg=false;
            for(int i=0;i<n;++i) if(mask>>i&1){ D.push_back(cand[i]); if(cand[i]>0)pos=true; else neg=true; }
            if(!(pos&&neg)) continue;   // e in S^+ iff both signs occur
            int g=0; for(int d:D) g=gcdi(g,d); if(g!=1) continue; // primitive sets only
            Res r=analyse(D,false); tot++;
            if(r.mixing) mix++; else if(r.comps==0) none++; else per++;
            if(!r.mixing){ printf("NO mixing component: D={"); for(int d:D) printf("%d ",d); printf("} comps=%d", r.comps);
                for(auto&pr:r.sz_period) printf(" (size %d, period %d)",pr.first,pr.second); printf("\n"); }
        }
        printf("sweep M=%d: primitive two-signed sets %d; mixing component %d; no kernel at all %d; kernels exist but every component periodic %d\n",M,tot,mix,none,per);
        return 0;
    }
    vector<int> D; for(int i=1;i<argc;++i) D.push_back(atoi(argv[i]));
    printf("D = {"); for(int d:D) printf(" %d",d); printf(" }\n");
    Res r=analyse(D,true);
    printf("nontrivial components: %d, mixing component exists: %s\n", r.comps, r.mixing?"yes":"no");
    // find two periodic kernels of coprime periods directly, by brute force over periods <= 20
    vector<int> periods; vector<string> ex;
    for(int p=1;p<=20;++p){ bool ok=false; string e;
        for(int m=0;m<(1<<p) && !ok;++m){ string w; for(int i=0;i<p;++i) w.push_back('0'+((m>>i)&1)); if(verify(w,D)){ok=true;e=w;} }
        if(ok){ periods.push_back(p); ex.push_back(e); } }
    printf("periods p<=20 admitting a p-periodic kernel:"); for(int p:periods) printf(" %d",p); printf("\n");
    for(size_t i=0;i<periods.size() && i<6;++i) printf("  period %d: %s\n", periods[i], ex[i].c_str());
    return 0;
}
