# Binary and odd fields, shear codes and rank thresholds

[Project index](README.md)

We combine two determinant comparison theorems with a common conditional search hypothesis. In characteristic two, marked shears realize arbitrary affine binary codes independently of all determinant observations. Pure tensor constraints admit a branch-free reduction, and general tensors admit a bound in terms of joint contraction spaces. For partially specified matrices over any fixed finite field, feasibility changes from polynomial time at rank one to NP-completeness at every higher fixed rank. Exact counting is already hard at rank one.

## 1. Which hypotheses enter?

Let $k=\mathbb{F}_q$ be given by a polynomial basis, with characteristic fixed while the degree may grow. A diagram has named spaces in explicit bases, arrows, pairings, quadratic forms, marked vectors and covectors. A comparison transports these data by one invertible map per vertex, in order. Determinants can be prescribed on any subset. Write $N$ for explicit input size. We distinguish three inputs to the argument.

- In characteristic two use Ganz [G, Theorem 9.1]. In odd characteristic use the accompanying note [D, Theorem 1]. Both give polynomial-time feasibility and counts, construction for boundedly many individual prescriptions, and construction in general relative to the search problem of finding a $D$th root of a nonzero field element for binary $D$, or reporting failure.
- In characteristic two the conditional search conclusion uses Zhang [Z, Theorem 1.1, Theorem 11.1 and Corollary 11.2]. The last statement concerns a primitive element after table preparation. We include the preparation hypothesis. The quotation of [Z] in [A] supplies no independent verification.
- In odd characteristic the analogous input is the Candidate Theorem of Anonymous [A] together with the small-characteristic candidate set of Shoup, as in [D, Corollary 4]. In either case a primitive element and logarithms suffice for root search by the cyclic group congruence in [D]. We use only this implication.

Every search bound below that allows a root oracle therefore becomes deterministic polynomial time within its stated parameter range under the corresponding hypothesis. Neither logarithm manuscript enters our counting, hardness or independence proofs. For a *fixed field*, root search already costs polynomial time by enumeration with binary powering.

## 2. Multiplicative and additive constraints

Write $[A]\left(t\right)_i=\prod_j t_j^{A_{ij}}$ for an integer matrix of binary exponents. Given an attainable determinant coset $t_0[M]\left(z\right)(-1)^{Sy}$ as in [D], the conditions $[A]\left(t\right)=b$ replace $M,S,t_0$ by $AM,AS,[A]\left(t_0\right)$, reducing the sign columns modulo two. In [G, Section 9] omit sign columns. Thus the same Smith computation decides membership and computes the order of the transformed image. Divide the unrestricted count by that order on feasible targets, since the translated homomorphism has equal fibers. Back substitution uses the same root oracle. The binary exponent lengths stay polynomial under matrix multiplication. Even a single large exponent need not meet the bounded-minor argument for individual prescriptions.

### Theorem 1

For homogeneous linear equations on nonzero determinant coordinates, the following are the first hard widths over each fixed field. Below the indicated width decision and exact counting are polynomial. At the indicated width decision is NP-complete.

$$
\begin{array}{c|ccc}
 &q=2&q=3&q\ge4\\ \hline
 \text{first hard width}&\text{none}&4&3
\end{array}
$$

The hard instances use only independent lines with identical source and target, and all nonzero coefficients can be one.

**Proof.** After collecting repeated variables, width one is immediate and width two prescribes ratios, handled above. Over $\mathbb{F}_2$ all coordinates are one. Over $\mathbb{F}_3$ every unit is a sign. A homogeneous three-term row with nonzero coefficients admits at most one antipodal pair of solutions. Otherwise after negating one solution if necessary two solutions would differ in exactly one position. Thus enumeration reduces each nonempty row to ratio conditions. Four terms suffice by [C, Theorem 1], since the sign restriction is automatic here.

For $q\ge4$ reduce proper $(q-1)$-coloring using nonzero line scalars $x_v$ as colors. For each edge $uv$ impose $x_u-x_v+z_{uv}=0$ with a fresh nonzero scalar. The unique completion exists exactly for different colors. To use unit coefficients replace $-x_v$ by a new scalar $y_v$ with $x_v+y_v=0$. Feasible maps are polynomial certificates.

The construction preserves counts, so the width-three count for $q\ge4$ is also $\#\mathrm P$-complete by [DG]. Restricting variables to signs over larger odd fields restores the width-four threshold of [C]. The distinction is the allowed alphabet. Over $\mathbb{F}_4$, for example, the three nonzero values already encode three colors.

## 3. Binary signs survive outside the determinant

In characteristic two the determinant group has odd order and carries no nontrivial homomorphism to the two signs. Instead mark a space with coordinates $(x_1,\ldots,x_m,z)$, vectors $e_1,\ldots,e_m$, covector $z$, and ordered quadratic forms $x_i^2+x_i z$, the same on both sides. Every comparison on it has the form

$$
(x,z)\longmapsto(x+t z,z),\qquad t\in\mathbb{F}_2^m.
$$

