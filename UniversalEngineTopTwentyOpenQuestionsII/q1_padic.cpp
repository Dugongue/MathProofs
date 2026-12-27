// Sanity checks for the mod p^2 analysis of U_c(t,M) = T_c(t;M)/t, c = (p-1)/2 even.
// Recurrence: lambda_i = M - i(i-1); U_0=0, V_1=1;
//   i odd : U_{i+1} = 2 V_i - lambda_i U_{i-1}
//   i even: V_{i+1} = 2 t^2 U_i - lambda_i V_{i-1}
// mode "coef P": for primes p = 1 mod 4 up to P print alpha_p = U_c(0,0)/(2(c-1)!) mod p (= O_p),
//   beta_p = d/dM U_c(0,M)|_0 /(2(c-1)!) mod p, and compare beta_p with closed-form candidates.
// mode "lift p umax": for u = p*u' (u' odd <= umax) and all k = p*j <= u-1, check
//   U_c(t,M) == U_c(0,0) + M * dU/dM(0,0) (mod p^2).
#include <bits/stdc++.h>
using namespace std; typedef long long ll; typedef __int128 L;
ll md(L a, ll m){ a%=m; if(a<0)a+=m; return (ll)a; }
ll pw(ll a, ll e, ll m){ ll r=1%m; a=md(a,m); while(e){ if(e&1) r=md((L)r*a,m); a=md((L)a*a,m); e>>=1;} return r; }
ll inv(ll a, ll p){ return pw(a,p-2,p); } // p prime
int main(int argc,char**argv){
  string mode=argv[1];
  if(mode=="coef"){
    ll P=atoll(argv[2]); int shown=0; ll zeroBeta=0,cnt=0, matchA=0, matchB=0;
    for(ll p=5;p<=P;p+=4){ bool pr=true; for(ll d=2;d*d<=p;d++) if(p%d==0){pr=false;break;} if(!pr) continue;
      ll c=(p-1)/2; cnt++;
      // polynomials in M of degree <=1 mod p: (x0,x1)
      vector<ll> U0(c+2,0),U1(c+2,0),V0(c+2,0),V1(c+2,0);
      V0[1]=1;
      for(ll i=1;i<c;i++){ ll li0=md(-(L)i*(i-1),p); // lambda = M + li0
        if(i%2==1){ U0[i+1]=md(2*V0[i]-(L)li0*U0[i-1],p); U1[i+1]=md(2*V1[i]-(L)li0*U1[i-1]-U0[i-1],p); }
        else { V0[i+1]=md(-(L)li0*V0[i-1],p); V1[i+1]=md(-(L)li0*V1[i-1]-V0[i-1],p); } }
      ll f=1; for(ll i=1;i<=c-1;i++) f=md((L)f*i,p); ll n2=inv(md(2*f,p),p);
      ll alpha=md((L)U0[c]*n2,p), beta=md((L)U1[c]*n2,p);
      // candidates: H2odd = sum_{j odd < c} 1/j^2 ; q_p ; E-type sums
      ll q=md((pw(2,p-1,p*p)-1+(L)p*p)/p, p); // (2^{p-1}-1)/p mod p
      ll Oodd=0; for(ll j=1;j<c;j+=2) Oodd=md(Oodd+inv(j,p),p);
      if(Oodd==alpha) matchA++;
      if(beta==0) zeroBeta++;
      if(shown<12){ printf("p=%lld alpha=%lld (O_p=%lld) beta=%lld q=%lld beta/alpha^2=%lld beta*?\n",p,alpha,Oodd,beta,q, alpha? md((L)beta*inv(md((L)alpha*alpha,p),p),p):-1); shown++; }
    }
    printf("primes=%lld alpha==O_p:%lld beta==0:%lld\n",cnt,matchA,zeroBeta);
  } else if(mode=="lift"){
    ll p=atoll(argv[2]), umax=atoll(argv[3]); ll m2=p*p, c=(p-1)/2; ll checks=0,bad=0, zeros=0;
    // a0 = U_c(0,0) mod p^2, a1 = dU/dM(0,0) mod p
    vector<ll> U0(c+2,0),U1(c+2,0),V0(c+2,0),V1(c+2,0); V0[1]=1;
    for(ll i=1;i<c;i++){ ll li0=md(-(L)i*(i-1),m2);
      if(i%2==1){ U0[i+1]=md(2*V0[i]-(L)li0*U0[i-1],m2); U1[i+1]=md(2*V1[i]-(L)li0*U1[i-1]-U0[i-1],m2); }
      else { V0[i+1]=md(-(L)li0*V0[i-1],m2); V1[i+1]=md(-(L)li0*V1[i-1]-V0[i-1],m2); } }
    printf("p=%lld U_c(0,0) mod p^2 = %lld (=%lld*p + %lld), dU/dM mod p = %lld\n",p,U0[c],U0[c]/p,U0[c]%p,U1[c]%p);
    for(ll up=1;up<=umax;up+=2){ ll u=p*up; ll M=md((L)u*(u-1),m2);
      for(ll k=p;k<=u-1;k+=p){ ll t=md(u-2*k,m2); ll t2=md((L)t*t,m2);
        vector<ll> U(c+2,0),V(c+2,0); V[1]=1;
        for(ll i=1;i<c;i++){ ll li=md(M-(L)i*(i-1),m2);
          if(i%2==1) U[i+1]=md(2*V[i]-(L)li*U[i-1],m2); else V[i+1]=md(2*(L)t2%m2*U[i]-(L)li*V[i-1],m2); }
        ll pred=md(U0[c]+(L)M*U1[c],m2); checks++; if(pred!=U[c]) bad++; if(U[c]==0) zeros++; } }
    printf("checks=%lld mismatches=%lld zero-mod-p^2=%lld\n",checks,bad,zeros);
  }
}
