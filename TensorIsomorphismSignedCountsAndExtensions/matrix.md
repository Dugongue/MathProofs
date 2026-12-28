# Matrix cosets from tests on products of fields

## Statements

Let $k=\mathbb F_q$ have characteristic $p$. The input specifies $p$ in binary and a dense monic irreducible polynomial over its prime field. Let $G$ be a product of general linear groups on named spaces with explicitly charged total dimension $n$. Write $X\subseteq G$ for a polynomial-time recognizable set promised to be empty or a translate $gH$ of a subgroup. Neither its cardinality nor generators of the hidden subgroup are part of the input.

**Theorem 1.** If $p$ is bounded by a fixed polynomial in the input length, nonemptiness of $X$ belongs to promise $\mathrm{SPP}$. In particular this holds over every fixed finite field and over all extensions of a fixed prime field. The result allows an arbitrary membership predicate, unbounded extension degree and unrestricted composition factors. It also holds for an explicitly listed product over different finite fields when every characteristic is polynomially bounded. The hidden subgroup need not split as a product.

For arbitrary binary characteristic the same result holds with a supplied presentation and multiplicative generator of one model of each field of order $q^i$, $1\le i\le n$. Without this supplementary input the general problem belongs to promise $\mathrm{SPP}/\mathrm{poly}$. The advice in this last statement depends only on the input length.

Here $\mathrm{SPP}$ means an integer sum of signs $-1,0,1$ over polynomial-length witnesses, verified in polynomial time, equal to the answer bit. All promises can be omitted when the representation always defines an empty set or a coset. The proofs relativize to membership queries.

A second theorem works uniformly in unrestricted binary characteristic. Say a bit or the bits of a polynomial-length string are *available* when they are given by such exact signed sums. Deterministic calculations, including calculations with a unique auxiliary transcript, qualify.

**Theorem 2.** Suppose $H$ is specified also on empty instances, with $X$ either empty or $gH$. In addition to element tests for $H$ and $X$, require uniform availability of the following quantities for every commutative reduced unital $k$-algebra $A$ of vertexwise endomorphisms and $r\in G$.
$$
 |H\cap A^\times|,\qquad [H\cap r A^\times\ne\varnothing],
 \qquad [X\cap r A^\times\ne\varnothing].
 \tag{1}
$$
Then $[X\ne\varnothing]$ is available. No section tests in graded images and no equations for torus intersections are required.

The main intermediate result is that, given section tests and membership for $H$, one gets the same tests for the image of $H$ on any associated graded space of a flag it is required to preserve. No representations of $G$ on auxiliary tensors are used. This separates a statement about finite groups from the particular applications to tensor comparison.

### Signed calculations

