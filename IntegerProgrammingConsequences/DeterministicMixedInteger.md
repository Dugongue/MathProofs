# Deterministic mixed-integer programming in single-exponential time in the number of inequalities

**Theorem.** Given $m$ rational inequalities

$$
Ax+By\le b,\qquad x\in\mathbb Z^n,\quad y\in\mathbb R^s,
$$

one can decide feasibility and return a solution, or optimize a rational linear objective including detection of unboundedness, deterministically in

$$
2^{O(m)}\operatorname{poly}(L)
$$

bit operations, where $L$ is the binary input length. There is no bound on coefficients or variable ranges. In particular this gives deterministic $2^{O(n)}\operatorname{poly}(L)$ time for integer programming with $O(n)$ inequalities. A running time singly exponential in the number of integer variables alone for arbitrarily many inequalities is outside this statement.

We use the first, Gaussian-fiber algorithm of [Letwin, Reis and Rothvoss, *Integer Programming in Single-Exponential Time*, version 1](https://hexagonmath.org/2612.01564v1), denoted by LRR. The proof below replaces its random calls. Its geometric and tree-size theorems are inputs. Two features of the deterministic integration argument are useful here. The integrals are over images of polyhedra, and they can involve Gaussian probabilities that are extremely small. We use the face lattice of a lift to compute moments, and truncate the Gaussian with a uniform **relative** error for every fiber.

## 1. Exact polynomial moments in an image

Suppose $P$ is a bounded rational polytope given by $a$ inequalities and any number of linear equations, and $Q$ is its rational affine image. For output dimension $d=O(a)$ and integer $D\ge0$, all moments in the image through total degree $D$ can be found in $2^{O(a+D)}\operatorname{poly}(L)$ bit operations. The measure for full-dimensional $Q$ is ordinary Lebesgue measure in the output coordinates. In smaller affine spans one may specify rational coordinates. Empty sets and dimension drops can be tested by rational linear programming.

First enumerate the vertices of $P$ and all its faces by subsets of active constraints, working in its affine hull. There are at most $2^a$ faces. For each nonempty face $F$, test if some linear functional on the image, pulled back to $P$, is constant on the vertices of $F$ and smaller by at least one at every other vertex. These are linear feasibility tests of at most singly exponential size. Include the whole polytope. This enumerates exactly the inverse images of faces of $Q$, since each face is exposed and the gap can be rescaled. The corresponding image vertices give affine spans and the inverse images give the inclusion order. This also works for nonsimple polytopes.

For each $k$-face $F$ of $Q$ choose a rational origin and basis of its affine span, with basis matrix $B_F$ in the output space. Write $I_F(f)$ for the integral of $f$ with respect to Lebesgue measure in these coordinates. For the full-dimensional top face use the identity basis. A vertex has unit mass. For $k>0$ fix a vertex $p\in F$. For each facet $G$ of $F$, set

$$
h_{FG}=|\det [\, B_G,\ p_G-p\,]_{B_F}|,
$$

where $p_G$ is any point of $G$ with rational coordinates and the columns are expressed in the basis $B_F$. For a multi-index $\beta$ with $r=|\beta|$, the divergence theorem applied to $(x-p)x^\beta$ in the affine span gives

$$
(k+r) I_F(x^\beta)=
\sum_{j : \beta_j>0}\beta_j p_j I_F(x^{\beta-e_j})
+\sum_{G\text{ facet of }F}h_{FG} I_G(x^\beta).
\tag{1}
$$

Indeed the radial derivative contributes $r x^\beta-\sum_j \beta_j p_j x^{\beta-e_j}$. The normal flux on $G$ is the height times the area conversion, exactly the displayed determinant. Processing faces and degrees in increasing order needs at most $2^a\binom{d+D}{d}$ entries.

The vertices and basis changes have polynomial bit length by minors. For exact arithmetic, unroll (1) as sums of products of length at most $k+r$ times vertex moments. The product of all denominators of the recurrence coefficients and vertex coordinates raised to power $2(a+D+1)$ is a common denominator. Its bit length is at most singly exponential. The absolute sizes before cancellation also have at most singly exponential bit length by the same depth bound. Hence ordinary rational arithmetic suffices. This proof never enumerates complete flags.

## 2. Integrating the Gaussian fibers

Suppose the current full-dimensional polytope in coordinates $(y,x)\in\mathbb R^v\times\mathbb R^e$ is the image of a bounded lift given by

$$
P=\{(y,x,u):A y+B x+C u\le d\},
$$

with $O(m)$ inequalities and $v+e=O(m)$. Equations may be written as pairs of inequalities. Write $K$ for its image in $(y,x)$, $K_y$ for the fiber and $Y$ for the projection onto $y$. Work in a rational positive definite metric $G$ on the hidden $x$-space. For $y\in Y$ let $X(y,z)$ be the $G$-nearest point to $z$ in $K_y$ and put

$$
R=z-X(y,z),\qquad Q=R^{\mathsf T}G R,\qquad A_0=\partial_z X(y,z).
$$

In the joint law of $(y,z)$ with density proportional to $\exp(-\pi Q)$ on $Y\times\mathbb R^e$, we seek the covariance of $y$ and the mean of $A_0$. This is the Wills weight of LRR after a constant change of volume coordinates. In orthonormal metric coordinates the mean of $A_0$ is exactly their derivative matrix $M$ by the Gaussian integration by parts in LRR Section 4.4. In rational coordinates $A_0$ is self-adjoint in $G$. We compute $G\mathbb E A_0$ as a symmetric bilinear form.

For $0<\varepsilon<1/4$ we will obtain relative Loewner error $\varepsilon$ for the covariance and additive error between $-\varepsilon G$ and $\varepsilon G$ for that bilinear form, in time

$$
2^{O(m)}\operatorname{poly}(L,1/\varepsilon).
\tag{2}
$$

Here $L$ includes the current data. If $e=0$ use (1) directly. If $v=0$ the covariance request is void.

### The affine pieces

Enumerate the faces $F$ of $K$ together with their full inverse images $F'$ in $P$ as in Section 1. Discard those whose $y$-projection has smaller dimension than $v$. Let $I$ be the indices tight on all of $F'$. Consider the following region in $(y,z)$, specified by a lift,

$$
(y,x,u)\in F',\qquad
G(z-x)=B_I^{\mathsf T}\lambda,\qquad
C_I^{\mathsf T}\lambda=0,\qquad \lambda\ge0.
\tag{3}
$$

The conditions imply $x=X(y,z)$ by the supporting inequality on the fiber. Conversely take the minimal face $F$ of $K$ containing $(y,X(y,z))$. A point in the relative interior of a polytope image lifts to the relative interior of the original polytope, as one sees by taking a small positive mixture with the barycenter of all vertices and lifting the remaining point. Apply this to $F'$ and $F$. At that lift the active set is precisely $I$. The normal cone formula for the polyhedron with $y$ fixed now gives (3). Thus the regions cover up to a null set.

In this region $X$ is the metric projection on the affine fiber of $\operatorname{aff} F$ at $y$. Indeed the residual is orthogonal to every direction parallel to that affine fiber. Such a direction lifts to a direction in $\operatorname{aff} F'$ with zero $y$-component and hence vanishing active rows. Consequently $X$ is rational affine in $(y,z)$ and $A_0$ is the constant $G$-orthogonal projector onto the direction space of the affine fiber. In particular $0\preceq G A_0\preceq G$.

Distinct regions overlap only in null sets. On the region for $F$ the affine map $(y,z)\mapsto(y,X(y,z))$ extends to a surjection onto $\operatorname{aff} F$ by the affine projection formula. The preimage of a proper face has smaller dimension. Membership in two regions forces the same nearest point in the intersection of the two faces, proper in at least one. Lower-dimensional regions contribute zero.

### A cutoff using linearly many inequalities

Put $N=m+1+\lceil\log_2(1/\varepsilon)\rceil$, increasing the coefficient of $m+1$ if needed so $e\le N$. Uniformly in $y$, for $W_y(t)=\int \exp(-\pi t Q)\,dz$,

$$
W_y(1/2)\le 2^{e/2} W_y(1).
$$

Indeed center the fiber at any of its points. Scaling by $1/\sqrt2$ shrinks it into itself, and changing variables gives the inequality. The relative mass of $Q\ge H$ is therefore at most $2^{e/2}\exp(-\pi H/2)$. For $H$ a sufficiently large constant times $N$, this is below $\varepsilon/100$.

We give a rational polyhedral cutoff containing $Q\le H$ and contained in $Q\le C H$. First use rational $LDL^{\mathsf T}$ and dyadic approximations of the square roots of the diagonal to get a rational $S$ with $\sqrt Q\le\|S R\|_2\le2\sqrt Q$. Approximate the norm of $S R$ by a balanced binary tree, padding with zeros to a power of two. Leaf variables dominate both signs of their inputs. At height $j\ge1$ take a parent variable dominating the scalar products of its two nonnegative children with each vector

$$
\left(\frac{1-t^2}{1+t^2},\frac{2t}{1+t^2}\right),
\qquad t=\frac{\ell}{4j},\quad 0\le\ell\le4j.
$$

The smallest admissible parent lies between $(1-1/(8j^2))$ times the Euclidean norm of the pair and that norm. The angles $2\arctan t$ span a quadrant with gaps at most $1/(2j)$. All coefficients are nonnegative. Induction shows the minimum root value lies between an absolute positive constant times $\|S R\|_2$ and $\|S R\|_2$ since the product of these lower factors is positive. The number of inequalities is $O(e)$ by summing $O(ej/2^j)$. Bound the root by $2\lceil\sqrt H\rceil$. These inequalities give the claimed cutoff and bound all tree variables because the two endpoints are included.

Inside the cutoff the lifts in (3) can be made bounded. The original lift is bounded and the cutoff bounds $z$ to polynomial bit magnitude. For any feasible right hand side the nonnegative multiplier system has a basic feasible solution, bounded by $2^{\operatorname{poly}(L+\log N)}$ by the nonzero minors of its fixed matrix and the right hand side bound. Add such coordinate upper bounds. Only $O(m)$ rows are used.

### Polynomial integration and error

On $0\le Q\le C H$ one can approximate $\exp(-\pi Q)$ to relative error $\varepsilon/100$ by a rational polynomial in $Q$ of degree $O(N)$. Approximate $\pi$ to absolute error $O(\varepsilon/H)$ and truncate the exponential series. For argument magnitude at most $C'H$, the absolute Taylor error at degree $r$ is at most $(C'H)^{r+1}/(r+1)!$ for the negative argument. Taking $r$ a sufficiently large multiple of $N$ makes this smaller than $(\varepsilon/300)e^{-C'H}$. The required coefficients have polynomial bit length.

On every region $Q$ is rational quadratic. Use (1) on its cutoff image in $(y,z)$ for this polynomial weight, the weight times $y$ and $yy^{\mathsf T}$, and the weight times the constant $G A_0$. Sum the integrals, then normalize. There are $2^{O(m)}$ images, each with $O(m)$ lift inequalities, and total degree $O(N)$. Polynomial expansions have $2^{O(N)}$ coefficients of at most singly exponential bit length. This proves the cost (2).

The unnormalized marginal of $y$ is within factors $1\pm\varepsilon/30$ of the desired marginal by the uniform tail bound. After normalization, minimizing expected squared deviations over all centers gives the claimed relative covariance guarantee, including in very narrow directions. The joint probability law changes by at most $\varepsilon/10$ in total variation, so integrating $0\preceq G A_0\preceq G$ gives the required additive error. One may tighten the working tolerance by a constant and round the output to polynomial bit length. Indeed a full-dimensional rational image contains a ball and lies in a ball with polynomial logarithmic radii by a simplex of image vertices and the vertex bit bounds. The weight $W_y(1)$ lies between the Gaussian integral for a singleton and that for an enclosing ball, so the ratio of its maximum to minimum is at most $2^{\operatorname{poly}(L)}$ by the metric eigenvalue bounds and elementary Gaussian tails. These ball and density bounds give a covariance eigenvalue lower bound $2^{-\operatorname{poly}(L)}$ by integrating over the inner ball. The same scale control holds for the smallest eigenvalue of $G$ by rational minors. Thus coefficient rounding can be absorbed in both error budgets.

## 3. Substitution into the lattice algorithm

For now assume a bounded polytope in at most $O(m)$ integer coordinates presented as the image of a bounded rational lift with $O(m)$ inequalities. Use LRR Sections 2–5 with the following deterministic subroutines.

* For their Proposition 2.1 use the deterministic minimum normalized determinant search proved in the appendix below. Their block selection and scale choices allow any fixed approximation factor.
* In a positive-dimensional node after the inner-ball test, use Section 2 above to estimate the visible covariance and derivative. In the notation of LRR, $\delta_J=(J+1)^{-4}$ with $J$ polynomial in the original bit length. Taking $\varepsilon$ a small constant times $\delta_J$ suffices for the two overlapping alternatives of the derivative test. No finite differentiation in the stretch parameter is needed.
* For the uniform moments used to enumerate projected lattice values, use (1) on the corresponding image. LRR's remaining enumeration uses separation, grid traversal and deterministic Euclidean closest vector. Separation on an image or section of the given polytope follows from rational linear programming.

The first LRR recursion adds affine equations when branching or restricting to a single layer. It changes the visible projection and hidden metric without adding inequalities to describe the underlying section. Store equations by a basis and work in the rational coordinates of the current affine space. Thus all lifts used here have $O(m)$ inequalities, including coordinate and affine-map equations written in pairs. The inner-ball test precedes the moment calls, including on lower-dimensional inputs. LRR's section, projection and metric bit bounds use the guaranteed numerical accuracies, and the rounded deterministic answers above have those accuracies. Their size bound for the recursion is $2^{O(m)}\operatorname{poly}(L)$ when the subroutines satisfy their contracts. Multiplying by the deterministic per-call bound retains that complexity. Coordinate binary search to recover a witness imposes only fixed coordinates and a current threshold in each decision.

## 4. Arbitrary numbers of variables

For feasibility, clear denominators and replace the integer image $A\mathbb Z^n$ by a basis of this lattice in its span, found by Hermite normal form with preimages. Replace the real image of $B$ by a basis of its column space. This leaves at most $m$ integer and $m$ continuous variables, with polynomial bit length. For optimization perform the same operations on the maps with the objective appended as an extra scalar component, preserving attainable constraint values and costs together.

To obtain a bounded lift, split all compressed variables into positive and negative parts, preserving integrality on integer coordinates. The resulting pointed polyhedron is the sum of the convex hull of its vertices and the cone of its extreme rays if nonempty. Vertices and integral ray generators have polynomial bit length by minors. Express a feasible point with at most the ambient dimension many ray generators and subtract the integral parts of their coefficients times these generators. Feasibility and integrality on the specified coordinates persist. For a bounded-above objective this operation can only improve the value. A box of radius the maximum vertex or generator bound times one plus the dimension therefore preserves feasibility and the supremum in the bounded case. It adds $O(m+1)$ inequalities.

Use the bounded-lift decision procedure on the projection onto the integer coordinates. After feasibility, unboundedness is equivalent to a positive-objective recession direction, testable by rational linear programming, since a rational ray can be scaled to preserve integrality. In the bounded case, for fixed integer coordinates optimize the continuous fiber by linear programming. The optimal values of these nonempty fibers have a common polynomial bound on bit length by Cramer's rule. Distinct values thus have separation at least $2^{-\operatorname{poly}(L)}$. Binary search on the objective threshold to smaller than this gap, keeping a feasible integer witness at the lower threshold, then optimize its continuous fiber exactly. Lifting through the original image bases recovers a solution in the input variables. If the integer image has rank zero, ordinary linear programming suffices. This proves the theorem subject to the appendix.

## Appendix A. Deterministic constant-factor search for a dense sublattice

**Theorem.** Let $D$ be a nonzero lattice of rank $n$ specified by a rational Gram matrix of binary length $L$. Define

$$
\operatorname{nd}(N)=(\det N)^{1/\operatorname{rank}N},\qquad
\tau(D)=\min_{0\ne N\subseteq D}\operatorname{nd}(N),
$$

where determinants are covolumes in the corresponding spans. A deterministic algorithm finds a nonzero primitive sublattice $N\subseteq D$ with

$$
\operatorname{nd}(N)\le C\,\tau(D)
$$

in $2^{O(n)}\operatorname{poly}(L)$ bit operations for an absolute constant $C$. The rank of $N$ is chosen by the algorithm.

[Dadush](https://doi.org/10.1145/3313276.3316397) gave a randomized single-exponential search with logarithmic approximation. [Letwin, Reis and Rothvoss, Appendix A](https://hexagonmath.org/2612.01564v1) gave a randomized constant-factor search based on a continuous torus integral. We adapt their descent by replacing the integral with a fixed grid of **two-torsion points** and replacing index-two steps with **index-three steps**. These choices work together because odd-index inclusions preserve all two-torsion classes. A separate argument is needed to show that a dense subspace preserves the discrete objective exactly.

### A.1. A finite objective

Write $M=D^*$, the dual in the span of $D$, and use the torus $X= \operatorname{span}(M)/M$. For a positive semidefinite form $Q$ of trace one put

$$
d_Q(x)^2=\inf_{v\in M}(x-v)^{\mathsf T}Q(x-v),\qquad
F(D)=\sup_Q\int_X d_Q(x)^2\,dx,
$$

with Haar probability measure. Our finite objective is

$$
g_D(Q)=2^{-n}\sum_{x\in (\frac12 M)/M}d_Q(x)^2,\qquad
G(D)=\sup_Q g_D(Q).
$$

We use the geometric estimate

$$
c_0/\tau(D)^2\le F(D)\le C_0/\tau(D)^2
$$

from the lemma on the range of an optimal form in [Letwin, Reis and Rothvoss, Appendix A.1](https://hexagonmath.org/2612.01564v1). In detail, their optimizer has a nonzero range supporting a sublattice with normalized determinant at most an absolute constant times $1/\sqrt{F(D)}$, giving the upper bound. The lower bound follows there by testing the normalized projector on a minimizing span. This geometric estimate is the only input about the continuous objective needed below.

For every trace-one $Q$ the triangle inequality on the torus and Minkowski's integral inequality give

$$
\sup_x d_Q(x)^2\le 4\int_X d_Q(y)^2\,dy.
$$

Indeed $d_Q(x)\le d_Q(y)+d_Q(x-y)$ and both summands have the same second moment for uniform $y$. Conversely, for positive definite $Q$ choose $Y$ uniform on its Voronoi cell for $M$, and $Z$ independent and uniform on the two-torsion grid. The class of $Z+Y/2$ is Haar uniform, because halving the cell and translating by the grid tiles the torus up to null sets. Thus

$$
\left(\int_X d_Q^2\right)^{1/2}
\le\sqrt{g_D(Q)}+\tfrac12\left(\int_X d_Q^2\right)^{1/2}.
$$

Positive definite forms suffice for both suprema, by mixing any test form with a vanishing amount of $I/n$, which retains at least the complementary fraction of its value. Hence

$$
\tfrac14 F(D)\le G(D)\le 4 F(D). \tag{1}
$$

### A.2. Preserving the exact finite value

For a primitive sublattice $N\subset D$ write $U=\operatorname{span}N$ and $D/N=P_{U^\perp}D$. Then

$$
P_U M=N^*,\qquad M\cap U^\perp=(D/N)^*.
$$

Completing a primitive basis gives these identities. Projection sends the uniform two-torsion grid onto the uniform two-torsion grid of $N^*$, by surjectivity of the induced homomorphism. Extending a test form by zero therefore gives $G(N)\le G(D)$ for nonzero $N$.

If $D'\subseteq D$ has finite **odd** index, then $G(D')\le G(D)$. Indeed $M\subseteq (D')^*$ has odd index and the map on two-torsion grids is bijective. Its kernel is trivial because the quotient of the lattices has odd order, and both grids have the same cardinality. Distances can only decrease on passing to the larger dual lattice.

**Preservation lemma.** There is a nonzero primitive sublattice $N\subseteq D$ such that

$$
G(N)=G(D),\qquad
\operatorname{nd}(N)\le K/\sqrt{G(D)}
$$

for an absolute $K$.

**Proof.** Take $K>2\sqrt{C_0}$ and set $a=K/\sqrt{G(D)}$. Among primitive sublattices, including zero with determinant one, maximize

$$
a^{\operatorname{rank}N}/\det N.
$$

The maximum exists by discreteness of exterior powers. By (1) we have $a>\tau(D)$, so the maximizing $N$ is nonzero and has normalized determinant at most $a$. If $N=D$ the claim follows. Otherwise $\tau(D/N)\ge a$ since lifting any denser primitive sublattice in the quotient and adjoining $N$ would increase the objective, by multiplication of covolumes.

For positive definite $Q$, split orthogonally along $U\oplus U^\perp$ and write

$$
Q=\begin{pmatrix}A&B\\ B^{\mathsf T}&C\end{pmatrix},
\qquad S=A-BC^{-1}B^{\mathsf T}.
$$

Given a torus point, first choose a projected lattice point minimizing the $S$-distance on $U$ and lift it to $M$. If the resulting residual is $(y,z)$, complete the square to obtain

$$
y^{\mathsf T}S y+
(z+C^{-1}B^{\mathsf T}y)^{\mathsf T} C (z+C^{-1}B^{\mathsf T}y).
$$

We may still subtract any vector of $M\cap U^\perp$ from the second coordinate. The squared covering radius for its $C$-metric is at most $4 F(D/N)\operatorname{tr}C$ by the torus triangle inequality. Averaging over the entire grid now gives

$$
g_D(Q)
\le G(N)\operatorname{tr}S
+4F(D/N)\operatorname{tr}C.
$$

Here $\operatorname{tr}S+\operatorname{tr}C\le1$ and $4F(D/N)\le4C_0/a^2<G(D)$. Taking suprema shows $G(D)\le\max\{G(N),4F(D/N)\}$, forcing equality with $G(N)$. This proves the lemma.

In particular, if $D$ itself is too sparse to be the preserving lattice, there is an index-three sublattice with exactly the same value. Indeed the primitive proper $N$ lies in the kernel of some nonzero functional on $D/3D$, and it stays primitive there. The two monotonicity statements give equality.

### A.3. Deterministic evaluation

For any rational $0<\varepsilon<1/2$ one can estimate $G(D)$ within factors $1\pm\varepsilon$ in deterministic time $2^{O(n)}\operatorname{poly}(L,1/\varepsilon)$. Here are the details, adapting the concave optimization in Appendix A.2 of the cited preprint to the full grid.

Set $b=\varepsilon/4$ and restrict to trace-one forms $Q\succeq b I/n$. Mixing with $I/n$ loses at most a fraction $b$ of the optimum. The function $g_D$ is concave since each summand is an infimum of linear forms. At a rational query compute a minimizing residual for every grid point by [deterministic Euclidean closest vector](https://doi.org/10.1137/100811970). The mean of their outer products is a supergradient, including at ties. Thus one obtains exact cuts for superlevel sets. All $2^n$ terms can be evaluated within the required time. Their coordinates have a common denominator two in the chosen dual basis. The regularization bounds residual lengths by $\sqrt{n/b}$ times the diameter of a fundamental parallelepiped, giving polynomial bit bounds for the cuts.

In a rational basis with Gram matrix $H$, use matrix coordinates $Q$ with $\operatorname{tr}(H^{-1}Q)=1$ and $Q\succeq bH/n$. Symmetric elimination separates the latter constraint. The domain has relative inner radius at least $(1-b)\lambda_{\min}(H)/(2n)$ about $H/n$ and outer radius at most $\operatorname{tr}H$ about zero in Frobenius norm. A rational lower bound of polynomial bit length follows from the determinant and trace. The metric of each rational positive definite query can be implemented in Euclidean space by rational $LDL^{\mathsf T}$ and expressing the diagonal entries as sums of rational squares by binary expansion after clearing square denominators. The lattice rank stays $n$.

Let $v=g_D(I/n)>0$. The restricted maximum $V$ lies in $[v,nv]$. Shrinking the domain toward a maximizer by a factor $b/(2n)$ leaves values at least $V-bv/2$ by concavity and nonnegativity. Consequently each test threshold at most $V-bv/2$ has a superlevel set containing a relative ball of known inverse radius of polynomial bit length. Deterministic ellipsoid feasibility at thresholds on a mesh of spacing $bv/2$ from $v$ through $nv$ therefore recovers a feasible value at least $V-bv$. Keep $v$ as a baseline, and handle rank one directly. Combined with regularization this proves the asserted accuracy.

### A.4. Finding a preserving span approximately

We give the rank descent to track carefully the odd-index requirement at every saturation. Scale the input lattice $D_0$ so its Gram entries are integral, which makes every positive-rank sublattice determinant and nonzero vector length at least one. Put $G_0=G(D_0)$. Call a lattice good if its normalized determinant is at most $\sqrt2 K/\sqrt{G_0}$. Choose an integer $H_0$ above this threshold, using (1) and a sufficiently large absolute multiple of one plus the largest input basis length, since $\tau(D_0)$ is no larger than that length.

By Minkowski's second theorem every good lattice inside $D_0$ is spanned over the reals by vectors of length at most

$$
T=(2nH_0)^n .
$$

Indeed for rank $k$ the product of successive minima is at most $2^k H_0^k/\operatorname{vol}(B_2^k)\le(\sqrt k H_0)^k$, and each minimum is at least one. Define

$$
D_{\max}=(2^{n+2}T)^n,\qquad
J=n(2+\lceil\log_2 D_{\max}\rceil),\qquad
\varepsilon=1/(10(J+1)).
$$

Start with the whole span of $D_0$. While the current span $W$ is nonzero, do the following.

1. Record $L_W=D_0\cap W$ and initialize $D=L_W$.
2. While $\det D\le D_{\max}$, estimate $G$ on every index-three sublattice of $D$ and replace $D$ by one with the largest estimate. Enumerate kernels of nonzero functionals on $D/3D$.
3. Compute a size-reduced LLL basis of $D$ with parameter $3/4$. Keep the prefix ending at the last Gram–Schmidt length at most $T$, using the empty prefix if none exists. Replace $W$ by the span of this prefix.

Return the recorded lattice of least normalized determinant, undoing the initial scaling.

Each index step triples the determinant. At step 3 the last Gram–Schmidt length exceeds $T$ since consecutive lengths decrease by at most a factor $\sqrt 2$ and the geometric mean exceeds $2^{n+2}T$. Hence rank drops. The prefix contains in its span every lattice vector of $D$ of length at most $T$, by considering the last nonzero coefficient of that vector. There are at most $J$ index steps in total.

Suppose no good lattice has yet been recorded and $G(D)\ge G_0/2$. The preservation lemma gives a good primitive $N\subseteq D$ with $G(N)=G(D)$. It must be proper, because otherwise the recorded saturation of $D$ in $D_0$ would be good. At an index step some kernel thus preserves the value, so the chosen kernel retains a factor at least $(1-\varepsilon)/(1+\varepsilon)$.

At a rank drop the prefix contains the span of $N$ by the length bound. Write $\bar N=D_0\cap\operatorname{span}N$. Because $N$ is primitive in $D$, the quotient $\bar N/N$ injects into $L_W/D$, where $W$ denotes the span before the rank drop. Its order is therefore a power of three. Odd-index monotonicity gives $G(\bar N)\ge G(N)$, and primitive monotonicity gives at least this value for the next recorded lattice. The new span cannot be zero while this argument applies.

Finally $((1-\varepsilon)/(1+\varepsilon))^J>1/2$. Induction therefore maintains the required bound until a good lattice is recorded, which must happen by rank descent. Its normalized determinant is at most a constant times $\tau(D_0)$ by (1).

All thresholds have polynomial bit length. Within a phase Hermite bases relative to $L_W$ have entries bounded by the index, a power of three of polynomial bit length. At a rank drop the retained prefix has basis lengths at most $2^{O(n)}T$ by the backward Gram–Schmidt inequalities and size reduction. In input coordinates these vectors have polynomial bit length by the inverse Gram bound. Recompute each saturation by integer normal forms. The number of kernels per step is at most $3^n-1$, each evaluated deterministically in single-exponential time. This proves the theorem.
