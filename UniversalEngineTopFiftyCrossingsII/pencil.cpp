// Enumeration-only sanity check of the pencil rank formula
//   rank_F T = r2 + r3 - rho + delta
// (r2, r3 = flattening ranks in the two matrix modes, rho = generic rank of sA0+tA1,
//  delta = number of homogeneous invariant factors that are not products of pairwise
//  non-proportional linear forms over F), against exact ranks computed by breadth-first
// search over sums of rank-one tensors. Formats 2 x n x m with n,m <= 2 or (2,3); F = F_p.
// delta is computed from local counts (jets at rational points, evaluation at degree-2 points),
// which is valid because rho <= 2 here.
// g++ -O2 -std=c++17 pencil.cpp -o pencil ; ./pencil p n m
#include <cstdio>
#include <vector>
#include <cstdlib>
#include <algorithm>
#include <set>
using namespace std;
int p, n, m, NU;
int md(long long v){ v%=p; if(v<0) v+=p; return (int)v; }
int inv(int a){ for(int x=1;x<p;x++) if(md((long long)a*x)==1) return x; return 0; }
int rankFp(vector<vector<int>> M){
    int R=M.size(), C=R?M[0].size():0, r=0;
    for(int c=0;c<C&&r<R;c++){
        int piv=-1; for(int i=r;i<R;i++) if(M[i][c]){piv=i;break;}
        if(piv<0) continue; swap(M[r],M[piv]); int iv=inv(M[r][c]);
        for(int i=0;i<R;i++) if(i!=r && M[i][c]){ int f=md((long long)M[i][c]*iv); for(int k=0;k<C;k++) M[i][k]=md(M[i][k]-(long long)f*M[r][k]); }
        r++;
    }
    return r;
}
struct G { int a,b; }; // a + b*sqrt(NU)
G gadd(G x,G y){ return {md(x.a+y.a), md(x.b+y.b)}; }
G gsub(G x,G y){ return {md(x.a-y.a), md(x.b-y.b)}; }
G gmul(G x,G y){ return {md((long long)x.a*y.a + (long long)NU*x.b%p*y.b), md((long long)x.a*y.b+(long long)x.b*y.a)}; }
G ginv(G x){ int nr = md((long long)x.a*x.a - (long long)NU*x.b%p*x.b); int iv=inv(nr); return {md((long long)x.a*iv), md(-(long long)x.b*iv)}; }
bool gz(G x){ return x.a==0 && x.b==0; }
int rankFq(vector<vector<G>> M){
    int R=M.size(), C=R?M[0].size():0, r=0;
    for(int c=0;c<C&&r<R;c++){
        int piv=-1; for(int i=r;i<R;i++) if(!gz(M[i][c])){piv=i;break;}
        if(piv<0) continue; swap(M[r],M[piv]); G iv=ginv(M[r][c]);
        for(int i=0;i<R;i++) if(i!=r && !gz(M[i][c])){ G f=gmul(M[i][c],iv); for(int k=0;k<C;k++) M[i][k]=gsub(M[i][k], gmul(f,M[r][k])); }
        r++;
    }
    return r;
}
int main(int argc,char**argv){
    p=atoi(argv[1]); n=atoi(argv[2]); m=atoi(argv[3]);
    for(int x=2;x<p;x++){ bool sq=false; for(int y=0;y<p;y++) if(md((long long)y*y)==x) sq=true; if(!sq){NU=x;break;} }
    int E=2*n*m; long long S=1; for(int i=0;i<E;i++) S*=p;
    auto enc=[&](const vector<int>&v){ long long c=0; for(int i=E-1;i>=0;i--) c=c*p+v[i]; return c; };
    // rank-one tensors
    set<long long> ro;
    vector<int> a(2), b(n), c(m), v(E);
    long long na=p*p, nb=1, nc=1; for(int i=0;i<n;i++) nb*=p; for(int i=0;i<m;i++) nc*=p;
    for(long long ia=1;ia<na;ia++) for(long long ib=1;ib<nb;ib++) for(long long ic=1;ic<nc;ic++){
        long long t=ia; for(int i=0;i<2;i++){a[i]=t%p;t/=p;} t=ib; for(int i=0;i<n;i++){b[i]=t%p;t/=p;} t=ic; for(int i=0;i<m;i++){c[i]=t%p;t/=p;}
        for(int i=0;i<2;i++) for(int j=0;j<n;j++) for(int k=0;k<m;k++) v[(i*n+j)*m+k]=md((long long)a[i]*b[j]*c[k]);
        ro.insert(enc(v));
    }
    vector<long long> R1(ro.begin(),ro.end());
    vector<signed char> dist(S,-1); dist[0]=0; vector<long long> fr{0}; int lev=0;
    vector<int> x(E), y(E);
    while(!fr.empty()){
        vector<long long> nf;
        for(long long s:fr){ long long t=s; for(int i=0;i<E;i++){x[i]=t%p;t/=p;}
            for(long long r:R1){ long long u=r; long long code=0, mul=1; for(int i=0;i<E;i++){ int d=md(x[i]+u%p); u/=p; code+=d*mul; mul*=p; }
                if(dist[code]<0){ dist[code]=lev+1; nf.push_back(code);} } }
        fr.swap(nf); lev++;
    }
    long long mism=0; vector<long long> hist(10,0);
    for(long long s=0;s<S;s++){
        long long t=s; for(int i=0;i<E;i++){x[i]=t%p;t/=p;}
        vector<vector<int>> A0(n,vector<int>(m)), A1(n,vector<int>(m));
        for(int j=0;j<n;j++) for(int k=0;k<m;k++){ A0[j][k]=x[(0*n+j)*m+k]; A1[j][k]=x[(1*n+j)*m+k]; }
        vector<vector<int>> F2(n,vector<int>(2*m)), F3(2*n,vector<int>(m));
        for(int j=0;j<n;j++) for(int k=0;k<m;k++){ F2[j][k]=A0[j][k]; F2[j][m+k]=A1[j][k]; F3[j][k]=A0[j][k]; F3[n+j][k]=A1[j][k]; }
        int r2=rankFp(F2), r3=rankFp(F3);
        // rational points (lam:1) and (1:0)
        int rho=0; vector<pair<vector<vector<int>>,vector<vector<int>>>> pts;
        for(int lam=0;lam<=p;lam++){
            vector<vector<int>> P0(n,vector<int>(m)), P1(n,vector<int>(m));
            for(int j=0;j<n;j++) for(int k=0;k<m;k++){
                if(lam<p){ P0[j][k]=md((long long)lam*A0[j][k]+A1[j][k]); P1[j][k]=A0[j][k]; }
                else { P0[j][k]=A0[j][k]; P1[j][k]=A1[j][k]; }
            }
            rho=max(rho,rankFp(P0)); pts.push_back({P0,P1});
        }
        int delta=0;
        for(auto&pr:pts){
            auto&P0=pr.first; auto&P1=pr.second;
            vector<vector<int>> J2(2*n,vector<int>(2*m,0));
            for(int j=0;j<n;j++) for(int k=0;k<m;k++){ J2[j][k]=P0[j][k]; J2[n+j][m+k]=P0[j][k]; J2[n+j][k]=P1[j][k]; }
            int c2 = rho - (rankFp(J2)-rankFp(P0));
            delta=max(delta,c2);
        }
        for(int ta=0;ta<p;ta++) for(int tb=1;tb<p;tb++){
            G th{ta,tb}; vector<vector<G>> M(n,vector<G>(m));
            for(int j=0;j<n;j++) for(int k=0;k<m;k++) M[j][k]=gadd(gmul(th,G{A0[j][k],0}),G{A1[j][k],0});
            delta=max(delta, rho-rankFq(M));
        }
        int f=r2+r3-rho+delta;
        hist[dist[s]]++;
        if(f!=dist[s]) mism++;
    }
    printf("p=%d format 2x%dx%d: tensors=%lld ranks:", p,n,m,S); for(int i=0;i<10;i++) if(hist[i]) printf(" r%d:%lld",i,hist[i]); printf("  formula mismatches=%lld\n", mism);
}
