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
int main(){
    // (1)
    n=5; A={{13,1,7,7,7},{1,13,7,7,7},{1,1,7,7,7},{1,1,1,7,7},{1,1,1,1,7}};
    printf("Sra 5x5 example:\n");
    for(ld a: {0.25L,0.5L,1.0L,1.5L,2.0L,3.0L,4.0L,6.0L,12.0L}){alphaG=a; printf("  alpha=%.2Lf  min local ratio=%.12Lf\n",a,minLocalRatio());}
    // largest failing alpha by scan
    {ld last=-1; for(ld a=0.01L;a<20;a+=0.01L){alphaG=a; if(minLocalRatio()<1-1e-15L) last=a;} printf("  largest failing alpha on grid 0.01: %.2Lf\n",last);}
    // (2) random
    mt19937_64 rng(12345);
    uniform_real_distribution<double> U(0,1);
    for(int nn=3;nn<=7;nn++){
        n=nn; ld worstAt=1e30; ld worstOver=1e30;
        for(int trial=0;trial<3000;trial++){
            vector<vector<ld>> B(n,vector<ld>(n,0));
            int mode=trial%3;
            for(int i=0;i<n;i++)for(int j=0;j<n;j++) if(i!=j){
                double p = (mode==0)?1.0:(mode==1?0.5:0.3);
                if(U(rng)<p) B[i][j]=pow(U(rng),mode+1);
            }
            // scale to spectral radius < 1: use row sums
            ld mx=0; for(int i=0;i<n;i++){ld s=0; for(int j=0;j<n;j++) s+=B[i][j]; mx=max(mx,s);}
            ld sc=(0.3+0.69*U(rng))/max(mx,(ld)1e-9);
            for(auto&r:B)for(auto&x:r) x*=sc;
            A=invIminusB(B);
            alphaG=4.0L*(n-2); worstAt=min(worstAt,minLocalRatio());
            alphaG=4.0L*(n-2)+7.3L; worstOver=min(worstOver,minLocalRatio());
        }
        printf("n=%d random inverse M: min ratio at alpha=4(n-2): %.15Lf ; at 4(n-2)+7.3: %.15Lf\n",nn,worstAt,worstOver);
    }
    // (3) appendix family n=k+2, vertices 0,1,r1..rk ; B: 0->r1,1->r1, r_j->r_{j+1} weight 1, r_k->0, r_k->1 weight t
    for(int k=2;k<=8;k++){
        n=k+2; vector<vector<ld>> B(n,vector<ld>(n,0));
        ld t=1e-3L;
        B[0][2]=1;B[1][2]=1; for(int j=2;j<n-1;j++) B[j][j+1]=1; B[n-1][0]=t;B[n-1][1]=t;
        A=invIminusB(B);
        ld last=-1; for(ld a=0.05L;a<4.0L*n;a+=0.05L){alphaG=a; if(minLocalRatio()<1-1e-18L) last=a;}
        printf("family k=%d (n=%d), t=1e-3: largest failing alpha on grid: %.2Lf   (bound 4(n-2)=%d)\n",k,n,last,4*(n-2));
    }
}
