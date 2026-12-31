# Exact counts with many hidden symplectic and linear summands

Use the notation of [Singer](Singer.md). The finite field $k=\mathbb F_q$ is arbitrary. Assume on both inputs that the projected ordinary group $H$ preserves a direct sum of unknown subspaces $S_j$ of given distinct dimensions $n_j\ge6$. Give each dimension a type, linear or symplectic, the latter even. Require
$$
            \prod_j K_j\ \le H\ \le \prod_j M_j
$$
where $(K_j,M_j)$ is $(\mathrm{SL},\mathrm{GL})$ or $(\mathrm{Sp},\mathrm{GSp})$ on that subspace, using a hidden nonsingular alternating form in the second case. The upper groups preserve the individual summands and, where specified, the forms up to multipliers. The lower product acts independently.

**Theorem.** Exact comparison counts with simultaneous determinant constraints belong to promise $\mathsf{FUP}$. There is no bound on the number of summands. For a single even-dimensional summand it suffices that on each side the projected group contain a symplectic group in some basis, with no upper promise besides invertibility. This includes characteristic two.

## 1. Small generating lists

For linear groups use elementary matrices with parameters in a prime-field basis. They generate $\mathrm{SL}$ by elimination and lie in its commutator subgroup by using a third index.

For the standard alternating form of dimension $2b$ in hyperbolic coordinates take the symmetric upper and lower shears and the matrices $\operatorname{diag}(A,A^{-t})$ with $A$ elementary. For the shears use diagonal and symmetric off-diagonal units as parameters with coefficients in a prime-field basis. Additivity gives arbitrary symmetric shears. These matrices act transitively on nonzero vectors. Upper and lower shears on each coordinate pair give its full $\mathrm{SL}_2$, so each pair can be moved to its first coordinate, and the elementary $A$ then suffice. Conjugating one-coordinate shears now gives all symplectic transvections $x\mapsto x+tB(v,x)v$.

These transvections generate the symplectic group. To match nonzero vectors with nonzero pairing use a transvection in their difference. For zero pairing use an intermediate vector pairing nontrivially with both, outside the union of two proper linear hyperplanes. Once the first vector of a hyperbolic pair is fixed, match its partners using differences perpendicular to that vector. If distinct partners pair to zero, they and the first vector are independent, so an intermediate partner with prescribed nonzero pairings exists by linear algebra. Continue on the perpendicular complement.

For perfection let $U(C)$ be an upper shear. Commutation with the above diagonal block matrix produces $U(ACA^t-C)$. With $A=I+E_{ij}$ and $C=t(E_{jk}+E_{kj})$ on three distinct indices we obtain every off-diagonal symmetric unit with coefficient $t$. With $C=t E_{jj}$ the difference is $t(E_{ii}+E_{ij}+E_{ji})$, so all diagonal units occur too. Thus the derived group contains every transvection by conjugation. These arguments work also in characteristic two.

## 2. Certifying the decomposition

Guess the summands in echelon form and the alternating forms up to scalar in the induced bases, with first nonzero entry one. Check the direct sum and the form conditions. Use fixed basis rules throughout, including hyperbolic reduction. Require lifts of the preceding generators by the unrestricted fixed-label count of [Singer, Section 2](Singer.md).

For the true product $K=\prod K_j$, one has $[H,H]=K$, since $K$ is perfect and the upper quotient by $K$ is abelian. A passing product $K'$ is perfect, hence contained in $K$, and has its order by the prescribed dimensions and types. Thus $K'=K$. The summands are pairwise inequivalent irreducible modules because each has its own nontrivial factor and the natural actions are transitive on nonzero vectors. They are the only irreducible submodules, by projecting to the direct summands. Any invariant alternating form on a symplectic summand is a scalar multiple of the given form. Indeed its relative endomorphism commutes with the transvections, hence preserves all their image lines after subtraction of the identity, so it is scalar. This proves uniqueness. Every comparison matches the dimensions and the projective forms by the same reasoning.

## 3. Counting in one diagonal restriction

Choose adapted bases, hyperbolic on the symplectic summands. Use [Projective slices, Theorem 1](../TensorComparisonBySliceRankAndSymmetry/Projective.md) on the full ordered list of basis lines. It counts exactly the comparisons respecting them with the required determinants, including zero. Multiply the result by
$$
     \prod_{\rm linear}\frac{|\mathrm{SL}_{n_j}(q)|}{(q-1)^{n_j-1}}
       \prod_{\rm symplectic}\frac{|\mathrm{Sp}_{2b_j}(q)|}{(q-1)^{b_j}} .
$$
Indeed the products of the groups $M_j$ here are products of diagonal subgroups with $K$, by realizing the determinant or similitude multiplier diagonally. On the symplectic side use the diagonal scaling of one half of a hyperbolic basis. Every element of $K$ lifts through commutators with all determinants one. Hence the distinct translates of the diagonal restriction have equal counts and the indices are as displayed. The SL order is the GL order divided by $q-1$ and the symplectic order is $q^{b^2}\prod_{i=1}^b(q^{2i}-1)$ by choosing successive hyperbolic pairs. In particular the algorithm need not enumerate a Cartesian product of choices of multipliers. The marked count and all lift tests have unique transcripts on both outcomes.

## 4. One symplectic group without an upper hypothesis

First test whether all elementary generators of $\mathrm{SL}(S)$ lift. If so use the linear type. If the test differs between the two inputs return zero by conjugacy. Otherwise let $B$ be the promised alternating form. If $H$ contains $\mathrm{Sp}(C)$ for another form $C$ not proportional to $B$, some $v$ has $B(v,-),C(v,-)$ independent, since an operator preserving every line is scalar. The covectors
$$
          R_v=\{\lambda\in\operatorname{Ann}(v):I+t v\lambda\in H
                                          \text{ for all }t\in k\}
$$
form a subspace by the zero cross term and contain both covectors. The stabilizer of $v$ in $\mathrm{Sp}(B)$ acts on the quotient of $\operatorname{Ann}(v)$ by $k B(v,-)$ with an irreducible subgroup, namely the full symplectic group of the complement of a hyperbolic pair through $v$. Thus $R_v=\operatorname{Ann}(v)$. Transitivity gives this for every nonzero $v$, forcing all elementary matrices into $H$, a contradiction. Applying uniqueness to conjugates inside $H$ gives $H\le\mathrm{GSp}(B)$. The proof of the theorem now applies.
