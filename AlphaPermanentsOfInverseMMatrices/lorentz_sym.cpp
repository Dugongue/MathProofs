// Sanity check: log-supermodularity of S -> per_alpha(A_S) for inverse M-matrices.
// (1) Sra's 5x5 counterexample: find the alpha range where local condition fails.
// (2) Random inverse M-matrices (A = (I-B)^{-1}, B>=0, rho(B)<1), n<=7: check alpha = 4(n-2).
// (3) Appendix family (two cycles sharing a path), n=k+2: scan alpha.
#include <bits/stdc++.h>
using namespace std;
typedef long double ld;
int n;
vector<vector<ld>> A;
// per_alpha of principal submatrix on mask, via DP over permutations by cycle cover:
// Z(S) = sum over sigma in Sym(S) alpha^{cyc} prod A[i][sigma(i)].
// Recurrence: pick min element i of S, sum over cycles through i.
ld memoC[1<<10];
bool have[1<<10];
ld alphaG;
// cycles through i using set T (excluding i), enumerated by DFS
ld perA(int S);
void dfsCycles(int start,int cur,int used,int S,ld w,ld &acc){
    // close the cycle
    {
        ld wc=w*A[cur][start];
        if(wc!=0) acc+=alphaG*wc*perA(S&~used);
    }
    for(int x=0;x<n;x++) if((S>>x&1)&&!(used>>x&1)){
        ld w2=w*A[cur][x]; if(w2==0) continue;
        dfsCycles(start,x,used|1<<x,S,w2,acc);
    }
}
ld perA(int S){
    if(S==0) return 1;
    if(have[S]) return memoC[S];
    int i=__builtin_ctz(S);
    ld acc=0;
    dfsCycles(i,i,1<<i,S,1.0L,acc);
    // note: cycle (i) alone: w=1, A[i][i]
    have[S]=true; memoC[S]=acc; return acc;
}
// fix: the closing step with cur==start gives fixed point A[i][i]; correct.
ld minLocalRatio(){
    memset(have,0,sizeof(have));
    ld worst=1e30;
    int N=1<<n;
    for(int R=0;R<N;R++) for(int i=0;i<n;i++) if(!(R>>i&1)) for(int j=i+1;j<n;j++) if(!(R>>j&1)){
        ld lhs=perA(R|1<<i|1<<j)*perA(R), rhs=perA(R|1<<i)*perA(R|1<<j);
        worst=min(worst,lhs/rhs);
    }
    return worst;
}
vector<vector<ld>> invIminusB(const vector<vector<ld>>&B){
    int m=B.size();
    vector<vector<ld>> M(m,vector<ld>(2*m,0));
    for(int i=0;i<m;i++){for(int j=0;j<m;j++) M[i][j]=(i==j)-B[i][j]; M[i][m+i]=1;}
    for(int c=0;c<m;c++){
        int p=c; for(int r=c;r<m;r++) if(fabsl(M[r][c])>fabsl(M[p][c])) p=r;
        swap(M[c],M[p]); ld d=M[c][c];
        for(int j=0;j<2*m;j++) M[c][j]/=d;
        for(int r=0;r<m;r++) if(r!=c){ld f=M[r][c]; for(int j=0;j<2*m;j++) M[r][j]-=f*M[c][j];}
    }
    vector<vector<ld>> R(m,vector<ld>(m));
    for(int i=0;i<m;i++)for(int j=0;j<m;j++) R[i][j]=M[i][m+j];
    return R;
}
// Lorentzian test for f_A = sum_S per(A_S)^{-1} x0^{n-|S|} x^S (Sra, Hexagon 2610.00727, open problem (d)).
// Criterion: for each T with m=n-|T|>=2, the m x m matrix P - ((m-1)/m) J (P zero-diagonal,
// P_ij = per(T+i)per(T+j)/(per(T)per(T+ij))) must be negative semidefinite.
ld maxEig(vector<vector<ld>> M){ // Jacobi eigenvalues, symmetric
    int m=M.size();
    for(int sweep=0;sweep<100;sweep++){
        ld off=0; for(int p=0;p<m;p++)for(int q=p+1;q<m;q++) off+=M[p][q]*M[p][q];
        if(off<1e-30L) break;
        for(int p=0;p<m;p++)for(int q=p+1;q<m;q++){
            if(fabsl(M[p][q])<1e-300L) continue;
            ld th=(M[q][q]-M[p][p])/(2*M[p][q]);
            ld t=(th>=0?1:-1)/(fabsl(th)+sqrtl(th*th+1));
            ld c=1/sqrtl(t*t+1), s=t*c;
            for(int k=0;k<m;k++){ld a=M[k][p],b=M[k][q]; M[k][p]=c*a-s*b; M[k][q]=s*a+c*b;}
            for(int k=0;k<m;k++){ld a=M[p][k],b=M[q][k]; M[p][k]=c*a-s*b; M[q][k]=s*a+c*b;}
        }
    }
    ld mx=-1e30; for(int i=0;i<m;i++) mx=max(mx,M[i][i]); return mx;
}
ld lorentzWorst(){ // returns max over T of the largest eigenvalue (should be <= 0)
    alphaG=1; memset(have,0,sizeof(have));
    ld worst=-1e30; int N=1<<n;
    for(int T=0;T<N;T++){
        vector<int> fr; for(int i=0;i<n;i++) if(!(T>>i&1)) fr.push_back(i);
        int m=fr.size(); if(m<2) continue;
        vector<vector<ld>> M(m,vector<ld>(m));
        for(int a=0;a<m;a++)for(int b=0;b<m;b++){
            if(a==b) M[a][b]=-(ld)(m-1)/m;
            else M[a][b]=perA(T|1<<fr[a])*perA(T|1<<fr[b])/(perA(T)*perA(T|1<<fr[a]|1<<fr[b]))-(ld)(m-1)/m;
        }
        worst=max(worst,maxEig(M));
    }
    return worst;
}
// (i) symmetric inverse M-matrices (symmetrizable case): is f_A Lorentzian?
// (ii) for general inverse M-matrices, at which m (= n-|T|) does the Lorentzian test fail?
int main(){
    mt19937_64 rng(2024); uniform_real_distribution<double> U(0,1);
    for(int nn=3;nn<=7;nn++){ n=nn; ld w=-1e30; int trials= nn<=5?3000:(nn==6?600:150);
        for(int tr=0;tr<trials;tr++){
            vector<vector<ld>> B(n,vector<ld>(n,0)); double p=0.2+0.7*U(rng);
            for(int i=0;i<n;i++)for(int j=i+1;j<n;j++) if(U(rng)<p) B[i][j]=B[j][i]=pow(U(rng),1+tr%4);
            ld mx=0; for(int i=0;i<n;i++){ld s=0; for(int j=0;j<n;j++) s+=B[i][j]; mx=max(mx,s);} if(mx==0) continue;
            ld sc=(0.2+0.79*U(rng))/mx; for(auto&r:B)for(auto&x:r) x*=sc;
            A=invIminusB(B); w=max(w,lorentzWorst());
        }
        printf("n=%d SYMMETRIC inverse M: max eigen = %.3Le\n",nn,w); fflush(stdout);
    }
    // (ii)
    for(int nn=5;nn<=6;nn++){ n=nn; int cnt[10]={0}; int fails=0, lsmOK_butFail=0;
        for(int tr=0;tr<(nn==5?3000:600);tr++){
            vector<vector<ld>> B(n,vector<ld>(n,0)); double p=0.2+0.7*U(rng);
            for(int i=0;i<n;i++)for(int j=0;j<n;j++) if(i!=j&&U(rng)<p) B[i][j]=pow(U(rng),1+tr%4);
            ld mx=0; for(int i=0;i<n;i++){ld s=0; for(int j=0;j<n;j++) s+=B[i][j]; mx=max(mx,s);} if(mx==0) continue;
            ld sc=(0.2+0.79*U(rng))/mx; for(auto&r:B)for(auto&x:r) x*=sc;
            A=invIminusB(B); alphaG=1; memset(have,0,sizeof(have));
            bool anyFail=false; bool lsm = minLocalRatio()>=1-1e-15L;
            int N=1<<n;
            for(int T=0;T<N;T++){
                vector<int> fr; for(int i=0;i<n;i++) if(!(T>>i&1)) fr.push_back(i);
                int m=fr.size(); if(m<2) continue;
                vector<vector<ld>> M(m,vector<ld>(m));
                for(int a=0;a<m;a++)for(int b=0;b<m;b++){
                    if(a==b) M[a][b]=-(ld)(m-1)/m;
                    else M[a][b]=perA(T|1<<fr[a])*perA(T|1<<fr[b])/(perA(T)*perA(T|1<<fr[a]|1<<fr[b]))-(ld)(m-1)/m;
                }
                if(maxEig(M)>1e-15L){cnt[m]++; anyFail=true;}
            }
            if(anyFail){fails++; if(lsm) lsmOK_butFail++;}
        }
        printf("n=%d general: failing matrices %d, of which per log-supermodular: %d; failures by m:",nn,fails,lsmOK_butFail);
        for(int m=2;m<=n;m++) printf(" m=%d:%d",m,cnt[m]); printf("\n");
    }
}
