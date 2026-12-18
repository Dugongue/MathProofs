// Sanity check of the two-line encodings (exact rational arithmetic).
// For M = J_{+1} = [[1,1],[0,1]] and M = J_{-1} = [[-1,1],[0,-1]], targets
// T = {x1 in {c_0..c_{m-1}}} (plus y>0 for J_{-1}), and a source point x built
// from (u,v) in Q x Q_{>0}, count n in [0,N) with M^n x in T by iterating the
// matrix, and compare with the predicted rule: m hits iff u in N and v in Z_{>0}.
#include <cstdio>
#include <cstdlib>
#include <numeric>
typedef long long ll;
struct Q{ll p,q;};
Q mk(ll p,ll q){ if(q<0){p=-p;q=-q;} ll g=std::gcd(p<0?-p:p,q); if(g==0) g=1; return {p/g,q/g}; }
Q add(Q a,Q b){return mk(a.p*b.q+b.p*a.q,a.q*b.q);} Q neg(Q a){return {-a.p,a.q};}
Q mul(Q a,Q b){return mk(a.p*b.p,a.q*b.q);} bool eq(Q a,Q b){return a.p==b.p&&a.q==b.q;}
int main(){
  srand(12345); long bad=0,tot=0,pos=0;
  for(int it=0;it<200000;it++){
    int sign = (it&1)?-1:1; int m=2+rand()%3;
    // u in Q, v in Q_{>0}; bias toward integers
    ll uq=1+rand()%3, vq=1+rand()%3; Q u=mk(rand()%13-4,uq), v=mk(1+rand()%5,vq);
    Q x1,x2;
    if(sign==1){ // b = 1/v, a = -u/v ; x=(a,b); targets x1 = j, j=0..m-1
      Q b=mk(v.q,v.p); x1=mul(neg(u),b); x2=b; }
    else { // b = 2 x2 = 1/v, a = x1 = u/v ; targets y>0, x1 = -(j-1)
      Q b=mk(v.q,v.p); x1=mul(u,b); x2=mul(b,mk(1,2)); }
    int hits=0; Q y1=x1,y2=x2; int N=200;
    for(int n=0;n<N;n++){
      bool in=false;
      for(int j=0;j<m;j++){ Q c = (sign==1)? mk(j,1) : mk(-j,1);
        if(eq(y1,c) && (sign==1 || y2.p>0)) in=true; }
      if(in) hits++;
      // apply M
      Q z1 = (sign==1)? add(y1,y2) : add(neg(y1),y2); Q z2 = (sign==1)? y2 : neg(y2); y1=z1; y2=z2;
      if(llabs(y1.p)>(1LL<<40)||y1.q>(1LL<<20)) break;
    }
    bool pred = (u.q==1 && u.p>=0 && v.q==1 && v.p>=1);
    // only trust when all predicted hit times are < N
    if(pred && u.p+(m-1)*v.p>=N) continue;
    tot++; if(pred) pos++;
    if((hits>=m)!=pred) { bad++; if(bad<5) printf("mismatch sign=%d m=%d u=%lld/%lld v=%lld/%lld hits=%d\n",sign,m,u.p,u.q,v.p,v.q,hits);} 
  }
  printf("checked %ld cases (%ld predicted positive), mismatches %ld\n",tot,pos,bad);
}
