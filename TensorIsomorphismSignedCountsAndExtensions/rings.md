# Exact signed counts for tensors over finite rings and for groups of class two

## Statement

The normalizer argument for the uniform finite-field tensor theorem extends to coefficients of mixed characteristic. The projection used below forgets the congruence kernel on the ambient group. Its effect on the stabilizer is recovered by solving additive lifting problems. This also handles the extra power data in central extensions at the prime two.

**Theorem 1.** Each of the following decision problems has a polynomial-time signed witness predicate of integer sum one on positive inputs and zero on negative inputs.

1. Isomorphism of systems of named finite abelian groups with specified elements, homomorphisms and biadditive maps, including repeated arguments. Use cyclic coordinates with moduli in binary and explicit tables on generators. On vertices free over $\mathbb Z/m\mathbb Z$ one may prescribe products of binary powers of determinants with values in $(\mathbb Z/m\mathbb Z)^\times$ for each common modulus $m$.
2. Comparison of dense tensors on explicitly presented finite modules over a finite commutative ring, allowing arbitrary additive torsion. The ring may be fixed pointwise or transported by a common ring isomorphism. This includes ordinary and special-linear tensor comparison over $\mathbb Z/m\mathbb Z$ on free modules with arbitrary binary $m$.
3. Isomorphism of finite groups of nilpotency class at most two in compact commutator and power coordinates, including arbitrary exponents and the prime two. For two arbitrary finite group presentations one may instead ask whether their maximal class-at-most-two quotients are both finite and isomorphic. The result permits relators specified by straight-line words.

All lengths of coordinate lists, dimensions and table formats are charged. For ring and module presentations the additive groups may be given by generators and integer relation matrices with explicit multiplication and action tables. Tensor coefficients are in the products of the listed generating sets. Discard tensor words with a zero module slot and treat nullary words as marked ring elements. Apply the same convention to the free modules of Theorem 2, with empty determinants equal to one. Malformed instances are rejected. In part 3 the quotient formulation gives a total language and on presentations promised to define finite groups of class at most two gives ordinary isomorphism.

