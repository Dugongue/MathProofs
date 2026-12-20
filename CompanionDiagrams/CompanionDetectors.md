# The exact size of a finite test for companion indices

## The question and the answer

Two homomorphisms from a finite group can agree up to conjugacy on every cyclic subgroup without being conjugate by one element. In the sixfold construction of [D. Ganz, *Infinitely many companions of a smooth projective sixfold*, Chapters 7, 8 and 10](https://hexagonmath.org/pdf/2612.01546v1), the ambiguity is indexed by an integer. How much of the geometric automorphism group must one retain to distinguish indices modulo an integer?

For the group and homomorphisms below, the **least order of a quotient detecting an odd modulus** $d>1$ is
$$
                  6d^2\,2^{3m(d)}.
$$
Here $m(d)$ is the least dimension of a faithful binary representation of a cyclic group of order $d$. Equivalently,
$$
m(d)=\min_{\operatorname{lcm}(d_1,\ldots,d_s)=d,\ d_i>1}
                       \sum_i\operatorname{ord}_{d_i}(2).
$$
For an odd prime power this is just the multiplicative order of 2. Put $m(1)=0$. A detector must distinguish *every* pair of incongruent indices by simultaneous conjugacy. Even if one allows the detector to distinguish some congruent pairs as well, the optimum is the same. A group of the indicated order achieves exact congruence.

For $d=bc$ with $b\ge2$ a power of two and $c$ odd, every detector has order at least
$
                 6d^2\,2^{3m(c)}\, b^3/2 .
$
Among detectors in which the balanced shifts of the sign pairs commute, the exact minimum is
$
                 6d^2\,2^{3m(c)+3b/2+1}.
$
The commutation hypothesis concerns the conjugates of the signs by shifts, not the shifts themselves. It holds in the binary shift constructions of the preprint. No such hypothesis is needed for the odd formula or the first even lower bound.

In fact, in **every** finite quotient, simultaneous conjugacy on the entire integer line is exactly congruence modulo a single integer depending on the quotient.

A different measure asks for the smallest quotient separating a *specified pair*. In the worst case for index differences from 1 through $N$, this order is
$$
                   \exp\big(\Theta(\sqrt{\log N})\big).
$$
The corresponding bit cost, measured as the logarithm of the group order, is of order $\sqrt{\log N}$. This measures the size of a finite group retaining the obstruction. It does not bound the running time of computing conjugacy, or the size of an arbitrary message about the index.

The proofs are group theoretic and self-contained apart from elementary facts on finite groups and fields. Only the interpretation by smooth projective varieties uses the cited preprint. In particular the quotient is taken on the automorphism group in characteristic zero. It is not the operation of reducing a model of a variety modulo an integer.

## The group and the maps

Write
$$
A=\langle j,j',h\mid j^2=(j')^2=1\rangle,\quad
\lambda:A\longrightarrow \{\pm2^n:n\in\mathbb Z\},\qquad
\lambda(j)=\lambda(j')=-1,\quad\lambda(h)=2.
$$
Let $G$ be the kernel of the product of the three multipliers on $A^3\rtimes S_3$. The multipliers ignore the permutation. Let $V$ be the even-sum plane in $\mathbb F_2^3$. Write $J(v)=(j^{v_1},j^{v_2},j^{v_3})$. For $n\in\mathbb Z$, put
$$
 \eta_n(v)=(h^{-n},1,1)J(v)(h^n,1,1).
$$
This lies in $G$. On the basis $101,011$ of $V$ the values are
$$
              t^{-n}a t^n,\quad b_0,\qquad
 a=(j,1,j),\quad b_0=(1,j,j),\quad t=(h,h^{-1},1).
$$
For a quotient $Q$ of $G$, two maps are compared by conjugating both these entries by the same element of $Q$, without permuting the two arguments. On every cyclic subgroup any two maps are conjugate even in $G$. Indeed a generator misses a coordinate, so the correcting power of $h$ needed to balance the multipliers can be placed there.

In the cited construction, Proposition 7.3 and Chapter 8 identify $G$ with the full geometric group for the specified rank-four surface model. The maps of Chapter 10 are the comparison homomorphisms for its companions. Theorem 10.2 there detects any modulus by three cyclic shifts acting on binary indicator vectors, and Corollary 10.3 bounds the size of detecting quotients. We optimize over all finite quotients, including ones that need not arise from those shift constructions.

## A quotient attaining the formula

For odd $d$ let $U$ be a binary vector space of dimension $m(d)$ with a linear operator $T$ of order $d$. We can choose $T$ to have no fixed vector other than zero and to have a cyclic vector $u$, meaning its translates span $U$. Indeed $X^d-1$ is separable over $\mathbb F_2$. A representation splits into simple summands, and a summand with eigenvalues of order $e$ has dimension $\operatorname{ord}_e(2)$ by the Frobenius orbit of such an eigenvalue. Repeated orders and order 1 are unnecessary. Conversely, use one field summand for each selected order, acting by multiplication by a generator of that order. Their minimal polynomials are relatively prime. By the polynomial Chinese remainder theorem, a vector with all components nonzero is cyclic. Its orbit has length $d$. This proves the formula for $m(d)$ as well.

Send $j,j'$ to translation by $u$ and $h$ to $T$ in $U\rtimes\langle T\rangle$. Apply the map in three coordinates and keep the permutation. The image of $G$ has translation subgroup $U^3$ and exponent subgroup the sum-zero plane in $(\mathbb Z/d)^3$. Indeed $h^i j h^{-i}j$ belongs to $\ker\lambda$ and gives translation by $(T^i-1)u$. The differences of successive such vectors span $U$ because $T-1$ is invertible. The shifts and permutations are immediate. Thus the image has order $6d^2 2^{3m(d)}$.

Each component of each map has a different kernel in $V$, so a simultaneous conjugator must have trivial permutation. Conjugation on translations acts by powers of $T$. Transforming $\eta_n$ to $\eta_m$ requires exponents $n-m,0,0$ modulo $d$. Their sum vanishes exactly for congruent indices, in which case the two images already agree.

## A lower bound on any quotient

Fix a detector with modulus $d=bc$, where $b$ is a power of two, possibly 1, and $c$ is odd. Work inside its finite image $Q$, retaining names for the images of group elements. Let $K_i$ be the image of $\ker\lambda$ in coordinate $i$. Set
$$
 K=K_1K_2K_3,\qquad C=K_1\cap K_2\cap K_3,\qquad
 Z=K_1\cap K_2K_3,\qquad H=\langle K_1,a\rangle.
$$
Write $t(v)$ for a balanced shift $(h^{v_1},h^{v_2},h^{v_3})$ with $\sum v_i=0$, and $T_0$ for their group. Conjugation by $t=t(1,-1,0)$ induces an automorphism $\alpha$ of $H$, because $\alpha(a)a^{-1}$ lies in $K_1$.

The following overlap facts follow from the coordinates.

* The $K_i$ commute with one another. Thus $Z$ is central in $K_1$. Both $C$ and $Z$ are normal in $H$ and preserved by $\alpha$.
* Any pairwise intersection equals $C$. Indeed the transposition of 2 and 3 fixes $K_1$ pointwise and exchanges $K_2,K_3$. For the same reason the permutation group fixes $C$ pointwise. Also $a$ and $t$ each leave some coordinate untouched, so both centralize $C$.
* On $Z/C$ the action of $\alpha$ is trivial. Writing $z\in Z$ in $K_2K_3$ shows $\alpha(z)z^{-1}\in K_2$, and this element also belongs to $K_1$.

### Every finite quotient imposes just one congruence

Write $L$ for the orbit length of the conjugacy class of $a$ in $H/C$ under $\alpha$. For any finite quotient $Q$, we have
$$
       \eta_n\sim_Q\eta_m\quad\Longleftrightarrow\quad L\mid n-m.
$$
Here $\sim_Q$ denotes simultaneous conjugacy of the two maps.

To see this, denote a shifted sign formally by $j_i(s)=h_i^s j_i h_i^{-s}$. A single sign need not belong to $G$. A pair $j_i(s)j_k(r)$ and the displacement $u_i(s)=j_i(s)j_i(0)$ do belong, with $u_i(s)\in K_i$ after projection. In particular $\alpha^s(a)=j_1(s)j_3(0)$. Products involving individual signs below are evaluated in the original direct product before projection, using lifts from the corresponding coordinate kernels. Equivalently, an individual displacement can be computed by adjoining the same unshifted partner to both signs.

Every conjugator may be written as $k\,t(v)\pi\,\eta_n(x)$, with $k\in K$, $\pi\in S_3$, $x\in V$, since modulo $K$ the signs are unchanged by shifting. The last factor centralizes the source map. Suppose $\pi$ changes some two-element support, say from $\{i,l\}$ to $\{j,l\}$. Equality of the corresponding entries after conjugation forces the target pair on $\{i,l\}$ to centralize $K_i$, since the pair on $\{j,l\}$ does and $K$ normalizes $K_i$. Undoing its shifts shows that the unshifted pair centralizes $K_i$. By permutations all unshifted pairs then centralize both involved factors, hence all of $K$. Balanced shifts realize arbitrary shifts of a pair, so the same is true of every shifted pair. We can therefore discard $k$.

We now have equality of two shifted pairs on $\{i,l\}$ and $\{j,l\}$. Take commutators with the balanced shift having entries $1,-1,0$ in coordinates $i,j,l$. The two commutators belong to $K_i$ and $K_j$, respectively. The first is a shift conjugate of $u_i(1)$, so lies in $C$. Undoing that shift and permuting coordinates gives $u_1(1)\in C$, whence $L=1$. Thus if $L>1$ the permutation must be trivial.

With trivial permutation put $s_i=v_i-n\delta_{i1}$, $r_i=-m\delta_{i1}$, and write $k=k_1k_2k_3$ with $k_i\in K_i$. The individual discrepancies
$$
                  z_i=k_i j_i(s_i) k_i^{-1} j_i(r_i)\in K_i
$$
satisfy $z_i z_j=1$ for every $i\ne j$, so each lies in $C$. Consequently $L\mid s_i-r_i$ for each $i$, by adjoining an unshifted partner and undoing the shift $r_i$. Indeed conjugation of $a$ in $H/C$ requires only $K_1/C$, since $H=K_1\langle a\rangle$. Summing proves necessity.

For sufficiency put $s=n-m$, a multiple of $L$. In $H$ we have $\alpha^s(a)=kak^{-1}z$ for some $k\in K_1$ and $z\in C$, where $z^2=1$. By applying $\alpha^{-s}$ and rearranging, the change by $-s$ also gives the same $z$ up to conjugation by $K_1$. Applying arbitrary further shifts of coordinate 1 preserves $z$. Permuting coordinates gives the same rule for each individual sign with the same $z$, since permutations fix $C$ pointwise. The correcting kernel element for one coordinate works with either partner, by the displacement description. Conjugate the source by $t(2s,-s,-s)$, so its shifts now differ from the target shifts by $(s,-s,-s)$. Correct by the three kernel elements. On each pair the two remaining copies of $z$ cancel. This proves sufficiency.

In particular a quotient detects $d$ in the sense of the introduction if and only if $d\mid L$. If $L_Z$ is the corresponding period in $H/Z$, then
$$
                     L_Z\mid L,\qquad L\mid 2L_Z .
$$
For the second divisibility, in $H/C$ adjust $\alpha^{L_Z}$ by an inner automorphism from $K_1/C$ so that it sends $a$ to $az$, $z\in Z/C$. It fixes $z$, and $aza=z^{-1}$. Its square sends $a$ to $az^2=z^{-1}az$.

### The shifts and permutations cost at least $6d^2$

If $t(v)\in K$, write $t(v)=k_1k_2k_3$ with $k_i\in K_i$. For each $i$ compare the displacement of the sign $j_i$ under $h_i^{v_i}$ to its displacement under $k_i$, and let $z_i$ be the first displacement times the inverse of the second. These displacements are well defined in $K_i$ even though a single sign need not belong to $G$. They are computed as commutators with a sign pair containing $i$ and using a balanced shift leaving the other sign fixed. Since $t(v)$ and $\prod k_i$ have the same action on every sign pair, $z_i z_j=1$ for every $i\ne j$. This puts each $z_i$ in $C$. In particular $\alpha^{v_1}(a)$ is conjugate to $a$ modulo $C$, so $L\mid v_1$. Permuting coordinates gives $d\mid v_i$ for all $i$.

Consequently $KT_0/K$ surjects equivariantly onto the sum-zero plane modulo $d$, and has order at least $d^2$. The action of $S_3$ on this plane is faithful. For $d>2$ the vector $(1,-1,0)$ has trivial stabilizer, and for $d=2$ the three nonzero vectors are permuted faithfully. As $KT_0/K$ is abelian, no nonidentity permutation can land in $KT_0$. We obtain $|Q|\ge 6d^2 |K|$.

### The cost of the individual factors

Write $L_C=L$. For a positive integer $l$ write $l_2$ for its largest power-of-two divisor. If $W=C$ or $Z$, we prove
$$
                    |K_1/W|_2\ \ge\ 2^{m(c)} (L_W)_2 .
$$
In either case $c\mid L_W$. Put $M=H/W$ and $R=K_1/W$, so $[M:R]=2^\epsilon$ with $\epsilon=0$ or $1$. Modify $\alpha$ by an inner automorphism to stabilize a Sylow 2-subgroup $P$ of $M$. This preserves $R$ and the permutation of conjugacy classes. Conjugating the image of $a$ into $P$ shows that $L_W$ divides the order of the resulting automorphism $\gamma$ on $P$.

Write $|P|=2^s$, $r=\dim_{\mathbb F_2}P/\Phi(P)$, where $\Phi(P)$ is the intersection of all maximal subgroups. The quotient is elementary abelian since maximal subgroups have index two. The kernel of the action of $\operatorname{Aut}(P)$ on this vector space acts freely on the tuples lifting a fixed ordered basis. Each tuple generates $P$, since otherwise it lies in some maximal subgroup. Hence the kernel is a 2-group, the tuple set having power-of-two size. Moreover each element of this kernel has order at most $2^{s-r}$, since it permutes each coset of $\Phi(P)$, of size $2^{s-r}$, with cycles of 2-power length.

Let $f$ denote the order of $\gamma$ on the Frattini quotient. Its odd part is divisible by $c$. The semisimple part over an algebraic closure has eigenvalues whose orders have least common multiple equal to that odd part. Keeping one copy of each distinct nontrivial eigenvalue, including its Frobenius orbit, uses at least $m(c)$ dimensions, by taking a power of the resulting faithful operator. If $\epsilon=1$, there must also be an eigenvalue 1, since $P$ surjects onto $M/R$ and this quotient is fixed. Thus $r\ge m(c)+\epsilon$. Every Jordan block has size at most $1+r-m(c)-\epsilon$, as only one entry in any block can belong to the selected copies. A unipotent block of size at most $1+k$ has order dividing $2^k$ for $k\ge0$, by repeated squaring in characteristic two. It follows that
$$
        (L_W)_2\le f_2\,2^{s-r}
                     \le 2^{s-m(c)-\epsilon}.
$$
Since $|R|_2=2^{s-\epsilon}$, this proves the bound, including the trivial Sylow case.

Finally
$$
 |K|=|K_1|\,|K_1/C|\,|K_1/Z|
       \ \ge\ 2^{3m(c)} b^2\max(1,b/2)
$$
by symmetry and the period divisibilities. This finishes the lower bound for arbitrary detectors and establishes the exact odd formula.


## Exact minimum for even moduli with commuting sign translates

Suppose $b=2^e\ge2$ and set $q=b/2$. We now require only that
$$
 N=\langle t(v) J(x)t(v)^{-1}:x\in V,\ \sum v_i=0\rangle
$$
be abelian in $Q$. Then $N$ is an elementary abelian 2-group and we write it additively. This hypothesis does not require all of $K$ to be abelian.

### Construction

Take the odd module of dimension $m(c)$ from the first construction, using zero space for $c=1$, and adjoin one unipotent block of size $q+1$ with eigenvalue 1. The combined operator $T$ has order $d$. Its two parts have coprime minimal polynomials. Choose a cyclic vector $u$ as before, with a generating vector in the unipotent block. Again map $j,j'$ to translation by $u$, and $h$ to $T$. In each coordinate the displacements $(T^i-1)u$ span the image of $T-1$, of dimension $m(c)+q$. Modulo the three displacement spaces the signs give exactly the even-sum plane, because the parity of the number of signs in a word gives its multiplier sign. Divide further by the invariant line spanned by $(w,w,w)$, where $w$ is the nonzero fixed vector in the unipotent block. This line belongs to the three displacement spaces taken together.

The translation part now has dimension $3m(c)+3q+1$. The shift and permutation part is unchanged and has order $6d^2$. A simultaneous conjugator must act trivially on the even-sum sign plane, hence have identity permutation. A discrepancy on any sign pair is supported on just those two coordinates, so cannot be lost in the diagonal line. As the orbit of $u$ has length $d$, conjugacy is again exactly congruence modulo $d$.

### Translation lower bound

It suffices to prove $\dim N\ge 3m(c)+3q+1$. Indeed $N$ is normalized by the shifts and permutations. If $t(v)\in N$ it acts trivially on $N$, and on sign pairs this gives $z_i z_j=1$ for the displacements of the preceding shift argument, now taking $k_i=1$. Thus $d\mid v_i$ as before. The same faithful permutation argument gives $|Q|\ge6d^2|N|$.

Write $u_i(n)\in N\cap K_i$ for the displacement $h_i^n j_i h_i^{-n}j_i$. These elements belong to $N$ by using a sign pair and a compensating shift on the missing coordinate. On $E_i=\langle u_i(n):n\in\mathbb Z\rangle$, a balanced shift $t(v)$ acts as $T_i^{v_i}$, for a fixed operator $T_i$. We have
$$
 u_i(n+l)=u_i(n)+T_i^n u_i(l),\qquad
 t(v)\cdot J(x)=J(x)+\sum_i x_i u_i(v_i).
$$
The first identity makes $E_i$ cyclic with generator $u_i(1)$. If $u_i(n)=0$ then $d\mid n$, by symmetry and equality of the two maps at indices $0,-n$.

Let $B$ be the image in $\operatorname{GL}(N)$ of the balanced shifts. It is finite abelian. Split $N$ as the fixed space $N_0$ of the odd-order subgroup $B_{\mathrm{odd}}$ and the kernel $N_*$ of averaging over this subgroup. Write $E_i^*=E_i\cap N_*$. Over an algebraic closure the three $E_i^*$ have disjoint characters for $B_{\mathrm{odd}}$. Indeed in the pullback to the shift lattice by the odd-part projection, a nontrivial character in $E_i^*$ depends only on $v_i$, and cannot also depend only on $v_j$ for $i\ne j$ since these two integers vary independently. Thus the three spaces are independent.

On $E_i^*$ the operator $T_i-1$ is invertible. The projection of $u_i(n)$ there has form $(T_i^n-1)y_i$ with $y_i$ cyclic, by the displacement identity. On the fixed part of $E_i$ the operator $T_i$ is unipotent, and the corresponding displacement has period a power of two, as follows by summing a geometric progression of power-of-two length. Hence the odd part of the order of $T_i$ on $E_i^*$ is divisible by $c$, so $\dim E_i^*\ge m(c)$.

Choose $M$ equal to the odd part of the exponent of $B$. If the projection of $u_i(Mq)$ on $E_i^*$ is nonzero, some Jordan block there has size greater than $q$, since $T_i^M$ is unipotent. The eigenvalue is nontrivial so its Frobenius orbit has length at least two. Beyond one copy of each distinct nontrivial eigenvalue we therefore need at least $2q$ further dimensions in each $E_i^*$, by symmetry. Then $3(m(c)+2q)\ge 3m(c)+3q+1$, as needed.

Otherwise $u_i(Mq)$ lies entirely in $N_0$ for all three $i$. These three vectors cannot all agree. Indeed in that case changing every sign by the shift $Mq$ would fix every sign pair, yielding conjugacy of $\eta_{-3Mq}$ with $\eta_0$, impossible since $b\nmid 3Mq$.

Project onto $N_0$ and put $z_i(n)=\operatorname{pr}_0 u_i(Mn)$. Let $U_i$ be their span and $U=\sum U_i$. On $U_i$ a shift $t(Mv)$ acts as $(1+D_i)^{v_i}$ with $D_i$ nilpotent. The space $U_i$ is cyclic for $D_i$ on $z_i(1)$, of a common dimension $l$. Since
$$
 z_i(q)= D_i^{q-1}z_i(1)=u_i(Mq)
$$
by the geometric sum identity and the power-of-two value of $q$, we have $l\ge q$. Write $w_i=D_i^{l-1} z_i(1)$.

We next bound the space of relations $R=\ker(\bigoplus U_i\to U)$.

* For any relation $(x_1,x_2,x_3)$, applying $t(M,-M,0)-1$ and then $t(M,0,-M)-1$ gives $(D_1^2 x_1,0,0)\in R$, hence $D_1^2 x_1=0$. The same holds for each coordinate. Relations therefore use only the last two levels of the cyclic bases.
* The part of $R$ on the last level, in the bases $w_i$, is a permutation-invariant subspace of $\mathbb F_2^3$ containing no coordinate vector. It is zero, the diagonal line or the even-sum plane. In the case $l=q$ the last option is impossible because the three $z_i(q)$ do not all agree.
* If a relation has coefficients $y_i$ on the penultimate level, applying $t(Mv)-1$ produces a last-level relation with coefficients $(v_i y_i\bmod 2)_i$ for every even-sum parity vector $v$. These all have support at most two. Hence $y=0$ if the last-level space is zero or diagonal. If it is the even-sum plane, orthogonality gives $y$ diagonal. This argument is unnecessary when $l=1$, with only one level.

Thus $\dim R\le1$ for $l=q$ and $\dim R\le3$ otherwise, proving $\dim U\ge 3q-1$.

Finally let $N'$ be the span of $U$ and the projection of $J(V)$ onto $N_0$. The image of the projected signs modulo $U$ has dimension two. To see this, let $I$ be the augmentation ideal in the binary group algebra of the group generated by the shifts $t(Mv)$ acting on $N_0$. It is nilpotent, being generated by finitely many commuting nilpotent differences of 2-power order operators from the identity. The displacement formulas give $IN'=U$, since any single $z_i(n)$ is obtained by leaving the partner in a pair unshifted. If $N'=U$, nilpotence would force $N'=0$, a contradiction. Thus the sign map $V\to N'/U$ is nonzero. It is equivariant for permutations, and $V$ is irreducible since the three nonzero vectors are permuted transitively. This proves the assertion. Consequently $\dim N_0\ge 3q+1$, completing the lower bound.

## An exact arithmetic profile for the worst pair

Use binary logarithms in the remainder of the paper. Let $F(N)$ be the maximum, over $0<|m-n|\le N$, of the least order of a finite quotient separating $\eta_m$ from $\eta_n$. Given a budget $U\ge6$, let $H(U)$ be the least positive difference that no quotient of order at most $U$ separates. By the congruence theorem, $H(U)$ is exactly the least common multiple of the periods of these quotients. In particular
$$
                       F(N)>U\quad\Longleftrightarrow\quad H(U)\le N .
$$
Define
$$
 X=\log_2(U/6),\qquad
 A(X)=\sum_{\substack{p\ {\rm odd\ prime},\,j\ge1\\
 3\operatorname{ord}_{p^j}(2)+2\log_2(p^j)\le X}}\log_2 p .
$$
Then
$$
                       \log_2 H(U)=A(X)+k(U)
$$
where $k(U)$ is a nonnegative integer. More precisely, let $k_0(U)$ be the largest $a\ge1$ such that
$$
                        2a+3\cdot 2^{a-1}+1\le X,
$$
or zero if none exists. We have
$$
              k_0(U)\le k(U)\le (X+1)/5 .
$$
For the restricted problem with commuting sign translates the equality $k(U)=k_0(U)$ holds. Indeed an odd prime power divides some period exactly when its optimal detector fits the budget. Admissible powers of a given prime form an initial segment, yielding the stated sum. The two bounds for powers of two come directly from the detector orders, as does the restricted formula.

### Unconditional asymptotic bounds

Let $\Phi_n$ denote the $n$-th cyclotomic polynomial and $\varphi$ Euler's totient function. There is a useful grouping of the weights by order:
$$
        \prod_{p^j: \ \operatorname{ord}_{p^j}(2)=n}p
                       =\Phi_n(2),\qquad
            \log_2\Phi_n(2)=\varphi(n)+O(1).
$$
The first identity follows by taking products over divisors of $n$, when both sides give $2^n-1$. The second follows by Möbius inversion from $\log_2(2^n-1)=n+\log_2(1-2^{-n})$, since the error terms are absolutely summable.

For a fixed odd prime $p$, write $e=\operatorname{ord}_p(2)$ and $v=v_p(2^e-1)$. The orders for the first $v$ powers of $p$ equal $e$, and subsequent orders are $ep,ep^2,\ldots$. Indeed taking a $p$-th power raises the valuation of $x-1$ by one when $p\mid x-1$, and taking a power coprime to $p$ leaves it unchanged, by binomial expansion. Thus in the product at $n$ the factors coming from primes of initial order less than $n$ contribute at most $\log_2 n$ in total, as each such prime divides $n$ and appears just once. Every other prime power at order $n$ divides $\Phi_n(2)$. With an absolute constant $C$ this gives
$$
 \sum_{3n+2\varphi(n)\le X-C}\varphi(n)-O(X\log(2X))
              \ \le\ A(X)\ \le\ \sum_{n\le X/3}\varphi(n)+O(X).
$$

To describe the constants, let the independent variables $\xi_p$ equal 1 with probability $1/p$ and 0 otherwise, over all primes including 2. Put
$$
 Y=\prod_p(1-1/p)^{\xi_p},\qquad
 C_-=\frac12\,\mathbb E\frac{Y}{(3+2Y)^2},\qquad
 C_+=\frac{\mathbb E Y}{18}=\frac1{3\pi^2}.
$$
Then
$$
  0<\frac{3}{25\pi^2}< C_-
  \le \liminf_{X\to\infty}\frac{A(X)}{X^2}
  \le \limsup_{X\to\infty}\frac{A(X)}{X^2}
  \le C_+.
$$
Here the product converges to a positive value almost surely, since $\sum_p \mathbb E(\xi_p/p)<\infty$, and $\mathbb E Y=\prod_p(1-p^{-2})$. For an integer chosen uniformly from $1$ through $\lfloor X\rfloor$, the pair $(n/X,\varphi(n)/n)$ converges in law to a uniform variable on $[0,1]$ independent of $Y$, paired with $Y$. Indeed for a fixed prime cutoff the assertion follows by counting residue classes in intervals. The mean truncation error in the second coordinate is bounded by $\sum_{p>\text{cutoff}}p^{-2}$ both for the integers and the random product. The limiting boundary $x(3+2Y)=1$ has measure zero. Integrating $xY$ over $0\le x\le1/(3+2Y)$ and $0\le x\le1/3$ gives the two constants. The strict inequality for $C_-$ follows from $Y\le1$ and its positive probability of being strictly smaller.

Writing $a_-,a_+$ for the actual lower and upper limits of $A(X)/X^2$, respectively, we obtain
$$
 \liminf_{N\to\infty}\frac{\log_2 F(N)}{\sqrt{\log_2 N}}
       =\frac1{\sqrt{a_+}},\qquad
 \limsup_{N\to\infty}\frac{\log_2 F(N)}{\sqrt{\log_2 N}}
       =\frac1{\sqrt{a_-}}.
$$
To prove this, put $X_N=\log_2(F(N)/6)$. The function $A$ jumps by at most $O(X)$ at $X$, since distinct odd prime powers cannot have the same weight $3\operatorname{ord}_{p^j}(2)+2\log_2(p^j)$, by unique factorization. At the budget $F(N)$ we have $H>N$ and immediately below it $H\le N$. Hence $A(X_N)=\log_2 N+O(X_N)$. This gives the lower bound on the lower limit and the upper bound on the upper limit. For the reverse inequalities take $N=H(U)-1$ and $N=H(U)$ respectively, along sequences realizing the two limits for $A$. In particular $F(N)=\exp(\Theta(\sqrt{\log N}))$. The same limiting constants hold under the commuting hypothesis.

### What would give the smallest possible leading constant?

The equality
$$
                  \log_2 F(N)\sim\pi\sqrt{3\log_2 N}
$$
is equivalent to the following arithmetic condition. For every $\epsilon>0$ the set of $n$ such that $\Phi_n(2)$ has a prime-power divisor exceeding $2^{\epsilon n}$ has natural density zero.

Indeed the equality holds exactly when $A(X)=C_+X^2+o(X^2)$. If the condition holds, almost all orders $n\le X/(3+2\epsilon)$ contribute their entire weight except possibly the $O(\log n)$ contribution of primes of smaller initial order. Letting $\epsilon$ decrease to zero proves the required asymptotic.

Conversely suppose the upper asymptotic holds. At budget parameter $X=3R$ the total missing weight for $n\le R$ is $o(R^2)$. For
$$
                 \frac{3R}{3+2\epsilon}<n\le R,
$$
every prime power of order $n$ exceeding $2^{\epsilon n}$ is omitted. If $p^j\mid\Phi_n(2)$ exceeds $2^{2\epsilon n}$, then for large $n$ the initial order of $p$ is $n$, by the smaller-order observation above. Among $p,\ldots,p^j$ the powers exceeding $2^{\epsilon n}$ therefore contribute more than $\epsilon n$ missing weight. This happens for only $o(R)$ indices in the indicated interval. Applying the same estimate on any fixed finite number of preceding geometric intervals, then letting the proportion left over tend to zero, proves density zero. Replacing $2\epsilon$ by an arbitrary positive threshold finishes the equivalence.

This equivalence does not presume the arithmetic condition. The exact odd detector size, the congruence theorem, the restricted even optimum and the order of growth of the worst-pair cost are unconditional group-theoretic results. The unrestricted even optimum and a numerical leading constant for the worst pair are left open.
