// Sanity check (enumeration only): balance constants of 23-point width-two posets
// from arXiv 2612.29035 (poset Q, ladders with broken rungs).
// Elements 0..n-1; even labels one chain, odd labels the other.
#include <cstdio>
#include <vector>
#include <cstring>
typedef unsigned long long u64;
typedef __int128 i128;
static int n;
static bool lt[64][64];
static void closure(){ /* relations only go upward in label: i<j implies i<j numerically */ unsigned long long R[64]; for(int i=n-1;i>=0;i--){ R[i]=0; for(int j=i+1;j<n;j++) if(lt[i][j]) R[i]|=(1ULL<<j)|R[j]; } for(int i=0;i<n;i++)for(int j=0;j<n;j++) lt[i][j]=(R[i]>>j)&1; }
static void build_ladder(unsigned broken){ // rungs i<i+3, i=0..n-4; bit i of broken removes rung i
  memset(lt,0,sizeof lt);
  for(int i=0;i+2<n;i++) lt[i][i+2]=1;
  for(int i=0;i+3<n;i++) if(!((broken>>i)&1)) lt[i][i+3]=1;
}
// returns delta as numerator/denominator (best pair), and whether decomposable
struct Res{ u64 num, den; bool decomp; int bx,by; };
static Res evaluate(){
  int ne=(n+1)/2, no=n/2;
  auto ev=[&](int i){return 2*i;}; auto od=[&](int j){return 2*j+1;};
  // state (i,j): first i evens and first j odds placed. valid iff down-closed.
  static bool ok[40][40]; static u64 F[40][40], B[40][40];
  for(int i=0;i<=ne;i++)for(int j=0;j<=no;j++){
    bool g=true;
    for(int a=0;a<i&&g;a++)for(int b=j;b<no;b++) if(lt[od(b)][ev(a)]) {g=false;break;}
    for(int b=0;b<j&&g;b++)for(int a=i;a<ne;a++) if(lt[ev(a)][od(b)]) {g=false;break;}
    ok[i][j]=g;
  }
  for(int i=0;i<=ne;i++)for(int j=0;j<=no;j++){
    if(!ok[i][j]){F[i][j]=0;continue;}
    if(i==0&&j==0){F[i][j]=1;continue;}
    u64 s=0; if(i>0&&ok[i-1][j]) s+=F[i-1][j]; if(j>0&&ok[i][j-1]) s+=F[i][j-1]; F[i][j]=s;
  }
  for(int i=ne;i>=0;i--)for(int j=no;j>=0;j--){
    if(!ok[i][j]){B[i][j]=0;continue;}
    if(i==ne&&j==no){B[i][j]=1;continue;}
    u64 s=0; if(i<ne&&ok[i+1][j]) s+=B[i+1][j]; if(j<no&&ok[i][j+1]) s+=B[i][j+1]; B[i][j]=s;
  }
  u64 E=F[ne][no];
  Res r; r.num=0; r.den=1; r.bx=r.by=-1;
  // decomposable: some proper ideal (i,j) with every placed element below every unplaced one
  r.decomp=false;
  for(int i=0;i<=ne;i++)for(int j=0;j<=no;j++){ if(!ok[i][j]||i+j==0||i+j==n) continue;
    bool all=true;
    for(int x=0;x<n&&all;x++){ bool px=(x%2==0)?(x/2<i):(x/2<j); if(!px) continue;
      for(int y=0;y<n;y++){ bool py=(y%2==0)?(y/2<i):(y/2<j); if(py) continue; if(!lt[x][y]){all=false;break;} } }
    if(all) r.decomp=true; }
  for(int a=0;a<ne;a++)for(int b=0;b<no;b++){
    int x=ev(a), y=od(b); if(lt[x][y]||lt[y][x]) continue;
    u64 c=0; // x before y: step (a,j)->(a+1,j) with j<=b
    for(int j=0;j<=b;j++) if(ok[a][j]&&ok[a+1][j]) c+=F[a][j]*B[a+1][j];
    u64 m = c<E-c? c:E-c;
    if((i128)m*r.den > (i128)r.num*E){ r.num=m; r.den=E; r.bx=x; r.by=y; }
  }
  return r;
}
static u64 gcd(u64 a,u64 b){while(b){u64 t=a%b;a=b;b=t;}return a;}
int main(){
  n=23;
  // Q = L_{23,1,5,8,9,10,11,14,18} + {8<13, 9<14}
  unsigned brQ=0; int bq[]={1,5,8,9,10,11,14,18}; for(int k:bq) brQ|=1u<<k;
  build_ladder(brQ); lt[8][13]=1; lt[9][14]=1; closure();
  Res q=evaluate(); u64 g=gcd(q.num,q.den);
  printf("Q: delta=%llu/%llu = %.12f pair(%d,%d) decomposable=%d\n",q.num/g,q.den/g,(double)q.num/q.den,q.bx,q.by,(int)q.decomp);
  // Peczarski ladder L_{23,1,5,8,11,14,18}
  unsigned brP=0; int bp[]={1,5,8,11,14,18}; for(int k:bp) brP|=1u<<k;
  build_ladder(brP); closure(); Res p=evaluate(); g=gcd(p.num,p.den);
  printf("Peczarski: delta=%llu/%llu = %.12f decomposable=%d\n",p.num/g,p.den/g,(double)p.num/p.den,(int)p.decomp);
  // scan all ladders with broken rungs on 23 points (20 rungs)
  double best=1; unsigned bestm=0; long cnt=0;
  for(unsigned m=0;m<(1u<<20);m++){
    build_ladder(m); closure(); Res r=evaluate(); if(r.decomp||r.bx<0) continue; cnt++;
    double d=(double)r.num/r.den; if(d<best-1e-15){best=d;bestm=m;}
  }
  printf("scan: %ld indecomposable ladders, min delta=%.12f mask=",cnt,best);
  for(int i=0;i<20;i++) if((bestm>>i)&1) printf("%d,",i); printf("\n");
  return 0;
}
