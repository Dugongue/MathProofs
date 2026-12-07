// Check program (not a proof): full 2-descent over L = K(gamma), gamma^2 = 5-2w, K = Q(w), w^2 = w+4,
// for C_d : d y^2 = F(t), F = t^4+2t^3-39t^2-176t-212.  Odd squarefree d, 17,47 not dividing d.
#include <bits/stdc++.h>
using namespace std;
typedef long long ll; typedef __int128 LL; typedef unsigned long long ull;

ll pw(ll b, ll e, ll m){ b%=m; if(b<0)b+=m; ll r=1; while(e){ if(e&1) r=(LL)r*b%m; b=(LL)b*b%m; e>>=1;} return r; }
ll md(ll a, ll m){ a%=m; if(a<0)a+=m; return a; }
int leg(ll a, ll p){ a=md(a,p); if(!a) return 0; return pw(a,(p-1)/2,p)==1?1:-1; }
ll inv(ll a, ll p){ return pw(md(a,p),p-2,p); }
ll sqrtm(ll a, ll p){ a=md(a,p); if(a==0) return 0; if(p%4==3) return pw(a,(p+1)/4,p);
  ll q=p-1,s=0; while(q%2==0){q/=2;s++;} ll z=2; while(leg(z,p)!=-1) z++;
  ll M=s,c=pw(z,q,p),t=pw(a,q,p),R=pw(a,(q+1)/2,p);
  while(t!=1){ ll i=0,tt=t; while(tt!=1){tt=(LL)tt*tt%p;i++;} ll b=c; for(ll j=0;j<M-i-1;j++) b=(LL)b*b%p; M=i; c=(LL)b*b%p; t=(LL)t*c%p; R=(LL)R*b%p; }
  return R; }

struct Pr { ll p, w, g, th; int deg; ll g2; }; // prime of L of degree 1 over p: w->w, gamma->g, theta=-w+2g
vector<Pr> primesOver(ll p){ vector<Pr> v; if(leg(17,p)!=1) return v; ll s=sqrtm(17,p);
  for(int sg=0;sg<2;sg++){ ll ss= sg? md(-s,p):s; ll w=(LL)(1+ss)*inv(2,p)%p; ll g2=md(5-2*w,p); if(leg(g2,p)!=1){ v.push_back({p,w,0,0,2,g2}); continue; } ll g=sqrtm(g2,p);
    for(int t=0;t<2;t++){ ll gg= t? md(-g,p):g; v.push_back({p,w,gg,md(-w+2*gg,p),1,g2}); } }
  return v; }

struct LE { ll a0,a1,b0,b1; }; // (a0+a1 w) + (b0+b1 w) gamma
ll evalP(const LE&x, const Pr&P){ ll p=P.p; ll A=md(x.a0+(LL)x.a1*P.w,p), B=md(x.b0+(LL)x.b1*P.w,p); return md(A+(LL)B*P.g,p); }
int chiP(const LE&x, const Pr&P){ ll p=P.p; ll A=md(x.a0+(LL)x.a1*P.w,p), B=md(x.b0+(LL)x.b1*P.w,p); if(P.deg==1) return leg(md(A+(LL)B*P.g,p),p); return leg(md((LL)A*A-(LL)B*B%p*P.g2,p),p); }
// K mult
void kmul(LL u1,LL v1,LL u2,LL v2,LL&u,LL&v){ u=u1*u2+4*v1*v2; v=u1*v2+u2*v1+v1*v2; }
void normLK(const LE&x, LL&u, LL&v){ LL A2u,A2v,B2u,B2v,Tu,Tv; kmul(x.a0,x.a1,x.a0,x.a1,A2u,A2v); kmul(x.b0,x.b1,x.b0,x.b1,B2u,B2v);
  kmul(B2u,B2v,5,-2,Tu,Tv); u=A2u-Tu; v=A2v-Tv; }
LL normK(LL u, LL v){ return u*u+u*v-4*v*v; }

