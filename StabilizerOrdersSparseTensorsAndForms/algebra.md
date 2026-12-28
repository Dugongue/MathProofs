# Stabilizer quotients, classical forms and nilpotent structures

## 1. A unique optimum for large unipotent extensions

Let $k$ be an explicitly presented finite field of characteristic $p$. Use the dense simultaneous tensor model of [Ganz, Theorem 1.1](https://hexagonmath.org/pdf/2612.09926v1), including simultaneous determinant constraints. Denote the source stabilizer with homogeneous constraints by $H$, the target stabilizer by $H'$, and the comparison set by $X$. If $x\in X$ then $X=xH$ and $H'=xHx^{-1}$. Write $O_p(H)$ for the largest normal $p$-subgroup. It exists since products of normal $p$-subgroups are normal $p$-subgroups.

**Theorem 1.** Fix a polynomial bound $B\ge1$ in the input length. Suppose that on positive instances
$$
             H/O_p(H)\ \text{contains an abelian subgroup of index at most } B .
$$
Then comparison admits a polynomial-time witness predicate with a polynomial-range score and a unique highest-scoring witness on positive instances. There are no witnesses on negative instances. Thus it satisfies the $\mathcal M$ condition and in particular has an EP test. At the optimum one can read the exact order of $H$.

This is an acceptance guarantee on a promise, and an ordinary class inclusion on any uniform family satisfying it. No generators, subgroup, flag or quotient are supplied. There is no bound on the order of the $p$-core. The Sylow subgroups of $H$ need not be normal or few. For example the group of affine transformations of the line over $k$ has normal translation subgroup and abelian quotient. For $|k|>2$ its point stabilizers give $|k|$ distinct conjugates of a complement, and for any prime dividing $|k|-1$ their corresponding Sylow subgroups are also distinct since they have different unique fixed points. The size $|k|$ can be exponential in the presentation length.

We use three specific inputs from [the signed tensor paper, Sections 2, 5, 6, 7 and 9](https://hexagonmath.org/pdf/2612.09926v1).

* A $p$-subgroup of a product of general linear groups has a unique polynomially verifiable code giving generators and order. Membership in $H$ is tested on the generators.
* For a commutative reduced unital matrix algebra $A$, the order of $H\cap A^\times$ and nonemptiness of $X\cap rA^\times$ or $H\cap rA^\times$ have uniquely verifiable calculations, including field data. We need the unsigned uniqueness here. From Section 6 the span of $H\cap A^\times$ is also uniquely verifiable. Indeed among unital subalgebras of $A$ seek the one with the same intersection order but no maximal proper subalgebra of the candidate having the same order. Maximal proper subalgebras have a polynomial list by subfield restriction and identification of equal-degree factors.
* In coordinates adapted to a flag, for two supplied subgroups $P,C$ of its block unitriangular group $U$, one can select a canonical element of $P u C$ for $u\in U$. Section 7 proves this by minimizing successive prime-field digits using the prefix stabilizer. In particular it works for a left coset. We use just this elementary operation from that section in Theorem 1.

All such data use fixed encodings, echelon bases, deterministic tie breaking and unique padding. An input with no nonzero spaces can be handled directly. We give the proof since the relationship between quotient cosets and actual witnesses matters for this conclusion.

### A distinguished abelian subgroup

For any finite group $G$ define $m(L)=|L||C_G(L)|$ on its subgroups. We recall the [Chermak–Delgado subgroup](https://doi.org/10.1515/jgth-2017-0042). Maximal values of $m$ are closed under intersection of the attaining subgroups. Indeed
$$
 m(L)m(J)\le m(L\cap J)m(\langle L,J\rangle)
$$
by the product formula for $L,J$ and for their centralizers, since the product of the centralizers lies in $C_G(L\cap J)$ and their intersection centralizes the join. Also $m(C_G(L))\ge m(L)$, with equality forcing $C_G(C_G(L))=L$. The least maximizing subgroup $D_0$ therefore exists, is characteristic, and lies in $C_G(D_0)$ since that centralizer is also maximizing. In particular $D_0$ is abelian.

If $G$ contains an abelian subgroup of index at most $B$, then $m(D_0)\ge |G|^2/B^2$ and $[G:D_0]\le B^2$. If $O_p(G)=1$, the $p$-primary part of $D_0$ is trivial by characteristicity. In any faithful representation of such a $G$ over $k$ the span $A_0=k[D_0]$ is commutative reduced by simultaneous diagonalization over an algebraic closure. Moreover
$$
                    G\cap A_0^\times=D_0.
$$
Indeed an element of the left side commutes with $C_G(D_0)$ and the double centralizer is $D_0$. This equality will prevent an unintended merger of cosets.

### A subgroup certificate

First describe a scored certificate for $H$ alone. In each named space take the canonical filtration attached to a guessed $p$-subgroup $P\le H$. Start with zero and take the inverse image of the fixed space on each successive quotient. A nonzero quotient has a nonzero fixed vector, by the orbit count modulo $p$. Use deterministic bases and splittings. Let $B_F$ preserve the resulting flags, let $\pi$ be projection onto the diagonal blocks, and put $U=\ker\pi$ on $B_F$. Thus $P\le U$. In the proof denote
$$
         K=H\cap U,\qquad G=\pi(H\cap B_F).
$$
The verifier needs neither $K$ nor $G$ as input.

Guess a commutative reduced unital graded block algebra $A_0$ and $u\in U$. Using the splitting, set $A=uA_0u^{-1}$. Require $A=k[D]$ for $D=H\cap A^\times$, and obtain $d=|D|$. The algebra units have order prime to $p$, and $\pi$ identifies $A$ with $A_0$. Require $u$ to be the canonical element of
$$
                     P u C_U(A_0).
$$
For this operation $C_U(A_0)$ consists of $1+z$ where $z$ runs over the strictly block upper triangular matrices commuting with $A_0$. Its generators are obtained by choosing prime-field bases adapted to successive powers of the strictly upper triangular algebra, and taking one plus the basis lifts. Multiplication is addition in each successive layer, proving generation.

Put $L=G\cap A_0^\times$. We have $\pi(D)\le L$. Guess a nonempty sorted list of $k_0\le B^2$ distinct graded subspaces $R$ of the form $\pi(h)A_0$ for $h\in H\cap B_F$. Here is the exact test and its accompanying lift.

For each primitive field idempotent $e$ of $A_0$ take the first echelon basis vector $v_e$ of $R$ with $v_ee\ne0$. Reject on failure. Set $r_0=\sum_e v_e e$ and require that $r_0$ be invertible and $R=r_0A_0$. When $R=\pi(h)A_0$ the element $\pi(h)^{-1}r_0$ is nonzero on every field factor, so this succeeds. Guess a lift $r\in B_F$ with $\pi(r)=r_0$ and require
$$
                   H\cap r A^\times\ne\varnothing .
$$
Require $r$ to be reduced under left multiplication by $P$, by reducing $r\widehat r_0^{-1}\in U$ where the hat denotes the block diagonal lift. A passing record indeed gives such an $h$. Conversely every such $R$ has a lift before reduction by lifting $\pi(h)^{-1}r_0$ uniquely to $A^\times$ and multiplying $h$ by it. Left reduction preserves the intersection test.

There are exactly $[G:L]$ possible subspaces, since equality of two subspaces means the ratio of their graded representatives lies in $L$. Hence the integer
$$
 W=|P|d k_0\le |K|\,|L|\,[G:L]=|H\cap B_F|\le |H|
$$
is a certified lower bound. Equality forces $H\le B_F$, $P=K$, $\pi(D)=L$ and a full list. In particular $P$ is then normal in $H$.

### Attaining equality and making the code unique

Take $P=O_p(H)$. Its filtration is $H$-invariant, and $K$ is a normal $p$-subgroup containing $P$, so $K=P$. Now $G$ is isomorphic to $H/O_p(H)$ and $O_p(G)=1$. Take the least maximizing subgroup $D_0$ above. Lift it to a complement of $P$ in its preimage by Schur–Zassenhaus, in the normal $p$-subgroup case proved by averaging in [Section 7](https://hexagonmath.org/pdf/2612.09926v1). The lifted subgroup has order prime to $p$. Averaging splittings gives a grading it preserves, so it is $u D_0 u^{-1}$ for some $u\in U$. For $A_0=k[D_0]$ the equality $G\cap A_0^\times=D_0$ shows that the resulting $D$ is this lift. Conjugation by $P$ preserves its validity and reduction of $u$ does too. A full list fits. Thus $W=|H|$ is attainable.

First maximize $W$ with the polynomial-range convention below, then maximize $\log_p|P|$. This forces $P=O_p(H)$ uniquely. At equality, compute $j$ as the number of listed $R$ with $r_0$ commuting with $A_0$. Because $A_0=k[L]$ and $\pi(h)^{-1}r_0\in A_0^\times$, this counts the $L$-cosets in $C_G(L)$. Thus
$$
                 \frac{j}{k_0^2}=\frac{m(L)}{|G|^2}.
$$
Next maximize this fraction, then maximize $k_0$. The least maximizing subgroup $D_0$ is feasible and contained in every maximizing subgroup. These priorities therefore force $L=D_0$, even if there are many abelian subgroups of bounded index. They force $A_0=k[L]$ as well.

Two lifting complements of $L$ are conjugate by $P$. Since both project isomorphically onto $L$, this conjugacy identifies the lifts pointwise over $L$. Hence the two possible splitting matrices differ by precisely the permitted left $P$ and right $C_U(A_0)$ operations. The reduced $u$ is unique. For fixed $R$ consider two valid lifts $r,r'$, with $h\in H\cap rA^\times$ and $h'\in H\cap r'A^\times$. The ratio $\pi(h)^{-1}\pi(h')$ belongs to $L=\pi(D)$. Thus $h'=a h d_1$ for $a\in P$, $d_1\in D$. It follows that $r'=a r c$ for $c\in A^\times$ with $\pi(c)=1$. Injectivity on $A$ gives $c=1$. Left reduction makes the records unique.

### Polynomial scores and a comparison certificate

The number $W$ may be exponential. But $|P|d$ divides $|H|$ because the two factors are coprime subgroup orders. Thus if $W<|H|$ the ratio $|H|/W$ is at least $1+1/B^2$. Write $a=\lfloor\log_2 W\rfloor$, use $C=2B^2+2$, and maximize the pair
$$
                \left(a,\left\lfloor C W/2^a\right\rfloor\right).
$$
It distinguishes equality from every smaller $W$ since within a common dyadic interval the unrounded second coordinates differ by at least $C/B^2$. For $j/k_0^2$ use its rank among all $1\le k_0\le B^2$ and $0\le j\le k_0$, allowing equal fractions the same rank. Every priority now has polynomial range, and there are constantly many priorities. Mixed radix gives one polynomial-range score.

Take both source and target subgroup certificates, with their scores as successive priorities. Append a sorted list of $k_0$ distinct graded subspaces as above, now using maps from source to target, requiring equal flag dimensions and replacing $H$ by $X$ in the intersection test. Each lift must carry the source flags to the target flags. Reduce on the left by the guessed target $P'$. Use the source $A$ throughout. For rectangularly labelled maps the matrices are square in the chosen source and target bases, so the same graded test applies.

Any passing list witnesses nonemptiness of $X$. On a positive input, optimal subgroup certificates are available on both sides. Every $x\in X$ carries $O_p(H)$ to $O_p(H')$ and the prescribed flags to one another. The projected comparisons form a translate of $G$, so precisely $k_0$ subspaces occur. Every one has a lift by the earlier construction. Two lifts over the same graded record differ on the left by $P'$ by the same ratio argument with $x^{-1}x'\in H$. This proves existence and uniqueness at the optimum. The [unsigned score lemma](../UniqueScoresAndIsomorphism/structure.md#2-turning-the-last-nonempty-row-into-a-power-of-two) gives EP. $\square$

In particular an abelian subgroup of polynomial index may occur only **after** removing a hidden normal $p$-subgroup. If $N$ is any such normal subgroup, the image of the abelian subgroup of $H/N$ in $H/O_p(H)$ still has index at most $B$.

## 2. A second criterion using Sylow subgroups in the quotient

**Theorem 2.** Suppose on positive inputs that for every prime the number of Sylow subgroups of $H/O_p(H)$ is at most a specified polynomial $B$. Then comparison admits EP acceptance. This includes nilpotent quotients with arbitrarily large nonabelian Sylow subgroups.

**Proof.** We use [the scaled count and scale-removal lemma](../PowerCountsAndWitnessSeparation/structure.md#4-removing-the-scale-when-the-exponent-is-accessible). It suffices to obtain a GapP value $2^{(m+1)\Omega(|H|)}$ on positives, where $m$ is the known witness length in the scaled count and $\Omega$ counts prime factors with multiplicity. Multiplying by the supported signed decision ensures both signs vanish separately on negative inputs.

We recall how to use a bounded score with a unique optimum in a signed sum. Write $u_i$ for the count of score-$i$ codes and $v_i$ for their sum of polynomial-bit weights. Then $\sum_i v_i\prod_{j>i}(1-u_j)$ returns the optimum weight. A lower term has a zero factor from the optimum. This identity still works when a code's validity is a signed bit. Include one signed factor for validity in each sum. Products of polynomially many factors and sums over polynomial-length words admit GapP representations. A fixed number of nested uses remains polynomial. Off the promise all clocks and bit-length bounds must still be enforced.

Every Sylow $p$-subgroup of $H$ contains $O_p(H)$, so these Sylow subgroups correspond bijectively to the Sylow $p$-subgroups of the quotient. Guess a sorted nonempty list of at most $B$ distinct $p$-subgroups of $H$ of the same order, and an additional $p$-subgroup contained in all of them. Use the unique codes of Section 5 of the signed tensor paper. Maximize first the common order exponent, then list length, then the order exponent of the additional subgroup. The first two priorities yield the full list of Sylow $p$-subgroups. Their intersection is the $p$-core by normality and maximality. This forces the final code as well. Its bits are thus available by the signed identity.

Form its intrinsic filtration as in Theorem 1. By [the associated graded section tests of Section 7](https://hexagonmath.org/pdf/2612.09926v1), the projected group $G\simeq H/O_p(H)$ admits signed membership and signed bits of intersection orders with commutative reduced algebra units. For small primes and the characteristic, Section 5 supplies unique subgroup codes tested by membership of generators in $G$. For a larger nondefining prime $\ell$, Section 6 supplies the following substitute. Guess a commutative reduced unital algebra $A$ in echelon form. Take the $\ell$-primary group $T$ of $G\cap A^\times$ and require $A=k[T]$ using the maximal proper subalgebra tests. This is a signed bit and gives $|T|$. Every Sylow $\ell$-subgroup occurs once since these groups are abelian and their spans are reduced. Smaller subgroups are harmless.

Use the uniquely verified sorted factorization of the ambient order. At each prime maximize the common order exponent and length of a sorted list of at most $B$ different codes of that order. Each maximum is unique and yields the valuation of $|G|$. These computations can be done in parallel, using the earlier signed bits on truthful prefixes of guessed computations. Add the exponent of the $p$-core to the sum of the valuations. This gives $\Omega(|H|)$ and the required weight. The construction uses only a constant number of layers of signed substitution and polynomially many primes. $\square$

## 3. Form constraints and representations

The preceding results apply to simultaneous tensor comparisons subject to arbitrary fixed or transported bilinear forms, including alternating forms, by appending the forms as tensors. For unitary comparisons a Hermitian form has one Frobenius-twisted slot. Use the character tests for twisted slots in [Section 10 of the signed tensor paper](https://hexagonmath.org/pdf/2612.09926v1). On a commutative reduced algebra, diagonalized slot characters are raised to the prescribed field power. This retains the unique transcripts for intersection orders and translate nonemptiness. The acting matrices are still the original ones. Ordinary determinant prescriptions give the special groups where these are defined by determinant one.

In characteristic two a quadratic form must retain its square terms. More generally, for a vector-valued quadratic form $Q:V\to W$ represented by its homogeneous coefficients, take the space $E$ of $W$-valued bilinear maps and the subspace $J$ of alternating maps. The surjective linear map $E\to\operatorname{Quad}(V,W)$ given by $a\mapsto (v\mapsto a(v,v))$ has kernel $J$, as is seen from diagonal and mixed coefficients. The comparison of two forms is exactly comparison of their affine fibers $a+J$. Encode an affine fiber by the linear subspace
$$
          \{(t,ta+j):t\in k,\ j\in J\}\ \le k\oplus E .
$$
Give this space a new named domain with a chosen basis, and include its two coordinate projections as tensors, fixing the scalar line by a marked unit. A comparison of the original data that carries the subspaces to one another determines a unique map on the new domain by injectivity of the joint projections. Hence this conversion preserves the comparison set bijectively and the stabilizer up to isomorphism. It covers orthogonal constraints including the full quadratic condition in characteristic two. All array sizes are polynomial.

Consequently these variants have the [supported signed test](../UniqueScoresAndIsomorphism/structure.md#4-where-cancellation-enters) and the [scaled positive count](../PowerCountsAndWitnessSeparation/structure.md) without a stabilizer promise. Theorems 1 and 2 give their respective improvements on the stated stabilizer families. This argument uses neither a distribution on inputs nor an average-case inference.

## 4. Why nilpotence of the input does not suffice

A nilpotent input need not have a nilpotent stabilizer. The zero multiplication algebra on $\mathbb F_p^d$ and the elementary abelian group of rank $d$ both have automorphism group $\mathrm{GL}_d(p)$. Its number of Sylow $p$-subgroups is the number of complete flags,
$$
                  \frac{\prod_{i=1}^d (p^i-1)}{(p-1)^d} ,
$$
as follows from the flag count. Indeed the upper unitriangular group is Sylow by the order formula, its successive fixed spaces recover its flag, and its normalizer is the flag stabilizer. This grows faster than any polynomial in $d$ for fixed $p$. For groups given by **full multiplication tables**, the [permutation coset argument](../UniqueScoresAndIsomorphism/structure.md#3-applications-to-permutations) already gives $\mathcal M$ for arbitrary groups. The size parameter matters.

Here is a more precise comparison for compact data. For earlier reductions see [Grochow and Qiao](https://arxiv.org/abs/1907.00309) and [their linear-length reductions](https://arxiv.org/abs/2306.16317). For quadratic isometries in characteristic two see [Ganz](https://hexagonmath.org/pdf/2612.01549v1). We give all details needed for the count and the field change.

**Theorem 3.** The following decision problems are polynomial-time many-one equivalent. The statement works uniformly in the prime $p$ and also for each fixed $p$.

1. Ordinary three-tensor comparison over explicitly presented finite extensions of $\mathbb F_p$.
2. Ordinary three-tensor comparison over $\mathbb F_p$.
3. Isomorphism of commutative associative $\mathbb F_p$-algebras given by structure constants with $J^3=0$ and $\operatorname{Ann}(J)=J^2$.
4. Isomorphism of the following compactly presented groups of class two. Use $\mathbb F_p$-spaces $M,N$ and a bilinear map $\theta:M\times M\to N$ specified by its table of coefficients. Require $\theta-\theta^{\rm op}$ to have zero common radical and span $N\ne0$. The group law is
$$
                  (v,z)(w,t)=(v+w,z+t+\theta(v,w)).
$$

The groups have center equal to the derived subgroup and have exponent $p$ for odd $p$, exponent four for $p=2$. In particular EP membership for all groups in this presentation is equivalent to EP membership for ordinary three-tensors in that characteristic. We give an explicit fiber size for both forward reductions.

### Returning to three tensors

Bilinearity gives associativity in the group law. Its commutator is $\theta-\theta^{\rm op}$ and its powers follow from the binomial coefficient $\binom n2\theta(v,v)$. In characteristic two the square map $Q(v)=\theta(v,v)$ has nonzero polar form, so the exponent is four. Every group isomorphism induces linear maps on $M$ and $N$ identifying the commutator, and also the square map when $p=2$. Conversely, after such identifications the difference of the two cocycles is symmetric, and has zero diagonal in characteristic two. It is of the form $f(v+w)-f(v)-f(w)$, by taking half its diagonal in odd characteristic or the strictly upper triangular quadratic expression in characteristic two. This gives the desired isomorphism by a central displacement. The remaining freedom is precisely $\operatorname{Hom}(M,N)$, since any two displacements differ by an additive map.

For odd $p$ comparison is therefore comparison of bilinear maps with the same basis change in both arguments and arbitrary output change. For $p=2$, take the subspace of scalar quadratics obtained by composing $Q$ with all linear functionals on $N$. The corresponding map from $N^*$ is injective by the commutator spanning condition and polarization. Thus carrying these subspaces to one another is equivalent to comparison with arbitrary output change. Take their full preimages under the equivariant diagonal map from scalar bilinear forms to scalar quadratics. This gives the equivalent congruence problem on spaces of bilinear forms including every alternating form. Choosing bases turns that problem into the same bilinear map comparison, since independent components permit the free output change.

For any such bilinear map $b:V\times V\to W$ with spanning image, make the associative algebra $V\oplus W$ by this multiplication, with $W$ annihilating everything. Its square is $W$, so algebra isomorphism induces exactly comparison on the quotient and square, and every comparison extends. For this algebra or the algebra in item 3, adjoin a unit. Its old ideal is precisely the set of nonunits by nilpotence. Two finite-dimensional associative unital algebras have equivalent multiplication tensors under three independent maps exactly when isomorphic. Indeed if $h(xy)=f(x)g(y)$, then $h(x)=f(x)g(1)=f(1)g(x)$. The two constant factors are units by bijectivity of the corresponding multiplication operators. Therefore $x\mapsto h(1)^{-1}h(x)$ is an algebra isomorphism by substitution. This proves the reverse reductions.

### Making field linearity intrinsic

View a three-tensor as a bilinear map $T:U\times V\to W$ over $E=\mathbb F_{p^e}$ with independent changes of basis. Use its image span as $W$ after comparing dimensions and retaining the original output dimension check. Every comparison on this restriction extends by a basis completion. Handle zero tensors directly. The following fiber formulas refer to this restricted comparison. Write $F=\mathbb F_p$ and use six ordered $F$-spaces
$$
         D_1=U,\quad D_2=V,\quad D_3=E,\quad D_4=D_5=D_6=F.
$$
On their sum specify the following pairwise products in **separate** output summands. In increasing index order use the original $T$ on $(1,2)$, scalar multiplication on $(1,3)$ and $(2,3)$, and on $(3,j)$ for $4\le j\le6$ use $(a,t)\mapsto \lambda_j(a)t$. If $e>1$ take
$$
 \lambda_4(a)=\operatorname{Tr}(a),\quad
 \lambda_5(a)=\operatorname{Tr}(\alpha a),\quad
 \lambda_6(a)=\operatorname{Tr}((1+\alpha)a)
$$
where $\alpha$ generates $E$ over $F$. For $e=1$ take all three equal to the identity on $F$. The output sum is denoted by $Z$. These edges span $Z$, and every input block has an injective map to the space of products against the other blocks. Fill reversed orders by symmetry for algebras and by alternation for group commutators.

For comparisons preserving each block, write $f,g,c$ for the first three maps. The scalar edges imply $f(au)=c(a)c(1)^{-1} f(u)$, and likewise for $g$, by setting $a=1$ to eliminate the output map. Since $U\ne0$, the additive map $\sigma(a)=c(a)/c(1)$ is multiplicative, hence a field automorphism. The last three edges preserve the kernels of $\lambda_j$. For $e>1$, invariance of trace under $\sigma$ and nondegeneracy of the trace pairing show first that $c(1)\in F^\times$, then that $\sigma^{-1}(\alpha)$ and $1+\sigma^{-1}(\alpha)$ lie respectively on the lines of $\alpha$ and $1+\alpha$. Independence of $1,\alpha$ forces $\sigma(\alpha)=\alpha$. Thus $f,g$ are $E$-linear. The map on the original output is also $E$-linear since the products span it and scalars can be moved into the first argument. All other output maps are forced. Each original comparison has $(p-1)^4$ lifts at this stage, for $c(1)$ and the three line scalars.

### Recovering the blocks without labels

For each block $D_a$ use two distinct indices $i$ of type $a(i)=a$, twelve indices in total. Take spaces $Y_i$ of dimensions
$$
 y_i=\dim Z+13+\sum_{j<i}y_j.
$$
This is linear in $\dim Z+1$ because the number of indices is fixed. Put
$$
 S=\bigoplus_a D_a\oplus\bigoplus_iY_i,\qquad
 M=S\oplus\bigoplus_i F x_i,\qquad
 N=Z\oplus\bigoplus_i (D_{a(i)}\oplus Y_i)_{\rm out}.
$$
Use the previous edges on $S$ with the $Y_i$ in their radical. Add the product of $s$ with $x_i$ given by the projection $p_i(s)$ onto $D_{a(i)}\oplus Y_i$ in the indicated output copy. Set all marker-marker products to zero. Again fill reverse products by symmetry or alternation. Denote the resulting pairing by $\beta$. It spans $N$ and has zero radical, by testing first against each $Y_i$ and then against each $x_i$.

For algebras take $J=M\oplus N$ with multiplication $\beta$ and $N$ annihilating everything. For groups take $\theta$ equal to the specified forward products only, zero in the reverse direction and on every other pair of input summands. Then the commutator pairing is the alternating $\beta$.

In both cases $S$ is exactly the set of vectors of multiplication rank at most $\dim Z+12$ for $\beta$. Indeed an element with nonzero marker coefficient has rank at least the corresponding $y_i$ by testing against $Y_i$. The restricted product on $S$ has image span $Z$ and radical $R=\bigoplus_iY_i$. In the induced pairing $R\times (M/S)$, the rank on $R$ of a marker combination is the sum of the dimensions $y_i$ for its nonzero coefficients. Distinct subset sums recover every marker line in $M/S$. Intersecting kernels of all other markers on $R$ recovers $Y_i$. The product with marker $i$ on $S$ modulo $Z$ identifies $\ker p_i$. In $S/R$ this recovers the complement of the associated block, hence by intersections every block. The previous analysis now applies to the quotient, with all edge output summands forced as spans of the individual pair products.

The full map on $S$ must have the prescribed block maps modulo $R$, together with arbitrary $B_i\in\mathrm{GL}(Y_i)$ and arbitrary additions $C_i:D_{a(i)}\to Y_i$. Indeed invariance of $\ker p_i$ excludes additions from any other block. A marker goes to $t_i x_i+s_i$ for $t_i\ne0$ and $s_i\in S$ in target coordinates. The vanishing of products between distinct markers implies $p_j(s_i)=0$ whenever $j\ne i$, by projecting to output $j$. Since each type occurs twice, this forces $s_i\in Y_i$. Thus these shifts make no contribution against $S$. The maps on the additional outputs are uniquely determined by $t_i$ and the induced maps on $S/\ker p_i$.

For a symmetric product in odd characteristic the marker square forces $s_i=0$. In characteristic two the symmetric square places no condition. For groups at odd $p$ there is no further restriction. At $p=2$ the group square of the image of $x_i$ has component $t_i s_i$ in output $i$, forcing $s_i=0$. With this condition the original forward products themselves are preserved in characteristic two, so all needed square identities hold. Each remaining choice gives an invertible comparison by substitution.

Consequently for $m=\dim_F M$, $n=\dim_F N$, $d_a=\dim_F D_a$, every original comparison has precisely
$$
 p^{mn}(p-1)^{16}
 \prod_{i=1}^{12} |\mathrm{GL}_{y_i}(p)|\,
                 p^{(d_{a(i)}+\epsilon)y_i}
$$
lifts. Here $\epsilon=1$ for algebras in characteristic two and groups in odd characteristic, and $\epsilon=0$ otherwise. The first factor counts arbitrary shears from $M$ to $N$ in the algebra case and the additive displacement freedom in the group case. This proves Theorem 3. $\square$

The factor is computable from the dimensions and the prime without knowing any automorphism order. For self-comparisons the original stabilizer is a quotient of the new stabilizer, with kernel of exactly this order. Even a rigid original comparison produces large general linear groups on the added spaces. This explains why passing to nilpotent objects alone does not justify a Sylow bound on the comparison stabilizer. The equivalence gives no unconditional EP conclusion for all compact class-two inputs.