Indeed the linear markings force this shape, and the quadratic errors are $(t_i^2+t_i)z^2$. A source covector $Hx+bz$ and target covector $Hx$ impose $Ht=b$ for a binary row $H$. Hence every affine binary code occurs with one comparison per word on the isolated block. The real observables are $(-1)^{t_i}$.

### Theorem 2

In any surrounding diagram containing this marked block, the joint attainable set of determinant tuples and shear words is the product of the two attainable sets. Under a uniform comparison the two observations are independent. The word coset is computable with $O((m+1)^2)$ feasibility calls.

**Proof.** Handle emptiness first. Translate by a fixed comparison for the argument only. By composition the joint image of the source automorphisms is a subgroup of $(k^\times)^h\times\mathbb{F}_2^m$ with the second group additive. For each $(d,t)$ in it, powers $q$ and $q-1$ give $(d,0)$ and $(1,t)$. Thus the subgroup and its translate split. Fibers of the homomorphism have equal size. In particular for any separate tests, if $N_D,N_B$ count comparisons passing the individual tests among $N_0>0$, the joint count is $N_DN_B/N_0$.

Find a word $a$ greedily by pinning one bit at a time via covectors. To find independent coordinates start with $I$ empty. Add $j$ if $t_I=a_I$ and $t_j\ne a_j$ is feasible. This tests whether coordinate $j$ is nonzero on the kernel of the current projection of the difference code. At termination projection onto $I$ is injective and has rank $|I|$. Greedily lift each $a_I+e_i$ and subtract $a$ to recover a basis. All calls are decisions under [G].

Thus the Walsh criterion of [C, Theorem 2] applies even after any feasible determinant test. For even moment $p$ exclude nonzero even dual words of weight at most $p$, otherwise exclude all nonzero even dual words, for transfer on every translate assuming the independent estimate. Pinning odd parity on four bits gives three-wise independence yet the two moments on $(-1,1,1,1)$ are $4^p/4$ and $2^p$, violating comparison for $p>2$.

## 4. Pure tensors and small contraction spaces

Admit ordered scalar multilinear forms on named spaces with repeated slots allowed. A vector-valued bilinear map becomes a scalar trilinear form by adding the output dual with its evaluation pairing, which forces inverse transpose. This adds one unique map per output dual.

### Theorem 3

Arbitrarily many pure forms preserve polynomial feasibility and counting. Witness search is equivalent to binary-exponent root search even if the hard instances have only lines, bilinear and trilinear forms, and no determinant prescriptions.

**Proof.** Discard matched zero forms and reject a zero mismatch. For each nonzero pure pair write $T=c\bigotimes_i\alpha_i$ and $T'=c'\bigotimes_i\alpha'_i$. A nonzero pivot and the fibers obtained by varying one index give factors normalized to one at the pivot, with $c$ its value. Check the product entrywise. For each occurrence add a separate line and an arrow to it given by $\alpha_i$ on the source and $\alpha'_i$ on the target. Its scalar $\lambda_i$ obeys $\alpha'_i g_i=\lambda_i\alpha_i$. Require $\prod_i\lambda_i=c/c'$. Equality of nonzero pure tensors implies proportional factors by contraction in all other slots, so the lifts exist uniquely. Apply Section 2.

Conversely on lines, matching unit bilinear and trilinear forms impose $xy=1$ and $xyz=1$. Enforce $z=xy$ by introducing $z'$ with $zz'=xyz'=1$. Binary powering uses linearly many gates in the exponent length. An auxiliary line with scalar $e$ forced by $e^2=e^3=1$ has $e=1$. A pairing with source coefficient $a$ and target coefficient one forces the output scalar times $e$ to equal $a$. Every root extends uniquely.

### General forms.

For each remaining dense form of order $d\ge3$ choose $d-2$ slots. At each vertex $v$ span the covectors obtained by contracting each chosen occurrence against all basis tuples in the other slots. Call the source and target spans $U_v,U'_v$. A comparison pulls the latter onto the former by invertibility in all other slots. Reject unequal dimensions. For common dimension $r_v$ enumerate the isomorphisms $U'_v\to U_v$, imposing each with marked covector pairs. Expand each form in the corresponding product bases on the chosen slots. It lies in that product subspace by extending the bases and observing that every outside coefficient vanishes. Independence leaves exactly the ordered pairing equations on the two remaining slots. Each comparison belongs to one branch. Thus decision and counting cost
$q^{\sum_v r_v^2}\operatorname{poly}(N)$, as does search with the root oracle. A supplied choice with $\sum_v r_v^2\log q=O(\log N)$ suffices for polynomial time even on large ambient spaces. No optimal choice algorithm is assumed.

## 5. The rank boundary for partial matrices

### Theorem 4

Over every fixed finite field, exact rank-one completion is in P for decision and $\#\mathrm P$-complete for counting. For every fixed $r\ge2$ the corresponding problems are NP-complete and $\#\mathrm P$-complete even with a specified identity minor and only two observations per other column. Counting hardness uses polynomial-time Turing reductions.

