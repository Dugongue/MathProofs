# Short invariant flags for moving tensor constraints

**Research draft.** Let $k=\mathbb F_q$ be fixed and $h$ the smallest power of its characteristic that is at least $32$. Consider ordinary three-tensors given as pencils $T,B:k^n\to M_n(k)$. In addition to
$$
                   P T(x)=B(fx)Q
$$
we require the ground-field label map to satisfy $f A f^{-1}\in\mathcal U$ for a given $A\in M_n(E)$ and an affine space $\mathcal U\subseteq M_n(E)$ of dimension $m$ over an explicit extension $E/k$ of polynomial degree. All three maps must be invertible.

**Theorem.** Assume $n\ge h$. List the eigenvalues of $A$ over the algebraic closure **with algebraic multiplicity**. Assign to each entry the dimension of the corresponding eigenspace. Let $L$ be the $h$th smallest of these numbers. Put $s=m+hL$. Deterministic exact listing admits the following mean bounds for a uniform source.

| Bit time | Working space |
| --- | --- |
| $n^{O_q(s)}$ | $n^{O_q(s)}$ |
| $n^{O_q(s^2\log n)}$ | $\operatorname{poly}_q(n)$ |

The list is streamed. The bounds include the maximum over presentations, targets and allowed constraints with these size bounds inside the expectation. In particular the comparison has polynomial mean time and polynomial workspace if $m,L$ are bounded. These estimates use fixed polynomial input size bounds. No large coordinate rank of any one eigenvector is assumed.

For example, if $A$ has a single Jordan block of size at least $h$ at an eigenvalue of geometric multiplicity one, one may take $L=1$, regardless of its other primary components. The conclusion also applies when $A$ is diagonalizable with at least $h$ simple eigenvalues and the rest arbitrary. A single specified target operator is the case $m=0$.

## 1. Choosing the flag

Take $h$ independent vectors $v_1,\ldots,v_h$ satisfying
$$
          A v_j=\lambda_j v_j+\sum_{i<j}c_{ij}v_i,\qquad
          L_j=\dim\ker(A-\lambda_j I)\le L .
$$
To see that this is possible use the primary spaces for eigenvalues with geometric multiplicity at most $L$. Their dimensions sum to at least $h$. Take initial segments of Jordan chains, using at most $h$ eigenvalues. Each selected eigenvalue needs degree at most $n$ over $E$, so all operations take place over an extension $E'$ of degree at most $n^h$ over $E$. It suffices to adjoin roots successively until the already available generalized eigenspaces of the desired multiplicities have total dimension at least $h$. One can first determine the multiplicities by factoring over $E$ and testing ranks at one root of each factor in its own extension. Conjugate roots give identical dimensions.

These operations take deterministic polynomial time. For clarity, over a finite field of fixed characteristic one can separate irreducible factors of a square-free polynomial by solving for the prime-Frobenius fixed space in the quotient. It consists of all independent prime-field constants on the factors. Gcd splits by a basis and the possible constant values recover every factor. Derivatives, gcds and extraction of prime-characteristic roots handle repeated factors. Use the factored polynomials and elimination to find the generalized eigenspaces and the chain bases. For each extension one adjoins a root of a selected irreducible factor over the current field. The number of such adjunctions is bounded by $h$.

Enlarge $E'$ further if necessary to meet polynomial grid size requirements by the field construction in [growing images, §4](../TensorTraceExtensions/Growing.md). This does not change any ranks. Use the scalar extension of $\mathcal U$ in the search and check original membership on every output.

## 2. Removing redundant parameters

Use the source test of the [geometric tuple theorem, §6](Geometric.md) on the chosen $v_j$. When it accepts we have polynomially many systems of polynomial equations on unknown images $u_j$. For every genuine image tuple one of these systems vanishes with full differential rank in all $hn$ coordinates. The system comes from the tensor alone.

At a genuine solution write $N_*=fAf^{-1}$, $u_j=fv_j$. Parameterize $N=N_0+\sum_{a=1}^m t_a N_a$ in the extended target space. Require all rows of
$$
               (N-\lambda_j I)u_j=\sum_{i<j}c_{ij}u_i .
               \tag{1}
