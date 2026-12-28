# Recognizing projective linear socles by exact signed sums

## 1. Statements

An input group has unique element encodings, a polynomial bound on their lengths, a test recognizing exactly its elements, group operations and an ordered list generating the group. The operations may be supplied as oracles. In particular **the list generates the whole recognized domain**. If valid strings include elements outside the generated group, the surjectivity argument below requires a separate membership test for that group.

A signed bit is an integer sum of polynomial-time signs over polynomial-length strings equal to the prescribed bit on the promise. A signed distribution of mass one is such a sum with a polynomial-length output attached to each summand and integer total one. Its weights may be negative. A bit constant on its support can be recovered by filtering. The same applies to an invariant comparison of two independently sampled data sets, by multiplication of the sums. This does not assert a canonical choice of a frame.

Use the family
$$
 S=\prod_{n,q}\operatorname{PSL}_n(q)^{m_{n,q}},\qquad n\ge3,
$$
including the empty product. The rank, defining primes, extension degrees and multiplicities can all vary. Put $A=\operatorname{Aut}(S)$ and identify $S$ with the inner group. A frame for $H$ with trivial solvable radical and socle isomorphic to $S$ is an identification of its socle with $S$, extended to $H\hookrightarrow A$ by conjugation.

**Theorem 1.** There are signed bits for recognizing that a group has trivial solvable radical and socle in this family. On these groups abstract isomorphism is in promise $\mathrm{SPP}$. The following data require no supplied order, factorization, series, field or multiplicative generator.

* The sorted list of simple factor parameters, the order, and membership of a specified element in the socle are available by signed bits.
* There is a signed distribution of mass one on frames with the generator images and an explicit inverse on the image subgroup. In particular one obtains a generating list of the actual socle in each surviving frame.
* The result extends to direct products $G=R\times H$ with arbitrary solvable $R$ and such $H$. The product decomposition need not be supplied. In this case a generating list for the radical is available by signed bits.

**Theorem 2.** There is also a signed recognition test for groups
$$
 G=RD,\qquad [R,D]=1,\qquad
 R\ \text{solvable},\qquad
 D\ \text{a quotient of }\widehat S=\prod_{n,q}\operatorname{SL}_n(q)^{m_{n,q}}
 \text{ by a subgroup of }Z(\widehat S).
$$
On this class $R$ is the solvable radical and $G/R\simeq S$. A distribution of mass one supplies generators of $R$, a quotient frame and a homomorphism $\eta: \widehat S\to G$ with image $D$ above the inverse frame. It supplies the images in $Z(R)$ of all the individual central scalar matrices. Section 8 gives the precise isomorphism condition on these markings. The result for central products concerns the indicated covers, including at exceptional multiplier parameters.

The proofs use the signed subgroup and permutation selectors of *Group-structured witnesses and canonical coset representatives*, the prime subgroup codes in Section 3 of *Matrix cosets from tests on products of fields*, and the signed solvable isomorphism theorem. All intermediate tests are used with independent private witnesses. A computation using polynomially many signed bits can guess a transcript and multiply by each bit or its complement according to the guess. Its first wrong answer on a truthful prefix has zero weight. We use only bounded nesting of these substitutions and fixed polynomial resource caps. We give the normalizations explicitly because arbitrary binary field characteristics cause a problem for constructions requiring specified generators of multiplicative groups.

## 2. Uniform field models and norm sections

Complete sorted factorizations of positive integers and of nonzero polynomials of polynomial degree over an explicit finite field have unique verified transcripts. Verify products, prime tests, and irreducibility by powering and gcd tests. Root choices from polynomials of polynomial degree use the first root in the resulting fixed order, or the first irreducible factor for an adjunction.

Here is a preferred extension of degree $d$ of a field of size $Q$, with cost polynomial in $d$ and the field description length. Construct each prime-power degree $r^h\parallel d$ separately, then tensor the fields over the ground field. Their degrees are pairwise coprime. In characteristic $r$ build $h$ steps of degree $r$ by $X^r-X-c$ with $c$ of nonzero absolute trace, selected on a basis. The trace map is nonzero by its polynomial degree. The roots are translates by $\mathbb F_r$ and none lies in the base of that step by trace, so Frobenius acts as an $r$-cycle.

