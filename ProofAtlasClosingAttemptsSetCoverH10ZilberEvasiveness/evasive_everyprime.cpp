// Enumeration only: for odd u <= U, every prime p | u and 1 <= k <= u-1, test S_p(k) != 0 (mod 1e9+7 and mod 998244353).
// Also for u = p^a tests v_p(S_p(k)) == v_p(k) (p = 3 mod 4) or 2 v_p(k) (p = 1 mod 4) for p^a <= 3000 using exact arithmetic mod p^E.
#include <bits/stdc++.h>
using namespace std; typedef long long ll;
ll pw(ll b,ll e,ll M){ll r=1;b%=M;while(e){if(e&1)r=r*b%M;b=b*b%M;e>>=1;}return r;}
int main(int argc,char**argv){ ll U=atoll(argv[1]); const ll M1=1000000007LL, M2=998244353LL; ll N=2*U+10; vector<ll> F1(N+1),I1(N+1),F2(N+1),I2(N+1); F1[0]=F2[0]=1; for(ll i=1;i<=N;i++){F1[i]=F1[i-1]*i%M1;F2[i]=F2[i-1]*i%M2;} I1[N]=pw(F1[N],M1-2,M1); I2[N]=pw(F2[N],M2-2,M2); for(ll i=N;i>0;i--){I1[i-1]=I1[i]*i%M1; I2[i-1]=I2[i]*i%M2;}
 auto C1=[&](ll a,ll b){ if(b<0||b>a) return 0LL; return F1[a]*I1[b]%M1*I1[a-b]%M1;}; auto C2=[&](ll a,ll b){ if(b<0||b>a) return 0LL; return F2[a]*I2[b]%M2*I2[a-b]%M2;};
 ll zeros=0, tests=0;
 for(ll u=3;u<=U;u+=2){ ll t=u; vector<ll> ps; for(ll p=3;p*p<=t;p+=2) if(t%p==0){ps.push_back(p); while(t%p==0)t/=p;} if(t>1) ps.push_back(t);
  for(ll p:ps){ ll c=(p-1)/2, J=u-1-c; for(ll k=1;k<=u-1;k++){ ll e=2*k-1, s1=0,s2=0; for(ll i=1;i<=2*c&&i<=e;i+=2){ ll j=(e-i)/2; ll a=C1(2*c,i)*C1(J,j)%M1, b=C2(2*c,i)*C2(J,j)%M2; if((i+j)&1){a=(M1-a)%M1;b=(M2-b)%M2;} s1=(s1+a)%M1; s2=(s2+b)%M2; } tests++; if(!s1&&!s2){zeros++; printf("possible zero u=%lld p=%lld k=%lld\n",u,p,k);} } } }
 printf("U=%lld tests=%lld zeros=%lld\n",U,tests,zeros);
 ll bad=0,cnt=0; for(ll p=3;p<=3000;p+=2){ bool pr=true; for(ll d=3;d*d<=p;d+=2) if(p%d==0)pr=false; if(!pr) continue; for(ll u=p*p;u<=3000;u*=p){ ll m=1;int E=0; while(m*p<3000000000LL){m*=p;E++;} ll c=(p-1)/2,J=u-1-c,D=2*u; vector<ll> a(D+1,0); a[0]=1; for(ll i=0;i<p-1;i++) for(ll d=D;d>=1;d--) a[d]=((a[d]-a[d-1])%m+m)%m; for(ll i=0;i<J;i++) for(ll d=D;d>=2;d--) a[d]=((a[d]-a[d-2])%m+m)%m;
   for(ll k=1;k<=u-1;k++){ ll s=a[2*k-1]; int v=0; while(v<E&&s%p==0){s/=p;v++;} int vk=0; ll kk=k; while(kk%p==0){kk/=p;vk++;} int pred=(p%4==3)?vk:2*vk; cnt++; if(v!=pred){bad++; if(bad<10) printf("vp mismatch p=%lld u=%lld k=%lld v=%d pred=%d\n",p,u,k,v,pred);} } } }
 printf("prime-power valuation tests=%lld mismatches=%lld\n",cnt,bad); }
