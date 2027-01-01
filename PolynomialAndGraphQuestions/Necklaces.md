# Graded conjugacy classes by patterns on necklaces

We give finite monomial expansions for [Liu, Ma, Rhoades and Zhu, Problems 6.1 and 6.4](https://arxiv.org/pdf/2409.06175#page=32). For ordinary permutation matrices the exponent attached to a multiset of necklaces is determined by equalities of short pattern counts between two bounded multisets. For colored permutations we use signed copies with phases. The formulas work for every conjugacy class. They can involve large finite sets and make no efficiency assertion. Section 6 gives a direct closed form with two distinguished beads on a single cycle.

Let $G=\mu_r^n\rtimes S_n$, realized by monomial matrices, with $\zeta=\exp(2\pi i/r)$. Take $n,r\ge1$. A matrix is drawn with one arrow $i\to j$ for its nonzero entry $A_{ij}$ in each row, labeled with its phase. A cycle has color $c$ if the product of its entries is $\zeta^c$. Prescribe the multiset of lengths and colors by an $r$-partition $\lambda$. Write $K_\lambda$ for the resulting class. Conjugation on functions is $(g f)(A)=f(g^{-1}Ag)$.

## 1. The ordinary necklace statistic

First let $r=1$ and fix a partition $\nu$ of $n$. Use an alphabet with one letter per part, distinguishing even letters assigned equal counts. Form all multisets of directed necklaces of lengths $\lambda$ with total content $\nu$. A necklace is a cyclic word up to rotation, retaining reflections as different when they are not rotations. Order the resulting $L$ multisets lexicographically, using least rotations and sorting the necklaces first by length and then by word. Any fixed total order works.

A pattern consists of disjoint directed paths and directed cycles, loops allowed, with lettered vertices and no isolated vertices. Its cost is its number of arrows. Include the empty pattern. Its count on a necklace multiset is the number of injective letter-preserving embeddings carrying arrows to arrows. No induced condition is imposed.

For a necklace multiset $W$ in the list, define $d(W)$ to be the largest $d\in\{0,\ldots,n\}$ for which two collections of list members, allowing repetitions, satisfy all the following conditions.

* Only members up to and including $W$ are used, with different multiplicities of $W$ on the two sides.
* Each collection has size at most $B=(L+1)!(n!)^L$.
* The total counts on the two sides agree for every pattern of cost **less than** $d$.

The empty collection is allowed, so zero is always eligible. This is an integer statistic in terms of cyclic words and finite multisets alone. Then

$$
\boxed{\displaystyle
\operatorname{grFrob} R(K_\lambda;q)
=\sum_{\nu\vdash n}m_\nu\sum_W q^{d(W)}.}
\tag{1}
$$

Here $m_\nu$ is the monomial symmetric function. At $q=1$ this simply counts the necklaces. The order can change individual exponents but cannot change their multiset at fixed content.

## 2. The colored rule

Let $\nu=(\nu^{(0)},\ldots,\nu^{(r-1)})$ now be an $r$-partition of $n$. Use one letter for each part of each $\nu^{(b)}$, of charge $b\in\mathbb Z/r$ and count equal to that part. Distinguish all the letters. Form necklace multisets of the prescribed lengths and cycle colors with this total content. For each necklace of color $c$, impose two tests in $\mathbb Z/r$.

1. Its total charge must be zero.
2. Write its cyclic word as repetitions of a shortest block. The charge of that block multiplied by $c$ must be zero.

Keep only the multisets passing these tests. Order them as before, also sorting by color. Write $L$ for the number retained. On each necklace use the least rotation and give the closing arrow phase $\zeta^c$, all other arrows phase one.

Each pattern arrow now has an integer weight between $1$ and $r$, and the cost is total weight. Use at most $n$ vertices, within the letter counts. Require at every pattern vertex that

$$
\text{outgoing weight}-\text{incoming weight}+\text{charge}=0\pmod r ,
\tag{2}
$$

using zero for missing arrows. Add isolated vertices to fill the content exactly, also requiring (2) there. Count embeddings on this full vertex set, weighting each by the product of the image phases raised to the corresponding arrow weights. Write $N(P,W)$ for this sum. When $r=1$, adding the isolated vertices just multiplies each pattern count by a positive factor depending only on its letter deficits.

Use the definition of $d(W)$ from §1 with these changes.

* Allow $0\le d\le nr$.
* Each copy in a collection carries a multiplier $\zeta^a$, $0\le a<r$. Use the sum of multipliers for the multiplicity of $W$, and multiply all pattern counts on a copy by its multiplier.
* Only the retained list is used. The bound $B$ uses its length.

Equalities in these rules can equivalently be tested by congruence of integer polynomials in a formal phase modulo the $r$-th cyclotomic polynomial. The colored answer is

$$
\boxed{\displaystyle
\operatorname{grFrob}_G R(K_\lambda;q)
=\sum_\nu \left(\prod_b m_{\nu^{(b)}}(X_b)\right)\sum_W q^{d(W)}.}
\tag{3}
$$

The alphabet $X_b$ corresponds to the character $z\mapsto z^b$ of $\mu_r$. Equivalently, to recover the multiplicity polynomial of an irreducible indexed by an $r$-partition $\rho$, expand (3) in products of Schur functions and take the coefficient indexed by $\rho$. Empty lists contribute zero.

## 3. Why the letters and charges give the monomial coefficients

Let $F_j$ be polynomial functions of degree at most $j$ on $K_\lambda$, with $F_{-1}=0$. Orbit harmonics is the direct sum of $F_j/F_{j-1}$, since the kernel of the map from homogeneous polynomials to this quotient consists of leading forms of vanishing polynomials in the given degree.

Assign the letters to the $n$ coordinate positions in blocks of prescribed lengths. Let $H$ consist of the diagonal group and the permutations within letter blocks. Define $\chi$ on it by

$$
\chi(D_z\pi)=\prod_i z_i^{b_i},
$$

where $b_i$ is the charge of the letter at $i$. In any $G$-module, the dimension of its $\chi$-space under $H$ is the indicated product-monomial coefficient of its Frobenius characteristic. Indeed the irreducible indexed by $\rho$ has its diagonal weight spaces indexed by assignments of charges with counts $|\rho^{(b)}|$. At a specified such assignment the stabilizing permutation group acts by the tensor product of the Specht modules of shapes $\rho^{(b)}$. This is the usual description by induction from the stabilizer of a diagonal character. It follows also by splitting a module into diagonal eigenspaces, which the permutations transport transitively in an irreducible, and taking an irreducible for the stabilizer on one space. Taking the within-letter invariants gives the product of the Kostka numbers by Young's rule, exactly the monomial coefficient. For other charge counts both sides vanish.

The $H$-orbits on the class are precisely the necklace multisets before the two tests. Indeed diagonal conjugation can move phases along a cycle arbitrarily subject to their product, and block permutations allow exactly the letter-preserving relabelings. A $\chi$-function is determined by one value on each orbit, usable precisely when the stabilizer lies in the kernel of $\chi$. Diagonal stabilizers are constant on each cycle, giving the first test. Choose representative matrices with phases placed as in §2. Identical necklaces can be interchanged without diagonal correction. On a necklace of length $l$ with shortest period $h$, rotating by $h$ moves the closing phase to the arrow from position $h$ to its successor. To restore the original phases, put diagonal value $\zeta^{-c}$ at positions $1,\ldots,h$ and one elsewhere. For $h<l$ the ratios at the two boundary arrows cancel the moved phase and restore the closing phase. For $h=l$ the correction is constant. Its character is trivial exactly by the second test. These rotations, interchanges and diagonal stabilizers generate the stabilizer, since any permutation preserving the cycles and letters is made of those rotations and exchanges. This proves the two tests.

## 4. From polynomials to pattern counts

Project onto the $\chi$-space by averaging $\overline{\chi(h)} h$ over $H$. This preserves the degree filtration and is exact on the associated graded spaces, by averaging any representative of an eigenclass. A nonzero monomial on the locus specifies at most one occupied position per row and per column. Positive exponents can be reduced modulo $r$ to representatives in $1,\ldots,r$, preserving values also at zero entries. Thus these monomials are exactly weighted patterns on labeled positions before the charge condition.

Diagonal averaging keeps precisely those satisfying (2), since the action on the coordinate $A_{ij}$ is by $z_j/z_i$. The remaining block permutation average at a chosen orbit representative is exactly $N(P,W)$ divided by the order of the block permutation group. Indeed all letter-preserving bijections occur once with isolated vertices included. Conversely each pattern of the indicated cost gives such a monomial. Consequently the filtered $\chi$-space in degree at most $j$, evaluated on our representatives, is the span of the vectors

$$
(N(P,W))_W,\qquad \operatorname{cost}(P)\le j.
\tag{4}
$$

All functions on a finite locus are polynomials by interpolation. The exponent reduction and the row constraint just proved place them all in degree at most $nr$. Thus (4) eventually spans the entire coordinate space on the retained list.

## 5. Why the bounded collection rule works

For any threshold $d$ consider the array with columns indexed by the retained list and rows (4) of cost less than $d$. The column for $W$ is in the span of the earlier columns if and only if the two collections required in §2 exist at threshold $d$. One implication follows by subtracting their weighted counts, since the net multiplier at $W$ is nonzero.

For the other, take an independent sublist of $a$ earlier columns spanning the column at $W$. If $a=0$, one copy of $W$ against the empty collection works. Otherwise choose $a$ rows giving an invertible square subarray on that sublist. Cramer's rule after clearing the denominator gives a relation on at most $a+1$ columns, valid on all the rows because the column was in their span. The coefficient of $W$ is nonzero. Every coefficient is a signed sum of at most $a!(n!)^a$ roots of unity of order dividing $r$, by expansion and the bound $n!$ on the number of embeddings. Place positive and negative terms on opposite sides. This gives the asserted bound $B$ and the required collections, proving the equivalence.

For a given $W$ the spanning condition holds at threshold zero and can only cease to hold as rows are added. It fails by threshold $nr+1$ by interpolation. Therefore the columns that increase the span of their predecessors when costs through $j$ are admitted are exactly those with $d(W)\le j$. Counting them gives the dimension of the row span in (4). Taking successive differences proves (3), including (1) at $r=1$. The argument with no phases gives exactly the ordinary statistic since the isolated-vertex multipliers are nonzero constants per row. The formulas use no unknown dimensions, ideals or decomposition multiplicities as input.

## 6. Two distinguished beads on an ordinary cycle

For $\lambda=(n)$, $\nu=(n-2,2)$ and $n\ge4$ the coefficient of $m_\nu$ in (1) is

$$
1+q+\cdots+q^{\lfloor n/2\rfloor-1}.
$$

The necklaces are distinguished by the shorter cyclic distance $h$ between the two beads of the second letter, with $1\le h\le\lfloor n/2\rfloor$. For $0\le j<\lfloor n/2\rfloor$, all distances greater than $j$ have the same pattern counts through cost $j$.

To see this last fact, count injective maps by inclusion-exclusion on coincidences of pattern vertices. In each quotient, incompatible letter identifications give zero. Within a connected component of the quotient, each arrow imposes a displacement of one modulo $n$. The offsets from a root are either inconsistent or determined up to a common translation. Every two offsets differ by a cyclic distance at most the number of arrows in the component, by following an undirected connecting path. For $h>j$ no translate can therefore meet both distinguished beads. If there are no required beads of the second letter, the excluded translations for the two distinguished beads are disjoint, each numbering the distinct offsets. If there are required beads of that letter, their offsets must all coincide, with no first-letter bead at that offset. In that case either distinguished bead can serve, giving two translations. Thus each component count is independent of $h>j$, and the unrestricted quotient counts multiply over components. This proves the assertion after inclusion-exclusion.

Conversely a directed path of length $a\le j$ with second-letter ends and all other letters first distinguishes exactly distance $a$ in this range. Its count is nonzero there and zero on all other necklaces. Together with constants these tests give dimension $j+1$, reaching the full dimension at $j=\lfloor n/2\rfloor-1$. Equivalently, ordering the necklaces by decreasing distance makes the largest distance have statistic zero and every other distance have statistic equal to that distance. By Young's rule the Schur coefficient of shape $(n-2,2)$ is the displayed polynomial minus one, since the shape $(n)$ gives just constants and the content $(n-1,1)$ has only one necklace.
