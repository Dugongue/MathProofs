# Executable extensions for tensor determinants

Python 3.11 or later with the standard library suffices. The two solvers can be imported independently. For the full interface place the five modules next to the existing EngineArithmetic modules, including engine.py. Importing tensor_engine registers the new problem kinds in that process. No changes to the base engine files are required.

To extract the modules, save this file as Source.md in a fresh directory and run the following Python snippet there. It creates new files with exclusive creation.

~~~python
from pathlib import Path
import re
s = Path("Source.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 5
for name, body in files:
    with Path(name).open("xb") as output:
        output.write(body.encode("utf8"))
~~~

## Examples

~~~python
import tensor_count
P = dict(kind="tensor_count", p=3, shape=[1,2,2], A=[1,0,0,1], B=[1,0,0,2])
r = tensor_count.solve(P)
assert r["total"] == 96 and r["count"] == 0 and tensor_count.verify(P,r)
assert tensor_count.solve(dict(P,target=[1,1,2]))["count"] == 24
~~~

With the engine present the same problem can be used inside a portfolio or submitted on its own.

~~~python
from tensor_engine import engine
result = engine.solve(P)
assert engine.verify(P, result)
print(result["evidence"]["test"]["fibers"])
~~~

The command line accepts the following problem.json file.

~~~json
{"kind":"tensor_count","p":3,"shape":[1,2,2],"A":[1,0,0,1],"B":[1,0,0,2]}
~~~

~~~text
python -B tensor_engine.py solve problem.json > answer.json
python -B tensor_engine.py verify problem.json answer.json
python -B test_tensor_engine.py
~~~

## Input and guarantees

* Use a prime p and positive dimensions [a,b,c]. Each tensor is a flat list of residues. Entry `(i*b+j)*c+k` is the output coordinate k of the two input basis vectors i,j. Indices begin at zero. The equation is $hA(x,y)=B(fx,gy)$. The optional target is the list of three nonzero determinants in f,g,h order and defaults to three ones.
* The tensor_count result has a Boolean answer for the target, its count, the ordinary total, and rows [det f,det g,det h,count] for all positive fibers. Choose method "prefix" (default) or "orbit". The optional mode 0, 1 or 2 selects a label axis. Otherwise a search bound chooses the axis. Set dual to false to disable annihilator reduction. Verification recomputes the answer. The diagnostic fields give no independent short proof.
* For tensor_cuts use the same tensor data and optional target, without method, mode or dual. The result includes an ordinary count and a list of profiles with one witness per feasible triple. Matrices are flat in row order. The default uses scalar and monomial lists. Setting local_blocks to true enumerates entire local invertible matrices and can be costly. Verification reconstructs the tables and profiles on the supplied tree.
* For sumcuts supply p and lists, a nonempty list of nonempty lists of residue vectors of equal length. Choose one index per list with vector sum zero. Duplicate values count separately. The result contains the count and one index tuple if possible.
* All three methods may exhaust memory or time. Use small fields. A failed or interrupted computation carries no implication of nonisomorphism.

The integrated test suite includes two methods on three mode choices for 78 tensor pairs, checked against direct enumeration of invertible triples, along with singular, extension-field, repeated-module and nilpotent examples, tree counts and altered answers. Running check_raw.py requires only tensor_count.py.


## tensor_count.py

~~~python
"""Exact TI determinant counts over prime fields. Python 3.11+, standard library."""
import itertools as it
import json
from math import isqrt, prod
from collections import Counter

def need(b):
    if not b:
        raise ValueError("invalid tensor data")

def eye(n):
    return tuple(int(i == j) for i in range(n) for j in range(n))

def sub(a,b,p):
    return tuple((x-y)%p for x,y in zip(a,b))

def add(a,b,p):
    return tuple((x+y)%p for x,y in zip(a,b))

def scale(a,c,p):
    return tuple(x*c%p for x in a)

def lin(v,A,p):
    return tuple(sum(x*y for x,y in zip(v,c))%p for c in zip(*A))

def mm(a,b,p):
    n=isqrt(len(a))
    return tuple(sum(a[i*n+k]*b[k*n+j] for k in range(n))%p
                 for i in range(n) for j in range(n))

def power(a,d,p):
    r=eye(isqrt(len(a)))
    while d:
        if d&1:r=mm(r,a,p)
        d//=2
        if d:a=mm(a,a,p)
    return r

def reduce_rows(rows,p,width):
    basis={}
    for r in rows:
        r=tuple(r)
        for j,w in sorted(basis.items()):
            if r[j]:r=sub(r,scale(w,r[j],p),p)
        j=next((i for i in range(width) if r[i]),None)
        if j is None:continue
        r=scale(r,pow(r[j],-1,p),p)
        for k,w in list(basis.items()):
            if w[j]:basis[k]=sub(w,scale(r,w[j],p),p)
        basis[j]=r
    return dict(sorted(basis.items()))

def residue(a,b,p):
    for j,w in b.items():
        if a[j]:a=sub(a,scale(w,a[j],p),p)
    return a

def span(A,p):
    A=list(A)
    return list(reduce_rows(A,p,len(A[0])).values()) if A else []

def null(rows,n,p):
    b=reduce_rows(rows,p,n)
    return [tuple((-b[j][i] if j in b else int(j==i))%p for j in range(n))
            for i in range(n) if i not in b]

def solve_linear(columns,t,p):
    n=len(columns)
    rows=zip(*columns,t)
    b=reduce_rows(rows,p,n+1)
    if n in b:return None
    return tuple(b[i][-1] if i in b else 0 for i in range(n))

def det(x,p):
    n=isqrt(len(x));a=[list(x[i:i+n]) for i in range(0,n*n,n)] if n else []
    d=1
    for j in range(n):
        i=next((i for i in range(j,n) if a[i][j]),None)
        if i is None:return 0
        if i!=j:a[i],a[j]=a[j],a[i];d=-d
        d=d*a[j][j]%p
        c=pow(a[j][j],-1,p)
        for i in range(j+1,n):
            if a[i][j]:a[i]=sub(a[i],scale(a[j],a[i][j]*c,p),p)
    return d

def coeff(x,d,p):
    """Coefficient of t^d in det(I+tX) by the bordering recurrence."""
    n=isqrt(len(x))
    if d==1:return sum(x[::n+1])%p
    r=[1]+[0]*d
    for i in reversed(range(n)):
        v=list(x[i*n+i+1:(i+1)*n])
        h=[1,x[i*n+i]]
        for j in range(2,d+1):
            h.append(-sum(v[l-i-1]*x[l*n+i] for l in range(i+1,n))%p)
            if j<d:v=[-sum(v[l-i-1]*x[l*n+k] for l in range(i+1,n))%p
                      for k in range(i+1,n)]
        r=[sum(h[k]*r[j-k] for k in range(j+1))%p for j in range(d+1)]
    return r[d]

def block(x,i,n,m):
    return tuple(x[j*n+k] for j in range(i,i+m) for k in range(i,i+m))

def hom(A,B,b,c,p):
    """Block maps (g,h) with h A_i = B_i g. Slices stored input first."""
    m=b*b+c*c; n=b+c
    rows=[]
    for a,z in zip(A,B):
        for j,k in it.product(range(b),range(c)):
            r=[0]*m
            for t in range(c):r[b*b+k*c+t]=a[j*c+t]
            for t in range(b):r[t*b+j]=-z[t*c+k]%p
            rows.append(r)
    return [tuple(v[i*b+j] if max(i,j)<b else v[b*b+(i-b)*c+j-b] if min(i,j)>=b else 0
                  for i in range(n) for j in range(n)) for v in null(rows,m,p)]

def gl(n,p):
    return prod(p**n-p**i for i in range(n))

def radical(R,p):
    n=isqrt(len(R[0])); J=R; d=1
    while J and d<=n:
        rows=[[coeff(mm(x,y,p),d,p) for x in J] for y in R]
        J=[lin(a,J,p) for a in null(rows,len(J),p)]
        d*=p
    return reduce_rows(J,p,n*n)

def components(R,J,p):
    n=isqrt(len(R[0]))
    def mod(a):return residue(a,J,p)
    def prod0(a,b):return mod(mm(a,b,p))
    Q=span((mod(x) for x in R),p)
    def ker(A,f):
        return [lin(v,A,p) for v in null(zip(*(f(x) for x in A)),len(A),p)]
    Z=ker(Q,lambda x:tuple(z for y in Q for z in mod(sub(mm(x,y,p),mm(y,x,p),p))))
    F=ker(Z,lambda x:mod(sub(power(x,p,p),x,p)))
    one=mod(eye(n)); parts=[one]
    for f in F:
        if len(parts)==len(F):break
        new=[]
        for z in parts:
            for k in range(p):
                h=sub(f,scale(one,k,p),p)
                e=sub(z,prod0(z,mod(power(h,p-1,p))),p)
                if any(e):new.append(e)
        parts=new
    need(len(parts)==len(F))
    for z in parts:
        e=len(span((prod0(z,w) for w in Z),p))
        a=len(span((prod0(z,w) for w in Q),p))
        r=isqrt(a//e);need(r*r*e==a)
        lift=z; d=1
        while d<n:lift=power(lift,p,p);d*=p
        need(mm(lift,lift,p)==lift)
        yield e,r,lift

def transporter(A,B,b,c,p,J):
    """Construct a unit using relative inner inverses modulo the radical."""
    M=hom(A,B,b,c,p);N=hom(B,A,b,c,p);n=b+c
    if not M or not N:return None
    def test(x):
        return tuple(v for y in N for v in residue(mm(y,x,p),J,p))
    a=(0,)*(n*n)
    for _ in range(n+1):
        if det(a,p):return a
        coeffs=solve_linear([test(mm(mm(a,y,p),a,p)) for y in N],test(a),p)
        if coeffs is None:return None
        z=lin(coeffs,N,p)
        l=sub(eye(n),mm(a,z,p),p);r=sub(eye(n),mm(z,a,p),p)
        for y in M:
            h=mm(mm(l,y,p),r,p)
            if any(test(h)):
                a=add(a,h,p);break
        else:return None
    return None

def slice_action(s,g,h,b,c,p):
    z=[sum(g[t*b+i]*s[t*c+j] for t in range(b))%p for i in range(b) for j in range(c)]
    return tuple(sum(h[j*c+t]*z[i*c+t] for t in range(c))%p for i in range(b) for j in range(c))

def inv(x,p):
    n=isqrt(len(x)); I=eye(n)
    rows=reduce_rows([x[i:i+n]+I[i:i+n] for i in range(0,n*n,n)],p,n)
    need(len(rows)==n)
    return tuple(z for r in rows.values() for z in r[n:])

def relative(A,B,p):
    if len(A)!=len(B):return 0
    columns=[solve_linear(B,x,p) for x in A]
    if None in columns:return 0
    return det(sum(columns,()),p)

def image(A,x,b,c,p):
    n=b+c;g=block(x,0,n,b);h=block(x,b,n,c)
    ig=inv(g,p)
    return [slice_action(s,ig,h,b,c,p) for s in A],det(g,p),det(h,p)

def mul(a,b,p):
    return tuple(x*y%p for x,y in zip(a,b))

def macro(A,B,b,c,p,log):
    """Complete the ordered prefix when the remaining space is a bimodule."""
    n=b+c; r=len(A); stop=r==b*c
    cache={}
    out=Counter()
    pins=[]
    def setup(i):
        R=hom(pins,pins,b,c,p)
        J=radical(R,p)
        log['dimensions'].append([i,len(R),len(J)])
        def actions(x):
            g=block(x,0,n,b);h=block(x,b,n,c)
            L=[slice_action(s,eye(b),h,b,c,p) for s in A]
            D=[slice_action(s,g,eye(c),b,c,p) for s in A]
            return L,D
        S=reduce_rows(A,p,b*c)
        fixed=True
        if i<r:
            sides=[actions(x) for x in R]
            forced=[all(L[j]==D[j] for L,D in sides) for j in range(r)]
            fixed=all(forced)
            if not fixed and any(any(residue(z,S,p)) for pair in sides for side in pair for z in side):
                # Choose a label whose two-sided span is small.
                def envelope(j):
                    E=span((L[j] for L,D in sides),p)
                    return span((slice_action(s,block(x,0,n,b),eye(c),b,c,p)
                                 for x in R for s in E),p)
                E,j=min(((envelope(j),j) for j in range(r) if not forced[j]),
                        key=lambda pair:len(pair[0]))
                pins.append(A[j])
                log['envelopes'].append([j,len(E)])
                return J,None,E
        log['terminal']='fixed' if fixed else 'bimodule'
        size=p**len(J);group={(1,1,1)}
        for e,t,z in components(R,J,p):
            size*=gl(t,p**e)
            g=block(z,0,n,b);h=block(z,b,n,c)
            def rank(x,d):return len(span((x[j:j+d] for j in range(0,len(x),d)),p))
            ranks=[rank(g,b),rank(h,c)]
            if not fixed:
                L,D=actions(z)
                ranks=[len(span(L,p))-len(span(D,p))]+ranks
            else:ranks=[0]+ranks
            need(all(k%(e*t)==0 for k in ranks))
            vals=[tuple(pow(a,k//(e*t),p) for k in ranks) for a in range(1,p)]
            group={mul(v,w,p) for v in group for w in vals}
        need(size%len(group)==0)
        return J,(size//len(group),group),None
    def visit(prefix,chosen):
        i=len(prefix)
        if i not in cache:cache[i]=setup(i)
        J,bulk,E=cache[i]
        log['nodes']+=1
        a=transporter(pins[:i],chosen,b,c,p,J)
        if a is None:return
        if bulk:
            C,d,e=image(A,a,b,c,p)
            f=relative(C,B,p)
            if not f:return
            log['closed']+=1
            copies,G=bulk
            for v in G:out[mul((f,d,e),v,p)]+=copies
            return
        basis=reduce_rows(prefix,p,r)
        D=reduce_rows(image(E,a,b,c,p)[0],p,b*c)
        allowed=null(zip(*(residue(s,D,p) for s in B)),r,p)
        if not any(any(residue(u,basis,p)) for u in allowed):return
        for coeffs in it.product(range(p),repeat=len(allowed)):
            v=lin(coeffs,allowed,p)
            if any(residue(v,basis,p)):
                visit(prefix+[v],chosen+[lin(v,B,p)])
    # The full space is a single bimodule.
    if stop:
        visit([],[])
        return out
    # With no pins, no nonzero proper space is a bimodule for the full product.
    log['nodes']+=1
    pins.append(A[0])
    for v in it.product(range(p),repeat=r):
        if any(v):visit([v],[lin(v,B,p)])
    return out

def orbit(A,B,b,c,p,log):
    """Decorate a subspace by determinants instead of enumerating its stabilizer."""
    src=tuple(span(A,p));dst=tuple(span(B,p))
    moves=[]
    for m,left in [(b,True),(c,False)]:
        for i,j in it.product(range(m),repeat=2):
            for k in (range(2,p) if i==j else [1]):
                x=list(eye(m));x[i*m+j]=k;x=tuple(x)
                g,h=(x,eye(c)) if left else (eye(b),x)
                moves.append((inv(g,p),h,det(g,p),det(h,p)))
    init=(src,(relative(A,src,p),1,1))
    seen={init};todo=[init]; edges={}
    while todo:
        W,z=todo.pop()
        if W not in edges:
            targets=[]
            for ig,h,d,e in moves:
                U=[slice_action(s,ig,h,b,c,p) for s in W]
                V=tuple(span(U,p))
                targets.append((V,(relative(U,V,p),d,e)))
            edges[W]=targets
        for V,delta in edges[W]:
            t=(V,mul(z,delta,p))
            if t not in seen:todo.append(t);seen.add(t)
    order=gl(b,p)*gl(c,p)
    need(order%len(seen)==0)
    log['nodes']=len(seen);log['subspaces']=len(edges)
    f=relative(dst,B,p)
    return Counter({mul(z,(f,1,1),p):order//len(seen) for W,z in seen if W==dst})

def complement(A,p):
    m=len(A[0]);D=null(A,m,p)
    # The nullspace routine puts the identity on the ordered free columns.
    piv=reduce_rows(A,p,m)
    E=[tuple(int(i==j) for j in range(m)) for i in range(m) if i not in piv]
    return D,det(sum(A+E,()),p)

def small(A,B,b,c,p):
    """Zero or one independent label, allowing singular rectangular slices."""
    if not A:
        return Counter({(1,u,v):gl(b,p)*gl(c,p)//(p-1)**2
                        for u,v in it.product(range(1,p),repeat=2)})
    def rank(x):return len(span((x[i:i+c] for i in range(0,b*c,c)),p))
    t=rank(A[0])
    if t!=rank(B[0]):return Counter()
    z=gl(t,p)*gl(b-t,p)*gl(c-t,p)*p**(t*(b+c-2*t))
    if b==c==t:
        offset=det(B[0],p)*pow(det(A[0],p),-1,p)%p
        return Counter({(f,g,pow(f,t,p)*g*offset%p):z//(p-1)
                        for f,g in it.product(range(1,p),repeat=2)})
    return Counter({v:z//(p-1)**2 for v in it.product(range(1,p),repeat=3)})

def parse(P):
    need(type(P) is dict and set(P)<={'kind','p','shape','A','B','target','method','mode','dual'})
    need(P['kind']=='tensor_count')
    p=P['p']; need(type(p)==int and p>=2 and all(p%i for i in range(2,isqrt(p)+1)))
    dims=P['shape']; need(type(dims)==list and len(dims)==3 and all(type(n)==int and n>0 for n in dims))
    for key in ('A','B'):
        v=P[key];need(type(v)==list and len(v)==prod(dims) and all(type(x)==int and 0<=x<p for x in v))
    target=P.get('target',[1,1,1])
    need(type(target)==list and len(target)==3 and all(type(t)==int and 0<t<p for t in target))
    need(type(P.get('dual',True))==bool)
    method=P.get('method','prefix');need(method in ('orbit','prefix'))
    mode=P.get('mode',dims.index(min(dims)));need(type(mode)==int and mode in range(3))
    return p,dims,tuple(target),method,mode

def recognizes(P):
    try:parse(P);return True
    except (KeyError,ValueError,TypeError):return False

def choose(P):
    p,dims,target,method,mode=parse(P)
    def pencil(v,order):
        a,b,c=(dims[j] for j in order)
        def entry(x,y,z):
            r=[0]*3
            for j,t in zip(order,(x,y,z)):r[j]=t
            return v[(r[0]*dims[1]+r[1])*dims[2]+r[2]]
        return [tuple(entry(x,y,z) for y in range(b) for z in range(c)) for x in range(a)]
    candidates=[]
    for i in ([mode] if 'mode' in P else range(3)):
        order=[(i+j)%3 for j in range(3)]
        a,b,c=(dims[j] for j in order)
        A=pencil(P['A'],order)
        r=len(span(A,p))
        d=min(r,b*c-r) if P.get('dual',True) else r
        cost=(sum(p**(d*j) for j in range(d+1)) if d>1 else 1) if method=='prefix' else gl(b,p)*gl(c,p)
        candidates.append((cost,a,order,d,A))
    cost,a,order,d,A=min(candidates)
    return cost,order,d,A,pencil(P['B'],order)

def bounds(P):
    p,dims,_,method,i=parse(P)
    cost,order,d,A,B=choose(P)
    return dict(law="ordered slices" if method=='prefix' else "decorated subspace orbit",
                mode=order[0],effective_labels=d,search_bound=cost)

def solve(P):
    p,dims,target,method,i=parse(P)
    cost,order,d,A,B=choose(P)
    a,b,c=[dims[j] for j in order]
    log=dict(mode=order[0],nodes=0,closed=0,dimensions=[],envelopes=[])
    r=len(span(A,p)); counts=Counter()
    if r==len(span(B,p)):
        if not r:
            k=gl(a,p)*gl(b,p)*gl(c,p)//(p-1)**3
            counts.update({x:k for x in it.product(range(1,p),repeat=3)})
        else:
            if r<a:A=span(A,p);B=span(B,p)
            dual=P.get('dual',True) and 2*r>b*c
            if dual:
                A,ca=complement(A,p);B,cb=complement(B,p)
            log.update(dual=dual,labels=len(A))
            if method=='orbit':compact=orbit(A,B,b,c,p,log)
            elif len(A)<=1:compact=small(A,B,b,c,p)
            else:compact=macro(A,B,b,c,p,log)
            if dual:
                conv=Counter()
                for (d,u,v),n in compact.items():
                    f=ca*pow(cb,-1,p)*pow(u,c,p)*pow(v,-b,p)*d%p
                    conv[f,pow(u,-1,p),pow(v,-1,p)]+=n
                compact=conv
            for z,n in compact.items():
                for d in (range(1,p) if a>r else [z[0]]):
                    # Natural tensor coordinates invert the two input maps.
                    natural=[1]*3
                    for j,t in zip(order,(pow(d,-1,p),pow(z[1],-1,p),z[2])):natural[j]=t
                    q=(pow(natural[0],-1,p),pow(natural[1],-1,p),natural[2])
                    counts[q]+=n*(p**(r*(a-r))*gl(a-r,p)//(p-1) if r<a else 1)
    return dict(answer=bool(counts[target]),count=counts[target],total=sum(counts.values()),
                fibers=[list(k)+[counts[k]] for k in sorted(counts)],certificate=log)

def verify(P,result):
    try:
        return json.dumps(result,sort_keys=True,allow_nan=False)==json.dumps(solve(P),sort_keys=True)
    except (TypeError,KeyError,IndexError,ValueError,ArithmeticError):return False

~~~

## sumcuts.py

~~~python
"""Exact sum-of-local-vectors solver over prime fields, with tensor adapter.

API solve(problem) -> answer with proof, verify(problem, answer) -> bool.
A supplied tree is optional. Indices are zero based. syndrome rows may repeat.
Prime-field TI input uses row-major arrays A[i,j,k], B[i,j,k], shape [a,b,c].
"""
from itertools import product
from functools import lru_cache
from math import isqrt, prod

def need(x):
    if not x:
        raise ValueError('invalid input or certificate')

def add(x,y,p):
    return tuple((a+b)%p for a,b in zip(x,y))
def neg(x,p):
    return tuple(-a%p for a in x)
def basis(rows,p):
    piv={}
    for row in rows:
        v=row
        for i,b in sorted(piv.items()):
            if v[i]:
                v=tuple((x-v[i]*y)%p for x,y in zip(v,b))
        for i,x in enumerate(v):
            if x:
                piv[i]=tuple(y*pow(x,-1,p)%p for y in v)
                break
    return [v for i,v in sorted(piv.items())]

def invdet(x,p):
    n=isqrt(len(x));need(n*n==len(x))
    a=[list(x[i*n:i*n+n])+[int(i==j) for j in range(n)] for i in range(n)]
    d=1
    for i in range(n):
        z=next((j for j in range(i,n) if a[j][i]),None)
        if z is None:return None,0
        if z!=i:a[i],a[z]=a[z],a[i];d=-d
        d=d*a[i][i]%p; c=pow(a[i][i],-1,p)
        a[i]=[y*c%p for y in a[i]]
        for j in range(n):
            if j!=i and a[j][i]:
                a[j]=[(u-a[j][i]*v)%p for u,v in zip(a[j],a[i])]
    return tuple(y for r in a for y in r[n:]),d

def matrixmul(x,y,p):
    n=isqrt(len(x))
    return tuple(sum(x[i*n+k]*y[k*n+j] for k in range(n))%p for i in range(n) for j in range(n))

def tensor_data(P,p):
    a,b,c=P['shape']
    need(all(type(n)==int and n>=1 for n in (a,b,c)))
    A,B=P['A'],P['B']
    need(all(len(L)==a*b*c and all(type(x)==int and 0<=x<p for x in L) for L in (A,B)))
    sizes=(a,b,c)
    offsets=(0,a*a,a*a+b*b)
    r=sum(n*n for n in sizes)
    m=a*b*c+r
    if P.get("local_blocks",False):
        def gl(n):
            for x in product(range(p),repeat=n*n):
                y,det=invdet(x,p)
                if det:yield x,y
        f0,g0,h0=(list(gl(n)) for n in sizes)
        paired=list(product(f0,g0))
        left=[tuple(-sum(f[u*a+i]*g[v*b+j]*B[(u*b+v)*c+k] for u,v in product(range(a),range(b)))%p for i,j,k in product(range(a),range(b),range(c))) for (f,_),(g,_) in paired]
        right=[tuple(sum(h[k*c+z]*A[(i*b+j)*c+z] for z in range(c))%p for i,j,k in product(range(a),range(b),range(c))) for h,_ in h0]
        def blockmaps(idx):
            (f,_),(g,_)=paired[idx[0]]
            return (f,g,h0[idx[1]][0])
        def blockcheck(X):
            f,g,h=X
            for i,j,k in product(range(a),range(b),range(c)):
                if (sum(h[k*c+z]*A[(i*b+j)*c+z] for z in range(c))-sum(f[u*a+i]*g[v*b+j]*B[(u*b+v)*c+k] for u in range(a) for v in range(b)))%p:return False
            return True
        return [left,right],blockmaps,blockcheck
    # Each monomial accumulates a vector coefficient across every scalar equation.
    coef={(i,):{} for i in range(2*r)}
    def term(eq,vs,x):
        if x%p:
            v=coef.setdefault(tuple(sorted(vs)),{})
            v[eq]=(v.get(eq,0)+x)%p
    for i,j,k in product(range(a),range(b),range(c)):
        eq=(i*b+j)*c+k
        for z in range(c):
            term(eq,(offsets[2]+k*c+z,),A[(i*b+j)*c+z])
        for u,v in product(range(a),range(b)):
            term(eq,(u*a+i,offsets[1]+v*b+j),-B[(u*b+v)*c+k])
    const=[0]*m
    for o,n in zip(offsets,sizes):
        for i,j in product(range(n),repeat=2):
            eq=a*b*c+o+i*n+j
            const[eq]=-(i==j)
            for k in range(n):
                term(eq,(o+i*n+k,r+o+k*n+j),1)
    # Nonempty monomial lists plus a separate choice for each participating scalar.
    polys=[vs for vs,d in coef.items() if len(vs)==2 and any(d.values())]
    W=m+2*len(polys)
    starts=[[0]*W for _ in range(2*r)]
    L=[]
    for j,vs in enumerate(polys):
        rows=[]
        for h,i in enumerate(vs):
            starts[i][m+2*j+h]=-1
        for x,y in product(range(p),repeat=2):
            v=[0]*W
            for i,d in coef[vs].items():v[i]=(d*x*y)%p
            v[m+2*j:m+2*j+2]=[x,y]
            rows.append(tuple(v))
        L.append(rows)
    for i,v in enumerate(starts):
        for h,x in coef[i,].items():v[h]=x
    scalars=[[tuple((d*x+(const[j] if i==0 and j<m else 0))%p for j,d in enumerate(v)) for x in range(p)] for i,v in enumerate(starts)]
    def maps(idx):
        return tuple(idx[o:o+n*n] for o,n in zip(offsets,sizes))
    def check(X):
        f,g,h=X
        for i,j,k in product(range(a),range(b),range(c)):
            if (sum(h[k*c+z]*A[(i*b+j)*c+z] for z in range(c))-sum(f[u*a+i]*g[v*b+j]*B[(u*b+v)*c+k] for u in range(a) for v in range(b)))%p:return False
        return True
    return scalars+L,maps,check

def parse(P):
    p=P['p']
    need(type(p)==int and p>=2 and all(p%i for i in range(2,isqrt(p)+1)))
    if P['kind']=='tensor_cuts':
        lists,maps,check=tensor_data(P,p)
    else:
        need(P['kind']=='sumcuts')
        lists=[[tuple(row) for row in bag] for bag in P['lists']]
        maps=check=None
    need(lists and all(lists))
    d=len(lists[0][0])
    need(all(len(v)==d and all(type(x)==int and 0<=x<p for x in v) for L in lists for v in L))
    return p,lists,maps,check

def prepare(P,tree=None):
    p,L,maps,check=parse(P)
    n=len(L);zero=(0,)*len(L[0][0])
    full=(1<<n)-1
    off=[bag[0] for bag in L]
    dirs=[basis([add(v,neg(bag[0],p),p) for v in bag[1:]],p) for bag in L]
    @lru_cache(None)
    def space(mask):
        rows=[];b=zero
        while mask:
            i=(mask&-mask).bit_length()-1
            mask^=1<<i
            rows.extend(dirs[i]);b=add(b,off[i],p)
        return basis(rows,p),b
    @lru_cache(None)
    def width(mask):
        return len(space(mask)[0])+len(space(full^mask)[0])-len(space(full)[0])
    # A fast heuristic. Any resulting tree is checked by the same exact recurrence.
    if tree is None:tree=P.get('tree')
    if tree is None and maps and n>12:
        a=min(range(n),key=lambda i:(width(1<<i),i))
        tree=a;m=1<<a
        while m!=full:
            h=min((i for i in range(n) if not m>>i&1),key=lambda i:(width(m|1<<i),-sum(any(row[j] for row in space(m)[0]) for j in range(len(zero)) if any(row[j] for row in dirs[i])),i))
            m|=1<<h;tree=[tree,h]
    if tree is None:
        active={1<<i:i for i in range(n)}
        while len(active)>1:
            if n<=12:
                pairs=((i,j) for i in active for j in active if i<j)
                i,j=min(pairs,key=lambda ij:(width(ij[0]|ij[1]),(ij[0]|ij[1]).bit_count(),ij))
            else:
                i=min(active,key=lambda i:(i.bit_count(),i))
                def benefit(j):
                    a,b=space(i)[0],space(j)[0]
                    return (len(a)+len(b)-len(basis(a+b,p)),-j.bit_count(),-j)
                j=max((j for j in active if j!=i),key=benefit)
            active[i|j]=[active.pop(i),active.pop(j)]
        tree=active[full]
    # Nodes indexed by tuples of path bits. Store the rooted and reversed tables.
    adj={};leaves={};masks={}
    def walk(t,v):
        adj[v]=[]
        if type(t)==int:
            need(0<=t<n)
            leaves[v]=t;m=1<<t
        else:
            need(type(t)==list and len(t)==2);m=0
            for i,u in enumerate(t):
                child=v+(i,);s=walk(u,child)
                need(not m&s)
                m|=s;adj[v].append(child);adj[child].append(v)
        masks[v]=m
        return m
    need(walk(tree,())==full)
    @lru_cache(None)
    def reduceby(mask):
        B,b=space(full^mask)
        return [(next(i for i,v in enumerate(row) if v),row) for row in B],b
    def possible(mask,x):
        B,b=reduceby(mask)
        r=add(x,b,p)
        for j,row in B:
            if r[j]:r=tuple((z-r[j]*d)%p for z,d in zip(r,row))
        return not any(r)
    def support(v,parent):
        if parent is None:return full
        return masks[v] if len(v)>len(parent) else full^masks[parent]
    # Partial assignment represented by length-n integer index vector with -1 outside.
    empty=(-1,)*n
    def glue(x,y):
        return tuple(max(i,j) for i,j in zip(x,y))
    @lru_cache(None)
    def table(v,parent):
        mask=support(v,parent);out={}
        def emit(t,idx,nways,sons):
            if possible(mask,t):
                cell=out.setdefault(t,[0,[]])
                cell[0]+=nways;cell[1].append((idx,sons))
        if v in leaves:
            i=leaves[v]
            for j,t in enumerate(L[i]):emit(t,empty[:i]+(j,)+empty[i+1:],1,())
        else:
            children=[u for u in adj[v] if u!=parent]
            for chunk in product(*(table(u,v).items() for u in children)):
                z=zero;m=1;y=empty;sons=[]
                for u,(t,(count,choices)) in zip(children,chunk):
                    z=add(z,t,p);m*=count;y=glue(y,choices[0][0]);sons.append((u,v,t))
                emit(z,y,m,tuple(sons))
        return out
    limit=P.get('max_width')
    if limit is not None and max(width(x) for x in masks.values())>limit:
        raise ValueError("Chosen tree exceeds requested width")
    root=table((),None)
    cnt=root.get(zero,[0])[0]
    proof={'tree':tree,'width':max(width(x) for x in masks.values()),'tables':[
        [[list(z),v[0]] for z,v in sorted(table(node,node[:-1] if node else None).items())] for node in adj]}
    witness=list(root[zero][1][0][0]) if cnt else None
    ret={'answer':bool(cnt),'count':cnt,'witness':witness,'certificate':proof}
    if maps is None:return ret
    if not cnt:ret.update(special=False,profiles=[]);return ret
    # Odd-field determinant hull from single and double changes.
    chosen={}
    def keep(assignment):
        X=maps(assignment)
        sig=tuple(invdet(x,p)[1] for x in X)
        need(all(sig))
        chosen.setdefault(sig,X)
    keep(tuple(witness))
    if p>2:
        for v in adj:
            par=v[:-1] if v else None
            for t,(count,opts) in table(v,par).items():
                if len(opts)<2:continue
                if not v:
                    for idx,_ in opts:keep(idx)
                    continue
                y=neg(t,p)
                if y not in table(par,v):continue
                seen=set()
                def outside(w,prev,s,ctx):
                    key=w,prev,s
                    if key in seen:return
                    seen.add(key)
                    for raw,children in table(w,prev)[s][1]:
                        ext=glue(raw,ctx)
                        for idx,_ in opts:keep(glue(idx,ext))
                        for child in children:
                            c=ctx
                            for sib in children:
                                if sib!=child:c=glue(c,table(*sib[:2])[sib[2]][1][0][0])
                            outside(*child,c)
                outside(par,v,y,empty)
    base=maps(tuple(witness));inverse=[invdet(x,p)[0] for x in base]
    gens=[tuple(matrixmul(i,x,p) for i,x in zip(inverse,xs)) for xs in chosen.values()]
    pending=list(chosen.values())
    while pending:
        left=pending.pop()
        for g in gens:
            y=tuple(matrixmul(x,h,p) for x,h in zip(left,g))
            sig=tuple(invdet(x,p)[1] for x in y)
            if sig not in chosen:chosen[sig]=y;pending.append(y)
    need(all(check(x) for x in chosen.values()))
    ret.update(special=(1,1,1) in chosen,profiles=[{'det':list(sig),'maps':[list(x) for x in chosen[sig]]} for sig in sorted(chosen)])
    return ret

def solve(problem):
    return prepare(problem)
def verify(problem,answer):
    """Replay with the supplied tree and compare every claimed count and witness."""
    import json
    try:
        tree=answer['certificate']['tree']
        need(tree is not None and ('tree' not in problem or problem['tree']==tree))
        result=prepare(problem,tree)
        return json.dumps(result,sort_keys=True)==json.dumps(answer,sort_keys=True)
    except (ValueError,KeyError,IndexError,TypeError,ArithmeticError,RecursionError):
        return False
~~~

## tensor_engine.py

~~~python
"""Register tensor atoms in a local Engine and expose its command line."""
from math import isqrt,prod
import engine
import tensor_count
import sumcuts

class Cuts:
    @staticmethod
    def recognizes(P):
        try:
            p=P['p']
            if type(p)!=int or p<2 or any(p%i==0 for i in range(2,isqrt(p)+1)):
                return False
            if P['kind']=='tensor_cuts':
                if not set(P)<={'p','shape','A','B','kind','local_blocks','target'}:return False
                Q={**P,'kind':'tensor_count'}
                Q.pop('local_blocks',None)
                return tensor_count.recognizes(Q) and type(P.get('local_blocks',False))==bool
            if set(P)!={'kind','p','lists'} or P['kind']!='sumcuts':return False
            L=P['lists']
            if type(L)!=list or not L or any(type(h)!=list or not h for h in L):return False
            if any(type(row)!=list for h in L for row in h):return False
            sumcuts.parse(P)
            return True
        except (KeyError,TypeError,ValueError,IndexError):return False

    @staticmethod
    def bounds(P):
        if P['kind']=='sumcuts':
            return dict(law="intersection of spans",lists=len(P['lists']),
                        tuples=prod(map(len,P['lists'])))
        return dict(law="independent local changes",shape=P['shape'],
                    direct_blocks=P.get('local_blocks',False))

    @staticmethod
    def solve(P):
        if not Cuts.recognizes(P):raise ValueError('invalid cut input')
        data=sumcuts.solve(P)
        if P['kind']=='sumcuts':return data
        target=P.get('target',[1,1,1])
        return {"answer":any(x['det']==target for x in data['profiles']),"ordinary":data}

    @staticmethod
    def verify(P,R):
        try:
            if not Cuts.recognizes(P):return False
            if P['kind']=='sumcuts':return sumcuts.verify(P,R)
            if set(R)!={'answer','ordinary'}:return False
            a=R['ordinary']
            target=P.get('target',[1,1,1])
            return sumcuts.verify(P,a) and R['answer'] is any(x['det']==target for x in a['profiles'])
        except (ValueError,KeyError,IndexError,TypeError,ArithmeticError,RecursionError):return False

def register():
    for k,v in [('sumcuts',Cuts),('tensor_cuts',Cuts),('tensor_count',tensor_count)]:
        if k in engine.MODULES and engine.MODULES[k] is not v:
            raise ValueError("existing registration for "+k)
        engine.MODULES[k]=v

register()
if __name__=='__main__':raise SystemExit(engine.main())

~~~

## check_raw.py

~~~python
from tensor_count import *
import random
rng=random.Random(75173)
def invs(n,p):
    for x in it.product(range(p),repeat=n*n):
        d=det(x,p)
        if d:yield x,d
def transform(A,dims,maps,p):
    a,b,c=dims;f,g,h=maps
    # independent direct index summation
    f,g=inv(f,p),inv(g,p)
    return [sum(A[(u*b+v)*c+w]*f[u*a+i]*g[v*b+j]*h[k*c+w]
                for u,v,w in it.product(range(a),range(b),range(c)))%p
                for i,j,k in it.product(range(a),range(b),range(c))]
def brute(P):
    a,b,c=P['shape'];p=P['p'];A=P['A'];B=P['B']
    R=Counter()
    for (x,i),(y,j),(z,k) in it.product(*[list(invs(n,p)) for n in (a,b,c)]):
        if all(sum(z[l*c+u]*A[(s*b+t)*c+u] for u in range(c))%p==
         sum(B[(v*b+w)*c+l]*x[v*a+s]*y[w*b+t] for v,w in it.product(range(a),range(b)))%p
         for s,t,l in it.product(range(a),range(b),range(c))):
            R[i,j,k]+=1
    return sorted([list(k)+[v] for k,v in R.items()])
def test():
    total=tests=0
    for p,shape,m in [(2,[2,2,2],30),(3,[2,2,1],18),(3,[2,1,2],10),(5,[1,1,2],10),(2,[3,2,1],6),(3,[2,2,2],4)]:
        for l in range(m):
            A=[rng.randrange(p) for _ in range(prod(shape))]
            if l==0:A=[0]*len(A)
            maps=[rng.choice(list(invs(n,p)))[0] for n in shape]
            B=transform(A,shape,maps,p) if l%3!=1 else [rng.randrange(p) for _ in A]
            P=dict(kind='tensor_count',A=A,B=B,p=p,shape=shape)
            expected=brute(P)
            for mode,method in it.product(range(3),['orbit','prefix']):
                Q=dict(P,mode=mode,method=method)
                a=solve(Q);assert a['fibers']==expected,(Q,a,expected)
                tests+=1
            total+=1
        print(total,tests,flush=True)
    return total,tests
if __name__=='__main__':test()
~~~

## test_tensor_engine.py

~~~python
"""Run with python -B test_tensor_engine.py in the extended Engine directory."""
from tensor_engine import engine
from tensor_count import solve,gl
from check_raw import test,brute
from random import Random
from copy import deepcopy
import json

def replay(P):
    r=engine.solve(P)
    assert r['rating']=='checked'
    assert engine.verify(P,json.loads(json.dumps(r)))
    bad=deepcopy(r);bad['answer']=not r['answer']
    assert not engine.verify(P,bad)
    return r['evidence']['test']

def run():
    rng=Random(729)
    base=dict(kind="tensor_count",shape=[1,2,2],p=3,A=[1,0,0,1],B=[1,0,0,2])
    x=replay(base)
    assert x['total']==96 and x['count']==0
    for v in ([1,1,1],[1,1,2]):
        r=replay(dict(base,target=v))
        c=replay(dict(base,kind='tensor_cuts',target=v,local_blocks=True))
        assert r['answer']==c['answer'] and r['total']==c['ordinary']['count']
        assert {tuple(row[:3]) for row in r['fibers']}=={tuple(h['det']) for h in c['ordinary']['profiles']}
    for p in (2,3,5):
        for n in (1,3,13):
            L=[[[j] for j in range(p)] for _ in range(n)]
            r=replay(dict(kind='sumcuts',p=p,lists=L))
            assert r['count']==p**(n-1)
    for p in (2,3):
        for a in (0,1):
            for b in (0,1):
                P=dict(kind='tensor_count',shape=[1,1,1],A=[a],B=[b],p=p)
                x=replay(P)
                y=replay(dict(P,kind='tensor_cuts'))
                assert x['answer']==y['answer'] and x['total']==y['ordinary']['count']
    # Compare annihilator mode and direct prefix on transformed full-rank and deficient labels.
    for p in (2,3):
        for n in (2,3,4):
            A=[int(i==j) for i in range(n) for j in range(4)]
            B=A[-4:]+A[:-4]
            P=dict(kind='tensor_count',p=p,A=A,B=B,shape=[n,2,2],mode=0)
            x=replay(P)
            y=replay(dict(P,method='orbit',dual=False))
            assert x['fibers']==y['fibers'] and x['total']>0
    # Singular slices, higher-dimensional radicals, extension fields, and repeated modules.
    for p in (2,3):
        for _ in range(7):
            A=[rng.randrange(p) for j in range(12)]
            B=A[6:]+A[:6]
            P=dict(kind='tensor_count',p=p,A=A,B=B,shape=[2,2,3],mode=0)
            x=solve(P); y=solve(dict(P,mode=1))
            assert x['fibers']==y['fibers'] and x['total']>0
    for p,C in [(2,[0,1,1,1]),(3,[0,1,2,0])]:
        A=[1,0,0,1]+C
        P=dict(kind='tensor_count',shape=[2,2,2],p=p,A=A,B=A)
        x=replay(P)
        assert x['fibers']==brute(P)
    # Scalar translations and GL(2,p) on a rank-two matrix space.
    A=[1,0,0,0,0,0,1,0]
    for p in (2,3,5):
        P=dict(kind='tensor_count',shape=[2,2,2],p=p,A=A,B=A)
        assert replay(P)['fibers']==solve(dict(P,method='orbit'))['fibers']
    for n in (2,3,7,32):
        p=3; A=[int(i==j) for i in range(n) for j in range(n)]
        P=dict(kind='tensor_count',shape=[1,n,n],p=p,A=A,B=A)
        x=replay(P)
        assert x['total']==(p-1)*gl(n,p)
    for p in (2,3):
        # Fixing I and J forces the unchosen square of a single Jordan block.
        A=[int(j==i+u) for u in range(3) for j in range(3) for i in range(3)]
        P=dict(kind='tensor_count',p=p,shape=[3,3,3],A=A,B=A,mode=0)
        x=solve(P)
        assert x['certificate']['terminal']=='fixed' and len(x['certificate']['dimensions'])==2
        assert x['total']==((p-1)*p**2)**2*(p-1)*p
        # Fixing the first matrix leaves the row space invariant but moves other labels.
        A=[int(j==u and i==0) for u in range(2) for j in range(2) for i in range(2)]
        P=dict(kind='tensor_count',p=p,shape=[2,2,2],A=A,B=A,mode=0)
        x=solve(P)
        assert x['certificate']['terminal']=='bimodule' and x['fibers']==brute(P)
    Q=dict(kind='portfolio',atoms={'a':base,'b':dict(base,target=[1,1,2])},goal=['and',['not','a'],'b'])
    r=engine.solve(Q);assert r['answer'] and engine.verify(Q,r)
    r['evidence']['b']['count']+=1;assert not engine.verify(Q,r)
    assert not engine.MODULES['tensor_count'].recognizes(dict(base,p=4))
    print('Integrated tests passed.')
    print('Exhaustive cross-checks',test())

if __name__=='__main__':run()
~~~
