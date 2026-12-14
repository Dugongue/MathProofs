// Enumerate primitive cyclic cuts of 3x^3+4y^3+5z^3=0.
// C++17.  Argument H, 1 <= H <= 1000000.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
#include <numeric>
#include <cstdlib>
using namespace std;
using I = long long;
struct E {
    I x,y;
    E operator*(E b) const {return {x*b.x-y*b.y,x*b.y+y*b.x-y*b.y};}
    E bar() const {return {x-y,-y};}
    I norm() const {return x*x-x*y+y*y;}
};
I cube(I n){ return n*n*n; }
vector<int> factor;
vector<E> prime;
E generator(int p){
    if(prime[p].x) return prime[p];
    // 4p = u^2 + 3v^2
    int u=0;
    int v=0;
    while(3*(v+1)*(v+1)<=4*p) ++v;
    for(;v>=0;--v){
        while(u*u+3*v*v<4*p) ++u;
        if(u*u+3*v*v==4*p && (u+v)%2==0)
           return prime[p]={(u+v)/2,v};
    }
    abort();
}
vector<E> reps(int n){
    vector<E> a={{1,0}};
    while(n>1){
        int p=factor[n],k=0;
        while(n%p==0) n/=p,++k;
        if(p==3 || (p%3==2 && k%2))return {};
        if(p%3==2){
            for(int i=0;i<3*k/2;++i)
                 for(auto &u:a) u=u*E{p,0};
        }else{
            E t=generator(p);
            vector<E> b;
            for(int i=0;i<=3*k;i++){
                E r={1,0};
                for(int j=0;j<3*k;j++)r=r*(j<i?t:t.bar());
                for(auto u:a) b.push_back(u*r);
            }
            a.swap(b);
        }
    }
    return a;
}
bool allowedA(int n){
    if(n%2==0 || n%5==0)return false;
    while(n>1){
        int p=factor[n],k=0;
        while(n%p==0)n/=p,++k;
        if(p%3==2 && k%2)return false;
    }
    return true;
}
struct Point {I x,y,n;};
int main(int argc,char**argv){
    if(argc!=2)return 2;
    int h=atoi(argv[1]);
    if(h<1 || h>1000000)return 2;
    factor.resize(h+1);prime.resize(h+1);
    for(int i=2;i<=h;i++)if(!factor[i])
        for(int j=i;j<=h;j+=i)factor[j]=i;
    vector<Point> B,C;
    for(int i=1;i<=h/4;i++){
        for(E r:reps(i)){
            int j=0;
            while((r.x-1)%3 || r.y%3){
                if(++j>5)abort();
                r=r*E{0,-1};
            }
            assert(r.norm()==cube(i));
            if(i%5 && r.y>=0)B.push_back({(4*r.x-1)/3,4*r.y/3,i});
            if(i<=h/5 && i%2)C.push_back({(5*r.x+1)/3,5*r.y/3,i});
        }
    }
    int mask=1;
    while(mask<=h/3)mask*=2;
    --mask;
    vector<int> A(mask+1);
    int na=0;
    for(int i=1;i<=h/3;i++)if(allowedA(i)){
        assert(!A[cube(i)&mask]);
        A[cube(i)&mask]=i;
        ++na;
    }
    cerr<<"height "<<h<<" A "<<na<<" B "<<B.size()<<" C "<<C.size()
        <<" pairs "<<I(B.size())*C.size()<<endl;
    I hits=0;
    for(size_t k=0;k<C.size();k+=8192){
        size_t end=min(k+8192,C.size());
        for(auto b:B)for(size_t j=k;j<end;j++){
            auto c=C[j];
            I x=b.x+c.x,y=b.y+c.y;
            I t=x*x-x*y+y*y;
            int a=A[t&mask];
            if(a && cube(a)==t && gcd(3LL*a,gcd(4*b.n,5*c.n))==1){
                cout<<"hit "<<3*a<<" "<<4*b.n<<" "<<5*c.n<<endl;
                ++hits;
            }
        }
    }
    cout<<"hits (with multiplicity) "<<hits<<endl;
}
