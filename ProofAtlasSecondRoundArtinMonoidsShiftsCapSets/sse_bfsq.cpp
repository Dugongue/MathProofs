// Bidirectional BFS for strong shift equivalence over the semiring Z+[x1..x_{K-1}] of
// polynomials with nonnegative integer coefficients (entries linear: monomials 1,x1,..),
// using state splitting / amalgamation, splitting coefficientwise. A path found is valid
// for every substitution of nonnegative integers for the variables.
// Usage: bfsp K MAXN CAP0 CAP1 .. CAP{K-1} n e11(K numbers) ... m f11 ...
#include <bits/stdc++.h>
using namespace std;
typedef vector<unsigned char> Mat;
int K, MAXN; vector<int> CAPV;
inline int N_(const Mat& m){return m[0];}
inline const unsigned char* EP(const Mat& m,int i,int j){ return &m[1+(i*m[0]+j)*K]; }
Mat canon(const Mat& m){
    int n=m[0]; vector<int> p(n); iota(p.begin(),p.end(),0); Mat best; bool f=true;
    Mat x(m.size()); x[0]=n;
    do{ for(int i=0;i<n;i++)for(int j=0;j<n;j++) memcpy(&x[1+(i*n+j)*K],EP(m,p[i],p[j]),K);
        if(f||x<best){best=x;f=false;} }while(next_permutation(p.begin(),p.end()));
    return best;
}
struct H{ size_t operator()(const Mat&m)const{ size_t h=1469598103934665603ULL; for(auto c:m){h^=c;h*=1099511628211ULL;} return h; } };
bool eqv(const unsigned char*a,const unsigned char*b){ return memcmp(a,b,K)==0; }
void moves(const Mat& m, vector<Mat>& out){
    int n=m[0];
    for(int i=0;i<n;i++)for(int j=0;j<n;j++) if(i!=j){
        bool eqc=true; for(int k=0;k<n;k++) if(!eqv(EP(m,k,i),EP(m,k,j))){eqc=false;break;}
        if(eqc){ int n1=n-1; Mat x(1+n1*n1*K); x[0]=n1; bool ok=true; int ri=0;
            for(int r=0;r<n;r++){ if(r==j) continue; int ci=0; for(int c=0;c<n;c++){ if(c==j) continue;
                for(int t=0;t<K;t++){ int v=EP(m,r,c)[t]+(r==i?EP(m,j,c)[t]:0); if(v>CAPV[t]) ok=false; x[1+(ri*n1+ci)*K+t]=v; } ci++;} ri++; }
            if(ok) out.push_back(canon(x)); }
        bool eqr=true; for(int k=0;k<n;k++) if(!eqv(EP(m,i,k),EP(m,j,k))){eqr=false;break;}
        if(eqr){ int n1=n-1; Mat x(1+n1*n1*K); x[0]=n1; bool ok=true; int ri=0;
            for(int r=0;r<n;r++){ if(r==j) continue; int ci=0; for(int c=0;c<n;c++){ if(c==j) continue;
                for(int t=0;t<K;t++){ int v=EP(m,r,c)[t]+(c==i?EP(m,r,j)[t]:0); if(v>CAPV[t]) ok=false; x[1+(ri*n1+ci)*K+t]=v; } ci++;} ri++; }
            if(ok) out.push_back(canon(x)); }
    }
    // shear moves (conjugation by elementary matrices), valid when the intermediate factor is nonnegative
    for(int i=0;i<n;i++)for(int j=0;j<n;j++) if(i!=j){
        // S = E^{-1}M : row j -= row i ; then M' = S E : column i += column j
        { bool ok=true; Mat x=m; for(int c=0;c<n;c++) for(int t=0;t<K;t++){ int v=(int)EP(m,j,c)[t]-(int)EP(m,i,c)[t]; if(v<0){ok=false;break;} x[1+(j*n+c)*K+t]=v; }
          if(ok){ Mat y=x; for(int r=0;r<n;r++) for(int t=0;t<K;t++){ int v=x[1+(r*n+i)*K+t]+x[1+(r*n+j)*K+t]; if(v>CAPV[t]) ok=false; y[1+(r*n+i)*K+t]=v; } if(ok) out.push_back(canon(y)); } }
        // R = M E^{-1}: column j -= column i ; then M' = E R : row i += row j
        { bool ok=true; Mat x=m; for(int r=0;r<n;r++) for(int t=0;t<K;t++){ int v=(int)EP(m,r,j)[t]-(int)EP(m,r,i)[t]; if(v<0){ok=false;break;} x[1+(r*n+j)*K+t]=v; }
          if(ok){ Mat y=x; for(int c=0;c<n;c++) for(int t=0;t<K;t++){ int v=x[1+(i*n+c)*K+t]+x[1+(j*n+c)*K+t]; if(v>CAPV[t]) ok=false; y[1+(i*n+c)*K+t]=v; } if(ok) out.push_back(canon(y)); } }
    }
    if(n>=MAXN) return;
    for(int dir=0;dir<2;dir++) for(int i=0;i<n;i++){
        // u = row i (dir 0) or column i (dir 1), flattened n*K
        vector<int> u(n*K), v(n*K,0);
        for(int k=0;k<n;k++) for(int t=0;t<K;t++) u[k*K+t]= dir==0? EP(m,i,k)[t] : EP(m,k,i)[t];
        int L=n*K;
        function<void(int)> go=[&](int k){
            if(k==L){ bool z1=true,z2=true; vector<int> w(L); for(int q=0;q<L;q++){ w[q]=u[q]-v[q]; if(v[q]) z1=false; if(w[q]) z2=false; }
                if(z1||z2) return; if(v>w) return;
                int N=n+1; Mat x(1+N*N*K); x[0]=N;
                for(int r=0;r<N;r++) for(int c=0;c<N;c++) for(int t=0;t<K;t++){ int val;
                    if(dir==0){ int cc=(c==n?i:c); if(r==i) val=v[cc*K+t]; else if(r==n) val=w[cc*K+t]; else val=EP(m,r,cc)[t]; }
                    else { int rr=(r==n?i:r); if(c==i) val=v[rr*K+t]; else if(c==n) val=w[rr*K+t]; else val=EP(m,rr,c)[t]; }
                    x[1+(r*N+c)*K+t]=val; }
                out.push_back(canon(x)); return; }
            for(int t=0;t<=u[k];t++){ v[k]=t; go(k+1);} v[k]=0; };
        go(0);
    }
}
void pr(const Mat& m){ int n=m[0]; const char* var="xyzw"; printf("[");
    for(int i=0;i<n;i++){ for(int j=0;j<n;j++){ const unsigned char*e=EP(m,i,j); string s; for(int t=0;t<K;t++) if(e[t]){ if(!s.empty()) s+="+"; if(t==0) s+=to_string(e[t]); else { if(e[t]>1) s+=to_string(e[t]); s+=var[t-1]; } } if(s.empty()) s="0"; printf("%s%s",s.c_str(),j+1<n?", ":""); } if(i+1<n) printf("; "); }
    printf("]\n"); }
