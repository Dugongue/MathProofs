# Verification of the Gaussian calculations

## Full lower calculation

The main C++17 calculator and the integer assembly are in [the lower-bound note](WLower.md). The source is for the GCC command shown there. Use round-to-nearest IEEE binary64, no fast math or fused contraction and ordinary integer arithmetic. Run with spacing index 203, chain radius 9 and 40 half-period subintervals. Compare the output integers, in order, with the assembly block. The Python assembly computes the lower bound by rational arithmetic from those integers. It cannot independently establish that they were obtained by correct minimization.

A separate diagnostic build used extended precision, a direct library exponential, and removed the individual predecessor skip. It obtained the same 41 integers. The two builds share their combinatorial recurrence. They check sensitivity to arithmetic and pruning without independently confirming all of the mathematical reductions.

## Universal Engine comparison

As a separate test, restrict each of the 19 inputs at residue zero to two adjacent displacements near a sloping staircase. This gives $2^{19}$ first policies. Export the unary, binary, triple and four-point contributions for each local tuple directly from the integration tables. A new auxiliary variable stores the local cost, and a hard relation forces its value from the last at most four input choices. The Universal Engine graph module eliminates these cost variables first and then the state choices in source order. It checks the minimum and multiplicity. This representation never uses the future-bin message compression.

The second route runs the compressed recurrence on the same data, penalizing every other first choice by 1,000 in unscaled cost. That penalty alone exceeds the cost of the verified restricted witness. On this test the Engine and the compressed calculation agree at **777329303310** in units of $10^{-12}$ with multiplicity one from the Engine. Corrupting the optimum by a single unit causes the verifier to reject the evidence. The restricted test caught a transposed initial row during development. The reported full calculation includes the corrected initialization. This test uses the original tables for both routes and concerns a restricted finite set of actions. It does not verify the entire continuous lower bound.

Save the following as enginecheck.py next to cert.cpp and run from that directory with Python 3.11 or later, assertions enabled, the Universal Engine modules from EngineArithmetic importable, and GCC on the executable path. It writes the generated restricted test source and executable in that directory. The engine comparison and the arithmetic examples in the other notes are separate tests.

~~~python
"""Run next to cert.cpp with EngineArithmetic importable."""
from pathlib import Path
from copy import deepcopy
from itertools import product
import subprocess, os, engine
source=Path('cert.cpp').read_text()
where=source.index('            fill(add.begin()')
extra=r'''
            auto choice=[&](int m,int a){
                // Approximate a sloping staircase on this residue.
                int t=(m-n)*d;
                int z=530*int(round(t/530.));
                return S+z-t+int(round((t-z)*.04))+a;
            };
            int count=min(4,j+1);
            printf("%d",count);
            for(int mask=0;mask<(1<<count);mask++){
                int c=choice(j,mask&1),b=choice(j-1,(mask>>1)&1);
                int a=choice(j-2,(mask>>2)&1),p=choice(j-3,(mask>>3)&1);
                int t=d+c-b,g=d+b-a,e=d+a-p;
                assert(c>=0 && c<A && min(t,min(g,e))>=0);
                I value=U[c];
                if(j>=1)value+=F[t];
                if(j>=2 && g<=P && t<=Q)value+=L[g*(Q+1)+t];
                if(j>=2 && t<=P && g<=Q)value+=R[t*(Q+1)+g];
                static I last[Q+1][M][M];
                if(j>=3 && g>=320 && g<=Q && bin(e)<M && bin(t)<M)
                    value+=last[g][bin(e)][bin(t)];
                printf(" %lld",value);
                if(mask+1==(1<<count) && j>=2 && j<2*n)
                    for(int i=320;i<=Q;i++)for(int k=0;k<M;k++)for(int l=0;l<M;l++)
                        last[i][k][l]=mix[i][k][l];
            }
            puts("");
'''
# The first unary is initialized separately, so move its print before continue.
source=source[:where]+extra+source[where:]
source=source.replace('            if(j==0){',r'''
            int x=(j-n)*d, z0=530*int(round(x/530.));
            int ix=S+z0-x+int(round((x-z0)*.04));
            for(int a=0;a<N;a++)if(a!=ix && a!=ix+1)U[a]=1000000000000000LL;
            if(j==0){
                printf("1 %lld %lld\n",U[ix],U[ix+1]);''')
source=source[:source.index('    int spacing=argc')]+r'''
    Chain test(203,9,0);
    I cost=test.run();
    printf("%lld\n",cost);
}
'''

Path('restricted.cpp').write_text(source)
exe=Path('restricted.exe' if os.name=='nt' else 'restricted').resolve()
subprocess.run(['g++','-O3','-std=c++17','-ffp-contract=off','restricted.cpp','-o',str(exe)],check=True)
lines=subprocess.check_output([str(exe)],text=True).splitlines()
n=len(lines)-1
assert n==19
costs=[[0,0] for j in range(n)]
rules=[]
for j,row in enumerate(lines[:-1]):
    k,*values=map(int,row.split())
    assert k==min(4,j+1) and len(values)==2**k
    table=sorted(set(values))
    allowed=[list(row)+[table.index(v)] for row,v in zip(product([0,1],repeat=k),values)]
    rules.append(dict(scope=list(range(j-k+1,j+1))+[n+j],allowed=allowed))
    costs.append(table)
task=dict(kind='graphs',domains=list(map(len,costs)),constraints=rules,costs=costs,
          order=list(range(n,2*n))+list(range(n)))
proof=engine.solve(task)
assert engine.verify(task,proof)
cert=proof['evidence']['test']['certificate']
assert cert['optimum']==int(lines[-1]),(cert['optimum'],lines[-1])
bad=deepcopy(proof)
bad['evidence']['test']['certificate']['optimum']+=1
assert not engine.verify(task,bad)
print('Restricted optimum',cert['optimum'],'multiplicity',cert['count'],'corrupt evidence rejected.')


~~~
