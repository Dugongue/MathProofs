# Polynomial quota tables for low-price assignments

This note isolates two sources of growth in the quota changes of [Yu Cong, *A deterministic quasipolynomial algorithm for bipartite Exact Matching*, Sections 2.2–2.5](https://hexagonmath.org/pdf/2612.10078v1#page=3). The original input has one quota. Successive near-relations create more integer labels. A large common modulus in every coordinate gives a potentially quasipolynomial group. We show that the quota tables and the finite group can be made polynomial in an adjusted version of the numerical scheme.

This is a statement about the quota bookkeeping. The number of boundary choices, the number of different subproblems and the cost of constructing and combining exchanges are separate. The guarantee for decoding is on a bounded-price domain, specified below. In particular one cannot substitute the group for an equality test on all perfect matchings without checking that domain.

## 1. Setup and statement

Let $N\ge 4$ bound the input length and initial order per shore $n_0\ge1$, and let $H=2+\lceil\log_2(2N)\rceil$. All polylogarithmic bounds below are fixed powers of $H$ up to absolute factors. Let $K\ge1$ be a polylogarithmic positive integer. As in Section 2.2 of the cited preprint there are integer quota labels $c^j_e$, generators $\lambda_j$ of a lattice $\Lambda$ in a Euclidean space and rational vectors $\rho_e$ such that
$$
 c_e^j=\langle\lambda_j,\rho_e\rangle+u^j_a+v^j_b
            \qquad(e=ab).
$$
There can be dependent or zero generators. In a given table entry the occupied row and column sets are fixed, so the potential terms are known. The same is true for a prefix of an ordered sweep once its crossing edges are fixed. We assume $\sum_{e\in M}\|\rho_e\|_1\le B$ for the part $M$ being tabulated, where $B$ is polylogarithmic.
 For example the individual promises $\sum_{e\in M}|\rho_{e,i}|\le1$ give this with $B$ equal to the number of coordinates.

Start with $\Lambda=n_0\mathbb Z$, $\lambda_1=n_0$, $\rho_e=1_{\rm red}(e)/n_0$. Use the following two operations, in the span of the current lattice.

* If the shortest nonzero vector has length at most
$$
                          A=16 K H^2,
$$
use an orthogonal projection along such a shortest vector. This operation is allowed only after the combinatorial split that makes that quota combination constant modulo row and column terms. Use successive projections until reaching zero or shortest length greater than $A$. Call the latter a stable state.
* Only in a stable state may one extend. Add a fresh coordinate and one generator $(v,-K)$ with $\operatorname{dist}(v,\Lambda)\ge2K$, where $v=\sum_j\alpha_j\lambda_j$ and $0\le\alpha_j<1$. Extend all previous generators by zero. This is the shape of the additional quota after lifting a character. The new coordinate in $\rho_e$ must satisfy its promised bound.

Thus the projection trigger is increased from the one in Cong. For a combination with norm at most $A$ the sum of absolute paired values on a promised assignment is at most $AB$. In the shortest-direction split one can therefore use a length budget $6AB$ for the price consisting of the absolute paired cost plus that of the minimum-cost reference at the matched endpoint. Indeed if the current fractional solution satisfies the same promises, each of it and the reference has absolute paired cost at most $AB$. This change remains polylogarithmic, but enlarges the allowance for enumerating exceptional crossings. The extension rule retains the original scale $K$.

**Theorem.** Along any branch using these numerical operations the following hold.

1. There are at most $H$ extensions, and the rank at every point is $O(1+\log N/\log H)$.
2. For fixed endpoints, a list of polynomially many integer quota vectors containing every promised total can be generated in polynomial bit time, including at projection steps.
3. At each stable state and for any prescribed $B\ge1$ and inverse precision $1/\epsilon$ bounded by fixed powers of $H$, one can construct a finite abelian group of polynomial order and an additive map on quota vectors. The map separates all different totals of price at most $B$ with common endpoints. The characters supplied by the group, in the real span modulo $\Lambda$, form an $\epsilon$-net. Their common denominator can be chosen a polynomially bounded power of two.

We assume rational data of polynomial bit size. The generator updates themselves preserve polynomial bit size when the indicated character grid is used.

## 2. The rank bound

Let $r$ be the active rank. Use Cong's potential $\Phi=\det\Lambda/(2K)^r$, with covolume in the span and value one at rank zero. Each extension divides it by two. Immediately after each extension every rank-$j$ sublattice has covolume at least $(2K)^j$.

Indeed, in the old stable lattice, any rank-$s$ sublattice has covolume at least $(A/\sqrt{s})^s$ by packing balls of radius $A/2$ and inscribing cubes. This is at least $(4K)^s$ for $s\le H$. If the new coordinate is used, its nonzero image is $aK\mathbb Z$ for a positive integer $a$. Multiply the bound on the horizontal kernel by $aK$. This suffices when $j\ge2$ or $a\ge2$. In the remaining case a generator with vertical coordinate $\pm K$ has horizontal length at least $2K$ by the distance test.

During a run of $s$ projections the product of the removed lengths is the covolume of the rank-$s$ sublattice of lifted removed vectors. Each shortest vector is primitive in the then current lattice, so these lifts span the kernel over the integers. Hence the covolume of the projected lattice is the original one divided by that product. Every prefix of the run therefore leaves $\Phi$ at most its post-extension value. An initial projection without extension goes directly to zero. Immediately after any extension $\Phi\ge1$. Starting from $n_0/(2K)$ now bounds the extension count by $\max(0,\log_2(n_0/(2K)))$. This induction is valid up to the first putative violation of the rank bound $H$, which would already require too many extensions.

At a stable state,
$$
       (A/(2K\sqrt r))^r\le\Phi\le N.
$$
In particular $H^r\le N$. Between stable states the rank increases by at most one. This proves the first assertion. For $s$ the rank of the initial lattice or of any lattice immediately after an extension we have, in particular,
$$
       (\text{any fixed power of }H)^s=N^{O(1)},\qquad
       \det\Lambda\le N(2K)^s.                                   \tag{1}
$$

## 3. Enumerating the integer totals

Use the lattice immediately before the current run of projections, or the current lattice if no projections have intervened. Write this lattice as $L$ of rank $s$, with recorded generators $a_j$. The active generators are their orthogonal projections. Test totals against a basis $b_1,\ldots,b_s$ of $L$ having
$$
     \prod_{i=1}^s\|b_i\|\le s^s\det L.                           \tag{2}
$$
For clarity, use an HKZ-reduced basis, available deterministically in $s^{O(s)}$ times a polynomial in the ambient dimension and input bit size after clearing denominators. See [Hanrot and Stehlé, Sections 3.2–3.3](https://perso.ens-lyon.fr/guillaume.hanrot/Papers/kannan.pdf#page=6) for the classical bound. Only the established algorithm is used. Ordinary integer basis conversion by Hermite normal form keeps track of both directions of the integer change between the generators and the basis.

Here is a verification of the coarse product bound. Write $m_i$ for the successive Euclidean minima of $L$. The $i$th orthogonalized basis length is at most $m_i$ by projecting $i$ independent short vectors. Size reduction implies $\|b_i\|\le\sqrt s\,m_i$. For the other factor choose a flag by successively taking a shortest vector outside the preceding span, giving lengths $m_i$, and orthonormal coordinates adapted to that flag. The open box of side lengths $m_i/\sqrt s$ packs by translations by $L$. Indeed a nonzero lattice difference of two points in it with last nonzero coordinate $j$ would have norm less than $m_j$ outside the preceding span. Comparing volumes gives $\prod m_i\le s^{s/2}\det L$, as required.

Write $b_i=\sum_j U_{ij}a_j$ and $a_j=\sum_i V_{ji}b_i$ with integral matrices. For fixed endpoints let $h$ denote the known sum of the potentials. If $z$ is an integer total, then
$$
  z-h=VU(z-h),\qquad
  |(U(z-h))_i|\le B\|b_i\| .                                     \tag{3}
$$
The first equality holds because the residual total evaluates one functional on the projected generators, and the second follows from the price bound and orthogonal contraction.
Enumerate the integers $(Uz)_i$ in the intervals in (3) and reconstruct $z$ from the first equality. Check integrality, all equations and any required real bounds. At rank zero only the potential sum is possible. Since every nonzero vector of $L$ has length at least one, the number of combinations is at most
$$
                 (2B+2)^s s^s\det L = N^{O(1)}
$$
by (1). In the initial rank-one case $n_0\ge1$ suffices. One can round interval bounds outwards to integers with at most a constant increase per coordinate. This lists possible table indices. It does not certify that an index has a realizing matching.

## 4. A finite group adapted to the active quotas

At a stable state take $L=\Lambda$ and $s=r$. Choose $D\ge\max(4B+4,2r/\epsilon,1)$ polylogarithmic and let $M_i$ be the least power of two at least $D\|b_i\|$. Set
$$
               G=\prod_i\mathbb Z/M_i,\qquad
               z\longmapsto ((Uz)_i\bmod M_i)_i .
$$
The order is at most $(2D)^r r^r\det L=N^{O(1)}$. Two bounded-price totals with the same endpoints and the same image agree by (3), since each tested difference is strictly smaller in modulus than $M_i$. The same proof compares an integral target from a bounded-price fractional point with an integer candidate.

The associated test vectors are
$$
                  \sum_i (j_i/M_i)b_i\pmod L .
$$
They give the asserted net by rounding real basis coordinates separately, with total Euclidean error at most $r/(2D)$. In the original quota coordinates choose $\alpha_j$ by reducing $\sum_i j_i U_{ij}/M_i$ modulo one. All denominators divide $\max_i M_i$.
 A common power of two $Q_0=N^{O(1)}$ at least $N^{12}$ divisible by every such denominator can be fixed in advance from (1), (2), $s\le H$ and $H^s\le HN$. The tests themselves can be enumerated without enumerating $(\mathbb Z/Q_0)^p$ for $p$ original coordinates.

There are two useful error checks.

* For a family of differences $\Delta$ of edge vectors with nonnegative weights $p_\Delta$ and $\sum_\Delta p_\Delta\|\sum_e\Delta_e\rho_e\|\le R$, the weighted sum of phase distances changes by at most $\epsilon R$ when a test is replaced by its net point. This holds for differences with canceled potentials and integral quota gains, by the triangle inequality on the circle. For exchanges at $P$ packed under $x$ with added edge capacities $x$ and row loads at most one, one may take $R=\sum_e(x_e+P_e)\|\rho_e\|_1$. This is polylogarithmic on the priced inputs. Thus arbitrarily small inverse-polylogarithmic error suffices for that comparison. For example a vector of length $3K$ in the stable span is at distance $3K$ from the lattice and rounds to a test at distance at least $2K$ if $\epsilon\le K$.
* If a discrepancy has distance less than $1/3$ from zero under **every** group character, it vanishes in $G$. Indeed projecting a nonzero coordinate to its cyclic group, some multiple has distance at least $1/3$. To conclude exact integer equality, both totals must satisfy the price bound. A sufficient certificate is a bound $B_0$ on the initial price together with a bound $B_1$ on the sum of the prices of all subsequently added edges. Take $B\ge B_0+B_1$ and include the target price in this choice. An arbitrary matching with large price need not decode correctly.

## 5. Bit sizes and limits of the reduction

Keep a triangular array of all generators prior to projection, lifting the horizontal combination in each extension by the same coefficients in $[0,1)$ on the unreduced generators. Old removed directions have zero in fresh coordinates. The array has at most $H+1$ columns, denominator dividing $Q_0^{H+1}$ and sum of lengths at most $2^{H+1}(N+(H+1)K)$, since one step at most doubles the sum and adds $K$. For each projection lift the removed vector and subtract integer multiples of earlier removed lifts in reverse order to place its preceding orthogonal coordinates within half their respective removed lengths. Its norm is then at most $(H+2)A$. It is an integer combination in the triangular array and inherits its denominator. The array is nonsingular, so the lift coefficients have polynomial bit lengths by the cofactor formula. Orthogonal projection from the full array is rational with polynomial bit size by solving the Gram equations for the removed lifts. This avoids compounding denominators from repeated projections. Basis changes, rational comparisons and enumeration now have polynomial bit cost by (1). These estimates concern the numerical labels, with the input edge data and endpoint potentials supplied in rational polynomial bit length.

A polynomial *number of totals for one fixed boundary* does not imply a polynomial number of boundaries. Nor does a polynomial group order make an algorithm polynomial if that order is raised to a growing power. The arguments change the projection threshold and the group, so the conclusion is not an improved unconditional running time for Cong's full algorithm. See [the separate accounting of lists and histories](Histories.md).