$$
Adapt [the one-vector argument](Eigenmatrix.md) to the simultaneous equations. Select an index set $I_0$ for which the tuples $(N_a u_j)_{j=1}^h$, $a\in I_0$, are a basis for the span of all those tuples. At the genuine $u$, any choice of coefficients outside $I_0$ extends uniquely and affinely in the remaining coefficients to make (1) hold.

For each $j$ fix a nonzero minor of size $n-L_j$ of $N_*-\lambda_j I$. On the affine family just described, the product of these minors is a nonzero polynomial of degree at most $hn$. Thus a grid of $hn+1$ values per exterior coefficient contains a choice preserving all minors. The adjusted matrix need only satisfy (1) at the genuine tuple and keep those minors nonzero. It need not be conjugate to $A$.

Try all the indicated subsets, minor positions and grid choices. Their number is at most
$$
         2^m(hn+1)^m\prod_j\binom n{L_j}^2=n^{O_q(s)} .
$$
In each branch retain the $|I_0|$ matrix coefficients as unknowns. In order of increasing $j$, retain as new variables the $L_j$ free entries of $u_j$ outside its chosen pivot columns. Solve the pivot rows of (1) for the other entries by the corresponding inverse minor. The right side only uses previously determined vectors. This yields rational formulas in at most $s$ variables, of polynomial degree since there are only $h$ steps. Products of the pivot determinants give common denominators by successive substitution.

## 3. Isolated candidates

Keep the full equations (1) and the tensor equations on the chosen chart. Substitute the rational formulas and clear denominators, evaluating by adjugates and homogenization as in [the one-vector proof](Eigenmatrix.md). The degrees remain polynomial. At the genuine tuple with adjusted coefficients all denominators are nonzero. A variation annihilating the resulting differentials first gives $\dot u_j=0$ for all $j$ by the tensor equations. This kills the free entries. By (1) it then gives
$$
                     \sum_{a\in I_0}\dot t_a(N_a u_j)_j=0,
$$
which kills every remaining variable. Hence some square subsystem has that point as a simple zero.

Try every such subsystem and use the [simple-root procedures, §§2–5](../TensorTraceExtensions/Growing.md). Their proofs apply to these systems with the variable count bounded by $s$. If $s>hn$ use the unconstrained tuple algorithm on $hn$ variables instead, followed by filtering. For each candidate with nonzero pivot determinants, compute its image tuple and apply the geometric theorem's ground completion. Verify the tensor equations, invertibility and the actual membership of $fAf^{-1}$ in the given space. Deduplicate by replaying earlier candidates for a given tuple, at most squaring the time. Every ground transporter has exactly one tuple on the fixed flag.

On source decline use the unrestricted fallback in the [geometric theorem](Geometric.md), filtering by the extra constraint. Its simultaneous exceptional estimates prove both total mean bounds, including adaptive choices. $\square$

## 4. Application to an intrinsic operator

Suppose an operator on the label matrix space transforms by conjugation of its matrix arguments and by a known scalar weight with boundedly many possible values. Pick an eigenmatrix $A$ in an eigenspace of dimension $m$ and use the corresponding target eigenspace as $\mathcal U$, as in [the eigenmatrix application](Eigenmatrix.md). Mismatched dimensions exclude that scalar guess. This recovers the unrestricted transporter whenever the constraints are necessary and all scalar guesses are tried. Only the coefficient eigenspace dimension and the $h$th multiplicity statistic of the chosen eigenmatrix enter $s$.

For the [operator on the matrix space in characteristic two](../TensorTraceExtensions/Orthogonal.md) the construction cost is $2^n\operatorname{poly}_q(n)$ in polynomial space. Thus for $q\ge4$ this cost fits the square-root bound. For bounded $m,L$ the comparison after construction is polynomial on the simultaneous source event. The probability that such an eigenmatrix exists has not been established here. On the binary field the stated construction cost itself exceeds the square-root budget.
