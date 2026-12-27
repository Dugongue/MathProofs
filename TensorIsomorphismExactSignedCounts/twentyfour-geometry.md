# Sylow indices with unrestricted prime divisors

First fix a finite field $k=\mathbb F_q$ of characteristic $p$. Let $G$ be the product of the general linear groups of the named vertices acting on their direct sum $V$ of dimension $n$. Let $X$ be the set of tensor comparisons with prescribed determinant products and $H$ the source automorphism group with the corresponding homogeneous conditions. Thus $X$ is empty or $gH$. All dimensions are explicit. Use bounded tensor order. The trivial ambient group is immediate.

**Theorem.** For a prime $\ell$ specified in binary there are uniform polynomial witness predicates with strata indexed by $0\le j\le\log_2|G|$. Write $r=v_\ell(|H|)$ and $u=|H|/\ell^r$. No stratum above $r$ has witnesses. In stratum $r$ the following counts are available separately, with $s$ the number of Sylow $\ell$-subgroups of $H$.
$$
s,\qquad s\,|X|/\ell^r,\qquad u,\qquad u\,|X|/\ell^r .
$$
The last count is exactly $u^2$ on positive inputs and zero on negative ones. The construction need not know $r$. There is no restriction on the other prime divisors of $H$ or on $r$.

For $\ell=p$ or $\ell\le n$ we give canonical codes for **all** $\ell$-subgroups and a unique member of each comparison orbit under right multiplication by the coded subgroup. For these primes only the element tests for $X,H$ are used. For $\ell>n$ outside the characteristic we count a restricted family containing every Sylow subgroup by its algebra, without finding generators or individual comparisons.

## The normalizer weight

Let $\mathcal T_j$ consist of the coded $\ell$-subgroups $T\le H$ of order $\ell^j$. The four predicates count, for each $T$, one code with either or both of the following independent decorations.

* A right $T$-orbit of comparisons in $X$.
* A right $T$-orbit of normalizing automorphisms in $N_H(T)$.

These give factors $|X|/|T|$ and $|N_H(T)|/|T|$. At the top stratum the second factor equals $u/s$ since the Sylow subgroups form a single conjugacy class. This proves the displayed formulas once the codes and factors are established. In lower strata the same interpretation applies with precisely the family defined below.

## Small primes and large scalar orders

In defining characteristic use the canonical fixed-space filtration and upper unitriangular pivot codes of *Exact signed counts from subgroup chains*. Recall the essential points. A nonzero module for a $p$-group has a nonzero common fixed vector by orbit counting. Take all fixed vectors, then all fixed vectors on the quotient, and continue. Use deterministic echelon choices on each vertex. The group is upper unitriangular in the resulting bases. Positions by increasing distance above the diagonal, refined in prime-field coordinates, give successive cyclic digits. Verify the adapted bases by recomputing them from the generators represented by the code.

Now suppose $\ell\ne p$ and $\ell\le n$. The bound on the **number** of possible scalars in the fixed-prime construction need no longer be polynomial. We replace vector orbits by a canonical rotation system and scalar digits.

