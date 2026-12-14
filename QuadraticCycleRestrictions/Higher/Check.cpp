#ifdef NDEBUG
#error Assertions must be enabled.
#endif
#include <map>
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;

bool prime(int q) {
    if(q<2) return false;
    for(int j=2;j*j<=q;++j) if(q%j==0) return false;
    return true;
}
int power(int x,int n,int p) {
    int r=1;
    for(;n;n/=2,x=1LL*x*x%p) if(n&1) r=1LL*r*x%p;
    return r;
}
// All residue pairs with a compatible reduced orbit. q > 3.
vector<vector<int>> orbits(int q,int n) {
    assert(prime(q)&&q>3);
    vector<vector<int>> a;
    vector<int> f(q);
    for(int c=0;c<q;c++){
    for(int x=0;x<q;x++) f[x]=(1LL*x*x+c)%q;
    for(int x=0;x<q;x++){
        int u=x;
        for(int j=0;j<n;j++)u=f[u];
        if(u!=x)continue;
        vector<int> v;
        int m=0,y=x,mu=1;
        do {
            v.push_back(y);
            mu=2LL*mu*y%q;
            y=(1LL*y*y+c)%q;
            m++;
        }while(y!=x && m<n);
        if(y!=x || n%m) continue;
        if(m<n) {
            int r=n/m;
            if(power(mu,r,q)!=1)continue;
            bool exact=true;
            for(int i=1;i<r;i++) if(power(mu,i,q)==1)exact=false;
            if(!exact)continue;
        }
        while((int)v.size()<n)v.push_back(v[v.size()-m]);
        a.push_back(v);
    }
    }
    return a;
}
vector<int> logs(int q,int l){
    assert(prime(l)&&(q-1)%(2*l)==0);
    int d=(q-1)/l, g=2;
    while(power(g,d,q)==1)g++;
    vector<int> t(q,-1),log(q,-1);
    for(int i=0;i<l;i++)t[power(g,d*i,q)]=i;
    for(int j=1;j<q;j++){
        log[j]=t[power(j,d,q)];
        assert(log[j]>=0);
    }
    assert(log[q-1]==0);
    return log;
}
int bit(int v,int i,int n){return v>>(i%n)&1;}
int common(int v,int i,int j,int n){
    for(int k=0;k<n;k++) if(bit(v,i+k,n)!=bit(v,j+k,n))return k;
    return n;
}
vector<int> words(int n){
    vector<int>s;
    for(int v=0;v<(1<<n);v+=2){
        bool ok=true;
        for(int i=1;i<n;i++) if(common(v,0,i,n)==n)ok=false;
        if(ok)s.push_back(v);
    }
    return s;
}
int exponent(int v,int i,int j,int n){
    return common(v,i+1,j+1,n)-common(v,i,j,n);
}
using u64=uint64_t;
// low 32 bits marks 1, high 32 bits marks 2.
u64 sum3(u64 x,u64 y){
 uint32_t a=x,b=x>>32,c=y,d=y>>32;
 uint32_t z=~(a|b),w=~(c|d);
 return ((z&c)|(w&a)|(b&d)) | (u64((z&d)|(w&b)|(a&c))<<32);
}
u64 negate3(u64 x){return x>>32 | x<<32;}
u64 digit(int a,int i){
 int b=(a+30)%3;
 return b?u64(1)<<(i+32*(b-1)):0;
}
void reductions(){
 map<int,vector<int>> S;
 for(int n=6;n<=12656;n++)S[n]={2};
 for(int p=3;p<=113;p++)if(prime(p)){
   set<int> allowed;
   for(int c=0;c<p;c++)for(int x=0;x<p;x++){
      int y=x,mu=1;
      for(int m=1;m<=p;m++){
        mu=2LL*mu*y%p;
        y=(1LL*y*y+c)%p;
        if(x!=y)continue;
        allowed.insert(m);
        if(mu){
          int r=1;
          while(power(mu,r,p)!=1)r++;
          allowed.insert(m*r);
          if(p==3){
            if(3*m*r>=6)assert(c==0&&x==1&&m==1&&mu==2);
            allowed.insert(3*m*r);
          }
        }
        break;
      }
   }
   if(p==3){
      assert(allowed.count(6)&&*allowed.rbegin()==6);
      allowed.erase(6); // Taylor argument
   }
   for(int n=6;n<=12656;n++)if(!allowed.count(n))S[n].push_back(p);
 }
 for(int n=6;n<=12656;n++)if(S[n].size()<=11){
    assert(n<=9||n==12);
    cout<<"length "<<n<<" forced";
    for(int p:S[n])cout<<" "<<p;
    cout<<endl;
 }
 assert(S[12]==vector<int>({2,3,5,7,11,17,23,29,31,41,43}));
 assert(S[6]==vector<int>({2,3,5}));
 assert(S[7]==vector<int>({2,3,5,7,11,13,17,23}));
 assert(S[8]==vector<int>({2,3,7,11,19,23}));
 assert(S[9]==vector<int>({2,3,5,7,11,13,17,23,29}));
}