For odd $r$ in other characteristic first adjoin an element of order $r$ by a factor of $1+X+\cdots+X^{r-1}$. The extension degree is $e=\operatorname{ord}_r(Q)\le r-1$. Repeatedly adjoin a root of $X^r-\zeta$ for the preceding root until the order is $r^{\nu_r(Q^e-1)+h}$. The resulting degree is $er^h$ by the binomial valuation identity. Each new root generates the preceding tower by powers. Take the degree-$r^h$ subfield by Frobenius fixed points. For $r=2$ in odd characteristic start at $-1$ and use the target order $2^{\nu_2(Q^2-1)+h-1}$. Its degree is $2^h$ by the even-index valuation identity. All intermediate degrees are polynomial. Take ordered bases by linear algebra throughout. This constructs the ground models of size $p^f$ starting at the prime field, as well as later extensions.

We shall need a signed section of $N_{E/F}:E^\times\to F^\times$ for a given finite extension of polynomial degree. Refine into a tower of prime degrees by fixed spaces and lift through the tower one step at a time. In a step of degree $r$ over a field of size $Q$, if $r\nmid Q-1$ take the unique $r$-th root in the base. If $r$ is odd and divides $Q-1$, every base unit $c$ has an $r$-th root $x$ in the extension since $r\mid 1+Q+\cdots+Q^{r-1}$. Its conjugates are $x\zeta^i$ for $0\le i<r$ and some $\zeta^r=1$, so its norm is $x^r=c$. For a quadratic extension of odd characteristic take a square root in the base if possible. Otherwise a nonzero trace-zero element $u$ satisfies $u^Q=-u$ and $u^2$ is a base nonsquare. To avoid the possible sign in $N(u)=-u^2$, the following construction covers both square classes of $-1$. Take a base nonsquare $a=u^2$. If $-1$ is square then $N(u)$ is nonsquare and one rescales $u$ by a base square root of $c/N(u)$. If $-1$ is nonsquare, choose a unit $w$ of order $2^{\nu_2(Q^2-1)}$ in the extension by successive square roots starting at $-1$. Its norm has order $2^{\nu_2(Q-1)}$, so it is nonsquare. Rescale $w$ instead. All root tests have bounded polynomial degree. Equivalently the last construction works for both signs.

## 3. Presentations, outer groups and labels

Use the elementary matrices $x_{ij}(t)=I+tE_{ij}$. For $\operatorname{SL}_n(q)$ with $n\ge3$ the Steinberg presentation consists of addition within a root group, the relations
$$
 [x_{ij}(t),x_{jk}(u)]=x_{ik}(tu)
