// Sanity check (enumeration-only): conjugation action of B3 = <s1,s2> on the kernel
// N = ker(B4 -> B3, s1,s3 -> s1, s2 -> s2), using Artin's faithful action of B4 on F4.
// z = s1 s3^{-1}, w = s2 z s2^{-1}. Tests candidate formulas by comparing automorphisms.
#include <cstdio>
#include <vector>
#include <string>
#include <map>
using namespace std;
typedef vector<int> W; // letters +-1..+-4
static W red(const W&a){W r;for(int x:a){if(!r.empty()&&r.back()==-x)r.pop_back();else r.push_back(x);}return r;}
static W inv(const W&a){W r;for(int i=(int)a.size()-1;i>=0;i--)r.push_back(-a[i]);return r;}
static W cat(const W&a,const W&b){W r=a;r.insert(r.end(),b.begin(),b.end());return red(r);}
typedef vector<W> Aut; // images of x1..x4
static W apply(const Aut&f,const W&w){W r;for(int x:w){W im=x>0?f[x-1]:inv(f[-x-1]);r.insert(r.end(),im.begin(),im.end());}return red(r);}
static Aut comp(const Aut&f,const Aut&g){Aut h(4);for(int i=0;i<4;i++)h[i]=apply(f,g[i]);return h;} // f o g
static Aut id(){Aut h(4);for(int i=0;i<4;i++)h[i]=W{i+1};return h;}
static Aut gen(int s){ // s = +-i
  int i=s>0?s:-s;Aut h=id();
  if(s>0){h[i-1]=W{i,i+1,-i};h[i]=W{i};}
  else{h[i-1]=W{i+1};h[i]=W{-(i+1),i,i+1};}
  return h;}
// braid word -> automorphism, right action convention: word b1 b2 ... acts as gen(b1) o gen(b2) o ...
static Aut br(const vector<int>&b){Aut h=id();for(int s:b)h=comp(h,gen(s));return h;}
static bool eq(const Aut&f,const Aut&g){for(int i=0;i<4;i++)if(f[i]!=g[i])return false;return true;}
static vector<int> bi(const vector<int>&b){vector<int> r;for(int i=(int)b.size()-1;i>=0;i--)r.push_back(-b[i]);return r;}
static vector<int> bc(vector<int>a,const vector<int>&b){a.insert(a.end(),b.begin(),b.end());return a;}
int main1(){
  // check braid relations
  printf("s1s2s1=s2s1s2: %d\n",eq(br({1,2,1}),br({2,1,2})));
  printf("s2s3s2=s3s2s3: %d\n",eq(br({2,3,2}),br({3,2,3})));
  printf("s1s3=s3s1: %d\n",eq(br({1,3}),br({3,1})));
  vector<int> z={1,-3}, w=bc(bc({2},z),{-2});
  vector<int> zi=bi(z), wi=bi(w);
  // candidates for s2 w s2^-1
  vector<int> s2ws2=bc(bc({2},w),{-2});
  printf("s2 z s2^-1 = w: %d\n",eq(br(bc(bc({2},z),{-2})),br(w)));
  printf("s2 w s2^-1 = w z^-1 w: %d\n",eq(br(s2ws2),br(bc(bc(w,zi),w))));
  printf("s2 w s2^-1 = w z w^-1... : %d\n",eq(br(s2ws2),br(bc(bc(w,z),wi))));
  printf("s2 w s2^-1 = z^-1 w z... : %d\n",eq(br(s2ws2),br(bc(bc(zi,w),z))));
  // s1 action
  vector<int> s1ws1=bc(bc({1},w),{-1});
  printf("s1 z s1^-1 = z: %d\n",eq(br(bc(bc({1},z),{-1})),br(z)));
  printf("s1 w s1^-1 = w z^-1 ... : %d\n",eq(br(s1ws1),br(bc(w,zi))));
  printf("s1 w s1^-1 = z w ... : %d\n",eq(br(s1ws1),br(bc(z,w))));
  printf("s1 w s1^-1 = z^-1 w ... : %d\n",eq(br(s1ws1),br(bc(zi,w))));
  printf("s1 w s1^-1 = w z ... : %d\n",eq(br(s1ws1),br(bc(w,z))));
  printf("s1 w s1^-1 = z w z^-1 ... : %d\n",eq(br(s1ws1),br(bc(bc(z,w),zi))));
  printf("s1 w s1^-1 = z^-1 w z ... : %d\n",eq(br(s1ws1),br(bc(bc(zi,w),z))));
  // brute force: search words in z,w of length <=4 equal to s2 w s2^-1 and s1 w s1^-1
  vector<vector<int>> L={z,zi,w,wi};const char* nm[4]={"z","Z","w","W"};
  for(int t=0;t<2;t++){Aut target=br(t?s2ws2:s1ws1);
    for(int len=1;len<=4;len++){int tot=1;for(int k=0;k<len;k++)tot*=4;
      for(int c=0;c<tot;c++){int cc=c;vector<int> b;string s;for(int k=0;k<len;k++){int d=cc%4;cc/=4;b=bc(b,L[d]);s+=nm[d];}
        if(eq(br(b),target)){printf("%s w %s^-1 = %s\n",t?"s2":"s1",t?"s2":"s1",s.c_str());}}}}
return 0;}
// (appended) print the Artin images of both sides of s2^2 z s2^-2 = w z^-1 w
struct P{ static void pr(const Aut&f){for(int i=0;i<4;i++){printf("  x%d ->",i+1);for(int x:f[i])printf(" %s%d",x>0?"x":"X",x>0?x:-x);printf("\n");}} };
int main2(){ vector<int> z={1,-3}; vector<int> w=bc(bc({2},z),{-2});
  P::pr(br(bc(bc({2,2},z),{-2,-2}))); printf("--\n"); P::pr(br(bc(bc(w,bi(z)),w))); return 0; }
int main(){main1();main2();}
