// Numerical sanity search: is the unit tensor U_r (approximately) a restriction of T?
// Minimises ||(A,B,C).T - U_r||^2 over complex A,B,C (r x n_i) by Levenberg-Marquardt
// from random starts, with a small Tikhonov term lambda*||params||^2 that is
// annealed to zero. Prints best residual and parameter norm.
// Enumeration-only: a small residual with bounded norm suggests exact restriction,
// a small residual only with exploding norm suggests a border degeneration.
// Build: g++ -O2 -std=c++17 subrank_lm.cpp -o subrank_lm
// Usage: subrank_lm file r restarts
// file: n1 n2 n3 K, then K lines "i j k" (0-based) of entries equal to 1.
#include <bits/stdc++.h>
using namespace std;
typedef complex<double> cd;
int n1,n2,n3,r;
vector<array<int,4>> ent;
mt19937_64 rng(12345);
// params: A (r x n1), B (r x n2), C (r x n3), complex
int P;
void resid(const vector<cd>&x, vector<cd>&res){
    const cd*A=x.data(); const cd*B=A+r*n1; const cd*C=B+r*n2;
    res.assign(r*r*r,0);
    for(int a=0;a<r;a++)for(int b=0;b<r;b++)for(int c=0;c<r;c++){
        cd s=0; for(auto&e:ent) s+=(double)e[3]*A[a*n1+e[0]]*B[b*n2+e[1]]*C[c*n3+e[2]];
        res[(a*r+b)*r+c]=s-(a==b&&b==c?1.0:0.0);
    }
}
double nrm(const vector<cd>&v){double s=0;for(auto&z:v)s+=norm(z);return s;}
// complex least squares via real embedding: unknown dx (complex P), J complex (analytic in x)
bool solve(vector<vector<cd>>M, vector<cd> b, vector<cd>&x){
    int n=b.size(); for(int i=0;i<n;i++){int p=i;for(int k=i+1;k<n;k++)if(abs(M[k][i])>abs(M[p][i]))p=k;
        swap(M[i],M[p]);swap(b[i],b[p]); if(abs(M[i][i])<1e-300)return false;
        for(int k=i+1;k<n;k++){cd f=M[k][i]/M[i][i]; if(f==cd(0))continue; for(int j=i;j<n;j++)M[k][j]-=f*M[i][j]; b[k]-=f*b[i];}}
    x.assign(n,0); for(int i=n-1;i>=0;i--){cd s=b[i];for(int j=i+1;j<n;j++)s-=M[i][j]*x[j];x[i]=s/M[i][i];} return true;}
int main(int argc,char**argv){
    if(argc<4){fprintf(stderr,"usage\n");return 1;}
    FILE*f=fopen(argv[1],"r"); int K; if(fscanf(f,"%d %d %d %d",&n1,&n2,&n3,&K)!=4)return 1;
    bool wt=K<0; if(wt)K=-K; for(int t=0;t<K;t++){int i,j,k,v=1; if(fscanf(f,"%d %d %d",&i,&j,&k)!=3)return 1; if(wt&&fscanf(f,"%d",&v)!=1)return 1; ent.push_back({i,j,k,v});}
    r=atoi(argv[2]); int R=atoi(argv[3]); P=r*(n1+n2+n3);
    normal_distribution<double> nd(0,1);
    double best=1e18, bestnorm=0;
    auto t0=chrono::steady_clock::now();
    for(int rs=0;rs<R;rs++){
        if(chrono::duration<double>(chrono::steady_clock::now()-t0).count()>90)break;
        vector<cd>x(P); for(auto&z:x)z=cd(nd(rng),nd(rng));
        double mu=1e-2, reg=1e-3; vector<cd>res; resid(x,res); double cur=nrm(res)+reg*nrm(x);
        for(int it=0;it<400;it++){
            // Jacobian complex: d res / d x (holomorphic)
            int m=res.size(); vector<vector<cd>>J(m,vector<cd>(P,0));
            const cd*A=x.data(); const cd*B=A+r*n1; const cd*C=B+r*n2;
            for(int a=0;a<r;a++)for(int b=0;b<r;b++)for(int c=0;c<r;c++){int row=(a*r+b)*r+c;
                for(auto&e:ent){ J[row][a*n1+e[0]]+=(double)e[3]*B[b*n2+e[1]]*C[c*n3+e[2]];
                    J[row][r*n1+b*n2+e[1]]+=(double)e[3]*A[a*n1+e[0]]*C[c*n3+e[2]];
                    J[row][r*n1+r*n2+c*n3+e[2]]+=(double)e[3]*A[a*n1+e[0]]*B[b*n2+e[1]];}}
            // normal equations (J^H J + (mu+reg) I) dx = -(J^H res + reg x)
            vector<vector<cd>>M(P,vector<cd>(P,0)); vector<cd> g(P,0);
            for(int i=0;i<P;i++){for(int j=0;j<P;j++){cd s=0;for(int k=0;k<m;k++)s+=conj(J[k][i])*J[k][j];M[i][j]=s;}
                cd s=0;for(int k=0;k<m;k++)s+=conj(J[k][i])*res[k]; g[i]=-(s+reg*x[i]); M[i][i]+=mu+reg;}
            vector<cd>dx; if(!solve(M,g,dx))break;
            vector<cd>xn=x; for(int i=0;i<P;i++)xn[i]+=dx[i];
            vector<cd>rn; resid(xn,rn); double nv=nrm(rn)+reg*nrm(xn);
            if(nv<cur){x=xn;res=rn;cur=nv;mu=max(mu/3,1e-12);} else mu*=4;
            if(it%40==39) {reg*=0.3; cur=nrm(res)+reg*nrm(x);}
            if(mu>1e8)break;
        }
        double rr=nrm(res);
        if(rr<best){best=rr;bestnorm=sqrt(nrm(x));}
    }
    printf("r=%d best_residual=%.3e param_norm=%.3e\n",r,best,bestnorm);
}
