# Recovering large subspaces from contraction ranks

Let $T$ be a trilinear form on three named spaces $V_i$ over an explicitly given finite field $k$. We use maps of the argument spaces. Inverse transpose converts to covariant tensor maps and reciprocates the corresponding determinants. Write $T_i(x)$ for the matrix obtained by fixing argument $i$ to $x$. A statement about geometric rank of a matrix of linear forms refers to maximum specialization rank over $\bar k$. It is unrelated to the invariant of a tensor defined by codimension of a zero locus.

## 1. A deterministic test containing every tensor of bounded slice rank

The slice rank of a trilinear form is the minimum number of terms each factoring as a linear form in one slot times a bilinear form on the other two slots. Equivalently it is the minimum sum of codimensions of $U_i\subseteq V_i$ with $T(U_1,U_2,U_3)=0$. In one direction intersect the kernels in each slot. For the converse choose complementary bases and group terms by the first slot using a complementary coordinate.

**Theorem 1.** For each fixed $s\ge1$ there is a deterministic polynomial-time test with the following properties over every finite field.

* It accepts every tensor of slice rank at most $s$ **over the algebraic closure**. Every accepted tensor has slice rank over $k$ bounded by a constant depending only on $s$.
* On acceptance it returns rational subspaces $A_i\le V_i$ of bounded codimension with $T(A_1,A_2,A_3)=0$. Every geometric automorphism preserves them.
* Against an arbitrary target it recovers corresponding rational subspaces preserved by every geometric comparison, or correctly excludes geometric comparison. This part requires the source to pass, with no test requirement on the target.

This gives an explicit sufficient domain. We do not decide whether the minimum is at most $s$. Some choices of the test use ordered bases. The subspaces selected on a successful source have descriptions intrinsic to that tensor **with the selected thresholds**, which are reused on the target.

