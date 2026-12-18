// Sanity check: #Z(T_{G''})(F_q) = q^{2m-n} * sum_A (q-1)^{|A|} prod_e M(s_u,s_v),
// M = [[1,q],[q,2q-1]] (index 0 = in A), for random multigraphs with loops, q = 2,3.
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <cmath>
using namespace std;
typedef long long ll;
int main(){
  srand(12345); int bad=0, tot=0;
  for(int q=2;q<=3;q++) for(int it=0;it<150;it++){
    int n=1+rand()%4, m=1+rand()%(q==2?4:3);
    vector<int> U(m),V(m); for(int e=0;e<m;e++){U[e]=rand()%n;V[e]=rand()%n;} // oriented u->v, loops allowed
    // G'': path U[e]-a_e-b_e-V[e]. Colours: old vertices D, a in V-class (mode1), b in H-class (mode2).
    // mode1 vars: x_a[e], x_pi_bv[e]; mode2 vars: y_b[e], y_pi_ua[e].
    // equations: x_a y_b = 0 (each e); for each old w: sum_{e: U[e]=w} x_a[e] y_pi_ua[e] + sum_{e: V[e]=w} x_pi[e] y_b[e] = 0.
    int nv=4*m; ll total=1; for(int i=0;i<nv;i++) total*=q;
    ll cnt=0; vector<int> v(nv);
    for(ll c=0;c<total;c++){ ll t=c; for(int i=0;i<nv;i++){v[i]=t%q;t/=q;}
      // v[e]=x_a, v[m+e]=x_pi, v[2m+e]=y_b, v[3m+e]=y_pi
      bool ok=true;
      for(int e=0;e<m&&ok;e++) if((v[e]*v[2*m+e])%q) ok=false;
      for(int w=0;w<n&&ok;w++){ int s=0; for(int e=0;e<m;e++){ if(U[e]==w) s+=v[e]*v[3*m+e]; if(V[e]==w) s+=v[m+e]*v[2*m+e]; } if(s%q) ok=false; }
      if(ok) cnt++; }
    // formula
    double sum=0; for(int A=0;A<(1<<n);A++){ double w=pow(q-1,__builtin_popcount(A));
      for(int e=0;e<m;e++){ int iu=(A>>U[e])&1, iv=(A>>V[e])&1; w*= (iu&&iv)?1:((iu||iv)?q:(2*q-1)); } sum+=w; }
    double pred=sum*pow(q,2*m-n); tot++;
    if(fabs(pred-(double)cnt)>1e-6){bad++; printf("MISMATCH q=%d n=%d m=%d brute=%lld formula=%.1f\n",q,n,m,cnt,pred);}
  }
  printf("checked %d instances, %d mismatches\n",tot,bad);
}
