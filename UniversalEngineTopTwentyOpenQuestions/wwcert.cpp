// Certificate for: U_3 is not a limit of sums of two tangent vectors to
// Seg(P^2 x P^2 x P^2) in characteristic != 2, 3 (border subrank of W+W is 2).
//
// Invariants used (full epsilon contractions, hence SL3^3-invariant over Z):
//   I6(T) = sum over index assignments of  eps(A1) eps(A2) eps(B1) eps(B2) eps(C1) eps(C2)
//           * prod_{m=1..6} T[i_m][j_m][k_m],
//   where the six tensor copies are grouped into triples (A1,A2) in mode 1,
//   (B1,B2) in mode 2, (C1,C2) in mode 3; J(T) likewise with 12 copies and
//   four triples per mode.  The groupings are printed below.
// The program
//   (1) evaluates I6 and J EXACTLY (128-bit integers) at U_3 and at
//       Z0 = e113+e131+e311+e223+e232+e322;
//   (2) forms F = I6(Z0)^2 * J - J(Z0) * I6^2 (an integer invariant of degree 12)
//       and prints F(U_3); F(Z0) = 0 by construction;
//   (3) as a sanity check evaluates F mod p at random sums of two tangent
//       vectors (the proof shows F vanishes identically there).
#include <bits/stdc++.h>
using namespace std;
typedef long long ll; typedef __int128 LL;
typedef array<int,3> Tr;
int perm6[6][3]={{0,1,2},{1,2,0},{2,0,1},{0,2,1},{2,1,0},{1,0,2}}; int sgn6[6]={1,1,1,-1,-1,-1};
template<class Num, class Ten>
Num contract(const Ten&T,const vector<Tr>&p1,const vector<Tr>&p2,const vector<Tr>&p3,int n,function<Num(Num)> red){
  int np=p1.size(); int tot=1; for(int i=0;i<np;i++) tot*=6;
  vector<vector<int>> v1(tot,vector<int>(n)),v2(tot,vector<int>(n)); vector<int> s1(tot),s2(tot);
  for(int c=0;c<tot;c++){ int cc=c,s=1,s_=1; for(int t=0;t<np;t++){int p=cc%6;cc/=6; for(int u=0;u<3;u++){ v1[c][p1[t][u]]=perm6[p][u];} s*=sgn6[p];} s1[c]=s;
    cc=c; for(int t=0;t<np;t++){int p=cc%6;cc/=6; for(int u=0;u<3;u++){ v2[c][p2[t][u]]=perm6[p][u];} s_*=sgn6[p];} s2[c]=s_; }
  Num total=0;
  for(int x=0;x<tot;x++) for(int y=0;y<tot;y++){
    Num prod=s1[x]*s2[y];
    for(auto&tr:p3){ Num m[3][3]; for(int u=0;u<3;u++) for(int k=0;k<3;k++) m[u][k]=T[v1[x][tr[u]]*9+v2[y][tr[u]]*3+k];
      Num d=m[0][0]*(m[1][1]*m[2][2]-m[1][2]*m[2][1]) - m[0][1]*(m[1][0]*m[2][2]-m[1][2]*m[2][0]) + m[0][2]*(m[1][0]*m[2][1]-m[1][1]*m[2][0]);
      prod=red(prod*red(d)); if(prod==0) break; }
    total=red(total+prod);
  }
  return total;
}
string s128(LL v){ if(v==0) return "0"; bool neg=v<0; if(neg) v=-v; string s; while(v){ s+=char('0'+(int)(v%10)); v/=10;} if(neg) s+='-'; reverse(s.begin(),s.end()); return s; }
int main(){
  mt19937_64 rng(2026);
  const ll P=1000000007LL;
  auto redP=[&](LL a)->LL{ a%=P; return a<0?a+P:a; };
  auto redZ=[&](LL a)->LL{ return a; };
  auto randT=[&](){ array<LL,27> T; for(auto&x:T) x=rng()%P; return T; };
  auto randParts=[&](int n){ vector<int> v(n); iota(v.begin(),v.end(),0); shuffle(v.begin(),v.end(),rng); vector<Tr> r; for(int i=0;i<n;i+=3) r.push_back({v[i],v[i+1],v[i+2]}); return r; };
  vector<Tr> a6={{0,1,2},{3,4,5}}, b6,c6; auto R=randT();
  for(;;){ b6=randParts(6); c6=randParts(6); if((ll)contract<LL>(R,a6,b6,c6,6,redP)) break; }
  vector<Tr> a12={{0,1,2},{3,4,5},{6,7,8},{9,10,11}}, b12,c12;
  auto R1=randT(), R2=randT();
  ll i61=(ll)contract<LL>(R1,a6,b6,c6,6,redP), i62=(ll)contract<LL>(R2,a6,b6,c6,6,redP);
  for(;;){ b12=randParts(12); c12=randParts(12); ll j1=(ll)contract<LL>(R1,a12,b12,c12,12,redP); if(!j1) continue; ll j2=(ll)contract<LL>(R2,a12,b12,c12,12,redP);
    if(redP((LL)j1*i62%P*i62%P - (LL)j2*i61%P*i61%P)) break; }
  auto pr=[&](const char*nm,const vector<Tr>&v){ printf("%s:",nm); for(auto&t:v) printf(" {%d,%d,%d}",t[0]+1,t[1]+1,t[2]+1); printf("\n"); };
  pr("I6 mode1",a6); pr("I6 mode2",b6); pr("I6 mode3",c6); pr("J mode1",a12); pr("J mode2",b12); pr("J mode3",c12);
  array<LL,27> U{},Z{}; for(int i=0;i<3;i++) U[i*13]=1;
  int zs[6][3]={{0,0,2},{0,2,0},{2,0,0},{1,1,2},{1,2,1},{2,1,1}}; for(auto&e:zs) Z[e[0]*9+e[1]*3+e[2]]=1;
  LL I6U=contract<LL>(U,a6,b6,c6,6,redZ), I6Z=contract<LL>(Z,a6,b6,c6,6,redZ);
  LL JU=contract<LL>(U,a12,b12,c12,12,redZ), JZ=contract<LL>(Z,a12,b12,c12,12,redZ);
  printf("exact: I6(U3)=%s  J(U3)=%s  I6(Z0)=%s  J(Z0)=%s\n",s128(I6U).c_str(),s128(JU).c_str(),s128(I6Z).c_str(),s128(JZ).c_str());
  LL FU=I6Z*I6Z*JU - JZ*I6U*I6U;
  printf("F = I6(Z0)^2 J - J(Z0) I6^2 :  F(U3) = %s\n",s128(FU).c_str());
  // sanity: F on random tangent sums mod p
  int zero=0;
  for(int r=0;r<5;r++){ array<LL,27> T{}; for(int t=0;t<2;t++){ ll p[3],pp[3],q[3],qp[3],s[3],sp[3]; for(int i=0;i<3;i++){p[i]=rng()%P;pp[i]=rng()%P;q[i]=rng()%P;qp[i]=rng()%P;s[i]=rng()%P;sp[i]=rng()%P;}
      for(int i=0;i<3;i++)for(int j=0;j<3;j++)for(int k=0;k<3;k++){ ll v=((LL)p[i]*q[j]%P*sp[k] + (LL)p[i]*qp[j]%P*s[k] + (LL)pp[i]*q[j]%P*s[k])%P; T[i*9+j*3+k]=(T[i*9+j*3+k]+v)%P; } }
    ll i6=(ll)contract<LL>(T,a6,b6,c6,6,redP), j=(ll)contract<LL>(T,a12,b12,c12,12,redP);
    ll i6z=redP((ll)(I6Z%P)), jz=redP((ll)(JZ%P));
    ll F=redP((LL)i6z*i6z%P*j - (LL)jz*i6%P*i6%P); if(F==0) zero++; }
  printf("F mod p vanished at %d of 5 random sums of two tangent vectors\n",zero);
}
