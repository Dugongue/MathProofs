#include <iostream>
#include <vector>
#include <stdexcept>
using namespace std;
using Z = long long;
void check(Z d, Z Q) {
    vector<char> prime(Q+1,1);
    prime[0]=prime[1]=0;
    for(Z i=2;i*i<=Q;i++) if(prime[i])
        for(Z j=i*i;j<=Q;j+=i) prime[j]=0;
    vector<int> prev(Q+1);
    for(int i=2;i<=Q;i++) prev[i]=prime[i]?i:prev[i-1];
    vector<Z> den;
    for(Z q=Q;q>=2;q--) if(prime[q]) {

        den.push_back(q);
    }
    Z previous=0;
    for(Z q: den) if(q<Q && q>3 && prime[q-2]) { previous=q; break; }
    if(!(previous<2*d && 2*d<Q && Q<2*previous)) throw logic_error("range");
    Z a=0,b=1,count=0,shortSteps=0;
    while((b-a)*Q>2*b){
        Z c=a,e=b;
        for(Z q: den){
            Z p=(__int128)(a*Q+2*b)*q/(b*Q);
            p=prev[p];
            if(p>=2 && prime[p] && p*e>c*q){
                c=p; e=q;
                if((__int128)Q*(c*b-a*e)>=b*e) break;
            }
        }
        if(c*b<=a*e || (__int128)Q*(c*b-a*e)>2*b*e) { cerr<<a<<"/"<<b<<endl; throw logic_error("gap"); }
        shortSteps+=((__int128)Q*(c*b-a*e)<b*e);
        a=c; b=e; count++;
    }
    cout<<d<<" "<<Q<<" "<<previous<<" "<<count<<" "<<shortSteps<<" "<<a<<"/"<<b<<endl;
}
int main(){
    check(10000,20023);
    check(100000,200383);
    check(1000000,2000083);
    check(10000000,20000161);
}
