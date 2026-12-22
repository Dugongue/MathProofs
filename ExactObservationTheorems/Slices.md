# Four matrix slices and a two-thirds exponent for separating degree

Over any algebraically closed field and for every sufficiently large $r$, there is an affine line in format $4\times r\times r$ whose intersections with the border rank and border cactus rank loci of threshold $r$ coincide and consist of finitely many, at least $\exp(\Omega(r^{2/3}))$, distinct points. Thus every polynomial separating any remaining point on this line from either locus has at least this degree.

We use [the moving plane construction](../FewSliceEquations/FourSlices.md) and the [weighted incidence problem](../EquationComplexity/FourImproved.md). In the moving plane argument a common collision must avoid the zeros of a Plücker coordinate. The full ambient degree estimate charges for all the central copies. We instead use a pencil with two repeated central slopes. Its second-order operators at infinity control the exceptional subspaces, so a general choice of chart leaves a much smaller degree budget.

## 1. Incidence data

Take the star in Sections 1–4 of the weighted incidence problem with parameter $k$ divisible by 32. Its central space $U$ has dimension $2k$ with prescribed dimension $k$, and the 65 sources have total dimension $O(k)$ and arrows into $U$. The final linear test on the special source $F$ selects $\exp(\Omega(k^2))$ distinct scalar parameters from a finite solution set. Give $F$ weight one, the other sources weight $b$, and the center weight $2bc$, where $b$ is 3 or 5 and $100k\le c\le 100k+2$, both prime to the characteristic when positive. The dimension recovery of Section 4 applies verbatim. Indeed $2bc$ exceeds the total weighted source dimension, the special source dimension is one modulo $b$, and the cost estimate uses only $b\ge2$.

Choose $l$ between $Ck$ and $Ck+2$, prime to the characteristic when positive, with $C$ a sufficiently large absolute constant. Set $a=lbc$. Use $l$ times the weight as copy count at every vertex. The center therefore has $2a$ copies.

## 2. Pencils

Write $\mu=\lambda-x$. For each source of copy count $d$, take the curve
$$
 \lambda^d+\alpha\mu^d=1+\alpha
$$
with separate general scalars $\alpha$. Its projective closure is smooth, hence irreducible. After making the polynomial monic in $\lambda$, realize it by a matrix pencil of diagonal slopes and a weighted cyclic shift, as in Section 3 of the moving plane construction. Indeed the top homogeneous part splits into distinct linear factors and the edge weights supply the constant term. The slopes are disjoint across sources and avoid zero and one.

At the center use
$$
 \lambda^a\mu^{a-l}(\mu^l-\gamma)=1-\gamma
$$
for general $\gamma$. This curve is irreducible. In the variable $1/\lambda$ the equation is Eisenstein at any simple root of $\mu^l-\gamma$, and clearing denominators introduces no factor. Realize this polynomial by a weighted cyclic shift on alternating slots $A_i,B_i$ for $1\le i\le a$, in order $A_i\to B_i\to A_{i+1}$ cyclically. Use slopes zero and one respectively. Constants on the diagonal are zero except on the last $l$ slots of type $B$, where they are the distinct roots of $\mu^l-\gamma$. The product of the nonzero shift weights is $1-\gamma$.

All curves contain the grid $\lambda^l=\mu^l=1$. Make the change $x=\xi+\eta\lambda$ for general $\eta$ and renormalize each row to restore monicity. The grid has $l^2$ distinct $\xi$ coordinates. At every grid point the common eigenvalue is simple in each pencil. Indeed the gradient is nonzero there (at the center use the partial derivative in $\lambda$ holding $\mu$ fixed), and only finitely many projection directions must be avoided. All coordinates of corresponding left and right eigenvectors are nonzero by the cyclic equations. We need simplicity only at this eigenvalue. Slopes transform by the same injective fractional linear map. Denote the resulting pencils by $N_s+\xi D_s$. The central constant matrix retains the cyclic shift pattern and the diagonal split into zero and distinct nonzero entries.

