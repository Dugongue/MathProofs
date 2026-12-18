// Heuristic search for large symmetric restrictions of T^{(x)n} over F_3 (n=3 or 4)
// among families {1} U {u : |supp u| <= S, eps(u)=1}.  Randomized greedy with restarts.
// Usage: qs_sparse3 n S seconds seed
#include <bits/stdc++.h>
using namespace std;
int n,N; vector<vector<int>> ADD; vector<int> NEG;
typedef vector<pair<int,int>> SV; // sparse vector (point, coeff)
int tri(const SV&u,const SV&v,const SV&w,const vector<int>&dw){ // dw: dense w
    int s=0; for(auto&p:u) for(auto&q:v){ int c=NEG[ADD[p.first][q.first]]; s+=p.second*q.second*dw[c]; } return ((s%3)+3)%3; }
int main(int argc,char**argv){
    n=atoi(argv[1]); int S=atoi(argv[2]); double secs=atof(argv[3]); mt19937 rng(atoi(argv[4]));
    N=1; for(int k=0;k<n;k++) N*=3;
    ADD.assign(N,vector<int>(N)); NEG.assign(N,0);
    for(int a=0;a<N;a++){ int r=0,p=1,x=a; for(int k=0;k<n;k++){ r+=((3-x%3)%3)*p; x/=3;p*=3;} NEG[a]=r;
        for(int b=0;b<N;b++){ int rr=0,pp=1,xa=a,xb=b; for(int k=0;k<n;k++){ rr+=((xa%3+xb%3)%3)*pp; xa/=3;xb/=3;pp*=3;} ADD[a][b]=rr; } }
    vector<SV> C; SV one={{0,1}};
    auto dense=[&](const SV&u){ vector<int> d(N,0); for(auto&p:u) d[p.first]=p.second; return d; };
    vector<int> done=dense(one);
    // enumerate sparse vectors with eps = 1
    function<void(int,SV&)> rec=[&](int start,SV&cur){
        if(!cur.empty()){ int e=0; for(auto&p:cur) e+=p.second; if(e%3==1 && !(cur.size()==1&&cur[0].first==0)){
            auto d=dense(cur);
            if(tri(one,one,cur,d)==0 && tri(one,cur,cur,d)==0) C.push_back(cur);} }
        if((int)cur.size()==S) return;
        for(int a=start;a<N;a++) for(int c=1;c<=2;c++){ cur.push_back({a,c}); rec(a+1,cur); cur.pop_back(); }
    };
    SV tmp; rec(0,tmp);
    int M=C.size(); fprintf(stderr,"candidates %d\n",M);
    vector<vector<int>> D(M); for(int i=0;i<M;i++) D[i]=dense(C[i]);
    // pair compatibility lazily cached
    auto t0=chrono::steady_clock::now(); int best=0; vector<int> bestF;
    vector<int> order(M); iota(order.begin(),order.end(),0);
    long long it=0;
    while(chrono::duration<double>(chrono::steady_clock::now()-t0).count()<secs){
        it++; shuffle(order.begin(),order.end(),rng);
        vector<int> F;
        for(int x:order){
            const SV&u=C[x]; const vector<int>&du=D[x]; bool ok=true;
            // with u_1 = 1: tau(u*v)=0, tau(u^2 v)=0, tau(u v^2)=0, tau(u v w)=0
            for(size_t a=0;a<F.size()&&ok;a++){ int y=F[a];
                if(tri(one,u,C[y],D[y])||tri(u,u,C[y],D[y])||tri(u,C[y],C[y],D[y])) ok=false;
                for(size_t b=a+1;b<F.size()&&ok;b++) if(tri(u,C[y],C[F[b]],D[F[b]])) ok=false; }
            if(ok) F.push_back(x);
        }
        if((int)F.size()+1>best){ best=F.size()+1; bestF=F; fprintf(stderr,"iter %lld size %d\n",it,best);}
    }
    printf("n=%d S=%d best family size %d (restarts %lld)\n",n,S,best,it);
    for(int x:bestF){ for(auto&p:C[x]) printf("(%d:%d)",p.first,p.second); printf("\n"); }
}
