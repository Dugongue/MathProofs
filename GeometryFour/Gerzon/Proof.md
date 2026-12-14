# Large prime symmetries at equality in the real Gerzon bound

Let $q\ge3$ be odd, $n=q^2-2$, $h=(n+1)/2$ and $N=nh$. Suppose $N$ equiangular real lines exist in dimension $n$. Let $G$ be the group of their orthogonal symmetries modulo scalar signs. For the classical dimension restrictions, the tight-design connection and recent lattice obstructions see [Xu, introduction and §3](https://arxiv.org/abs/2609.36725). For the relative bound see [Godsil, §21.3](https://www.math.uwaterloo.ca/~cgodsil/pdfs/bigGeom.pdf#page=261). We derive what we need about the frame directly.

**Proposition.** If a prime $p>q$ divides the order of $G$, a Sylow $p$-subgroup has order exactly $p$. Every element of order $p$ has one of the following fixed-line configurations. Here $t$ is the trace of the lift of order $p$ on the ambient space. Orient the fixed lines arbitrarily and let $S$ be their Seidel matrix, with zero diagonal and off-diagonal entries equal to the signs of the inner products.

| $t$ | Number of fixed lines | Necessary arithmetic | Further condition |
|---|---:|---|---|
| 0 | 0 | $p\mid n$ | |
| 1 | 1 | $p\mid n-1$ | |
| 2 | 3 | $p=q+2$ | The three signs can all be switched to positive |
| 3 | 6 | $p\mid n-3$ | $S^2=5I$ |

For example, in dimension 119 this allows only 13, 17, 29 and 59 among primes above 11, with respectively 3, 0, 6 and 1 fixed lines. This is a test for proposed symmetric constructions. It neither requires a large prime symmetry to exist nor proves nonexistence in that dimension. The argument uses an exact finite calculation for $3\le q\le99$.

## 1. Representation and fixed configuration

For unit representatives with absolute inner product $\lambda$, the rank-one projectors have Gram matrix $(1-\lambda^2)I+\lambda^2 J$ in the trace inner product. Here $J$ is the all-ones matrix. They form a basis of the symmetric matrices since the Gram matrix is positive definite. Their sum pairs equally with each projector and hence is a scalar matrix, with scalar $N/n=h$ by the trace. It follows that $1+(N-1)\lambda^2=h$, giving $\lambda=1/q$. Scale representatives $x_i$ to squared norm $q$. Their Gram matrix $B$ then has entries $q$ on the diagonal and $\pm1$ elsewhere, and $B^2=qh B$.

An orthogonal map fixing every line acts by the same sign everywhere by nonorthogonality and spanning. Thus $G$ acts faithfully on the lines. It lifts isomorphically to the determinant-one symmetries since $n$ is odd. This representation is rational in a basis of representatives, as the coordinates of every other representative are obtained by solving an integral Gram system.

Let $g$ have prime order $p>q$. Its nontrivial rational constituents have dimension $p-1$ and trace $-1$ by irreducibility of the prime cyclotomic polynomial. Let $c\ge1$ be their number, and $u$ the fixed dimension. Thus

$$
 n=u+(p-1)c,\qquad t=u-c=n-pc.
$$

The symmetric square permutes the projectors. Since $g^2$ has the same trace as $g$, the number of fixed lines is

$$
 f=(t^2+t)/2 .
$$

Their representatives are fixed pointwise since $p$ is odd. Applying the trace-rank inequality to their Gram matrix gives $(fq)^2\le u f(q^2+f-1)$. Consequently

$$
 f(q^2-u)\le u(q^2-1). \tag{1}
$$

The fixed-by-fixed block of $B$ is $qI+S$. In the corresponding block of $B^2$, each orbit of $p$ moving lines contributes an integer matrix divisible by $p$, since the two signs from an orientation change cancel. Therefore $(qI+S)^2\equiv qh(qI+S)$ modulo $p$. If $f\ge2$ the integers

$$
 s_{ij}=S_{ij}(S^2)_{ij},\quad i\ne j
$$

are sums of $f-2$ triangle signs. In particular

$$
 |s_{ij}|\le f-2,\qquad s_{ij}\equiv f-2\pmod2,\qquad
 2s_{ij}\equiv q(t-3)\pmod p. \tag{2}
$$

We will use both the integral size and the parity in lifting this congruence.

## 2. Bounds for $q\ge101$

Since $p\ge q+2$ we have $c<q$. If $u\ge q^2/2$ then $t=u-c>0.98u$ and $f>u^2/3$, while (1) gives $f<qu$ since $q^2-u=2+(p-1)c>q$. This is impossible. Hence $u<q^2/2$, so $f\le2u$ and $t^2\le3t+4q$. In particular $|t|<2.2\sqrt q$ and $u<1.22q$. Now

$$
 f\le u+\frac{u(u-1)}{q^2-u}<u+2 .
$$

Thus $f\le u+1$, $t^2\le t+2q+2$ and $|t|<1.5\sqrt q$. In particular $f<2q$.

For $f\le1$, the values $t=-1,-2$ would make $p$ divide $q^2-1$ or $q^2$, impossible since $p>q$ is odd. This gives the first two rows. Assume $f\ge2$.

## 3. The constant case

When $f\le p+1$ all $s_{ij}$ coincide, because two different values in (2) differ by at least $2p$. Denote the common value by $s$. Then

$$
 S^2=(f-1)I+sS.
$$

If the two roots are irrational, their multiplicities agree, so trace zero forces $s=0$. By (2) this gives $t=3$, hence $f=6$.

Otherwise both roots are integers of absolute value at most $f-1$ by the row-sum norm. Modulo $p$ the polynomial has $-q$ as a root. Indeed $2(f-1)=(t+2)(t-1)$ and $t+2\equiv q^2$. One integral root must therefore be $-q$ or $b=p-q$, using $f-1\le p$.

If the root is $-q$, the other is $(f-1)/q$, a positive integer less than two. Thus $f-1=q$. If the root is $b$, it is even. Modulo two, $S$ is $J+I$ whose characteristic polynomial has zero as a root of multiplicity at most one. Hence $b$ has multiplicity one, the other root is $-1$ by the trace and integrality, and $f-1=b$.

In either case $(f-1)^2\equiv q^2\equiv t+2$ modulo $p$. But

$$
 4((f-1)^2-t-2)=(t+2)(t-2)(t+1)^2.
$$

The bound on $|t|$ and $f\ge2$ leave only $t=2$. Thus $f-1=2=b$, $p=q+2$, and $s=1$, so the three signs have positive product.

## 4. Excluding the long interval $f>p+1$

In this case $u>p$ and

$$
 t>p-c>p-q^2/p=b(1+q/p).
$$

Since $b<t<1.5\sqrt q$, we have $q/p>0.86$, hence $b<0.82\sqrt q$. The congruence $t\equiv b^2-2\pmod p$ now gives equality by size. As $b$ is even, $t\equiv2\pmod4$ and $f$ is odd. The integer

$$
 s_0=-b(t-3)/2
$$

has absolute value less than $0.62q$. In fact $f\le u+1\le q+1.5\sqrt q+1<1.17q$. By (2), each $s_{ij}$ equals one of $s_0,s_0+p,s_0-p$. If $s_0$ is odd only $s_0$ is possible. The roots are then $b$ and $-b(t-1)/2$ by substitution. Again the even eigenvalue $b$ has multiplicity at most one, forcing $b=f-1$, impossible here.

Suppose $s_0$ is even. Both choices $s_0\pm p$ may now occur. Put $r_i=\prod_{j\ne i} S_{ij}$ and switch to $S'_{ij}=r_i S_{ij}r_j$. The product of all triangle signs on edge $ij$ is $S_{ij}^{f-2}r_i r_j=S'_{ij}$ since $f$ is odd. It also equals $(-1)^{(f-2-s_{ij})/2}$. The two choices give opposite signs. Hence for one global $\epsilon=\pm1$,

$$
 (S')^2=(f-1-\epsilon p)I+s_0 S'+\epsilon p J .
$$

It follows that $S'$ commutes with $J$, with constant integral row sum $k$. On the rational subspace perpendicular to the ones vector the quadratic relation has discriminant

$$
 R^2-4\epsilon p,\qquad R=b(t+1)/2 .
$$

Here $R$ is even because $s_0$ is even. Also $R<0.66q<p-1$ by the bounds on $b,t$. A square discriminant would express $\epsilon p$ as $(R/2)^2-d^2$ for an integer $d$, requiring $R=p+1$ or $p-1$ by primality. Thus the roots are irrational and have equal multiplicities on that subspace. Trace zero gives $k=-(f-1)s_0/2$, contradicting $|k|\le f-1$ since $t=b^2-2$ and $f>p+1$ force $b\ge4$ and $|s_0|>2$.

## 5. Small parameters and Sylow order

Run [Check.py](Check.py) with Python 3.9 or later. For each odd $q$ from 3 through 99 it enumerates primes $q<p\le n+1$ and all $1\le c\le n/(p-1)$, the only possible ranges by rationality. It applies (1), then lists the possible values in (2). Every case with $f\ge2$ has at most one such value. For a single value $s$ the multiplicity of the positive root is $f(D-s)/(2D)$ with $D=\sqrt{s^2+4(f-1)}$. Testing integrality, or equal multiplicities for irrational roots, leaves 147 parameter triples in total, all in the table. No sufficiency is asserted.

Finally let $P$ be a Sylow $p$-subgroup. Its center contains an element of order $p$. The $f<p$ lines it fixes form a $P$-invariant set and each is fixed by $P$. All remaining orbits have size divisible by $p$. We have

$$
 N-f=(n-t)(n+t+1)/2 .
$$

Here $0<n-t\le n<p^2$ and $n+t+1\equiv 2t+1\pmod p$. Thus $p^2$ does not divide $N-f$ except possibly for $p=5,t=2$ or $p=7,t=3$. The latter would require $q^2\equiv5\pmod7$, impossible. Outside the exception some orbit has size $p$. Its image in the symmetric group of degree $p$ has order $p$. Any nontrivial kernel would contain an element of order $p$ fixing at least $p$ lines, contrary to the table.

For $p=5,t=2$ we have $q=3,n=7$. A group of order divisible by 25 contains a subgroup of order 25, either cyclic or elementary abelian. The former needs rational dimension at least 20 by the cyclotomic polynomial. The latter needs at least two distinct character kernels for faithfulness and each nontrivial character comes with its four-element Galois orbit, requiring dimension at least eight. This proves the Sylow assertion.
