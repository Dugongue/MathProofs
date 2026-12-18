// Reads lines "r c0 n0 c1 n1" from kb -scan and marks which known criteria cover bUa=a.
#include <bits/stdc++.h>
using namespace std;
int main(){
    string r; int c0,c1; size_t n0,n1;
    while(cin>>r>>c0>>n0>>c1>>n1){
        int L=r.size();
        bool sof=true; for(int k=1;k<L;k++) if(r.compare(0,k,r,L-k,k)==0){sof=false;break;}
        string p=r.substr(0,L-1); bool power=false;
        for(int d=1;d<(int)p.size();d++) if(p.size()%d==0){ bool ok=true; for(size_t i=d;i<p.size();i++) if(p[i]!=p[i-d]){ok=false;break;} if(ok){power=true;break;} }
        int blocks=1; for(int i=1;i<L;i++) if(r[i]!=r[i-1]) blocks++;
        bool jackson=false; { // b a^n b a
            if(L>=3 && r[0]=='b' && r[L-2]=='b' && r[L-1]=='a'){ jackson=true; for(int i=1;i<L-2;i++) if(r[i]!='a') jackson=false; } }
        bool nb=false; if(r.size()>=7 && r.substr(0,3)=="baa"){ string t=r.substr(3); t=t.substr(0,t.size()-1); if(t.size()%2==0 && t.size()>=4){ nb=true; for(size_t i=0;i<t.size();i+=2) if(t.substr(i,2)!="ba") nb=false; } }
        string tag;
        if(sof) tag="SOF"; else if(power) tag="POW"; else if(jackson) tag="JACK"; else if(nb) tag="NB"; else if(blocks<=4) tag="CM4"; else if(blocks<=6) tag="CM6"; else tag="NEW";
        printf("%s %s %d %zu %d %zu\n", tag.c_str(), r.c_str(), c0,n0,c1,n1);
    }
}
