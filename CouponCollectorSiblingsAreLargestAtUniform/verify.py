"""verify.py - checks for README.md (stochastic extremality of equal probabilities in the coupon collector).
Self-contained, standard library only.  Exact rational arithmetic except where a line says [float].

A  main theorem, by an exact Markov chain on count vectors (uses nothing from the proof)
B  the "death time" identity, word by word on random draw sequences
C  Lemma 1 (truncated Poisson facts), exactly at rational points
D  Lemma 3 (tangent inequality), for the Phi_j themselves and for fixed Y [float]
E  one-step inequality (10) and the general bound F_M(t) <= Phi_m(mean rate * t), exactly
F  Theorem 2 (singletons, whole process): hidden-label law, death probability, full multivariate order
G  larger n for the main theorem [float]
"""
import random, itertools, math, time
from fractions import Fraction as Fr
from functools import lru_cache
random.seed(20261224)
T0=time.time(); FAIL=[]
def check(ok,msg):
    if not ok: FAIL.append(msg); print('   FAILURE:',msg)
def done(name,cnt): print('%s: %d checks, %d failures so far, %.1fs'%(name,cnt,len(FAIL),time.time()-T0),flush=True)

# ---------- brute force: chain on (min(N_i,r+1))_i, stop when all seen ----------
def tails_from(p,r,conv,stop=0):
    """stop = number of coupon types still unseen when we stop (0 = complete collection).
    returns f(state)->tuple of P(#{i: 1<=N_i(T)<=r} >= k), k=0..n, starting from a count vector"""
    n=len(p)
    @lru_cache(None)
    def f(st):
        if st.count(0)==stop:
            a=sum(1 for s in st if 1<=s<=r)
            return tuple(conv(1) if a>=k else conv(0) for k in range(n+1))
        tot=conv(0); v=[conv(0)]*(n+1)
        for i,s in enumerate(st):
            if s<=r:                       # draws of coupons with N_i>r change nothing: skip them
                w=f(st[:i]+(s+1,)+st[i+1:]); tot+=p[i]
                v=[a+p[i]*b for a,b in zip(v,w)]
        return tuple(a/tot for a in v)
    return f
@lru_cache(None)
def unif_profile(prof):
    """equal probabilities; prof=(m_0,...,m_{r+1}) numbers of coupons with count s; exact tails, length n+1"""
    n=sum(prof); r=len(prof)-2
    if prof[0]==0:
        a=n-prof[-1]; return tuple(Fr(int(a>=k)) for k in range(n+1))
    act=n-prof[-1]; v=[Fr(0)]*(n+1)
    for s in range(r+1):
        if prof[s]:
            q=list(prof); q[s]-=1; q[s+1]+=1
            v=[a+Fr(prof[s],act)*b for a,b in zip(v,unif_profile(tuple(q)))]
    return tuple(v)
def unif(n,r): return unif_profile((n,)+(0,)*(r+1))

# ---------- A ----------
print('A. P_p(U_r>=k) <= P_unif(U_r>=k), strict for 2<=k<=n and p not uniform (exact)')
c=0
def testA(p,r):
    global c
    n=len(p); v=tails_from(tuple(Fr(x) for x in p),r,Fr)((0,)*n); u=unif(n,r)
    for k in range(1,n+1):
        c+=1
        if k==1 or len(set(p))==1: check(v[k]==u[k],('A eq',p,r,k))
        else: check(v[k]<u[k],('A',p,r,k))
for r in (1,2,3,4):
    for p in itertools.combinations_with_replacement(range(1,9),2): testA(p,r)
for r in (1,2,3):
    for p in itertools.combinations_with_replacement(range(1,7),3): testA(p,r)
for r in (1,2):
    for p in itertools.combinations_with_replacement((1,2,5),4): testA(p,r)
for p in [(1,1,1,1000),(1,1000,1000,1000),(1,1,1000,1000),(100,100,100,101),(1,10,100,1000)]: testA(p,1); testA(p,2)
for p in [(1,1,1,1,1),(1,1,1,1,2),(1,2,3,4,5),(1,1,5,5,5),(1,50,50,50,50)]: testA(p,1)
done('A',c)

# ---------- B ----------
print('B. {U_r>=k} = {all k-1 survivors of the (n-k+1)-th death have been seen}, word by word')
c=0
for _ in range(6000):
    n=random.randint(2,6); r=random.randint(1,4); w=[random.random()**2+.1 for _ in range(n)]
    N=[0]*n; U=None; deaths=[]; snap={}
    while len(deaths)<n or U is None:
        i=random.choices(range(n),w)[0]; N[i]+=1
        if N[i]==r+1:
            deaths.append(i); snap[len(deaths)]=all(N[j]>=1 for j in range(n))
        if U is None and min(N)>=1: U=sum(1 for x in N if x<=r)
    for k in range(1,n+1):
        c+=1; check((U>=k)==snap[n-k+1],('B',n,r,k))