// Twenty lanes of three bits each. Remove each raw digit 8 before
// testing the high bit together with either low bit for digits 5 to 7.
const u64 units=0x1249249249249249ULL;
u64 sum5(u64 x,u64 y){
 u64 both=(x&y)>>2&units;
 u64 z=x+y-5*both;
 u64 ge=(z>>2)&(z|(z>>1))&units;
 return z-5*ge;
}
struct Block {
 using Support=set<int>;
 using Candidates=set<Support>;
 int l,n; vector<pair<int,int>> pairs;
 vector<int> W{0};
 vector<u64> C{0};
 struct Triple { u64 key; int next,i,j,k; };
 vector<Triple> T;
 vector<int> hash;
 u64 add(u64 a,u64 b)const{return l==3?sum3(a,b):sum5(a,b);}
 // Hash is an index only. Compare full keys in the bucket.
 int pos(u64 x)const{return int((x*11995408973635179863ULL)>>42);}
 u64 symbol(int x,int i)const{return l==3?digit(x,i):u64((x+50)%5)<<(3*i);}
 Block(int n,int l):l(l),n(n),hash(1<<22,-1){
  for(int d=1;2*d<=n;d++)for(int i=0;i<(2*d==n?n/2-1:n-1);i++)pairs.push_back({i,(i+d)%n});
  assert(pairs.size()<=(l==3?32:20));
  for(int v:words(n))for(int a=1;a<l;a++){
   u64 x=0;int t=0;
   for(auto [i,j]:pairs)x|=symbol(a*exponent(v,i,j,n),t++);
   W.push_back(v); C.push_back(x);
  }
  assert(C.size()<260);
  T.reserve(2920000);
  for(int i=0;i<int(C.size());i++)for(int j=i;j<int(C.size());j++)for(int k=j;k<int(C.size());k++){
   u64 x=add(C[i],add(C[j],C[k]));int z=pos(x);
   T.push_back({x,hash[z],i,j,k});hash[z]=(int)T.size()-1;
  }
 }
 Candidates check(int q,const vector<int>& S,int smax){
  assert(find(S.begin(),S.end(),q)==S.end());
  auto log=logs(q,l);
  vector<int> act;
  for(int p:S) if(log[p%q]!=0)act.push_back(p);
  int k=int(act.size())+smax-int(S.size());
  assert(k==5);
  cout<<n<<" q="<<q<<" active";for(auto p:act)cout<<" "<<p;cout<<flush;
  auto cand=orbits(q,n);
  Candidates out;
  int tested=0,raw=0,small=6;
  for(auto&v:cand){
   if(v[0]!=*min_element(v.begin(),v.end()))continue;
   u64 z=0;int t=0;
   for(auto [i,j]:pairs){
    int a=log[(v[i]+v[j])%q];assert(a>=0);
    z|=symbol(a,t++);
   }
   tested++;
   for(int i=0;i<int(C.size());i++)for(int j=i;j<int(C.size());j++){
    u64 x=add(z,add(C[i],C[j]));
    for(int r=hash[pos(x)];r!=-1;r=T[r].next){
     auto &f=T[r];
     if(f.key!=x)continue;
     // target + first + second = sum of a triple. Negation keeps
     // each word and changes only its scalar. Restore all rotations.
     Support U{W[i],W[j],W[f.i],W[f.j],W[f.k]};U.erase(0);
     small=min(small,(int)U.size());raw++;
     for(int it=0;it<n;it++){
      out.insert(U);Support N;
      for(int w:U){int v=(w>>1)|((w&1)<<(n-1));if(v&1)v^=(1<<n)-1;N.insert(v);}
      U=N;
     }
    }
   }
  }
  cout<<" targets="<<tested<<" raw="<<raw<<" small="<<small<<" sets="<<out.size()<<endl;
  return out;
 }
 int compare(const Candidates&A,const Candidates&B){
  int best=11;
  for(auto&x:A)for(auto&y:B){
   int score=0;
   for(int w:y)if(x.count(w))score++;
   best=min(best,int(x.size()+y.size())-score);
  }
  cout<<"min union "<<best<<endl;
  return best;
 }
};
bool test(int q,int n,vector<int>S,int B){
 auto log=logs(q,3);
 int k=B;
 for(int p:S){assert(p!=q); if(log[p%q]==0)k--;}
 cout<<"n="<<n<<" q="<<q<<" k="<<k<<flush;
 assert(k>=0&&k<=4);
 vector<pair<int,int>> pairs;
 for(int d=1;2*d<=n;d++)for(int i=0;i<(2*d==n?n/2-1:n-1);i++)
    pairs.push_back({i,(i+d)%n});
 if(pairs.size()>32)pairs.resize(32);
 vector<u64> C{0};
 for(int v:words(n)){
    int t=0;u64 x=0;
    for(auto [i,j]:pairs)x|=digit(exponent(v,i,j,n),t++);
    C.push_back(x);C.push_back(negate3(x));
 }
 unordered_set<u64> M;
 if(k>=2){M.reserve(C.size()*(C.size()+1)/2);for(u64 a:C)for(u64 b:C)M.insert(sum3(a,b));}
 else if(k==1)M.insert(C.begin(),C.end());
 else M.insert(0);
 auto cand=orbits(q,n);
 int checked=0;
 for(auto v:cand){
   bool keep=true;
   for(int j=1;j<n;j++)if(v[j]<v[0])keep=false;
   if(!keep)continue;
   int t=0;u64 z=0;
   for(auto [i,j]:pairs){
     int a=log[(v[i]+v[j])%q];
     assert(a>=0);z|=digit(a,t++);
   }
   bool hit=M.count(z)>0;
   if(k==3)for(u64 x:C)if(M.count(sum3(z,x))){hit=true;break;}
   if(k==4)for(u64 x:M)if(M.count(sum3(z,x))){hit=true;break;}
   checked++;
   if(hit){cout<<" hit"<<endl;return false;}
 }
 cout<<" pass "<<cand.size()<<" "<<checked<<" "<<M.size()<<endl;
 return true;
}