$$
for distinct indices and commutation when $j\ne k$ and $i\ne l$ for roots $ij,kl$. See [*Short Presentations for Finite Groups*, Example 4.1 and Section 4.2](https://pages.uoregon.edu/kantor/PAPERS/presentations.pdf#page=10). Use generators only for a prime-field basis. Impose commutation and exponent $p$ within each root group, expressing all parameters by basis words. Impose the other relations on basis pairs. Bilinearity extends them to all pairs since the right hand root group in the displayed relation commutes with both input groups. This gives polynomial total binary length. Elimination of matrices gives words by elementary row additions, signed swaps and paired diagonal scalings. For example $x_{ij}(a)x_{ji}(-a^{-1})x_{ij}(a)$ gives a signed scaled interchange, and multiplication by the corresponding interchange at $-1$ gives the paired scaling.

To present $\operatorname{PSL}_n(q)$ kill every scalar of determinant one by factoring $X^n-1$ and writing the matrices as above. There are at most $n$ such elements. Recognize a projective class of an invertible matrix by normalizing its first nonzero entry to one. Membership in the simple subgroup is the test that the determinant is an $n$-th power. For a member obtain a determinant-one lift by a degree-$n$ root test. These steps require no full multiplicative generator.

We use simplicity and the classical automorphism description
$$
 A_0=\operatorname{Aut}(\operatorname{PSL}_n(p^f))
   =\operatorname{PGL}_n(p^f)\rtimes(C_f\times C_2).
$$
The operators are prime Frobenius and inverse transpose. For $n>3$ see [Grechkoseeva, Section 1](https://arxiv.org/pdf/1609.00518#page=2).

Here is a direct justification for $n=3$. The centers of Sylow $p$-subgroups are exactly the root groups attached to flags $(P,l)$ of the projective plane, $P\in l$. In upper unitriangular coordinates the center is $I+tE_{13}$, and changes of adapted basis give all flags. The root group determines the flag by the image and kernel of its nonzero nilpotent parts. Projectively commuting unipotent elements commute on these lifts, since a scalar multiple conjugate to a unipotent element must have scalar one. For two distinct flags their root groups commute precisely when they have the same point or the same line. Indeed the rank-one nilpotent parts must have both products zero, as a common nonzero product would force equal images and kernels. This says each point lies on both lines, giving the assertion. The maximal cliques of this commuting graph are therefore exactly all flags on a given point or a given line. Intersections recover the connected bipartite incidence graph. An automorphism preserves the two sides or interchanges them. Inverse transpose realizes a duality, and a side-preserving symmetry is projective semilinear by the fundamental theorem of projective geometry. The action of group automorphisms on flags is faithful, since an automorphism fixing every flag commutes on this set with all inner permutations and the original simple action is faithful. This gives exactly the displayed description, including the small fields.

The order of $A_0$ is $2f|\operatorname{GL}_n(q)|/(q-1)$. The outer group has order $2f\gcd(n,q-1)$. Its table can be built without a primitive field element. For each prime $r\mid \gcd(n,q-1)$ obtain an element of order the full $r$-part of $q-1$ by successive degree-$r$ root tests starting from a nonidentity $r$-th root. Their product generates the quotient of the units by $n$-th powers. Use the first $\gcd(n,q-1)$ powers for determinant representatives and the two external operations for the remaining cosets. Quotient equality uses the determinant test above.

For completeness, different parameter pairs here give nonisomorphic simple groups. Write $q=p^f$, $N=n(n-1)/2$. The largest prime-power divisor of the simple order is $q^N$, the characteristic part. For an odd prime $r\ne p$ with $e=\operatorname{ord}_r(q)=1$ its part divides $(q-1)^{n-1}(n!)_r$, less than $q^N$ since $(n!)_r\le r^{(n-1)/(r-1)}$ and $r\le q-1$. Here $(a)_r$ denotes the $r$-part. For $e\ge2$ put $k=\lfloor n/e\rfloor$. The part is at most $(q^e-1)^k(k!)_r$. If $k=1$ this is less than $q^N$. For $k\ge2$, $(k!)_r\le2^{k-1}$ since $r^{1/(r-1)}\le2$, and $ek+k-1\le N$. For $r=2$ and odd $q$ the bound is $(q-1)^{n-1}(q+1)^{\lfloor n/2\rfloor}(\lfloor n/2\rfloor!)_2$. At $n=3$ this is less than $q^3$. Otherwise it is less than $q^{n-2+2\lfloor n/2\rfloor}\le q^N$ by pairing $k=\lfloor n/2\rfloor$ copies of $q-1$ with $q+1$ and using $(k!)_2\le2^{k-1}<q^{k-1}$. These bounds follow by applying the binomial valuation formulas to $\prod_{i=2}^n(q^i-1)$ before division by the center. The Sylow $p$-subgroup has class $n-1$, as seen from the upper unitriangular matrices and the iterated adjacent elementary commutators. It survives the central quotient unchanged. Thus $p,n,f$ are determined.

The simple factors of $S$ are exactly its minimal normal subgroups. Therefore
$$
 A=\prod_{n,q} A_0\wr\operatorname{Sym}(m_{n,q}).
$$
Both $A/S$ and the quotient of $A$ by the product of all projective general linear base groups have explicit faithful permutation actions of polynomial degree via the regular actions on the small quotient groups and the permutations of equal factors. In each case lift an element by lifting the base entries and retaining the permutation.

## 4. What constitutes one frame

If $H$ has trivial solvable radical, its minimal normal subgroups are direct products of nonabelian simple groups. Its socle has trivial centralizer, since otherwise that centralizer would contain a minimal normal subgroup intersecting the socle trivially. Conversely every subgroup $S\le H\le A$ has socle $S$ and trivial solvable radical. Indeed the minimal normal subgroups within $S$ are the products on the orbits of the permutation action on simple factors, while a normal subgroup meeting $S$ trivially centralizes it and is trivial. Centralization of the inner group in $A$ forces an automorphism of $S$ to fix each element of the centerless $S$.

For supplied generators $g_1,\ldots,g_t$ of the input guess a tuple $x=(x_1,\ldots,x_t)$ in $A$. Write $\pi:A\to A/S$ and form
$$
 B=\langle\pi x_i\rangle,\qquad H_x=\pi^{-1}(B).
$$
This is a known model even before knowing whether the $x_i$ generate it. Use permutation stabilizer tables for $B$ with shared lift words. We recall the presentation feature. At each base point keep a transversal for its orbit under the current pointwise stabilizer. Rewrite each generator and its inverse by sifting. At a level use the transversal letters at that and deeper levels as generators there. For each such letter and inverse times a transversal representative, impose the equality to the new representative times the sifted deeper word. Set identity representatives to one. These relations push a word to one representative followed by a word at deeper levels. The order bound by the product of orbit sizes is attained. The tables, words in the original images and edge rewrites are of polynomial size by the insertion and sifting proof in Section 4 of *Group-structured witnesses and canonical coset representatives*.

Lift these presentation generators to $A$ and adjoin the generators of $S$. Impose its relations, the conjugations by the lifts and the relations of $B$ corrected by their actual values in $S$. Compute these values by the matrix word operations of Section 3. This presents $H_x$ since the normal subgroup on the simple generators has order at most $|S|$ and the quotient has order at most $|B|$. It gives words for all elements by sifting then removing the lifts.

Guess images of these presentation generators in the input and require the relations and the equations $\psi(x_i)=g_i$. Require nontrivial restriction to each simple factor. The resulting homomorphism $\psi:H_x\to G$ is onto by the recognized-domain hypothesis. Its kernel meets $S$ trivially since the normal subgroups of $S$ are subproducts. It is therefore trivial. In particular the accepted tuple automatically generates $H_x$. The images specifying $\psi$ are unique for this tuple. The inverse frame sends the input generators to $x$.

If a frame exists all possible tuples form one conjugation orbit under $A$. Indeed any two identifications of the socle differ by an element of $A$ and the extensions are determined by the conjugation action. Its stabilizer is trivial since $H_x$ contains $S$. Thus the unnormalized count is $|A|$, a known number, but division by it in a signed sum would require justification. The next two sections give that normalization.

## 5. Small primes and the defining prime

Work in a single factor $D=A_0\wr\operatorname{Sym}(m)$ of $A$. The projected tuple generates a subgroup containing the whole corresponding simple base, so its orbit under $D$ is free. The entire orbit of Section 4 is the product of these projected orbits, even when the projected quotient groups of the generated subgroup are coupled. All reductions below use only the projected tuple.

Represent $D$ faithfully over $\mathbb F_p$ on $m$ copies of $\operatorname{End}_{\mathbb F_q}(\mathbb F_q^n)$ by conjugation, entrywise Frobenius, transpose and block permutations. Transpose conjugates the action of a matrix to that of its inverse transpose. The scalar subspace detects the field action, transpose cannot be a conjugation since it reverses multiplication, and ordinary conjugation has kernel the scalars. The total degree is $d=mfn^2$. To test membership read the block permutation and try the polynomially many field and transpose choices separately in each block. After removing them solve $XM=\phi(M)X$ for a basis of the matrix algebra. For a genuine conjugation the solution space is a line generated by an invertible matrix. Verify the candidate on the whole basis. This also decodes the unique member.

For $\ell\le d$ or $\ell=p$ let $P$ range over Sylow $\ell$-subgroups of $D$. Use one canonical code per subgroup, by checking the prime subgroup codes of *Matrix cosets from tests on products of fields*, Section 3, on the displayed representation. Check containment on the generators and exact order against the factored $|D|$. These codes provide a basis in which $P$ is unitriangular at $\ell=p$, and in the other case a splitting basis with monomial action and multipliers of $\ell$-power order. Only the small cross-characteristic case uses degree-$\ell$ factorizations. In particular the auxiliary field contains a specified generator of the scalar $\ell$-group from the successive root adjunctions. The intrinsic flag or rotation data are recomputed from the subgroup pivots so auxiliary bases do not multiply the count.

Use these codes to choose a preferred tuple in each $P$-orbit under simultaneous conjugation and a preferred matrix in each left $P$-orbit on $D$. Here are details of the action used in Section 3 of *Signed distributions for canonization and search*.

* At the defining prime use the triangular basis on natural slots and its reversed dual on dual slots. The tensor action on entries of endomorphisms is triangular with ones on the diagonal. On the subgroup preserving a prefix, displacement of the next entry is additive. Cancel it if possible by linear algebra and use the subgroup preserving the extended prefix. This subgroup is obtained by a direct test in the original generated solvable group $P$, so earlier choices are not recursive predicates. The remaining choices form one orbit after each step.
* At a small nondefining prime the matrix slots are monomial, also with duals, and the individual multipliers have order dividing some $\ell^a$. First canonize the string of entry colors $z^{\ell^a}$ under the permutation image. Then refine to $z^{\ell^{a-1}},\ldots,z$ in sequence. On each position there are at most $\ell$ roots of the previous color. Its stabilizer acts by permutations on these position-root pairs using the corresponding powers of the multipliers. Canonize the indicator of the selected roots and transport the tuple accordingly. At each stage recover the new stabilizer by testing the current colors in the original $P$.
* For the required permutation $\ell$-group string routine, process intransitive orbits successively under the previous color stabilizer. In a transitive action choose a maximal proper block equivalence by greedy closure of ordered pairs. Its primitive quotient is cyclic of order $\ell$, by taking a central order-$\ell$ element and its orbit blocks in the faithful quotient. Canonize under the kernel for every one of the $\ell$ cosets, taking the least result. Ratios of tying transporters and the stabilizer in the kernel generate the full stabilizer. In each branch the kernel orbits have size at most $1/\ell$ of the original degree. The sum of squared subproblem degrees over all branches is bounded by the parent degree squared. Combining a split with the ensuing intransitive partition gives polynomial total work, using stabilizer tables and shared words. The algorithm orders subsets by their letters, never by generator-dependent choices.

Require that the projected tuple already be its preferred point for $P$. Independently decorate it by a member of $N_D(P)$ reduced under left multiplication by $P$. Normalization is tested on the subgroup generators by sifting. Each $P$ contributes $[D:P]$ tuple choices and $[N_D(P):P]$ decorations. Summing over all $[D:N_D(P)]$ Sylow groups gives the known positive total
$$
 w_\ell=[D:P]^2,\qquad \ell\nmid w_\ell.
$$
If there are no frames the local decorations cannot create one. The same argument includes large defining primes because the unitriangular case never branches over field elements.

## 6. Large nondefining primes without large cyclic generators

Now let $\ell>d$, $\ell\ne p$, $\ell\mid |D|$. The external groups and factor permutations have order prime to $\ell$. Let $e=\operatorname{ord}_\ell(q)\le n$ and decompose the natural module over $F=\mathbb F_q$ into $\lfloor n/e\rfloor$ copies of the preferred degree-$e$ extension and $n\bmod e$ copies of $F$. Write the fields of all blocks as $E_i$. Use the image
$$
 T=(\prod_i E_i^\times)/F^\times\ \le\ \operatorname{PGL}_n(q).
$$
The order of this torus has the full $\ell$-part of $|\operatorname{PGL}_n(q)|$. Indeed precisely the multiples of $e$ contribute in the general linear order formula, and $\nu_\ell(q^{ej}-1)=\nu_\ell(q^e-1)$ for $1\le j\le n/e<\ell$. Taking the same scalar quotient in both groups preserves equality. This includes $e=1$. We normalize the projected tuple under $T^m$ without finding generators of $T$.

**Equivariant ordinary matrices.** In this type project the tuple onto $D/\operatorname{PGL}_n(q)^m$. For each coordinate $i$ in an orbit of the quotient's factor permutations take its point stabilizer in the tuple group, generated by Schreier words for the action on at most $m$ points. Compute these words by breadth-first transport in the permutation image and generator-edge differences, retaining the words themselves. Restrict these elements to coordinate $i$. The image in $A_0$ contains $\operatorname{PSL}_n(q)$ because the full simple base lies in the tuple group. Perform a second Schreier step on the quotient of that image by $\operatorname{PGL}_n(q)$, of size at most $2f$. The resulting list generates a projective subgroup $J_i$ containing $\operatorname{PSL}_n(q)$. Both Schreier traversals depend only on the external quotient tuple. In particular the lists are equivariant by projective conjugation at $i$. This two-step construction suffices on its own.

Lift the entries of the list arbitrarily to invertible matrices. Take all pairwise commutators of the lifts, which are independent of these scalar choices. Start a linear basis with the identity and these commutators. Close under products and conjugation by the lifts and their inverses, retaining only entries increasing dimension in a fixed scan order. These operations are equivariant under ordinary conjugation, including the test of linear independence. The resulting algebra contains representatives of the whole derived group of $J_i$, since the conjugates of generator commutators generate it and finite-order matrices have inverses among their powers. This derived group contains the perfect $\operatorname{PSL}_n(q)$. Scalar multiplication therefore gives all elementary matrices in the algebra and subtraction and multiplication give all matrix units. Thus we have an ordered equivariant basis of the full endomorphism algebra with at most $n^2$ insertions.

**Torus reduction.** Apply this basis construction at every coordinate. For a field block $E_i$ of degree $a>1$ write each of the corresponding diagonal blocks of the basis as
$$
 z\longmapsto\sum_{j=0}^{a-1} b_j z^{q^j}.
$$
This is a unique expansion by the degree bound for a nonzero polynomial and dimension over $F$. Select the first nonzero coefficient $b=b_1$ in the ordered list. One exists because the blocks span all endomorphisms. Conjugation by multiplication by $t_i$ replaces $b$ by $t_i^{1-q}b$. Keep its norm and use the section of Section 2 to choose the desired value $b_*$ of the same norm. Solve
$$
 t_i b=b_*t_i^q
$$
by $F$-linear algebra. A nonzero solution exists since the image of $t\mapsto t^{1-q}$ is the norm kernel by cyclicity and orders. Its ambiguity is exactly $F^\times$. For degree one the same ambiguity is present from the outset.

Apply the chosen conjugations to the actual tuple and its bases. Any two results from the same torus orbit now differ only by base-field scalars on each block. Fix one reference block. From it to each other block take the first nonzero matrix entry in the off-diagonal blocks of the ordered basis, which again exists by spanning. Make it one by the corresponding scalar ratio. The residual common scalar is trivial projectively. This fixes the **whole tuple**, even if its individual letters have graph, field or permutation parts, since the remaining ambiguity at each coordinate is the identity of the projective group. The test of equality to this reduced tuple selects one point per $T^m$-orbit. Its total on the projected frame orbit is
$$
 w_\ell=[D:T^m],\qquad \ell\nmid w_\ell .
$$
This argument uses the full rational torus and its norm fibres. It needs neither an exponent-one hypothesis on large prime divisors nor supplementary unit generators.

## 7. From orbit totals to the recognition and comparison bits

For each type $D$ include the undecorated total $|D|$ and the total $w_\ell$ of the appropriate construction for each prime dividing $|D|$. Their gcd is one. Compute integer Bézout coefficients by successive gcd steps. Their bit lengths are polynomial since the sum of the input bit lengths is polynomial and in one step the multipliers can be bounded by the two current arguments. Guess one term for each type and weight by the product of its coefficients, using signed binary multiplicities. The sum over the projected orbit is one for each type. Since the full frame orbit is the product and the actual inverse data for a tuple are unique, the total is exactly one. The normalization may assign different weights to different frames. There is no need for an invariant choice of a single frame.

Guess one sorted list of parameters, with unique padding, and use the field construction of Section 2. For an encoding bound $b$ one need only allow $|S|\le2^b$ after padding. Each $n$, $f$, $\log_2 p$ and the number of factors are bounded polynomially in $b$ by the unitriangular subgroup orders. Reject excessive parameters before constructing any models. Orders of all the explicit groups and the sizes of their representations are polynomial in bit length or dimension as appropriate. Section 3 and uniqueness of the simple factors of the socle imply at most one successful list. The empty list in the radical-free case yields just the trivial group. On a negative instance all frame tests vanish. Filtering on intrinsic data gives their signed bits. To determine the image of an additional input element for a verified frame, guess its unique preimage under $\psi$ and verify by its word. In particular membership in $S$ is intrinsic.

For two successful frames of the same socle type, the groups are isomorphic exactly when $B,B'$ are conjugate in $A/S$. An isomorphism identifies their socles and so acts by conjugation in $A$ on the two groups in their frames. Conversely any conjugator in the quotient lifts. The transporter between the two subgroups of the explicit permutation group is empty or a coset, with membership tested by sifting. Use the signed permutation coset selector. This bit is independent of the frames and can therefore be inserted in the product of the two normalized sums. This proves the radical-free claims.

**Direct products.** Use the same test, now requiring that the presentation images form a homomorphism $\psi:H_x\to G$ nontrivial on each simple factor, without requiring $\psi(x_i)=g_i$. Instead put
$$
 r_i=g_i\psi(x_i)^{-1},\qquad R_0=\langle r_i\rangle.
$$
Require that these generators centralize $\psi(H_x)$ and that $R_0$ is solvable. The abelianization of $H_x$ is obtained by abelianizing the presentation and taking Smith coordinates.

Solvability in this test must hold even for false guesses. Use the preferred prime-series proof of *Group-structured witnesses and canonical coset representatives*, Section 2, including straight-line provenance from the supplied $r_i$. For any candidate the independent validity checks of its successive tails start at the trivial group. The first wrong extension has weight zero by uniqueness of the true tail words. Validity, generator containment and provenance would give a subnormal prime series of exactly $R_0$, impossible when it is nonsolvable. For a solvable group replay of the prescribed construction leaves one certified series of weight one. Later solvable-group operations use the verified data only. This supplies the required zero on every nonsolvable guess.

The map $\psi$ is injective by the kernel test in Section 4. Its image is centerless, so has trivial intersection with $R_0$. Their commuting product contains every generator and hence is the whole domain. Thus $R_0$ is exactly the radical $R$. The $x_i$ generate the quotient, as required in the orbit argument. Relative to the actual decomposition $R\times H$ a second section over the same frame centralizing $R$ differs from the original by a homomorphism $H\to Z(R)$. Conversely every such homomorphism gives a section satisfying the tests. We must remove this multiplicity without first choosing preferred coordinates from an arbitrary list $(r_i)$.

Let $\Lambda\le\mathbb Z^t$ be the kernel of $e_i\mapsto x_iH_x'$ in the abelianization. Obtain its unique Hermite basis by integer linear equations in the Smith coordinates and Hermite reduction. The lattice depends only on the original generators and the quotient by the radical, independently of frame. Take the commutators $[r_i,r_j]$ and, for every Hermite basis row $h$, the ordered product $\prod_i r_i^{h_i}$. This list is unchanged by every section shift because the shifts are central and annihilate $\Lambda$. Its normal closure under the $r_i$ equals $R$. Indeed the normal closure of the corresponding words in the free group on $t$ letters is exactly the kernel of its map to $H_x/H_x'$ by the abelian presentation. The map of that free group onto $R\times H_x$ given by $(r_i,x_i)$ is surjective, so every $(r,1)$ is represented by a word in this kernel.

Close the list under conjugation by the $r_i$ and their inverses in fixed queue order, retaining generators only on strict subgroup growth. This takes polynomially many signed membership tests. The conjugations are independent of the shifts, so the resulting ordered generators of $R$ are independent of both the section and the frame. For the latter assertion one may compare all sections with the fixed section of the actual direct product after identifying their quotients with $G/R$.

Now in the fixed generated solvable group $R^t$ the possible tuples $(r_i)$ constitute the translate of the subgroup of tuples $(z_i)\in Z(R)^t$ satisfying $\prod_i z_i^{h_i}=1$ for every basis row. These conditions express exactly that $x_i\mapsto z_i$ extends to a homomorphism into $Z(R)$. Test the translate by differences from the current tuple and choose the preferred representative using the signed solvable coset selector. Require literal equality to that representative. The coset is independent of the initial section, and the chosen tuple determines $\psi$ on the generating $x_i$. This leaves precisely one set of presentation images per accepted frame. The preceding normalization applies without a coprimality restriction. Compare the radicals by the signed solvable isomorphism theorem and compare the quotients as above. This proves Theorem 1.

## 8. Central products and the interface for markings

For Theorem 2 guess the tuple $x_i\in S$ and images of the generators defining a homomorphism $\eta: \widehat S\to G$. Require nontrivial restriction to every factor. Take preferred lifts $\widehat x_i$ and generate $R_0$ by
$$
 g_i\eta(\widehat x_i)^{-1}
 \quad\text{and}\quad \eta(z)
 \quad(z\text{ an individual factor scalar of determinant one}).
$$
Check solvability as in Section 7 and that $R_0$ centralizes $D_0=\eta(\widehat S)$. This is a generator test.

The kernel of $\eta$ is central. In one special linear factor a proper normal subgroup is central, since otherwise it maps onto the simple quotient and leaves an abelian quotient of a perfect group. These groups are perfect by the elementary commutator relations. For a kernel element in the product, commuting it with a single factor gives elements of the kernel on that factor, hence central there. Its projection to each projective factor is therefore central and trivial. The same reasoning, or centerlessness of $S$, shows $Z(D_0)=\eta(Z(\widehat S))$. Thus $R_0\cap D_0=Z(D_0)$ by the checks and the inclusion of all scalar images. The product $R_0D_0$ contains every input generator, so $G/R_0\simeq S$ and $R_0$ is its solvable radical.

Conversely a product in Theorem 2 admits the displayed tests. For any one quotient frame all others are obtained by automorphisms of $S$, which lift to $\widehat S$ by permutations, matrix conjugation, field automorphisms and inverse transpose. The lift to a homomorphism into $G$ centralizing $R$ is unique at a fixed frame. In fact two such maps with the same reduction modulo $R$ differ by a function into $R\cap C_G(R)=Z(R)$. Each centralizes these differences, so the function is a homomorphism and vanishes by perfectness. The tuple generates $S$ and the verification therefore fits Sections 5–7 exactly. The central scalar images are evaluated in the same generator words in every chosen frame.

Intrinsic radical membership follows by the signed solvable membership test and the normalized frame sum. To evaluate the quotient frame on any supplied element $g$, guess the unique $x\in S$ for which $g\eta(\widehat x)^{-1}\in R$. These statements do not need a preferred generating list of $R$ independent of frame.

For clarity, let $\eta,\eta'$ be the two surviving homomorphisms, and let $c,c'$ be their restrictions to $Z(\widehat S)$. A comparison is equivalent to an isomorphism $f:R\to R'$ and an automorphism $a$ of $S$ satisfying
$$
 f(c(z))=c'(\widehat a(z))\qquad(z\in Z(\widehat S)).
$$
For necessity compare the two lifts into the target by the uniqueness just proved. For sufficiency use the quotient of $R\times\widehat S$ by the subgroup of pairs $(c(z)^{-1},z)$, which is exactly the kernel of $(r,u)\mapsto r\eta(u)$. Conjugations fix the scalar list, and the field and graph actions are the permutations $z\mapsto z^{\pm p^j}$ within a factor together with permutations of equal factors. It suffices to test the displayed identities on the individual scalar lists, each of length at most $n$. This is the claimed interface. It does not require that a central extension of an arbitrary simple group have the indicated cover.

## 9. Limits

The frame argument decides recognition without first supplying any order, radical or chief series. Its essential surjectivity check uses the whole recognized domain. If the input merely generates a subgroup of a larger valid domain, an embedding of $H_x$ into that domain containing the listed elements need not have image equal to the generated subgroup. In particular the proof gives no such certification by guessing arbitrary construction words of uncontrolled multiplicity. The direct product argument removes central homomorphism ambiguity, and the central product argument uses uniqueness on a perfect source. They do not address a general noncentral action on a solvable radical or arbitrary simple types. The signed constructions give exact decision bits and mass-one data, without asserting deterministic polynomial-time recognition or canonical representatives of frame orbits.
