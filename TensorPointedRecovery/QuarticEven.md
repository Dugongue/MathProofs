# Extracting a bivector from quartic traces in characteristic two

**Research draft.** Let $k=\mathbb F_q$ have characteristic two, $X=k^h$, $V=\Lambda^2 X$ and $m=\binom h2$. The product
$$
 w: \Lambda^2 V\longrightarrow\Lambda^4 X,\qquad
 u\wedge_V v\longmapsto u\wedge_X v
$$
is well defined since the exterior square of each bivector under this product is zero in characteristic two. Write $\pi$ for the analogous product on the dual side and $i=w^*$. We have $\pi i=1$, since there are three pairings. Use the model of [joint traces, §4](ShortTraces.md). Draw independently a uniform $B\in\ker\pi$, a uniform $\Omega\in\Lambda^4 X^*$ and a uniform $\omega\in\Lambda^3 X^*$.

**Theorem.** For each fixed $D>0$, a deterministic polynomial-time procedure returns a nonempty bounded equivariant list of nonzero elements of $V$, or declines. Its decline probability is at most $q^{-Dm}$ for all sufficiently large $h$. The bound on list size may depend on $D,q$.

Consider the alternating pencil $P(z)=B+z i\Omega$. We first estimate two losses in the count of constraints on polynomial kernel vectors. In all intermediate probability bounds the desired exponent constant may be increased before combining estimates.

## 1. The loss for the first form

Fix a uniform flag $U\le W\le V$ of dimensions $g,s$ with $g$ fixed and $g\le s\le\delta m$, $\delta=10^{-11}$. Put
$$
 a(W)=\dim((W\wedge_V V)\cap\operatorname{im}\pi^*).
$$
We claim $\mathbb E q^{6a(W)/5}\le 2$ for large $h$.

A nonzero bivector of $V$ of rank $r$ in $W\wedge_V V$ has $r\le2s$ and its support meets $W$ in dimension at least $r/2$. Indeed its support is the image of contraction, and $W^\perp$ in the dual is isotropic. Its restriction to the dual of the support therefore has image dimension at most $r/2$. For fixed support the probability of the required intersection is at most
$$
       16q^{-(r/2)(m-s-r/2)}
$$
by counting the $r/2$-spaces in it and the probability a given one lies in $W$.

Let $N_r$ count the nonzero rank-$r$ members of the intersection defining $a$. By [the four-form count](FourCount.md), $N_r\le q^{0.39mr}$, since $\pi^*$ is precisely the three-pair embedding. Thus
$$
 \mathbb E\Big(\sum_r N_r\Big)^{6/5}
 \le m^{1/5}\sum_{1\le r\le2s}q^{0.39mr/5}\mathbb E N_r
 \le16m^{1/5}\sum_{1\le r\le2s}
 q^{0.468mr-(r/2)(m-s-r/2)}=o(1).
$$
This proves the claim, using $(1+x)^{6/5}-1=O(x^{6/5})$ for integers $x\ge0$.

For later use, for *any* fixed-dimensional $Y\le V$ we have $a(Y)=O_{\dim Y}(h)$. Give basis letters weights $2^j$ and use largest-weight pivots for a basis of $Y$. Extend by nonpivot pairs to a basis of $V$. Products in the exterior square of this basis have distinct leading monomials, and those spanning $Y\wedge_V V$ contain a pivot pair in every leading monomial. In the image of $\pi^*$ the highest four-set contributes all three pairings with equal weight. For each to contain a pivot pair at least three vertices must occur among the pivot vertices. This leaves only $O_{\dim Y}(h)$ possible highest four-sets, proving the bound by elimination.

## 2. The loss for the second form

Put
$$
 b(W,U)=\dim\ker\left(w\big|_{\Lambda^2 W+U\wedge_V V}\right).
$$
We claim $\mathbb E q^{6b(W,U)}\le q^{O_g(h)}$. Fix $U$. The space $Z=w(U\wedge_V V)$ has dimension at least $g\binom{h-2g}2=gm-O_g(h)$. Indeed multiply each pivot vector of an echelon basis of $U$ by every coordinate pair avoiding all pivot vertices. The leading four-sets are distinct, since their intersections with the pivot vertices identify the pivot pairs. Thus the kernel already on $U\wedge_V V$ costs only $O_g(h)$ dimensions.

Sample $s-g$ independent uniform draws $v_j$ in $V$, conditioning afterwards on linear independence modulo $U$ at cost at most four in probability. The extra kernel dimension is then the nullity $b'$ of the map
$$
  \Lambda^2 k^{s-g}\longrightarrow \Lambda^4 X/Z,\qquad
  e_j\wedge e_l\longmapsto v_j\wedge_X v_l\bmod Z .
$$
Before conditioning, for a fixed coefficient array of alternating rank $r>0$ the probability of mapping to zero is
$$
            \mathbb E_{\xi\in Z^\perp}q^{-r\operatorname{rank}(i\xi)/2}.
$$
Indeed expand the indicator by additive characters on the quotient. Change basis in the coefficient space to obtain $r/2$ disjoint pairs of uniform independent draws. For each pair the character average equals the probability its first vector belongs to the radical of $i\xi$.

A uniform $\xi\in Z^\perp$ has $\operatorname{rank}(i\xi)\ge m/100$ except with probability at most $q^{-m^2/12}$ for large $h$. The domain has dimension at least $\binom h4-gm=(1/6-o(1))m^2$, and at most $q^{2m^2/100}$ matrices have rank below $m/100$ by factorization. Hence each array costs probability at most $q^{-rm/200}+q^{-m^2/12}$.

