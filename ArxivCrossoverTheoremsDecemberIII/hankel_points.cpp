// Sanity check (enumeration only): for a d-dimensional commutative unital algebra A over F_p,
// the projective points of P(W_A) lying on the Segre variety of rank-one d x d matrices,
// where W_A = { (a,b) -> phi(ab) : phi in A^* }, should be exactly the F_p-algebra
// homomorphisms A -> F_p.  Also counts F_p-points of the tangent-space condition is not attempted.
// Build: g++ -O2 -std=c++17 hankel_points.cpp -o hankel_points
#include <cstdio>
#include <vector>
#include <functional>
using namespace std;
static int P = 7;
int md(long long x){ x%=P; if(x<0) x+=P; return (int)x; }

struct Alg { int d; vector<vector<vector<int>>> c; const char* name; }; // e_i e_j = sum_k c[i][j][k] e_k, e_0 = 1

// rank <= 1 test for d x d matrix over F_p
bool rankLE1(const vector<vector<int>>& M){
  int d=M.size();
  for(int i=0;i<d;i++)for(int j=i+1;j<d;j++)for(int k=0;k<d;k++)for(int l=k+1;l<d;l++)
    if(md((long long)M[i][k]*M[j][l]-(long long)M[i][l]*M[j][k])!=0) return false;
  return true;
}

int main(){
  vector<Alg> algs;
  auto mk=[&](int d,const char* nm){ Alg a; a.d=d; a.name=nm; a.c.assign(d,vector<vector<int>>(d,vector<int>(d,0)));
    for(int i=0;i<d;i++){ a.c[0][i][i]=1; a.c[i][0][i]=1; } return a; };
  { Alg a=mk(3,"F[x,y]/(x,y)^2"); algs.push_back(a); }
  { Alg a=mk(3,"F[x]/(x^3)"); a.c[1][1][2]=1; algs.push_back(a); }
  { Alg a=mk(3,"F[x]/(x^2(x-1)): basis 1,x,x^2 with x^3=x^2"); a.c[1][1][2]=1; a.c[1][2][2]=1; a.c[2][1][2]=1; a.c[2][2][2]=1; algs.push_back(a); }
  { Alg a=mk(4,"F[x,y,z]/(x,y,z)^2"); algs.push_back(a); }
  { Alg a=mk(4,"F[x,y]/(xy,x^2-y^2) (Gorenstein)"); a.c[1][1][3]=1; a.c[2][2][3]=1; algs.push_back(a); }
  for(auto& A: algs){
    int d=A.d; long long total=1; for(int i=0;i<d;i++) total*=P;
    int segrePts=0;
    // enumerate phi in A^* up to scaling (first nonzero coordinate = 1)
    vector<int> phi(d);
    for(long long code=1; code<total; code++){
      long long t=code; for(int i=0;i<d;i++){ phi[i]=t%P; t/=P; }
      int f=0; while(phi[f]==0) f++; if(phi[f]!=1) continue;
      vector<vector<int>> M(d,vector<int>(d,0));
      for(int i=0;i<d;i++)for(int j=0;j<d;j++){ long long s=0; for(int k=0;k<d;k++) s+= (long long)A.c[i][j][k]*phi[k]; M[i][j]=md(s);}
      if(rankLE1(M)) segrePts++;
    }
    // count algebra homs: lambda with lambda(1)=1 multiplicative
    int homs=0; long long tot2=1; for(int i=1;i<d;i++) tot2*=P;
    for(long long code=0; code<tot2; code++){
      vector<int> l(d); l[0]=1; long long t=code; for(int i=1;i<d;i++){ l[i]=t%P; t/=P; }
      bool ok=true;
      for(int i=0;i<d&&ok;i++)for(int j=0;j<d&&ok;j++){ long long s=0; for(int k=0;k<d;k++) s+=(long long)A.c[i][j][k]*l[k]; if(md(s)!=md((long long)l[i]*l[j])) ok=false; }
      if(ok) homs++;
    }
    printf("p=%d  %-55s  Segre points in P(W_A): %d   algebra homs A->F_p: %d\n",P,A.name,segrePts,homs);
  }
  return 0;
}
