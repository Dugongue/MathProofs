# CanonicalPath.cpp

<!-- proof-file: CanonicalPath.cpp -->
<!-- proof-sha256: cd4f3f8b73a453ab059fd673007652d4003eb13942fd5894938a17f39563fe0f -->

~~~~cpp
#include <array>
#include <bit>
#include <cstdlib>
#include <iostream>
#include <string_view>
#include <utility>
#include <vector>
using namespace std;
array<int,32> vertex{}, used_count{}, capacity{};
int n, len;
long long total=0, surviving=0;
long long skip_output=0;
bool prune=false;

bool forced_labels() {
    array<int,256> labels{};
    vector<pair<int,int>> forbidden;
    vector<int> holes;
    for(int t=0;t<=len;++t) labels[vertex[t]]=1;
    auto hole=[&](int x) {
        if (labels[x]==1) return false;
        if (!labels[x]) {
            labels[x]=-1;
            holes.push_back(x);
        }
        return true;
    };
    for(int t=0;t<=len;++t) for(int s=t+4;s<=len;s+=2) {
        int diff=vertex[t]^vertex[s];
        if (popcount(unsigned(diff))!=2) continue;
        for(int a=1;a<(1<<n);a<<=1) {
            if (diff&a) {
                if (!hole(vertex[t]^a)) return false;
            } else if (s-t>=6) forbidden.emplace_back(vertex[t]^a,vertex[s]^a);
        }
    }
    for(size_t i=0;i<holes.size();) {
        for(;i<holes.size();++i) for(int a=1;a<(1<<n);a<<=1) {
            int y=holes[i]^a;
            if (labels[y]==-1) return false;
            labels[y]=1;
        }
        for(auto [x,y]:forbidden) {
            if (labels[x]==1 && !hole(y)) return false;
            if (labels[y]==1 && !hole(x)) return false;
        }
    }
    for(int k=4;k<(1<<n);k<<=1) {
        array<bool,256> visited{};
        array<int,256> queue{};
        visited[0]=true;
        int limit=1;
        for(int i=0;i<limit;++i) for(int a=1;a<(1<<n);a<<=1) {
            int y=queue[i]^a;
            if (y&k || labels[y]!=1 || visited[y]) continue;
            if (y==3) return false;
            visited[y]=true;
            queue[limit++]=y;
        }
    }
    if(skip_output>0) {
        --skip_output;
        return true;
    }
    for(int i=0;i<=len;++i) cout<<vertex[i]<<(i==len?'|':' ');
    for(int x=0;x<(1<<n);++x) if(labels[x]>0) cout<<x<<' ';
    cout<<'|';
    for(int x=0;x<(1<<n);++x) if(labels[x]<0) cout<<x<<' ';
    cout<<'\n';
    return true;
}

void dfs(int step,int current) {
    if (step==len) {
        if (current!=3) return;
        if (vertex[1]<4 || (current^vertex[step-1])<4 ||
            vertex[1]==(current^vertex[step-1])) return;
        ++total;
        if (prune) surviving+=forced_labels();
        else for(int i=0;i<=len;++i) cout<<vertex[i]<<(i==len?'\n':' ');
        return;
    }
    for(int i=0;i<n;++i) {
        int cap=capacity[i];
        int started=used_count[i]>0;
        if (used_count[i]==cap || (!step && i<2)) continue;
        if (!started) {
            bool canonical=true;
            for (int j=(i<2?0:2);j<i;++j)
                if (capacity[j]==cap && !used_count[j]) canonical=false;
            if (!canonical) continue;
        }
        int next=current^(1<<i), axes=current^next;
        bool valid=true;
        for(int j=step-1;j>=0;--j) {
            axes |= vertex[j]^vertex[j+1];
            int d=popcount(unsigned(next^vertex[j]));
            int length=step+1-j;
            if (d<2 || (d==2 && length>4 && popcount(unsigned(axes))<n)) {
                valid=false;
                break;
            }
        }
        if (!valid) continue;
        vertex[step+1]=next;
        ++used_count[i];
        dfs(step+1,next);
        --used_count[i];
    }
}
int main(int argc,char**argv) {
    n=argc>1?atoi(argv[1]):8;
    if(n<3 || n>9) return 1;
    len=2*n-2;
    for (int i=0;i<n;++i) capacity[i]=i<2?1:2;
    for (int i=2;i<argc;++i) {
        if (string_view(argv[i])=="--skip-out" && i+1<argc) {
            skip_output=atoll(argv[++i]);
            if(skip_output<0) return 1;
            continue;
        }
        if (string_view(argv[i])=="--prune") {
            if(n>8) return 1;
            prune=true;
            continue;
        }
        int axis=atoi(argv[i]);
        if (axis<0 || axis>=n || len+2>=32) return 1;
        capacity[axis]+=2;
        len+=2;
    }
    if(skip_output && !prune) return 1;
    for (int i=1;i<n;++i) {
        if (i!=2 && capacity[i]>capacity[i-1]) return 1;
    }
    dfs(0,0);
    cerr<<"n="<<n<<" length="<<len<<" canonical necessary paths="<<total;
    if (prune) cerr<<" surviving forced labels="<<surviving;
    cerr<<'\n';
}
~~~~
