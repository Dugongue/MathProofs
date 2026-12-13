# A shifted elliptic quotient and the face (11, 60, 61)

**Theorem.** The fourteen reduced Pythagorean faces in the table below admit no positive rational third edge completing a perfect cuboid. Together with [the four-curve sieve](FourCurveSieve.md) and [the unit-disk calculation](UnitDisks.md), this also covers all 28 reduced Pythagorean faces of hypotenuse at most 184, irrespective of scale.

The main example uses just **two** rank-one elliptic curves. One has a non-torsion point at the boundary $c=0$. To deal with this we prove a stability estimate for the corrected logarithm around a non-torsion point. This is a paper proof with an exact finite verification. It does not claim priority or settle the unrestricted problem.

## 1. Why use the shifted quotient?

Fix $a^2+b^2=d^2$ with $0<a<b$ and $\gcd(a,b)=1$. A completion makes $x=c^2$, $x+a^2$, $x+b^2$, $x+d^2$ rational squares. In addition to the curves for pairs of constants, use

$$
X=x+a^2,\qquad E_* \colon y^2=X(X+A)(X+B),\quad A=b^2-a^2,\ B=b^2.
$$

Its factors are the last three squares. The boundary point $R$ has $X=a^2$, $y=abd$. Translating the abscissa by $b^2$ gives the alternative model $Y^2=Z(Z-a^2)(Z-b^2)$ in [Ganz, Proposition 3.18](https://hexagonmath.org/pdf/2612.00860v1#page=34). A point of infinite order prevents the direct rank-zero argument there. Here $R$ itself supplies the slope.

We also use one or two ordinary curves for selected pairs $(j,k)$ among $(a,b),(a,d),(b,d)$. In this note their coefficients are $A=j^2,B=k^2$, so all models have the same notation. We use the multiplication identities, local corrections $C_q$ and corrected logarithm $H$ of [ThreeSlopes.md](ThreeSlopes.md), and the unit tests of [UnitDisks.md](UnitDisks.md). The identities apply to the shifted curve as written, with $L=A+B$, $K=AB$. Their derivations use the split cubic and coprimality, with no requirement that $A$ itself be a square. This includes the table of local corrections, where the two colliding roots are separated to depth $n=v_q(AB)$ or $n=v_q(B-A)$.

For clarity, the gcd series and the formula for $H(mP)$ also apply if $mP$ is the identity. Put $(U,V)=(1,0)$ and $C_q=H=0$ there. The polynomial and gcd identities hold on that input. In the unit test with $mP$ the identity, the slope congruence reads $0=0$ since the denominator polynomial is zero.

### Rank certificate for the shifted curve

Use the split descent matrix of [FourCurveSieve.md](FourCurveSieve.md) with columns for $[X]$ supported at $-1$ and primes of $AB$, and for $[X+A]$ at $-1$ and primes of $A(B-A)$. The real sign condition and the local enumeration at two use roots $0,-A,-B$ exactly as before. At odd $q$ impose the following conditions.

- If $q\mid A$, the first two classes are equal locally because $B$ is a square unit.
- If $q\mid B$, then $v_q(X+A)$ is even. For $q\equiv1\bmod4$, $X+A$ is a local square. For $q\equiv3\bmod4$, $v_q(X)$ is even.
- If $q\mid B-A$, then $v_q(X)$ is even. For $q\equiv1\bmod4$, $X$ is a local square. For $q\equiv3\bmod4$, $v_q(X+A)$ is even.

For the second row the colliding pair is $X,X+B$. Away from the collision their ratio is a square, and at positive valuation of $X$ the third factor has unit class $[-a^2]$. In the nonsquare case, $v_q(X)$ is at least $v_q(B)$ since a smaller valuation would make the ratio a square. Equality or the square product then forces even valuation since $B=b^2$. The last row has the identical argument with the colliding pair $X+A,X+B$, separation $B-A=a^2$, and third unit class $[-b^2]$. This proves the rank upper bound by the same injection as before. Every curve selected by the certificate has upper bound one and a depth-one reference multiple at the primes used. Thus its rank is exactly one.

## 2. Stability at the non-torsion boundary

Write $z=1/X$ and let $p$ be a test prime as in the rank-one lemma. For points $Q,T$ of positive depth on a rank-one curve, with $z(Q)-z(T)$ divisible by $p^s$ for $s\ge2$, we claim

$$
H(Q)-H(T)\in p^{s-1}\mathbb Z_p.
$$

It is enough to treat nonidentity points. To see the claim put

$$
Z(Q)=\lim_{i\to\infty}p^{-2i}z(p^iQ),\qquad
J(Q)=\lim_{i\to\infty}p^{-2i}H(p^iQ).
$$

The power series in [the rank-one lemma](ThreeSlopes.md) give $f_p(z)=p^2z+O(z^2)$ and $H(pQ)=p^2H(Q)+\log_p F_p(1,z)$ with $\log_p F_p(1,z)=O(z^2)$. Here $F_p$ denotes the numerator of multiplication by $p$. The depth increases by one per step, so successive differences in either limit have valuation at least $4r+2i-2$ if the starting depth is $r$. In particular $Z$ has valuation $2r$, by the normalized unit calculation there, and $J$ has valuation at least $2r-1$. Commuting multiplication by any $m>0$ past $p^i$ and using the same expansions gives $Z(mQ)=m^2Z(Q)$ and $J(mQ)=m^2J(Q)$. By rank one, $J/Z$ is constant on these points with valuation at least $-1$.

For two arguments of valuation at least $2+2i$, the difference of their images under $f_p$ gains at least two digits by integrality of the series and its linear coefficient $p^2$. Thus $Z(Q)-Z(T)$ has valuation at least $s$, and $J(Q)-J(T)$ at least $s-1$. In the series for $J-H$, the $i$-th summand difference has valuation at least

$$
(s+2i)+(2+2i)-(2i+2)=s+2i.
$$

Indeed $F_p(1,z)$ has no linear term and the logarithm preserves valuations of differences of units congruent to one. This proves the claim.

Now suppose $r=v_p(c)>0$. For the shifted point $P_*$ and $R$, the abscissas differ by $c^2$. Let $m=\#E_*(\mathbb F_p)$, a unit at $p$ in the certificate. The normalized multiplication numerator $F_m(X,1)$ is a unit at $X=a^2$ and changes by a multiple of $p^{2r}$. The denominator $G_m(X,1)$ changes by a multiple of $p^{2r+1}$, since it is the square of a division polynomial, with a unit factor $4y^2$ in the even case after extracting $2y$. The squared polynomial vanishes modulo $p$ at $R$ because $mR$ reduces to infinity. Thus

$$
z(mP_*)-z(mR)\in p^{2r+1}\mathbb Z_p.
$$

Both have depth one as the certificate verifies that depth for $mR$. Applying stability and the multiplication identity to these points yields, for $x=U/V$ reduced,

$$
\log_p V-\sum_q \big(C_q(P_*)-C_q(R)\big)\log_p q
\ \in\ p^{2r}\mathbb Z_p. \tag{1}
$$

This higher precision matters at arbitrarily deep points in the disk.

## 3. Combining the slopes

Use the local pattern enumeration and unit test of [UnitDisks.md](UnitDisks.md). Each shifted abscissa $X=x+a^2$ uses the same denominator $V$ and the root centers are translated back by $-a^2$ when computing correction depths. Let $\Delta$ subtract each subsequent coordinate from the first. The vector to test is $W_q=\Delta(C_q(P_i))$ across all selected curves.

For unit $x$ the multiplication polynomial test uses $X=x+a^2$ for the shifted coordinate. At negative valuation of $c$, all abscissas have the same depth and their reciprocal units agree modulo $p$ after normalization. Consequently the negative-valuation test, including its exception at $W_q=0$ for all $q$, is unchanged.

For positive valuation of $c$, form the baseline vector $B_q$ whose ordinary entries are $v_q(jk)$ and whose final entry is $C_q(R)$. The vector of scaled slopes $S$ has ordinary entries $\alpha_i/(jk)^2$ and final entry **zero**. Equation (1) and the ordinary translated-point formula give

$$
\sum_q W_q\ell_p(q)
=\sum_q \Delta(B_q)\ell_p(q)-t\Delta S,\qquad
t=(c/p)^2\bmod p.
$$

If $W_q=\Delta(B_q)$ for every $q$, the translated ordinary corrected logarithms equal the left side of (1) before reduction. Thus every ordinary slope would be zero, by division by $p^{2r-1}$ and the rank-one lemma. This excludes the exact baseline whenever the scaled vector is nonconstant, even when only one ordinary curve is available.

## 4. Coupling the two component corrections for (11, 60, 61)

Here we use just the ordinary pair $(11,61)$ and the shifted quotient. The ordinary point with $X=c^2$ is twice some rational point $T$ because all three factors are squares. We claim

$$
v_{11}(X(T))\equiv v_{61}(X(T))\pmod2.
$$

In fact the descent matrix gives dimension at most three for the quotient by doubling. Three independent classes come from the points at abscissas $-11^2,11\cdot61,484$. Their first classes are $[-1],[11\cdot61],[1]$. The last point has second class $[484+121]=[5]$, which is nontrivial. These points therefore span, proving the parity claim for any such half.

For $q=11,61$ the separation on the ordinary curve is $n=2$. The local doubling table shows $C_q(2T)=1$ when $v_q(X(T))$ is odd, and zero otherwise. Indeed the only possible odd valuation is one, since negative valuations are even and valuations above two must have the parity of two by the cubic equation. On the shifted curve the correction at $61$ vanishes by good reduction. At $11$ the colliding factors are $x+b^2$ and $x+d^2$, which cannot have positive valuation since $-1$ is nonsquare. Therefore $W_{11}=W_{61}$. This leaves just two patterns, eliminated by $13$ and $17$.

## 5. Exact calculation

The successive counts refer to the primes in the preceding column in order. The first row includes the parity check before applying the primes.

| Reduced face | Primes | Counts |
|---|---|---|
| $(11,60,61)$ | 13, 17 | $4\to2\to1\to0$ |
| $(39,80,89)$ | 11, 19, 29 | $180\to22\to1\to0$ |
| $(95,168,193)$ | 11, 13, 17 | $192\to16\to1\to0$ |
| $(25,312,313)$ | 11, 17, 23 | $240\to34\to3\to0$ |
| $(204,253,325)$ | 19, 29 | $432\to25\to0$ |
| $(225,272,353)$ | 11, 13, 19, 23 | $450\to55\to9\to1\to0$ |
| $(407,624,745)$ | 17, 19, 23 | $720\to72\to9\to0$ |
| $(57,1624,1625)$ | 17, 23, 31 | $1536\to147\to17\to0$ |
| $(671,1800,1921)$ | 23, 29, 31 | $1440\to105\to6\to0$ |
| $(395,3108,3133)$ | 11, 17, 19, 23 | $864\to118\to7\to1\to0$ |
| $(3663,4216,5585)$ | 13, 19, 23 | $1728\to209\to8\to0$ |
| $(1628,5355,5597)$ | 13, 19, 23, 31 | $3888\to493\to43\to4\to0$ |
| $(111,6160,6161)$ | 17, 19, 29, 41 | $1440\to105\to7\to2\to0$ |
| $(4921,8160,9529)$ | 11, 23, 29, 43 | $5184\to492\to44\to2\to0$ |

At hypotenuse at most 184 the four-curve test leaves exactly $(11,60,61),(39,80,89),(48,55,73)$. The first two occur here and the third in [UnitDisks.md](UnitDisks.md). All bounds refer to the primitive shape. No bound is placed on the denominator or numerator of $c$.

Save the code appendices of [FourCurveSieve.md](FourCurveSieve.md) and [ThreeSlopes.md](ThreeSlopes.md) as `face_sieve.py` and `three_slopes.py` alongside this Python 3.10+ script. The point lists are ordered by $(a,b),(a,d),(b,d)$, with omitted entries marked by `None`.

```python
from three_slopes import valuation, correction, differences, log_one, residue
from face_sieve import cls, primes, bounds, unit, dual, f2rank
from fractions import Fraction as F
from itertools import combinations, product
from functools import cache
from math import isqrt


def image(A,B):
    roots = (0,-A,-B)
    h=max(unit(i-j,2)[0] for i in roots for j in roots if i!=j)
    yield 0
    for k in (-2,-1):
        for u in (1,3,5,7):
            v,w,z=(cls(u-(e<<-k),2)^(-k%2) for e in roots)
            if v^w^z==0:yield v+8*w
    for root in roots:
        for k in range(h+5):
            for u in (1,3,5,7):
                dif=[root+(u<<k)-e for e in roots]
                if any(t%(2<<k)==0 for t in dif):continue
                v,w,z=(cls(t,2) for t in dif)
                if v^w^z==0:yield v+8*w


def rank(a,b):
    A=b*b-a*a;B=b*b
    us=[-1]+list(primes(A*B))
    vs=[-1]+list(primes(A*(B-A)))
    cols=[(x,1) for x in us]+[(1,y) for y in vs]
    rows=[1|(1<<len(us))]
    for p in sorted((set(us)|set(vs)|{2})-{-1}):
        bits=3 if p==2 else 2
        values=[cls(x,p)+(cls(y,p)<<bits) for x,y in cols]
        if p==2:tests=dual(image(A,B),6)
        elif A%p==0:tests=(5,10)
        elif B%p==0:tests=(4, 8 if p%4==1 else 1)
        else:tests=(1, 2 if p%4==1 else 4)
        for test in tests:
            rows.append(sum(((v&test).bit_count()%2)<<i for i,v in enumerate(values)))
    return len(cols)-f2rank(rows)-2


def powers(l,k,x,m,N):
    t=(4*x*(x*x+l*x+k))%N
    @cache
    def f(n):
        if n<=0:return 0
        if n<=2:return 1
        if n==3:return (3*x**4+4*l*x**3+6*k*x*x-k*k)%N
        if n==4:return 2*(x**6+2*l*x**5+5*k*x**4-5*k*k*x*x-2*l*k*k*x-k**3)%N
        j=n//2
        if n%2:
            A=f(j+2)*f(j)**3
            B=f(j-1)*f(j+1)**3
            return ((A-B*t*t) if j%2 else (A*t*t-B))%N
        return f(j)*(f(j+2)*f(j-1)**2-f(j-2)*f(j+1)**2)%N
    G=f(m)**2*(1 if m%2 else t)%N
    F=(x*G-f(m-1)*f(m+1)*(t if m%2 else 1))%N
    return F,G


def branch(A,B,e,q):
    if A*B%q==0:return valuation(A*B,q),-e
    if (B-A)%q==0:return valuation(B-A,q),-e-A
    return 0,0


def localsets(face,curves):
    qs=sorted(set(primes(face[0]*face[1]*face[2]*(face[1]**2-face[0]**2))))
    roots=[0]+[-a*a for a in face]
    for q in qs:
        h=max(valuation(x-y,q) for x,y in combinations(roots,2))
        choices={(F(0),)*(len(curves)-1)}
        for r in roots:
            for k in range(2,h+3,2):
                w={x:k if x==r else min(k,valuation(x-r,q)) for x in roots}
                if any(t%2 for t in w.values()): continue
                if any(k-t>=(3 if q==2 else 1) and cls(r-x,q)!=0 for x,t in w.items()):continue
                vals=[correction(q,n,min(n,w[e])) if n else F(0)
                      for n,e in (branch(*curve,q) for curve in curves)]
                choices.add(tuple(vals[0]-x for x in vals[1:]))
        yield q,sorted(choices)


def multiple(A,B,u,v,n):
    x0=F(u,v)
    y2=x0*(x0+A)*(x0+B)
    y0=F(isqrt(y2.numerator),isqrt(y2.denominator))
    if y0**2!=y2:
        raise ArithmeticError("invalid point")
    x,y=x0,y0
    for bit in bin(n)[3:]:
        slope=(3*x*x+2*(A+B)*x+A*B)/(2*y)
        xx=slope*slope-A-B-2*x
        x,y=xx,slope*(x-xx)-y
        if bit=='1':
            slope=(y-y0)/(x-x0)
            xx=slope*slope-A-B-x-x0
            x,y=xx,slope*(x-xx)-y
    return x.numerator,x.denominator


def local(A,B,u,v,q):
    n,e=branch(A,B,0,q)
    return correction(q,n,min(n,valuation(u-e*v,q))) if n else F(0)


def slope(A,B,u,v,p,n,qs):
    U,V=multiple(A,B,u,v,n)
    if valuation(V,p)!=2:
        raise ValueError("wrong depth")
    lam=log_one(U,p)-sum(local(A,B,U,V,q)*log_one(q,p) for q in qs)
    return residue(F(lam)*U/(V//p**2),p)


def test(face,points,primes_):
    a,b,d=face
    pairs=[v for v,pt in zip(combinations(face,2),points) if pt]
    rs=bounds(*face)
    if any(j!=1 for j,pt in zip(rs,points) if pt) or rank(a,b)!=1:
        raise ValueError("rank test")
    curves=[(i*i,j*j,0) for i,j in pairs]+[(b*b-a*a,b*b,a*a)]
    refs=[pt for pt in points if pt]+[(a*a,1)]
    qs,opts=zip(*localsets(face,curves))
    patterns=list(product(*opts))
    print(face,'initial',len(patterns))
    zero=tuple((F(0),)*(len(curves)-1) for _ in qs)
    baseline=[tuple(F(valuation(i*j,q)) for i,j in pairs)+(local(b*b-a*a,b*b,a*a,1,q),) for q in qs]
    shift=tuple(tuple(w[0]-x for x in w[1:]) for w in baseline)
    if face == (11,60,61):
        patterns=[pat for pat in patterns if pat[qs.index(11)]==pat[qs.index(61)]]
        print('after parity',len(patterns))
    for p in primes_:
        if p in qs:continue
        for A,B,e in curves:
            for q in qs:
                n,_=branch(A,B,e,q)
                for w in range(n+1):
                    if n and correction(q,n,w).denominator%p==0:raise ValueError("denominator")
        orders=[1+sum(1 if (c:=x*(x+A)*(x+B)%p)==0 else 2 if pow(c,(p-1)//2,p)==1 else 0 for x in range(p)) for A,B,e in curves]
        try:
            raw=[slope(A,B,u,v,p,n,qs) for (A,B,e),(u,v),n in zip(curves,refs,orders)]
        except ValueError:continue
        scaled=[r*pow(i*j,-2,p)%p for (i,j),r in zip(pairs,raw)]+[0]
        shifts=[residue(sum(w*log_one(q,p) for q,w in zip(qs,col)),p) for col in zip(*baseline)]
        sq={x*x%p for x in range(p)}
        valid=set()
        for s in sq-{0}:
            if not all((s+y*y)%p in sq for y in face): continue
            if (root:=next((y for y in face if (s+y*y)%p==0),None)):
                lifts=[(-root*root+p*p*t)%p**3 for t in sq]
            else:
                lifts=[s+p*t for t in range(p)]
            for x in lifts:
                values=[]
                for (A,B,e),m,al in zip(curves,orders,raw):
                    U,V=powers(A+B,A*B,x+e,m,p**3)
                    if V%p**2 or U%p==0:raise ValueError("bad lift")
                    values.append(pow(m,-2,p)*(log_one(U,p)-al*(V//(p*p))*pow(U,-1,p)))
                valid.add(differences(values,p))
        markers=[]
        for sl,offset,base in [(raw,[0]*len(curves),zero),(scaled,shifts,shift)]:
            for t in sq:
                v=differences([s-t*r for s,r in zip(offset,sl)],p)
                if t==0 and len(set(sl))>1:
                    markers.append((v,base))
                else:
                    valid.add(v)
        def keep(pat):
            t=tuple(residue(sum(w*log_one(q,p) for q,w in zip(qs,col)),p) for col in zip(*pat))
            return t in valid or any(t==e and pat!=base for e,base in markers)
        patterns=[pat for pat in patterns if keep(pat)]
        print(p,len(patterns),end='; ')
        if len(patterns)==0:break
    print()
    return not patterns

if __name__=='__main__':
    from face_sieve import faces
    small=list(faces(184))
    if len(small)!=28 or sorted(z for z in small if 0 not in bounds(*z))!=[(11,60,61),(39,80,89),(48,55,73)]:
        raise ValueError('small faces')
    for face,points in [
        ((11,60,61),[None,(484,1),None]),
        ((25,312,313),[(47775,1),(25150225,121),None]),
        ((395,3108,3133),[None,(38553975,1),(7048836444,1)]),
        ((111,6160,6161),[(3118189800,529),(224759441,13924),None]),
        ((3663,4216,5585),[(4073263104,25),None,(37114776815,37249)]),
        ((1628,5355,5597),[(328513185,64),(12142670656,841),None]),
        ((4921,8160,9529),[(242939928,1),(1578469321,49),None]),
        ((39,80,89),[(188760, 1),None,(17800,1)]),
        ((95,168,193),[(80465,16),(11209633,529),None]),
        ((204,253,325),[None,(1225275,49),(336375,1)]),
        ((225,272,353),[(3102840,1),None,(26571016,1)]),
        ((407,624,745),[None,(22201,1),(37834080,1)]),
        ((57,1624,1625),[(379708977,44944),(844740,1),None]),
        ((671,1800,1921),[None,(9683761,1),(38957880,1)])]:
        if not test(face,points,[11,13,17,19,23,29,31,37,41,43,47]):
            raise ValueError("unresolved face")
```
