// Determinant image of the stabiliser of the unit tensor <2> in GL_2(F_p)^3, p prime.
#include <cstdio>
#include <vector>
#include <set>
#include <array>
#include <cstdlib>
#include <tuple>
int p;
int md(long long x){x%=p; if(x<0)x+=p; return (int)x;}
int main(int argc,char**argv){
  p = atoi(argv[1]);
  std::vector<std::array<int,4>> G;
  for(int a=0;a<p;a++)for(int b=0;b<p;b++)for(int c=0;c<p;c++)for(int d=0;d<p;d++) if(md((long long)a*d-(long long)b*c)) G.push_back({a,b,c,d});
  // T = e0e0e0 + e1e1e1 ; (g1,g2,g3).T entries: sum_k g1[i][k] g2[j][k] g3[l][k]
  std::set<std::tuple<int,int,int>> D; long long cnt=0;
  for(auto&g1:G)for(auto&g2:G){
    // need g3 with sum_k g1[i][k]g2[j][k]g3[l][k] = [i==j==l]. Try all g3.
    for(auto&g3:G){
      bool ok=true;
      for(int i=0;i<2&&ok;i++)for(int j=0;j<2&&ok;j++)for(int l=0;l<2&&ok;l++){
        long long s=0; for(int k=0;k<2;k++) s+= (long long)g1[2*i+k]*g2[2*j+k]%p*g3[2*l+k];
        if(md(s)!=((i==j&&j==l)?1:0)) ok=false; }
      if(ok){cnt++; auto dt=[&](const std::array<int,4>&m){return md((long long)m[0]*m[3]-(long long)m[1]*m[2]);};
        D.insert({dt(g1),dt(g2),dt(g3)});}
    }
  }
  printf("p=%d |Aut<2>|=%lld |Delta|=%zu of %d\n",p,cnt,D.size(),(p-1)*(p-1)*(p-1));
  bool allpm=true; for(auto&t:D){int x=md((long long)std::get<0>(t)*std::get<1>(t)%p*std::get<2>(t)); if(x!=1&&x!=p-1) allpm=false;}
  printf("all xyz in {+1,-1}: %s\n", allpm?"yes":"no");
}
