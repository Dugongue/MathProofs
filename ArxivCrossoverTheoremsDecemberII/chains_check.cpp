// Sanity checks for the explicit points in arXiv 2612.27414 (Diophantine chains).
// Exact rational arithmetic with __int128. Checks:
//  (1) R_1, R_2, R_3 lie on y^2=(ax+1)(bx+1)(cx+1), a=9k+3,b=25k+5,c=64k+16
//  (2) In the Weierstrass model Y^2=(X-e1)(X-e2)(X-e3), e1=-bc,e2=-ac,e3=-ab:
//      P=(0,abc), R, P+R, P-R as stated; R1+R2=T_c, R1-R3=T_b, R2+R3=T_a.
//  (3) Rank-three subfamily k=(t-1)(t-3)/(32t): Q=(4k,(6k+1)(10k+1)(t^2-3)/(2t)) on the curve.
#include <cstdio>
#include <cstdlib>
typedef __int128 I;
static I gcdI(I a, I b){ if(a<0)a=-a; if(b<0)b=-b; while(b){I t=a%b;a=b;b=t;} return a; }
struct Q { I n, d; };
static Q mk(I n, I d){ if(d<0){n=-n;d=-d;} I g=gcdI(n,d); if(g==0) g=1; return {n/g,d/g}; }
static Q add(Q a, Q b){ return mk(a.n*b.d+b.n*a.d, a.d*b.d); }
static Q sub(Q a, Q b){ return mk(a.n*b.d-b.n*a.d, a.d*b.d); }
static Q mul(Q a, Q b){ I g1=gcdI(a.n,b.d), g2=gcdI(b.n,a.d); if(!g1)g1=1; if(!g2)g2=1;
  return mk((a.n/g1)*(b.n/g2), (a.d/g2)*(b.d/g1)); }
static Q dv(Q a, Q b){ return mul(a, mk(b.d, b.n)); }
static Q C(long long v){ return {v,1}; }
static bool eq(Q a, Q b){ return a.n==b.n && a.d==b.d; }
struct Pt { Q x, y; bool inf; };
// curve Y^2 = X^3 + A2 X^2 + A4 X + A6
struct Cv { Q A2, A4, A6; };
static bool on(const Cv& E, Pt P){ if(P.inf) return true;
  Q r = add(add(add(mul(mul(P.x,P.x),P.x), mul(E.A2, mul(P.x,P.x))), mul(E.A4,P.x)), E.A6);
  return eq(mul(P.y,P.y), r); }
static Pt addP(const Cv& E, Pt P, Pt R){
  if(P.inf) return R; if(R.inf) return P;
  Q lam;
  if(eq(P.x,R.x)){
    if(eq(add(P.y,R.y),C(0))) return {C(0),C(0),true};
    Q num = add(add(mul(C(3),mul(P.x,P.x)), mul(mul(C(2),E.A2),P.x)), E.A4);
    lam = dv(num, mul(C(2),P.y));
  } else lam = dv(sub(R.y,P.y), sub(R.x,P.x));
  Q x3 = sub(sub(sub(mul(lam,lam), E.A2), P.x), R.x);
  Q y3 = sub(mul(lam, sub(P.x, x3)), P.y);
  return {x3,y3,false};
}
static Pt neg(Pt P){ return {P.x, mk(-P.y.n,P.y.d), P.inf}; }
static int fails=0;
static void chk(bool b, const char* w, double k){ if(!b){ fails++; printf("FAIL %s at k=%g\n", w, k);} }

