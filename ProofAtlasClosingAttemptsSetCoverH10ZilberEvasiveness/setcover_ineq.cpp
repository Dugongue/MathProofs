// Enumeration-only: compare sum_m C(k,m)^{9/4} with C(3k,k) for k=1..12.
#include <bits/stdc++.h>
int main(){ for(int k=1;k<=12;++k){ long double s=0; for(int m=0;m<=k;++m){ long double c=1; for(int i=0;i<m;++i) c=c*(k-i)/(i+1); s+=powl(c,2.25L);} long double b=1; for(int i=0;i<k;++i) b=b*(3*k-i)/(i+1); printf("k=%d lhs=%.3Lf C(3k,k)=%.0Lf ok=%d\n",k,s,b,(int)(s<b)); } }