Let $a=\max_{1\le i\le n}v_\ell(q^i-1)$. When $a=0$ only the trivial subgroup occurs. Otherwise take an extension $L$ of degree at most $n$ containing the cyclic group $C$ of order $\ell^a$, by using the first degree attaining the maximum. Fix a deterministic field model, for instance by the fixed-characteristic construction of [New Algorithms for Finding Irreducible Polynomials over Finite Fields](https://www.shoup.net/papers/detirred.pdf). Choose a generator of $C$ by first taking the least nonidentity $\ell$th root of unity and then taking the least $\ell$th root at each successive stage. Each root list has length $\ell$. Find the roots by splitting the reduced algebra of the polynomial using the $q$th-power fixed subalgebra and simultaneous eigenspaces over the fixed ground field. Each factor contributes one copy of $k$ to the fixed algebra, which separates the factors. Every matrix in a rational $\ell$-subgroup is diagonalizable over $L$, since its eigenvalues have $\ell$-power order and individual degrees at most $n$.

### A rotation system determined by the subgroup

Let $T$ be an $\ell$-subgroup. For each vertex compute the span $A$ of $T$ over $L$ by multiplication closure. Its absolute isotypic projectors are defined over $L$. Indeed over the closure the group algebra image is a product of full matrix algebras by semisimplicity. Distinct simple constituents have different trace functions, since a matrix unit in one factor distinguishes their traces on the span. All traces belong to $L$, so Frobenius over $L$ fixes each type and its central projector. Split the center as above. Use deterministic choices throughout, ordering normalized subspaces or operators by their coordinate encodings.

Starting at one isotypic space, suppose a parent space carries an isotypic action of its stabilizer $J$ with simple dimension $b>1$. The projective image on the simple module is a nontrivial $\ell$-group. A central element of order $\ell$ there lifts to a nonscalar group operator with scalar $\ell$th power. Conjugation acts on its line through $\ell$th roots of unity, nontrivially by irreducibility. Compute all such eigenlines in the **span algebra** on the parent by intersecting successively with the $\ell$ possible conjugation eigenspaces for each generator. At every stage the sum of the spaces is direct, so the number retained is at most the algebra dimension. At completion every nonzero joint space is a line. On the simple factor a nonzero intertwiner with a character twist is invertible and unique up to scalar, and the algebra acts identically on the multiplicities.

Choose the first nonscalar line whose normalized operator splits over $L$. Its $\ell$th power is scalar by commutation, and the lift above guarantees existence. Factor only the degree-$\ell$ polynomial for that power. There are $\ell$ distinct eigenspaces permuted transitively, with cyclic order given by multiplying the eigenvalues by the fixed primitive $\ell$th root. The parent stabilizer acts on these children by cyclic rotations. A child stabilizer acts on its child with simple dimension $b/\ell$ and unchanged multiplicity. Indeed a proper nonzero invariant subspace of the simple eigenspace would yield a proper invariant subspace of the original simple module by taking the direct sum over its translates.

Choose the first parent in a transitive level. Transport its ordered children to every other parent by $T$, normalizing the transported list by the least cyclic rotation, including at the first parent. This is independent of transport since any ambiguity is a rotation. The next level is transitive. Continue until the leaf stabilizers act by scalars. Each tree level and its cyclic orders depend only on $T$ and the supplied ambient coordinates. They do not depend on the generating list used to compute it.

At the first leaf in each tree take an echelon basis. Transport to each leaf by $T$ and normalize the entire ordered basis there by dividing by the $\ell$-primary part of the first nonzero entry of its coordinate list. This part is obtained by an exponent one modulo $\ell^a$ and zero modulo $(|L|-1)/\ell^a$. Ambiguity in transport is one scalar in $C$ on the whole leaf. The normalized basis is therefore unique. Between corresponding bases every element of $T$ acts by a single scalar in $C$ per leaf and the indicated tree rotations.

This puts $T$ inside a canonical group $W$ over $L$. It allows independent rotations at every internal node and independent scalars in $C$ at the leaves, acting on the ordered bases without permuting the basis positions within a leaf. Separate trees do not exchange roots. The group $W$ need not consist of rational matrices.

### Canonical verification and right coset selection

The witness supplies the trees, bases and a pivot list for a subgroup of $W$. Check direct sums, orders, dimensions and rationality of the proposed subgroup generators. Require full regular rooted trees with $\ell$ children at each internal node and equal leaf dimensions within a tree. Read node rotations parent before child, followed by low digits of the leaf scalar exponents, using fixed traversal and ordering conventions. On the subgroup with all earlier digits zero each digit is a homomorphism to $\mathbb F_\ell^+$. A scalar with its first $i$ digits zero reveals the next digit by raising to $\ell^{a-i-1}$ and comparing the $\ell$ possible values. Digit lifts are immediate from the tree and powers of the chosen generator. The number of levels is polynomial.

In a group with such digits an element's ordinary digits are read by successively removing the prescribed lifts on the left. Right multiplication by an element having all digits before position $i$ zero preserves that prefix and adds its digit at $i$. Use one subgroup representative per occupied leading position, normalized to digit one and zero at every later pivot by right multiplication. Two competing representatives would first differ at a nonpivot, giving a subgroup element with that leading position, impossible. Verify closure by sifting $\ell$th powers and commutators of the representatives with later ones, removing leading powers on the left. Descending induction proves that later ordered products form a group normalized by the next representative, which enlarges its order exactly $\ell$-fold. Check membership in the proposed ambient digit group before sifting, including the required block forms and scalar orders. A successful sift requires the identity remainder after the final digit. This proves membership and order tests. Conversely arbitrary generating lists in $W$ can be compressed by sifting, inserting normalized remainders at missing pivots, and repeating power and commutator checks until stable. Each insertion occupies a new position.

Recompute the trees and bases from this subgroup and check equality. This is polynomial because the guessed and verified ambient digit chain is already available. To get generators of a parent stabilizer traverse the orbit of the parent, using the edge differences between chosen transporters. They generate the stabilizer by telescoping. Compress in $W$ after every step. Thus computing the canonical trees in verification does not presume a prior polynomial-size vector orbit. The intrinsic construction proves there is exactly one accepted code per subgroup. Require membership in $H$ on its generators.

For $g\in X$ first canonically represent $gW$ over $L$. Express the input columns in the adapted leaf bases, with original coordinates on the output side. Normalize each leaf tuple by the primary part of its first nonzero entry. Minimize the tuple sequence under tree rotations. This can be done from the bottom up, minimizing the children first and then choosing the least rotation of their tuple sequences. The result is an actual matrix $r_0\in gW$. In defining characteristic use instead the adapted upper unitriangular overgroup and ordinary echelon column reduction.

Write $g=r_0 w$. Clear the ordinary digits of $w$ at the subgroup pivots by right multiplication in increasing order. The result $w'$ is unique in $wT$ by the first-difference argument. Hence $r_0w'$ is a canonical representative of $gT$. It is rational because it differs from $g$ by right multiplication by a rational element of $T$. Guess $g\in X$ and require $g=r_0w'$. This contributes exactly $|X|/|T|$ witnesses. For the normalizer decoration use the same construction with $g\in H$ and check that each conjugated generator of $T$ belongs to $T$. Containment is equality by finiteness. When $T$ is trivial these tests simply guess individual group elements or comparisons.

## Arbitrary large primes

Suppose $\ell>n$ and $\ell\ne p$. Every $\ell$-subgroup of $G$ is abelian. Indeed the central projective element argument above forces every nonlinear simple constituent to have dimension at least $\ell$. Hence all constituents over the closure are lines. In particular each such subgroup spans a commutative reduced unital algebra.

Guess the echelon code of a commutative reduced unital $k$-subalgebra $A$ of the block diagonal matrix algebra, and check these conditions by linear equations, products and injectivity of $q$th powering. Put $K=H\cap A^\times$. Use the commutative field algorithm of *Rigid transporter search across unboundedly many extension fields* on this prescribed ambient algebra. It gives $|K|$ and field-monomial equations for $K$. For clarity, split $A$ into field factors and choose bases for each vertex over the fields on its summands. Each tensor coordinate after splitting the tensor product of the slot fields then transforms by a monomial in their embedded units, with inverse powers on dual slots. Determinant products are products of norms. The coprime-block and Smith calculations in that result give exact counts and constant-ratio tests for these systems without choosing generators. The number of field slots per local tensor coordinate is bounded, and norm terms are handled directly by their powers in each cyclic block.

Write $M$ for the $\ell$-free part of $|G|$, obtained by repeated division. The image $T$ of $h\mapsto h^M$ on $K$ is exactly the $\ell$-part of $K$. Require $A=\operatorname{span}_k T$. This can be checked without generators. Use all Frobenius embeddings of each field in $A$. The diagonal entries of $h^M$ are the corresponding field variables raised to $M$ in those embeddings. Compare two such weights for equality on $K$ by the constant-ratio test. Only two local degrees are needed at once. The number of distinct characters equals the dimension of the span, since characters of the finite group $K$ of order coprime to $p$ are linearly independent by averaging. This rank is unchanged by scalar extension. Since $T\subseteq A$, compare the number with $\dim_k A$. The order of the subgroup represented by this code is the $\ell$-part of $|K|$.

The code represents exactly one $T$. Conversely a Sylow subgroup $S$ of $H$ gives $A=k[S]$ and then $T\supseteq S$, forcing equality by maximality. More generally the codes correspond bijectively to the subgroups $T$ equal to the $\ell$-part of $H\cap k[T]^\times$. The code does not count different generating sets.

For each code count $X/K$ by guessing the echelon basis of a subspace $U$ of the full block matrix space of the same dimension as $A$. The intended subspace is $gA$. For each primitive field idempotent $e$ of $A$ take the first basis element $u_e$ with $u_e e\ne0$, rejecting on failure. Put $r_0=\sum_e u_e e$. For a genuine $gA$ this is invertible since $g^{-1}r_0$ has nonzero residue in every factor. Check invertibility and $U=r_0A$. Finally test $X\cap r_0 A^\times$ by the same field algorithm, with all reference corrections. This is nonempty precisely for the desired codes. For $g,g'\in X$, equality $gA=g'A$ holds precisely when $g^{-1}g'\in K$, by applying the equality to the identity and using inverse closure. Thus there is one code per right $K$-orbit. Multiply by $|K|/|T|$ using a single binary integer below this bound. This gives the required $|X|/|T|$ count.

For the normalizer decoration the key identity is
$$
N_H(T)=\{h\in H:hAh^{-1}=A\}.
$$
One direction uses $A=k[T]$. Conversely normalizing $A$ inside $H$ normalizes $K$ and hence its characteristic $\ell$-part $T$. In particular $K\le N_H(T)$. Run the subspace test with $H$ in place of $X$ and also require $r_0 A r_0^{-1}=A$. This test does not depend on the chosen invertible representative since units of $A$ normalize it. Multiply again by $|K|/|T|$. This realizes $|N_H(T)|/|T|$ exactly even when the normalizer is nonsolvable.

All codes use canonical lengths and zero padding on unused positions. Every multiplicity has polynomial bit length. This proves the theorem. The [main proof](twentyfour-review.md) combines the flag and normalizer counts below to give the exact comparison bit.

## Flags and simultaneous normalizers

Fix a coded $T=T_0$ of order $\ell^j$. Use strict flags
$$
\mathcal F=(T_0<T_1<\cdots<T_b)
$$
of coded $\ell$-subgroups. Include the length-zero flag. Write $J_{\mathcal F}=\bigcap_i N_H(T_i)$. Since $T\le T_i$ for all $i$, one has $T\le J_{\mathcal F}$. Each flag has polynomial length. In addition to the independent comparison decoration of size $|X|/|T|$, the number $|J_{\mathcal F}|/|T|$ is realized by a polynomial witness predicate.

In the small-prime or defining-characteristic case check inclusions by sifting the generators after changing to the code of the group being tested. Check strictness by orders. Use the same right $T$-orbit normalization for $h\in H$ as above, testing $hT_i h^{-1}=T_i$ at every stage. One may optionally restrict the flags to groups contained in $N_H(T)$ by a generator test, in which case the strict overgroups correspond to nontrivial $\ell$-subgroups in $N_H(T)/T$.

In the large-prime case let $A_i=k[T_i]$ and $K_0=H\cap A_0^\times$. Inclusion between coded groups is equivalent to inclusion between the corresponding algebras. In the reverse direction use inclusion of the intersections of their unit groups with $H$, then take the unique $\ell$-parts. Strictness follows from the bijection. Every term is abelian and the restriction to $N_H(T)$ is automatic. Since $A_b$ is commutative, $K_0$ centralizes every $A_i$ and lies in $J_{\mathcal F}$. Use the code $U=h A_0$ as above with $H$ in place of $X$. For its invertible reference $r_0$ require all equations
$$
r_0 A_i r_0^{-1}=A_i .
$$
These are unchanged by right multiplication by $A_0^\times$. The normalizer identity at each term proves that the counted subspaces correspond exactly to $J_{\mathcal F}/K_0$. Multiply by $|K_0|/|T|$. Neither quotient notation here requires a normal subgroup.

The large-prime restriction to coded groups is harmless for orbit cancellation. On all $\ell$-subgroups define
$$
\operatorname{cl}(S)=(H\cap k[S]^\times)_\ell .
$$
This is increasing, conjugation equivariant and extensive. It is idempotent because $k[\operatorname{cl}(S)]=k[S]$. For fixed coded $T$ it takes strict overgroups to strict overgroups, and its fixed groups are precisely the coded ones.

In fact for these large primes there is a direct proof of the entire signed flag cancellation. Let $N=N_H(T)$ and choose a Sylow $\ell$-subgroup $P$ of $H$ containing $T$. This $P$ is abelian, is contained in $N$, and is coded. Every flag starting at $T$ is $N$-conjugate to one in $P$ by Sylow conjugacy inside $N$. Two such flags in $P$ which are $N$-conjugate are already conjugate by $N\cap N_H(P)$. Indeed if $g\in N$ carries one to the other, both $gPg^{-1}$ and $P$ centralize the largest term of the second flag. They are Sylow in its centralizer inside $N$. Conjugate the former to the latter by an element of this centralizer, which fixes the entire second flag pointwise.

If $T<P$, appending or removing the final term $P$ now pairs the flag orbits with opposite signs. This works on the restricted family because $P$ is coded and the operation commutes with $N\cap N_H(P)$. If $T=P$ only the length-zero orbit remains. The weight $|J_{\mathcal F}|/|T|$ summed over one $N$-orbit is $|N|/|T|$ by orbit-stabilizer. Therefore summing over all flags and all initial groups of order $\ell^j$ gives
$$
\sum_{\mathcal F}(-1)^b\frac{|J_{\mathcal F}|}{|T_0|}
=[j=r]\frac{|H|}{\ell^r}.
$$
Including the comparison decoration gives $[j=r]|H||X|/\ell^{2r}$. This direct argument for large primes uses no orbit-complex theorem. The same witness construction gives the signed sum at small primes, where the argument by fusion in an abelian Sylow need no longer apply.

## Order strata inside a large-prime normalizer

Fix any coded flag as above for $\ell>n$, $\ell\ne p$. Put
$$
T=T_0,\quad J=J_{\mathcal F},\quad A=A_b,\quad
D=H\cap A^\times,\quad d=|J/T|.
$$
Here $T\le D\le J$ and $D$ is normal in $J$ because $J$ normalizes $A$. The field equations supply $|D|$. Neither the order of $J$ nor generators of $T$ are assumed known.

**Normalizer theorem.** For each binary prime $s$ and each $j$ there is a polynomial signed count
$$
[j=v_s(d)]\,d/s^j .
$$
For small $s$ we use the subgroup-complex orbit theorem in the form used in *Exact gaps from Sylow indices and an integer correction*. For large $s$ the elementary fusion proof above suffices. These predicates may be attached to an outer flag. All their tests concern the actual normalizer of that flag.

### Projective action for $s\le n$ or $s=p$

Let $M=\operatorname{End}_A(V)$. In a field decomposition of $A$ this is a product of full endomorphism algebras over the individual fields. Its commutant over $k$ is precisely $A$, by commuting first with the field scalars and then with matrix units. Thus the conjugation action of $J$ on $M$ realizes $J/D$ faithfully on a space of dimension at most $n^2$.

There is a polynomial-time membership test for this image. For a proposed invertible map $\phi$ on $M$, solve
$$
r_0 m=\phi(m)r_0\qquad(m\text{ in a basis of }M)
$$
over $k$, subject to preserving the named vertex spaces. Require an invertible solution. The following rank-increase procedure suffices even on invalid guesses, since only successful outputs need be verified. If a genuine lift exists it identifies the two semisimple modules. The vertex projections are in $M$ and must be fixed by $\phi$. Check this. Starting with the zero solution, find an equivariant projection onto its kernel and on the target an equivariant projection onto a complement to its image, by linear equations. At each singular stage some basis solution sandwiched between these projections is nonzero. Indeed kernel and cokernel are isomorphic by cancellation of the common image summand, and one may extend an isomorphism between these pieces by zero. Add the sandwiched solution to increase rank. Reject on any failure, and verify the final equations and invertibility.

Every invertible solution belongs to $r_0 A^\times$ by the commutant identity. Check $r_0 A_i r_0^{-1}=A_i$ for every original flag member and test $H\cap r_0 A^\times\ne\varnothing$ by the field procedure. These conditions are sufficient and necessary since $A^\times$ centralizes every $A_i$. The membership test never selects a lift from a large field coset.

Apply the small-prime canonical subgroup and normalizer predicates to $J/D$ with this membership test. For the precise cancellation, fix an initial $s$-subgroup $U$ and use strict flags above $U$ inside its normalizer. Each orbit under $N_{J/D}(U)$ contributes the signed index $[N_{J/D}(U):U]$. If $U$ is nonsylow the normalizer property in a finite $s$-group implies $s\mid |N_{J/D}(U)/U|$. The [orbit space of the nontrivial subgroup complex](https://ems.press/content/serial-article-files/42802) of this quotient is then contractible. The action on chains preserves their ordering, so the alternating count of nonempty chain orbits is its Euler characteristic one. Including the empty continuation cancels it. If $U$ is Sylow only the empty continuation remains and summing over conjugates gives the $s$-free part of $|J/D|$. The defining prime procedure works irrespective of prime size, and otherwise $\dim M\ge n$ since an $A$-module of multiplicity $c$ over a field of degree $e$ contributes $ec^2\ge ec$ dimensions. Thus the small-prime procedures apply.

Use the stratum $j-v_s(|D|)$, treating negative indices as zero. Multiply its count by the explicit integer $|D|_{s'}/|T|$, where a subscript $s'$ denotes the factor prime to $s$. This is integral since $s\ne\ell$. The product gives the stated count for $J/T$.

### Combined field algebras for $s>n$, $s\ne p$

Do this calculation in $J$ itself. Every $s$-subgroup of $J$ centralizes $A$. Indeed conjugation permutes the primitive geometric idempotents of $A$, at most $n$ in number, and $s$ exceeds this degree. Since the idempotents span the split algebra, the action on $A$ is trivial. An $s$-subgroup $U$ is abelian as before, so $A[U]$ is commutative reduced by simultaneous diagonalization.

Use commutative reduced algebra codes $B\supseteq A$. For each such $B$ put $K_B=H\cap B^\times$. It lies in $J$ since it centralizes every $A_i$. Require
$$
B=A[U_B],\qquad U_B=(K_B)_s .
$$
Here $(K_B)_s$ denotes the unique $s$-part. This check uses the earlier power and character test, with the following small modification. In the list of embeddings of $B$ identify two positions precisely when they agree on $A$ and their power characters agree on $K_B$. The number of classes equals $\dim_k A[U_B]$. Over the closure, the split algebra of $A$ first separates the restrictions to $A$. Inside each such part the span of the $U_B$ values has dimension the number of distinct characters by independence. Multiplication by the corresponding split idempotent of $A$ separates these spans. This proves the dimension test.

All Sylow $s$-subgroups of $J$ are represented by taking $B=A[U]$ and using maximality. Inclusions are again equivalent to algebra inclusions. Within $J$, normalizing $U_B$ is equivalent to normalizing $B$ since $J$ normalizes $A$. Use the large-prime flag proof in $J$ with the new codes. For an inner flag $B_0<\cdots<B_f$ use a subspace $gB_0$ and the field feasibility check in $H$. Require its invertible reference to normalize all $B_i$ and all original $A_i$. This counts the inner joint normalizer modulo $K_{B_0}$ exactly, because $B_0^\times$ centralizes $A$ and every $B_i$.

If $s\ne\ell$, the initial inner stratum is $j$ and the extra multiplicity per orbit is
$$
\frac{|K_{B_0}|}{|U_{B_0}|\,|T|}.
$$
It is an integer since $K_{B_0}$ contains both groups of coprime orders. The resulting signed count is the $s$-free part of $|J|$ divided by $|T|$ on the correct stratum and zero elsewhere. If $s=\ell$, use inner stratum $j+v_\ell(|T|)$ and multiplicity $|K_{B_0}|/|U_{B_0}|$. Removing the $\ell$-part of $|J|$ already removes $|T|$. This proves the normalizer theorem, including $s=\ell$. At no stage does the construction divide a signed count.

### Detecting maximality and the trivial attempt

For a single initial $T$ with no larger outer flag terms, $J=N_H(T)$. Then $\ell\nmid d$ is equivalent to $T$ being Sylow in $H$, by the normalizer property applied in any Sylow subgroup containing $T$. In particular the inner $\ell$-stratum zero gives the **integer** $d$ on Sylow attempts and zero on every other attempt. It is not necessary to decide the coprimality test deterministically.

One may include an explicit trivial attempt $T=1$ for every large noncharacteristic prime, using $A=kI$, $J=H$ and $D=H\cap k^\times I$. Allow this attempt once regardless of the closure check, replacing any ordinary order-one attempt. The normalizer theorem still applies since its proof needs $A$ normalized by $J$, $D\le J$ and $T\le D$, which hold directly. The comparison decoration uses $gA$ with multiplicity $|D|$, giving exactly $|X|$. The zero-stratum test just described suppresses this attempt when $\ell\mid |H|$ and retains it with weight $|H|$ otherwise. This convention is for individual maximality attempts. The earlier closed-flag formula needs no exceptional attempt, since if the trivial group is Sylow it already passes the ordinary closure test.

## Uniform fields

For binary field presentations use the [uniform field and torus constructions](twentyfour-fields.md). The small nondefining primes satisfy $\ell\le n$, so sorted factorization and root lists at a rotation node have polynomial length. In defining characteristic the additive digits are read directly and corrections use prime-field inversion and binary powering. The large-prime tests use only the field equations, counts and pairwise equality of power characters. Uniquely certified auxiliary data in these tests preserve the multiplicity of each signed term.