int main(){
 for(int i=0;i<18;i++)for(int a=0;a<5;a++)for(int b=0;b<5;b++)assert(sum5(u64(a)<<(3*i),u64(b)<<(3*i))==(u64((a+b)%5)<<(3*i)));
 reductions();
 vector<int> S={2,3,5,7,11,13,17,23};
 {Block b(7,5);
 auto a=b.check(9781,S,10),d=b.check(10111,S,10),e=b.check(16901,S,10);
 assert(b.compare(a,d)==8&&b.compare(a,e)==8&&b.compare(d,e)==7);
 for(auto&U:a)assert(U.size()==5);
 assert(power(16901%9781,1956,9781)==1);
 S.push_back(9781);
 S.push_back(10111);assert(test(2767,7,S,10));
 S.back()=16901;assert(test(5659,7,S,10));}
 S={2,3,7,11,19,23};
 {Block b(8,3);
 auto a=b.check(2767,S,10),d=b.check(12391,S,10);
 assert(b.compare(a,d)==7);
 for(auto&U:a)assert(U.size()==5);
 assert(power(12391%2767,922,2767)==1);
 S.push_back(2767);
 for(int p:{2383,1087,2671,271}){assert(test(p,8,S,10));S.push_back(p);}}
 S={2,3,5,7,11,13,17,23,29};
 for(int p:{11821,3541,1087}){assert(test(p,9,S,11));S.push_back(p);}
 S={2,3,5,7,11,17,23,29,31,41,43};
 assert(test(24571,12,S,11));
 cout<<"Exclusions verified."<<endl;
}
