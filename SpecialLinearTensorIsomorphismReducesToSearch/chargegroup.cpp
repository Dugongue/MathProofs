// Check Lemma 3: in (Z/N)^3 (exponents of (F_q^*)^3, N=q-1), Z = {(n1 s, n2 t, n3 u): s+t+u=0},
// psi(x,y,z) = (L/n1)x+(L/n2)y+(L/n3)z, L=lcm. Verify psi(Z)=0, psi onto, |ker psi|/|Z| = |ker phi| and all its primes divide n1 n2 n3.
#include <bits/stdc++.h>
using namespace std;
int main(){ int bad=0,cases=0;
 for(int N=1;N<=40;N++) for(int n1=1;n1<=6;n1++)for(int n2=1;n2<=6;n2++)for(int n3=1;n3<=6;n3++){
  int L=lcm(lcm(n1,n2),n3); set<array<int,3>> Z; int kerphi=0;
  for(int s=0;s<N;s++)for(int t=0;t<N;t++){int u=((-s-t)%N+N)%N; array<int,3> v={n1*s%N,n2*t%N,n3*u%N}; Z.insert(v); if(v[0]==0&&v[1]==0&&v[2]==0)kerphi++;}
  long kerpsi=0; set<int> img;
  for(int x=0;x<N;x++)for(int y=0;y<N;y++)for(int z=0;z<N;z++){int p=((long)(L/n1)*x+(long)(L/n2)*y+(long)(L/n3)*z)%N; img.insert(p); if(p==0)kerpsi++;}
  for(auto&v:Z){int p=((long)(L/n1)*v[0]+(long)(L/n2)*v[1]+(long)(L/n3)*v[2])%N; if(p)bad++;}
  if((int)img.size()!=N)bad++;
  long idx=kerpsi/(long)Z.size(); if(kerpsi%(long)Z.size()||idx!=kerphi)bad++;
  int r=idx,P=n1*n2*n3; for(int p=2;p<=r;p++)if(r%p==0){bool pr=true;for(int d=2;d*d<=p;d++)if(p%d==0)pr=false; if(pr&&P%p)bad++;}
  cases++; }
 printf("cases=%d failures=%d\n",cases,bad);}
