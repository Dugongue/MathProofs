# The hyperarithmetic boundary for spherical classes on open five-manifolds

**Theorem.** Let $U$ be a one-ended simply connected smooth open five-manifold with a computable exhaustion by finite triangulated pieces and computable inclusions, allowing subdivisions. Suppose
$$
 H_3(U;\mathbb Z)=F\oplus A,\qquad
 F\ \text{free},\qquad A\subseteq\mathbb Z[1/D]^k
$$
for finite $k$ and an integer $D>0$. For any fixed finite list of marked two-spheres the set of degree vectors obtained by restricting maps $U\to S^2$ is hyperarithmetic. No bound on the rank of $F$ or on second homology is required. No effective decomposition of third homology is assumed.

For every squarefree $D$ with at least two prime factors, the possible Turing degrees with $H_3=\mathbb Z[1/D]$ and **one marked sphere** are exactly the hyperarithmetic degrees. Even restricting queries to prime degrees gives this full range. The lower bound in §6 uses the construction of [Two inverted primes and nonarithmetic degree spectra on open five-manifolds](../GraphRanksAndUniversality/TwoPrimes.md) with a new quadratic test. It allows spin examples with the mark generating a direct summand in second homology and every degree attainable on every compact piece. For two or more marks one can add disjoint spheres in small balls whose degrees are necessarily zero.