int main(int argc,char**argv){
    int ai=1; K=atoi(argv[ai++]); MAXN=atoi(argv[ai++]); CAPV.resize(K); for(int t=0;t<K;t++) CAPV[t]=atoi(argv[ai++]);
    auto rd=[&](){ int n=atoi(argv[ai++]); Mat m(1+n*n*K); m[0]=n; for(int k=0;k<n*n*K;k++) m[1+k]=atoi(argv[ai++]); return canon(m); };
    Mat A=rd(), B=rd();
    unordered_map<Mat,Mat,H> pa, pb; pa[A]=A; pb[B]=B; vector<Mat> fa{A}, fb{B};
    size_t limit = argc>ai? atol(argv[ai]) : 30000000;
    while(!fa.empty()&&!fb.empty()){
        bool expA = fa.size()<=fb.size(); auto& fr = expA?fa:fb; auto& P = expA?pa:pb; auto& Q = expA?pb:pa;
        vector<Mat> nf, mv;
        for(auto& m:fr){ mv.clear(); moves(m,mv); for(auto& x:mv){ if(P.count(x)) continue; P[x]=m; nf.push_back(x);
                if(Q.count(x)){ vector<Mat> left,right; Mat y=x; while(true){ left.push_back(y); Mat z=pa[y]; if(z==y) break; y=z; }
                    y=x; while(true){ Mat z=pb[y]; if(z==y) break; y=z; right.push_back(y); }
                    reverse(left.begin(),left.end()); printf("FOUND path length %d\n",(int)(left.size()+right.size()-1));
                    for(auto& q:left) pr(q); for(auto& q:right) pr(q); return 0; } } }
        fr.swap(nf); fprintf(stderr,"%s layer %zu totals %zu %zu\n",expA?"A":"B",fr.size(),pa.size(),pb.size());
        if(pa.size()+pb.size()>limit){ printf("LIMIT\n"); return 0; }
    }
    printf("EXHAUSTED (sizes %zu %zu)\n",pa.size(),pb.size());
}
