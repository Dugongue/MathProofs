# A determinantal local-global theorem and a single-pencil undecidability family

## A local-global theorem after canceling the common minor factor

Consider a finite system over $\mathbb Z$ in disjoint linear blocks
$$
 A_j(X)Y_j=b_j(X),
$$
where $X\in\mathbb Z^m$, the matrix entries and right-hand sides are integer polynomials, and each private $Y_j$ appears only in its own block. Set $r_j=\operatorname{rank}_{\mathbb Q(X)} A_j$ and $B_j=[A_j\mid b_j]$. Say a witness has generic rank if each evaluated $A_j$ has rank $r_j$. Suppose for every block:

1. $\operatorname{rank}_{\mathbb Q(X)} B_j=r_j$.
2. The two lists of $r_j$-minors of $A_j,B_j$ have the same gcd up to a nonzero rational factor in $\mathbb Q[X]$.

These are effective polynomial-ring tests. In particular the gcd can have arbitrary nonconstant factors, so the rank-drop locus is permitted to have divisorial components. If $r_j=0$, the first hypothesis forces $A_j=b_j=0$ and the block can be removed.

There is an effective finite set $E$ of rational primes outside which generic-rank $\mathbb Z_\ell$-solvability is automatic. Let $D\subseteq E$ be the primes where this local solvability fails. The set $D$ is computable. For **every** set $S$ of rational primes, including noncomputable sets, the system has a generic-rank solution over $R_S=\mathbb Z[S^{-1}]$ exactly when
$$
D\subseteq S.
$$
In that case $X$ can be taken integral, and the density in centered integer boxes of such integral $X$ allowing generic-rank witnesses over $R_S$ is positive and equal to
$$
\prod_{\ell\notin S}\mu_\ell,\qquad
\mu_\ell=\mathbb P_{X\in\mathbb Z_\ell^m}
\left(\text{the specialization admits generic-rank local witnesses}\right).
$$
If membership in $S$ is decidable, the density is computable to arbitrary absolute error, and on positive decision one can compute a witness. With an oracle for $S$, both procedures are uniform in that oracle. Conversely every finite $D$ occurs, already for the scalar block $(\prod_{\ell\in D}\ell)Y=1$. Thus the solvability loci in the space of prime sets are exactly the positive cylinders specified by one finite set, for this covered class and generic-rank interpretation.

### Comparing the two column lattices

Choose the common gcd $h_j$ primitive in $\mathbb Z[X]$. By Gauss's lemma it divides every maximal nonzero minor of both matrices over $\mathbb Z[X]$. Let $I_j'$ and $J_j'$ be the respective lists of $r_j$-minors divided by $h_j$. The first list has gcd $1$ up to constants; the second includes the first. At a generic-rank evaluation over $\mathbb Q_\ell$, $h_j(X)\ne0$, and $B_j$ still has rank $r_j$, since all $(r_j+1)$-minors vanish identically.

Over any DVR $O$ with fraction field $F$, the column lattices $L=\operatorname{im}_O A_j(X)$ and $L'=\operatorname{im}_O B_j(X)$ lie in the same $r_j$-dimensional $F$-span. Their common saturation is that span intersected with $O^{\text{rows}}$. By Smith form, the index lengths in the saturation are the valuations of the $r_j$-minor ideals. The lattices are equal exactly when those valuations agree, because $L\subseteq L'$. Equality holds whenever any member of $I_j'$ is a unit: the valuations of both unscaled ideals are then $v_\ell(h_j(X))$. This remains true even at a reduction modulo $\ell$ where every unscaled minor vanishes.

For a fixed integral $X$ of generic rank, Smith form over $\mathbb Z$ also shows that a witness over $R_S$ exists exactly when the local tests at all $\ell\notin S$ succeed. Indeed all rational row-consistency conditions hold, and for each nonzero Smith diagonal entry only the prime-power divisibilities at uninverted primes matter.

### The finite tests and the sieve

Pick one nonzero unscaled $r_j$-minor in every block and take their product $P$. If $\ell>\deg P$ and does not divide its content, some evaluation makes $P$ a unit. This solves every block: the rows belonging to the chosen pivot minor can be solved, and the preserved augmented rank forces the other rows to hold. This gives an explicit finite $E$. At any prime in $E$, Macintyre quantifier elimination decides the existential valued-field sentence specifying a solution with pivot minors nonzero. Positive instances also have finite certificates. Reduce a solution modulo $\ell^e$ after $e$ exceeds every chosen minor valuation. In the reverse direction, lift $X,Y_j$, and on the chosen columns correct the residual error in the chosen rows by applying the adjugate divided by the chosen minor. The correction is integral since the error is divisible by $\ell^e$ and the minor has smaller valuation. The residual difference is in the rational column span, and the projection to the chosen rows is injective on that span. Hence the corrected equations hold in every row.

