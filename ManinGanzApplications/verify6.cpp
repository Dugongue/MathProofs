#include <iostream>
#include <vector>
#include <algorithm>
#include <cstdint>
using U=uint64_t;
int main() {
 const U p=47, m=p*p*p*p*p*p, n=(m+63)/64;
 std::vector<U> a(n), b(n);
 a[0]=1;
 std::vector<U> w{1};
 for(U r=1;r<=37;r++) w.push_back((p-r)*w.back()%m);
 // Reversing the order and removing the alternating signs translates the subset sum set.
 std::reverse(w.begin(),w.end());
 for(U h:w){
    b=a;
    auto add=[&](U i,U value){
       U s=i%64, k=i/64;
       b[k]|=value<<s;
       if(s && k+1<n) b[k+1]|=value>>(64-s);
       if(i+64>m) b[0]|=value>>(m-i);
    };
    for(U i=0;i<n;i++) add((i*64+h)%m,a[i]);
    b.back()&=(1ULL<<(m%64))-1;
    a.swap(b);
 }
 for(U i=0;i+1<n;i++) if(a[i]!=~U(0)) return 1;
 if(a.back()!=(1ULL<<(m%64))-1) return 1;
 std::cout<<"Independent cover verified "<<m<<std::endl;
}
