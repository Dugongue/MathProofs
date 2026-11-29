# Compiling formal orbit aggregates without enumerating the group

Let a finite permutation group `G` act on `N` variables `X`. Let `P(t,X)` be a polynomial computed by a division-free arithmetic circuit of size `s`, with degree in `t` at most `D`. Work over a field `K` in which `|G|` is invertible. Let `r` be the dimension over `K(t)` of the span of the polynomials `gP(t,X)` for `g∈G`. For every `0≤ν≤D`, the coefficient of `t^ν` in the group average

\[
R(P)(t,X)=\frac{1}{|G|}\sum_{g\in G} (gP)(t,X)
\]

has a division-free circuit over `K` of size polynomial in `s,r,D`. The construction applies to exponential groups and has no variable-cut hypothesis. An exact uniform version holds under `P=NP` with polynomial orbit dimension and efficient evaluation, as specified below.

## Exact coefficient compilation from a small orbit span

Take `r` translates `P_i=g_i P` forming a basis of the orbit span. Because these polynomials are independent, there are `r` linear coefficient functionals giving a nonsingular `r×r` evaluation minor `M(t)`. For the existence proof, choose individual monomial coefficient functionals. They separate polynomials and select an invertible minor. Its entries have degree at most `D` in `t`. Each selected coefficient of `R(P)` also has degree at most `D`, since `R(P)` is an ordinary coefficientwise average. Cramer's rule therefore gives

\[
\Delta(t)R(P)(t,X)=\sum_{i=1}^r A_i(t)P_i(t,X),
\qquad \Delta\ne0,
\]

where `Δ=det M` and `deg Δ, deg A_i ≤ rD`. The zero orbit span gives the zero output directly. The field coefficients of these univariate polynomials can be used as circuit constants.

Put `μ=ord_t Δ` and write `Δ=t^μ Σ_{j≥0} δ_j t^j`, with `δ₀ ≠ 0`. Compute the right side through degree `μ+ν` in `t` by storing truncated coefficient lists at every gate. Multiplication of lists costs `O((rD+D+1)²)` per gate using the ordinary convolution. The translates use copies of the same circuit with permuted variables, and each `A_i` has a dense univariate circuit. Writing `T_j` for the computed coefficients of the right side, the coefficients of the average follow successively from

\[
R_j=\delta_0^{-1}\Bigl(T_{\mu+j}-\sum_{i=1}^{j}\delta_i R_{j-i}\Bigr),\qquad 0\le j\le\nu.
\]

Inverting `δ₀` once selects a field constant. The resulting output circuit has no division gates. All steps have polynomial cost in the stated parameters. If the average vanishes in orders below `ν`, this also gives a border computation of `R_ν` using `t^(−ν)` times the average, represented by only `r` translates over `K(t)`. The exact circuit bound uses the polynomial degree `D` to control coefficient extraction.

## Uniform construction by fixed spaces and differences

