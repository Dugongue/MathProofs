// Certificate for Theorem 1(d): n = 2u, u odd, even threshold r0 = 2k, 1 <= k <= u-1.
// Claim: some prime power I | u (I >= 3) has S_I(k) = [x^{2k-1}] (1-x)^{I-1} (1-x^2)^{(2u-1-I)/2} != 0.
// Cases settled by hand (3|u, 5|u, u prime, criterion (M_p), criterion (M_4)) are counted;
// every remaining pair is certified by S_I(k) != 0 modulo the prime 1e9+7 (an integer that is
// nonzero modulo a prime is nonzero). Prints any pair for which no certificate is found.
#include <bits/stdc++.h>
using namespace std; typedef long long ll; const ll M=1000000007LL;
ll pw(ll b,ll e){ll r=1;b%=M;while(e){if(e&1)r=r*b%M;b=b*b%M;e>>=1;}return r;}
vector<ll> F,FI; ll C(long a,long b){if(b<0||b>a||a<0)return 0;return F[a]*FI[b]%M*FI[a-b]%M;}
bool lucasNZ(long a,long b,long p){ if(b<0||b>a) return false; while(a||b){ if(b%p>a%p) return false; a/=p;b/=p;} return true;}
int main(int argc,char**argv){ long U=atol(argv[1]); long N=2*U+10; F.assign(N+1,1);FI.assign(N+1,1);
 for(long i=1;i<=N;i++)F[i]=F[i-1]*i%M; FI[N]=pw(F[N],M-2); for(long i=N;i>0;i--)FI[i-1]=FI[i]*i%M;
 long long byHand=0, byMod=0, fails=0, total=0;
 for(long u=3;u<=U;u+=2){ vector<long> ps, pp; long t=u; for(long p=3;p*p<=t;p+=2) if(t%p==0){ps.push_back(p); long q=1; while(t%p==0){t/=p;q*=p;pp.push_back(q);}} if(t>1){ps.push_back(t);pp.push_back(t);}
  bool hand = (u%3==0)||(u%5==0)||(ps.size()==1&&pp.size()==1);
  for(long k=1;k<=u-1;k++){ total++; if(hand){byHand++;continue;} long e=2*k-1; bool ok=false;
   for(long p:ps){ long s=e%p,Q=e/p; if(s!=p-1&&lucasNZ(u/p-1,Q/2,p)){ok=true;break;} }
   if(!ok) for(long I:pp) if(I%4==3 && lucasNZ(u-2,k-1,2)){ok=true;break;}
   if(ok){byHand++;continue;}
   for(long I:pp){ long J=(2*u-1-I)/2; ll s=0; for(long i=1;i<=I-1&&i<=e;i+=2){ long j=(e-i)/2; ll term=C(I-1,i)*C(J,j)%M; if((i+j)&1) term=(M-term)%M; s=(s+term)%M; }
     if(s){ok=true;break;} }
   if(ok) byMod++; else {fails++; printf("NO CERTIFICATE u=%ld k=%ld\n",u,k);} } }
 printf("U=%ld pairs=%lld byHandCriteria=%lld byModularEvaluation=%lld uncertified=%lld\n",U,total,byHand,byMod,fails);}
