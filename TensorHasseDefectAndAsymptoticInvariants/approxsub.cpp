// Numerical probe (not a proof): inf over real A,B,C (r x n) of ||(A x B x C) T - U_r||^2 with a mild
// norm penalty lambda*(|A|^2+|B|^2+|C|^2) decreased over time. If the infimum is 0 only with growing norms,
// that suggests border (not ordinary) subrank >= r.
// Input: r n1 n2 n3, then triples i j k (coefficient 1).
#include <cstdio>
#include <cmath>
#include <vector>
#include <random>
#include <array>
using namespace std;
int r,n1,n2,n3; vector<array<int,3>> E;
int main(){
    scanf("%d %d %d %d",&r,&n1,&n2,&n3); int i,j,k; while(scanf("%d %d %d",&i,&j,&k)==3) E.push_back({i,j,k});
    mt19937 rng(12345); normal_distribution<double> nd(0,1);
    double bestres=1e9;
    for(int trial=0;trial<200;trial++){
        vector<double> A(r*n1),B(r*n2),C(r*n3); for(auto&x:A)x=nd(rng); for(auto&x:B)x=nd(rng); for(auto&x:C)x=nd(rng);
        double lam=1e-2; double lr=0.01; double res=0;
        vector<double> R(r*r*r), gA(r*n1), gB(r*n2), gC(r*n3);
        for(int it=0;it<40000;it++){
            // residual R[a][b][c] = sum_e A[a][i]B[b][j]C[c][k] - delta
            for(int a=0;a<r;a++)for(int b=0;b<r;b++)for(int c=0;c<r;c++){double s=0; for(auto&e:E) s+=A[a*n1+e[0]]*B[b*n2+e[1]]*C[c*n3+e[2]]; R[(a*r+b)*r+c]=s-((a==b&&b==c)?1:0);}
            res=0; for(double x:R) res+=x*x;
            fill(gA.begin(),gA.end(),0); fill(gB.begin(),gB.end(),0); fill(gC.begin(),gC.end(),0);
            for(int a=0;a<r;a++)for(int b=0;b<r;b++)for(int c=0;c<r;c++){double q=2*R[(a*r+b)*r+c]; if(q==0) continue; for(auto&e:E){ gA[a*n1+e[0]]+=q*B[b*n2+e[1]]*C[c*n3+e[2]]; gB[b*n2+e[1]]+=q*A[a*n1+e[0]]*C[c*n3+e[2]]; gC[c*n3+e[2]]+=q*A[a*n1+e[0]]*B[b*n2+e[1]]; }}
            double nrm=0; for(int t=0;t<r*n1;t++){gA[t]+=2*lam*A[t];nrm+=gA[t]*gA[t];} for(int t=0;t<r*n2;t++){gB[t]+=2*lam*B[t];nrm+=gB[t]*gB[t];} for(int t=0;t<r*n3;t++){gC[t]+=2*lam*C[t];nrm+=gC[t]*gC[t];}
            double s=lr/sqrt(1+nrm);
            for(int t=0;t<r*n1;t++)A[t]-=s*gA[t]; for(int t=0;t<r*n2;t++)B[t]-=s*gB[t]; for(int t=0;t<r*n3;t++)C[t]-=s*gC[t];
            if(it%5000==4999) lam*=0.3;
        }
        double na=0; for(double x:A)na+=x*x; for(double x:B)na+=x*x; for(double x:C)na+=x*x;
        if(res<bestres){bestres=res; printf("trial %d residual %.3e  norm^2 %.2f\n",trial,res,na); fflush(stdout);}
    }
    printf("best residual %.3e\n",bestres);
}
