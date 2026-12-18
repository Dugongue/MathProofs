// Exact symmetric subrank of T^{(x)n} over F_3 for n=1,2, where
// T(u,v,w) = sum_{a+b+c=0} u(a)v(b)w(c), u,v,w : F_3^n -> F_3.
// A symmetric restriction to <k> is a family u_1..u_k with
// T(u_i,u_j,u_l)=0 unless i=j=l and T(u_i,u_i,u_i) != 0.
// T(u,u,u) = sum_a u(a) (char 3), and T(u,v,w) = coefficient of the identity
// in the group-algebra product u*v*w.  Multiplication by a unit h with
// eps(h)=1 preserves T, and is transitive on {eps=1}, so WLOG u_1 = 1 (delta at 0).
// Scaling u by -1 is harmless, so we take eps(u_i)=1.
// Usage: qs_small n
#include <bits/stdc++.h>
using namespace std;
int n, N;               // N = 3^n
vector<array<int,2>> dummy;
static int addv(int a,int b){ // add two points of F_3^n encoded base 3
    int r=0,p=1; for(int k=0;k<n;k++){ r+=((a%3+b%3)%3)*p; a/=3;b/=3;p*=3;} return r;}
static int negv(int a){int r=0,p=1; for(int k=0;k<n;k++){r+=((3-a%3)%3)*p;a/=3;p*=3;} return r;}
vector<vector<int>> ADD;
vector<int> conv(const vector<int>&u,const vector<int>&v){
    vector<int> w(N,0);
    for(int a=0;a<N;a++) if(u[a]) for(int b=0;b<N;b++) if(v[b]) w[ADD[a][b]]=(w[ADD[a][b]]+u[a]*v[b])%3;
    return w;}
int tri(const vector<int>&u,const vector<int>&v,const vector<int>&w){
    // coefficient of identity of u*v*w
    int s=0; for(int a=0;a<N;a++) if(u[a]) for(int b=0;b<N;b++) if(v[b]){ int c=negv(ADD[a][b]); s+=u[a]*v[b]*w[c]; }
    return s%3;}
vector<vector<int>> C; vector<vector<char>> ok;
int best=0; vector<int> bestset, cur;
void search(vector<int>& cand){
    if((int)cur.size()+(int)cand.size()<=best) return;
    if(cand.empty()){ if((int)cur.size()>best){best=cur.size();bestset=cur;} return;}
    for(size_t t=0;t<cand.size();t++){
        if((int)cur.size()+(int)(cand.size()-t)<=best) return;
        int x=cand[t];
        vector<int> nc;
        for(size_t s=t+1;s<cand.size();s++){ int y=cand[s]; if(!ok[x][y]) continue;
            bool good=true; for(int z:cur) if(tri(C[x],C[y],C[z])){good=false;break;}
            if(good) nc.push_back(y);}
        cur.push_back(x); search(nc); cur.pop_back();
    }
}
int main(int argc,char**argv){
    n=atoi(argv[1]); N=1; for(int k=0;k<n;k++) N*=3;
    ADD.assign(N,vector<int>(N)); for(int a=0;a<N;a++)for(int b=0;b<N;b++)ADD[a][b]=addv(a,b);
    vector<int> one(N,0); one[0]=1;
    long long tot=1; for(int k=0;k<N;k++) tot*=3;
    for(long long code=0;code<tot;code++){
        vector<int> u(N); long long c=code; int e=0; for(int a=0;a<N;a++){u[a]=c%3;c/=3;e+=u[a];}
        if(e%3!=1) continue;
        if(u==one) continue;
        if(tri(one,one,u)) continue;      // tau(u)=u(0)=0
        if(tri(one,u,u)) continue;        // tau(u^2)=0
        C.push_back(u);
    }
    int M=C.size(); printf("n=%d candidates=%d\n",n,M);
    ok.assign(M,vector<char>(M,0));
    for(int i=0;i<M;i++)for(int j=i+1;j<M;j++){
        bool g = !tri(one,C[i],C[j]) && !tri(C[i],C[i],C[j]) && !tri(C[i],C[j],C[j]);
        ok[i][j]=ok[j][i]=g;}
    vector<int> cand(M); iota(cand.begin(),cand.end(),0);
    search(cand);
    printf("Q_s(T^n) = %d (including u_1=1)\n",best+1);
    for(int x:bestset){ for(int a=0;a<N;a++) printf("%d",C[x][a]); printf("\n");}
}