A computation using polynomially many available bits can guess its answer transcript. For each bit guess multiply the branch by an independent witness for the bit or its complement according to the guess. Only the truthful transcript survives after summation, since the first incorrect answer gives zero. Internal witnesses are private to their factors. This works also for a signed outer computation. Use fixed polynomial lengths, canonical zero padding, and reject malformed data before using a claimed dimension. A promise need hold only on truthful prefixes. We use a bounded number of nested stages, never an unbounded iteration of this closure rule. For background see [Fenner, Fortnow and Kurtz, Section 5](https://www.cse.sc.edu/~fenner/papers/gaps.pdf).

Complete sorted factorizations of integers and finite-field polynomials may be included as unique transcripts. Check products, multiplicities, [primality](https://annals.math.princeton.edu/2004/160-2/p12) and irreducibility. For a degree-$s$ monic polynomial over a field of size $Q$ the latter test is divisibility into $X^{Q^s}-X$ and coprimality with $X^{Q^{s/r}}-X$ for primes $r\mid s$. Modular powering suffices. In a reduced commutative finite algebra, the $Q$-power fixed subspace has one ground-field coordinate per factor. Simultaneously splitting multiplication by its echelon basis separates these field factors. We always order subspaces by their reduced echelon encodings.

## 1. Sections of products of fields

### Subalgebra tests in place of character comparisons

Let $K=H\cap A^\times$. One can recover the span of $K$, or the span of its unique $a$-primary subgroup $K_a$ for any prime $a$, using only the first quantity in (1). More generally, for $A_0\subseteq A$ a given unital subalgebra one can recover $A_0[K_a]$. To do this guess a unital subalgebra $C$ between $A_0$ and $A$. Require that the $a$-parts of $|H\cap C^\times|$ and $|K|$ agree. This exactly says $K_a\le C^\times$. Require failure of this equality on every maximal proper subalgebra of $C$ containing $A_0$. These tests characterize $C=A_0[K_a]$ uniquely. For the whole group use the same test with full orders and take $A_0=kI$.

The maximal proper subalgebras have a polynomial list. For a product of fields, shrink one factor to a maximal proper subfield or identify two isomorphic factors by one of their field isomorphisms. Indeed a projection with proper image gives the first containment. With all projections surjective, the putative subalgebra is itself a product of fields and each projection factors through one of them by an isomorphism. Unless all factors are independent two projections use the same factor. This gives the second containment. The stated operations are maximal by the same description. Subfields use Frobenius fixed spaces. To obtain an isomorphism of equal-degree fields split their tensor product over $k$ and take either inclusion into one ordered field component, inverting one inclusion. All the others follow by Frobenius. An algebra basis has polynomial encoding, and guessing the unique correct answer with signed tests gives each output bit.

### An arbitrary coset inside an explicitly generated abelian group

Suppose a polynomial list generates a finite abelian group $T$ and the orders $m_i$ of the listed elements are available. The product of the cyclic coordinate groups maps onto $T$ by multiplying the prescribed powers. For any coset predicate on $T$, work on its inverse image in
$$
 D=\prod_{i=1}^s\mathbb Z/m_i.
$$
The inverse image is empty or a coset, regardless of relations among the listed elements.

For clarity, a subgroup $V\le D$ has a unique short triangular code. Consider the elements zero before coordinate $i$. Their $i$-th coordinates are generated by a unique positive divisor $d_i\mid m_i$, with $d_i=m_i$ for a zero projection. At each nonzero projection choose a row leading at $i$ with entry $d_i$, reduced at later coordinates $j$ to $[0,d_j)$. Reduction by subtracting later rows in order proves existence. The first difference of two possible rows proves uniqueness. Sift by clearing the coordinates in order, requiring divisibility and zero remainder. Verify that each row multiplied by $m_i/d_i$ sifts into the later rows. By descending induction this gives the claimed subgroup and order $\prod_i m_i/d_i$. A coset has exactly one representative reduced at all coordinates. These operations cost polynomial time in the total bit length.

For a nonempty inverse image $Y=yV$, guess $y\in Y$ and a strict chain
$$
 V_0<\cdots<V_j\le V .
$$
Require $y$ reduced modulo $V_0$ and check each row $w$ by $y+w\in Y$. Verify strict containment by sifting and orders. Give the chain sign $(-1)^j$. At fixed $y,V_0<V$, appending or deleting $V$ cancels the sum. Precisely one reduced $y$ survives, with singleton chain $V_0=V$. The empty case has no witnesses. Filtering by a bit of $y$ or the code of $V_0$ thus gives that bit of the survivor, and in particular produces an actual point in the original coset. Chain length is bounded by one plus the bit length of $|D|$. For a subgroup predicate on $T$ its order is $|V||T|/|D|$, using explicit orders if $|T|$ is known. This calculation uses no inverse of the coordinate map.

### Supplying the coordinates

For a field $E$ of degree $s$ over $\mathbb F_p$, take a field generator $\alpha$ over $\mathbb F_p$. One deterministic choice uses, for every maximal prime-power divisor of $s$, an element of that degree and adds these elements. Choose it in the corresponding subfield outside the unique maximal proper subfield by linear algebra. If a Frobenius power fixes the sum, its difference on each summand is in the intersection of its field with the compositum of the other fields, hence in $\mathbb F_p$. A nonzero difference there requires the order of that automorphism on the summand field to be divisible by $p$, possible for at most one summand. The differences sum to zero so all vanish. This proves generation. For $s=1$ use the ground field itself.

Take the least positive $d$ with $p^d>s^2$. If $d\ge s$, list all nonzero elements of $E$, since $p^s\le p^d\le p s^2$. Otherwise list all nonzero values at $\alpha$ of monic degree-$d$ polynomials over $\mathbb F_p$. They generate $E^\times$ by [Lu, Wan, Wang and Zhang, Lemma 7 and Theorem 8](https://arxiv.org/pdf/1303.3449#page=5). Indeed their smaller set of primary polynomials already suffices under $s<p^{d/2}+1$. This is the only input of a character-sum estimate. The cost is polynomial in $p,s$, so is polynomial in the specified input size when $p$ is polynomially bounded. Orders follow by powers using a certified factorization of $|E^\times|$. For $A$ a product of fields use each list in its own component with ones elsewhere. Apply the preceding signed calculation to any translate test on $A^\times$.

In arbitrary characteristic a supplied generator in a model of the same field degree over $k$ transfers by the ordered isomorphism described above. Each factor degree over $k$ is at most $n$ by faithfulness on the sum of the named spaces. For the advice version, consider all based fields of relevant absolute degrees with binary multiplication tables of at most $P(N)$ bits, where $N$ is input length and $P$ is a common polynomial bound. Use uniformly sampled binary strings, taking the prefix of length $\lceil\log_2 |E|\rceil$ for a particular field, decoding in its prime-field basis and skipping out-of-range strings and zero. For every prime dividing $|E^\times|$, the chance to hit an element outside the corresponding maximal subgroup is at least $1/8$. There are at most $2^{P(N)+1}$ descriptions and at most $P(N)$ such primes per description after enlarging $P$. The union bound gives a single polynomial-length list of polynomial-length strings generating every such field's unit group. Fix it as advice. This argument provides no uniform method of choosing that list for unbounded $p$.


## 2. Passing to a graded image

Fix a flag on each vertex, a splitting, the group $B$ preserving the flags, and its projection $\pi$ to the graded product of general linear groups. Write $U=1+J$ for its block unitriangular kernel, $J$ the strictly flag-raising algebra. Set
$$
 K=H\cap U,\qquad Q=\pi(H\cap B).
$$
We prove that membership and the order and translate tests of (1) for $H$ give membership and the corresponding subgroup tests for $Q$. This also works for the zero-length filtration with $U=1$.

### Unitriangular calculations

Order strict upper matrix entries by increasing distance from the diagonal, omit forbidden entries and refine them into prime-field coordinates. Each digit is additive on elements with all earlier digits zero. A cross term in multiplication uses smaller distances. A subgroup has a unique pivot list with one row per occupied leading position, leading digit one and later pivot digits zero. To obtain this description normalize leading digits by powers, then clear later pivots by right multiplication. The first difference between two reduced rows would give a subgroup element at a missing pivot. Membership is checked by clearing leading digits by left division and requiring identity remainder. Check $p$-th powers of rows and commutators with later rows by sifting into the later list. By descending induction the later products then form a group normalized by the current row and the current row increases the order by exactly $p$. The same clearing gives one reduced member per right coset. With supplied generators insert missing pivots from nonzero sift remainders and close under the power and commutator checks. Every insertion increases the pivot count. Powers throughout use binary exponents.

Obtain the canonical code of $K$ by signed summation over chains of subgroups inside $K$ with sign by length, testing the pivots by membership. Filter on the first term's code. Appending or deleting $K$ proves that every bit is available. Membership of $a$ in $Q$ follows by testing $H\cap \widehat a U$, where hats indicate block diagonal lifts. Guess $h$ in the intersection and require $\widehat a^{-1}h$ to be reduced in its right $K$-coset. There is one surviving representative exactly when a lift exists.

We need one further elementary operation. For supplied subgroups $K,C$ of $U$, canonically reduce $u$ modulo $K u C$. Act by $(k,c):u\mapsto kuc^{-1}$. At a current matrix fix the group preserving its earlier digits. Its displacement on the next digit is additive because left and right unitriangular multiplication preserves the first nonzero digit of a difference. If this homomorphism is nonzero, any nonzero generator image allows one to set the digit to zero. Otherwise retain its forced value. Continue with the kernel. To obtain the kernel in an ordered pivot list use the last row with nonzero image, clear earlier images by right multiplication by powers of that row and delete it. Distinct surviving leading positions give distinct products, and their number equals the kernel order. The resulting list suffices at the next step. Since the acting group preserves the filtration on differences, the prefix stabilizer acts transitively on the orbit elements with the chosen prefix. This proves by induction that the result is the unique lexicographic minimum, even for a large binary prime. The argument applies to the product of two unitriangular groups by using separate blocks.

### A family with a unique maximum

Fix a graded unital commutative reduced algebra $A$ and identify $T=A^\times$ with its block diagonal lift. Write $S=Q\cap T$. For $u\in U$ define
$$
 S_u=\{t\in T:utu^{-1}\in H\},\qquad C_u=C_U(S_u).
$$
We can determine $|S_u|$ and $k[S_u]$ by Section 1 on the conjugate algebra $uAu^{-1}$ and conjugating back. The centralizer $C_u$ is one plus the space of elements of $J$ commuting with that span. For generators refine the intersections with the powers of $J$ into prime-field steps and use one plus each basis lift. Each step modulo deeper terms is additive, so successive cancellation proves generation.

The two crucial properties are
$$
 \text{some }S_u=S,\qquad
 S_u\le S_v\quad\Longleftrightarrow\quad v\in K u C_u .
 \tag{2}
$$
For the first, take a complement to $K$ in the inverse image of $S$ inside $H\cap B$. More precisely $K$ is a normal Sylow $p$-subgroup there and $S$ has order prime to $p$. The complement is conjugate by $U$ to $S$ in $U\rtimes S$. For the second, the two lifts of $S_u$ given by $u,v$ are complements to $K$ in its inverse image whenever $S_u\le S_v$. They are conjugate by $K$. Since conjugation by $K$ does not change their projections and each lift projects bijectively, the conjugacy is pointwise over $S_u$. Hence $v=kuc$ for some $k\in K,c\in C_u$. The converse is direct.

Here is a proof of the complement facts used in (2). For a finite group with normal $p$-subgroup $P$ and quotient $D$ of order prime to $p$, induct on $|P|$. For $P\ne1$ choose the characteristic elementary abelian subgroup $E$ of elements of order dividing $p$ in the center of $P$. First split modulo $E$ and pass to the inverse image of the complement. For an extension of $D$ by $E$ choose a section with additive factor set $f(g,h)$. The section induces the $D$-action on $E$. The associative law gives
$$
 f(g,h)+f(gh,t)=g f(h,t)+f(g,ht).
$$
Averaging in $t$ gives $f(g,h)=b(g)+g b(h)-b(gh)$ with $b(g)$ the average of $f(g,t)$. Subtracting $b$ from the section splits the extension. For conjugacy, first align the two complements modulo $E$ by induction. Within their common inverse image the difference of the two sections is a crossed homomorphism $d(gh)=d(g)+g d(h)$. Averaging gives $d(g)=w-gw$, so conjugation by an element of $E$ aligns them.

Retain exactly the $u$ equal to the canonical minimum of $K u C_u$. Equality of $S_u,S_v$ gives the same centralizer and the same double orbit. Consequently there is at most one retained $u$ per subgroup. One must not assume that every smaller $S_u$ has a retained representative, since reducing $u$ may enlarge the subgroup. But if $S_u=S$, (2) forces every member of its double orbit to give $S$ as well. Hence the retained family ordered by (2) has a unique maximum, with a unique code $u_*$. Strict inclusion is decided by (2) and the orders. In particular testing inclusion does not require generators of $S_u$.

Sum over nonempty strict chains of retained codes with sign by number of strict inclusions. Appending or deleting the maximum cancels all chains except its singleton. Filtering on a bit of the first code gives that bit of $u_*$. This provides $|Q\cap T|=|S_{u_*}|$ and its span, with polynomial branch size because a strict inclusion at least doubles the subgroup order.

### Translates

Put $T_* = u_* T u_*^{-1}$. To decide $Q\cap aT\ne\varnothing$, guess $r\in B$ with $\pi r=a$ and test $H\cap rT_*\ne\varnothing$ by (1). These $r$, if present, constitute precisely one **left** $K$-orbit. Indeed if $h\in H\cap B$ has $\pi h=a t$, take $r=h u_* t^{-1}u_*^{-1}$. Conversely any valid $r$ gives such an $h$. If $h,h'$ work, the ratio $(\pi h)^{-1}\pi h'$ belongs to $S$ and has its lift in $H\cap T_*$. Therefore $h'=k h c$ with $k\in K,c\in H\cap T_*$. Removing their unique right factors to project to $a$ gives $r'=k r$. Require $r\widehat a^{-1}$ to be reduced for left multiplication by $K$. The single surviving representative gives the exact answer bit.

This proof uses only the original subgroup tests, the order tests in (1) and a bounded nesting of signed filters. In particular it handles an arbitrary unipotent extension without imposing equations on its successive action on the comparison data.


## 3. From sections to prime-index counts

We include the counting argument to specify the exact resources required. Write $\nu_a$ for the valuation at a prime $a$.

### Small and defining prime groups

For $a=p$, a generated $a$-group has an intrinsic filtration by taking the common fixed space and repeating on the quotient at every vertex. Each nonzero quotient has a nonzero fixed point by orbit counting. Use deterministic echelon bases and complements. Verify a proposed subgroup by the unitriangular pivot code in these bases, then recompute the bases. To reduce $g$ on the right by the full ambient unitriangular group, process the adapted input columns in order. Subtract earlier columns to clear the first independent rows of the previous column space. This chooses the unique reduced matrix $r$ in that orbit. Clear the subgroup pivots in $r^{-1}g$ by right multiplication. This selects exactly one member per right subgroup orbit.

For $a\ne p$ of polynomial size the following construction gives the same operations. Let $s$ be the dimension being used and $c=\max_{1\le i\le s}\nu_a(q^i-1)$. If $c=0$ only the trivial subgroup occurs. Otherwise adjoin a root of the first certified irreducible factor of $1+X+\cdots+X^{a-1}$, then successively of $X^a-\zeta$ for the preceding root $\zeta$ up to order $a^c$. Use residue-class coordinates and ordered bases. The new root generates the preceding ones by powers. Hence the total degree is at most $s$, since $a^c\mid q^i-1$ for some $i\le s$. This field $L$ splits all individual group operators and supplies a generator of the scalar group of order $a^c$.

On each vertex split the span algebra of the proposed group into its absolute isotypic spaces over $L$. Indeed over the closure the image is a product of matrix algebras by semisimplicity. Traces on individual simple modules distinguish the types, by evaluation on a matrix unit in one factor. Since all group eigenvalues lie in $L$, these traces lie there and Frobenius fixes each central projector. Split the center by Section 1's field operations.

On an isotypic parent with stabilizer $J$ and simple dimension greater than one, a central element of order $a$ in its nontrivial projective image lifts to a nonscalar operator spanning a conjugation eigenline with eigenvalues of conjugation in the $a$-th roots. Compute all such lines in the **span algebra** of the parent action by successive intersections with the possible eigenspaces for each generator. The simultaneous spaces at every stage sum directly. At completion each nonzero space is a line by the intertwining lemma for the simple module and its character twist, since the span acts identically on the multiplicity copies. Select the first normalized nonscalar line whose operator splits over $L$. Such a line exists by the lift. The $a$-th power is scalar, and the nontrivial conjugation character permutes its $a$ eigenspaces transitively by cyclic rotations. The stabilizer of a child acts isotypically with simple dimension divided by $a$. A proper nonzero invariant subspace on one simple eigenspace would give a proper submodule by summing its translates.

At each transitive level choose its first parent by echelon encoding. Order its children cyclically by multiplication of eigenvalues by the designated primitive $a$-th root, transport to every parent and normalize by the least rotation. Transport ambiguities act by rotations. At scalar leaves transport one echelon basis from the first leaf, dividing the whole transported basis by the $a$-primary part of its first nonzero entry. This part is obtained by the Chinese remainder exponent on $L^\times$. Transport ambiguity at a leaf is scalar of $a$-power order, so these choices are intrinsic.

The verified subgroup lies in the group of independent node rotations and leaf scalars of order dividing $a^c$. Read rotations parent before child, then leaf scalar digits from low to high. On the kernel of earlier digits each next digit is additive. For a scalar with $i$ lower digits zero raise to $a^{c-i-1}$ and compare the $a$ possible values. Lifts of digits use the specified rotations and scalar powers. The pivot procedure of Section 2 thus applies. Verify the proposed full regular trees, bases, ambient forms, rationality of subgroup rows, powers and commutators and recompute the intrinsic data from the rows. Parent stabilizers use orbit traversal on at most $s$ spaces, taking generator-edge differences of chosen transporters, which generate by telescoping. Compress these lists by the verified ambient pivots. Reject overflow. All computations have polynomial bounds.

To reduce a comparison on the right by this overgroup, express its source columns in the leaf bases. Normalize each leaf tuple by the primary part of its first nonzero coordinate. Minimize under rotations from the bottom up by minimizing children and taking the least cyclic rotation of their lists. This yields an actual matrix $r$ in the overgroup orbit. Clearing the subgroup pivots of $r^{-1}g$ as before selects a rational representative, because it differs from $g$ by a rational subgroup element. All subgroup inclusion and normalization tests use generators and sifting. In each case the digit rule follows by deleting the common prefix on the left, then using additivity in the remaining kernel. No global normality of all levels is needed.

### Large primes and reduced algebras

When $a>n$, $a\ne p$, every $a$-subgroup is abelian. The preceding projective central element argument over the closure forces a nonlinear simple dimension to be at least $a$. For a tested subgroup $D$ of the ambient group use the unique algebra code
$$
 C=k[T],\qquad T=(D\cap C^\times)_a .
$$
Guess a commutative reduced algebra in echelon form. Section 1 verifies the span and order from section sizes. Every Sylow group occurs by using its span and maximality. Inclusion of these groups is equivalent to inclusion of algebras, by taking primary parts in the reverse direction. Inside $D$ normalizing the algebra is equivalent to normalizing its coded subgroup.

For a flag of such groups beginning at $T$ write $J_F$ for the intersection of their normalizers in $D$. The group $K_C=D\cap C^\times$ centralizes all the flag algebras. Count $J_F/K_C$ by guessing the subspace $gC$ in echelon form. Construct an invertible reference $r$ by summing over primitive idempotents $e$ of $C$ the first nonzero basis product $u e$ of the proposed subspace. For a genuine $gC$, $g^{-1}r$ is a unit in every component. Check invertibility, equality of the space to $rC$, normalization of all flag algebras by $r$ and feasibility in $D\cap rC^\times$. Two successful elements of $D$ give the same space exactly when they differ on the right by $K_C$. Multiply by the explicit $|K_C|/|T|$. The identical argument with $X$ in place of $D=H$, omitting normalization, counts right $T$-orbits of comparisons. All multipliers are binary integers applied by tags.

### Matching

For an $a$-subgroup $T\le D$ use flags $F=(T=T_0<\cdots<T_b)$ with all terms normal in the last. Give a flag weight $(-1)^b[J_F:T]$. Its conjugacy orbit under $N_D(T)$ has unsigned total $[N_D(T):T]$. Use [Steinberg’s matching, Proposition 3.1](https://arxiv.org/pdf/2303.07882#page=4). If the last group is not Sylow in $J_F$, append a Sylow group of $J_F$ containing it. This is well-defined on orbits by Sylow conjugacy. If the last group is Sylow in $J_F$ and $b>0$, remove it. It must still be Sylow in the preceding joint normalizer, since any larger $a$-group there containing it gives a strictly larger normalizer of it in $J_F$. Deletion therefore inverts appending. In the restricted abelian family an ambient Sylow group containing the final term centralizes all terms. Thus all Sylow groups of $J_F$ are ambient Sylow and coded. Only the singleton with $T$ Sylow survives by the same normalizer argument. Summing over coded $T$ of order $a^j$ gives the signed sum
$$
 A_{a,j}(D)=[j=\nu_a(|D|)]\,|D|/a^j .
 \tag{3}
$$
For $D=H$ an additional independent decoration by a right $T$-orbit on $X$ gives the square of this answer on positive instances and zero otherwise.

## 4. One further use inside a normalizer

For a large prime $\ell>\max(n,2)$ and a coded $P\le H$ of $\ell$-power order, we need (3) for $N_H(P)/P$ or rejection certifying that $P$ is not Sylow. When $\ell=p$, use the intrinsic fixed-space flag of $P$ with kernel $U$. Reject unless $K=H\cap U=P$, using Section 2. This is necessary because $U$ is a $p$-group containing $P$. On equality $H\cap B=N_H(P)$ since it normalizes the kernel, and the normalizer preserves the intrinsic flag. Use (3) on $Q$ by Section 2.

Otherwise set $N=N_H(P)$, $A=k[P]$, $D=H\cap A^\times$. Then $P\le D\trianglelefteq N$. For an inner prime $a=p$ or $a\le n$, conjugation on $M=\operatorname{End}_A(V)$ realizes $N/D$. Indeed the commutant of $M$ is $A$ by the product of field matrix algebras. Its dimension satisfies $n\le\dim_k M\le n^2$, by summing field degrees times squared multiplicities.

For membership of a candidate $\phi\in\mathrm{GL}(M)$ check that it fixes vertex projections and solve $rm=\phi(m)r$ on a basis of $M$. Seek an invertible solution by rank increases. If a lift exists the two semisimple modules are isomorphic. The kernel and cokernel of a partial intertwiner are then isomorphic by cancellation. Solve for equivariant projections to the kernel and a complement of the image. Sandwich a basis solution between them giving a nonzero map, possible by extending a kernel-to-complement isomorphism by zero. Adding it raises the rank. Reject failures and verify the final equations. All invertible solutions form $rA^\times$. Require normalization of $A$ and feasibility in $H\cap rA^\times$. This proves the image test. Use (3) in $N/D$ at index $j-\nu_a(|D|)$ with negative indices zero, multiplying by $|D|_{a'}/|P|$, where the subscript denotes the prime-free part. This is integral because $a\ne\ell$.

For $a>n$ outside the characteristic work in $N$ itself. Each $a$-group in $N$ centralizes $A$ by its permutation on the at most $n$ geometric primitive idempotents. Use the joint codes $C=A[T]$, $T=(H\cap C^\times)_a$ with $C$ commutative reduced. The span test in Section 1 applies and $H\cap C^\times\le N$. All Sylow groups of $N$ occur since the commuting semisimple operators diagonalize simultaneously. Inside $N$ group and algebra normalizers agree for these codes because $N$ normalizes $A$. Require also normalization of $A$ on each reference for the joint normalizer decoration. For $a\ne\ell$ divide the explicit multiplicity $|H\cap C^\times|/|T|$ by $|P|$, allowed because the intersection contains both commuting subgroups of coprime orders. For $a=\ell$ use index $j+\nu_\ell(|P|)$ with the ordinary multiplier. This gives precisely (3) for $N/P$. No further normalizer-order query occurs.


## 5. Removing the known multiplicities

Let $L$ be the bit length of $|G|$ from the general linear order formula. Let $\Pi$ be its prime divisors with $2$ added, $t=|\Pi|$, and $\Lambda$ the primes in $\Pi$ larger than $\max(n,2)$. Assume $n>0$ since the trivial case is immediate. On a positive input write $h=|H|$, $r_a=\nu_a(h)$ and $u_a=h/a^{r_a}$.

For $a\in\Pi\setminus\Lambda$ take the twice-decorated sum in Section 3 with label $j$. Call it $F_a(j)$. For $\ell\in\Lambda$ take labels $(j,v)$ where $v\mid|G|$ and $\ell\nmid v$. Sum over coded candidates $P$ of order $\ell^j$ with one comparison-orbit decoration and multiply per candidate by
$$
 \prod_{a\in\Pi}a^{\nu_a(v)}
       A_{a,\nu_a(v)}(N_H(P)/P).
$$
Use zero on rejection. By (3) the product is zero unless the quotient order is exactly $v$, and on a match equals $v^t$. Since $v$ is prime to $\ell$ this forces $P$ to be Sylow. Denote the result by $F_\ell(j,v)$.

All local sums vanish on negative instances. On positive instances each small prime has a unique surviving label $r_a$ of weight $u_a^2$. For a large prime put $v_*=[N_H(P):P]$ for a Sylow $P$ and $s=[H:N_H(P)]$. The only surviving label is $(r_\ell,v_*)$ of weight
$$
 s u_\ell v_*^t=u_\ell^2 v_*^{t-1}\equiv v_*^{t+1}\pmod\ell,
$$
since $u_\ell=s v_*$ and $s\equiv1\bmod\ell$. This includes $P=1$ when $\ell\nmid h$.

A joint label $\lambda$ uses one label per prime, $0\le j_a\le\nu_a(|G|)$. Put $d=\prod a^{j_a}$ and $z_a=d/a^{j_a}$, and require $v_\ell\mid z_\ell$. The product $S_\lambda$ of the corresponding signed sums is supported on the true positive label, where its value is
$$
 m_\lambda=\prod_a z_a^2\prod_{\ell\in\Lambda}v_\ell^{t-1}
           =(d^2\prod_{\ell\in\Lambda} v_\ell)^{t-1}.
$$
Every $m_\lambda$ divides $M=\prod_{a\in\Pi}a^c$ for $c=L(1+(2+|\Lambda|)(t-1))$.

For small primes use the gaps $Z_a=(\sum_j F_a(j))^{a-1}$. For large primes use $Z_\ell=\sum_{j,v}\beta_\ell(v) F_\ell(j,v)$ where $\beta_\ell(v)$ is the least positive inverse of $v^{t+1}$ modulo $\ell$. These vanish on negative inputs and equal one modulo their respective primes on positive inputs. With $e_a$ the Chinese remainder idempotent for $a^c$ in $M$, take
$$
 B=\sum_a e_a(1-(1-Z_a)^c).
$$
Then $B\equiv1\bmod M$ on positive inputs. On a label compute $B_\lambda$ by substituting $z_a^{2(a-1)}$ and $\beta_\ell(v_\ell)z_\ell^2v_\ell^{t-1}$ respectively. The true label predicts the whole integer $B$. Therefore
$$
 B+\sum_\lambda S_\lambda
 \begin{cases}
 (1-B_\lambda)/m_\lambda & m_\lambda\mid 1-B_\lambda,\\
 0&\text{otherwise}
 \end{cases}
$$
is the required zero-one gap. The verifier divides only known numbers on the guessed label. Each summation guesses one index, and each product uses independent polynomially many witnesses. Chain lengths are bounded by the bit lengths of explicit ambient orders. The factors $c,t$ and the exponents on gaps for small primes are polynomial. Even the explicit label predictions have polynomial bit length since $\log_2 M\le c(L+1)$. Section 2 uses a fixed number of nested signed operations for finding $K$, testing candidates, selecting the maximum and testing a translate. None calls this final construction. This proves Theorem 2.

To finish Theorem 1 one must handle the absence of a supplied $H$. In **each** local sum guess first its comparison decoration. For small primes or the defining prime this supplies an actual $x\in X$. For a large nondefining prime guess the algebra $C$ and comparison subspace and verify feasibility using Section 1 in the reference translate $rC^\times$. Its signed abelian selector also supplies an actual $x\in X$ by its unique surviving coordinate label. In either case test $h'\in H$ by $xh'\in X$. Complete all subgroup checks, including the exact span and the orbit multiplier. For a fixed legitimate comparison decoration the answer is independent of the chosen point since $x^{-1}X=H$. An empty intersection gives no contribution, and even a malformed trial is bounded by the stated polynomial cutoffs. Thus the hidden group need never be supplied. All section tests now follow directly from Section 1. This completes the proof.

## 6. Mixed fields and closure under extensions

For the mixed-field assertion write the ambient group as $\prod_i G_i$, each factor acting on its own space over $k_i$. Increase the cutoff between small and large primes to the maximum of $2$, the total dimension and all characteristics. This is still polynomial. The extra small primes in Section 5 use polynomially many factors. The large defining-prime case no longer occurs.

For a small prime $a$, project a proposed subgroup onto each factor by projecting its generators. Use the defining or rotation construction there according to the characteristic. In verification guess all these intrinsic structures first and verify **one** pivot list in the product of their ambient groups, concatenating the digit orders. Recompute the intrinsic structures from the projections of that list. A projection may be trivial. The first-difference rule is unaffected by concatenation. Reduce a right coset first in every ambient factor and then by the joint pivots. This accounts for all relations between the projections.

For a large prime use the tuple of algebras $C_i=k_i[\operatorname{pr}_i T]$. Put
$$
 K=H\cap\prod_i C_i^\times,\qquad T=K_a .
$$
The coordinates of Section 1 for the entire product give the order and translate tests in one signed calculation. To verify the span at $i$, shrink only that algebra to each of its maximal proper subalgebras and compare primary orders of the **joint** intersections. All Sylow subgroups still occur by maximality. Inclusion of algebra tuples and inclusion of coded subgroups are equivalent, and the normalizer identity follows by taking the primary subgroup of the joint intersection. Tuples of subspaces $g_i C_i$ now encode right $K$-orbits because equality forces the ratio to lie both in the ambient unit product and in $H$. Test feasibility jointly and use the single multiplier $|K|/|T|$.

Inside a large-prime normalizer, the action on the product of the endomorphism spaces over their respective fields has kernel the joint intersection $D$. Use separate intertwining equations followed by a single joint translate test. Small-prime codes work on the resulting product as above. At a large inner prime each projection centralizes the relevant algebra by the geometric idempotent argument. Use the tuple of joint algebras with the specified outer subalgebras, checking maximal subalgebras containing those outer subalgebras one component at a time. The two index shifts and explicit multiplicities in Section 4 are identities of abstract group orders, so they apply verbatim to these joint groups. Thus no iterated oracle composition in the number of fields is needed.

One can also use a bounded number of successive extensions. Suppose an efficiently encoded group $E$ admits an efficiently evaluated surjection onto $D$ with kernel $K$, a polynomial-time section $s$ as a map of sets, and efficient kernel coordinates. Suppose arbitrary coset nonemptiness for both $D$ and $K$ has signed predicates relative to the respective element tests. For a tested coset $Y$ in $E$ the projected membership bit at $d$ is the nonemptiness bit of $\{k\in K:s(d)k\in Y\}$. This set is empty or a coset in $K$. Since the projection of $Y$ is empty or a coset in $D$, signed transcript substitution proves the result for $E$. This argument handles a fixed number of extension layers, with no assertion of a polynomial bound for arbitrary iteration.

For example, arbitrary recognizable cosets in a product of $\mathrm{GL}_{d_i}(\mathbb Z/m_i)$ have the same uniform bound when the moduli are binary and all their prime divisors are polynomially bounded. Factor by the unique transcript rule and use the Chinese remainder isomorphism. After reducing every prime-power component modulo its prime, the image is a product covered by the mixed-field result, with a section by entrywise lifting. Group the kernel factors by prime. At a prime $p$ the filtration $1+p^j M_d(\mathbb Z/p^e)$, $1\le j\le e$, has additive successive matrix quotients and refines by entries into the digit groups of Section 2. Thus one can use the pivot and chain argument on each primary kernel product. For the whole kernel, every subgroup is the direct product of its primary intersections by taking powers with Chinese remainder exponents. Its canonical code and coset representative are consequently just tuples of those for the primary kernels. The single signed chain argument on subgroups of the entire kernel gives the required kernel predicate without nesting once per prime. This is one application of the extension argument.

## Scope

Theorem 1 applies to any polynomially evaluated action of a product of these matrix groups on explicitly represented data, and to intersections of any polynomial list of translated subgroups with element tests. It applies as well if the group is embedded in the ambient linear group with an efficient membership test and efficient evaluation on its members, by rejecting outside the embedded group. For instance, units of a finite-dimensional unital algebra given by its multiplication table act faithfully by left multiplication. Evaluation at the identity recovers the proposed unit, and one checks its multiplication matrix directly. No polynomial-dimensional representation on the data and no construction of generators for the hidden group are needed.

Theorem 2 covers explicit dense tensor systems over arbitrary binary fields. Pull the target back by the translate. Split vertex modules into field copies and use trace duality on dual slots. Split their tensor products over $k$ into fields. On each component a unit acts by a monomial in the embedded variables, giving a zero-pattern test or an equation between units. The product of slot degrees is at most the size of the array, and the sum of component dimensions equals its size. Determinants are products of field norms, thus powers landing in the ground field.

Here are the scalar-counting details for this application. For each prime power maximal for its prime among divisors of the field degrees over $k$, take that degree's subfield in the first available multiple degree, with lower powers nested by Frobenius fixed spaces. Tensor the coprime degree factors to model every needed degree with compatible inclusions. Identify presented fields with these models by splitting equal-degree tensor products, retaining each embedding's Frobenius offset as a power. For norms undo the offset of the inclusion from the smaller field. For one prime dividing unit orders, take the largest occurring primary order $M$, in a field of degree $f$. The primary part of a unit of degree $e$ lies in the degree-$\gcd(e,f)$ intersection since its order divides $\gcd(q^e-1,q^f-1)$. Transport via the specified inclusions to degree $f$ by linear algebra. A variable of primary group size $m$ is represented by $y^{M/m}$ for $y$ in the order-$M$ group. This is onto with multiplicity $M/m$.

Reduce the exponent matrix modulo $M$ by invertible row and column operations. A nonzero entry of least valuation in the current rectangle divides every other entry, so it can clear its column and row. Apply the row operations multiplicatively to right sides. An equation of exponent $c$ with right side $b$ gives $\gcd(c,M)$ choices if $b^{M/\gcd(c,M)}=1$ and zero otherwise. Check zero rows and count free variables. Divide by the explicit substitution multiplicities and multiply over primes. All primary projections use Chinese remainder powers and the integer factors have polynomial bit lengths. This supplies (1) even with determinant-product conditions, including for the special-linear action. Section 2 obviates reconstructing such equations after passage to the graded image.

The group-defined language setting goes back to [Arvind and Vinodchandran](https://doi.org/10.1016/S0304-3975(98)00218-7). Related exact results for [permutation-group subgroup finding](https://doi.org/10.1016/j.ic.2006.02.002) depend on an explicit permutation degree. The proof above uses signed selection inside products of fields and unitriangular groups to work in matrix dimensions. The uniform arbitrary-membership statement in Theorem 1 still has a characteristic bound. The advice argument supplies no unconditional uniform generator list in unrestricted binary characteristic, and the exact decision sum does not supply a general deterministic search algorithm.