done('B',c)

# ---------- truncated Poisson functions, straight from their definitions ----------
def E(r,s): return sum((s**i*Fr(1,math.factorial(i)) if isinstance(s,Fr) else s**i/math.factorial(i)) for i in range(r+1))
def lam(r,s): return s**r/math.factorial(r)/E(r,s)
def kap(r,s): return s*lam(r,s)
def psi(r,s): return 1-1/E(r,s)
def moments(r,s):
    w=[s**i/math.factorial(i) for i in range(r+1)]; Z=sum(w)
    m=sum(i*x for i,x in enumerate(w))/Z; return m,sum(i*i*x for i,x in enumerate(w))/Z-m*m
def rq(lo=1,hi=60,den=10): return Fr(random.randint(lo,hi),random.choice([1,2,3,5,den]))

# ---------- C ----------
print('C. Lemma 1: convexity of kappa, monotonicity of d, psi, psi\'/lambda (exact)')
c=0
for r in range(1,9):
    pts=sorted({rq(1,200,37) for _ in range(60)})
    prev=None
    for s in pts:
        m,V=moments(r,s); d=r-m; L=lam(r,s)
        psip=(1-L)/E(r,s)
        cur=(d,-L,psi(r,s)/s,psip,psip/L)      # all strictly decreasing in s
        if prev is not None: c+=1; check(all(a>b for a,b in zip(prev,cur)),('C mono',r,s))
        prev=cur
        c+=2; check(V<d*(1+d),('C var',r,s))
        h=s/Fr(random.randint(2,9))
        check(kap(r,s+h)+kap(r,s-h)>2*kap(r,s),('C conv',r,s))
        # derivative facts, by exact difference quotients with a tiny step
        e=s/10**8
        c+=2; check(abs((kap(r,s+e)-kap(r,s-e))/(2*e)-L*(1+d))<Fr(1,10**6)*(1+s),('C kappa prime',r,s))
        check(abs((psi(r,s+e)-psi(r,s-e))/(2*e)-psip)<Fr(1,10**6),('C psi prime',r,s))
done('C',c)

# ---------- value functions by brute force ----------
def F(u,r,k):
    """P(U_r>=k | every coupon of M alive at time t), u_i=p_i t : mixture over count vectors of the exact chain.
       If |M|=k-1 (used only as the base case) it is P(all of M seen)."""
    m=len(u)
    if m==k-1: return math.prod((psi(r,x) for x in u),start=Fr(1))
    f=tails_from(tuple(u),r,Fr); ws=[[x**i/math.factorial(i) for i in range(r+1)] for x in u]
    tot=Fr(0);Z=Fr(0)
    for st in itertools.product(range(r+1),repeat=m):
        w=math.prod((ws[i][st[i]] for i in range(m)),start=Fr(1)); Z+=w; tot+=w*f(st)[k]
    return tot/Z
@lru_cache(None)
def Phi(j,s,r,k):
    if j==k-1: return psi(r,s)**(k-1)
    if s==0: return unif(j,r)[k]
    w=[s**i/math.factorial(i) for i in range(r+1)]; Z=sum(w)**j; tot=Fr(0)
    def comps(n,parts):
        if parts==1: yield (n,); return
        for a in range(n+1):
            for rest in comps(n-a,parts-1): yield (a,)+rest
    for prof in comps(j,r+1):
        coef=math.factorial(j); x=Fr(1)
        for i,a in enumerate(prof): coef//=math.factorial(a); x*=w[i]**a
        tot+=coef*x*unif_profile(prof+(0,))[k]
    return tot/Z
def dPhi(j,s,r,k):
    if j==k-1: return (k-1)*psi(r,s)**(k-2)*(1-lam(r,s))/E(r,s)
    return j*lam(r,s)*(Phi(j,s,r,k)-Phi(j-1,s,r,k))

# ---------- D ----------
print('D. Lemma 2 (derivative formula) and Lemma 3 (tangent inequality)')
c=0
for r in (1,2,3):
    for k in range(2,6):
        for j in range(k-1,(8 if r==1 else 7 if r==2 else 6)):
            for _ in range(6):
                s=random.choice([rq(1,40),Fr(random.randint(1,9),20)]); e=s/10**7
                q=(Phi(j,s+e,r,k)-Phi(j,s-e,r,k))/(2*e); D=dPhi(j,s,r,k)
                c+=1; check(abs(q-D)<Fr(1,10**6),('D derivative',r,k,j,s))
                for eta in [Fr(1),Fr(1,2),Fr(random.randint(1,99),100),-Fr(1,j),-Fr(random.randint(1,99),100*j)]:
                    y=eta*s; c+=1
                    check(kap(r,s+j*y)*(Phi(j,s,r,k)-Phi(j,s-y,r,k))>=y*kap(r,s)*D,('D tangent',r,k,j,s,eta))
