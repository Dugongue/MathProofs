// One-party Schur-sampling TV: P(l)=s_l(1^d)s_l(1^D)/binom(dD+n-1,n), Q(l)=f_l s_l(1^d)/d^n.
// TV = sum Q (1-F/EF)_+, F=prod(1+c/D), EF=prod_{j<n}(1+j/(dD)).
#include <cstdio>
#include <cmath>
#include <vector>
#include <cstdlib>
using namespace std;
int n,d; double D; double logEF, tv, mass, lognf;
vector<int> lam;
void eval(){
  // conjugate
  int L=lam.size(); int c1=lam[0];
  vector<int> conj(c1,0);
  for(int i=0;i<L;i++) for(int j=0;j<lam[i];j++) conj[j]++;
  double logh=0, logF=0, logcd=0;
  for(int i=0;i<L;i++) for(int j=0;j<lam[i];j++){
    int h=(lam[i]-j-1)+(conj[j]-i-1)+1; logh+=log((double)h);
    int c=j-i; logF+=log1p(c/D); logcd+=log((double)d+c);
  }
  double logf=lognf-logh;
  double logs=logf-lognf+logcd;
  double logQ=logf+logs-n*log((double)d);
  double Q=exp(logQ); double r=exp(logF-logEF);
  mass+=Q; if(r<1) tv+=Q*(1-r);
}
void rec(int rem,int maxp){
  if(rem==0){eval();return;}
  if((int)lam.size()==d) return;
  for(int p=min(rem,maxp);p>=1;p--){ if((long)p*(d-lam.size())<rem) break; lam.push_back(p); rec(rem-p,p); lam.pop_back(); }
}
int main(int argc,char**argv){
  n=atoi(argv[1]); d=atoi(argv[2]); D=atof(argv[3]);
  lognf=lgamma(n+1.0); logEF=0; for(int j=0;j<n;j++) logEF+=log1p(j/(d*D));
  tv=0;mass=0; rec(n,n);
  double N=n*(n-1)/2.0; double s2=N*(1-1.0/d/d)/(D*D); double s=sqrt(s2);
  double pred=erf(s/2/sqrt(2.0)); // 2Phi(s/2)-1
  printf("n=%d d=%d D=%g  Qmass=%.6f  TV=%.5f  pred(2Phi(sigma/2)-1, sigma^2=N(1-1/d^2)/D^2)=%.5f  tau=%.3f\n",n,d,D,mass,tv,pred,n/D);
}
