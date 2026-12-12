# Pointed tensor recovery from an exterior-square vector

**Research draft.** Fix a finite field $k=\mathbb F_q$ in any characteristic. Let $S$ be the matrix pencil through $I$ spanned by $I$ and $n-1$ independent uniform draws in $M_n(k)$. Use the trace pairing and let $H=S\cap S^\perp$, $h=\dim H$. For $u\in\bigwedge^2 H$ put
$$
             C(u)=\sum_{i<j}u_{ij}[A_i,A_j]
$$
in any basis $A_i$ of $H$. This is intrinsic because the commutator is alternating. Use the trace map
$$
             \Phi_u:H\longrightarrow k^n,\qquad
             T\longmapsto(\operatorname{tr}(C(u)^j T))_{0\le j<n}.
$$

**Theorem.** For each fixed $B>0$ there is a constant $K=K(B,q)$ with the following property outside probability $q^{-Bn}$ for sufficiently large $n$. If $I\notin H$ and $K\le h\le2\sqrt n$, then **every** nonzero $u\in\bigwedge^2 H$ has $\dim\ker\Phi_u\le K/2$. Given a nonempty polynomial-size equivariant list of such vectors, deterministic polynomial-time pointed conjugacy records and exact transporter recovery are available against every target. The algorithm can decline if its verifiable generation tests fail, independently of the distributional hypotheses. The probability above is for the joint failure on the indicated stratum. Obtaining the list is a separate problem.

## 1. The matrix law and a commutator bound

Write $N=n^2$. We use two consequences of rational canonical form. There are at most $q^{2n}$ similarity classes by counting compositions of $n$ and the monic invariant factors. For a matrix $T$ let $e(T)$ be the dimension of its centralizer algebra. At least a fraction $q^{-n}$ of this algebra consists of units. Indeed restrict the determinant to this linear space and reduce each scalar variable by $x^q=x$. The reduced polynomial is nonzero at the identity and has total degree at most $n$. A nonzero reduced polynomial of total degree $b$ is nonzero on at least a fraction $q^{-b}$ of ground points. Induct on variables using the leading coefficient in the last variable and, for positive last degree, the conditional fraction at least $1/q$ by the univariate root bound.

Thus a class has size at most $q^{N-e(T)+n}$. For independent uniform matrices $R,T$ the probability of any prescribed value of $[T,R]$ conditional on $T$ is at most $q^{-N+e(T)}$ by the rank of the commutator map. Summing by classes gives
$$
                         \max_Z\Pr\big[[T,R]=Z\big]\le q^{-N+3n}.
                         \tag{1}
$$
We also need a minimal polynomial estimate. If the invariant factor degrees are $d_i$ and the largest is $d$, the centralizer dimension equals $\sum_{i,j}\min(d_i,d_j)\ge n^2/d$. Indeed a homomorphism between cyclic summands is determined by the image of a generator killed by the source polynomial, giving the smaller degree by divisibility. For a uniform matrix this proves
$$
               \Pr[\deg\operatorname{minpoly}(T)<\alpha n]
                             \le q^{3n-n/\alpha}
                             \tag{2}
$$
for every $\alpha>0$.

## 2. Uniform separation for a free list of matrices

First take $A_1,\ldots,A_h$ independent uniform without hull constraints. For every fixed $L$ there is an integer $s$ such that the probability of kernel dimension at least $s$ on coefficient vectors, for any given nonzero $u\in\bigwedge^2 k^h$, is at most $q^{-Ln}$ for large $n$. We prove this uniformly for $h\le2\sqrt n$.

Fix a proposed $s$-space $U\subseteq k^h$ in the kernel. Take functionals $l_1,l_2$ with $u(l_1,l_2)\ne0$. Their common kernel $F$ meets $U$ in dimension at least $s-2$. Use a coefficient basis consisting of two vectors dual to the functionals followed by a basis of $F$ beginning with $s-2$ vectors of $U\cap F$. Relabel the corresponding independent draws $A_i$. Condition on all but the first two. Then
$$
                 C(u)=c[A_1,A_2]+[A_1,D_1]+[A_2,D_2]+D_3