In particular these problems belong to $\mathrm{SPP}$. There is no enumeration of the elements of the presented groups. The size distinction matters in comparison with the group-order running times of [Sun, Sections 1 and 3](https://arxiv.org/pdf/2611.05920#page=13) and [Qiao and Zhang, Theorem 1.1](https://arxiv.org/pdf/2612.33273). The ring setting and the relation to odd-order groups are developed in [Grochow, Qiao, Stange and Sun, Theorem 5.1](https://arxiv.org/pdf/2611.00735#page=45). Here the numerical prime, the exponent length and the number of cyclic factors can all vary.

## 1. The finite-field counting input

We specify the precise part of the uniform finite-field signed-count theorem used in this proof. Let $\Gamma$ be a product of general linear groups over one explicit finite field $k$ of characteristic $p$, $H\le\Gamma$, and $X$ either empty or a right $H$-torsor $gH$. The following tests suffice for the signed count of $[X\ne\varnothing]$.

* Test membership in $H,X$. For a commutative reduced unital algebra $C$ of block matrices and an invertible block matrix $a$, test intersections of $aC^\times$ with $H,X$. Obtain monomial equations over the field factors for $H\cap C^\times$, so its order and equality of power characters can be tested.
* Given a coded $p$-subgroup $P\le H$, let $F$ stabilize its successive fixed-space flags and let $U$ be the kernel on their graded pieces. Test $H\cap U=P$. In the equality case supply the membership and algebra-section tests for the graded image of $H\cap F$.

The tests may use deterministic polynomial work given uniquely verified auxiliary transcripts. Invalid auxiliary data give weight zero, even during a test whose correct answer is negative. To recall why these hypotheses suffice, the prime-subgroup codes use membership at small and defining primes and algebra sections at large cross-characteristic primes. For large cross-characteristic $P$ the normalizer quotient calculation uses only the same sections, linear intertwiners on the commutant of $k[P]$, and larger commutative algebras containing $k[P]$. For defining $P$, equality in the second test identifies $N_H(P)/P$ with that graded image. The signed normal-chain counts and integer correction then use the ambient order $|\Gamma|$ and these tests alone. In particular the counting theorem does not require that $H$ itself be the stabilizer of any given finite-field tensor once these tests are supplied.

We also use the uniform field arithmetic of that theorem. In a product of finite field unit groups one can test monomial equations with specified embeddings, count solutions, and test and evaluate constancy of an additional monomial on a nonempty solution coset. Each local equation or test uses field models of polynomial absolute degree. These operations require no choice of generators of large unit groups. Sorted full factorizations with multiplicities, verified by products, integer primality and polynomial irreducibility, supply unique transcripts. In particular no deterministic integer factorization assumption is being made.

## 2. Residue groups and their flag kernels

First work at one prime. Put $R_a=\mathbb Z/p^a\mathbb Z$. Each named abelian group has a specified decomposition
$$
V=\bigoplus_{a\ge1} R_a^{n_a}.
$$
All lengths $a$ are at most the input bit length of the cyclic orders. A homomorphism block from length $a$ to length $b$ has entries in $R_b$ divisible by $p^{\max(0,b-a)}$. Taking the equal-length diagonal blocks modulo $p$ gives a ring homomorphism on endomorphisms, since a round trip through a different length is zero modulo $p$. Its map on automorphisms is onto $\prod_a \mathrm{GL}_{n_a}(\mathbb F_p)$ by block diagonal lifts. Take the product over the named vertices and denote this map by $\rho: \widetilde\Gamma\to\Gamma$.

Check matching additive types and identify source and target with the same coordinate groups, retaining the given bases on free determinant vertices. Let $\widetilde H$ be the stabilizer of the source data and $\widetilde X$ the comparisons. Use $H=\rho(\widetilde H)$ and $X=\rho(\widetilde X)$ in Section 1. Projecting preserves nonemptiness and the right torsor property. Neither a fiber size nor a choice of an actual comparison enters the signed weight.

We describe two kernels at once. On every residue block choose a flag, allowing the trivial flag. Lift a split basis of the flag to a basis over $R_a$, and number the pieces by $\mu$ in the direction in which strictly triangular maps raise the index. Put $K$ equal to the preimage of the unitriangular flag kernel. Thus $K=1+J$, where $J$ consists of endomorphisms with strictly level-raising equal-length reductions. In particular $K=\ker\rho$ for trivial flags. For the proof of invertibility and for a generator chain, choose an integer $B$ larger than all flag index differences. Give the digit at $p^t$ of an endomorphism block $(a,\mu)\to(b,\nu)$ weight
$$
B(2t-b+a)+\nu-\mu.                                      \tag{1}
$$
Digits in $J$ have strictly positive weights. Weights add on composition of single digits, with a carry only increasing the weight. This proves nilpotence of $J$ and also shows that arbitrary endomorphisms with invertible diagonal residues are invertible, by first dividing by a diagonal lift. All maps and their inverses can be handled with modular linear algebra or a finite geometric series.

Order the digit positions in $J$ by increasing weight, refining ties deterministically. On elements whose previous digits vanish, each digit of $u-1$ is additive under multiplication. Lifts $1+p^t E$ of the individual matrix positions give unique ordered product coordinates with exponents $0,\ldots,p-1$ by successive clearing. The number of digits is polynomial. The group $K$ is a $p$-group and powers with these exponents use binary powering.

## 3. Data with level-raising displacement

For an additive or biadditive arrow to a block $(b,\nu)$ from blocks $(a_j,\mu_j)$, an entry in $R_b$ is killed by each $p^{a_j}$. Give its digit at $p^t$ weight
$$
B\left(2t-b+\sum_j a_j\right)+\nu-\sum_j\mu_j.             \tag{2}
$$
The same formula with no inputs describes a marked element. Let $W$ be the additive group of tables. It has a decreasing filtration by vanishing of digits below the successive levels, with elementary abelian layers. For each $u\in K$, the map $u-1$ acting on $W$ raises levels strictly. Indeed postcomposing by an off-identity output digit adds its weight (1). Precomposing by such an input digit also adds (1), with the new source replacing the old one in (2). The inverse of an element of $K$ lies in $K$. Expand the tensor action and every term after the identity raises weight. These assertions concern a filtration of additive groups, so they allow ordinary carries.

On free $R_a$ vertices one may include determinant equations. Split a unit into its unique lift of its residue of order dividing $p-1$ and a principal unit. The residue equations are imposed in $\Gamma$. Use one additional multiplicative coordinate in $1+pR_a$ per equation, acted on by multiplication by the principal part of the determinant product. Filter these coordinates by $1+p^jR_a$. Their successive quotients are additive copies of $\mathbb F_p$, also at $p=2$. Differences on these coordinates mean ratios. The displacement there is independent of the data point, so all filtration arguments below apply. They can be processed after the additive tables. This construction uses determinants of maps on whole free named vertices.

For a level $i$ and a current data point $x$, let $K_i(x)$ fix the data strictly below $i$. The displacement
$$
u\longmapsto (ux-x)_i
$$
in the corresponding layer is additive on $K_i(x)$, with kernel $K_{i+1}(x)$. Indeed $u$ acts trivially on that layer. Given generators in ordered product coordinates, impose one additive coordinate kernel by choosing the last generator with nonzero image, multiplying earlier generators on the right by its appropriate powers to clear this coordinate, then deleting it. Earlier leading digits are unchanged and later images were zero. Thus ordered products remain distinct and have exactly the kernel size. Repeating on coordinates gives generators and orders for all prefix stabilizers. Their displacement images are prime-field spans, and any required image lifts by linear equations and ordered powers.

This proves the transporter test inside $K$. At the first unmatched level, correct by the necessary displacement if available. All other partial solutions differ by the next stabilizer of the updated point. For any given residue or graded element first pull back the target by a fixed block diagonal lift, including correction of determinant values.

In particular for a defining-prime test in Section 1, let $K_0=\ker\rho$ and use the flags specified there to form $K=\rho^{-1}(U)$. Then
$$
|H\cap U|=|\widetilde H\cap K|/|\widetilde H\cap K_0|.
$$
Both sizes are computed by the preceding stabilizer algorithm. Equality with $|P|$ suffices since containment is checked. The graded image of $H\cap F$ is the image of the stabilizer inside $\rho^{-1}(F)$ under the composite graded projection, with ambient kernel $K$. Its section tests are exactly the ones below. No splitting of $\rho$ on the full general linear groups is needed.

## 4. Lifting an algebra section

Let $C$ be a commutative reduced algebra on the graded blocks, with $T=C^\times$. We require the multipliers $t\in T$ that admit a lift carrying $x$ to $y$. For a translate first remove its reference matrix by a block diagonal lift. This also changes the prescribed determinant targets by the inverse character values. The same construction applies to the original residue blocks by using trivial flags.

### 4.1. Equivariant digits

Split $C$ into fields over $\mathbb F_p$ and decompose each graded block into copies of those fields. For each field $E$ of degree $d$, fix a free unramified lift over $R_a$ with residue $E$. One concrete construction adjoins the elements of a basis of $E$ in succession, using the monic minimal polynomial over the field so far at every nontrivial step. Lift its coefficients in the preceding algebra by fixed coordinate representatives. Use the same lifts at the largest required length and reduce them for smaller lengths. Minimal polynomials here follow by linear dependence. Each step is free on its power basis and the product of the degrees is $d$. A residue unit lifts to a unit by the nilpotent ideal $p$.

Every residue element $z$ has a unique lift $[z]$ satisfying $[z]^{p^d}=[z]$. Lift one precision at a time using derivative $-1$ modulo $p$. These lifts are multiplicative by uniqueness. Multiplication by $[t_E]$ on the field copies gives a group section of $T$ in the block diagonal group above the graded blocks. It normalizes $K$. Its principal determinant characters are trivial because it has order prime to $p$.

At an arrow block put $c=\min(b,a_1,\ldots,a_j)$, using $c=b$ for elements. Divide the actual coefficients by $p^{b-c}$ to read them over $R_c$. On this block the torus acts on a tensor product of field lifts at length $c$, with dual copies using inverse multipliers. Indeed the multiplication trace pairing is perfect since it reduces to the nondegenerate field trace pairing. A tensor product of these lifts splits into free summands corresponding to the field factors of its residue algebra. Lift the primitive idempotents using $z^2-z=0$, whose derivative is a unit at idempotents in every characteristic. They remain orthogonal and sum to one by uniqueness. Lift a residue basis of each summand within the summand. The union is a basis since its determinant is a unit modulo $p$, which proves freeness.

On a summand with residue field $E'$ the resulting multiplier is the multiplicative lift of the product of the corresponding embedded field multipliers and inverses. This follows from uniqueness of the root of $z^{|E'|}=z$ above a given residue. Each entry has a unique expansion
$$
\sum_{j=0}^{c-1} p^j[z_j]
$$
by successive reduction and division in the free coordinates. Multiplication by a lifted multiplier acts **digit by digit** by its residue on this expansion. This is the reason to use these representatives instead of arbitrary integer digits. Weight (2) uses $t=b-c+j$. All changes of basis here preserve the filtration because they stay within length and flag blocks. At equal prefixes the difference of next digits is the additive difference in that layer. Additivity of the section $z\mapsto[z]$ is neither assumed nor required.

