# Recovering synthetic seam energies with few cycles

Let $H$ be a known simple graph on $n\ge1$ axes with cycle rank $k=|E(H)|-n+c(H)$, counting isolated components. Suppose the positive-energy graph is an unknown subgraph of $H$.

**Theorem.** Under the unary difference formula of OpenAI, [Synthetic arithmetic cohomology I. Construction and Riemann–Roch](https://github.com/openai/math/blob/main/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/paper.pdf), §13.9, p. 111, at a wide twist with positive normalization, at most

$$
2^k(1+k+k^2)(2+2n+|E(H)|)
$$

section lengths determine all adjusted widths, pair energies and the normalization. Only nonnegative integral uniform pin increases are needed. The bound is linear in the number of axes for fixed cycle rank.

Here is the precise input, which also gives an abstract version independent of the arithmetic construction. Let $L(x)$ be the length at a vector of increases $x$. Let $M$ have diagonal the initial widths and off-diagonal entries the nonnegative square roots of the energies. Whenever deleting $S$ leaves a forest on $U$, require

$$
\left(\prod_{i\in S}\Delta_i\right)L(x)
=\lambda\det(M_{UU}+\operatorname{diag}(x_U)),
\quad\Delta_i L(x)=L(x+e_i)-L(x),\quad\lambda>0.
$$

This follows in the cited setting because wideness persists, so Euler lengths equal section lengths, and the matching polynomial on the remaining forest equals its determinant. No determinant identity on a cyclic graph is assumed.

## Covering pairs

Protect any set of at most two vertices. Delete an unprotected vertex on a cycle while any cycle remains. Each step decreases cycle rank by at least one since removing just one incident cycle edge already does so and further deletions cannot increase it.

Choose such a deletion set $S_0$ without protection. For each $s\in S_0$ choose $S_s$ protecting $s$. For each $t\in S_s$ choose $S_{st}$ protecting both. Every pair survives somewhere. If it meets $S_0$ in $s$, the other vertex either survives with it after deleting $S_s$ or is one of the protected choices $t$. Every singleton survives too. This gives at most $1+k+k^2$ forests.

## Sparse inversion

For each chosen set interpolate its mixed difference at $x=t\mathbf1$ as a polynomial of degree at most $|U|$ from $|U|+1$ consecutive nonnegative integer samples. Each sample costs at most $2^k$ lengths by inclusion-exclusion. The leading coefficient is $\lambda$. Choose an integer $t$ above the absolute values of all roots, for instance using the Cauchy coefficient bound. Since the roots are negatives of eigenvalues, $M_{UU}+tI$ is positive definite.

Measure the same difference there, then with one extra unit at each surviving vertex separately, then with one extra unit at both endpoints of each surviving edge of $H$. Write $D,D_i,D_{ij}$ for these values. Conjugate the shifted matrix by the signs of a bipartition to get $P$ with nonpositive off-diagonal entries. Its inverse $C$ is entrywise nonnegative by the geometric series for $I-P/c$ with $c$ above the largest eigenvalue. As in the cited forest argument, expansion in the changed columns gives

$$
C_{ii}=D_i/D-1,\qquad C_{ij}=\sqrt{(D_iD_j-DD_{ij})/D^2}
$$

on measured edges. These entries suffice. If $j$ separates $i$ from $l$ in a tree then $C_{il}=C_{ij}C_{jl}/C_{jj}$. Indeed the Schur complement of $C_{jj}$ in $C$ is the inverse of the principal submatrix of $P$ deleting $j$, hence block diagonal across the remaining components. Different trees have zero cross entries. Induction on distance fills in the entire inverse. Invert it, subtract $t$ on the diagonal and square off-diagonal entries. Pair coverage now gives all requested data within the stated count.

## What the differences leave undetermined

On the unit Boolean cube subtract from $L$ the matching polynomial with edge weights minus the energies and unmatched vertex weights the shifted widths, multiplied by $\lambda$. In the unique multilinear interpolation of the residual the allowed monomials under the displayed rule alone are exactly

$$
\prod_{i\in A}x_i\qquad\text{such that }H[V\setminus A]\text{ contains a cycle}.
$$

Indeed the matching part has the required differences by keeping only matchings missing the differentiated vertices. A difference on $S$ kills the monomials missing some member of $S$, with distinct surviving monomials remaining distinct. A monomial survives some required difference precisely when deleting its entire support leaves a forest. Conversely any linear combination of the displayed monomials is invisible to all required differences even on the full integer grid.

For a unicyclic envelope with cycle vertices $Z$ the residual on that cube is therefore an arbitrary function of the coordinates outside $Z$ under this rule. Given the matching part alone, exactly $2^{n-|Z|}$ cube evaluations are needed in the worst case to specify it. Take one representative per outside assignment. Necessity follows by changing one unseen assignment. For a bare triangle this leaves one constant. Additional arithmetic identities may restrict actual residuals. The recovery theorem does not compute the constant from the energies.