def Lam(r,s): return s-math.log(sum(s**i/math.factorial(i) for i in range(r+1)))
def Laminv(r,x):
    lo,hi=0.,1.
    while Lam(r,hi)<x: hi*=2
    for _ in range(80):
        mid=(lo+hi)/2
        if Lam(r,mid)<x: lo=mid
        else: hi=mid
    return hi
worst=9
for _ in range(5000):                                     # [float] fixed Y>=0, 1<=q<=j-1  (or q=j, Y=0)
    r=random.randint(1,6); j=random.randint(2,8); q=random.randint(1,j-1); Y=random.choice([0.,random.expovariate(1),10**random.uniform(-6,1)])
    s=10**random.uniform(-1,1.6); eta=random.choice([1.,random.random(),-random.random()/j,-1./j]); y=eta*s
    g=lambda x: psi(r,Laminv(r,Lam(r,x)+Y) if Y else x)**q if x>0 else (psi(r,Laminv(r,Y))**q if Y else 0.)
    t=Laminv(r,Lam(r,s)+Y) if Y else s
    der=q*psi(r,t)**(q-1)*(1-lam(r,t))/E(r,t)*lam(r,s)/lam(r,t)
    lhs=kap(r,s+j*y)*(g(s)-g(s-y)); rhs=y*kap(r,s)*der; c+=1
    if Lam(r,s)>1e-7: m=(lhs-rhs)/(abs(lhs)+abs(rhs)+1e-12); worst=min(worst,m); check(m>-1e-6,('D fixed Y',r,j,q,Y,s,eta))
print('   [float] smallest relative margin for fixed Y: %.2e'%worst)
for _ in range(5000):                                     # last step of Lemma 3 (y>0, j>=q+1), exact lower bound w
    d=Fr(random.randint(1,400),40); eta=Fr(random.randint(1,1000),1000); j=random.randint(2,9)
    c+=1; e0=min(eta,1/(1+d)); N=12
    w=sum((e0/N)*max(0,1-d*v/(1-v)) for v in [(i+1)*e0/N for i in range(N)])   # lower Riemann sum of a decreasing integrand
    w=float(w)+float(e0/N)*0.5*(1-max(0,1-float(d*e0/(1-e0))))                 # [float] trapezoid; integrand concave => still a lower bound
    check(w*(1+float(eta)*(1+d*j))>=float(eta)*(1-1e-12),('D elementary',d,eta,j))
done('D',c)

# ---------- E ----------
print('E. one-step inequality (10) and F_M(t) <= Phi_m(mean(p) t) (exact)')
c=0
for r,mmax,reps in ((1,5,40),(2,4,30),(3,3,30)):
    for m in range(2,mmax+1):
        for _ in range(reps):
            mode=random.randint(0,3)
            u=[rq(1,60) if mode<2 else (Fr(1,random.randint(5,50)) if random.random()<.5 else rq(5,60)) if mode==2 else 2+Fr(random.randint(-9,9),50) for _ in range(m)]
            s=sum(u)/m
            for k in range(2,m+1):
                A=Phi(m,s,r,k); B=Phi(m-1,s,r,k)
                rhs=sum(kap(r,x)*(A-Phi(m-1,(m*s-x)/(m-1),r,k)) for x in u); lhs=m*kap(r,s)*(A-B)
                c+=2; check(A>B,('E monotone in m',r,m,k)); check(rhs>lhs if len(set(u))>1 else rhs==lhs,('E one-step',r,k,u))
            if m<=4:
                for k in range(2,m+2):
                    v=F(u,r,k); c+=1; check(v<Phi(m,s,r,k) if len(set(u))>1 else v==Phi(m,s,r,k),('E bound',r,k,u))
done('E',c)

# ---------- F ----------
print('F. Theorem 2: singletons, r=1')
c=0
for p in [(1,2,3,4),(1,1,1,5),(1,5,5,5),(2,3,3,7),(1,10,100,1000),(1,2,2,3,9)]:
    n=len(p); p=tuple(Fr(x) for x in p)
    cur={(): {(frozenset(range(n)),frozenset()):Fr(1)}}       # history of (alive set, #singletons) -> law of hidden (alive, singleton set)
    for step in range(2*n):
        nxt={}
        for h,law in cur.items():
            tot=sum(law.values()); (M,_)=next(iter(law)); x=len(next(iter(law))[1]); PM=sum(p[i] for i in M)
            if len(M)==x: continue                              # nothing unseen: stopped
            ex=sum(math.prod((p[i] for i in Q),start=Fr(1)) for Q in itertools.combinations(M,x))
            for (MM,Q),w in law.items():
                c+=1; check(MM==M and w/tot==math.prod((p[i] for i in Q),start=Fr(1))/ex,('F hidden law',p,h))
            pd=sum(w*sum(p[i] for i in Q)/PM for (MM,Q),w in law.items())/tot
            c+=1; check(pd>=Fr(x,len(M)) and (pd>Fr(x,len(M)) or x==0 or len({p[i] for i in M})==1),('F death prob',p,h))
            for (MM,Q),w in law.items():
                for i in M:
                    st=(M-{i},Q-{i}) if i in Q else (M,Q|{i})
                    key=h+((tuple(sorted(st[0])),len(st[1])),)
                    dd=nxt.setdefault(key,{}); dd[st]=dd.get(st,Fr(0))+w*p[i]/PM
        cur=nxt