Suppose `G` is given by a polynomial-size generating list of permutations, and that `deg_X P` is bounded by `d`. In the uniform version use a prime field of polynomial description length with more than `d` elements. The same algorithm works over the rationals given an exact polynomial-time algorithm producing the polynomial-in-`t` grid evaluations, including their coefficient bit representations. An instance is a circuit whose truncated intermediate coefficient lists have polynomial bit length. Choose an evaluation grid with `d+1` values per variable. It separates the relevant polynomials over `K(t)` by repeated univariate interpolation. The exponentially large matrix indexed by `g∈G` and grid points `a`, with entry `P(t,g a)` in the corresponding action convention, then has rank exactly `r` over `K(t)`. Group membership for an explicitly generated permutation group is computable in polynomial time. [Seress, *Permutation Group Algorithms*](https://doi.org/10.1017/CBO9780511546549)

Grow an invertible minor by searching for one grid point and one group element with nonzero Schur complement. The candidate comprises polynomially many bits. Its exact verifier evaluates the polynomial entries and uses polynomial-time univariate arithmetic and linear algebra over `K(t)`. For prime fields the needed coefficient lists can be obtained through degree `D` by truncation at the gates, and exact rank tests have polynomial intermediate degree bounds by fraction-free elimination. For the rational input variant, the stipulated evaluation algorithm and polynomial-time exact linear algebra give the verifier. The remainder existence predicate is in NP, and under `P=NP` its witnesses are findable by fixing encoding bits successively. The first failure certifies that the selected translates span the entire orbit. This requires polynomial total work when `r,D,d,s` and the input descriptions are polynomially bounded.

Use the evaluation minor to compute each generator's action on the selected basis. In the orbit space `V`, compute the fixed subspace `U=V^G` and the difference subspace `W=Σ_h(h−1)V`, where `h` runs over the generators. Products introduce no new difference directions because `(gh−1)v=(g−1)hv+(h−1)v`, and inverses are positive powers in the finite group. Averaging fixes `U` and kills `W`. Moreover, `v−R(v)` is an average of generator-word differences and lies in `W`. Therefore `V=U⊕W`, and the component of `P` in `U` is precisely `R(P)`. Ordinary linear systems over `K(t)` recover this component without enumerating the group elements. The solved coordinates have common denominator `Δ` of degree at most `rD` by the preceding minor formula, now using grid evaluation in place of coefficient functionals. Multiply the coordinates by `Δ` to obtain the `A_i`, then use exact coefficient extraction as above.

## Valuation control in place of a degree bound

The exact compiler extends to arbitrarily high degree in `t` if a full-rank orbit evaluation minor is visible at low order. More precisely, suppose the grid evaluation matrix has rank `r` and some `r×r` minor has determinant of order at most `M` at `t=0`. Let `ν` be the desired order. With the same group and field hypotheses, exact extraction has circuit size polynomial in `s,r,M,ν`. The uniform polynomial bit construction under `P=NP` uses evaluations truncated through degree `M+ν`. In the rational variant assume these truncated evaluations are available in polynomial bit time. This gives an exact transfer for a parameterized input whose actual degree in `t` may be exponential.

Choose among the full-rank grid minors one with minimum determinant valuation `μ≤M`, and again let its rows give the translated basis `P_1,…,P_r`. The coordinates of any translate in this basis belong to `K[[t]]`. Indeed, Cramer's rule replaces one selected row by the translate's evaluation row. The resulting determinant is zero or another full-rank grid minor. Its valuation is at least `μ`. The chosen denominator has valuation `μ`, so all quotients are integral power series. Thus the chosen basis is a basis of the `K[[t]]`-module generated by the entire orbit. In particular the generator actions preserve this free module and have matrix entries integral at `t=0`.

For uniform discovery, a minor certificate lists its rows and columns. To verify that its determinant has order at most `M`, truncate every entry through order `M`, compute the determinant of the truncated polynomial matrix, and check its first `M+1` coefficients. These truncated determinants can be computed by exact polynomial linear algebra in time polynomial in the certificate size and `M`. A minor visible at precision `M` has a visible subminor of each smaller size by repeated Laplace expansion, because the matrix entries have no negative valuations. The maximum visible size equals `r` under the stated promise. Under `P=NP`, search sizes successively and then find the minimum possible order at size `r` by the same existence tests. The certificate and each test have polynomial bit size. This procedure uses the visibility premise to certify that all the actual rank is represented at the chosen precision.

Truncate the integral orbit module modulo `t^(ν+1)`. Compute the matrices of the chosen group generators and the coordinates of `P` by determinants through order `μ+ν`. Divide numerator and denominator by `t^μ` and invert the denominator's nonzero constant term in the truncated ring. This recovers the exact coordinates modulo `t^(ν+1)`. The fixed-space and difference-space decomposition remains valid over the truncated coefficient ring. The original averaging proof uses only module identities and invertibility of `|G|`, both of which hold there. Compute the fixed component by solving for `u` and `w_h` in

\[
(h-1)u=0\quad\text{for all generators }h,
\qquad
P=u+\sum_h(h-1)w_h.
\]

Here the equations are on the orbit coordinates modulo `t^(ν+1)`. Expanding each coordinate into its `ν+1` field coefficients turns the equations into an ordinary polynomial-size linear system over `K`. The component `u` is unique, since the fixed and difference submodules intersect trivially. Its coordinates now give a truncated combination of the original translated circuits. Multiply coefficient lists and retain order `ν` to get the exact target. This proves the exact compiler with order and pivot visibility in place of a bound on the full parameter degree.

## A sufficient aggregate condition for directed Hamiltonian cycles

Take `G=S_n` acting on the loopless directed-edge variables by relabelling vertices. Assume `P(t,X)` is homogeneous of degree `n` in `X`. For each monomial orbit `O`, denote by `A_O(t)` the sum of its coefficients in `P`. The coefficient of each monomial in `O` in the group average equals `A_O(t)/|O|`. The monomials of directed spanning cycles form a single orbit, of size `(n−1)!`. If, for some `ν`, the coefficient of `t^ν` in every other `A_O(t)` vanishes, while the cycle orbit coefficient is a nonzero scalar, the theorem produces the exact Hamiltonian-cycle polynomial after scalar normalization. This condition permits cancellation among extraneous monomials within an orbit. It applies over characteristic zero or characteristic greater than `n`.

One sufficient way to bound the orbit dimension is invariance of `P(t,X)` under relabelling all but `k` marked vertices. The number of different translates is then at most `n(n−1)⋯(n−k+1)`, giving `r≤n^k`. With `k` fixed and `s,D` polynomial, the exact compilation is polynomial. This statement concerns the symmetries of the formal input polynomial together with its orbit coefficient sums.

## A modular support-only version

Over any field let `G` act transitively on a specified set of squarefree monomials of degree `d`, and suppose `P(X)` is supported on that set. If its orbit span has dimension `r` and contains a nonzero fixed vector, that vector is a scalar times the sum of all the supported orbit monomials. A linear combination of `r` translates of `P` therefore computes the orbit sum. With an explicit generator list and efficient evaluation, the orbit basis and generator matrices are recoverable by the same full-rank search. Solving for a fixed vector gives the compiler if the coefficient on one specified orbit monomial is available for normalization. In the squarefree degree-`d` case, evaluating on the incidence vector of that monomial gives exactly its coefficient. For a fixed finite field, choose an extension field of polynomial cardinality with at least `d+1` elements and use `d+1` of its values per variable for the rank tests. A grid point has polynomial bit length. The basis and all action matrices are defined over the original field and can be recovered there by uniqueness of the solved basis coordinates.

In characteristic `p`, the fixed-vector premise is automatic for a nonzero orbit span of a finite `p`-group. Indeed take a central element of order `p`. Its operator minus the identity is nilpotent, so it has a nonzero kernel invariant under the group. The quotient group acts on that kernel, and induction supplies a common fixed vector. For example, independently swapping the labels of the two alternatives in each of `m` serial directed choice blocks gives a transitive elementary abelian `2`-group on `2^m` spanning cycles. When a weighted witness polynomial distinguishes the choices of only one marked block, its orbit span has dimension at most two. The modular fixed-vector proof then recovers the unweighted cycle sum in characteristic two while allowing exponentially many witnesses.

Classical averaging and permutation-group membership are standard. The sufficient transfer combines exact orbit basis discovery, the fixed-space projection, and controlled formal coefficient recovery. For unrestricted directed Hamiltonicity the archived separation still requires the stated formal orbit-dimension and aggregate hypotheses, or another sufficient construction. This is a complete written proof of the restricted compiler.
