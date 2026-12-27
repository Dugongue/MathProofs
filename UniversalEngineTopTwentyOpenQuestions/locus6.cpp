// Sanity check for the r = 6 elliptic rank-one locus.
// E: y^2 = x^3 + a x + b over F_p, P = (x0,y0) in E(F_p), P != O.
// Omega(w) = [[w0, w1, w5],
//             [w1, w3, w2 + y0 w0 + x0 w5],
//             [w2, w4, w3 + x0 w1 + (x0^2+a) w0 + y0 w5]]
// Count projective w in P^5(F_p) with rank Omega(w) = 1 and compare with #E(F_p).
#include <bits/stdc++.h>
using namespace std;
typedef long long ll;
int main(){
  int tests[][3]={{7,1,1},{11,1,6},{13,2,5},{17,3,4},{19,1,3}};
  for(auto&t:tests){ ll p=t[0],a=t[1],b=t[2];
    if((4*a*a*a+27*b*b)%p==0) continue;
    ll ne=1; vector<pair<ll,ll>> pts; for(ll x=0;x<p;x++)for(ll y=0;y<p;y++) if((y*y-(x*x*x+a*x+b))%p==0){ne++; pts.push_back({x,y});}
    if(pts.empty()) continue;
    for(int pi=0;pi<(int)pts.size() && pi<2;pi++){ ll x0=pts[pi].first,y0=pts[pi].second;
      ll cnt=0; ll N=1; for(int i=0;i<6;i++) N*=p;
      for(ll c=1;c<N;c++){ ll w[6]; ll cc=c; for(int i=0;i<6;i++){w[i]=cc%p;cc/=p;}
        int lead=-1; for(int i=5;i>=0;i--) if(w[i]){lead=i;break;} if(w[lead]!=1) continue; // projective normalisation
        ll M[3][3]={{w[0],w[1],w[5]},{w[1],w[3],(w[2]+y0*w[0]+x0*w[5])%p},{w[2],w[4],(w[3]+x0*w[1]+(x0*x0+a)%p*w[0]+y0*w[5])%p}};
        bool r1=true; for(int i=0;i<3&&r1;i++)for(int j=i+1;j<3&&r1;j++)for(int k=0;k<3&&r1;k++)for(int l=k+1;l<3&&r1;l++) if(((M[i][k]*M[j][l]-M[i][l]*M[j][k])%p+p)%p) r1=false;
        if(r1) cnt++; }
      printf("p=%lld a=%lld b=%lld P=(%lld,%lld): rank-one points %lld, #E(F_p) %lld\n",p,a,b,x0,y0,cnt,ne);
    }
  }
}