For each $I_j'$, choose two integer linear combinations of its members that are coprime over $\mathbb Q[X]$. This is effective by taking one nonzero member and choosing a combination that avoids all its irreducible factors. A nonzero constant member is even simpler. At generic-rank $X$, any large-prime local failure forces these two polynomials to vanish modulo that prime. The codimension-two geometric sieve therefore bounds the upper density of $X$ with some failure at $\ell>T$ by $C/T$ for explicit $C$, and the same two-polynomial estimate gives $1-\mu_\ell=O(\ell^{-2})$. One may obtain the effective bounds directly by choosing a unimodular direction where both polynomials have constant nonzero leading coefficients, taking their nonzero resultant in that direction, and counting its zeros by the polynomial root bound. For primes larger than the box side length, each nonzero specialized resultant has only a bounded number of such prime divisors, and their root counts in the remaining coordinate are bounded. The integer zero locus of any chosen nonzero unscaled minor product has density zero. See the geometric sieve for the general method. [Bhargava, *The geometric sieve and the density of squarefree values of invariant polynomials*](https://arxiv.org/abs/1402.0031).

For finitely many primes, the local generic-rank sets have measure-zero boundary. Before imposing nonzero pivot minors, the set of $X$ with local witnesses is compact by projection from the compact product of all $\mathbb Z_\ell$ coordinates. The generic-rank slice is open by the lifting certificate, and any remaining boundary lies in the polynomial rank-drop locus. Approximation by residue classes and CRT give the finite-prime density. The omitted tail is bounded by the same sieve, uniformly in the set $S$. Thus the displayed product is the desired density. It is positive exactly when every factor is positive, and a local set has positive measure exactly when nonempty, by openness. For effective approximation, enumerate the finite lifting certificates as lower approximants and unrestricted modular witnesses as upper approximants. Their measures converge from opposite directions to each local factor. Use the explicit tail bound and then enumerate integral $X$ until Smith form over $R_S$ produces a witness. Testing a particular candidate $X$ only asks membership in $S$ for finitely many prime divisors of the Smith entries.