**Proof.** At rank one allow in addition Laurent equations with all referenced entries required nonzero. Handle constant rows separately. Force the rows and columns touching these entries or observed nonzeros to be active. A zero observed inside their rectangle is impossible. Otherwise solve $X_{ij}=u_i v_j$ there by monomial equations on units, including the observed values. Extend by zeros. If no entries were forced, any blank singleton suffices and a fully zero mask fails.

When the rectangle is nonempty let $B$ be its matrix count, the factor count divided by $q-1$ for reciprocal rescaling. In the bipartite graph of observed zeros delete the forced vertices and their neighbors, leaving $H$. Optional active vertices must be independent. After fixing one factorization on the rectangle, each selected vertex contributes $q-1$ choices, distinguished by entries against forced vertices. The answer is $B Z_H(q-1)$ where $Z$ is the independence polynomial. Without forced entries and with row and column counts $a,b$, the answer is

$$
(Z_G(q-1)-q^a-q^b+1)/(q-1)
$$

for the whole zero graph $G$. The independent-twin interpolation of [C, Theorem 3] works also for even $q$, including $q=2$ since $q^j-1$ are distinct integers. This proves hardness. With Laurent rows over growing fields, a single equation $X_{11}^D=a$ already gives root search, and the construction above gives the converse.

For $r\ge2$ take a graph without isolates, whose proper colorings with $L=(q^r-1)/(q-1)\ge3$ colors we count. Isolates can be removed with known factor $L$ each. Set a separate $I_r$ anchor. Add one row per vertex and two columns per edge, prescribing the identity of order two on its endpoints in a fixed order. Leave all other entries free. The Schur complement forces

$$
\begin{pmatrix}I_r&Y\\ X&XY\end{pmatrix}.
$$

The endpoint rows of $X$ must be independent, exactly proper coloring by projective points. Each labeled coloring gives $(q-1)^{|V|}$ choices of representatives. Each pair of edge columns of $Y$ then has $q^{2(r-2)}$ choices by surjectivity onto $k^2$. All choices are visible in the matrix. This gives the reduction from fixed-color counting [DG] and the decision reduction. Guessing the completed matrix in unique encoding proves membership.

## 6. Consequences and limits

| Problem | Outcome |
|–-|–-|
| Diagram determinants and pure tensors | Exact polynomial counting. Growing-field search uses Ganz and Zhang in characteristic two, or the odd-characteristic note and Anonymous in odd characteristic. |
| Shear bits | Recover the binary code in polynomial time. Feasible determinant tests preserve its distribution. |
| Linked tensors | Small joint contraction spaces suffice. See the later bounded local rank result for another regime. |
| Rank one | Feasibility survives unknown support. Exact counting encodes independent sets. |
| Higher fixed ranks | Two observations per non-anchor column suffice. At rank two over the binary prime field each proper three-coloring of the isolate-free graph gives exactly one completion. |

The root-search hypotheses leave the additive hardness reductions intact. The simpler rank-two obstruction of [C] also works for $q=4$, since $q-2=2$ does not divide $(q-1)^2=9$. It is inconclusive at $q=2,3$, where the projective reduction still works.

The field changes do not repair the earlier arithmetic obstructions. In any characteristic $\ell$, $\ell$ copies of $ww^T$ sum to zero. In characteristic two $\xi^3+\xi=c^2G^6$ even admits $G=c=1$ and a root of $X^3+X+1$ over $\mathbb{F}_8$. The odd example is in [C]. Neither observation settles a rational separability or projective problem. A determinant of a comparison remains a unit, whereas a period determinant may vanish. No embedding or cup-extension classification follows from the arity result alone.

## Sources and status

 [A] Anonymous. [Deterministic Polynomial-Time Discrete Logarithms in Finite Fields of Fixed Odd Characteristic: With Large Constants](https://hexagonmath.org/pdf/2612.02168v3). Hexagon 2612.02168v3, pp. 1, 25.

 [G] D. Ganz. [Isometry of quadratic tuples in characteristic two](https://hexagonmath.org/pdf/2612.01549v1). Hexagon 2612.01549v1, pp. 30–33.

 [Z] K. Zhang. [A deterministic polynomial-time algorithm for discrete logarithms in binary fields](https://hexagonmath.org/pdf/2612.02048v1). Hexagon 2612.02048v1, manuscript v1.2, 14 December 2026.

 [DG] M. Dyer and C. Greenhill. [The complexity of counting graph homomorphisms](https://pages.cs.wisc.edu/ jyc/880/Dyer-Greenhill.pdf). Random Structures & Algorithms 17 (2000), 260–289. Apply to loopless complete graphs of order at least three.

 [D] *Prescribed determinants for diagram isometries in odd characteristic*. Companion notes.

 [C] *Four consequences of determinant comparison*. Companion notes.

 This is a written argument. The conditional statements concern the cited mathematical claims. We have not verified the external proofs or replayed a formalization.
