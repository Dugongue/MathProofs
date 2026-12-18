// Sound P/N certification for 2-heap invariant games on a box [0,B]^2.
// Options leaving the box are "unknown". A position is certified N if some
// in-box option is certified P; certified P if every option is in the box and
// certified N. Iterate to the least fixed point. Uncertified positions are
// printed '.', P as 'P', N as 'n'. Enumeration only.
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <cstring>
int main(int argc,char**argv){
  if(argc<3){fprintf(stderr,"usage: box2 B mx1 my1 mx2 my2 ...\n");return 1;}
  int B=atoi(argv[1]); std::vector<int> mx,my;
  for(int i=2;i+1<argc;i+=2){mx.push_back(atoi(argv[i]));my.push_back(atoi(argv[i+1]));}
  int n=mx.size(); int W=B+1;
  std::vector<char> st(W*W,0); // 0 unknown,1 P,2 N
  bool ch=true;
  while(ch){ch=false;
    for(int x=0;x<=B;x++)for(int y=0;y<=B;y++){int id=x*W+y; if(st[id])continue;
      bool allN=true,someP=false;
      for(int k=0;k<n;k++){int a=x+mx[k],b=y+my[k]; if(a<0||b<0)continue;
        if(a>B||b>B){allN=false;continue;}
        char s=st[a*W+b]; if(s==1)someP=true; if(s!=2)allN=false;}
      if(someP){st[id]=2;ch=true;} else if(allN){st[id]=1;ch=true;}
    }}
  int show=B<60?B:60; long cP=0,cN=0,cU=0;
  for(int x=0;x<=B;x++)for(int y=0;y<=B;y++){char s=st[x*W+y]; if(s==1)cP++; else if(s==2)cN++; else cU++;}
  printf("certified P=%ld N=%ld uncertified=%ld (box %d)\n",cP,cN,cU,B);
  for(int y=show;y>=0;y--){for(int x=0;x<=show;x++){char s=st[x*W+y];putchar(s==1?'P':s==2?'n':'.');}putchar('\n');}
}
