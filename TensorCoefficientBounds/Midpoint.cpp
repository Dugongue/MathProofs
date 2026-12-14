// Midpoint dynamic program. Read n from the command line.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
#include <cstdlib>
using Z = std::int64_t;
struct State {
    Z x, y, s;
    int prev[2];
};

// Class i has counts (x,y) for smaller rows i+1,i+2 modulo three.
// The letter added has omission class a, and smaller row b or c.
Z score(State a, State b, State c, int minor) {
    Z L = (minor == 0 ? b.y - c.y : c.x - b.x) * 4;
    Z q = 2*(b.y-b.x+c.x-c.y-a.s)-1;
    Z base;
    if (q > 0 && L <= q) base = 0;
    else if (L <= 0) base = -2*q*q;
    else if (L >= 2*q) base = L*L-2*q*q;
    else base = 2*(L-q)*(L-q);
    return base;
}

int main(int argc, char** argv) {
    if(argc != 2) return 1;
    int n = std::atoi(argv[1]);
    if(n < 3 || n > 50) return 1;
    std::vector<State> nodes;
    for(int s=0;s<=n;++s) for(int x=0;x<=s;++x) {
        int i = int(nodes.size());
        nodes.push_back({x,s-x,s,{x ? i-s-1 : -1,x<s ? i-s : -1}});
    }
    const int p = int(nodes.size()), d=n+1;
    // Only the previous n+1 slices of the first coordinate are needed.
    std::vector<Z> table((n+2)*p*p), totals(d*d*d,-(Z(1)<<60));
    auto at = [&](int i,int j,int k) -> Z& {
        return table[((i%(n+2))*p+j)*p+k];
    };
    for(int i=0;i<p;++i) for(int j=0;j<p;++j) for(int k=0;k<p;++k) {
        State a=nodes[i], b=nodes[j], c=nodes[k];
        Z best = (i+j+k == 0) ? 0 : -(Z(1)<<60);
        for(int h=0;h<2;++h) {
            int x=a.prev[h], y=b.prev[h], z=c.prev[h];
            if(x>=0) best=std::max(best,at(x,j,k)+score(nodes[x],b,c,h));
            if(y>=0) best=std::max(best,at(i,y,k)+score(nodes[y],c,a,h));
            if(z>=0) best=std::max(best,at(i,j,z)+score(nodes[z],a,b,h));
        }
        at(i,j,k)=best;
        Z& out=totals[(a.s*d+b.s)*d+c.s];
        out=std::max(out,best);
    }
    for(Z x:totals) std::cout<<x<<'\n';
}