static void family(Q k, double kd){
  Q a=add(mul(C(9),k),C(3)), b=add(mul(C(25),k),C(5)), c=add(mul(C(64),k),C(16));
  // (1) points on original model
  auto onOrig=[&](Q x, Q y){ Q f=mul(mul(add(mul(a,x),C(1)),add(mul(b,x),C(1))),add(mul(c,x),C(1))); return eq(mul(y,y),f); };
  Q t3k1=add(mul(C(3),k),C(1)), t5k1=add(mul(C(5),k),C(1)), t4k1=add(mul(C(4),k),C(1));
  Q R1x=dv(C(3),mul(C(40),t3k1)), R1y=dv(mul(C(7),add(mul(C(39),k),C(11))),mul(C(40),t3k1));
  Q R2x=dv(C(5),mul(C(24),t5k1)), R2y=dv(mul(C(7),add(mul(C(55),k),C(13))),mul(C(24),t5k1));
  Q R3x=dv(C(-4),mul(C(15),t4k1)), R3y=dv(mul(C(7),add(mul(C(8),k),C(1))),mul(C(15),t4k1));
  chk(onOrig(R1x,R1y),"R1 on curve",kd); chk(onOrig(R2x,R2y),"R2 on curve",kd); chk(onOrig(R3x,R3y),"R3 on curve",kd);
  // (2) Weierstrass model
  Q e1=mul(C(-1),mul(b,c)), e2=mul(C(-1),mul(a,c)), e3=mul(C(-1),mul(a,b));
  Cv E; E.A2=mul(C(-1),add(add(e1,e2),e3)); E.A4=add(add(mul(e1,e2),mul(e2,e3)),mul(e1,e3)); E.A6=mul(C(-1),mul(mul(e1,e2),e3));
  Q abc=mul(mul(a,b),c);
  auto W=[&](Q x,Q y){ Pt p={mul(abc,x),mul(abc,y),false}; return p; };
  Pt P={C(0),abc,false};
  Pt R=W(R1x,R1y), R2=W(R2x,R2y), R3=W(R3x,R3y);
  chk(on(E,P),"P",kd); chk(on(E,R),"R",kd);
  Q f=mul(t4k1,t5k1);
  chk(eq(R.x,mul(C(18),f)) && eq(R.y,mul(mul(C(42),f),add(mul(C(39),k),C(11)))),"R formula",kd);
  Pt S=addP(E,P,R), D=addP(E,P,neg(R));
  Q sx=mul(mk(-80,9),mul(t3k1,add(mul(C(6),k),C(1))));
  Q sy=mul(mk(-160,27),mul(mul(t3k1,add(mul(C(9),k),C(2))),add(mul(C(39),k),C(11))));
  chk(eq(S.x,sx)&&eq(S.y,sy),"P+R formula",kd);
  Q dx=mul(C(80),mul(t3k1,add(mul(C(60),k),C(17))));
  Q dy=mul(C(1600),mul(mul(t3k1,add(mul(C(10),k),C(3))),add(mul(C(39),k),C(11))));
  chk(eq(D.x,dx)&&eq(D.y,dy),"P-R formula",kd);
  Pt Tc={e3,C(0),false}, Tb={e2,C(0),false}, Ta={e1,C(0),false};
  // T_c=(-1/c,0) maps to X=abc*(-1/c)=-ab=e3, etc.
  Pt s12=addP(E,R,R2); chk(!s12.inf && eq(s12.x,Tc.x)&&eq(s12.y,C(0)),"R1+R2=Tc",kd);
  Pt d13=addP(E,R,neg(R3)); chk(!d13.inf && eq(d13.x,Tb.x)&&eq(d13.y,C(0)),"R1-R3=Tb",kd);
  Pt s23=addP(E,R2,R3); chk(!s23.inf && eq(s23.x,Ta.x)&&eq(s23.y,C(0)),"R2+R3=Ta",kd);
}
int main(){
  for(int kk=-12; kk<=25; kk++){ if(kk==0) continue; family(C(kk), kk); }
  family(mk(2,7),2.0/7); family(mk(-5,3),-5.0/3);
  // (3) rank three subfamily
  int n3=0;
  for(int tn=2; tn<=12; tn++) for(int td=1; td<=4; td++){
    if(gcdI(tn,td)!=1) continue;
    Q t=mk(tn,td); Q k=dv(mul(sub(t,C(1)),sub(t,C(3))), mul(C(32),t));
    if(k.n==0) continue;
    Q a=add(mul(C(9),k),C(3)), b=add(mul(C(25),k),C(5)), c=add(mul(C(64),k),C(16));
    Q x=mul(C(4),k);
    Q y=mul(mul(add(mul(C(6),k),C(1)),add(mul(C(10),k),C(1))), dv(sub(mul(t,t),C(3)),mul(C(2),t)));
    Q fx=mul(mul(add(mul(a,x),C(1)),add(mul(b,x),C(1))),add(mul(c,x),C(1)));
    chk(eq(mul(y,y),fx),"Q on rank-3 curve",(double)tn/td); n3++;
  }
  printf("rank-3 point checks: %d; total failures: %d\n", n3, fails);
  return fails?1:0;
}
