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
    for(;n;n/=2,x=x*x%p) if(n&1) r=r*x%p;
    return r;
}
// All residue pairs with a compatible reduced orbit. q > 3.
vector<vector<int>> orbits(int q,int n) {
    assert(prime(q)&&q>3);
    vector<vector<int>> a;
    vector<int> f(q);
    for(int c=0;c<q;c++){
    for(int x=0;x<q;x++) f[x]=(x*x+c)%q;
    for(int x=0;x<q;x++){
        int u=x;
        for(int j=0;j<n;j++)u=f[u];
        if(u!=x)continue;
        vector<int> v;
        int m=0,y=x,mu=1;
        do {
            v.push_back(y);
            mu=mu*2*y%q;
            y=(y*y+c)%q;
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
using row=array<int,12>;
// On each cyclic orbit of pairs omit one coordinate.
struct Test {
 int q,l;
 vector<row> targets, dictionary;
 vector<int> inv;
 Test(int p):q(p),l((p-1)/2),inv(l){
   auto log=logs(q,l);
   for(int j=1;j<l;j++)inv[j]=power(j,l-2,l);
   for(auto v:orbits(q,6)){
      row a{};
      int k=0;
      for(int d=1;d<=3;d++) for(int i=0;i<(d==3?2:5);i++){
         int c=log[(v[i]+v[(i+d)%6])%q];
         assert(c>=0); a[k++]=c;
      }
      targets.push_back(a);
   }
   for(int v:words(6)){
      row a{};
      int k=0;
      for(int d=1;d<=3;d++)for(int i=0;i<(d==3?2:5);i++)
         a[k++]=(l+exponent(v,i,i+d,6))%l;
      dictionary.push_back(a);
   }
 }
 bool hit(unsigned mask)const{
   row a[12];
   int m=0;
   for(unsigned b=mask;b;b&=b-1)a[m++]=dictionary[__builtin_ctz(b)];
   int rk=0, piv[12];
   bool used[12]={};
   for(int j=0;j<12&&rk<m;j++){
      int t=rk;
      while(t<m&&!a[t][j])t++;
      if(t==m)continue;
      swap(a[t],a[rk]);
      int u=inv[a[rk][j]];
      for(int i=j;i<12;i++)a[rk][i]=u*a[rk][i]%l;
      for(int h=0;h<m;h++) if(h!=rk&&a[h][j]){
         int w=l-a[h][j];
         for(int i=j;i<12;i++)a[h][i]=(a[h][i]+w*a[rk][i])%l;
      }
      used[j]=true;piv[rk++]=j;
   }
   int equation[12][12],num=0;
   for(int j=0;j<12;j++) if(!used[j]){
      for(int h=0;h<rk;h++)equation[num][h]=a[h][j];
      equation[num++][rk]=j;
   }
   for(const row& z:targets){
      bool ok=true;
      for(int j=0;j<num;j++){
         int w=-z[equation[j][rk]];
         for(int h=0;h<rk;h++) w+=z[piv[h]]*equation[j][h];
         if(w%l){ok=false;break;}
      }
      if(ok)return true;
   }
   return false;
 }
};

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
bool test(int q,int n,vector<int>S,int B){
 auto log=logs(q,3);
 int k=B;
 for(int p:S){assert(p!=q); if(log[p%q]==0)k--;}
 cout<<"n="<<n<<" q="<<q<<" k="<<k<<flush;
 assert(k>=0&&k<=4);
 vector<pair<int,int>> pairs;
 for(int d=1;2*d<=n;d++)for(int i=0;i<(2*d==n?n/2-1:n-1);i++)
    pairs.push_back({i,(i+d)%n});
 assert(pairs.size()<=32);
 vector<u64> C{0};
 for(int v:words(n)){
    int t=0;u64 x=0;
    for(auto [i,j]:pairs)x|=digit(exponent(v,i,j,n),t++);
    C.push_back(x);C.push_back(negate3(x));
 }
 unordered_set<u64> M;
 if(k>=2){for(u64 a:C)for(u64 b:C)M.insert(sum3(a,b));}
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
bool five(int q,vector<int>S,int B){
 auto log=logs(q,5);
 int k=B;
 for(int p:S){assert(p!=q); if(log[p%q]==0)k--;}
 cout<<"n=7 q="<<q<<" k="<<k<<flush;
 assert(k>=0&&k<=4);
 vector<pair<int,int>> pairs;
 for(int d=1;d<=3;d++)for(int i=0;i<6;i++)
    pairs.push_back({i,(i+d)%7});
 using A=array<int,18>;
 vector<A> C{A{}};
 for(int v:words(7))for(int a=1;a<5;a++){
    int t=0;A x{};
    for(auto [i,j]:pairs)x[t++]=(a*exponent(v,i,j,7)+5)%5;
    C.push_back(x);
 }
 auto key=[](const A&a){
  u64 z=0;
  for(int x:a)z=z*5+x;
  return z;
 };
 vector<A>M;
 unordered_set<u64> seen;
 for(auto &a:C)for(auto &b:C){
   A x{};
   for(int i=0;i<18;i++)x[i]=(a[i]+b[i])%5;
   if(seen.insert(key(x)).second)M.push_back(x);
 }
 auto cand=orbits(q,7);
 int checked=0;
 for(auto v:cand){
   if(v[0]!=*min_element(v.begin(),v.end()))continue;
   int t=0;A z{};
   for(auto [i,j]:pairs){
     int a=log[(v[i]+v[j])%q];
     assert(a>=0);z[t++]=a;
   }
   checked++;
   for(auto &x:M){
     A y{};
     for(int i=0;i<18;i++)y[i]=(z[i]+x[i])%5;
     if(seen.count(key(y))){cout<<" hit"<<endl;return false;}
   }
 }
 cout<<" pass "<<cand.size()<<" "<<checked<<" "<<M.size()<<endl;
 return true;
}
void six(){
 int b=10;vector<Test> tests;
 for(int q:{47,59,83,107,167,179,227,263,347,359,383,467,479,503,563,587,719,839,863}){
   tests.emplace_back(q);
   cout<<q<<" "<<tests.back().targets.size()<<" | ";
 }
 cout<<endl;
 auto W=words(6);
 int perm[27];
 assert(W.size()==27);
 for(int i=0;i<27;i++){
    int v=(W[i]>>1)|((W[i]&1)<<5);
    if(v&1)v^=63;
    perm[i]=find(W.begin(),W.end(),v)-W.begin();assert(perm[i]<27);
 }
 int count=0,raw=0;
 int hist[25]={};
 for(unsigned mask=(1u<<b)-1;mask<(1u<<27);){
    unsigned old=mask,low=mask&-mask,tmp=mask+low;
    mask=tmp+(((tmp^mask)/low)>>2); raw++;
    unsigned r=old;
    bool canon=true;
    for(int j=0;j<5;j++){
        unsigned nxt=0;
        for(unsigned t=r;t;t&=t-1)nxt|=1u<<perm[__builtin_ctz(t)];
        if(nxt<old){canon=false;break;}
        r=nxt;
    }
    if(!canon)continue;
    count++;
    int bad=3,index=0;
    for(auto& t:tests){
       index++;
       if(!t.hit(old)&&++bad>b)break;
    }
    if(bad<=b){cout<<"survivor "<<old<<endl;assert(false);}
    hist[index]++;
 }
 assert(raw==8436285 && count==1406427);
 cout<<raw<<" "<<count<<" ";
 for(int j=0;j<=int(tests.size());j++)cout<<hist[j]<<" ";
 cout<<endl;
}

// Standard good reduction alternatives for lengths 6 through 514.
void reductions(){
 map<int,vector<int>> S;
 for(int n=6;n<=514;n++)S[n]={2};
 for(int p=3;p<=59;p++)if(prime(p)){
   set<int> allowed;
   for(int c=0;c<p;c++)for(int x=0;x<p;x++){
      int y=x,mu=1;
      for(int m=1;m<=p;m++){
        mu=mu*2*y%p;
        y=(y*y+c)%p;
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
   for(int n=6;n<=514;n++)if(!allowed.count(n))S[n].push_back(p);
 }
 for(int n=6;n<=514;n++)if(S[n].size()<=9){
    cout<<"length "<<n<<" forced";
    for(int p:S[n])cout<<" "<<p;
    cout<<endl;assert(n<=9);
 }
 assert(S[6]==vector<int>({2,3,5}));
 assert(S[7]==vector<int>({2,3,5,7,11,13,17,23}));
 assert(S[8]==vector<int>({2,3,7,11,19,23}));
 assert(S[9]==vector<int>({2,3,5,7,11,13,17,23,29}));
}
int main(){
 reductions();
 vector<int>S={2,3,5,7,11,13,17,23};
 assert(five(9781,S,9));
 assert(five(10111,S,9));
 S={2,3,7,11,19,23};
 for(int p:{2383,2767,1087,727}){
    assert(test(p,8,S,9));
    S.push_back(p);
 }
 assert(test(3541,9,{2,3,5,7,11,13,17,23,29},9));
 six();
 cout<<"All exclusions passed."<<endl;
}