## 3. Arrays and choices of complements

Tensor each pencil with the identity of its vertex space. Add the inclusion arrows in the constant matrix from one copy of each source to one central copy. Write the ordinary pencil as $N+\xi D$. At each vertex split its copies into groups with common slope and common diagonal constant. In each group of $j$ copies of a vertex $V_s$ of prescribed dimension $y_s$, choose a general complement space $X$ of dimension $j(\dim V_s-y_s)$ and a complementary $Y$. We use the same letters for the sums. The choices of $X$ can be transverse to the repeated solution spaces simultaneously since these are finite. They will be further specified below.

Here are details ensuring this freedom in the array. Put the scalar test into a forbidden one-dimensional $X$ slot with a fresh slope, with input from one copy of $F$. Include this slot temporarily in $X$. The lower left block $G:X\to Y$ of $N$ is zero between equal slopes, since there the diagonal blocks are scalar on each group and the chosen splitting respects groups. Hence for $D=\operatorname{diag}(D_X,D_Y)$ we have
$$
 G=D_Y S-S D_X
$$
by dividing the unequal-slope entries by their slope differences, taking equal-slope entries of $S$ zero. Adjoin a forbidden $X_0$ of dimension $\dim Y$ and a compulsory $Y_\infty$ of dimension $\dim X$, each with a new scalar slope. Replace $S$ by the invertible block matrix
$$
 \begin{pmatrix}S&I\\I&0\end{pmatrix}
$$
from the enlarged first side to the enlarged second side. Extend $G$ by the displayed Sylvester formula and otherwise extend $N$ by zero. All new arrows leave a forbidden or enter a compulsory space. Identify the two enlarged sides by this invertible matrix. Thus the lower left block has precisely the required difference form in Section 1 of the moving plane construction. Take its extra row and column constraints to forbid $X_0$ and the test slot and require $Y_\infty$. All identifications are independent of the scalar parameter since the test enters only the upper blocks.

Write $h$ for the common enlarged side dimension. The cited construction gives membership for each star solution via its constant invariant graph. Conversely membership in either locus gives a plane $Z(\xi)$ of dimension $h$, with the prescribed compulsory and forbidden slots, invariant under the enlarged pencil. Crucially
$$
 (I+\xi T_0)Z(\xi)
$$
has Plücker degree at most $h$, before undoing the shear in Section 1 there. Here $T_0$ maps the second side isomorphically to the first and kills the first. Removing the fixed slots leaves an invariant plane $W$ on the ordinary copies, with the test holding on its source projection.

## 4. Controlling the limit plane

Let $t=1/\xi$. The limit $W_0$ at $t=0$ is invariant under $D$, and splits by slopes. The central parts each have dimension $az$, where $2az$ is the dimension of the intersection of $W$ with the center. Indeed the characteristic polynomial on this intersection is the central irreducible polynomial to the power $z$ by the field action, and the source projection has the analogous factors with exponents $z_s$. Rescaling to $D+tN$ and taking characteristic polynomials at the limit proves the assertion since no source slope is central. The dimension equality gives
$$
 2bc(z-k)=\sum_{\text{sources }s} \mathrm{weight}(s)(y_s-z_s),
$$
so $z=k$ even before recovering any inclusions.

We detail what invariance forces inside a central slope space. Over the formal power series ring, split $D+tN$ into its separate slope blocks by a basis change equal to the identity modulo $t$. This can be done recursively by eliminating off-diagonal terms of each positive order using the nonzero slope differences. The associated projectors are polynomials in the operator over that ring by coprimality of the block characteristic polynomials. They preserve the saturated lattice of $W$. On the slope $\delta$ the first-order coefficient is $N_{\delta\delta}$ and the second-order coefficient is
$$
 \sum_{\epsilon\ne\delta}
 \frac{N_{\delta\epsilon}N_{\epsilon\delta}}{\delta-\epsilon}.
$$
Indeed taking the block as a graph over its slope space gives first-order graph components $N_{\epsilon\delta}/(\delta-\epsilon)$ and substitution gives the formula. Source blocks cannot contribute since arrows between sources and center are one-way.

