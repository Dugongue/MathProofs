// Krawtchouk nonvanishing via the three-term recurrence in c.
// T_0 = 0, T_1 = 1, T_{i+1} = 2t T_i - (M - i(i-1)) T_{i-1}, M = u(u-1).
// Theorem (hand proof in EvasivenessSensitivityAndBoundedVCLogRank.md): S_I(k) = 0  iff  T_c(t) = 0, where c = (I-1)/2, t = u - 2k.
// Mode "check": verify this equivalence by direct evaluation for all odd u <= U, all odd I <= u, all k (mod two primes).
// Mode "good": for primes p <= P decide whether p is GOOD: Q(t) := T_c(t; M=0) mod p, c = (p-1)/2, has no zero
//   tau in F_p, except that tau = 0 is allowed when c is even and (T_c/t)(0; M=0) != 0 mod p.
//   (For c odd, T_c is even in t, and tau = 0 is a zero iff T_c(0;0) = 0 mod p.)
// Build: g++ -O2 -std=c++17 kraw_good.cpp -o kraw_good
#include <bits/stdc++.h>
using namespace std;
typedef long long ll; typedef unsigned long long ull;
ll pw(ll a,ll e,ll mod){ll r=1;a%=mod;if(a<0)a+=mod;while(e){if(e&1)r=(__int128)r*a%mod;a=(__int128)a*a%mod;e>>=1;}return r;}
// S_I(k) mod q directly: [x^{2k-1}] (1-x)^{I-1} (1-x^2)^J, J=(2u-1-I)/2
ll Sdirect(ll u,ll I,ll k,ll q, vector<ll>& fact, vector<ll>& inv){
    auto C=[&](ll a,ll b)->ll{ if(b<0||b>a) return 0; return fact[a]*inv[b]%q*inv[a-b]%q; };
    ll J=(2*u-1-I)/2, e=2*k-1, s=0;
    for(ll i=1;i<=I-1;i+=2){ ll r=(e-i); if(r<0) break; if(r%2) continue; r/=2; if(r>J) continue;
        ll term=C(I-1,i)*C(J,r)%q; if((i+r)%2) term=(q-term)%q; s=(s+term)%q; }
    return s;
}
ll Tc(ll c, ll t, ll M, ll q){ ll a=0,b=1; // T_0, T_1
    for(ll i=1;i<c;i++){ ll nb=((2*t%q+q)%q*b%q - ((M-i*(i-1))%q+q)%q*a%q + q)%q; a=b; b=nb; } return c==0?0:b; }
int main(int argc,char**argv){
    string mode=argv[1];
    if(mode=="check"){
        ll U=atoll(argv[2]); ll qs[2]={1000000007LL,998244353LL}; long long cmp=0,bad=0,zeros=0;
        for(int qi=0;qi<2;qi++){ ll q=qs[qi]; vector<ll> fact(2*U+5),inv(2*U+5); fact[0]=1; for(size_t i=1;i<fact.size();i++) fact[i]=fact[i-1]*i%q;
            inv.back()=pw(fact.back(),q-2,q); for(size_t i=fact.size()-1;i>0;i--) inv[i-1]=inv[i]*i%q;
            for(ll u=3;u<=U;u+=2) for(ll I=3;I<=u;I+=2) for(ll k=1;k<=u-1;k++){
                ll s=Sdirect(u,I,k,q,fact,inv), T=Tc((I-1)/2,u-2*k,u*(u-1),q); cmp++;
                if((s==0)!=(T==0)) bad++; if(s==0&&qi==0){ zeros++; printf("zero: u=%lld I=%lld k=%lld\n",u,I,k);} } }
        printf("check u<=%lld: %lld comparisons, %lld mismatches in zero pattern, %lld zeros (mod first prime)\n",U,cmp,bad,zeros);
    } else if(mode=="good"){
        ll P=atoll(argv[2]); int good=0,tot=0; vector<ll> badlist;
        vector<char> isp(P+1,1); isp[0]=isp[1]=0; for(ll i=2;i*i<=P;i++) if(isp[i]) for(ll j=i*i;j<=P;j+=i) isp[j]=0;
        for(ll p=3;p<=P;p++) if(isp[p]){ tot++; ll c=(p-1)/2; bool ok=true; int nroots=0;
            for(ll tau=1;tau<p;tau++) if(Tc(c,tau,0,p)==0){ok=false; nroots++;}
            // tau = 0
            if(c%2==1){ if(Tc(c,0,0,p)==0){ok=false;nroots++;} }
            else { // c even: T_c = t * U(t^2, M) with integer U; need U(0,0) != 0 mod p,
                // i.e. the coefficient of t^1 in Q_c = T_c(t; 0) is nonzero mod p.
                vector<ll> A(1,0), B(1,1); // polys in t
                for(ll i=1;i<c;i++){ vector<ll> Cn(B.size()+1,0); for(size_t j=0;j<B.size();j++) Cn[j+1]=(Cn[j+1]+2*B[j])%p;
                    ll beta=((i*(i-1))%p); // M=0: coefficient is -(0 - i(i-1)) = +i(i-1)
                    for(size_t j=0;j<A.size();j++) Cn[j]=(Cn[j]+beta*A[j])%p; A=B; B=Cn; }
                if(B.size()<2 || B[1]%p==0){ok=false;nroots++;} }
            if(ok) good++; else badlist.push_back(p);
            if(p<200) printf("p=%lld c=%lld %s (zeros %d)\n",p,c,ok?"GOOD":"bad",nroots);
        }
        printf("primes 3..%lld: %d good of %d\n",P,good,tot);
        printf("bad primes < 200 listed above; first 40 bad:"); for(size_t i=0;i<badlist.size()&&i<40;i++) printf(" %lld",badlist[i]); printf("\n");
    } else if(mode=="qp"){ // verify T_p(t;0) == t^{p-1}-1 mod p for all t
        ll P=atoll(argv[2]); int okc=0,tot=0; for(ll p=3;p<=P;p+=2){ bool pr=true; for(ll d=2;d*d<=p;d++) if(p%d==0) pr=false; if(!pr) continue; tot++;
            bool ok=true; for(ll t=0;t<p;t++){ ll v=Tc(p,t,0,p); ll w=(pw(t,p-1,p)-1+p)%p; if(v!=w) ok=false; } okc+=ok; if(!ok) printf("Q_p identity fails p=%lld\n",p);} printf("Q_p == t^{p-1}-1 holds for %d of %d primes\n",okc,tot);
    }
}
