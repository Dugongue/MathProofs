# The conditional tail has no atoms

For almost every microscopic Lieb–Oxford profile $u$ let $Q=Q_u$ denote the conditional point law of [Exterior determination](ExteriorRigidity.md). Define the exterior and tail sigma fields by

$$
\mathcal F_n=\sigma(\xi|_{\mathbb R^3\setminus B_n(0)}),
\qquad \mathcal T=\bigcap_{n\ge1}\mathcal F_n .
$$

**Theorem.** The probability space restricted to $\mathcal T$ has no atoms. This holds also when $\int u^4$ is finite. In particular the conditional law cannot have finite range of dependence. The result permits nonperiodic configurations and spatial variation of the intensity.

Here an atom of a sigma field is an event of positive probability with no measurable subset of strictly intermediate probability. This differs from the use of the word for a particle of the configuration.

## Polynomials known at infinity

For degree $d$ let $V_d(\xi)$ be the subspace of real polynomials of degree at most $d$ vanishing at all but finitely many particles. In the monomial basis this is the increasing union over $n$ of the kernels of evaluation on particles outside $B_n(0)$. Each kernel is measurable as a subspace via its orthogonal projection matrix. Indeed exhaust the exterior by bounded annuli and take limits of projections onto kernels of finite evaluation matrices. The union stabilizes for each row by finite dimension. Dropping any finite initial segment leaves it unchanged, so $V_d$ is tail measurable.

Suppose $A\in\mathcal T$ is an atom and put $Q_A=Q(\cdot\mid A)$. Each projection matrix entry is constant $Q_A$-almost surely, so for every $d$ there is one fixed subspace on this event. If any such subspace is nonzero, choose a fixed nonzero polynomial in it. Its zero set is Lebesgue null by induction and Fubini. The intensity under $Q_A$ is dominated by $u^3 dx/Q(A)$, so almost surely no particles lie on this zero set. Yet the polynomial must vanish at all but finitely many particles, and the rows are infinite by [Exterior determination](ExteriorRigidity.md). This contradiction shows that all the subspaces are zero on a single full $Q_A$-measure set.

## Recovery under the restricted law

On that set impose also the simultaneous force identities and field convergence of [Limiting fields](LimitingFields.md), which persist under conditioning on a positive probability event. For each $n$, two such rows agreeing outside $B_n(0)$ must agree everywhere. Otherwise the signed finite difference of their Coulomb fields has zero gradient at every common point after cancellation of regular self terms. The sign product polynomial of [Exterior determination](ExteriorRigidity.md) then belongs to some $V_d$ and is nonzero at every changed point, a contradiction.

For any configuration event $H$ and each $n$ disintegrate $Q_A$ given $\mathcal F_n$. The space of locally finite point measures is standard Borel, and the conditional samples have the prescribed exterior almost surely. Two independent conditional samples therefore coincide almost surely by the preceding comparison. Thus the conditional probability of $H$ is zero or one almost surely, and $H$ agrees modulo $Q_A$ with some $H_n\in\mathcal F_n$. Taking $\limsup_n H_n$ gives an event in the raw tail field agreeing with $H$ modulo $Q_A$.

It follows that every configuration event has $Q_A$ probability zero or one. This would make $Q_A$ a point mass, by a countable separating family. A deterministic infinite row cannot have absolutely continuous intensity. This contradiction proves the theorem.

## Consequences for dependence

Finite range of dependence would make every bounded-window event independent of the entire configuration outside some sufficiently large ball, hence independent of every tail event. Exhaustion and the monotone class theorem then give independence of the tail from itself. The resulting trivial tail contradicts the theorem.

More generally take a tail event $T$ of probability $p$ strictly between zero and one. Approximate it in probability by an event $H$ in a fixed bounded window with $Q(H\triangle T)<p(1-p)/4$, possible by exhaustion. For every $n$ the event $T$ belongs to $\mathcal F_n$ and

$$
|Q(H\cap T)-Q(H)Q(T)|\ge p(1-p)/2.
$$

Thus dependence between a fixed bounded window and the whole distant exterior cannot vanish uniformly over exterior events. This conclusion does not control correlations between two fixed local tests separated by a large translation. In particular it leaves open laws with diffuse tail information and nonconstant positive profiles.
