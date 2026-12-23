# Switching between two cubic-nilpotent operators and growth of mapping degrees

Write $\rho(\mathcal A)$ for the joint spectral radius of a finite list of square matrices, the limit of the $n$th root of the largest operator norm at word length $n$. The limit exists by submultiplicativity and is independent of the norm. Bounded products include the empty product. A strict test below is complete for computably enumerable sets under many-one reductions, with all reductions landing inside the stated promises.

Our external input is Truth Mines contribution 728, *Prove strict stability of finite rational matrix families is undecidable*. We use its halting reduction in the following form. From an index one obtains a nonempty finite list of rational matrices with bounded products, with joint spectral radius below one for halting and equal to one otherwise. Matrix dimension can vary. The use of mapping degrees is motivated by the orbit questions in [Ganz](https://hexagonmath.org/pdf/2612.00539v1) and uses [Peng, Lemma 2.1 and Proposition 3.2](https://hexagonmath.org/pdf/2612.03117v1#page=5).

## Theorem 1. Sharp nilpotence index and a uniform gap for convex mixtures

Strict stability $\rho<1$ is complete for computably enumerable sets even for a pair $A,B$ of rational matrices with bounded products, exchanged by a permutation involution, with

$$
A^3=B^3=0,\qquad A^2,B^2\ne0 .
$$

Every single convex mixture has spectral radius at most $(3/4)^{1/3}$. By contrast strict stability of a pair with both squares zero is decidable.

**Proof.** First encode any finite list in a binary pair. Choose a positive length $l$ with enough binary words and assign each length-$l$ word a matrix from the list, using every matrix. On a direct sum of equal blocks indexed by binary strings shorter than $l$, each letter appends itself, passing the vector unchanged. When length $l$ is reached, apply the assigned matrix and return to the empty string.

For each starting block there is exactly one trajectory for any word. Thus in the sum of block norms every product norm is bounded by the largest norm of a list product with either $\lfloor n/l\rfloor$ or $\lceil n/l\rceil$ factors. Every product of length $j$ occurs on the empty block at time $lj$. Hence boundedness passes through and the new joint spectral radius is the $l$th root of the old one.

Call the binary matrices $D_0,D_1$. Adjoin a scalar block $1/2$ to both to guarantee nonzero matrices without affecting the decision. Use three blocks indexed by the empty word and the two single letters. Letter $i$ passes the empty block unchanged to block $i$, kills block $i$ and sends the opposite block $j$ to the empty block by $D_j$. Thus the words $01,10$ simulate the original two matrices on the empty block. The same trajectory argument, now allowing killed paths, gives bounded products and the square root rule. Each single letter has cube zero and nonzero square. Finally take the direct sum with the pair in reversed order. This preserves the joint radius and gives the required involution.

For the resulting pair let $\|v\|_*$ be the supremum of the Euclidean norms of all word images of $v$. This is a finite norm and both letters are contractions. In expanding the cube of $pA+(1-p)B$ the two pure words vanish. The remaining mass is $3p(1-p)\le3/4$, proving the mixture bound. Strict stability is enumerable since some finite length has all product norms strictly below one in the rational maximum row sum norm exactly in the strictly stable case.

If both squares vanish, only alternating products survive. Thus the joint radius is the square root of the ordinary spectral radius of $AB$, since $AB,BA$ have the same characteristic polynomial. Comparing roots of a rational polynomial with the unit circle is decidable by real closed field quantifier elimination. ∎

## Theorem 2. Exact three-step mixing and a dimension-only threshold

Fix any integer $s\ge2$. Consider two strictly positive rational doubly stochastic matrices $P,Q$ of order $N$, exchanged by permutation conjugation. Write $J$ for the matrix with every entry $1/N$. Require

$$
P^3=Q^3=J,\qquad P^2,Q^2\ne J,\qquad
|P_{ij}-1/N|, |Q_{ij}-1/N|\le N^{-s}.
$$

Let $d_n$ be the largest absolute entry of $W-J$ over length-$n$ products. Even under the promise $d_n=O(N^{-(s+1)n})$, deciding

$$
\lim d_n^{1/n}<N^{-(s+1)}
$$

is complete for computably enumerable sets. The limit exists. Every fixed random mixture, applied independently at every step and observed in expectation, has rate at most $(3/4)^{1/3}N^{-(s+1)}$ on the constructed instances.

**Proof.** Embed a matrix by

$$
L(A)=\tfrac12\begin{pmatrix} A&-A\\-A&A\end{pmatrix}.
$$

This is multiplicative, acts as the original matrix on the antisymmetric copy and annihilates the diagonal copy. Extend both images by zero blocks to a common order $N\ge2$ large enough that all absolute entries are at most $N$. They have zero row and column sums. With $c=N^{-(s+1)}$ use $P=J+cL(A)$ and $Q=J+cL(B)$. Extend the involution on both copies by fixing the padding. All entry bounds and power identities follow. Every length-$n$ product differs from $J$ by $c^n$ times the embedded product. This proves the promise and the reduction, including the convex mixture assertion by Theorem 1.

For every doubly stochastic input pair the differences of products from $J$ are products of the differences, so the limit is the joint radius on the centered matrices by equivalence of norms. The finite-length test after division by $c$ proves enumerability. ∎

## Theorem 3. Growth of degree on a hyperbolic source with two finite-time resets

For each $d\ge1$ there is a closed connected oriented hyperbolic three-manifold $M_d$ with free first homology and zero triple cup form, a marked cohomology lattice and a fixed starting pair of one-classes. Consider two graded ring endomorphisms fixing the second class. Each, applied three times, resets every orbit pair to the same fixed degree-one pair. All orbit pairs come from maps to the Euler-one circle bundle over the torus, all inducing surjections on fundamental groups.

Let $G_n$ be the maximum degree on the pairs reached at length $n$. On the family below with $d$ varying, given the two integral actions in marked coordinates and an integer $h\ge2$, even under the promise $G_n=O(h^{2n})$ the test

$$
\lim G_n^{1/n}<h^2
$$

is complete for computably enumerable sets. The input is cohomological. There is no requirement that the actions be induced by self-maps.

**Proof.** Take first cohomology $\mathbb Z^2\oplus\operatorname{Mat}_d(\mathbb Z)$. Use pairs $a=(1,0,Z), b=(0,1,0)$. Peng's prescription realizes the degree

$$
1+\sum_{i,j}Z_{ij}^2
$$

by taking the minors of the two one-classes on each of the first and matrix coordinates against the second coordinate and summing their squares. More explicitly, the prescription with zero triple form gives free first homology and a prescribed finite signed sum of such squared minors, with a common degree for all lifts. The cup product vanishes so every pair lifts. Images of loops over the two coordinate generators have commutator generating the central fiber by the Euler-one relation, proving surjectivity.

Use $Z=I_d$ initially. For the pair of Theorem 1 of order $d$ take $h\ge2$ clearing denominators. Act on $Z$ by left multiplication by $hA,hB$ respectively and leave both scalar coordinates fixed. Extend by zero on degrees two and three and identity in degree zero. These are ring endomorphisms since products of one-classes vanish by duality. The cubic identities give the resets. For each word $w$ of length $n$, the resulting matrix is $h^n w(A,B)$, reading products in action order. Hence

$$
G_n=1+h^{2n}\max_{|w|=n}\|w(A,B)\|_F^2,\qquad
\lim G_n^{1/n}=\max(1,h^2\rho(A,B)^2).
$$

Bounded products give the promise, and Theorem 1 gives hardness. For any input in this form divide the two left multipliers by $h$ and apply the finite-length test. ∎
