# Powers of two from permutation actions and commuting Sylow subgroups

## 1. Statements

Consider the dense tensor comparison model over an explicitly presented finite field $k$ of characteristic $p$. Several tensors can use the same based vertices, with ordinary or dual positions and simultaneous determinant-product equations. A named pairing on a vertex is another tensor. Thus the results apply to ordinary TI, special-linear TI and special orthogonal TI over $\mathbb F_3$, in particular to a multiplication tensor with a supplied first-mode metric. The stabilizer $H$ is the group on the source **after imposing the homogeneous constraints**, including any requested determinant characters. The comparison set $X$ is empty or $gH$.

Write $\mathcal M$ for the following verifier property. A polynomial-time witness predicate with polynomially bounded nonnegative integer scores has no witnesses on negative inputs and a unique highest-scoring witness on positive inputs. In $\mathsf{EP}$ one requires zero accepting paths on negatives and a power of two on positives. In the statements below the structural condition is required only on positive instances. This gives a promise result unless the input family guarantees the condition. No stabilizer generators, subgroup orders, permutation actions or flags are supplied.

**Theorem 1.** Put $G=H/O_p(H)$ where $O_p$ denotes the largest normal $p$-subgroup. Suppose $G$ has an abelian normal subgroup $D_*$ that contains every abelian normal subgroup of $G$, and
$$
                        [C_G(D_*):D_*]\le B
$$
for a fixed polynomial $B$ in the input length. Then comparison satisfies $\mathcal M$, hence belongs to $\mathsf{EP}$ on this family. The optimal witness also gives $|H|$. There is no bound on $[G:C_G(D_*)]$.

For instance a self-centralizing abelian normal subgroup with quotient having no nontrivial abelian normal subgroup has the required property. This permits $C_2^m\rtimes S_m$ for unbounded $m\ge5$ in odd characteristic, with the natural permutation action. Here every abelian normal subgroup projects trivially, the permutations act faithfully, and any normal $p$-subgroup is trivial since it must commute with the base. The index of the abelian normal subgroup is $m!$. More generally if $G$ has no nontrivial normal $p$-subgroup, the condition captures large permutation actions on the characters of a distinguished abelian normal subgroup, allowing a polynomial residual centralizer quotient.

**Theorem 2.** Suppose $H$ has a Hall subgroup $T$ of odd order, meaning $[H:T]$ is a power of two. In odd characteristic suppose that a Sylow $p$-subgroup $P$ of $T$ is normal in $T$. In characteristic two set $P=1$. If $T/P$ is nilpotent, comparison belongs to $\mathsf{EP}$ on this family. Neither the index of $T$ nor the number of Sylow subgroups is bounded. In particular this applies to any nilpotent odd Hall subgroup of $H$. No abelian hypothesis is imposed on the individual Sylow subgroups.

The first result complements the [polynomial abelian index criterion](../StabilizerOrdersSparseTensorsAndForms/algebra.md). The second extends the [abelian Hall quotient argument](../StabilizerOrdersSparseTensorsAndForms/counting.md). The main extra step there is representing one orbit under an entire product of commuting prime-power groups without ever enumerating the product or building a common splitting field.

