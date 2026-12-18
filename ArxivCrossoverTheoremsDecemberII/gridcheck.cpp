// Sanity check (not a proof) for the filler/coded-pair construction, N=1, M=2.
// Points: fillers j/3^c(m) in [m,m+1), m>=U0; coded pairs (m_k+1/4, m_k+e_k+3/4).
// Checks: no pair x<y with x>e, |y-x-e-1/2| < y^-M except intended pairs;
// reports min over non-intended pairs of |y-x-e-1/2| * 4*3^c(m) (should be >=1).
#include <bits/stdc++.h>
using namespace std;
typedef long long ll;
int N=1, M=2; int U0=40, MMAX=70;
int cexp(int m){ double t=log(3.0*pow(m+1.0,N))/log(3.0); return (int)ceil(t-1e-12);} 
int main(){
  // exact arithmetic: represent value as numerator over D=4*3^C with C=cexp(MMAX)
  int C=cexp(MMAX); ll D=4; for(int i=0;i<C;i++) D*=3;
  vector<pair<ll,int>> pts; // value*D, tag (0 filler,1 coded x,2 coded y, pair id in high bits)
  for(int m=U0;m<MMAX;m++){ int c=cexp(m); ll step=D/4; for(int i=0;i<c;i++) step/=3; // D/(4*3^c)*4 = D/3^c
    ll stp=D; for(int i=0;i<c;i++) stp/=3; for(ll v=(ll)m*D; v<(ll)(m+1)*D; v+=stp) pts.push_back({v,0}); }
  // coded pairs: e=3 at m=44, e=7 at m=4*(44+3+1)=192>MMAX -> only one in range; add e=2 at m=U0 too? keep separation
  vector<array<ll,3>> coded={{44,3,1}};
  for(auto&k:coded){ ll m=k[0],e=k[1]; pts.push_back({m*D+D/4,(int)(1+10*k[2])}); pts.push_back({(m+e)*D+3*D/4,(int)(2+10*k[2])}); }
  sort(pts.begin(),pts.end());
  ll minRatioNum=LLONG_MAX; int hits=0, intended=0; size_t n=pts.size();
  for(size_t j=0;j<n;j++){ ll y=pts[j].first; double yr=(double)y/D; int m=(int)floor(yr); int c=cexp(m); ll unit=D; for(int i=0;i<c;i++) unit/=3; unit/=4; // = D/(4*3^c)
    for(ll e=0;e<(ll)yr;e++){ ll target=y-e*D-D/2; // x near target
      auto it=lower_bound(pts.begin(),pts.end(),make_pair(target-unit*4,INT_MIN));
      for(;it!=pts.end() && it->first<=target+unit*4;++it){ ll x=it->first; if(x>=y) break; if((double)x/D<=e) continue;
        ll d=llabs(y-x-e*D-D/2); bool intend=(pts[j].second%10==2 && it->second%10==1 && pts[j].second/10==it->second/10);
        if(intend){ if(d==0) intended++; continue; }
        if(d< unit){ hits++; }
        ll r=d/unit; if(r<minRatioNum) minRatioNum=r; }
    } }
  printf("points=%zu intended_exact=%d spurious_below_bound=%d min_ratio=%lld\n",n,intended,hits,minRatioNum);
  // check window inequality margin: (m+1)^-N/36 > m^-(N+1) + 2 e^{1/2-m/2}
  for(int m=1;m<200;m++){ if(pow(m+1.0,-N)/36 > pow(m,-(N+1.0))+2*exp(0.5-m/2.0)){ printf("margin holds from m=%d (N=%d)\n",m,N); break; } }
}