Compare [Ercan, Theorems 11.1 and 11.7](https://hexagonmath.org/pdf/2612.12862v2#page=37). A free group plus one copy of $\mathbb Z[1/p]$ gives only computably enumerable spectra. At the other extreme, allowing infinitely many primes at rational rank one, or infinitely many copies of $\mathbb Z[1/2]$, permits lightface analytic complete examples. Thus each of the two finiteness restrictions on $A$ matters. All upper bounds here are for each fixed source. There cannot be a common computable ordinal bounding the complexity even for $\mathbb Z[1/6]$.

## 1. Quadratic obstructions at finitely many primes

We give the details making the reduction effective because a choice of a basis of *extendible* cohomology classes need not be effective. Use a recursive chain model with integral chains of finite support, a computable boundary and a computable cup product on cochains in the sense that evaluation on a finite chain uses finitely many entries. For example, take a mapping telescope of the finite pieces, triangulating consecutive mapping cylinders with the subdivisions for the given inclusions. The two boundary copies of any piece can be matched by a subdivided product collar interpolating the finite triangulations. Its chains and the ordered simplicial cup formula have these properties. The telescope maps by a homotopy equivalence to the union, by compactness on homotopy groups and the CW criterion.

Write $X$ for the closed subgroup of $\mathbb Z^{\mathbb N}$ of integral two-cocycles, using the product topology. It is defined by computably many finite linear equations. The markings are evaluations on fixed finite two-cycles, which can be hardwired. As in Ercan §11.4 the necessary and sufficient condition on a cocycle $x$ is $[x\smile x]=0$. Indeed the obstruction to lifting its classifying map through $S^2\to\mathbb CP^\infty$ is the Euler class of the sphere bundle of two copies of the universal line, namely the square. The next obstruction lies in $H^5(U;\mathbb Z/2)=0$ by noncompactness and duality. Also $H_4(U)=0$ by compactly supported duality, simple connectivity and one-endedness. So the square is in $\operatorname{Ext}(H_3,\mathbb Z)$ and only its restriction to $A$ matters.

Assume $A$ has positive rational rank $l$, the zero case giving just a subgroup of a finite integral lattice. Choose cycles giving a rational basis of $A$. After enlarging $D$ by finitely many factors if needed, their span identifies $A$ with a group between $\mathbb Z^l$ and $\mathbb Z[1/D]^l$, by rational change of coordinates. The basis cycles are finite data. Enumerate cycles having some nonzero multiple homologous to an integral combination of this basis, dovetailing boundary witnesses. These represent precisely $A$ since the complementary free summand has no torsion. Their coordinates follow from the witnesses.

Use the resulting increasing sequence of full lattices with initial lattice $\mathbb Z^l$, taking finite-stage bases by integer operations. Choose representing cycles $a_{n,i}$ from the recorded combinations. Let $T_n$ be the integral nonsingular matrix expressing the old basis as rows in the new basis and let $A_0=I$, $A_{n+1}=A_n T_n$. The determinant indices have prime factors only in $D$. Use boundary witnesses
$$
 \partial e_{n,i}=a_{n,i}-\sum_j (T_n)_{ij}a_{n+1,j}.
$$
All choices after the initial finite data can be made computably, including repetitions of a stage. The displayed relations freely generate the relations of the direct limit presentation, by eliminating the earliest basis in each finite list. Thus, as in Ercan (11.3), the square vanishes exactly when, writing $q_n(x)_i=(x\smile x)(e_{n,i})$, there are integer columns $z_n$ satisfying
$$
 z_n-T_n z_{n+1}=q_n(x).
$$
Indeed the cycles and chains lift the generators and relations in the universal coefficient formula. Equivalently some $z\in\mathbb Z^l$ satisfies
$$
 z-\sum_{j<n}A_jq_j(x)\in A_n\mathbb Z^l\quad\text{for every }n . \tag{1}
$$
The intermediate columns are uniquely recovered by these congruences.

For each $p\mid D$ set $J_p=\bigcap_n A_n\mathbb Z_p^l$. In $\mathbb Z_p^l/J_p$ the partial sums in (1) converge uniformly in $x$. Indeed the decreasing compact lattices are eventually inside $J_p+p^h\mathbb Z_p^l$ for every $h$. Hence (1) just states equality of their limit to the image of $z$ at each of these primes, by the elementary divisor theorem and closedness of the lattices.

Here and below hyperarithmetic means lightface $\Delta^1_1$. We use the standard equivalence with hyperarithmeticity and closure under finite Turing jumps and arithmetic definitions, as in Sacks, *Higher Recursion Theory*. The reductions of $J_p$ modulo $p^h$ are computable in the halting set, by stabilization of decreasing finite images and compactness. Choose a hyperarithmetic basis change in $\operatorname{GL}_l(\mathbb Z_p)$ diagonalizing $J_p$. To see this, hardwire its finitely many elementary divisors, including zero entries. At each precision the invertible matrices carrying the indicated diagonal submodule to the required reduction form a finite list computable in the same oracle. These lists form a finitely branching tree with an infinite path. One more jump suffices to choose a path by testing arbitrarily long continuations. This also shows the required diagonalization at the limit.

Consequently we have finitely many torsion congruences determined by finite prefixes of $x$, and for each prime a tuple of equations
$$
 Q_p(x)=u_p(z)\quad\text{in }\mathbb Z_p^{s_p}. \tag{2}
$$
Here $u_p$ is linear with hyperarithmetic coefficients. The homogeneous quadratics $Q_p$ have bilinear presentations with reductions modulo each $p^h$ given by finite coordinate formulas uniformly in a hyperarithmetic oracle. Indeed one finds a cutoff for the sums by testing the transformed lattices at that precision. All torsion tests can be included in one fixed prefix. In passing to (2) we have not replaced the integer $z$ by independent local variables.

## 2. Separating finite and infinite rank

Fix a prime. Write $K=\mathbb Q_p$ and extend forms to the vector space $V=X\otimes_{\mathbb Z} K$. Rank refers to the polar bilinear form $B(x,y)=Q(x+y)-Q(x)-Q(y)$. No topological tensor product is needed.

In the coefficient space $K^{s_p}$, the combinations of finite rank form a subspace $L$, with a common finite rank bound $b$ by taking a basis. This subspace has a hyperarithmetic basis. To prove this, form all determinants of order $b+1$ of pairings of the combined form on two lists from $X$. These are polynomials of degree at most $b+1$ in the combination coefficients. Their common zero set is precisely $L$ by multilinearity. Hardwire the dimension of their polynomial span and the dimension of $L$. A basis of the span can be witnessed by finitely many lists from $X$ producing that many independent polynomials. Independence admits a nonzero minor witness. Now require a reduced row echelon matrix of the prescribed row rank whose rows annihilate all the chosen polynomials by evaluation. There is exactly one possible matrix since every choice of witnesses cuts out the same subspace.

The assertion that this matrix has any specified digit in any specified position is lightface analytic. Indeed all witnesses are sequences of integers, the tests are arithmetic on the witnesses and the previously obtained hyperarithmetic data, and lightface analytic predicates may use hyperarithmetic parameters. Its complement is analytic as well, by the same test with a different digit. This proves the claim without choosing hyperarithmetic elements of $X$.

Extend the row basis to an invertible matrix over $K$ using standard rows and clear denominators row by row by powers of $p$. Applying this change to both sides of (2) is equivalent to (2), since the free target is torsion-free. Write the resulting equations as
$$
 F_p(x)=f_p(z),\qquad G_p(x)=g_p(z),
$$
where $F_p$ has finite joint rank and **every nonzero combination** of the $r$ entries of $G_p$ has infinite rank. Either tuple may be empty. The finite coordinate property of the reductions persists.

Let $Y_n$ be the kernel of projection of $X$ to its first $n$ coordinates. Its span in $V$ has finite codimension. For the finite tuple take the quotient $E$ of $V$ by the joint radical of its polar forms. This is finite dimensional. Write $\pi$ for the projection. The subspaces spanned by $\pi Y_n$ stabilize to a subspace $U_p$. Choose a single $N$ past stabilization at all primes, large enough for the markings and torsion congruences. For $n\ge N$ let
$$
 M_{p,n}=\operatorname{span}_{\mathbb Z_p}\pi Y_n .
$$
These are full lattices in $U_p$. Indeed pairings of $\pi X$ with fixed elements of $X$ for the various polar forms give integral coordinates by a finite separating list. Thus $\pi X$ is bounded, and the modules are finitely generated over $\mathbb Z_p$. In particular $M_{p,n+1}$ contains a sufficiently small open subgroup of $M_{p,n}$. We keep the notation $F_p$ for its induced tuple on $E$.

## 3. Simultaneous adjustment of the infinite-rank part

**Lemma.** For each $n\ge N$ there is a finite list of vectors $v_i\in\ker\pi$ each an integral $p$-adic linear combination of finitely many members of $Y_n$ and a number $h_{p,n}\ge0$ such that for every $x\in V$
$$
 \left\{G_p\left(x+\sum_i t_i v_i\right)-G_p(x): t_i\in\mathbb Z_p\right\}
 \supseteq p^{h_{p,n}}\mathbb Z_p^r . \tag{3}
$$
An empty tuple needs no vectors.

**Proof.** Every nonzero combination still has infinite rank on every finite-codimension subspace, since adding finitely many rows and columns increases rank by only a finite amount. First we show that on such a subspace the tuple has a common zero where its differential is onto.

Choose $33^r$ vectors successively, pairwise orthogonal for all polar forms, with any $r$ of their value columns independent. At each stage orthogonality cuts out only finite codimension. Avoid the spans of all subsets of fewer than $r$ preceding columns by taking one nonzero linear functional vanishing on each such proper span. Each corresponding quadratic is nonzero on the remaining domain. Their product cannot vanish everywhere over the infinite field $K$, as seen on a finite-dimensional slice containing witnesses for each factor.

In the formal coordinates on these vectors the forms are diagonal. Any diagonal quadratic in 33 variables over $K$ has a nontrivial zero. If all coefficients are nonzero, five belong to one square class, since there are at most eight square classes by valuation and the unit test modulo $p$ for odd $p$ or modulo eight for $p=2$. On these five variables use that $-1$ is a sum of four squares. For odd $p$ two squares suffice by intersecting the two translated residue sets of cardinality $(p+1)/2$ and lifting a nonsingular solution. For $p=2$ use $-1=-7+4+1+1$, with $-7$ a square by the unit test.

Group disjoint blocks of 33 coordinates and keep one nonzero zero of the first form per block. The remaining forms on these directions are still diagonal. Repeat for each form. The resulting nonzero common zero has support larger than $r$ by column independence. Its differential has rank $r$ by the same independence. This proves the assertion in the original space as well, by composition.

Next choose a finite-dimensional subspace $W$ of $\ker\pi\cap\operatorname{span}_K Y_n$ such that **every** subspace of $W$ of codimension at most $r$ admits such a regular zero. Here is a compactness argument to justify the finite choice. Otherwise, for each finite-dimensional subspace there is a bad subspace of codimension at most $r$. The bad subspaces form a closed subset of the finite union of the corresponding compact $p$-adic Grassmannians. In fact a regular zero persists for nearby subspaces by the implicit function theorem in graph coordinates. Restrictions of bad subspaces to smaller spaces are bad. Although intersection need not be continuous, the incidence condition that a chosen smaller subspace be contained in a larger one is closed. Impose all these incidences on the product of the compact bad sets, indexed by inclusion of the ambient spaces. Every finite collection is satisfied by intersecting a bad subspace in a common larger space with the indicated spaces. Compactness therefore gives a directed family whose union is a subspace of codimension at most $r$ in $\ker\pi\cap\operatorname{span}_K Y_n$. The union is bad because a regular zero and the directions witnessing surjectivity involve finitely many vectors. This contradicts the first assertion.

Scale a basis $v_i$ of $W$ by powers of $p$ to make each vector an integral $p$-adic combination of members of $Y_n$. For any $x$, the common kernel in $W$ of the $r$ functionals $B_{G_p}(x,-)$ has codimension at most $r$. On this kernel the translated difference equals $G_p$ itself. On each such subspace a regular zero can be scaled inside the open unit ball of the basis coordinates. The implicit function theorem, with the subspace and target as parameters, gives a neighborhood of that subspace and a ball about zero in the target covered with integral coordinates for every subspace in the neighborhood. A finite cover of the compact union of Grassmannians gives one exponent independent of $x$. This proves (3). $\square$

## 4. One prefix and compact tests suffice

Increase $h_{p,n}$ if necessary so $h_{p,n}\ge n$. For each $n\ge N$ choose $t_n\ge n$, strictly increasing, large enough so that the prefix of length $t_n$ determines every $G_p$ modulo $p^{h_{p,n}}$. In particular adding a finite integral $p$-adic combination of members of $Y_{t_n}$ at the given prime leaves this residue unchanged, by approximation of coefficients by ordinary integers.

Put $m=t_N$. Fix a prefix of length $m$ attained in $X$ and a lift $x_0\in X$. For a fixed $z$ consider these tests.

1. The marks and torsion congruences are correct on this prefix.
2. $G_p(x_0)\equiv g_p(z)\pmod{p^{h_{p,N}}}$ for each $p$.
3. At every $p$ there exists $w_p\in\pi x_0+M_{p,m}$ with $F_p(w_p)=f_p(z)$.

The tests are independent of the lift. A solution gives such a prefix. Conversely a passing prefix gives a solution with the desired marks, though possibly changing the prefix beyond $N$.

Indeed start at $x_0$. At step $n$, starting with $n=N$, the current $x$ satisfies the congruences of test 2 at exponent $h_{p,n}$, and $w_p-\pi x\in M_{p,t_n}$. At each prime first add a finite integral $p$-adic combination from $Y_{t_n}$ whose projection is exactly $w_p-\pi x$. It preserves the current congruence. Then use (3) to correct $G_p$ exactly. These latter directions preserve the projection and are themselves integral $p$-adic combinations drawn from $Y_n$.

Take the finite union of all the underlying lists in $Y_n$ and pad the local combinations by zeros. By the Chinese remainder theorem choose one list of ordinary integer coefficients sufficiently close to the local choices simultaneously. By continuity in finitely many coefficients we obtain the next $G_p$ congruences, and the new projection differs from $w_p$ by an element of $M_{p,t_{n+1}}$, since this is an open subgroup of $U_p$ and all changes of projection are in $U_p$. We also require the new $F_p$ values to agree with the targets modulo $p^n$, possible by the same approximation.

These integral changes converge coordinatewise in the sense that each coordinate eventually stays fixed. The limit belongs to $X$ by closedness and has unchanged prefix through $N$. The congruences and the finite coordinate property give the desired exact values in (2).

## 5. Reading the compact tests without a basis of infinite solutions

The projection of $X$ to the first $m$ coordinates is a subgroup of $\mathbb Z^m$. Hardwire an integral basis of this subgroup. Thus the possible prefixes are parameterized by a finite integer column $a$. Tests 1 and 2 are hyperarithmetic, using only finitely many residue formulas and the marked evaluations. The infinite sequences of cutoffs used to prove sufficiency are not needed as parameters.

For test 3 fix a prime and write $M=M_{p,m}$, $b=\dim U_p$. Take arbitrary lifts $x_i\in X$ of the prefix basis. Choose $y_1,\ldots,y_b\in Y_m$ projecting to a lattice basis of $M$, possible by reduction modulo $p$ and the generating property. We will recover the simultaneous finite quadratic formulas
$$
 R(a,c)=F_p\left(\sum_i a_i x_i+\sum_j c_j y_j\right)
$$
up to the transformations $c\mapsto Tc+Sa$, where $T\in\operatorname{GL}_b(\mathbb Z_p)$ and $S$ is any integral $p$-adic matrix of the indicated size. This is the entire ambiguity needed here, since different lifts differ by elements projecting into $M$ and different lattice bases are related by such a $T$.

To certify the lattice basis condition existentially, take $b$ tests on rows of the form $B_{F_{p,i}}(-,v)$ with $v\in X$ and any component index $i$. The restrictions of these tests span the dual of $U_p$ by the joint radical construction. Among determinants of the evaluation matrices on $b$ elements of $Y_m$ and $b$ such tests take the minimum finite valuation. It exists by separation and integrality. Hardwire this one integer. Attaining the minimum forces a lattice basis, since otherwise expressing the rows in a lattice basis lifted from $Y_m$ would contribute a determinant of positive valuation. The minimum is attained for some choice, and the empty determinant is one when $b=0$.

At each precision $p^h$ take the lexicographically first coefficient array in the finite orbit of $R$ modulo $p^h$ under the indicated changes. Every admissible choice of witnesses gives the same array. Indeed different choices are related by a change over $\mathbb Z_p$, and the changes modulo $p^h$ form a finite group. The assertion that a proposed array is the selected one is lightface analytic by guessing the lifts, the $y_j$ and the vectors in the determinant tests, with their component indices. The relations are arithmetic in those witnesses and the fixed hyperarithmetic data. Its negation is analytic by guessing witnesses giving a different array. Thus the selected arrays are hyperarithmetic uniformly in $h$, with no oracle for the individual infinite solutions.

Now $F_p(w_p)=f_p(z)$ in test 3 is possible exactly when at every precision the selected array at $a$ takes value $f_p(z)$ modulo $p^h$ for some residue column $c$. The affine changes are bijective in $c$ for fixed $a$, so one can use the original fixed lifts at all precisions in this equivalence. Compactness of $\mathbb Z_p^b$ then gives the exact solution. This is an arithmetic test relative to hyperarithmetic data. Finally quantify over the finite integer columns $a,z$. The resulting predicate is still hyperarithmetic, proving the theorem.

## 6. A single sphere realizes the full range of degrees

Let $D$ now be a squarefree product of at least two primes. Choose distinct primes $p,q\mid D$ and a positive integer $c$ prime to $p$ such that $-c$ is not a square in $\mathbb Q_p$. For $p=2$ take $c=1$. Write
$$
 f(x)=\frac{x^2}{(1+x^2)^2},\qquad
 \alpha=f(p)+\sum_{i\ge0}p^{2i+5}\mathbf 1_B(i)
$$
for an arbitrary hyperarithmetic set $B$. In particular $-c\alpha$ is nonsquare, since $\alpha/f(p)\equiv1\bmod p^3$ is a square unit.

**Realization.** We construct a computably exhausted one-ended simply connected spin smooth open five-manifold with $H_3=\mathbb Z[1/D]$ and one marked sphere generating a direct summand of $H_2$. Every degree extends over every compact piece containing it. Its global spectrum is
$$
 \mathcal S=\{t\in\mathbb Z : \exists s,a\in\mathbb Z,\quad
 s(t-s)=a^2,\qquad c(a^2-\alpha t^2)\text{ is a square in }\mathbb Z_p\}. \tag{4}
$$
Squares include zero.

We specify all changes to the construction in [Two inverted primes and nonarithmetic degree spectra on open five-manifolds, §§1–3](../GraphRanksAndUniversality/TwoPrimes.md), which uses [Ercan's embedding](https://hexagonmath.org/pdf/2612.12862v2#page=34). Use its recursive system of homogeneous linear relations on integer variables forcing $X_i=t\mathbf 1_B(i)$ and allowing every $t$. This uses paired recursive trees, one with a branch for membership and one with a branch for nonmembership. The two root values sum to $t$, and only the tree with a branch can carry a nonzero root. Keep $s,a$ and infinitely many $y_j$ as independent free variables. Only $t$ is marked.

Choose the computable irrational $\beta=\sum_{h\ge1}q^{h!}\in\mathbb Z_q$, irrational by nonperiodicity of its digit sequence. Starting with $P_0=0$ choose homogeneous integral quadrics $P_n$ by the following coefficientwise congruences.
$$
\begin{aligned}
 P_n&\equiv c\left(a^2-f(p)t^2-\sum_{2i+5<n}p^{2i+5}X_it\right)
          -\left(\sum_{j<n}p^j y_j\right)^2 \pmod {p^n},\\
 P_n&\equiv\beta\big(s(t-s)-a^2\big)\pmod {q^n},\\
 P_n&\equiv0\pmod{\ell^n}\quad(\ell\mid D,\ \ell\text{ prime},\ \ell\ne p,q).
\end{aligned}
$$
Only the displayed monomials are needed. The coefficient reductions are computable with no access to $B$, since the $X_i$ are formal variables here. They agree at successive stages modulo the preceding moduli, so $(P_{n+1}-P_n)/D^n$ is integral.

Use successively larger finite parts of the linear presentation as in that construction, including the variables of $P_n$ by stage $n$. Begin with $t$ alone. On the free quotient by torsion of each finite stage take a basis. Its rank counts the two-handles in the boundary connected sum of copies of $S^2\times D^3$ and one $S^3\times D^2$. Use the resulting linear restriction matrices on degrees and the embedding with Hopf coordinate restriction
$$
 z_n=D z_{n+1}+2(P_{n+1}-P_n)/D^n.
$$
This is exactly the embedding law of §2 of the cited construction evaluated on the larger stage. Its exhaustion and homotopy extension argument gives the stated geometric properties, since $t$ extends freely in the linear system and all transitions on third homology are multiplication by $D$. A compatible Hopf sequence exists precisely when $z_0-2P_n$ is divisible by $D^n$ at every stage for some ordinary integer $z_0$. At $q$ this forces
$$
 z_0=2\beta\big(s(t-s)-a^2\big),
$$
so irrationality forces the integer factor and $z_0$ to vanish. At $p$ the remaining equality, after cancelling two, is the square condition in (4), since the free digit sum ranges over all $\mathbb Z_p$. The other primes impose no further restriction. Conversely these conditions with $z_0=0$ give all the congruences and hence all the Hopf coordinates, proving (4).

**Recovery from prime degrees.** For nonzero $t$, the first equation bounds $s$ between $0$ and $t$ in either order and $|a|\le |t|/2$. Thus $\mathcal S$ is computable from $B$. Indeed for irrational $\alpha$ none of these finitely many square tests has zero argument, so valuation and finitely many unit digits decide each one. For rational $\alpha$ hardwire that rational and test equality directly. Degree zero is always allowed.

Let $L=u^2+v^2$ be an odd rational prime with $u$ prime to $p$, $v$ divisible by $p$ and $L\ne p$. Then
$$
 L\in\mathcal S\quad\Longleftrightarrow\quad
 c\big(f(v/u)-\alpha\big)\text{ is a square in }\mathbb Z_p. \tag{5}
$$
Indeed $a=0$ is excluded since $-c\alpha$ is nonsquare. For $0<s<L$ the two coprime factors $s,L-s$ must both be squares. Uniqueness of the representation of a prime as a sum of two squares up to order and signs, by Gaussian factorization, gives $a^2=u^2v^2$. Conversely this choice with $s=u^2$ works whenever the test on the right passes, since $L$ is a unit at $p$.

The values $f(v/u)$ obtained here are dense in the sense of meeting every open subball of $f(p)+p^5\mathbb Z_p$. First, for each $w$ in this ball the equation $x^2-w(1+x^2)^2=0$ has a solution near $p$ in $p\mathbb Z_p$. At $x=p$ the residual has valuation at least five, and the derivative has valuation $v_p(2p)\le2$, so Hensel's lemma applies. Next, the ratios $v/u$ in (5) are dense in $p\mathbb Z_p$. For any desired residue $b\equiv0\bmod p$ modulo $p^h$ use the ray class of the principal ideal $(1+bi)$ modulo $p^h\mathbb Z[i]$. This ideal is prime to the modulus. By the [prime ideal density theorem in ray classes, Milne, *Class Field Theory*, Chapter V, Theorem 2.5](https://www.jmilne.org/math/CourseNotes/CFTc.pdf#page=165), this class contains prime ideals of positive Dirichlet density. Those of residue degree two have density zero since their norms are squares of rational primes. Avoiding the primes over $2p$, choose a degree-one prime in the class. Its generator can be chosen congruent to $1+bi$ modulo $p^h$ by the defining principal ray relation. Writing it as $u+vi$ gives precisely the required rational prime norm and ratio. Continuity of $f$ proves the density assertion.

Finally suppose the bits before $i$ have been recovered and put $n=2i+5$. They give the two candidates for $\alpha$ modulo $p^{n+1}$. Enumerate the pairs in (5), using the spectrum oracle to find a passing pair whose $f(v/u)$ lies in one of those two residue classes. The wrong class cannot pass, since the difference from $\alpha$ would have odd valuation $n$. In the correct class choose any even $e>n$ and consider $\alpha+p^e/c$. A sufficiently small open ball around this point lies in that class and passes the square test, since nonzero squares are open. Density therefore guarantees termination. This computes $B$ using only prime-degree queries.

Consequently even the set of **prime degrees** on the one marked sphere, and the entire spectrum on it both have precisely the prescribed hyperarithmetic degree. The upper bound for prime degrees follows at once from the theorem.

*Status.* Informal proof. The topological reduction uses the square obstruction in [Ercan §11.4](https://hexagonmath.org/pdf/2612.12862v2#page=37). The classification of degrees uses the earlier two-prime construction for the lower bound. The argument does not assert that every hyperarithmetic cone is itself a spectrum.
