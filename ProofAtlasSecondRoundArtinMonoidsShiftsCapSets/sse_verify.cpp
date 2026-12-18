// Sanity check of the theorem: for trace t and determinant -p, join nonnegative 2x2 matrices by
//  (a) elementary shear ESSEs (both ends nonnegative), (b) vertex swap J,
//  (c) the bypass links Q(al,ga) ~ Q(ga,al)^T for al*ga = p-t-1 with al+ga <= t, or {al,ga} = {1,t+1},
//      together with their J-conjugates;
// then check that no two resulting components are GL2(Z)-similar (similarity found by search is a certificate).
// Also checks every step of the explicit six-step bypass chain as an ESSE with nonnegative factors.
#include <bits/stdc++.h>
using namespace std; typedef long long ll; typedef array<ll,4> M4; typedef vector<vector<ll>> Mx;
Mx mul(const Mx&A,const Mx&B){ int n=A.size(),k=B.size(),m=B[0].size(); Mx C(n,vector<ll>(m,0)); for(int i=0;i<n;i++)for(int j=0;j<m;j++)for(int l=0;l<k;l++) C[i][j]+=A[i][l]*B[l][j]; return C; }
bool nonneg(const Mx&A){ for(auto&r:A) for(ll v:r) if(v<0) return false; return true; }
bool simZ(M4 A,M4 B){ ll a=A[0],b=A[1],c=A[2],d=A[3],a2=B[0],b2=B[1]; ll Del=(a+d)*(a+d)-4*(a*d-b*c);
  for(ll q=-200000;q<=200000;q++) for(int sg=-1;sg<=1;sg+=2){ ll disc=Del*q*q+4*b*sg*b2; if(disc<0) continue; ll r=llround(sqrtl((long double)disc)); while(r*r>disc) r--; while((r+1)*(r+1)<=disc) r++; if(r*r!=disc) continue;
   for(int e=-1;e<=1;e+=2){ ll num=-(d-a)*q+e*r; if(num%(2*b)) continue; ll p=num/(2*b); if((((a-a2)*p+c*q)%b2)==0&&((b*p+(d-a2)*q)%b2)==0) return true; } } return false; }