These theorems concern **positive** counts. The unrestricted [signed comparison theorem](https://hexagonmath.org/pdf/2612.09926v1) gives a single integer gap equal to the decision bit. The [scaled positive construction](../PowerCountsAndWitnessSeparation/structure.md) gives a known multiplier times a power of two. Neither multiplier removal for all stabilizers nor a deterministic polynomial-time algorithm follows here.

## 2. Counting and representation tools

We specify the previous inputs and the cost convention. Verifier subroutines can have a uniquely verifiable transcript for each answer, including negative answers to intermediate tests. All encodings have fixed lengths, echelon bases, fixed tie orders and unique padding. Sorted complete factorizations of positive integers of polynomial bit length can be certified by product, primality and order. Thus factorization need not be a deterministic polynomial-time subroutine. Always cap candidate lists, fields and computations at the stated polynomial bounds.

* Use the [prime-power subgroup codes](../TensorIsomorphismSPPAudit/subgroups.md) for the defining prime and primes at most the sum $n$ of the vertex dimensions. Each such subgroup has a unique code with generators, membership, order and subgroup sifting in a specified ambient digit system. For a prime $\ell\ne p$ of size at most $n$, the construction associates with the coded subgroup $Q$ a decomposition into leaf spaces over an extension of degree at most $n$ for that prime. The leaves are permuted by $Q$. The kernel of this action acts by scalars on each leaf. **Every map commuting with $Q$ preserves each leaf.** Indeed the initial spaces are cut out by the center of the span algebra. Each recursive split takes eigenspaces of a member of the span algebra of the node stabilizer restricted to that node. Such a map preserves the eigenspaces by induction, including transported copies. This last observation matters even for the units of a commuting algebra.
* For a prescribed tuple of flags, let $B_F$ preserve them, $U$ be the kernel of its graded action and $\pi:B_F\to B_F/U$ the graded projection in fixed splittings. Put $G_F=\pi(H\cap B_F)$. For a prescribed target tuple of the same dimensions, write $X_F$ for the graded comparisons carrying the source tuple to the target tuple. After identifying the flags by the splittings, the [graded section calculation](../TensorIsomorphismSPPAudit/defining.md) tests membership in $G_F$ and gives exact orders of $G_F\cap A^\times$ and nonemptiness of $X_F\cap rA^\times$ or $G_F\cap rA^\times$ for a commutative reduced unital graded block algebra $A$. The two tables are changed independently and determinant targets adjusted. These are calculations on the image, with no multiplication by the number of lifts. The section calculation uses only the prescribed flags and the triangular kernel, without a Sylow requirement on the flags. The [field conventions](../TensorIsomorphismSPPAudit/fields.md) apply to all these tests. The same finite-field operations split a commutative reduced algebra into explicit fields and list their embeddings in compatible models by individual degree.
* To code one right coset of $L=G_F\cap A^\times$, use the subspace $rA$. From its echelon basis choose for each primitive field idempotent $e$ the first basis element $v_e$ with $v_e e\ne0$. Set $r_0=\sum_e v_e e$, require it invertible and require the given subspace to equal $r_0 A$. On any genuine translate this works because the component of $r^{-1}v_e$ at $e$ is nonzero. Test the desired intersection with $r_0A^\times$. Two feasible representatives have the same subspace precisely when they differ on the right by an element of $L$. There is no need to supply one such group element as extra witness data.
* Use [the optimal-row lemma](../PowerCountsAndWitnessSeparation/counting.md) for polynomially many scores with a power of two at the highest nonempty score. It gives an $\mathsf{EP}$ verifier even with arbitrary lower counts. In particular $\mathcal M$ suffices. We count **all** accepted encodings at the highest score before invoking this lemma.

The preceding constructions rely on the cited signed tensor work only for its unique codes and section algorithms. We do not assume that signed oracle calls are automatically available inside an unsigned witness predicate.

## 3. A possibly enormous permutation quotient

We use elementary polynomial-time permutation group operations, in the form used by [Arvind and Kurur](https://doi.org/10.1016/j.ic.2006.02.002) and [the unique score construction](../UniqueScoresAndIsomorphism/structure.md). On an ordered set of degree $m$ one has a canonical subgroup code of polynomial length. At each point take the stabilizer of the preceding points and record the least permutation for each possible next image. These transversals generate by the point stabilizer chain. Given any generators the canonical list and the order are computed by permutation group orbit and stabilizer operations with generator reduction. Lexicographic least choices in a coset of bijections between two ordered sets follow by choosing each next image in its stabilizer orbit. To verify a guessed code reconstruct its generated subgroup and recompute the code. The same procedure works for an ordered union of lists with separately labelled parts.

### A scored source certificate

Guess a coded $p$-subgroup $P\le H$. Form its intrinsic flags by repeatedly taking the inverse images of the full common fixed spaces on the successive quotients of each vertex. They grow until full by the orbit count for a $p$-group in characteristic $p$. Thus $P\le U$. Define $G_F$ as in Section 2.

Guess a commutative reduced unital graded block algebra $A$. Put
$$
                      L=G_F\cap A^\times,\qquad d=|L|.
$$
Compute $d$ by the section test and require $A=k[L]$. This last requirement is checked by rejecting if any maximal proper unital subalgebra has the same intersection order. A proper subalgebra lies in a maximal one, and for a product of fields the maximal ones arise by restricting a field factor to a maximal subfield or identifying two equal-degree factors through an isomorphism. Indeed decompose a subalgebra as a product of fields and compose each ambient projection with its inclusion. Each projection uses one subalgebra factor, and every such factor occurs. A proper image gives a subfield restriction, while two surjective projections using the same factor give a field identification. These tests use a polynomial list.

Use the action of $N=N_{G_F}(A)$ on the set $\Delta$ of $k$-algebra homomorphisms from $A$ to an algebraic closure, by inverse precomposition with conjugation. Keep each field factor and its conjugate embeddings in the fixed order. This action has kernel $C=C_{G_F}(A)$ since the embeddings separate elements. The degree is $\dim_k A$, at most polynomial. None of $N,C,G_F$ need be generated.

Guess a canonical permutation subgroup code $\Pi$ on $\Delta$ and a number $1\le b\le B$. For the identity and for every generator in the canonical list require a sorted list of $b$ distinct subspaces $rA$ passing the source section test of Section 2. Require also that $r_0$ normalize $A$ and give exactly the indicated permutation. This is well defined on the subspace as the units of $A$ centralize it. Thus $\Pi$ lies in the action image of $N$, and $b\le [C:L]$ by the identity list.

The certified lower bound on the order is
$$
                  W=|P|d\,b|\Pi|
               \le |H\cap U|\, |C|\, [N:C]
               \le |H\cap B_F|\le |H|.
$$
To maximize it with polynomial scores note that $|P|d|\Pi|$ divides $|H|$, using the indicated kernel, the inclusion $L\le C$, and the image subgroup. Hence if $W<|H|$, then $|H|/W\ge1+1/B$. Use the two successive scores
$$
             r=\lfloor\log_2 W\rfloor,\qquad
             \left\lfloor(2B+2) W/2^r\right\rfloor .
$$
Whenever equality in the bound is attainable, these scores distinguish it from every smaller value. After these scores maximize $\log_p|P|$, then $\lfloor\log_2 d\rfloor$. All ranges are polynomial since $|H|$ divides the explicit ambient order of polynomial bit length. Mixed radix combines the constant number of priorities.

### Equality and uniqueness

Take $P=O_p(H)$. Its flags are preserved by all of $H$, and $H\cap U$ is a normal $p$-subgroup containing $P$, hence equals $P$. Consequently $G_F\simeq G=H/O_p(H)$. This group has trivial $p$-core, so the $p$-part of $D_*$ is trivial. Take $A=k[D_*]$, commutative reduced by simultaneous diagonalization over the closure. This algebra is normalized by $G_F$, and $G_F\cap A^\times=D_*$ since the intersection is itself an abelian normal subgroup and contains $D_*$. Take $\Pi$ to be the full action and $b=[C:D_*]\le B$. For each indicated permutation the $b$ cosets exist by the fibre formula. This attains $W=|H|$.

Any equality case forces $H\le B_F$, $P=H\cap U$ and $N=G_F$. In particular $P$ is normal. The next score uniquely forces $P=O_p(H)$, since every proper subgroup of the latter has smaller order. Then $L$ is abelian and normal in $G_F$, hence is contained in $D_*$. A proper subgroup has order at most $|D_*|/2$, so the last score forces $L=D_*$. It follows that $A=k[D_*]$ is unique. Equality also requires $b=[C:L]$ and $\Pi$ the full action. The permutation code and every complete list of its indicated cosets are unique. This recovers the full source order at the optimum.

### A single comparison certificate

Take source and target certificates and combine their scores in that order. Guess the induced bijection of their embedding sets and require it to be least under right composition by the source permutation subgroup. Require a sorted list of $b$ distinct comparison subspaces $rA$ carrying the flags, using the target version of the orbit test. Require each $r_0$ to conjugate $A$ onto $A'$ with that bijection. No negative instance can pass, even at lower scores.

On a positive instance all comparisons carry the two $p$-cores and their flags to one another. They carry the largest normal abelian subgroups of the quotients to one another and therefore match the two optimal algebras. The attainable bijections are one right coset of the source permutation group. Over its least bijection there are exactly $[C:L]=b$ comparison subspaces, since the graded comparisons form a translate of $G_F$. Thus the optimal certificates extend uniquely and the known source order is $W$. This proves Theorem 1. $\square$

## 4. Canonical orbits for a product of commuting prime-power groups

This is the step that permits nonabelian nilpotent Hall quotients. Work on the graded source space $V$ of total dimension $n$. The target graded space is $V'$. Let $Y$ be a product of pairwise commuting coded $\ell$-subgroups $Q_\ell$, with distinct $\ell\le n$ different from the characteristic. Let $A$ be a commutative reduced unital graded block algebra centralizing $Y$. We prove that among the subspaces
$$
                           r y A\qquad(y\in Y)
$$
for invertible graded $r\colon V\to V'$ one can choose and test a canonical representative with the unique-transcript convention of Section 2. Neither an order bound on $Y$ nor simultaneous diagonalizability of the $Q_\ell$ is required.

### First remove the permutations

For each prime separately take the ordered leaves of its code. All other factors of $Y$ and every unit of $A$ preserve these leaf spaces by Section 2. Consequently the list of images of the leaves under $r$ depends only on $rA$, using the matrix representative rule of that section. Entries of this list are subspaces in the corresponding extension of $V'$, encoded by echelon bases. Within one prime the entries are distinct. Thus the induced permutation group of $Q_\ell$ on these leaves puts their image list into lexicographically least order by the ordinary permutation procedure, with a **unique permutation** realizing it. This is valid because the labels being moved are distinct, so no set stabilizer calculation is needed. The different primes can be handled independently.

Denote by $D_\ell$ the kernel on these leaves and put $D=\prod_\ell D_\ell$. Two orbits with the same chosen list are not yet identified, but among the subspaces in the given orbit attaining its least list all remaining choices are exactly the translates by $D$. Generators for $D_\ell$ are available by descending the point stabilizer chain on the leaves. At each stage lift orbit transports by words in the current matrices, obtain stabilizer generators by the Schreier differences, and compress the generated subgroup using the digit sifting of the original $\ell$-group code. The orbits at these steps have at most $n$ elements. No orbit of an arbitrary vector has to be listed. The kernel $D_\ell$ acts by scalars on its leaves and is abelian. Thus $D$ is abelian of order prime to $p$.

### Removing the commuting scalar kernels

The difficulty is that $r$ is known only up to right multiplication by $A^\times$, and that different primes can require different field extensions. Use the full commutant
$$
       C=\operatorname{End}_A(V),\qquad
       \Gamma_r:C\to\operatorname{End}_k(V'),\quad
       x\mapsto r x r^{-1}.
$$
This map determines $rA$ exactly. Indeed, decomposing $V$ over the field factors of $A$ gives $C$ as a product of full matrix algebras over these fields. Its commutant in $\operatorname{End}_k(V)$ is $A$ by the matrix units. Thus equality of two such maps is precisely the right $A^\times$ ambiguity. For $d\in D$ we have
$$
                \Gamma_{rd}=\Gamma_r\circ \operatorname{Ad}_d|_C
$$
because $d$ centralizes $A$.

On the explicit space $C$ form the algebra generated by all these conjugation operators, using the generators of $D$. It is commutative reduced because the operators commute and their orders are prime to $p$. Split it into field factors $E_i$ using the finite-field operations of Section 2. The degree of each factor is at most $\dim_k C\le n^2$, and all operations take place in the original linear spaces or individual fields. Fix field bases of the corresponding $C$ components. On component $i$, the action of $d$ is multiplication by some $\chi_i(d)\in E_i^\times$.

For each $i$ take the first field basis vector on that component and use the first output coordinate of $\Gamma_r$ that is nonzero as a functional on its $E_i$ line. Such a coordinate exists by injectivity, and the choice is invariant under multiplication of that line by a unit. By trace duality the functional on that line has the form $z\mapsto\operatorname{Tr}_{E_i/k}(a_i z)$ for a unique $a_i\ne0$. The tuple changes by $a_i\mapsto a_i\chi_i(d)$. Its point stabilizer is exactly the kernel of the conjugation action on $C$. Thus after choosing one canonical tuple in its orbit the full $\Gamma_r$, hence the subspace, is unique among the remaining choices.

For completeness we give the polynomial construction of the tuple. Keep generators for a residual subgroup of $D$, initially all of $D$. Handle coordinates successively. The order $m$ of the residual image in $E_i^\times$ is the least common multiple of the orders of the generator images, by cyclicity. These orders use only primes at most $n$, with polynomial bit lengths. They can be found by successively removing prime factors from a known multiple using powering tests. If $m>1$, take its first prime divisor $\ell$ and consider the homomorphism
$$
                      d\longmapsto\chi_i(d)^{m/\ell}.
$$
Its image has exactly $\ell$ elements. Choose a generator with nonidentity image. Its first $\ell$ powers represent the cosets of the kernel. Among the resulting choices of $a_i^{m/\ell}$ retain the least, changing the subspace by right translation and restricting to that kernel. To generate the kernel one takes the $\ell$th power of the selected generator and adjusts each other generator by one of those $\ell$ powers to kill its image. This works by commutativity. The residual image order at this coordinate has decreased by $\ell$. Iterate until the coordinate is fixed. At each step the set retained depends only on the orbit, since the displayed test distinguishes precisely the indicated cosets. This proves uniqueness and polynomial cost. No arbitrary simultaneous splitting field or enumeration of the product group occurs.

The test can be performed by checking that the given subspace already has the least leaf lists, then checking the scalar procedure. If $Y$ is trivial one can accept the whole initial subspace code without these steps. This proves the orbit assertion.

## 5. Odd Hall subgroups with nilpotent complement

On a positive instance choose a Sylow $p$-subgroup $P$ of $H$ when $p$ is odd and choose $P=1$ when $p=2$. In the first case its intrinsic flags give
$$
             H\cap U=P,\qquad H\cap B_F=N_H(P),\qquad
                      G_F\simeq N_H(P)/P.
$$
The first equality holds because the triangular kernel is a $p$-group containing $P$. The normalizer preserves the flags, and any flag-preserving automorphism normalizes $H\cap U$. In characteristic two use the one-step flags, so $B_F$ is unrestricted and $G_F=H$. By the promise, and Sylow conjugacy in odd characteristic, $[H:H\cap B_F]$ is a power of two and $G_F$ has a nilpotent odd Hall subgroup of order prime to $p$.

We describe the verifier without being given $P$ or a Hall subgroup. In odd characteristic guess a coded $p$-subgroup $P\le H$ with first priority $\log_p|P|$. Use the corresponding flags and section tests. In characteristic two use the prescribed trivial choice. Let $Y$ be guessed by a coded $\ell$-subgroup of $G_F$ for every odd prime $\ell\le n$ different from $p$, including trivial choices. Test membership of the generators in $G_F$ and require pairwise commutation between different primes. Guess a commutative reduced unital graded block algebra $A$ centralizing $Y$. Put
$$
             L=G_F\cap A^\times,\qquad
             D=\text{the part of } L \text{ at odd primes } \ell>n,\ \ell\ne p.
$$
Here the part denotes the product of the indicated primary subgroups of the abelian group $L$. Require $A=k[D]$ by the maximal-subalgebra test, comparing just the indicated parts of the intersection orders. A proper subalgebra gives the same part exactly when it contains $D$ because the subgroup of that order is unique in $L$. The second priority is the bit length of $|Y||D|$. This product is the order of the nilpotent odd subgroup $YD\le G_F$, since the factors commute and have coprime orders.

At an optimal first priority every nilpotent odd Hall subgroup of $G_F$ occurs this way. Its small Sylow factors give $Y$. Every remaining Sylow factor is abelian, since for $\ell>n$ in cross characteristic a nonlinear simple constituent of an $\ell$-group would have dimension at least $\ell$, as in [the large-prime argument](../TensorIsomorphismSPPAudit/subgroups.md). They commute, so the span of their product is commutative reduced. Taking its intersection with $G_F$ cannot increase the indicated part because the full Sylow orders were already included. This gives the required $A$. Conversely every smaller odd divisor has strictly shorter bit length than the odd part of $|G_F|$. Therefore the two optimal priorities select exactly the nilpotent odd Hall subgroups, each once for a given $P$, since their Sylow factors are unique and their large span is forced.

Append a target flag tuple of matching dimensions, recording each full image flag by echelon bases of its subspaces with no extra choices of bases or lifts, and a comparison subspace $rA$ with a positive graded translate test as in Section 2. Use the canonical orbit test of Section 4 under $Y$. Right multiplication by $Y$ preserves the admissible subspaces because $Y\le G_F$ and it commutes with $A$. Thus for every attainable target flag tuple the number of accepted choices is
$$
                              [G_F:YL].
$$
Indeed graded comparisons form a translate of $G_F$, and equality of orbit codes identifies exactly ratios in $YL$. At the optimal priorities $YL$ contains $YD$ and has power-of-two index.

All needed multiplicities can now be tracked without computing any unknown stabilizer order.

* The number of optimal $P$ in odd characteristic is $[H:N_H(P)]$, a power of two. In characteristic two it is one.
* For any such $P$ the nilpotent odd Hall subgroups of $G_F$ form a single conjugacy class. Match their Sylow factors successively. At a new prime both factors are Sylow subgroups in the centralizer of all previously matched factors, since they are already Sylow in $G_F$. A conjugation inside that centralizer keeps the earlier choices. The number of the Hall subgroups is their normalizer index, a power of two.
* The attainable target flags are the images of the source flags under comparisons, so there are $[H:H\cap B_F]$, a power of two. For each flag the fourth factor is the index $[G_F:YL]$ above.

Conjugate choices of $P$ induce isomorphisms on the respective graded representations. Conjugation of the Hall subgroup also transports $Y,D,A,L$. Hence each factor in this product is constant across the earlier optimal choices. The canonical bases can differ, but each orbit is counted once. Every optimal subgroup choice extends on positives. On negatives the final comparison test cannot pass even at lower scores. The power-of-two optimal-row lemma proves Theorem 2. $\square$

## 6. Limitations for tensor orientation

A count with a power of two on positives need not exhibit a comparison or its sign in polynomial time. Nor does passing to an algebra with nilpotent radical force any Hall or centralizer promise on its automorphism group. For example the algebra $k\oplus V$ with $V^2=0$ admits all of $\mathrm{GL}(V)$ acting on $V$. The two criteria above apply directly to tensor inputs carrying orthogonality as a named pairing and specialness by a determinant equation. They do not rely on recovering a positive-path count through an algebra reduction with even lift multiplicities. This distinction is useful in the [witness transfer framework](../UniversalEngineReductions/README.md). The unrestricted special orthogonal decision reductions in either direction remain open.
