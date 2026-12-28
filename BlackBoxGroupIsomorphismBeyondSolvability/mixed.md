# Joint comparison across arbitrary characteristics

## Theorem 1

Let $D=\prod_i\mathrm{GL}(V_i)$, with each $V_i$ over its own explicitly given finite field $k_i$. Charge all dimensions, field descriptions and test inputs. An element test specifies $X\subseteq D$, promised empty or a translate $xH$. Membership can itself be a fixed signed bit. The following are sufficient for a uniform signed nonemptiness bit.

* For each $i$ of dimension $d_i>0$ and each $1\le j\le d_i^2$, supply a model of the degree $j$ extension of $k_i$ and a generating list of its multiplicative group. For polynomially bounded characteristics this input can be dropped.
* There is no common-characteristic requirement, and no splitting assumption on $H$.

With no supplementary input the result is in promise $\mathrm{SPP}/\mathrm{poly}$. The advice depends on length only. Here one unit of signed mass means an integer sum of signs over polynomial-length strings equal to one. All sums have polynomial-time verification, relative to the indicated oracles. A false claimed signed bit has a private factor of weight zero, by using the bit for yes and its complement for no. Impose polynomial caps on every transcript.

We use previously established lemmas from *Matrix cosets from tests on products of fields*, Sections 1–3, and *Group-structured witnesses and canonical coset representatives*, Sections 2–3. We give the details of how they fit together because one large prime can be defining in some factors and nondefining in others. The dimensions of the additional representations below explain the square in the hypothesis.

