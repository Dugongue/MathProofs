# A uniform reduction under a scalar runtime condition

The binary parity reduction in [From one binary matching parity to exact ordinary cube comparison](CubeAlgebra.md) has a uniform variant. It requires no advice and no moments above the first, under a structural condition on the scalar subroutine. The condition concerns the time to obtain its answer, independently of the answer itself.

## 1. Statement

Use the same notation as in that note. For the identity and each elementary query operator $E$ in (2), allow all conjugates by the three-mode group $G$. Each operator acts within two slice coordinates and two row coordinates, with identity action on the last mode. Parameterize its conjugates by replacing the two selected basis vectors and corresponding two dual vectors, independently in each of the first two modes, by arbitrary pairs $P,H$ with
$$
      P\in\mathbb F_2^{n\times2},\quad H\in\mathbb F_2^{2\times n},
      \qquad HP=I_2.
$$
Replace each elementary matrix $E_{ij}$ in the perturbation $E-I$ by the corresponding column of $P$ times the corresponding row of $H$. Write $z$ for all four matrices and $E_z$ for the resulting operator. The constraints are exactly right since one can complete the columns of $P$ by a basis of $\ker H$. In particular each $E_z$ is invertible.

Let a deterministic exact scalar algorithm for $D$ have raw uniform mean time $M$. Suppose there is a known computable bound $d$ such that, for every array $A$, every such family and every dyadic budget $b$, the set
$$
        S_b(A)=\{(z,g) : g\in G,\ D(g E_zA)\text{ is computed within }b\}
$$
is a union of supports of polynomials of degree at most $d$ in the entries of $z,g$, restricted to the indicated parameter domain. The polynomials need not be known. For instance a sufficient condition is that every fast parameter has a certificate consisting of polynomial equations in the parameters of total summed degree at most $d$ forcing the same timing bound. Multiply the indicators of the equations. One may also impose the support condition in each of the charts below directly, with adjusted degree. A sufficient global hypothesis is a union of degree-$d_0$ supports in the raw scalar input entries for each timing threshold, in which case $d=7d_0$ suffices by substitution.

**Claim.** Under this condition, deterministic uniform exact all-target transporter listing has mean time, including maximum over source presentations,
$$
         n^{O(d+1)} M + 2^{O(\sqrt n)}.
$$
The bound assumes $d$ is supplied by a fixed efficient formula. In particular $d=o(n/\log n)$ and $M=2^{o(n)}$ suffice. The old note's pointed-record and fallback dependencies are unchanged. There is no requirement that two different scalar queries finish quickly in the same presentation.

## 2. A bounded-degree response

For fixed $A$, the function $z\mapsto D(E_zA)$ has degree at most eight on the parameter domain. Indeed write $E_zA=A+B$. Each entry of $B$ has degree at most four and the first-mode support of $B$ has dimension at most two. Expand $D(A+tB)$ by multilinearity in the first-mode slices. In every coefficient of order at least three each summand has at least three slices taken from $B$. Those matrices lie in a span of dimension at most two. The form $D$ is alternating in its matrix slices, since exchanging the assignments to two equal slices pairs off all terms over the binary field. Thus all those summands vanish. Substituting $t=1$ leaves degree at most eight.

Let $m(z)$ be the vector of all squarefree monomials of degree at most eight including the constant. Put $V=\operatorname{span}_z m(z)$ for the entire parameter domain. Both its dimension and ambient dimension are polynomial in $n$. Knowing scalar evaluations at any parameters whose vectors span $V$ determines every evaluation by linear algebra. This may use relations among monomials on the domain and requires no division by a factorial.

## 3. Certifying the exact span in small time

For each pair $P,H$, choose two pivot rows and the invertible two by two matrix $J$ occupying them. Reorder these rows first for display. All points of this chart have the description
$$
       P=\binom{J}{X},\qquad H=((I+YX)J^{-1}\ \ Y).
$$
Here $X,Y$ are unrestricted independent binary matrices. Use these charts in both modes. There are polynomially many charts with $O(n)$ bits each and all coordinate polynomials have degree at most two.

For each of the three factors of $g$, independently use a product of an upper, lower and upper unitriangular matrix with arbitrary free bits. This covers the full binary general linear group. Indeed left multiplication by an upper unitriangular matrix can make all leading principal minors nonzero. Choose row $i$ successively by adding later rows to the original row $i$. In the first $i$ columns the earlier selected rows have rank $i-1$ and the whole array has rank $i$. If the current row belongs to their span on these columns, some later row lies outside it. This proves the assertion, after which ordinary elimination gives lower times upper unitriangular factors. Inverting the initial upper operation preserves its type. The parameterization has degree three and $O(n^2)$ free bits. The scalar answer is unaffected by $g$ because the matching parity is alternating multilinear in slices of every mode.

For every combined chart, test the parameters with free-bit Hamming weight at most $3d+16$. Run the scalar algorithm at each for budget $b$, recording the monomial vectors of completed trials. Their span is exactly the span of all $m(z)$ with $(z,g)\in S_b(A)$. Otherwise a linear functional would vanish on all recorded vectors and be nonzero at some fast point. Multiply this functional on $m(z)$ by a support certificate polynomial nonzero there and pull back to a chart containing the point. This gives a function of degree at most $3d+16$ nonzero somewhere but zero at every tested setting. A binary polynomial function of degree $r$ vanishing at all weights through $r$ vanishes everywhere by multilinear reduction and induction on the size of a monomial support. This contradiction proves the assertion.

Independently construct $V$ and a fixed basis drawn from the domain by the same argument at weight sixteen with every test deemed successful. This part takes polynomial time.

## 4. Invariance and costs

For $h\in G$, the simultaneous reindexing
$$
            (z,g)\longmapsto (hz,gh^{-1})
$$
sends the trial on $A$ to the identical raw query on $h A$, where $hz$ transforms columns naturally and rows by the inverse. Indeed $E_{hz}=hE_zh^{-1}$. This reindexing carries the entire success set bijectively to the new one. The transformation on $z$ is linear and invertible, so it induces an invertible linear map on the monomial vectors by substitution and multilinear reduction. Thus **whether the successful vectors span $V$ is orbit invariant**, despite arbitrary presentation dependence of the scalar runtime subject to the certificate hypothesis.

Double budgets on the source until the successful vectors span $V$ for every elementary family, including the identity. At this budget test the target. Failure of any span test rules out isomorphism. Otherwise reconstruct all needed scalar answers on both sides by linear algebra and proceed with the nonzero mark test and the exceptional fallback of the original reduction. The argument applies for $n\ge2$, with smaller instances handled directly.

The least successful source budget is at most twice the maximum time taken on the fixed basis queries for each family with outer change $g=1$, taking runtimes at least one. Each such query is uniform when the raw source is uniform. There are polynomially many fixed basis queries over all families, so the expected least successful budget is at most $\operatorname{poly}(n)M$. Orbit invariance gives the same bound with the maximum over presentations inside the expectation. Each level on either side costs at most $n^{O(d+1)}b$ and the budgets sum geometrically. This proves the claim.

The support hypothesis is an additional restriction. Arbitrary deterministic mean-time algorithms need not satisfy it. In particular a single exceptional fast point can require a certificate of high degree. This argument removes advice for a class of scalar algorithms and leaves the unrestricted mean-only implication open.
