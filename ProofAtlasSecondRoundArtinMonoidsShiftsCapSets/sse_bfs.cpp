// Bidirectional BFS for SSE over Z+ using state splitting / amalgamation moves,
// restricted to matrices of size <= MAXN and entries <= CAP. Prints a path if found.
// Usage: bfs MAXN CAP n a11 a12 ... ann  m b11 ... bmm
#include <bits/stdc++.h>
using namespace std;
typedef vector<unsigned char> Mat; // first byte = n, then n*n entries
int MAXN, CAP;
Mat canon(const Mat& m){
    int n=m[0]; vector<int> p(n); iota(p.begin(),p.end(),0); Mat best; bool f=true;
    do{ Mat x(1+n*n); x[0]=n; for(int i=0;i<n;i++)for(int j=0;j<n;j++) x[1+i*n+j]=m[1+p[i]*n+p[j]];
        if(f||x<best){best=x;f=false;} }while(next_permutation(p.begin(),p.end()));
    return best;
}
struct H{ size_t operator()(const Mat&m)const{ size_t h=1469598103934665603ULL; for(auto c:m){h^=c;h*=1099511628211ULL;} return h; } };
inline int E(const Mat& m,int i,int j){ return m[1+i*m[0]+j]; }
void moves(const Mat& m, vector<Mat>& out){
    int n=m[0];
    // amalgamations: equal columns i,j -> remove column j, add row j into row i  (out-amalgamation)
    for(int i=0;i<n;i++)for(int j=0;j<n;j++) if(i!=j){
        bool eqc=true; for(int k=0;k<n;k++) if(E(m,k,i)!=E(m,k,j)){eqc=false;break;}
        if(eqc){ // rows: new row i = row i + row j ; delete index j
            Mat x(1+(n-1)*(n-1)); x[0]=n-1; bool ok=true; int ri=0;
            for(int r=0;r<n;r++){ if(r==j) continue; int ci=0; for(int c=0;c<n;c++){ if(c==j) continue; int v=E(m,r,c)+(r==i?E(m,j,c):0); if(v>CAP) ok=false; x[1+ri*(n-1)+ci]=v; ci++;} ri++; }
            if(ok) out.push_back(canon(x)); }
        bool eqr=true; for(int k=0;k<n;k++) if(E(m,i,k)!=E(m,j,k)){eqr=false;break;}
        if(eqr){ Mat x(1+(n-1)*(n-1)); x[0]=n-1; bool ok=true; int ri=0;
            for(int r=0;r<n;r++){ if(r==j) continue; int ci=0; for(int c=0;c<n;c++){ if(c==j) continue; int v=E(m,r,c)+(c==i?E(m,r,j):0); if(v>CAP) ok=false; x[1+ri*(n-1)+ci]=v; ci++;} ri++; }
            if(ok) out.push_back(canon(x)); }
    }
    if(n>=MAXN) return;
    // out-split row i: row i = v1+v2 (both nonzero), column i duplicated
    for(int i=0;i<n;i++){
        vector<int> u(n); for(int k=0;k<n;k++) u[k]=E(m,i,k);
        vector<int> v(n,0);
        function<void(int)> go=[&](int k){
            if(k==n){ bool z1=true,z2=true; for(int q=0;q<n;q++){ if(v[q]) z1=false; if(u[q]-v[q]) z2=false; } if(z1||z2) return;
                // ordering to halve: require v <= u-v lexicographically
                vector<int> w(n); for(int q=0;q<n;q++) w[q]=u[q]-v[q]; if(v>w) return;
                int N=n+1; Mat x(1+N*N); x[0]=N; bool ok=true;
                for(int r=0;r<N;r++) for(int c=0;c<N;c++){
                    int cc=(c==n?i:c); int val;
                    if(r==i) val=v[cc]; else if(r==n) val=w[cc]; else val=E(m,r,cc);
                    if(val>CAP) ok=false; x[1+r*N+c]=val; }
                if(ok) out.push_back(canon(x)); return; }
            for(int t=0;t<=u[k];t++){ v[k]=t; go(k+1);} v[k]=0; };
        go(0);
        // in-split column i
        for(int k=0;k<n;k++) u[k]=E(m,k,i);
        function<void(int)> go2=[&](int k){
            if(k==n){ bool z1=true,z2=true; for(int q=0;q<n;q++){ if(v[q]) z1=false; if(u[q]-v[q]) z2=false; } if(z1||z2) return;
                vector<int> w(n); for(int q=0;q<n;q++) w[q]=u[q]-v[q]; if(v>w) return;
                int N=n+1; Mat x(1+N*N); x[0]=N; bool ok=true;
                for(int r=0;r<N;r++) for(int c=0;c<N;c++){
                    int rr=(r==n?i:r); int val;
                    if(c==i) val=v[rr]; else if(c==n) val=w[rr]; else val=E(m,rr,c);
                    if(val>CAP) ok=false; x[1+r*N+c]=val; }
                if(ok) out.push_back(canon(x)); return; }
            for(int t=0;t<=u[k];t++){ v[k]=t; go2(k+1);} v[k]=0; };
        go2(0);
    }
}
void pr(const Mat& m){ int n=m[0]; printf("["); for(int i=0;i<n;i++){ for(int j=0;j<n;j++) printf("%d%s",E(m,i,j),j+1<n?" ":""); if(i+1<n) printf("; ");} printf("]\n"); }
int main(int argc,char**argv){
    int ai=1; MAXN=atoi(argv[ai++]); CAP=atoi(argv[ai++]);
    auto rd=[&](){ int n=atoi(argv[ai++]); Mat m(1+n*n); m[0]=n; for(int k=0;k<n*n;k++) m[1+k]=atoi(argv[ai++]); return canon(m); };
    Mat A=rd(), B=rd();
    unordered_map<Mat,Mat,H> pa, pb; pa[A]=A; pb[B]=B;
    vector<Mat> fa{A}, fb{B};
    long long limit = 60000000;
    while(!fa.empty()&&!fb.empty()){
        bool expA = fa.size()<=fb.size();
        auto& fr = expA?fa:fb; auto& P = expA?pa:pb; auto& Q = expA?pb:pa;
        vector<Mat> nf; vector<Mat> mv;
        for(auto& m:fr){ mv.clear(); moves(m,mv); for(auto& x:mv){ if(P.count(x)) continue; P[x]=m; nf.push_back(x);
                if(Q.count(x)){ // reconstruct
                    vector<Mat> left,right; Mat y=x; while(true){ left.push_back(y); Mat z=pa[y]; if(z==y) break; y=z; }
                    y=x; while(true){ Mat z=pb[y]; if(z==y) break; y=z; right.push_back(y); }
                    reverse(left.begin(),left.end()); printf("FOUND path length %d\n",(int)(left.size()+right.size()-1));
                    for(auto& q:left) pr(q); for(auto& q:right) pr(q); return 0; } } }
        fr.swap(nf);
        fprintf(stderr,"%s layer size %zu  totals %zu %zu\n",expA?"A":"B",fr.size(),pa.size(),pb.size());
        if((long long)(pa.size()+pb.size())>limit){ printf("LIMIT\n"); return 0; }
    }
    printf("EXHAUSTED: no path within bounds (sizes %zu %zu)\n",pa.size(),pb.size());
}
