// Sanity check for the projective norm graph with t = 3 over F_q, q = 3 or 5:
// vertex set F_{q^2} x F_q^* (t = 3); (A,a)~(B,b) iff N(A+B) = ab,
// N(X) = X^{1+q}. Checks: every row has d = q^2-1 ones; any 3 distinct rows have <= 2 common columns;
// and reports the maximum number of common columns of 2 rows.
// Usage: normgraph_check q   (q = 3, 5 or 7; F_{q^2} = F_q[x]/(x^2 - g) with g a non-square)
#include <bits/stdc++.h>
using namespace std;
int q, g;
struct E { int a, b; }; // a + b x
E add(E u, E v){ return {(u.a+v.a)%q, (u.b+v.b)%q}; }
E mul(E u, E v){ return {(u.a*v.a + g*u.b%q*v.b)%q, (u.a*v.b + u.b*v.a)%q}; }
int main(int argc, char** argv){
  q = atoi(argv[1]); // find non-square g
  for(int c=2;c<q;c++){ bool sq=false; for(int y=0;y<q;y++) if(y*y%q==c) sq=true; if(!sq){g=c;break;} }
  int Q=q*q; vector<E> el; for(int a=0;a<q;a++) for(int b=0;b<q;b++) el.push_back({a,b});
  auto id=[&](E e){ return e.a*q+e.b; };
  vector<int> nrm(Q); for(int i=0;i<Q;i++){ E r={1,0}; for(int k=0;k<1+q;k++) r=mul(r,el[i]); if(r.b!=0){printf("norm not in F_q\n");return 1;} nrm[i]=r.a; }
  int N=Q*(q-1); vector<vector<char>> Z(N, vector<char>(N,0));
  for(int u=0;u<N;u++) for(int v=0;v<N;v++){ int A=u/(q-1), a=u%(q-1)+1, B=v/(q-1), b=v%(q-1)+1;
    int S=id(add(el[A],el[B])); Z[u][v] = (nrm[S]==a*b%q && S!=0) ? 1 : 0; }
  int dmin=N,dmax=0; for(int u=0;u<N;u++){ int d=0; for(int v=0;v<N;v++) d+=Z[u][v]; dmin=min(dmin,d); dmax=max(dmax,d);}
  int max2=0, max3=0;
  for(int i=0;i<N;i++) for(int j=i+1;j<N;j++){ vector<int> L; for(int v=0;v<N;v++) if(Z[i][v]&&Z[j][v]) L.push_back(v);
    max2=max(max2,(int)L.size());
    for(int l=j+1;l<N;l++){ int c=0; for(int v:L) c+=Z[l][v]; max3=max(max3,c);} }
  printf("q=%d t=3: N=%d, row degrees in [%d,%d] (expected %d), max common of 2 rows=%d, max common of 3 rows=%d (bound (t-1)! = 2)\n",q,N,dmin,dmax,Q-1,max2,max3);
}
