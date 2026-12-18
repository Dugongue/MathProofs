#include <bits/stdc++.h>
using namespace std; typedef string S;
static vector<int> borders(const S& x){ vector<int> v; int n=x.size(); for(int k=1;k<n;k++) if(x.compare(0,k,x,n-k,k)==0) v.push_back(k); return v; }
int main(){ S tag,r; int c0,c1; size_t n0,n1;
 while(cin>>tag>>r>>c0>>n0>>c1>>n1){ auto B=borders(r); int k=B.empty()?0:B[0];
  S w=r.substr(0,k), z=k?r.substr(k,r.size()-2*k):"";
  bool c3=true; S l2=w+z+"a"; if(B.size()==1) for(size_t s=1;s<l2.size();s++) if(l2.compare(l2.size()-s,s,r,0,s)==0) c3=false;
  bool c5 = B.size()==1 && r.find(l2)==S::npos;
  printf("%s %s nb=%zu w=%s z=%s cond=%d kb_ab=%d/%zu kb_ba=%d/%zu\n",tag.c_str(),r.c_str(),B.size(),w.c_str(),z.c_str(),(int)(B.size()==1&&c3&&c5),c0,n0,c1,n1);}}