Subtract the slope scalar and divide by $t$, preserving the lattice by saturation. For the $B$ slope, split once more by the distinct diagonal constants of this first-order term. The next coefficient on the zero constant block is the compression of the displayed second-order coefficient there, by the same first-order calculation. Thus on all $A$ copies and on the first $a-l$ copies of $B$, the limit subspaces are invariant respectively under a weighted cyclic permutation and a weighted single nilpotent chain on copy indices, each tensored with $I_U$. Indeed the two-step paths advance by one slot of the same type, and deleting the consecutive exceptional $B$ slots cuts its cycle into a single chain. The exceptional $B$ slots split individually.

For either large group of $j$ copies the variety of possible invariant subspaces of any dimension has dimension at most $4jk^2$. A cyclic operator on $j$ slots repeated $2k$ times gives a module generated by $2k$ elements over the polynomial ring in one variable. Every submodule is generated by at most $2k$ elements, by lifting to a free module over this principal ideal domain. Taking spans of the iterates of these generators on each constant-rank stratum gives the dimension bound.

For a fixed $p$-plane in this group the condition on a complement choice $X$ of dimension $jk$ that the intersection have dimension at least $q$ costs at least $q(jk-p+q)$ in codimension by the Grassmann incidence count. Consequently a general $X$ works simultaneously for every possible invariant plane, with intersection dimension at most
$$
 \max(0,p-jk)+2k\sqrt j.
$$
The first group has $p=ak$, and the second has $p\le ak$. Counting the exceptional slots and all sources by their entire dimensions and noting that the compulsory summand is on the second side gives
$$
 q_0=\dim(Z(\infty)\cap\text{first side})=O(k\sqrt a+lk).
$$
These choices apply uniformly in the test parameter. The limit restrictions used only the ordinary pencil before the test.

## 5. Degree and collisions

Write $e$ for the Plücker degree of $Z$, using primitive polynomial coordinates. The shear has determinant one with polynomial inverse, so the transformed coordinates remain primitive. At infinity the map $I+t^{-1}T_0$ on the saturated lattice of $Z$ has $h-q_0$ elementary divisors of valuation $-1$ since the leading map has that rank. All remaining valuations are at most one since the inverse on the ambient space has at most a simple pole. More explicitly, a primitive vector of this lattice is ambient primitive and cannot map into $t^2$ times the ambient lattice. Taking the top exterior power shows that the degree after shear is at least $e+h-2q_0$. The bound $h$ therefore implies
$$
 \deg W\le e\le 2q_0=O(k\sqrt{kl}+kl).
$$
The first inequality follows by reading the coordinates containing a fixed basis of the compulsory summand. All implied constants are independent of $C$. Thus for $l$ as chosen with $C$ sufficiently large this degree is strictly less than $l^2$.

Choose a nonzero Plücker coordinate using the generic projection rank in source rows. At some grid point it stays nonzero. Section 5 of the moving plane construction now applies. In detail the source projection and central intersection specialize without change of dimension. The projected space still splits by sources since their coordinate projectors preserve it generically. On each summand and the central intersection the characteristic polynomial remains the corresponding pencil polynomial raised to the prescribed exponent $z_s$ or $z$. At the common simple eigenvalue the eigenspaces thus have the copy eigenline tensored with subspaces of the vertex spaces of those dimensions. Lifting a source eigenvector into the plane, applying the pencil minus the common eigenvalue and contracting with the central left eigenvector gives the inclusion into the central subspace, since both relevant copy coordinates are nonzero. The test similarly descends. The weighted incidence result forces all dimensions and recovers a star solution.

The array depends affinely on the single parameter and the intersection just proved is finite and nonempty. Compression uses sides and threshold $O(h)=O(k^3)$, with the padding of the moving plane construction available at every larger threshold. Taking $k$ a sufficiently small constant times $r^{1/3}$ rounded down to a multiple of 32 proves the assertion by the univariate root bound.
