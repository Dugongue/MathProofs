// Random tight supports: integer weights a_i,b_j,c_k (injective per mode), support a random
// subset of {(i,j,k): a_i+b_j+c_k=0}. Writes instances whose support matching number nu
// (max set of support triples pairwise distinct in all three coordinates) is computed by
// brute force; prints "file nu" lines. Instances with nu < min dimension are kept.
// Build: g++ -O2 -std=c++17 tightgen.cpp -o tightgen ; Usage: tightgen count seed outdir
#include <bits/stdc++.h>
using namespace std;
int main(int argc,char**argv){int cnt=atoi(argv[1]); mt19937 rng(atoi(argv[2])); string od=argv[3];
 int made=0, tries=0;
 while(made<cnt && tries<200000){tries++;
  int n1=2+rng()%2,n2=2+rng()%2,n3=2+rng()%3; // dims 2..3,2..3,2..4
  int W=4; vector<int>a(n1),b(n2),c(n3);
  auto inj=[&](vector<int>&v){set<int>s;for(auto&x:v){do{x=(int)(rng()%(2*W+1))-W;}while(s.count(x));s.insert(x);}};
  inj(a);inj(b);inj(c);
  vector<array<int,3>> all; for(int i=0;i<n1;i++)for(int j=0;j<n2;j++)for(int k=0;k<n3;k++)if(a[i]+b[j]+c[k]==0)all.push_back({i,j,k});
  if(all.size()<3)continue;
  vector<array<int,3>> sup; for(auto&t:all) if(rng()%4) sup.push_back(t);
  if(sup.size()<3)continue;
  // concise check: every index used
  vector<int>u1(n1),u2(n2),u3(n3); for(auto&t:sup){u1[t[0]]=1;u2[t[1]]=1;u3[t[2]]=1;}
  bool ok=true; for(int x:u1)ok&=x; for(int x:u2)ok&=x; for(int x:u3)ok&=x; if(!ok)continue;
  int m=sup.size(), nu=0;
  for(int mask=1;mask<(1<<m);mask++){int p=__builtin_popcount(mask); if(p<=nu)continue; int s1=0,s2=0,s3=0; bool g=true;
   for(int t=0;t<m&&g;t++)if(mask>>t&1){int x=1<<sup[t][0],y=1<<sup[t][1],z=1<<sup[t][2]; if((s1&x)||(s2&y)||(s3&z))g=false; s1|=x;s2|=y;s3|=z;}
   if(g)nu=p;}
  int mn=min(n1,min(n2,n3)); if(nu>=mn)continue;
  string fn=od+"/wt"+to_string(made)+".txt"; FILE*f=fopen(fn.c_str(),"w");
  fprintf(f,"%d %d %d %d\n",n1,n2,n3,-m); for(auto&t:sup){int v; do{v=(int)(rng()%7)-3;}while(v==0); fprintf(f,"%d %d %d %d\n",t[0],t[1],t[2],v);} fclose(f);
  printf("%s %d\n",fn.c_str(),nu); made++;}
}