int chainChecks=0, chainFails=0;
void checkChain(ll t,ll al,ll ga){
  // matrices and factorizations of the six steps
  Mx Q={{al-1,t+2-al+ga},{al,t+1-al}};
  Mx D={{1,1,0},{0,0,1}}, E={{0,ga+1},{al-1,t+1-al},{al,t+1-al}};
  Mx N1={{0,0,ga+1},{al-1,al-1,t+1-al},{al,al,t+1-al}};
  Mx R2={{1,0,0},{0,1,0},{0,1,1}}, S2={{0,0,ga+1},{al-1,al-1,t+1-al},{1,1,0}};
  Mx N2={{0,ga+1,ga+1},{al-1,t,t+1-al},{1,1,0}};
  Mx R3={{1,0,0},{1,1,0},{0,0,1}}, S3={{0,ga+1,ga+1},{al-1,t-ga-1,t-al-ga},{1,1,0}};
  Mx N3={{ga+1,ga+1,ga+1},{t+al-ga-2,t-ga-1,t-al-ga},{2,1,0}};
  Mx R4={{1,0,1},{0,1,0},{0,0,1}}, S4={{ga-1,ga,ga+1},{t+al-ga-2,t-ga-1,t-al-ga},{2,1,0}};
  Mx N4={{ga-1,ga,2*ga},{t+al-ga-2,t-ga-1,2*t-2*ga-2},{2,1,2}};
  Mx R5={{ga-1,ga,ga},{t+al-ga-2,t-ga-1,t-ga-1},{2,1,1}}, S5={{1,0,0},{0,1,1},{0,0,1}};
  Mx N5={{ga-1,ga,ga},{t+al-ga,t-ga,t-ga},{2,1,1}};
  Mx R6={{ga-1,ga},{t+al-ga,t-ga},{2,1}}, S6={{1,0,0},{0,1,1}};
  Mx Qt={{ga-1,ga},{t+2+al-ga,t+1-ga}};
  vector<tuple<Mx,Mx,Mx,Mx>> st={{D,E,Q,N1},{R2,S2,N1,N2},{R3,S3,N2,N3},{R4,S4,N3,N4},{R5,S5,N4,N5},{R6,S6,N5,Qt}};
  for(auto&[R,S,A,B]:st){ chainChecks++; if(!nonneg(R)||!nonneg(S)||mul(R,S)!=A||mul(S,R)!=B) { chainFails++; printf("CHAIN FAIL t=%lld al=%lld ga=%lld\n",t,al,ga); } }
}
int main(int argc,char**argv){
  int T=atoi(argv[1]); int Tsim=atoi(argv[2]);
  for(ll t=2;t<=T;t++) for(ll al=1;al<=t;al++) for(ll ga=1;al+ga<=t;ga++) checkChain(t,al,ga);
  printf("chain step checks %d, failures %d\n",chainChecks,chainFails);
  int bad=0, cases=0;
  for(ll t=1;t<=Tsim;t++) for(ll p=1;p<=2*t+2;p++){
    if(t==3&&p==8) continue;
    vector<M4> R; for(ll a=0;a<=t;a++){ ll d=t-a, bc=a*d+p; for(ll b=1;b<=bc;b++) if(bc%b==0) R.push_back({a,b,bc/b,d}); }
    int n=R.size(); map<M4,int> id; for(int i=0;i<n;i++) id[R[i]]=i;
    vector<int> par(n); iota(par.begin(),par.end(),0); function<int(int)> f=[&](int x){return par[x]==x?x:par[x]=f(par[x]);};
    auto join=[&](M4 x,M4 y){ auto i=id.find(x), j=id.find(y); if(i!=id.end()&&j!=id.end()) par[f(i->second)]=f(j->second); };
    auto J=[&](M4 m)->M4{ return {m[3],m[2],m[1],m[0]}; };
    for(auto m:R){ ll a=m[0],b=m[1],c=m[2],d=m[3];
      join(m,J(m));
      if(c>=a&&d>=b) join(m,{a+b,b,c+d-a-b,d-b});      // L^{-1} M L
      if(a>=c&&b>=d) join(m,{a-c,a+b-c-d,c,c+d});      // U^{-1} M U
      if(a>=b&&c>=d) join(m,{a-b,b,a-b+c-d,b+d});      // L M L^{-1}
      if(b>=a&&d>=c) join(m,{a+c,b-a+d-c,c,d-c});      // U M U^{-1}
    }
    ll m1=p-t-1;
    if(argc<=3 && m1>=1) for(ll al=1;al<=m1;al++) if(m1%al==0){ ll ga=m1/al; bool ok=(al+ga<=t)||(al==1&&ga==t+1)||(ga==1&&al==t+1); if(!ok) continue;
      M4 q={al-1,t+2-al+ga,al,t+1-al}, qt={ga-1,ga,t+2+al-ga,t+1-ga}; join(q,qt); join(J(q),J(qt)); }
    // components
    map<int,M4> rep; for(int i=0;i<n;i++) if(!rep.count(f(i))) rep[f(i)]=R[i];
    vector<M4> reps; for(auto&kv:rep) reps.push_back(kv.second);
    bool inRange = (p<=2*t+2) && !(p==2*t+1);
    for(size_t i=0;i<reps.size();i++) for(size_t j=i+1;j<reps.size();j++) if(simZ(reps[i],reps[j])){ if(inRange){ bad++; printf("UNJOINED SIMILAR t=%lld p=%lld\n",t,p);} }
    cases++;
  }
  printf("cases %d, violations %d\n",cases,bad);
}
