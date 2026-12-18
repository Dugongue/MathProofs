// For trace t, det -p: components of 2x2 ESSE graph per similarity class, then test which
// link families connect them: (R) rescale [[a,b],[c,d]]~[[a,bq],[c/q,d]] any q|c; (J2) Jeandel C_2 shape only.
#include <bits/stdc++.h>
using namespace std; typedef long long ll; typedef array<int,4> M4;
bool sim(M4 A,M4 B){ ll a=A[0],b=A[1],c=A[2],d=A[3],a2=B[0],b2=B[1]; ll Del=(a+d)*(a+d)-4*(a*d-b*c);
  for(ll q=-300000;q<=300000;q++) for(int sg=-1;sg<=1;sg+=2){ ll disc=Del*q*q+4*b*sg*b2; if(disc<0) continue; ll r=llround(sqrtl((long double)disc)); while(r*r>disc) r--; while((r+1)*(r+1)<=disc) r++; if(r*r!=disc) continue;
   for(int e=-1;e<=1;e+=2){ ll num=-(d-a)*q+e*r; if(num%(2*b)) continue; ll p=num/(2*b); if((((a-a2)*p+c*q)%b2)==0&&((b*p+(d-a2)*q)%b2)==0) return true; } } return false; }
// all 2x2 ESSE neighbours (2x2 -> 2x2) : M = R S, M' = S R, R,S 2x2 nonneg
vector<M4> nb(M4 m){ vector<M4> out; int mx=*max_element(m.begin(),m.end());
  for(int r0=0;r0<=mx;r0++)for(int r1=0;r1<=mx;r1++)for(int r2=0;r2<=mx;r2++)for(int r3=0;r3<=mx;r3++){ ll det=(ll)r0*r3-(ll)r1*r2; if(det==0) continue;
    // S = R^{-1} M = adj(R) M / det
    ll s0=(ll)r3*m[0]-(ll)r1*m[2], s1=(ll)r3*m[1]-(ll)r1*m[3], s2=-(ll)r2*m[0]+(ll)r0*m[2], s3=-(ll)r2*m[1]+(ll)r0*m[3];
    if(s0%det||s1%det||s2%det||s3%det) continue; s0/=det;s1/=det;s2/=det;s3/=det; if(s0<0||s1<0||s2<0||s3<0) continue;
    M4 n={(int)(s0*r0+s1*r2),(int)(s0*r1+s1*r3),(int)(s2*r0+s3*r2),(int)(s2*r1+s3*r3)}; out.push_back(n);} return out; }
int main(int argc,char**argv){ int t=atoi(argv[1]),p=atoi(argv[2]);
  vector<M4> R; for(int a=0;a<=t;a++){int d=t-a; ll bc=(ll)a*d+p; for(ll b=1;b<=bc;b++) if(bc%b==0) R.push_back({a,(int)b,(int)(bc/b),d});}
  int n=R.size(); map<M4,int> id; for(int i=0;i<n;i++) id[R[i]]=i;
  vector<int> par(n); iota(par.begin(),par.end(),0); function<int(int)> f=[&](int x){return par[x]==x?x:par[x]=f(par[x]);};
  for(int i=0;i<n;i++) for(auto&m:nb(R[i])){ auto it=id.find(m); if(it!=id.end()) par[f(i)]=f(it->second);} 
  vector<int> comp(n); for(int i=0;i<n;i++) comp[i]=f(i);
  vector<int> cls(n,-1); int nc=0; for(int i=0;i<n;i++){ if(cls[i]>=0) continue; cls[i]=nc; for(int j=i+1;j<n;j++) if(cls[j]<0&&sim(R[i],R[j])) cls[j]=nc; nc++; }
  // J2 links: (a,b,c,d) with b-a=2z, c-d=z, a>=z,d>=z, partner (a,bc,1,d); plus symmetric images (transpose, swap)
  auto sym=[&](M4 m,int k)->M4{ if(k==0) return m; if(k==1) return {m[0],m[2],m[1],m[3]}; if(k==2) return {m[3],m[2],m[1],m[0]}; return {m[3],m[1],m[2],m[0]}; };
  auto inv=[&](M4 m,int k)->M4{ return sym(m,k); }; // each is an involution
  vector<int> p2(n); for(int i=0;i<n;i++) p2[i]=comp[i]; function<int(int)> g=[&](int x){return p2[x]==x?x:p2[x]=g(p2[x]);};
  vector<int> p3(n); for(int i=0;i<n;i++) p3[i]=comp[i]; function<int(int)> h=[&](int x){return p3[x]==x?x:p3[x]=h(p3[x]);};
  int j2=0;
  for(int i=0;i<n;i++) for(int k=0;k<4;k++){ M4 m=sym(R[i],k); int a=m[0],b=m[1],c=m[2],d=m[3];
     // rescale links
     for(int q=2;q<=c;q++) if(c%q==0){ M4 mm={a,b*q,c/q,d}; M4 back=inv(mm,k); auto it=id.find(back); if(it!=id.end()&&cls[it->second]==cls[i]&&h(i)!=h(it->second)){ if(argc>3) printf("  link k=%d (%d %d %d %d) q=%d -> (%d %d %d %d) gcd(q,a)=%d gcd(q,d)=%d\n",k,a,b,c,d,q,a,b*q,c/q,d,__gcd(q,a),__gcd(q,d)); p3[h(i)]=h(it->second);} } 
     for(int z=1;z<=min(a,d);z++){ for(int K=2;K<=2;K++) if(b-a==K*z&&c-d==(K-1)*z){ M4 mm={a,b*c,1,d}; M4 back=inv(mm,k); auto it=id.find(back); if(it!=id.end()){ p2[g(i)]=g(it->second); j2++;} } } }
  auto cnt=[&](function<int(int)> F){ int bad=0; for(int k=0;k<nc;k++){ set<int> s; for(int i=0;i<n;i++) if(cls[i]==k) s.insert(F(i)); if(s.size()>1) bad++; } return bad; };
  printf("t=%d p=%d classes=%d splitclasses: base=%d +J2=%d +rescale=%d\n",t,p,nc,cnt(f),cnt(g),cnt(h));
}
