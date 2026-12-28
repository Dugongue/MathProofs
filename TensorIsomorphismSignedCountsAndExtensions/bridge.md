# Lifting tests from finite fields through a primary kernel

This note gives a short route from finite-field coset counting to additive diagrams, class-two groups and determinants over finite commutative rings. Only the action of a lifted product of field unit groups has to be diagonalized. No filtration of the comparison data is required. At the prime two even that diagonalization can be dispensed with.

## 1. Counting input and conventions

Call a bit available if it is an integer sum of polynomial-time signs over polynomial-length witnesses. A polynomial-length string is available when its bits are. Deterministic polynomial calculations with available bits can be inserted into a signed sum by guessing the transcript and multiplying by the gap for each claimed bit or its complement. An incorrect transcript contributes zero after summation. We use only a bounded number of nested applications. Sorted complete factorizations of integers and finite-field polynomials have unique verified transcripts by checking products, multiplicities, primality and irreducibility.

We use two results of *Matrix cosets from tests on products of fields*.

* For a product of general linear groups over explicitly presented finite fields of polynomially bounded characteristics, nonemptiness of a recognizable set promised empty or a coset is available. No generators or subgroup test are needed.
* Over a single explicit finite field $k$ of arbitrary binary characteristic, let $Q$ be a subgroup of a product $G$ of general linear groups and $Y$ empty or $gQ$. In addition to membership in $Q,Y$, it suffices to supply
$$
 |Q\cap T|,\qquad [Q\cap aT\ne\varnothing],\qquad [Y\cap aT\ne\varnothing]
 \tag{1}
$$
for $a\in G$ and $T=A^\times$ for every commutative reduced unital algebra $A$ of vertexwise endomorphisms. The quantities need only be available.

All matrices, decompositions and bases have explicitly charged sizes. The field tests on systems of monomial equations with specified embeddings are those of the same counting theorem. They count solutions as well as deciding feasibility.

## 2. A lifting criterion

Let $\rho:E\to G$ be an efficiently computable surjection with an efficient set section, efficient group operations and unique polynomial-length encodings. Suppose its kernel $U$ is a finite $p$-group for $p=\operatorname{char} k$, with the following coordinates. There are polynomially many prime-field digits with efficient encoding and decoding. Every string occurs once. Left or right multiplication preserves the first differing position of two strings and the difference there. The identity has zero digits. Let $H\le E$ and $X=\varnothing$ or $gH$ have available membership tests.

For every $T$ in (1) suppose there is an efficiently evaluated homomorphic lift $\tau:T\to E$. For every $u\in U$ put
$$
 T_u=u\tau(T)u^{-1},\qquad S_u=\{t\in T:u\tau(t)u^{-1}\in H\}.
$$
Suppose the following quantities are available for arbitrary $r\in E$ and $c\in U$.
$$
 |H\cap T_u|,\qquad |H\cap T_u\cap C_E(ucu^{-1})|,\qquad
 [H\cap rT_u\ne\varnothing],\qquad [X\cap rT_u\ne\varnothing].
 \tag{2}
$$

**Lifting lemma.** Under these hypotheses $[X\ne\varnothing]$ is available.

**Proof.** We recall the digit operations to make explicit their independence from the representation of the data. On the subgroup with earlier digits zero the next digit is additive. A subgroup has a unique triangular list with one representative at each occupied leading position, normalized to one there and zero at all later occupied positions. Clear later positions by right multiplication. Distinct reduced choices would first differ at a missing pivot, impossible by left division. Test a list by sifting $p$-th powers and commutators with later rows into the later list. Descending induction shows that the later subgroup is normalized by the current row and adjoining that row multiplies its size by $p$. Sifting uses successive left division, with powers by binary powering. For a subgroup given by membership, recover its list by summing over nonempty strict chains of subgroups inside it, signed by the number of inclusions. Test membership on generators and filter by a bit of the first list. Appending or deleting the whole subgroup cancels every chain except its singleton. Chain lengths are bounded by the digit count plus one.

In particular obtain $K=U\cap H$. For $Q=\rho H$, $Y=\rho X$, membership at $a$ is tested by guessing $h\in H$ or $X$ over $a$ and requiring $\widehat a^{-1}h$ to have zero digits at the pivots of $K$, where $\widehat a$ is the chosen lift. Each nonempty fiber is a single right $K$-coset, so the reduced choice is unique.

Write $C_u=C_U(\tau(S_u))$. Membership of $c$ in $C_u$ is exactly equality of the first two orders in (2). Indeed the second intersection is a subgroup of the first, and conjugating back by $u$ gives the required pointwise commutation. Thus the chain test also recovers $C_u$.

Given $K,C_u$, reduce $u$ canonically in $K u C_u$ by acting by $(k,c):v\mapsto kvc^{-1}$. At each digit the displacement on the subgroup preserving the chosen prefix is additive by the first-difference property. A nonzero displacement lets one set that digit to zero, otherwise it is forced. Continue with its kernel. In an ordered list with distinct leading positions choose the last row with nonzero displacement, clear earlier images by multiplying by powers of this row and remove it. Leading positions are preserved, so the products of the surviving rows with exponents from $0$ through $p-1$ are distinct and have the kernel size. This works in the concatenated coordinates of $K\times C_u$. All attainable elements with a chosen prefix form one orbit of the prefix stabilizer, proving canonical reduction.

