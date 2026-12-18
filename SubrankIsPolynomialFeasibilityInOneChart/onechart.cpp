// Sanity check of the one-chart subrank construction over F_p (enumeration only).
// Variables 1..m, coordinate 0 is the homogenising coordinate. Definitions on row 0:
//   const:  M[0][v] = M[0][0];   add: M[0][p] = M[0][k] + M[0][l] (k,l < p);  free: none.
// Product constraints: M[k][l] = M[0][p] with k != l, k,l >= 1, pairs distinct.
// Checks: (a) kernel dimension over F_p equals number of free parameters (field independence);
//         (b) rank of {z : z z^T in W} equals m+1 iff circuit solvable over F_p, else m.
#include <bits/stdc++.h>
using namespace std;
int P;
int md(long long a){a%=P; if(a<0)a+=P; return (int)a;}
int inv(int a){int r=1,e=P-2; long long b=a; while(e){if(e&1)r=md((long long)r*b); b=b*b%P; e>>=1;} return r;}
int rankmod(vector<vector<int>> A){
  int r=0, rows=A.size(); if(!rows) return 0; int cols=A[0].size();
  for(int c=0;c<cols&&r<rows;c++){int piv=-1; for(int i=r;i<rows;i++) if(A[i][c]){piv=i;break;}
    if(piv<0) continue; swap(A[r],A[piv]); int iv=inv(A[r][c]);
    for(int i=0;i<rows;i++) if(i!=r && A[i][c]){int f=md((long long)A[i][c]*iv); for(int j=c;j<cols;j++) A[i][j]=md(A[i][j]-(long long)f*A[r][j]);}
    r++;}
  return r;
}
int main(){
  mt19937 rng(12345); int primes[]={2,3,5,7}; long long mism=0, tests=0, dimmis=0, yes=0;
  for(int pi=0;pi<4;pi++){ P=primes[pi];
    int maxm = (P<=3)?7:(P==5?6:5);
    for(int it=0; it<400; it++){
      int m = 2 + rng()%(maxm-1); int n=m+1;
      vector<int> type(m+1), a1(m+1), a2(m+1); // type 0 free, 1 const, 2 add
      type[1]=1;
      for(int v=2; v<=m; v++){ int t=rng()%3; type[v]=t; if(t==2){a1[v]=1+rng()%(v-1); a2[v]=1+rng()%(v-1);} }
      int np = rng()%4; set<pair<int,int>> used; vector<array<int,3>> prod;
      for(int j=0;j<np;j++){ int k=1+rng()%m, l=1+rng()%m; if(k==l) continue; if(k>l) swap(k,l); if(used.count({k,l})) continue; used.insert({k,l}); prod.push_back({k,l,1+(int)(rng()%m)}); }
      // index of symmetric entries
      auto id=[&](int i,int j){ if(i>j) swap(i,j); return i*n - i*(i-1)/2 + (j-i); };
      int E = n*(n+1)/2; vector<vector<int>> C;
      auto addrow=[&](vector<pair<int,int>> terms){ vector<int> r(E,0); for(auto&t:terms) r[t.first]=md(r[t.first]+t.second); C.push_back(r); };
      int defs=0;
      for(int v=1; v<=m; v++){ if(type[v]==1){addrow({{id(0,v),1},{id(0,0),-1}}); defs++;} if(type[v]==2){addrow({{id(0,v),1},{id(0,a1[v]),-1},{id(0,a2[v]),-1}}); defs++;} }
      for(auto&pr:prod) addrow({{id(pr[0],pr[1]),1},{id(0,pr[2]),-1}});
      int nfree = E - defs - (int)prod.size();
      int kd = E - (C.empty()?0:rankmod(C));
      if(kd!=nfree) dimmis++;
      // enumerate z
      vector<vector<int>> good; long long tot=1; for(int i=0;i<n;i++) tot*=P;
      vector<int> z(n);
      for(long long code=0; code<tot; code++){ long long c=code; for(int i=0;i<n;i++){z[i]=c%P; c/=P;}
        bool ok=true;
        for(int v=1; v<=m && ok; v++){ if(type[v]==1 && md((long long)z[0]*z[v]-(long long)z[0]*z[0])) ok=false;
          if(type[v]==2 && md((long long)z[0]*z[v]-(long long)z[0]*z[a1[v]]-(long long)z[0]*z[a2[v]])) ok=false; }
        for(auto&pr:prod) if(ok && md((long long)z[pr[0]]*z[pr[1]]-(long long)z[0]*z[pr[2]])) ok=false;
        if(ok) good.push_back(z);
      }
      int rk = good.empty()?0:rankmod(good);
      // brute-force solvability of circuit with x = z/z0, z0 = 1
      bool solv=false; long long tm=1; for(int i=0;i<m;i++) tm*=P; vector<int> x(m+1);
      for(long long code=0; code<tm && !solv; code++){ long long c=code; for(int i=1;i<=m;i++){x[i]=c%P; c/=P;}
        bool ok=true; for(int v=1; v<=m&&ok; v++){ if(type[v]==1 && x[v]!=1) ok=false; if(type[v]==2 && x[v]!=md(x[a1[v]]+x[a2[v]])) ok=false; }
        for(auto&pr:prod) if(ok && md((long long)x[pr[0]]*x[pr[1]]-x[pr[2]])) ok=false; if(ok) solv=true; }
      tests++; if(solv) yes++;
      if(rk != (solv? n : n-1)) mism++;
    }
  }
  printf("tests %lld (solvable %lld): rank mismatches %lld, kernel-dimension mismatches %lld\n", tests, yes, mism, dimmis);
}
