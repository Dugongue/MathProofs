// g++ -O3 -std=c++17 lift.cpp -o lift
// About 2.7 GB for two bit vectors.
#include <cstdint>
#include <iostream>
#include <vector>
using U=std::uint64_t;
int main(){
    const U p=47, M=p*p*p*p*p*p, N=(M+63)/64;
    const U last=(U(1)<<(M%64))-1;
    std::vector<U> a(N+1), b(N+1);
    a[0]=1;
    U w=1;
    for(U r=0;r<47;r++){
        if(r) w=(M-(w*(p-r))%M)%M;
        U j=(M-w)%M;
        for(U i=0;i<N;i++){
            U q=j/64, s=j%64;
            U val=a[q]>>s;
            if(s) val|=a[q+1]<<(64-s);
            if(j+64>M) val|=a[0]<<(M-j);
            b[i]=a[i]|val;
            j+=64;
            if(j>=M) j-=M;
        }
        b[N-1]&=last;
        a.swap(b);
        if(r>=34){
            U count=0;
            for(U i=0;i<N;i++) count+=__builtin_popcountll(a[i]);
            std::cout<<r+1<<" terms cover "<<count<<" of "<<M<<std::endl;
            if(count==M){
                std::cout<<"Lower bound "<<(M*p-1)/(p-1)-1<<std::endl;
                return 0;
            }
        }
    }
    return 1;
}
