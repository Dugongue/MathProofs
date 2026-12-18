// Dimension of the closure of the restriction image {(A,B,C).T : A,B,C : F^{n_i} -> F^r}
// = generic rank of the Jacobian of (A,B,C) -> (A,B,C).T, computed modulo a large prime
// at a random point (equals the characteristic-0 rank with high probability).
// If this dimension is smaller than the dimension of the GL_r^3-orbit of U_r (3r^2-2r),
// the unit tensor cannot lie in a dense part; it is only a heuristic indicator.
// Build: g++ -O2 -std=c++17 joinrank.cpp -o joinrank ; Usage: joinrank file r [prime]
#include <bits/stdc++.h>
using namespace std; typedef long long ll; ll MOD=1000000007LL;
ll pw(ll a,ll e){ll r=1;a%=MOD;if(a<0)a+=MOD;while(e){if(e&1)r=r*a%MOD;a=a*a%MOD;e>>=1;}return r;}
int main(int argc,char**argv){ if(argc>3)MOD=atoll(argv[3]);
 FILE*f=fopen(argv[1],"r"); int n1,n2,n3,K; if(fscanf(f,"%d %d %d %d",&n1,&n2,&n3,&K)!=4)return 1; bool wt=K<0; if(wt)K=-K;
 vector<array<ll,4>>ent; for(int t=0;t<K;t++){int i,j,k,v=1; if(fscanf(f,"%d %d %d",&i,&j,&k)!=3)return 1; if(wt&&fscanf(f,"%d",&v)!=1)return 1; ent.push_back({i,j,k,(ll)v});}
 int r=atoi(argv[2]); mt19937_64 rng(7); int P=r*(n1+n2+n3);
 vector<ll>x(P); for(auto&z:x)z=rng()%MOD; ll*A=x.data(),*B=A+r*n1,*C=B+r*n2;
 int m=r*r*r; vector<vector<ll>>J(m,vector<ll>(P,0));
 for(int a=0;a<r;a++)for(int b=0;b<r;b++)for(int c=0;c<r;c++){int row=(a*r+b)*r+c; for(auto&e:ent){ll v=(e[3]%MOD+MOD)%MOD;
   J[row][a*n1+e[0]]=(J[row][a*n1+e[0]]+v*B[b*n2+e[1]]%MOD*C[c*n3+e[2]])%MOD;
   J[row][r*n1+b*n2+e[1]]=(J[row][r*n1+b*n2+e[1]]+v*A[a*n1+e[0]]%MOD*C[c*n3+e[2]])%MOD;
   J[row][r*n1+r*n2+c*n3+e[2]]=(J[row][r*n1+r*n2+c*n3+e[2]]+v*A[a*n1+e[0]]%MOD*B[b*n2+e[1]])%MOD;}}
 int rk=0; for(int col=0;col<P&&rk<m;col++){int p=-1;for(int i=rk;i<m;i++)if(J[i][col]){p=i;break;} if(p<0)continue; swap(J[p],J[rk]);
   ll inv=pw(J[rk][col],MOD-2); for(int i=0;i<m;i++)if(i!=rk&&J[i][col]){ll fct=J[i][col]*inv%MOD; for(int j=col;j<P;j++)J[i][j]=((J[i][j]-fct*J[rk][j])%MOD+MOD)%MOD;} rk++;}
 printf("r=%d image_dim=%d ambient=%d unit_orbit_dim=%d\n",r,rk,m,3*r*r-2*r);}
