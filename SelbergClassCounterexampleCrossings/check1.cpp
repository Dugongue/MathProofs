// Sanity check (enumeration only): explicit roots of R_T for local degree D>=2.
#include <bits/stdc++.h>
using namespace std; typedef complex<double> cd;
int main(){
  mt19937_64 g(7); uniform_real_distribution<double> U(0,1);
  double worstTrace=0, worstMod=0, minSep=1e9, maxAbsU=0; int tests=0;
  for(int D=2; D<=60; D++) for(int rep=0; rep<200; rep++){
    double absT=D*U(g)*(1-1e-3); cd xi=polar(1.0,6.283185307179586*U(g)); cd T=absT*xi;
    int h=D/2,e=D-2*h; double u=(absT-e)/(2.0*h);
    vector<cd> alpha; // Satake parameters (reciprocal roots)
    for(int k=0;k<e;k++) alpha.push_back(xi);
    for(int i=1;i<=h;i++){ double ui=u+(1-fabs(u))*(2.0*i-h-1)/(2.0*h); maxAbsU=max(maxAbsU,fabs(ui));
      double s=sqrt(max(0.0,1-ui*ui)); alpha.push_back(xi*cd(ui,s)); alpha.push_back(xi*cd(ui,-s)); }
    cd tr=0; for(auto a:alpha){ tr+=a; worstMod=max(worstMod,fabs(abs(a)-1)); }
    worstTrace=max(worstTrace,abs(tr-T));
    for(size_t i=0;i<alpha.size();i++) for(size_t j=i+1;j<alpha.size();j++) minSep=min(minSep,abs(alpha[i]-alpha[j]));
    tests++;
  }
  printf("D=2..60, %d cases: max|trace-T|=%.1e max||alpha|-1|=%.1e max|u_i|=%.6f min separation=%.2e\n",tests,worstTrace,worstMod,maxAbsU,minSep);
}