### 4.2. Simultaneous normalization

We give details since only testing individual multipliers would not supply the required sections. At level $i$ maintain modified data $x,y$, separately changed by $K$, and a monomial solution set $S_i$ on $T$. Besides residue determinant conditions, it describes exactly the multipliers admitting lifts through previous levels. Maintain also that for each $t\in S_i$ the specified torus lift alone gives equality there. Stop on emptiness.

Write $D_x,D_y$ for the displacement images of the two prefix stabilizers in level $i$. For $t\in S_i$ one has $tD_x=D_y$. Indeed $tx$ and $y$ agree below $i$, and applying $u-1$ to their difference raises it strictly. Conjugation by $t$ therefore carries one displacement space to the other. At this level the lift condition is $y_i-tx_i\in D_y$ in the equivariant digits. The analogous assertion for principal unit data uses the trivial torus action and the additive layer of the ratio.

Write $S_i=t_0 S$ and average a prime-field projection onto $D_x$ by conjugation under $S$. The result $B_x$ remains a projection, since each summand fixes the same image pointwise and $p\nmid |S|$. Transport it by $t_0$ to $B_y$. Then $B_y t=t B_x$ for all $t\in S_i$. To evaluate these projections without choosing $t_0$, split the space of prime-field maps from a digit field $E$ to another digit field $F$ as $F\otimes_{\mathbb F_p}E$ by trace duality. In each field factor the weight is the ratio of the embedded output and input multipliers. Keep only components whose weight is constant on $S_i$, by character summation. Multiply those components by their certified constant values to obtain $B_y$. These are the tests of Section 1.