Set $S=Q\cap T$. Then
$$
 \exists u\quad S_u=S,\qquad
 S_u\subseteq S_v\ \Longleftrightarrow\ v\in K u C_u .
 \tag{3}
$$
Indeed the preimage of $S$ in $H$ has normal Sylow subgroup $K$ and a complement by Schur–Zassenhaus. That complement and $\tau(S)$ are conjugate by $U$ in $\rho^{-1}(S)$. For inclusion, the lifts over $S_u$ supplied by $u$ and $v$ are complements in its preimage in $H$ and hence conjugate by $K$. This conjugacy is pointwise over $S_u$ since both lifts project bijectively and $K$ has trivial image. This gives the right side of (3), and the converse follows by conjugating. These uses of Schur–Zassenhaus involve only a normal $p$-subgroup, as in the elementary averaging proof in Section 2 of *Matrix cosets from tests on products of fields*.

Keep $u$ only if it equals its reduction in $K u C_u$. Equal subgroups have the same centralizer and the same double orbit, so each retained subgroup has one code. Reducing may enlarge $S_u$ but cannot enlarge $S$. Consequently the retained codes have a unique maximum $u_*$ under (3). Strict inclusion uses (3) and the orders. The same alternating chain test recovers $u_*$, using chains of length bounded by $1+\log_2 |T|$. Now $|S|=|H\cap T_{u_*}|$.

For either $Z=H$ or $Z=X$, guess $r$ over $a$ and test $Z\cap rT_{u_*}\ne\varnothing$. If some $z\in Z$ projects to $at$, removing the unique lift of $t$ in $T_{u_*}$ on the right gives such an $r$. Conversely each valid $r$ gives such a $z$. All valid $r$, if any, form a single left orbit of the target kernel
$$
 K_Z=\{v\in U:vZ=Z\}.
$$
Indeed write $z=r t_*$ and $z'=r't_*'$ with $t_*,t_*'\in T_{u_*}$. The ratio of their projections belongs to $S$, hence $t_*^{-1}t_*'\in H$ by construction of $u_*$. Thus $r't_*\in Z$. Both $r't_*$ and $rt_*$ lie in the same orbit under right multiplication by $H$, so their left ratio $r'r^{-1}$ stabilizes $Z$ and lies in $U$. Conversely left multiplication by $K_Z$ preserves validity. Require $r\widehat a^{-1}$ to be reduced under left multiplication by $K_Z$, equivalently that its inverse is right reduced.

No extra hypothesis on the target kernel is necessary. In the outer sum guess $r$ and a strict nonempty chain of candidate subgroups of $U$, signed by the number of inclusions. For every generator $v$ of each candidate require
$$
 X\cap v r T_{u_*}\ne\varnothing
$$
in addition to the test at $r$, taking $Z=X$. For a valid $r$ this test is equivalent to $v\in K_X$ by the single-orbit assertion. Require $r\widehat a^{-1}$ left reduced under the first candidate. At fixed valid $r$ appending or deleting $K_X$ cancels every chain except its singleton. Invalid $r$ contribute zero. This supplies the test even when $X$ is empty. For $H$ use $K_H=K$. We have proved (1) and the second counting input applies. $\square$

## 3. Mixed additive lengths and small characteristics

For $V=\bigoplus_a(\mathbb Z/p^a)^{n_a}$, a block from length $a$ to length $b$ has entries divisible by $p^{\max(0,b-a)}$. Equal-length diagonal blocks modulo $p$ give a ring map on endomorphisms since a round trip through another length vanishes modulo $p$. The map on automorphisms surjects onto $\prod_a\mathrm{GL}_{n_a}(\mathbb F_p)$ by diagonal lifts. Its kernel has the form $1+J$. Order digits of a block of $J$ at $p^t$ by increasing
$$
 2t-b+a .
$$
These weights are positive, add under composition of single digits and strictly increase on carrying. Thus $J$ is nilpotent, every $1+j$ is a unit and the first difference of two such matrices is preserved by left and right multiplication. Indeed the extra product with their difference has strictly greater minimum weight. Refine ties arbitrarily. This verifies all digit hypotheses, also in products of named vertices.

**Small-prime corollary.** For any product of automorphism groups of finite abelian groups in binary cyclic coordinates whose prime divisors are polynomially bounded, arbitrary polynomial-time recognizable empty sets or cosets have available nonemptiness. No separate test for the hidden subgroup is required. The same holds for subgroups with efficient recognition, including units of arbitrary finite unital rings given by additive presentations and multiplication tables.