ull WA, WB; // 2-adic images of w
struct C2 { int v; int u; }; // square class: valuation parity, unit mod 8
C2 cls2(ull X){ if(X==0){ fprintf(stderr,"zero 2adic\n"); exit(1);} int v=__builtin_ctzll(X); if(v>50){fprintf(stderr,"val too big\n"); exit(1);} return { v&1, (int)((X>>v)&7) }; }
int val2(ull X){ return __builtin_ctzll(X); }
C2 cm(C2 a, C2 b){ return { a.v^b.v, (a.u*b.u)&7 }; }
ull iot(LL u, LL v, ull W){ return (ull)(ll)u + (ull)(ll)v*W; }

double S17=sqrt(17.0), W2=(1-sqrt(17.0))/2, GP=sqrt(4+sqrt(17.0));
double realv(const LE&x, double g){ return x.a0+x.a1*W2+(x.b0+x.b1*W2)*g; }

Pr P47;
// I_2 by reciprocity for element x whose odd support is a single degree-1 prime Q with valuation e (or none)
int I2elem(const LE&x, const Pr* Q, int e){ int r=1; if(realv(x,-GP)<0) r=-r; // kappa(r-)<0
  ll x47=evalP(x,P47); if(x47==0){fprintf(stderr,"47\n");exit(1);} r*=leg(x47,47);
  if(Q && (e&1)){ ll k=md(1+2*Q->g,Q->p); r*=leg(k,Q->p); }
  return r; }

struct Info { vector<int> res; int I2; int nsign; C2 ka,kb; int va,vt; };
vector<Pr> allP; // all primes over primes dividing d

Info info(const LE&x, const Pr* Q, int e){ Info I; for(auto&P:allP){ I.res.push_back(chiP(x,P)); }
  I.I2=I2elem(x,Q,e); LL u,v; normLK(x,u,v); LL N=normK(u,v); I.nsign= N>0?1:-1;
  ull ia=iot(u,v,WA), ib=iot(u,v,WB); I.ka=cls2(ia); I.kb=cls2(ib); I.va=val2(ia); I.vt=val2(ib); return I; }

