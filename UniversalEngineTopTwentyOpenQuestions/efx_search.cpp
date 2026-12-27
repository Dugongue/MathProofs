// Enumeration-only sanity data for additive EFX.
// mode 0: complete graph K_n, random additive instances, exhaustive search over all n^m allocations.
// mode 1: cycle C_n, verify the independent-set construction (m <= n + floor(n/2)) on random
//         monotone-additive instances, and also exhaustive C_n-EFX existence for larger m.
// EFX here is EFX_0: v_i(X_i) >= v_i(X_j \ {g}) for all g in X_j (zero-valued goods included).
// Build: g++ -O2 -std=c++17 efx_search.cpp -o efx_search
// Usage: efx_search mode n m trials seed
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <random>
#include <algorithm>
using namespace std;
int n,m; vector<vector<long long>> v; vector<vector<int>> adj; // adj[i][j]=1 if comparison required
mt19937_64 rng;
vector<int> own; // own[g] = agent
bool efxCheck(){
    vector<vector<long long>> val(n, vector<long long>(n,0)); // val[i][j] = v_i(X_j)
    vector<vector<long long>> mn(n, vector<long long>(n, (long long)4e18)); // min_g in X_j of v_i(g)
    vector<int> sz(n,0);
    for(int g=0;g<m;g++){ int j=own[g]; sz[j]++; for(int i=0;i<n;i++){ val[i][j]+=v[i][g]; mn[i][j]=min(mn[i][j],v[i][g]); } }
    for(int i=0;i<n;i++) for(int j=0;j<n;j++) if(i!=j && adj[i][j] && sz[j]>0){
        if(val[i][i] < val[i][j]-mn[i][j]) return false; }
    return true;
}
long long violation(){ // total EFX deficit
    vector<vector<long long>> val(n, vector<long long>(n,0));
    vector<vector<long long>> mn(n, vector<long long>(n, (long long)4e18));
    vector<int> sz(n,0);
    for(int g=0;g<m;g++){ int j=own[g]; sz[j]++; for(int i=0;i<n;i++){ val[i][j]+=v[i][g]; mn[i][j]=min(mn[i][j],v[i][g]); } }
    long long s=0;
    for(int i=0;i<n;i++) for(int j=0;j<n;j++) if(i!=j && adj[i][j] && sz[j]>0){
        long long d=val[i][j]-mn[i][j]-val[i][i]; if(d>0) s+=d; }
    return s;
}
bool localSearch(int restarts,int steps){
    for(int r=0;r<restarts;r++){
        for(int g=0;g<m;g++) own[g]=rng()%n;
        long long cur=violation();
        for(int s=0;s<steps && cur>0;s++){
            int g=rng()%m, old=own[g], a=rng()%n; if(a==old) continue;
            own[g]=a; long long nv=violation();
            if(nv<=cur || rng()%50==0) cur=nv; else own[g]=old;
        }
        if(cur==0) return true;
    }
    return false;
}
long long leaves;
bool dfs(int g){
    if(g==m){ leaves++; return efxCheck(); }
    for(int a=0;a<n;a++){ own[g]=a; if(dfs(g+1)) return true; }
    return false;
}
void randInst(int type){
    v.assign(n, vector<long long>(m,0));
    for(int i=0;i<n;i++) for(int g=0;g<m;g++){
        long long x;
        if(type==0) x = rng()%1000+1;
        else if(type==1) x = (rng()%2)? 1000: (rng()%5+1);            // near bivalued
        else if(type==2) { long long base = 1000 - 60*g; x = max(1LL, base + (long long)(rng()%200) - 100); } // nearly identical ordinal
        else x = (long long)(rng()%3==0 ? rng()%10000+1 : rng()%50+1); // heavy tail
        v[i][g]=x;
    }
}
int main(int argc,char**argv){
    int mode=atoi(argv[1]); n=atoi(argv[2]); m=atoi(argv[3]); int trials=atoi(argv[4]); rng.seed(atoll(argv[5]));
    adj.assign(n, vector<int>(n,0));
    for(int i=0;i<n;i++) for(int j=0;j<n;j++) if(i!=j){
        if(mode==0) adj[i][j]=1; else if((j-i+n)%n==1 || (i-j+n)%n==1) adj[i][j]=1; }
    own.assign(m,0);
    int fails=0; long long totalLeaves=0; int consFail=0; int exhaustive=0;
    for(int t=0;t<trials;t++){
        randInst(t%4);
        if(mode==1 && m <= n + n/2){
            // construction: A = even indices < 2*floor(n/2) (independent in C_n), B = the rest.
            vector<int> A,B; for(int i=0;i<n;i++){ if(i%2==0 && i <= 2*(n/2)-2) A.push_back(i); else B.push_back(i);}
            vector<int> taken(m,0);
            for(int b:B){ int best=-1; for(int g=0;g<m;g++) if(!taken[g] && (best<0||v[b][g]>v[b][best])) best=g; if(best>=0){taken[best]=1; own[best]=b;} }
            int idx=0; for(int g=0;g<m;g++) if(!taken[g]){ own[g]=A[idx/2]; idx++; }
            if(!efxCheck()) consFail++;
        }
        leaves=0; bool ok=localSearch(50,4000); if(!ok){ ok=dfs(0); totalLeaves+=leaves; exhaustive++; }
        if(!ok){ fails++; printf("NO EFX instance found (trial %d)\n",t); for(int i=0;i<n;i++){ for(int g=0;g<m;g++) printf("%lld ",v[i][g]); printf("\n"); } }
    }
    printf("mode=%d n=%d m=%d trials=%d no_EFX=%d construction_failures=%d exhaustive_fallbacks=%d\n",mode,n,m,trials,fails,consFail,exhaustive);
}