$$
for fixed $D_i$ and $c\ne0$. Translating $A_1,A_2$ absorbs both cross terms into the commutator plus a fixed constant. Hence even jointly with the draws on $F$ the density of $C(u)$ relative to an independent uniform matrix is at most $q^{3n}$ by (1).

For an independent uniform $C$ of minimal polynomial degree $d$ the powers through $n-1$ span dimension $d$. Thus each of the $s-2$ chosen uniform matrices on $U\cap F$ costs $d$ independent trace conditions, by the nondegeneracy of the full trace pairing. Dropping all other tests and using (2) gives for this $U$ the bound
$$
                       q^{3n}\big(q^{3n-n/\alpha}
                                        +q^{-\alpha n(s-2)}\big).
$$
There are at most $4q^{s(h-s)}$ potential spaces. Choose $\alpha$ sufficiently small and then $s$ sufficiently large. The resulting bound is at most $q^{-Ln}$, as asserted.

## 3. Returning to the true hull

Except with probability at most $q^{n-N}$ the original list through $I$ is independent. Fix an $h$-space of coefficients disjoint from the coordinate line of $I$. In an adapted basis the corresponding $h$ matrices are independent uniform followed by another $n-1-h$ independent uniform draws, before any conditions. In the event being bounded the $h$ matrices are independent and each further draw must be orthogonal to them, costing $h(n-1-h)$ conditions. We may drop all remaining tests on the $h$ matrices and apply §2. Summing over the at most $4q^{h(n-h)}$ coefficient spaces and $q^{h(h-1)/2}$ exterior-square vectors therefore gives
$$
                  4 q^{h+h(h-1)/2-Ln}.
$$
Take $L>B+5$ and sum over the range of $h$. This yields the kernel bound with a margin by taking $K\ge 2s$.

## 4. Verification and recovery

For completeness, choose a fixed integer $r>B+4$ and increase $K$ to at least $2r$. Except with probability $q^{-(r-1)n+O_r(1)}$, every independent $r$-tuple in $H$ on this stratum generates the full unital matrix algebra. To see this, choose the $r$ coefficient vectors at cost at most $q^{rn}$. Independence modulo $I$ lets us change basis to make those $r$ chosen matrices uniform independent before conditions. Their membership in $H$ requires the $n-1-r$ remaining draws to be orthogonal to all $r$ whenever the chosen matrices are linearly independent. These tests pay for the choices up to $q^{O_r(1)}$. For independent uniform draws the probability of a common nonzero proper invariant space is at most $4\sum_{j=1}^{n-1}q^{-(r-1)j(n-j)}$. The irreducible proper case has probability at most $4\sum_{e\mid n,\, e>1}q^{-(r-1)(n^2-n^2/e)}$ by the [extension-field count, §3](../TensorSearchAndDeterminants/AverageRecovery.md). This proves the estimate.

For each supplied vector $u$ test the kernel bound and require image dimension at least $r$. Lift the first $r$ rows of the reduced echelon basis of the image in every possible way, at cost at most $q^{rK/2}$ choices. These are independent tuples in $H$. Test generation directly and form the [ordered word records and pointed recovery data, §§1 and 6](../TensorSearchAndDeterminants/AverageRecovery.md), retaining right multiplication by every generator. Take the least successful record on the source, declining if none exists, and compare with all target occurrences. The trace maps, their images and the sets of lifts are equivariant. Every transporter therefore supplies a target occurrence for the chosen source record. Equal records yield a conjugator by the matrix-unit argument and the two free nonzero scalars give all pointed solutions. Verify the final identities and deduplicate the polynomial-size list. The bounds are polynomial even on arbitrary inputs with the stated list-size cap, since all loop sizes are tested. This proves the theorem. $\square$