Apply prefix-stabilizing changes with displacements $-B_x x_i,-B_y y_i$. Their existence follows from the images of the projections. The next equality of digits after the changes is precisely
$$
(1-B_y)(y_i-tx_i)=0.
$$
Impose it by equating the new digits under $t$, which uses only zero-pattern tests and monomial equations. Feasibility of lifts is unchanged, since for independent changes $u_x,u_y\in K$ the old comparison $ut$ becomes $u_yu(tu_x^{-1}t^{-1})t$. This identity also holds on truncated data. Induction proves that the final equations describe the exact projected solution set. Setting target equal to source gives the subgroup equations.

Throughout, residue tensor products have boundedly many factors and the projection calculation uses only two digit fields at a time. The lengths of field towers, digit lists and equation systems are polynomial in the charged sizes. With the tests of Section 1 this proves part 1 at one prime.

## 5. From finite rings and module tensors to additive diagrams

For each additive presentation take Smith coordinates with transformation matrices, using [Kannan and Bachem](https://doi.org/10.1137/0208040). One can test finiteness, compatibility of the supplied structure tables with relations, and the ring and module identities on generators. Decompose the additive groups into their primary parts with uniquely verified sorted factorizations of the cyclic orders. A homomorphism respects these parts. A biadditive map on different primary parts vanishes because the value is killed by two coprime orders. Each primary comparison is therefore independent. On free vertices over $\mathbb Z/m\mathbb Z$, determinant equations split by the Chinese remainder theorem. Taking the product of the signed comparison predicates gives exactly the joint decision bit.

Represent the ring by a named additive group with its multiplication arrow and unit. Mark the additive generators individually when its map is required to be the identity. Represent all module structures by their action arrows. For $R$-modules $V,W$, adjoin a vertex for $V\otimes_R W$ with the universal biadditive arrow. Obtain this group on pairs of additive generators by imposing the additive relations in each variable and the balancing relations
$$
(rv)\otimes w=v\otimes(rw)
$$
on generators. The induced module action is computed on the same generators. Preservation of the arrow forces the unique induced map, also when a common isomorphism transports the ring. Mark a given tensor as an element of the final product. Repeating with successive partial products treats any explicitly listed word with dense coefficients. To bound size for variable arity, present each prefix directly on the original tuples of generators with the same additive and adjacent balancing relations. Each nonempty prefix has at most the number of generator tuples in the full word. Intermediate product arrows are computed on these generators. Zero modules can be handled first. Thus an iterated increase in the sizes of Smith basis changes is unnecessary. This proves part 2. The construction also gives a direct result for finite rings, finite nonassociative algebras on additive groups, and diagrams of their modules whenever the stated operations are given by these arrows.

## 6. Central extensions and the correction at two

Let $Q,Z$ be finite abelian $p$-groups, with $Q=\bigoplus_i R_{a_i}e_i$. In this section $Z$ denotes a specified central kernel. For abstract class-two isomorphism it will be the derived subgroup. Record an extension by its alternating commutator map $f:Q\times Q\to Z$ and the tuple
$$
t_i=x_i^{p^{a_i}}\pmod {p^{a_i} Z},\qquad
t\in L:=\bigoplus_i Z/p^{a_i}Z,
$$
where $x_i$ lifts $e_i$ and $Z$ is written additively. Use $[x,y]=x^{-1}y^{-1}xy$.

These data classify the extensions with fixed identifications of the endpoints. Changing lifts adjusts the representative powers precisely by $p^{a_i}Z$. If the data agree, adjust the lifts so that powers agree exactly. Every element then has a unique normal form $x_1^{d_1}\cdots x_m^{d_m}z$ with $0\le d_i<p^{a_i}$ and $z\in Z$. Reordering products and reducing powers uses only the common data. Conversely every alternating map and power tuple occurs. Start with the group on $\mathbb Z^m\times Z$ whose multiplication adds coordinates with the central correction $\sum_{j>k}d_j d'_k f(e_j,e_k)$ on multiplying words of exponents $d,d'$. Bilinearity gives associativity. The relations equating $p^{a_i}e_i$ to the chosen central powers are central and generate a subgroup meeting $Z$ trivially by independence of their first coordinates. Taking the quotient gives the asserted forms. This is the commutator and power description in coordinates, related to [Sun, Lemma 3.1](https://arxiv.org/pdf/2611.05920#page=13), with the central kernel kept explicit.

Write $u=\alpha^{-1}$ for $\alpha\in\operatorname{Aut}Q$ and let $\beta\in\operatorname{Aut}Z$. Use integer entries $u_{ji}$ for $u$. The induced action on the data sends $f$ to $\beta f(u\,\cdot,u\,\cdot)$ and sends $t_i$ to
$$
\beta\left(
\sum_j p^{a_i-a_j}u_{ji}t_j+
\binom{p^{a_i}}{2}\sum_{j<k}u_{ji}u_{ki} f(e_k,e_j)
\right)\pmod {p^{a_i}Z}.                                    \tag{3}
$$
Indeed a lift of $ue_i$ is the ordered product of the $x_j^{u_{ji}}$. Collect its $p^{a_i}$th power, using a central commutator once for every crossing. The first coefficients are integral because $p^{a_j}$ divides $p^{a_i}u_{ji}$. This derivation proves independence of representatives and the group action law. It is an additive action on the direct sum of commutator and power data. Thus the orbit comparison is exactly isomorphism allowing the designated endpoint changes.

### 6.1. Filtration

Use the residue group for $Q$ and $Z$ as in Section 2. For the commutator coordinates use the bilinear filtration (2) inside the full bilinear table. After **all** commutator levels, order the power coordinates from an input of length $a$, flag index $\mu$, to a central block of length $b$, index $\nu$, by
$$
B(2t-b-a)+\nu-\mu,\qquad 0\le t<\min(a,b).                \tag{4}
$$
Here $t$ in the weight denotes the digit index. The diagonal action on these power coordinates is the first sum of (3). For precomposition via a digit at $p^s$ from $(c,\eta)$ to $(a,\mu)$ the factor is $p^{s+c-a}$. Its change of weight is $B(2s+c-a)+\mu-\eta$, precisely (1). Output changes have the same weight increments as before. Thus $K$ raises the filtration after subtraction of the identity. The off-diagonal term from $f$ to the power tuple automatically goes to a later level. In particular the prefix-stabilizer argument needs no new group generators.

### 6.2. The torus action

The last sum in (3), including its binomial factor, vanishes modulo $p^{a_i}Z$ for odd $p$. For $p=2$ write $a=a_i$. Its multiplier has valuation $a-1$. An index of length smaller than $a$ gives a commutator killed by $2^{a-1}$. One of length larger than $a$ gives an even $u_{ji}$ or $u_{ki}$. A central length smaller than $a$ is killed, and in one larger than $a$ a commutator of two length-$a$ inputs is divisible by $2$. These assertions persist under $\beta$ because the order of a commutator cannot increase. Thus the correction is supported on equal lengths $a$ after taking the output component, and uses only the bottom commutator digits there to change the power digits at $2^{a-1}$. For a block diagonal torus lift $\beta$ preserves each length separately.

For the lifted torus of Section 4, write its additive action on the pair $(f,t)$ as
$$
\begin{pmatrix} A_s&0\\ C_s&D_s\end{pmatrix},\qquad s\in T.
$$
The two diagonal actions have equivariant digits as in Section 4. For the power part this follows because input changes now stay within each length, so $p^{a_i-a_j}=1$ on the nonzero coefficients. For the commutator part one may retain full bilinear coordinates and restrict to the alternating subgroup. Each digit layer then lies in the ambient layer for bilinear tables. Projections onto displacement spaces may be taken on this ambient layer.

At two we require a $T$-equivariant section of the quotient onto commutator data. Its lower component is
$$
s_0=\frac1{|T|}\sum_{s\in T} C_s A_s^{-1}.
$$
Indeed this averages the section $f\mapsto(f,0)$ under conjugation. All lower values have order dividing two, so division by the odd number $|T|$ acts as the identity there. In the new coordinates $(f,t-s_0 f)$ the action of $T$ is exactly diagonal. This change of coordinates preserves the filtration and induces the identity on successive layers, since every commutator level precedes every power level. The level-raising displacement property for $K$ is preserved.

Here is a polynomial evaluation of the average. On the relevant bottom digits every matrix entry of a lifted torus map or its inverse is a sum of prime-field linear forms on a single field unit variable or its inverse, by splitting the residue representation into field copies. The expression $C_s A_s^{-1}$ uses one inverse bilinear action followed by the second term of (3). Each entry after expansion is a sum of products of boundedly many such linear forms. All expansion lengths are polynomial since the number of factors per product is bounded independently of the number of vertices and lengths. One can perform this calculation on a basis of alternating commutator data or on its relevant residue coordinates.

Sum each product independently in each variable. Over $E=\mathbb F_{2^d}$ a linear form has expression $\operatorname{Tr}_{E/\mathbb F_2}(c x)$ for a coefficient $c$ obtained by linear equations. Expand the trace as $\sum_{j<d} c^{2^j}x^{2^j}$, allowing $x^{-1}$ in place of $x$. In a product of bounded length there are only polynomially many terms. The sum of $x^h$ over $E^\times$ is zero unless $|E^\times|\mid h$, in which case it is one in characteristic two. Each single-variable sum lies in $\mathbb F_2$, so separate fields never need to be combined. Unused variables contribute one. This computes $s_0$ exactly without enumerating $T$.

Now Section 4.2 supplies the full projected monomial equations as well as the translated feasibility tests. The binary correction has been dealt with before averaging the displacement projections. Applying Section 1 proves the signed count for the central extension data. In particular one need not assume the existence of a functorial splitting of the commutator and power data under the entire automorphism group.

## 7. Presentations and abstract isomorphism

For a finite group $G$ of class at most two choose $Z=[G,G]$ and $Q=G/Z$. This choice is characteristic. Thus every abstract isomorphism is accounted for by the action in Section 6, and conversely every comparison gives an abstract isomorphism. For compact coordinates require the commutator values to generate $Z$, testable by integer linear algebra. The primary pieces are independent. Commutators across distinct primary parts vanish and a lift power modulo $p^a Z$ sees only the $p$-primary component. Equivalently, in the normal forms one adjusts each primary generator lift by an element of the other central parts to remove all those components of its power, using invertibility of $p^a$ on them. This gives a direct product of the primary groups. Compare the corresponding parts independently.

To obtain these data from presentations, consider the free class-at-most-two group on $m$ generators. In ordered coordinates it is $\mathbb Z^m\times C$ for $C=\bigwedge^2\mathbb Z^m$, with the same bilinear correction as in Section 6 using $f(e_j,e_k)=e_j\wedge e_k$. The generators are $(e_i,0)$, and their commutators supply the basis of $C$. The collection law gives a homomorphism to any group of class at most two with any specified images of the generators. This proves the universal property.

Evaluate the relators as pairs $r_i=(a_i,c_i)$ in that group. Let $D$ be the integer matrix with columns $a_i$, let $R$ be the normal closure of the relators, and put
$$
C_0=\left\langle a_i\wedge e_j:i,j\right\rangle\le C.
$$
Then $C_0\le R$ by commutation. Modulo $C_0$ the relators are central. Consequently $R\cap C$ is generated by $C_0$ and the central products $\prod_i r_i^{u_i}$ for $u$ ranging over an integer basis of $\ker D$. Indeed in this quotient the product map from the integer exponent lattice is a homomorphism, and the zero first coordinate condition is exactly $Du=0$.

The quotient group has abelianization $Q=\mathbb Z^m/\operatorname{im}D$ and derived subgroup $Z=C/(R\cap C)$. It is finite precisely when $Q$ is finite, since $C/C_0$ is then finite by bilinearity of the wedge. Compute Smith coordinates and their lifts for both groups. For each lifted primary generator of $Q$ represented by $x$ with first coordinate $a$ and order $d$ in $Q$, solve $Du=da$. The product $x^d(\prod_i r_i^{u_i})^{-1}$ lies in $C$ and represents its lift power in $Z$, read modulo $dZ$. Commutators are wedges followed by the same quotient map. This constructs exactly the input of Section 6.

All integers have polynomial bit length. For a straight-line word with multiplication, inverse and binary integer powers, the logarithm of its expanded length is polynomial by induction over the instructions. Its first coordinates are bounded by the expanded length and its central coordinates by a constant times its square. Subsequent lattice steps use polynomial-bit Smith multipliers, and only a fixed number of rounds of such calculations is required. Factoring cyclic orders uses the unique-transcript convention. No collection of a list indexed by the elements of a quotient is required. This proves part 3 and Theorem 1. $\square$

## 8. Determinants over general finite commutative rings

**Theorem 2.** Let $R$ be a finite commutative ring with identity, given by an additive presentation and structure constants. On named free $R$-modules with given bases, allow dense tensors with primal and dual slots and simultaneous equations prescribing products of integer powers of determinants in $R^\times$. With the coefficient ring fixed pointwise in each comparison, this problem is in $\mathrm{SPP}$ uniformly in $R$.

**Proof.** We give the modifications of Sections 2–4. Separate the primary additive components of $R$, which are ideals with zero cross products and units given by the respective projections of $1$. In a $p$-primary component find the nilradical of $R/pR$ as the kernel of a Frobenius power of exponent at least its vector-space dimension. Indeed a nilpotent element has nilpotency index at most that dimension by linear independence of the powers preceding its first zero. Split the reduced quotient into finite fields. Its primitive idempotents lift uniquely through the nilpotent ideal to $R$, by the same equation as in Section 4.1. For completeness the preimage of the nilradical is nilpotent because it is generated by finitely many nilpotent elements in a commutative ring. Its powers drop strictly until zero, so the number of steps is at most $\log_2 |R|$. Products of additive generators and Smith calculations suffice to compute the powers, keeping generating sets in reduced lattice form after each step. Thus one obtains local factors with residue fields, with all unit, tensor and determinant tests separated across the factors. The zero ring is immediate.

On a local factor use $\mathfrak m$ for its maximal ideal and $k$ for its residue field. The ambient reduction is onto the product of the residue general linear groups since a residue unit determinant lifts to a unit. For the preimage of a flag kernel, use the group $1+J$ of matrices strictly level-raising modulo $\mathfrak m$. Order matrix digits from block $\mu$ to block $\nu$ in $\mathfrak m^t/\mathfrak m^{t+1}$ by
$$
Bt+\nu-\mu.
$$
Weights add under multiplication up to terms of higher weight. All positions in $J$ have positive weight. Refine each layer by prime-field coordinates, yielding the digit chain of Section 2. Give a tensor coefficient weight $Bt$ plus the sum of the primal indices minus the sum of the dual indices. Expanding the action verifies strict raising for $u-1$, including inverse transposes on dual slots. The determinant residue equations are field characters. Principal parts in $1+\mathfrak m$ use the filtration by $1+\mathfrak m^t$ as before.

To lift field factors of a residue torus, use monic lifts over $R$ of a tower over $k$ for each field $E$. The resulting finite free algebra has residue $E$ and nilpotent ideal generated by $\mathfrak m$. Lift the multiplicative representatives by $z^{|E|}=z$. Tensor products split by lifting the residue idempotents. Lift a basis in each residue summand to the corresponding idempotent summand as in Section 4.1. Their union is an invertible basis matrix by reduction over the local ring, proving that each summand is free. Use the trace of multiplication on the free algebra. Trace duality holds since the trace matrix is invertible modulo $\mathfrak m$. For a summand $S$ with residue $E'$, each layer is
$$
\mathfrak m^t S/\mathfrak m^{t+1}S
\simeq(\mathfrak m^t/\mathfrak m^{t+1})\otimes_k E'
$$
by freeness. Choose lifts $b_{tj}\in\mathfrak m^t$ of a $k$-basis of that ideal layer. These bases can be found by scanning additive generators and testing independence by the prime-field spans of their products with a basis of $k$. Every element of $S$ has a unique expansion $\sum_{t,j} b_{tj}[z_{tj}]$ with $z_{tj}\in E'$, by subtracting successive layers. Multiplication by a lifted field unit acts on these digits by its residue. This proves the equivariance needed in Section 4.2. For dense words the product of the degrees of the slot fields over $k$ is bounded by the product of the respective slot ranks, even for a variable number of explicitly listed slots. The projected tests and hence the signed count follow. $\square$

## 9. Higher classes in the Lazard range

**Theorem 3.** Fix $c\ge 2$. For two presentations as in Theorem 1, let $N$ on each side be the quotient by $\gamma_{c+1}$, where $\gamma_1$ is the whole group and $\gamma_{i+1}=[\gamma_i,\gamma_1]$. The following language is in $\mathrm{SPP}$. Both quotients must be finite, and their products of Sylow subgroups at primes $p>c$ must be isomorphic. In particular this tests abstract isomorphism on presentations promised to define finite groups of class at most $c$ with all prime divisors larger than $c$. The exponents can be arbitrary.

**Proof.** Write $A$ for the abelianization computed from exponent sums. The commutator induces a surjection
$$
A^{\otimes j}\longrightarrow\gamma_j(N)/\gamma_{j+1}(N)
$$
by left-normed brackets. Indeed commutators on the successive quotients are additive in both variables by the product identities, with $[\gamma_i,\gamma_j]\subseteq\gamma_{i+j}$, and simple iterated commutators generate each layer. Thus finiteness of $A$ is necessary and sufficient. Every prime divisor of $|N|$ divides $|A|$. For each prime $p>c$ dividing at least one of the two abelianization orders, take $b$ to be $c$ times the larger valuation of those two orders at $p$. Each successive layer on the $p$-part is killed by $p^{b/c}$, so the exponent of the Sylow $p$-subgroup divides $p^b$. The groups $N$ are direct products of their Sylow subgroups by finite nilpotence.

Use the equivalence between finite $p$-groups and finite Lie rings of $p$-power order in class at most $c<p$ from [An effective version of the Lazard correspondence](https://www.sciencedirect.com/science/article/pii/S0021869311007009). The group law on a Lie ring is the truncated Baker–Campbell–Hausdorff polynomial. Integer powers correspond to additive multiples, so the exponent bound on the group translates to a Lie ring over $R=\mathbb Z/p^b\mathbb Z$. All denominators in the degree-at-most-$c$ Lie formula are units in $R$. For example, in Dynkin's formula they divide products of factorials and positive integers at most $c$.

Construct the free class-at-most-$c$ Lie ring over $R$ on the presentation generators. Take all bracketed words of lengths $1$ through $c$ as module generators with formal concatenation by a bracket and zero above length $c$. Impose alternation on single words, skew symmetry on pairs and Jacobi on triples. Close these relations under brackets with words on either side. Bilinearity and trilinearity ensure the identities on arbitrary elements and evaluation on any tuple in any Lie ring of the stated type gives the universal property. Evaluate the straight-line relators using the truncated group law, negatives and integer multiplication, and quotient further by the Lie ideal generated by their values. Call the resulting ring $L$.

For any finite $p$-group $B$ of class at most $c$ and exponent dividing $p^b$, maps from the group attached to $L$ into $B$ correspond naturally to tuples in $B$ satisfying the presentation. The correspondence follows by applying the Lie equivalence to $B$ and using the imposed relations. The same tuples parametrize maps from the Sylow $p$-subgroup of $N$ to $B$, since maps to $B$ kill $\gamma_{c+1}$ and all other primary factors. Both representing groups belong to this category. Applying the bijections to their identity maps gives mutually inverse isomorphisms. Consequently the two Sylow subgroups are isomorphic exactly when their computed Lie rings are isomorphic.

For fixed $c$ the number of words, identities and bracket contexts of lengths at most $c$ is polynomial in the number of generators. Ideals are generated additively by the given relations and their iterated brackets in these contexts, since each additional bracket raises minimum length by at least one. Thus all quotients use polynomial-size additive presentations and Smith coordinates. Each straight-line instruction evaluates a fixed polynomial or scalar multiplication modulo $p^b$, of polynomial bit cost. Apply Theorem 1 to the bracket arrows and take the product of the signed gaps over the indicated primes. $\square$

This adds arbitrary exponents to the range where [Grochow and Qiao](https://arxiv.org/pdf/2306.16317) use the Lie correspondence for exponent-$p$ groups. The present bound is a signed counting bound. It gives no tensor dimension bound for a many-one reduction.

## 10. Consequences and limits

In the finite-field case a common field automorphism may be allowed. In the additive formulation simply permit a common isomorphism of the named coefficient field and impose all action arrows. Alternatively, for a specified common field with absolute degree $d$, transform one input by each of the $d$ powers of prime-field Frobenius. For determinant conditions prescribe the determinant of the linear part in the given bases after the twist. If $w_j$ is the zero-one gap for the $j$th transformed comparison, nonemptiness has gap $1-\prod_{j=0}^{d-1}(1-w_j)$. The sum $\sum_j w_j$ counts the number of admissible twists in $\mathrm{GapP}$. This counts field automorphisms admitting a comparison, regardless of how many linear lifts each has.

Under the polynomial-time Turing convention of [Grochow and Qiao, Definition 3.1](https://arxiv.org/pdf/1907.00309#page=8), all problems with such a reduction to the comparisons above inherit the same signed decision bound. For each claimed oracle answer multiply by the corresponding gap or its complement. An erroneous answer makes the entire transcript sum vanish. This is the classical lowness property of [Fenner, Fortnow and Kurtz](https://doi.org/10.1016/S0022-0000(05)80024-8). It applies also to the explicit finite-module and free-module versions of the tensor classes studied in [Grochow, Qiao, Stange and Sun](https://arxiv.org/pdf/2611.00735#page=1).

These consequences concern integer-valued gaps. They do not give polynomial-time evaluation of a gap, a characteristic-changing reduction as in [Grochow and Qiao, Question 10.6](https://arxiv.org/pdf/1907.00309#page=49), or a special-linear to ordinary tensor reduction as in [Chen et al., Question 1.9](https://arxiv.org/pdf/2306.03135#page=10). For $c>2$ the Lie correspondence used here leaves out the primes $p\le c$. General isomorphism of succinctly presented finite groups is outside these results.