int main(int argc,char**argv){
  // 2-adic root
  ull w=1; for(int i=0;i<200;i++){ ull f=w*w-w-4, fp=2*w-1; ull ivv=1; for(int k=0;k<7;k++) ivv*=2-fp*ivv; w=w-f*ivv; }
  if((w&31)!=21){ w=1-w; } WA=w; WB=1-w; if((WA*WA-WA-4)!=0){fprintf(stderr,"hensel\n");return 1;}
  P47={47,20,23,26};
  ll d=atoll(argv[1]); int verbose=argc>2;
  // local 2-adic table by sampling
  C2 dc=cls2((ull)d);
  set<tuple<int,int,int,int,int>> S2; // ka.v,ka.u,kb.v,kb.u,I2
  vector<ll> pl; { int M=400000; vector<char> s(M,1); for(int i=2;i<M;i++) if(s[i]){ pl.push_back(i); for(ll j=(ll)i*i;j<M;j+=i) s[j]=0; } }
  auto sample=[&](ll x, ll z){ if(std::gcd(x,z)!=1) return; LL F=(LL)x*x*x*x+2*(LL)x*x*x*z-39*(LL)x*x*z*z-176*(LL)x*z*z*z-212*(LL)z*z*z*z; if(F==0) return;
    if(md(x-26*z,47)==0) return;
    C2 fc=cls2((ull)(ll)F); if(fc.v!=dc.v||fc.u!=dc.u) return;
    LL gu=(LL)x*x-16*(LL)z*z, gv=2*(LL)x*z+9*(LL)z*z; C2 ka=cls2(iot(gu,gv,WA)), kb=cls2(iot(gu,gv,WB)); kb.v=(val2(iot(gu,gv,WB))/2)&1;
    int r=1; LE L{x,z,-2*z,0}; if(realv(L,-GP)<0) r=-r; r*=leg(x-26*z,47);
    LL G=F<0?-F:F; while(G%2==0) G/=2;
    for(ll p:pl){ if((LL)p*p>G) break; if(G%p) continue; int e=0; while(G%p==0){G/=p;e++;}
      if(p==17){ if(e&1) r=-r; continue; }
      if(e&1){ ll t=(LL)md(x,p)*inv(md(z,p),p)%p; auto V=primesOver(p); int f=0; for(auto&P:V) if(P.deg==1&&P.th==t){ r*=leg(1+2*P.g,p); f++; } if(f!=1){fprintf(stderr,"root? %lld\n",p); exit(1);} } }
    if(G>1){ if(G>(LL)400000*400000) return; ll p=(ll)G; if(p==17){ r=-r; } else { ll t=(LL)md(x,p)*inv(md(z,p),p)%p; auto V=primesOver(p); int f=0; for(auto&P:V) if(P.deg==1&&P.th==t){ r*=leg(1+2*P.g,p); f++; } if(f!=1){fprintf(stderr,"root2 %lld\n",p); exit(1);} } }
    S2.insert({ka.v,ka.u,kb.v,kb.u,r}); };
  for(ll x=-70;x<=70;x++) for(ll z=1;z<=70;z++) sample(x,z);
  for(int m=1;m<=7;m++) for(ll x=-41;x<=41;x+=2) sample(x,1LL<<m);
  if(verbose){ printf("local 2-adic (Kclass a, Kclass b, I2):"); for(auto&t:S2) printf(" [%d:%d,%d:%d,%+d]",get<0>(t),get<1>(t),get<2>(t),get<3>(t),get<4>(t)); printf("\n"); }
  // primes dividing d
  ll ad=llabs(d); while(ad%2==0) ad/=2; vector<ll> ps; for(ll p=3;p*p<=ad;p+=2) if(ad%p==0){ ps.push_back(p); ad/=p; } if(ad>1) ps.push_back(ad);
  vector<vector<int>> idx, allidx; for(ll p:ps){ auto V=primesOver(p); vector<int> id,all; for(auto&P:V){ if(P.deg==1) id.push_back(allP.size()); all.push_back(allP.size()); allP.push_back(P);} if(id.empty()){ printf("d=%lld: p=%lld no degree-one prime -> not ELS\n",d,p); return 0;} idx.push_back(id); allidx.push_back(all); }
  // generators
  vector<Info> gen(allP.size());
  for(size_t k=0;k<allP.size();k++){ Pr P=allP[k]; if(P.deg!=1) continue; bool found=false; LE best; ll bestN=0;
    for(int R=6;R<=40 && !found;R+=6) for(ll a0=-R;a0<=R;a0++) for(ll a1=-R;a1<=R;a1++) for(ll b0=-R;b0<=R;b0++) for(ll b1=-R;b1<=R;b1++){
      LE x{a0,a1,b0,b1}; if(evalP(x,P)!=0) continue; LL u,v; normLK(x,u,v); LL N=normK(u,v); if(N==0) continue; LL M=N<0?-N:N; if(M%P.p) continue; M/=P.p; if(M%P.p==0) continue; while(M%2==0) M/=2; if(M!=1) continue;
      LL aN=N<0?-N:N; if(!found || aN<bestN){ best=x; bestN=(ll)aN; found=true; } }
    if(!found){ printf("no generator for %lld\n",P.p); return 1; }
    gen[k]=info(best,&P,1); if(verbose) printf("gen P(p=%lld,w=%lld,g=%lld,th=%lld): (%lld+%lld w)+(%lld+%lld w)g  |N|=%lld I2=%d\n",P.p,P.w,P.g,P.th,best.a0,best.a1,best.b0,best.b1,bestN,gen[k].I2); }
  // auxiliary elements
  LE tau{2,1,0,0}, taub{3,-1,0,0}, gam{0,0,1,0}, onepg{1,0,1,0}, omm2{-2,1,0,0};
  Info Itau=info(tau,0,0), Itaub=info(taub,0,0), Igam=info(gam,0,0), Ionepg=info(onepg,0,0), Iomm2=info(omm2,0,0);
  // rho == (1+g)*tau mod squares; N_{L/K}(rho) == taub*(w-2)*tau ; eta == taub (L-classes), N(eta)=square
  int nP=allP.size(); int I2tau=Itau.I2, I2rho=Ionepg.I2*Itau.I2, I2eta=Itaub.I2, I2gam=Igam.I2;
  if(verbose) printf("I2: tau %d rho %d eta %d gamma %d\n",I2tau,I2rho,I2eta,I2gam);
  auto kc=[&](LL u,LL v,ull W){ return cls2(iot(u,v,W)); };
  C2 Nrho_a=cm(cm(kc(3,-1,WA),kc(-2,1,WA)),kc(2,1,WA)), Nrho_b=cm(cm(kc(3,-1,WB),kc(-2,1,WB)),kc(2,1,WB));
  LL eu=-5,ev=2; C2 Ng_a=cls2(iot(eu,ev,WA)), Ng_b=cls2(iot(eu,ev,WB));
  bool dev=(d%2==0);
  int np=ps.size(); int total=0, surv=0; vector<int> ch(np,0);
  // enumerate
  long long combos=1; for(int i=0;i<np;i++) combos*=idx[i].size();
  for(long long cc=0;cc<combos;cc++){ long long t=cc; for(int i=0;i<np;i++){ ch[i]=t%idx[i].size(); t/=idx[i].size(); }
    for(int b=0;b<2;b++) for(int c=0;c<2;c++) for(int et=0;et<2;et++){ total++;
      vector<int> res(nP,1); int I2=1, ns=1; C2 ka{0,1}, kb{0,1};
      auto mulI=[&](const Info&I){ for(int j=0;j<nP;j++) res[j]*= I.res[j]==0?1:I.res[j]; };
      for(int i=0;i<np;i++){ const Info&G=gen[idx[i][ch[i]]]; mulI(G); I2*=G.I2; ns*=G.nsign; ka=cm(ka,G.ka); kb=cm(kb,G.kb);
        if(G.va&1){ mulI(Ionepg); mulI(Itau); I2*=I2rho; ns*=-1; ka=cm(ka,Nrho_a); kb=cm(kb,Nrho_b); }
        if((G.vt/2)&1){ mulI(Itau); I2*=I2tau; } }
      if(dev){ mulI(Ionepg); mulI(Itau); I2*=I2rho; ns*=-1; ka=cm(ka,Nrho_a); kb=cm(kb,Nrho_b); }
      if(b){ mulI(Igam); I2*=I2gam; ns*=-1; ka=cm(ka,Ng_a); kb=cm(kb,Ng_b); }
      if(c){ mulI(Itaub); I2*=I2eta; }
      kb.v=0; if(et){ mulI(Itau); I2*=I2tau; kb.v=1; }
      if(ns != (d>0?1:-1)) continue;
      bool ok=true; for(int i=0;i<np && ok;i++){ int ii=idx[i][ch[i]]; int e0=2; for(int j:allidx[i]) if(j!=ii){ const Pr&Q=allP[j]; if(Q.deg==1){ int e=res[j]*leg(allP[ii].th-Q.th,Q.p); if(e0==2) e0=e; else if(e!=e0) ok=false; } else { ll p=Q.p; ll a=md(allP[ii].th+Q.w,p); int e=res[j]*leg(md((LL)a*a-4*Q.g2,p),p); if(e!=1) ok=false; } } }
      if(!ok) continue;
      bool loc2 = S2.count({ka.v,ka.u,kb.v,kb.u,I2})>0; bool locK=false; for(auto&tt:S2) if(get<0>(tt)==ka.v&&get<1>(tt)==ka.u&&get<2>(tt)==kb.v&&get<3>(tt)==kb.u) locK=true;
      if(verbose) printf("  cand choice=%lld b=%d c=%d: Kclass(%d:%d,%d:%d) I2=%d  Klevel2=%d L2=%d\n",cc,b,c,ka.v,ka.u,kb.v,kb.u,I2,locK,loc2);
      if(loc2) surv++; }
  }
  printf("d=%lld survivors=%d\n",d,surv);
}
