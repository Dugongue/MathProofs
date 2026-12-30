# Exact shortlists for simultaneous positive semidefinite tests

Fix a finite priority-ordered list of real positive semidefinite $d$ by $d$ matrices $M_i$, with ties resolved in advance. A query supplies $q$ positive semidefinite matrices $Q_j$ and deletes at most $f$ indices. Return the first $k$ surviving indices satisfying

$$\operatorname{tr}(M_i Q_j)>0\quad\text{for every }j.$$

Return all qualifying survivors if fewer exist. Assume $d,q,k\ge1$ and $f\ge0$ integral.

**Theorem.** The worst-case minimum size of a fixed sublist preserving all answers is exactly

$$(f+k)\binom{d+q-1}{q}.$$

The lower bound uses only rank-one matrices on both sides. The upper bound permits arbitrary ranks and needs only the image subspaces of the input matrices.

## Turning a conjunction into a linear test

Let $U_i=\operatorname{im}M_i$ and $V_j=\operatorname{im}Q_j$. Spectral decompositions express the trace as a sum of positively weighted squared inner products of basis vectors for these images. Positivity is equivalent to nonorthogonality of the two spaces.

Use the space of homogeneous degree-$q$ forms in $d$ variables, of dimension $D=\binom{d+q-1}{q}$ by counting monomials. In its dual put

$$L_i=\operatorname{span}\{\mathrm{ev}_x:x\in U_i\}.$$

If a particular index qualifies, choose $v_j\in V_j$ making $x\mapsto v_j^\top x$ nonzero on $U_i$ for each $j$. Their product $P$ is nonzero there because polynomials on a real vector space form a domain and a nonzero polynomial cannot vanish everywhere. Thus $L_i$ does not annihilate $P$. Every index failing a test annihilates $P$ on its entire subspace. The witness form may depend on the qualifying index.

## Successive passes

Scan the list in order with an initially zero span. Select an index exactly when its subspace enlarges the span, then add that whole subspace. Repeat on unselected indices with a fresh span for $f+k$ passes. Each pass selects at most $D$ indices.

If an omitted index qualifies, in every pass its subspace was contained in the span of earlier selections. The witness form above must be detected by at least one such selection per pass. Each detector qualifies and the passes are disjoint. At least $k$ earlier qualifying indices survive any allowed deletions, so the omitted index can never be returned.

## Sharpness

Choose $d+q-1$ vectors $v_j$ in general linear position, for instance Vandermonde columns on distinct real numbers. For each $(d-1)$-subset $T$ choose a nonzero $x_T$ perpendicular to the corresponding vectors. It is perpendicular to no others by independence of every $d$. Include $f+k$ copies of $x_T x_T^\top$ for each $T$.

The query with effects $v_jv_j^\top$ for $j$ outside $T$ selects exactly the copies for $T$ before deletion. Any prescribed copy can enter the answer by deleting up to $f$ earlier copies. Every index is therefore indispensable. There are $\binom{d+q-1}{d-1}=D$ groups, as required.
