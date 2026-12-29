# Numerical multipliers of abelian planes of square order

Write $v(x)=x^2+x+1$ and $w(x)=x^2-x+1$. Let $D$ be a planar difference set of order $n\ge2$ in a finite abelian group $G$. Thus $|G|=v(n)$, $|D|=n+1$ and each nonzero element occurs once as an ordered difference from $D$. Denote by $M$ the group of scalar automorphisms of $G$ taking $D$ to a translate.

**Theorem.** If $n=t^2$, then $M$ is cyclic. Furthermore every subgroup of odd order in $M$ has fixed group of size $1$, $3$ or $v(r^2)$ for some integer $r\ge2$.

The key is an equivariant bijection with the complement of the unordered pair sums in a subplane. It relates the two parts of the involution simultaneously on all fixed groups. The conclusion restricts the multipliers and leaves [ProofAtlas 441](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json), the prime-power question, open.

For context see [C. Y. Ho on planar Singer groups](https://www.kurims.kyoto-u.ac.jp/~kyodo/kokyuroku/contents/pdf/0840-06.pdf), [Ho on even order multiplier groups](https://doi.org/10.1017/CBO9780511526336.020) and Jungnickel and Schmidt, *Difference Sets: an Update*, Theorem 4.10. The rank-two analysis builds on [Cinna Davis and OpenAI, Numerical multipliers of abelian planar difference sets](https://itsdavis.com/solved-conjectures/results/abelian-planar-difference-sets/), their [fixed subgroup ratios for the Sylow three case](https://itsdavis.com/solved-conjectures/results/abelian-planar-difference-sets/counting/) and their [noncyclic multiplier argument](https://itsdavis.com/solved-conjectures/results/abelian-planar-difference-sets/noncyclic/).

## The two parts of an involution

Normalize $D$ to have sum zero, possible and unique since $n+1$ is coprime to $v(n)$. Every numerical multiplier now preserves $D$. Every prime dividing $n$ belongs to $M$ by the first multiplier theorem, proved in [Five Eisenstein angles](../FiveEisensteinAngles/PlanarAngles.md). The argument there uses $DD^-=n+G$ in the integral group ring and reduction modulo the prime.

Every nontrivial fixed group $H$ for any subgroup of multipliers carries a planar difference set $D\cap H$, since uniqueness fixes the two entries representing each nonzero fixed difference. Write $|H|=v(m)$ and call $m$ its order as a plane, allowing $m=1$. For nested such groups with plane orders $b<a$, each nonzero coset of the smaller group contains at most one selected point. Hence $a-b\le v(a)/v(b)-1$, or $a\ge b^2$.

Consider an involution $\iota$ preserving $D$, and write
$$
G=T\oplus W,\qquad T=G^+,\quad W=G^-,
$$
for its fixed and inverted parts. This splitting uses odd group order. For every $z\in W$ nonzero the unique pair representing $(0,2z)$ is exchanged by $\iota$. There is thus a point $(f(z),z)$ in $D$, unique by that same pair test. Moreover $f(z)=f(-z)$, and $f(z)=f(z')$ implies $z'=\pm z$, by applying the pair test to the difference when $z\ne z'$.

If $T$ is trivial, inversion preserves $D$, impossible at order at least two since every two distinct points would have to be negatives. Otherwise put $|T|=v(r)$. Counting points gives $n-r=|W|-1$, so $v(n)=v(r)(n-r+1)$ and $n=r^2$. Thus $|W|=w(r)$. The same proof applies inside each stable fixed group of plane order at least two on which $\iota$ acts nontrivially.

Any such involution is unique. The coprime cardinalities $v(r),w(r)$ determine the two summands as products of primary subgroups. This proves cyclicity of the Sylow two-subgroup. For $n=t^2$ the scalar $t^3$ is precisely this involution, since $v(t^2)=v(t)w(t)$ with coprime factors on which $t^3$ acts by $+1,-1$ respectively. Any odd order subgroup of $M$ acts faithfully on $T$. Indeed an element fixing $T$ pointwise must preserve each pair $\{z,-z\}$ by the property of $f$ and therefore fixes $W$ pointwise if it has odd order. The same argument shows that **any** multiplier fixing $T$ pointwise has square one.

## Recording all line kernels together

Let $P\le M$ be elementary abelian of rank two at an odd prime $\ell$. Write $A=G^P$ and $U_L=G^L$ for lines $L$ of $P$. For every $P$-stable subgroup $H$ of $G$ we have
$$
|H|=|H^P|\prod_L [H^L:H^P].
\tag{1}
$$
Indeed on each primary factor the scalar group is cyclic, so each nontrivial image has a single kernel line. The factor contributes to the index only for that line, even when the kernel of the action on the factor is smaller than the stabilizer of some individual points.

One way to retain the labels when comparing several groups is to write $b_H(g)=\log |H^g|$ on $P$. It is the constant $\log|H^P|$ plus a sum of line indicators with weights $\log[H^L:H^P]$, by the same primary decomposition. For a complex character $\chi$ with kernel $L$,
$$
\log[H^L:H^P]=\ell\,\mathbb E_{g\in P} b_H(g)\overline{\chi(g)} .
$$
Indeed the character averages to zero on every other line. This is the degree-one part of the prime-index product identity [ig_ker_eq_prod_of_index_prime and cyc](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AnabelianGeometry/Foundations/LFunctions/BrauerInduction/CyclicInduction.lean#L35-L55). The same labels will be used on both signs of the involution.

## The complement of the pair sums

From now on take $n=t^2$ and the scalar involution above. Put $B=D\cap T$, identifying $T$ with its first coordinate. There is an $M$-equivariant bijection
$$
 (W\setminus\{0\})/\{\pm1\}
 \ \longrightarrow\ T\setminus \tfrac12(B+B),\qquad [z]\longmapsto f(z).
\tag{2}
$$
Indeed if $2f(z)=a+b$ with $a,b\in B$, then
$$
(f(z),z)-(a,0)=(b,0)-(f(z),-z)
$$
gives two representations of a nonzero difference. The image therefore misses all the indicated midpoints. Unordered sums of two members of $B$, with repetition allowed, are distinct by difference uniqueness. The complement has size $v(t)-(t+1)(t+2)/2=(w(t)-1)/2$, so the injection is onto. Equivariance follows from preservation of $D$ and commutation with the involution.

For every odd order subgroup $J\le M$, any $J$-invariant unordered pair is fixed elementwise. The same holds for sign pairs. Taking fixed points of (2) gives
$$
 (|W^J|-1)/2=|T^J|-\binom{|B^J|+1}{2}.
\tag{3}
$$
If $T^J$ is nontrivial, write $|T^J|=v(r)$, $|B^J|=r+1$. Then $|W^J|=w(r)$, so $|G^J|=v(r^2)$. If $T^J$ is trivial then $|B^J|$ is zero or one and $|W^J|$ is three or one, respectively. This proves the fixed group assertion.

## Ruling out rank two

Suppose $P$ as in (1) exists. Keep the $k$ lines for which $U_L$ strictly contains $A$. We need $k\ge3$. Here is the two-line exclusion for odd $\ell$. Each primary group with nontrivial action contributes a kernel line, and at least two are needed by faithfulness. If there are just two, choose generators of these lines. They act on disjoint primary blocks. A point moved by both gives four different points in $D$ forming a parallelogram, which is impossible. Hence $D\subseteq U_1\cup U_2$.

Write $a=|A|$, $h_i=[U_i:A]$, $c=|D\cap A|$ and $b_i=|D\cap (U_i\setminus A)|$. Both $b_i$ are positive multiples of $\ell$ by the fixed group rule and orbit lengths. Counting differences gives
$$
 a(h_i-1)=b_i(b_i-1+2c),\qquad
 a(h_1-1)(h_2-1)=2b_1 b_2.
$$
Indeed the latter differences are exactly the cross differences between the two sets outside $A$, since $U_1\cap U_2=A$ and $|G|=ah_1h_2$. Thus
$$
 (b_1-1+2c)(b_2-1+2c)=2a=2(c^2-c+1),
$$
impossible since each $b_i\ge3$.

Put $R(x)=v(x)/w(x)$ and $R_J=|T^J|/|W^J|$. Dividing (1) on $T$ by (1) on $W$ gives
$$
 R(t)=R_P^{1-k}\prod_{i=1}^k R_{L_i}.
\tag{4}
$$
Each retained $U_i$ has size greater than three. Otherwise it would be a group of order three on which the odd group $P$ acts trivially, contrary to strict containment. By (3) we have $R_{L_i}=R(r_i)$ with $2\le r_i<t$, the strict upper bound following from faithfulness. The function $R$ is decreasing on $[2,\infty)$ and greater than one. Consequently (4) is impossible if $R_P\le1$.

If $|T^P|=3$, then $R_P=3$ and $3\mid v(r_i)$, so every $r_i$ is one modulo three and at least four. The right side of (4) is at most
$$
 3( R(4)/3)^k\le 3(7/13)^3<1.
$$
Finally let $|T^P|=v(e)$ with $e\ge2$. We have $R_P=R(e)$ and $r_i\ge e^2$ by the nested plane bound, since $T^P<T^{L_i}$ by (3). Write $z(x)=x/(x^2+1)$. Then
$$
 \log R(x)=2\operatorname{arctanh} z(x),\qquad
 \frac{z(e^2)}{z(e)}=\frac{e(e^2+1)}{e^4+1}<\frac23 .
$$
The latter is at most $1/e+1/e^3\le5/8$. Convexity of $\operatorname{arctanh}$ on $[0,1)$ and its value at zero imply $\log R(e^2)<\tfrac23\log R(e)$. Taking logarithms in (4) gives $\log R(t)<(1-k/3)\log R(e)\le0$. This final contradiction rules out rank two and proves cyclicity by the structure theorem for finite abelian groups.

## Nonscalar extension at coprime primes

In fact, for **every** odd prime $\ell\nmid |G|$, any $\ell$-subgroup of the full group of automorphisms of $G$ preserving $D$ is cyclic. To prove it, take a hypothetical subgroup $P$ of order $\ell^2$ and exponent $\ell$. All arguments above except the primary decomposition work unchanged, since every automorphism commutes with the scalar involution.

Here is the replacement for that decomposition. On a $P$-stable $H$ write $E_J$ for averaging over $J\le P$, using inverses of orders modulo the exponent of $G$. Then
$$
 I=E_P+\sum_L(E_L-E_P).
$$
Indeed every nonidentity element occurs on one line and zero occurs on $\ell+1$ lines, writing $P$ additively. The summands are pairwise orthogonal idempotents since two distinct lines sum directly to $P$. This is the operator version of the prime-index character sum used above. Hence
$$
 H=H^P\oplus\bigoplus_L (E_L-E_P)H,
 \qquad H^L=H^P\oplus (E_L-E_P)H .
$$
This proves (1) and supplies the disjoint actions used for the two-line exclusion. Equation (3) and the ratio argument again give a contradiction. Finally an odd finite $\ell$-group with no such $P$ is cyclic. Indeed it has a central subgroup of order $\ell$, which must be the unique such subgroup, and the classical classification of finite $p$-groups with a unique subgroup of order $p$ gives cyclicity at odd primes.

For completeness one recovers the Sylow two result of Ho also for the full group here. Restrict to $T$. The kernel consists of the identity and $\iota$, since each element of the kernel squares to one by (2) and the involution is unique. The image preserves $B$, a planar difference set of order $t\ge2$, so it too has at most one involution. A noncyclic finite two-group with a unique involution is generalized quaternion. Its quotient by that involution has at least two involutions, including in the order-eight case. Applied to a Sylow two-subgroup this gives a contradiction.