The low-rank idea is related to [low-rank slice subspaces](../TensorLowRankSlices/LowRankSlices.md) and to [Ganz, Sections 15–17](https://hexagonmath.org/pdf/2612.01549v1). Here the search and recognition have polynomial dependence on $\log q$, without iterating over quotient vectors over the finite field.

### A bounded-rank matrix space

First suppose every member of a matrix space $\mathcal M\subseteq\operatorname{Hom}(U,V^*)$ has rank at most $t$ over the algebraic closure. Let $d\le t$ be the maximum. For a rank-$d$ member $M$ and any member $N$ one has
$$
                      N(\ker M)\subseteq\operatorname{im} M .
$$
Put $M$ in identity and zero blocks. The coefficient of $z$ in every bordered $(d+1)$-minor of $M+zN$ is the corresponding entry of the lower right block of $N$ and vanishes. Put
$$
             U_0=\sum_{\operatorname{rank} M=d}\ker M,\qquad
             V_0=(\mathcal M U_0)^\perp .
$$
Here $\mathcal M U_0$ means the span of all evaluations. These spaces are intrinsic under changes of bases. The first has codimension at most $d$. At most $d+1$ kernels suffice for the sum since each further necessary kernel increases its dimension. Hence the second has codimension at most $d(d+1)$. All forms in $\mathcal M$ vanish on $U_0\times V_0$.

For fixed $t$ all these constructions take deterministic polynomial time in the base field, including a test of the hypothesis. Use formal minors of the generic member, up to size $t+1$, in the coefficients of a basis. Total degrees are bounded, so even with arbitrarily many coefficients as variables these expansions have polynomial size. For every nonzero maximal minor use the ordinary free-column kernel basis multiplied by that minor to clear denominators. Its polynomial coefficient vectors span the same space as its values on the nonvanishing locus of the minor. Indeed a linear functional killing the values kills the polynomial identically by density, and the converse is immediate. Taking the sum over these minors gives $U_0$ over $k$. Use the entire domain for $d=0$. In particular these spaces commute with extension to the algebraic closure.

If all three contraction spaces of a trilinear form have ranks bounded by $t$, the smallest supports of the tensor in the three dual spaces have bounded dimensions. For instance apply this construction to contractions in the first slot. The forms vanish on $U_0\times V_0$ in slots two and three. A first-slot contraction is therefore determined by its values with the second or third argument in a fixed complementary basis. Each such partial contraction, as a map on the first slot, has rank at most $t$. Thus the support in the first dual has dimension at most
$$
                        t\big(t+t(t+1)\big).
$$
Apply the same argument to the other slots.

### Finding a rank threshold

Temporarily assume geometric slice rank at most $s$, and choose geometric vanishing spaces $U_i$ with total codimension at most $s$ for the proof alone. In a given slot suppress the index. Every $x\in U$ has contraction rank at most $s$, since the other two vanishing spaces give a zero rectangle.

For $r\ge s$ let $L(r)$ be the geometric span of all vectors with contraction rank at most $r$. This contains $U$. Each vector of $L(r)$ has rank at most $s+sr\le (s+1)r$, by choosing at most $s$ such generators modulo $U$ and using rank subadditivity. Try the $s+1$ successive pairs
$$
                    r=s[2(s+1)]^j,\qquad 2(s+1)r,\qquad 0\le j\le s.
$$
For at least one pair the spans agree, since there can be at most $s$ strict increases. With $t=(s+1)r$, the set of vectors of rank at most $t$ is then exactly that common linear space, and every vector outside has rank greater than $2t$.

Here is a certified search, without knowing $U$ or assuming the rank hypothesis in the algorithm. For each indicated $t$ scan a basis of the whole argument space, maintaining quotient representatives $b_1,\ldots,b_l$ from earlier basis vectors. For the next vector $x$ ask if
$$
                  x-\sum_{j=1}^l z_j b_j
$$
has contraction rank at most $t$ for some geometric coefficients. If there is no solution append $x$ to the list, abandoning the trial if the length exceeds $s$. If there is a solution require uniqueness and retain the resulting difference as a vector of the proposed low-rank space $L$.

This uses only minors of size $t+1$ in at most $s$ variables. Geometric existence and existence of two distinct solutions are fixed-variable ideal membership tests, with nonvanishing expressed by inverses. A unique geometric solution is rational by Frobenius. It can be recovered deterministically by the finite reduced sample algebra construction in [Determinants, Section 2](../DeterminantsAndCountsForTensorIsomorphism/Determinants.md). Every coordinate in that algebra has the same value at all geometric points, hence is a scalar recoverable by linear algebra. No list of all rational solutions is needed.

At the end the retained differences and representatives together are a basis by triangularity. Check by formal minors that the span $L$ of the differences consists of vectors of contraction rank at most $t$. Check on the span of the representatives that every nonzero vector has rank greater than $2t$, again by a fixed-variable feasibility test. These conditions imply that every vector outside $L$ has rank greater than $t$ by rank subadditivity. Thus $L$ is exactly the geometric low-rank set. At a threshold from the equal spans above the tests must succeed. Indeed whenever the low-rank set is linear each step is ordinary basis extension modulo that space, and at such a threshold the stronger bound holds on every complement.

Use a passing threshold in each slot separately. On the restriction to $L_1\times L_2\times L_3$ the contraction ranks in all three slots are bounded by the largest selected threshold. Take $A_i$ to be the kernel of contraction in the corresponding slot of this restriction, within $L_i$. The preceding support estimate proves the codimension bounds. The vanishing and invariance follow immediately.

For target recovery rerun the scan at the **same** thresholds. Require equality of the source and target dimensions of $L_i$ and $A_i$ and the formal upper rank bound on the retained differences' span. Omit the stronger complementary lower bound on the target. If a comparison exists, its transported low-rank sets are linear and the scan necessarily recovers them, even in different bases. Thus none of these checks can lose a comparison. This proves the theorem.

## 2. A rational maximum rank bound in one mode

**Lemma 2.** If every rational matrix in a $k$-matrix space has rank at most $r$, the maximum geometric rank $d$ satisfies
$$
                              d\le \frac{q}{q-1}r .
$$
For fixed $r$ the hypothesis is decidable deterministically in polynomial bit time.

Choose a nonzero $d$-minor of a generic matrix. At every rational parameter it vanishes to multiplicity at least $d-r$ by multilinearity of the determinant. The [multiplicity Schwartz–Zippel bound of Dvir, Kopparty, Saraf and Sudan](https://arxiv.org/abs/0901.2529) gives average multiplicity at most $d/q$. For completeness, in a nonzero polynomial of total degree $D$ write the last variable with degree $l$ and top coefficient $a$. At a fixed parameter of the earlier variables take a nonzero coefficient of order $\operatorname{mult}(a)$ in the corresponding translated expansion of $a$. The same earlier-variable coefficient for the full polynomial is univariate of degree $l$. At any last coordinate the total multiplicity is at most $\operatorname{mult}(a)$ plus the multiplicity of that univariate polynomial there. Induction and the univariate root bound give the average $(D-l)/q+l/q$. The displayed inequality follows, including the trivial case $d\le r$.

Test the $(r+1)$-minors as polynomial functions on the rational parameters. Reduce individual powers modulo $X^q-X$ and check zero coefficients, which suffices by repeated univariate interpolation. The starting total degree is bounded. The empty matrix space is immediate.