1. Field products can be split in signed coordinates. Factorization witnesses for integers and finite-field polynomials are the sorted complete factorizations, verified by multiplication and primality or irreducibility. In a commutative reduced algebra, split on a basis of the subspace fixed by ground-field Frobenius. Its elements separate the primitive idempotents. To identify two fields of equal absolute degree one can select an element generating the first as a field, factor its minimal polynomial in the second, and take the first root in the sorted list. For a field generator sum generators for its maximal prime-power subdegrees, each selected outside its sole maximal proper subfield. A Frobenius fixing the sum induces differences in the prime field by coprimality. A nonzero such difference requires order divisible by the characteristic on that subfield, possible for at most one summand. Thus all differences vanish. When the characteristic $p$ is small the lists can instead be constructed in each encountered field. In absolute degree $s$ use all nonzero values of monic polynomials of degree $e$ at a field generator for least positive $e$ with $p^e>s^2$, enumerating the entire unit group if $e\ge s$. See [Lu, Wan, Wang and Zhang, Lemma 7 and Theorem 8](https://arxiv.org/pdf/1303.3449#page=5).
2. In a solvable group with a fixed ordered generating list, there is a preferred prime cyclic series with signed digit access. Every subgroup has a unique pivot code. To recall the mechanism, take successively the first nonzero digit among elements vanishing at earlier digits, normalize it to one, and clear the later pivots by multiplication on the right. A first discrepancy between two reduced rows contradicts the pivot positions. Check leading digits and sift powers and conjugates through later rows. A generated subgroup can be built by inserting failed sifts at missing pivots, then clearing. Right multiplication also clears an arbitrary element at the pivots, uniquely within its orbit. For an arbitrary coset test sum over cleared points and strict ascending chains from the clearing subgroup to subgroups of the translated test, with sign alternating by chain length. Appending or removing the full translated subgroup cancels unless the initial subgroup is full. This gives signed access to its order, generators and a point if nonempty. The ambient series in this argument is prescribed from the ordered list, by successive derived groups with deterministic queues for normal closure, then adjoining generators from the bottom and refining cyclic steps. Guess and check each prime step by unique tail expressions and nonmembership, then replay the prescription using the resulting subgroup operations. The first invalid tail step has zero total weight.

## 1. Coding every prime subgroup

Put $n=\sum_i d_i$. For every prime $a$ we need one verified description of each $a$-subgroup $P$ of $D$, inclusion and conjugation tests, and exactly one representative of every right $P$-orbit on $D$. For $a\le\max(2,n)$ use the small-prime construction of the matrix lemma. More explicitly, the defining factors use adapted bases for the successive fixed-space flag. In every nondefining factor the construction in Section 3 of that lemma splits over the field containing the required $a$-power roots, uses the intrinsic trees of cyclic rotations on the isotypic spaces and scalar digits on their leaves, and clears columns under rotations and leaf scalars. Form a single pivot list on the concatenated digit systems. Require rational rows, verify the pivot code and recompute the intrinsic data from its projections. The cleared representatives are rational since the final clearing changes the starting rational element by a rational subgroup element. The bound on $a$ is polynomial and is independent of the characteristics.

For $a>\max(2,n)$ use the following joint overgroup $W=\prod W_i$.

* In a defining factor take the successive fixed-space flag of $P_i=\operatorname{pr}_iP$ on $V_i$ and its quotients. An $a$-group in characteristic $a$ has nonzero fixed vectors on each nonzero module, for example by counting vector orbits. Choose echelon adapted bases. Take $W_i$ to be the full kernel on the graded pieces inside the flag stabilizer. Elementary upper block transvections on a prime-field basis generate it in a fixed order.
* In a nondefining factor $P_i$ is abelian. Indeed over the algebraic closure a nonlinear irreducible constituent would have a nontrivial projective $a$-group as image. A central element of order $a$ in this projective image lifts to a nonscalar matrix with scalar $a$-th power. Its eigenspaces are permuted by scalar rotations, nontrivially by irreducibility. There must be at least $a$ of them. Complete reducibility now gives the claim. Take $A_i=k_i[P_i]$ and $W_i=A_i^\times$. The algebra is a product of fields by simultaneous diagonalization. Each field degree is at most $d_i$ by faithfulness. Use the supplied lists transported by the fixed field identifications, with canonical ordering.

In either case the structure is intrinsic to $P_i$. Guess the structures in echelon form and a single subgroup code in the resulting generated solvable group $W$. Verify the code, its prime-power order, and equality of the proposed structures to those recomputed from its rows. This includes projections of order one. In particular a subgroup that couples different kinds of factors has its own code. Inclusion and conjugacy checks use the actual rows, testing membership in the other overgroup before sifting.

To reduce $g$ modulo $P$ first find a canonical $r$ in $gW$. In a defining factor clear each block of columns against the earlier blocks on the first independent rows of their span. In a nondefining factor the space $g_iA_i$ is intrinsic. For each primitive idempotent $e$ take the first nonzero $u e$ for $u$ in the echelon basis of this space. Their sum belongs to $g_iA_i^\times$ since every field component is nonzero after pulling back by $g_i$. Finally reduce $r^{-1}g$ modulo $P$ in $W$ and multiply by $r$ on the left.

## 2. Prime counts and a single normalizer step

For a subgroup $Y$ with a signed test in this matrix product, we can form the gaps
$$
 A_{a,j}(Y)=[j=\nu_a(|Y|)]\,|Y|_{a'},
 \qquad h_{a'}=h/a^{\nu_a(h)} .
$$
Sum over $a$-subgroups $T$ of order $a^j$ in $Y$, and flags $F=(T=T_0<\cdots<T_b)$ of such prime-power subgroups in $Y$ with all terms normal in the last. Take sign $(-1)^b$ and one reduced representative for a right $T$-orbit in the joint normalizer $J_F$ in $Y$. At fixed $T$ each orbit of flags under $N_Y(T)$ has unsigned mass $[N_Y(T):T]$. Apply [Steinberg's matching, Proposition 3.1](https://arxiv.org/pdf/2303.07882#page=4). If the last term is not Sylow in $J_F$, append a Sylow subgroup there containing it. This is unique on flag orbits. If it is Sylow and $b>0$, delete it. It must be Sylow in the preceding joint normalizer, since a larger $a$-group there containing it has a strictly larger normalizer of it by the normalizer condition. Thus only singletons with $T$ Sylow in $Y$ remain. Summing their masses proves the formula. If $Y=H$, add an independent representative of a right $T$-orbit on $X$ to obtain the square on a positive instance. Guess this representative first in each summand to implement the test of $H$ using $x h\in X$ after checking $x\in X$.

Fix a large prime $\ell>\max(2,n)$ and a coded $\ell$-group $P\le H$. Put $N=N_H(P)$. We require the same prime counts for $N/P$. Use $W$ from Section 1 for $P$. In the defining factors take the diagonal actions on the successive flag quotients. Elsewhere take conjugation on $M_i=\operatorname{End}_{A_i}(V_i)$. The normalizer preserves the flags and algebras. The joint kernel in $N$ is
$$
 K=N\cap W\ \supseteq P,
$$
since the commutant of $M_i$ is $A_i$, directly by decomposing into vector spaces over its constituent fields. Compute $|K|$ by the solvable selector in $W$. No equality between $K$ and $P$ is needed.

The image $Y=N/K$ has a signed membership test. Lift graded matrices block diagonally. For a trial map $\phi$ on $M_i$ solve
$$
 r m=\phi(m)r \qquad(m\text{ in a basis of }M_i).
$$
If an invertible solution exists, the source and target systems are isomorphic semisimple modules. Starting at zero, take equivariant projections onto the kernel and along the image of a partial solution, by linear equations. The kernel and a complement to the image are isomorphic by cancellation. A map between them extends by zero, so sandwiching some basis solution by these projections gives a nonzero map between them. Adding it increases rank. Reject failures and verify the final invertible solution. The possible lifts form precisely $rW_i$. Test whether the product coset of lifts meets $N$ by the solvable selector on $W$ with the actual normalization and $H$ tests. Consequently, with $c=|K|/|P|$,
$$
 A_{a,j}(N/P)= c_{a'} A_{a,j-\nu_a(c)}(Y)
$$
with negative indices interpreted as zero. Apply only the flag sum to $Y$, with its own dimension cutoff. Its individual dimensions are at most $d_i^2$ over the corresponding fields, and no further normalizer step is used.

## 3. Exact normalization

Let $\Pi$ consist of the prime divisors of $|D|$ with 2 adjoined, $t=|\Pi|$, and $\Lambda$ the large primes in it. Use the general linear order formula. Write $h=|H|$ on a positive instance. For $a\notin\Lambda$ use the squared count above with label $j$, denoted $F_a(j)$. For $\ell\in\Lambda$ use label $(j,v)$ with $v\mid |D|$ prime to $\ell$. Sum over coded $P\le H$ of order $\ell^j$ and a reduced right $P$-orbit representative $x\in X$, again using $x$ to test $H$. Multiply each contribution by
$$
 \prod_{a\in\Pi} a^{\nu_a(v)} A_{a,\nu_a(v)}(N_H(P)/P).
$$
Call the result $F_\ell(j,v)$. The product forces $|N_H(P)/P|=v$, hence $P$ is Sylow, and then contributes $v^t$. There is one surviving label for each prime. Write $z_a=h_{a'}$. The corresponding values are
$$
 z_a^2 \quad(a\notin\Lambda),\qquad
 z_\ell^2 v^{t-1}\equiv v^{t+1}\pmod\ell\quad(\ell\in\Lambda),
$$
since there are $z_\ell/v$ Sylow subgroups, congruent to one modulo $\ell$. These equations apply also when the relevant Sylow subgroup is trivial. All local counts vanish for empty $X$.

For clarity, here is the integer correction. For a joint label $\lambda$ predict $h$ by $\prod_a a^{j_a}$, with $j_a\le\nu_a(|D|)$, and require $v_\ell\mid z_\ell$ using the predicted $z_\ell$. The product $S_\lambda$ of local gaps is supported on the true label with predictable weight $m_\lambda=\prod_a z_a^2\prod_{\ell\in\Lambda}v_\ell^{t-1}$. Every such weight divides $M=\prod_{a\in\Pi}a^b$ for $b=(1+\lceil\log_2|D|\rceil)(2t+t^2+1)$. Put
$$
 Z_a=(\sum_j F_a(j))^{a-1},\qquad
 Z_\ell=\sum_{j,v} (v^{-(t+1)}\bmod\ell) F_\ell(j,v)
$$
for small and large primes respectively. Each is one modulo its prime on a positive instance. Let $e_a$ be the Chinese remainder idempotent for $a^b$ modulo $M$. Then $B=\sum_a e_a(1-(1-Z_a)^b)$ vanishes on empty inputs and is one modulo $M$ otherwise. Compute the integer prediction $B_\lambda$ from the label by substituting the predicted surviving values and zero elsewhere. The answer is
$$
 B+\sum_{\lambda: \ m_\lambda\mid 1-B_\lambda}
 S_\lambda (1-B_\lambda)/m_\lambda .
$$
The true prediction is exact, all multipliers have polynomial bit length, and no unknown gap is divided. Powers of gaps have polynomial exponents. Each flag has polynomial length by the order bound.

For advice take a common polynomial bound $L$ on based field descriptions and bit lengths arising at one input length. A random $L$-bit string read by its first $\lceil\log_2 |E|\rceil$ bits in the basis of a particular field $E$, skipping out-of-range codes and zero, hits outside each given maximal subgroup of $E^\times$ with probability at least $1/8$. There are at most $2^{L+1}$ descriptions with at most $L$ maximal subgroups per field by cyclicity. A polynomial list therefore works simultaneously by the union bound. It may be used directly on encountered fields. This proves the advice assertion.

## 4. Consequence for arbitrary solvable radicals

In [the simultaneous lifting argument](layers.md), Lemma 4, remove the bound on primes of the solvable radical if the lists in Theorem 1 are supplied for the residue blocks of all abelian layers. In particular, for polynomial-degree radical quotients the **arbitrary tested comparison coset** problem is in promise $\mathrm{SPP}/\mathrm{poly}$ without these lists, even with no bound on radical primes. Obtain the radical and top coordinates by [the raw construction](radical.md). The reduction of each abelian layer to its residue blocks has a generated solvable kernel, and all the blocks are tested together by Theorem 1. The advice argument applies to every field encountered in the entire signed computation by increasing $L$. For plain abstract comparisons of these groups the Hall argument gives a uniform result without the lists.

More generally one can replace the top permutation action in Lemma 4 by the following data, available in signed coordinates.

1. Supply generators of the radical, a short exact presentation of the quotient on the input images, and unique quotient coordinates with polynomial-length straight-line words in these images. Provide quotient images for elements used in the coordinates or recover them by guessing the unique quotient element differing from the given lift by a radical element.
2. For two such tops require a signed nonemptiness test for arbitrary comparison cosets with element tests, taking as input a fixed signed predicate on the images of the top generators.

Then the same conclusion holds under the list hypothesis for the radical, and with length advice otherwise. Indeed fix an actual top comparison and apply the identical affine lifting equations and solvable fibre selector. For this comparison the accepted layer tuple is empty or a coset. After its joint test, the remaining predicate is on the projection to top comparisons. Apply the second interface exactly once. The top procedure must have a fixed polynomial cost and signed depth independent of the radical length.

For example, suppose the two tops are given compatibly as subgroups $J,J'$ of a common group $A$ such that every comparison is induced by conjugation in $A$. Require signed membership in these subgroups, conversion to and from these models, and a signed coset test in $A$. Take the inverse image under conjugation of the accepted comparisons. When nonempty it is a translate of a subgroup of $N_A(J)$, by taking ratios. This realizes interface 2. One sufficient choice of $A$ is an extension of a polynomial-degree permutation group by an explicitly embedded matrix subgroup with membership tests, sections and conversions, using Theorem 1 on the kernel fibres and then the permutation test. Supply lists also for these matrix factors or use advice.

The hypotheses concerning presentations, coordinate conversion and top comparisons carry real content. Applying a matrix theorem to a guessed linear model alone does not verify that the model represents the generated quotient or give a unit-weight choice among possible identifications.