**Proof.** Reduce all primary blocks simultaneously. For a projected element $a$ the fiber predicate on $U$ is $\widehat a u\in X$. Its solution set is empty or a right coset of a subgroup $L$. Guess a solution $u$ and a chain of subgroups inside $L$, testing each generator $v$ by $\widehat a u v\in X$. Require $u$ right reduced modulo the initial subgroup. The chain cancellation leaves one representative if nonempty. Over different primes every subgroup of the kernel splits as a product of its primary intersections by Chinese remainder powers. Use tuples of primary codes and one chain in their product, so the number of nested stages is independent of the number of primes. Apply the mixed-field counting input to projected membership. For rings embed units by left multiplication on the additive group, recover the proposed unit at $1$ and verify its multiplication table. A bijective left multiplication gives a unit by finiteness. $\square$

## 4. Pure torus tests at arbitrary primes

For additive diagrams take one prime at a time. Use specified elements, homomorphisms and biadditive maps, with optional determinant products on free named vertices of a common length. For (2), absorb $u$ and $r$ into the source and target data by applying their known changes of basis. To test the extra centralizer order adjoin $ucu^{-1}$ as an endomorphism to be preserved, one block per named vertex. For determinant equations divide the targets by the known character factors. The only unknown change now belongs to $\tau(T)$.

Split $A$ into fields and each residue block into copies of its field factors. For each field $F$ take a free unramified lift over $\mathbb Z/p^a$ by lifting monic equations of a tower for $F$, compatibly by reduction from the largest length. Such a tower is obtained by adjoining basis elements successively, finding minimal polynomials by linear dependence. Lift the residue bases on the vertices. Each $z\in F$ has a unique representative $[z]$ solving $[z]^{|F|}=[z]$ by lifting one layer at a time, since the derivative is $-1$ modulo $p$. Uniqueness gives multiplicativity. Multiplication by the representatives on the field copies supplies $\tau$. Determinants are prime-to-$p$ units and hence the unique multiplicative lifts of their residue norms. Check that the adjusted targets are such lifts and impose the residue norm equations.

On a table block with output length $b$ and input lengths $a_i$ put $d=\min(b,a_1,\ldots,a_j)$. Divide its coefficients by $p^{b-d}$ to read them modulo $p^d$, since they are killed by every input order. The resulting block is a tensor product of the indicated field lifts at length $d$, with inverse multipliers on dual factors by trace duality. The trace form is perfect since it is so modulo $p$. Split this tensor product by lifting the primitive idempotents of its residue algebra via $e^2-e=0$. Uniqueness preserves orthogonality and the sum, and lifting bases on each summand gives a basis by reduction modulo $p$. On each summand with residue field $F'$ the torus multiplier is the unique multiplicative lift of a monomial in the embedded field variables. Every element has a unique expansion $\sum_{i<d}p^i[z_i]$ by successive subtraction and division. Multiplication by the lift acts on each digit by that monomial. Thus equalities give zero-pattern tests and field monomial equations. All products have boundedly many factors here. This proves (2).

For central extensions with abelian quotient and kernel use the commutator and power coordinates of *Exact signed counts for tensors over finite rings and for groups of class two*, Section 6. At $p=2$ apply the small-prime corollary directly to the comparison predicate, which evaluates the full collection formula including its binary correction. At odd $p$ the correction vanishes modulo $p^a Z$ for an input of length $a$, since $p^a$ divides $\binom{p^a}{2}$. After the known changes of basis the remaining torus lift preserves lengths. Its action on the power coordinates in $Z/p^aZ$ is ordinary precomposition and postcomposition on each equal-input-length block. For an output of length $b$ read this table directly modulo $p^{\min(a,b)}$. The same digit calculation applies. The centralizer constraint still uses ordinary endomorphism tables. No equivariant splitting of the power correction is needed.

## 5. Free modules over local rings

Let $R$ be a finite commutative local ring, with maximal ideal $\mathfrak m$ and residue field $k$. For free based modules use reduction modulo $\mathfrak m$, surjective by lifting a unit determinant. Order kernel digits in $1+\mathfrak m M_n(R)$ by the layers $\mathfrak m^i/\mathfrak m^{i+1}$, refined by matrix positions and prime-field coordinates. Multiplication by a matrix in $\mathfrak m M_n(R)$ raises the layer of any difference, giving the required digit rule. Adjoining the centralizer constraint amounts to adding matrices as tensors with one primal and one dual slot.

Lift each field tower over $k$ by monic equations over $R$, and use the same multiplicative lifts, trace pairings and idempotents as above, now modulo successive powers of $\mathfrak m$. On a free summand $B$ of a tensor product with residue field $F'$ the layer at $i$ is $(\mathfrak m^i/\mathfrak m^{i+1})\otimes_k F'$. Choose lifts $b_{ij}$ of a $k$-basis of each ideal layer. Successive subtraction gives unique coordinates $\sum_{i,j} b_{ij}[z_{ij}]$ with $z_{ij}\in F'$. The multiplier acts digit by digit as before. For dense tensors the product of slot field degrees is bounded by the full array size even for variable order. This proves (2) including determinant products, since the kernel of reduction on units is a $p$-group. The finite commutative ring case follows by the local decomposition in Section 8 of the same article, taking the product of the comparison bits on the factors.