def path_law(p):
    n=len(p); out={}
    def go(st,path,w):
        if 0 not in st: out[path]=out.get(path,Fr(0))+w; return
        tot=sum(p[i] for i in range(n) if st[i]<2)
        for i in range(n):
            if st[i]<2:
                s2=st[:i]+(st[i]+1,)+st[i+1:]
                go(s2,path+(sum(1 for z in s2 if z==1),) if st[i]==0 else path,w*p[i]/tot)
    go((0,)*n,(),Fr(1)); return out
for n,ps in ((3,[(1,2,3),(1,1,9),(1,9,9),(99,100,101)]),(4,[(1,2,3,4),(1,1,1,9),(1,9,9,9),(99,100,100,101)])):
    U=path_law((Fr(1),)*n); pts=sorted(U)
    leq=lambda a,b: all(x<=y for x,y in zip(a,b))
    ups=[]                                                      # all upper sets of the path poset, as bitmasks
    above=[sum(1<<j for j,b in enumerate(pts) if leq(a,b)) for a in pts]
    seen={0}; stack=[0]
    while stack:
        z=stack.pop(); ups.append(z)
        for a in above:
            if z|a not in seen: seen.add(z|a); stack.append(z|a)
    for p in ps:
        L=path_law(tuple(Fr(x) for x in p)); diff=[U[a]-L.get(a,Fr(0)) for a in pts]; check(set(L)<=set(U),'F support')
        for z in ups: c+=1; check(sum(d for i,d in enumerate(diff) if z>>i&1)>=0,('F upper set',p,z))
    print('   n=%d: %d paths, %d upper sets, %d vectors p'%(n,len(pts),len(ups),len(ps)))
done('F',c)

# ---------- G ----------
print('G. [float] larger n, random p')
c=0; close=9
for n,r,reps in ((5,2,12),(6,1,12),(4,4,10),(7,1,3)):
    u=[float(x) for x in unif(n,r)]
    for _ in range(reps):
        sc=random.choice([.3,1,3]); p=tuple(math.exp(sc*random.uniform(-1,1)) for _ in range(n))
        v=tails_from(p,r,float)((0,)*n)
        for k in range(2,n+1): c+=1; close=min(close,u[k]-v[k]); check(v[k]<u[k]+1e-12,('G',p,r,k))
print('   smallest gap uniform minus p: %.2e'%close)
# closed formula (3) for the uniform tails [float quadrature]
for n,r in ((3,1),(5,1),(4,2),(6,3)):
    for k in range(1,n+1):
        h=.002; tot=0.
        for i in range(1,30001):
            s=i*h; e=math.exp(-s); Gb=e*sum(s**a/math.factorial(a) for a in range(r+1)); g=e*s**r/math.factorial(r)
            tot+=(4 if i%2 else 2)*g*(1-Gb)**(n-k)*(Gb-e)**(k-1)
        c+=1; check(abs(k*math.comb(n,k)*tot*h/3-float(unif(n,r)[k]))<1e-6,('G formula',n,r,k))
done('G',c)
# ---------- H ----------
print('H. [float] evidence only, for the open questions: partial collections with r>=2, and rays toward uniform')
c=0
for n,r,reps in ((3,2,60),(4,2,25),(3,3,30),(5,1,8)):
    for _ in range(reps):
        sc=random.choice([.3,1,3]); p=tuple(math.exp(sc*random.uniform(-1,1)) for _ in range(n)); ep=random.choice([.02,.3,2.])*sum(p)/n
        for stop in range(0,n):
            a=tails_from(p,r,float,stop)((0,)*n); b=tails_from(tuple(x+ep for x in p),r,float,stop)((0,)*n); d=tails_from((1.,)*n,r,float,stop)((0,)*n)
            for k in range(1,n-stop+1): c+=1; check(a[k]<=b[k]+1e-12 and b[k]<=d[k]+1e-12,('H',p,ep,r,k,stop))
done('H',c)
print('ALL PASSED' if not FAIL else '%d FAILURES'%len(FAIL),'%.1fs'%(time.time()-T0))