The row-surjective special case with coprime maximal minors is recovered by taking $h_j=1$ up to a constant. For example $[x^2,xy](u,v)^T=x$ has a divisorial rank drop, yet the common factor $x$ cancels and its generic-rank problem is equivalent to $xu+yv=1$ with $x\ne0$. The positive-cylinder conclusion describes actual solvability on the generic-rank locus. The hypotheses do not classify witnesses on lower-rank strata. [Poonen and Stoll, *A local-global principle for densities*](https://math.mit.edu/~poonen/papers/pennstate.pdf) · [Denef, Macintyre's quantifier-elimination theorem](https://arxiv.org/abs/1108.6237)

## One square pencil with all proper localizations solvable

There are fixed dimensions and an effective one-parameter family of square integral affine-linear pencils $M_t(X)$ with the following properties.

- Their determinant is positive at every real specialization, and the same principal minor of size one less than the full size is identically 1.
- With one fixed right-hand side $e$, deciding whether $M_t(X)Y=e$ has an integral solution is c.e.-complete.
- Every $t$ admits a solution over every proper unital subring of $\mathbb Q$ strictly containing $\mathbb Z$, and over $\mathbb Q$ itself. For each rational prime $p$, $X$ can be chosen integral with $\det M_t(X)$ a positive power of $p$. In particular each input has integral left variables and a square block of unit determinant over every individual $\mathbb Z_\ell$, and it passes simultaneous tests over every finite collection of completions and modulo every positive integer.

Here is a construction. By DPRM take a fixed integer polynomial $F(T,X)$ whose existential integer zeros with $T=t$ give a c.e.-complete set of nonnegative integers. Set
$$
q(T,X,Z)=1+F(T,X)^2+Z_1^2+Z_2^2+Z_3^2+Z_4^2.
$$
Construct a finite acyclic directed graph with source $s$ and sink $b$ whose source-to-sink path sum is $q$. Give each monomial a separate chain with edge labels its integer coefficient and successive variable factors. Share just the source and sink, and add private intermediate vertices so even constant monomials can use a chain. In topological order its weighted adjacency matrix $N$ is strictly upper triangular with affine entries, so $U=I-N$ has determinant 1 and polynomial inverse $I+N+\cdots+N^{L-1}$ for $L=\dim U$. The $(s,b)$ entry of this inverse is the path sum $q$.

Use the square block
$$
 M=\begin{pmatrix}U&e_b\\ -e_s^\mathsf T&0\end{pmatrix},
 \qquad e=\begin{pmatrix}0\\1\end{pmatrix}.
$$
It has determinant $q$ by elimination using $U^{-1}$. The same elimination is valid over every commutative ring and identifies $M(u,w)^T=e$ with $qw=1$ and $u=-U^{-1}e_b w$. In particular $M$ has the identically unit minor $\det U$. Specialize $T=t$ to get $M_t$, whose dimensions are independent of $t$, with coefficients affine in $t$. Over $\mathbb Z$ positivity implies that $qw=1$ is equivalent to $q=1$ and $w=1$. This in turn is equivalent to $F(t,X)=0$ and $Z=0$. The two directions recover exact witnesses. C.e. membership is by enumeration, giving completeness.

For any prime $p$ first choose any integral $X$, then choose $k$ sufficiently large that $p^k-1-F(t,X)^2\ge0$. Lagrange's four-square theorem supplies integral $Z$ with this sum of squares. This produces $\det M_t=p^k$ and a solution over $\mathbb Z[1/p]$. Every strict overring of $\mathbb Z$ inside $\mathbb Q$ contains $1/p$ for some prime: writing a nonintegral element in coprime terms and applying Bézout gives the inverse of its denominator. For $\mathbb Z_\ell$ use any $p\ne\ell$, and for simultaneous tests use $p$ avoiding the finite set of excluded primes. Taking $p$ coprime to the modulus gives the modular assertion by reduction.

The same decision family can be presented in the constant-free Manin language for the scalar bilinear map $(x,y)\mapsto xy$. Homogenize each affine entry in the left variables using one extra left coordinate $h$. Append a final homogeneous diagonal entry $h$ and use the corresponding right-hand-side coordinate $1$. The equation in that final row forces $h$ to be a unit. Divide the left variables by $h$ and multiply the original right variables by $h$ to recover the affine system, while $h=1$ extends any affine solution. The enlarged system is still one square block, and every solution has full rank over the fraction field in the characteristic-zero rings discussed here.

The two results give a decidable regime based on equality of the minor gcds and c.e.-complete behavior in the larger class allowing unequal gcds. For the square construction $\det M_t=q$, but replacing the last column with $e$ gives determinant $\det U=1$, making the augmented gcd 1. The rank-drop mechanism occurs over the algebraic closure even though the pencil is nonsingular at all real specializations. This separates failure of the determinant-divisibility condition from ordinary rational or real rank failure.

## Prior art and formal inputs

Integral affine determinantal representations and zero-level undecidability are already used by Bilokon. The extra conclusions here are the fixed square-block shape with a common unit pivot minor, positive determinant everywhere over $\mathbb R$, exact level-one encoding, and witnesses over all strict overrings of $\mathbb Z$ in $\mathbb Q$. The matrix exponent-equation result of Bell, Halava, Harju, Karhumäki and Potapov concerns powers of fixed matrices rather than this bilinear linear-system shape. [Bilokon, *Determinantal Diophantine Linear Algebra*](https://zenodo.org/records/21811796) · [Bell et al., *Matrix Equations and Hilbert's Tenth Problem*](https://doi.org/10.1142/S0218196708004925) · [Manin conjecture paper](https://hexagonmath.org/2612.00484v2)

PaperLib supplied the formal interfaces for the proof plan, in particular MvPolynomial.rePred_iff_isIntDiophantine, the branching-program path-product evaluator, and det_map_higmanLinearize. Its rectangular Smith-form declarations cover the underlying integer lattice comparison. The particular Schur realization needed here is proved explicitly because it preserves a specified principal unit minor and a fixed right-hand side, in addition to the determinant. [Pinned DPRM](https://github.com/google-deepmind/formal-papers/blob/642cfe616ff9cac7357068d0bb3f4043ef4a7be6/PaperLib/NumberTheory/Diophantine/DPRM.lean) · [Pinned branching-program evaluator](https://github.com/google-deepmind/formal-papers/blob/642cfe616ff9cac7357068d0bb3f4043ef4a7be6/PaperLib/Computability/Circuit/AlgebraicBranchingProgram.lean) · [Pinned Higman linearization](https://github.com/google-deepmind/formal-papers/blob/642cfe616ff9cac7357068d0bb3f4043ef4a7be6/PaperLib/LinearAlgebra/OperatorScaling/HigmanLinearization.lean) · [Pinned Smith form](https://github.com/google-deepmind/formal-papers/blob/642cfe616ff9cac7357068d0bb3f4043ef4a7be6/PaperLib/LinearAlgebra/Matrix/SmithNormalForm.lean)