Count ordered sextuples of arrays in the kernel by their largest rank $r$. At most $q^{12sr}$ sextuples have ranks at most $r$, again by factorization, and it suffices to impose just one equation of largest rank. It follows that
$$
 \mathbb E q^{6b'}\le1+\sum_{r=1}^{s}q^{12sr}
                  (q^{-rm/200}+q^{-m^2/12})=1+o(1).
$$
Conditioning as above and including the first kernel proves the claim. By Hölder with §1,
$$
                    \mathbb E q^{a(W)+b(W,U)}\le q^{O_g(h)}.
                    \tag{1}
$$

## 3. Singular pencils

Choose a fixed integer $g>2D+10$ and $t=\lceil g/\delta\rceil$. If the generic nullity is at least $t$, take $t$ independent polynomial kernel vectors greedily by shortest degree outside the previous rational span. All their coefficient vectors are independent by the gap argument of [the odd case, §2](QuarticOdd.md), which uses only pencil degree one. In particular the first $g$ have total coefficient count $s\le gm/t\le\delta m$ by nondecreasing degrees. Let $W$ span these coefficients and $U$ their $g$ leading coefficients.

The second form annihilates $U$ against $V$. It also vanishes on $W$ against itself since for the polynomial vectors one has
$$
       (x+z)v_j(x)^{\mathsf t}(i\Omega)v_l(z)=0
$$
by the two kernel equations and symmetry. For a fixed independent coefficient list these requirements cost probability
$$
                 q^{-\binom{s}2-g(m-s)+b(W,U)}
$$
since $\dim(\Lambda^2 W+U\wedge_V V)=\binom{s}2+g(m-s)$. Conditional on $\Omega$, the equations prescribe $B$ on $W$ against all vectors. This costs probability at most $q^{-ms+s(s+1)/2+a(W)}$ by duality with $\ker\pi$.

For fixed lengths there are at most $q^{ms}$ independent coefficient lists, inducing uniform flags. Using (1) and summing over lengths gives probability at most
$$
       (m+1)^g\max_{g\le s\le\delta m} q^{s-g(m-s)+O_g(h)}
                         \le q^{-(D+1)m}.
$$
For positive generic nullity below $t$, take the nonzero elements of the specialization of the rational kernel at zero. As in [the odd case, §2](QuarticOdd.md), normalizing a kernel basis on a minor of minimal valuation gives a regular basis and the full intrinsic specialization in polynomial time. Decline at nullity at least $t$.

## 4. Regular pencils

For every fixed $\theta>0$, except with probability at most $q^{-(D+1)m}$ on the regular locus, $i\Omega$ and every geometric pencil value have corank at most $\theta m$. To see this, count ordered independent $l$-tuples in the kernel of $i\Omega$ for a sufficiently large fixed $l$. The pivot bound for $Z$ in §2 gives at least $lm-O_l(h)$ conditions per tuple, so the expected count is at most $q^{O_l(h)}$. Corank above $\theta m$ supplies at least $q^{l\theta m-O_l(1)}$ tuples.

For a finite parameter $\lambda$ of excessive corank its degree $e$ is at most $1/\theta$ by determinant multiplicity at the conjugates. Condition on $\Omega$. As in [the odd case, §1](QuarticOdd.md), all $es$ conjugate vectors of an independent kernel $s$-tuple over $\mathbb F_{q^e}$ are independent on the regular locus. They lie in distinct eigenspaces by conjugate group, using $P(z_0)^{-1}i\Omega$ at any regular parameter $z_0$. Expanding each vector in a ground basis gives $es$ independent ground vectors by separability. Thus the equations prescribe $B$ on an $es$-space against $V$. For fixed $s,e$ this costs at least $esm-O_{e,s}(h)$ conditions by the deterministic bound of §1. Sum over at most $q^{esm}$ tuples and compare with $q^{es\theta m-O_{e,s}(1)}$ tuples when corank is excessive. Take $s,l$ sufficiently large and sum over the bounded set of possible $\lambda$.

Choose a sufficiently large fixed $a$ and take $\theta=1/(10a)$. In a fixed extension $E$ of polynomial size exceeding $2m+2a+2$, take the first $a$ distinct regular parameters $x_j$ in a fixed order. Each $Q_j=P(x_j)^{-1}$ is alternating by congruence. Every nonzero $E$-linear combination has rank at least $4m/5$ under our corank bounds. Indeed at another regular parameter $z_0$ put $T=P(z_0)^{-1}i\Omega$. The fractions $1/(1+(x_j-z_0)t)$ have distinct simple poles. Their nontrivial combination has nonzero numerator of degree at most $a-1$. Applied to $T$ and followed by right multiplication by $P(z_0)^{-1}$ this gives the matrix combination. Each linear factor of the numerator loses rank at most $\theta m$ by the geometric bounds, including at eigenvalue zero.

View $\omega$ as a map $X\to V^*$. The independent cubic argument of [the odd case, §4](QuarticOdd.md) applies verbatim to these alternating $Q_j$. In detail, reserve two groups of $\lfloor h/100\rfloor$ letters each and leave fresh the triples containing one reserved letter and two unreserved letters. On the fresh pair coordinates all nonzero combinations retain rank at least $m/2$. Each first-group column adds $a$ independent functionals except with conditional probability at most $q^{-m/3}$ by a union over $E^a$. Failure at half the columns thus costs $q^{-\Omega(mh)}$. Otherwise vanishing of every $\omega^{\mathsf t}Q_j\omega$ imposes at least $a\lfloor h/100\rfloor^2/2$ independent ground conditions on the second group. Increase $a$ to absorb any fixed desired exponent.

Take the first nonzero such alternating form in $V_E^*$, apply $Q_1$ and return the first nonzero coefficient in a fixed ground basis of $E$. Decline if all forms vanish. The choices use invariant tests, and the polynomial arithmetic bounds are as in the odd case. This completes the proof. $\square$
