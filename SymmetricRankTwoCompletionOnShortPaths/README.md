# Symmetric rank-two completion reduces to components on six vertices

Let $\mathcal S$ ask if a partial symmetric integer matrix has a symmetric integer completion of rank at most two. No sign condition is imposed. The graph of the input has one vertex per index, one edge for each prescribed off-diagonal pair and a loop for each prescribed diagonal.

**Theorem F.** $\mathcal S$ is decidable if and only if it is decidable for disjoint unions of paths with at most five ordinary edges per path and at most one loop on each path. In fact the full problem reduces to a finite disjunction of such instances, together with a decidable test for bounded determinant. All labels in the path instances are nonzero.

The number of components in the restricted problem is unbounded. The reduction leaves the simultaneous realization of these components by a **common** integral binary form as the residual question.

We use the large-discriminant forest argument in *Symmetric rank-two integer completion with free diagonal entries* and the uniform test in *Uniform Gram certificates and disconnected symmetric completion*.

## 1. Reduction to forests with primitive vectors

Delete inactive vertices as in the companion proofs. The empty instance is positive. Otherwise, by integral factorization every solution has the form

$$
M_{ij}=x_i^{\mathsf T} B x_j
$$

for a nonsingular symmetric integral binary form $B$, padding rank one if needed. The positive content of the matrix $B$ divides every nonzero prescribed value. Enumerate these possible common divisors and divide the input labels by the chosen divisor, seeking a primitive form, meaning one with relatively prime entries. Any solution of the divided data can be scaled back.

For each such branch write $n$ for the number of active vertices, $D$ for the largest absolute divided label and $L=|\det B|$. The case $L\le2nD^3$ is decidable by Section 2 of the uniform certificate proof and Theorem D. For larger $L$ there are no prescribed zeros. By Section 2 of the symmetric completion proof, after identifying the primitive directions of the $x_i$, the ordinary edges of the quotient form a forest with at most one loop per tree. Each original vector is a signed multiple $h_i$ of the chosen primitive vector for its quotient vertex, with $0<|h_i|\le D$.

Enumerate the partitions and such multiples, retaining only forests of that type whose induced labels $c_{ij}/(h_i h_j)$ are integral and consistent on repeated pairs. It suffices to handle a forest labeled by nonzero integers that has, in the forward direction, a realization by primitive vectors in a primitive form. In the reverse direction **any** integral realization of that forest suffices, since the signed multiples restore the original values. The reverse realization need not preserve distinct directions or a lower bound on $L$.

## 2. Local data and a lifting lemma

For a prime $p$ and an integral or $p$-adic vector $u$ write

$$
e=v_p(\det B),\qquad g_B(u)=\min_{i=1,2}v_p((Bu)_i).
$$

Throughout this section the prime is fixed. If $u$ is primitive at $p$, meaning at least one unit coordinate, then $0\le g_B(u)\le e$ by the adjugate identity. On an edge of label $b$ with $f=v_p(b)$ both endpoint contents are at most $f$.

For a primitive form, independent invertible changes of the two sets of variables over $\mathbb Z_p$ turn the pairing into

$$
z_1 w_1+p^e z_2 w_2.
\tag{1}
$$

This is just Smith normal form. Primitivity of each vector is preserved, and the dual content of a primitive vector on either side is $\min(v_p(z_1),e)$ or $\min(v_p(w_1),e)$ respectively. The changes can be chosen afresh for each edge because the tree will be built from parent to child.

**Local transfer.** For given $e$, feasibility of an edge with prescribed primitive endpoint contents $g,h$ depends only on $g,h,e$ and its integer label. Moreover any chosen primitive parent of content $g$ can be used. Indeed one may send such a parent to a standard representative by a pairing-preserving change on the two sides of (1). On the left one may use diagonal unit scalings, lower shears, and upper shears with coefficient in $p^e\mathbb Z_p$. Each has an integral invertible companion on the right, by inverse transpose conjugated by $\operatorname{diag}(1,p^e)$. The changes preserve both dual contents. If $g=0<e$, eliminate the second coordinate and scale the first to one. If $g=e>0$, eliminate the first coordinate and scale the second to one. If $0<g<e$, use diagonal scalings to obtain $(p^g,1)$. For $e=0$ all primitive vectors are equivalent.

In particular, if $f<e$, feasibility is precisely $g+h=f$. Necessity follows from (1), and for sufficiency use $(p^g,1)$ and $(p^h t,1)$ with the unit $t=(b-p^e)/p^f$. If $e=0$, arbitrary labels are possible and the only content is zero. The general local test for finite $e$ is effective. Enumerate both vectors modulo $p^{2e+1}$ in (1), requiring primitivity, the given contents, and the equation modulo that power. Indeed after fixing a lift of the parent, one coefficient of the row has valuation $g\le e$, so the error can be removed by adjusting the corresponding child coordinate by a multiple of $p^{e+1}$.

**Integral lifting.** Fix a nonzero integral parent $u$ and a nonzero integer label $b$. Suppose at every prime there is a nonzero local child $v$ satisfying $u^{\mathsf T}Bv=b$, with prescribed vector and dual contents at finitely many primes. Then there is an integral child satisfying all these conditions. The gcd of the row $u^{\mathsf T}B$ divides $b$ by local solvability. All integral solutions form a translate of the rank-one kernel generated by the primitive perpendicular to the divided row. This parametrization also gives all $\mathbb Z_p$ solutions over each prime. Match the desired local solutions modulo sufficiently high prime powers at the specified primes and at all primes dividing $b$, using the Chinese remainder theorem on the single parameter. Each finite content condition can be ensured by finite precision. At all other primes the label itself forces primitivity and zero dual content.

The same local transfer works for a nonprimitive parent with the same two contents (vector and dual) as a known local parent. Divide both by the same power of $p$ to use the primitive orbit argument. The resulting pairing-preserving change on the full vectors preserves the two contents on the child as well.

## 3. Imposing upper bounds on determinant valuations

Let $S$ contain the prime $2$ and all primes dividing any forest label, including loop labels. For each $p\in S$ set $F_p$ equal to the maximum valuation among the labels. Guess the exact integer $0\le e\le F_p$ or the symbol large for $e>F_p$. Also guess all primitive dual contents $g_{u,p}$, bounded by every incident label valuation and by $e$ when finite. Check feasibility of each ordinary edge at all these primes by Section 2. In a large branch this simply says that the two contents sum to the label valuation. There is no separate local test for loops, which will be retained explicitly.

A displayed list denotes successive labels of a fresh path. For every prime of finite guess insert one path as follows.

| Guess at $p$ | Path |
|---|---|
| $e=0$ | $1,p,1$ |
| $e>0$ | $1,p^e,p^e,p^e,1$ |

At the guessed determinant valuation the path can be realized locally by primitive vectors. For $e=0$ this follows from unimodularity. For $e>0$ prescribe successive dual contents $0,0,e,e,0,0$. The central edge is possible in (1) using $(0,1)$ on both sides, and the adjacent edges by using $(1,1)$ against $(0,1)$. At primes other than $p$ all labels are units, so choose all dual contents zero. The local solutions of individual edges give an integral realization of the path. Start at an endpoint with primitive vector of unit dual content, then use local transfer and integral lifting at each step. Such a starting vector exists for a primitive form by the integer Smith normal form, whose first invariant is one.

In any integral realization, let $e'$ be the actual valuation. The paths imply $e'\le e$. For $e=0$, if $e'>0$ the internal two vectors have unit dual content, so their pairing is a unit modulo $p$, impossible. For $e>0$, suppose $e'>e$. Each neighbor of a unit-dual vector via a label $p^e$ has first coordinate of valuation exactly $e$ in (1). Its dual content is therefore $e$, even without primitivity. Thus both central vectors have first coordinate divisible by $p^e$ in their common edge coordinates. The two terms of (1) would then have valuations at least $2e$ and $e'$, both greater than $e$. This is impossible.

We use only the **upper** bound. Lower determinant valuations are allowed, and will be handled by rescaling one coordinate differently on the two sides of a tree.

## 4. Replacing each tree by one path

Root each tree at its loop if present and arbitrarily otherwise. For a root with guessed dual contents $g_p$, set

$$
d=\prod_{p\in S}p^{g_p},\qquad
E=\prod_{p\text{ finite guess}}p^{e_p},\qquad
H=E\prod_{p\text{ large guess}}p^{g_p}.
$$

Insert a path with successive labels

$$
1,\ d,\ H,\ E,\ 1 .
$$

At its third vertex $z$, between labels $d$ and $H$, retain the original root loop if present, with its original quotient label. No other part of the tree is retained.

For a genuine primitive witness with the guessed valuations take $z$ equal to the old root. The branch of labels $d,1$ can be built with both new vectors having unit dual content. For the branch of labels $H,E,1$ choose the first new vector of dual content $v_p(E)$ at every prime and the others of unit dual content. To check this locally in (1), pair a primitive vector of content $g$ with a unit-dual vector at any prescribed value of valuation $g$. For $e>0$ use $(p^g,1)$ against $(t,0)$ with $t$ a unit chosen for that value. Similarly a primitive vector of any content $0\le g\le e$ pairs to a prescribed value of valuation $e$ against $(0,t)$ of content $e$. These constructions also cover $e=0$ directly. Local transfer adapts them to the actual parent, and integral lifting builds both branches.

## 5. Recovering the tree even when the valuation drops

Conversely let a restricted instance have a completion. Choose its common nonsingular integral form $B'$ by padding if necessary. It is primitive because there is a prescribed unit. Fix a tree and use the actual vector $z$ from the path as root, keeping the loop unchanged. We show that all original ordinary tree edges can be recovered.

At each $p\in S$ work in the pairing coordinates for $B'$ with exponent $e'=v_p(\det B')$. Since the vector across the $d$ edge pairs to one on its other edge, it has unit dual content. If $e'>0$, its first coordinate in (1) is a unit. For $e'=0$ we may arrange the same by a pairing-preserving change. Thus, after an upper shear on the root with coefficient in $p^{e'}\mathbb Z_p$, and a unit scaling, the first coordinate of $z$ is $p^{g_p}$. Indeed the pairing to value $d$ is a unit times the first coordinate plus a multiple of $p^{e'}$ times the second. Write $g=g_p$ and let $t$ be the vector content of the root. We have $0\le t\le g$. Using a lower shear and a unit scaling, put the root in the shape

$$
(p^g,p^t).
$$

For a finite guess $e=e_p$, the vector $v$ across the $H$ edge has dual content at least $e'$. Indeed it pairs to $E$ of valuation $e\ge e'$ against a unit-dual neighbor, forcing its first coordinate to be divisible by $p^{e'}$ when $e'>0$. The assertion for $e'=0$ is automatic. Since $z$ is divisible by $p^t$, its pairing with $v$ of valuation $e$ gives

$$
t\le e-e'.
\tag{2}
$$

For a large guess choose an auxiliary exponent $e>F_p$ large enough that (2) holds. All the ordinary edge feasibility tests still hold at this exponent by the $f<e$ criterion.

Consider the abstract tree over $\mathbb Z_p$ in pairing (1) with exponent $e$. Use the bipartition of the ordinary tree edges, ignoring the loop. Start with $(p^g,1)$ at the root and extend using local transfer, with all vertices primitive of their guessed dual contents. This uses only the checked individual edge tests and the absence of cycles. Replace the second coordinate on the root side by $p^t$ times itself, and on the opposite side by $p^{e-e'-t}$ times itself. By (2) these are integral changes. With exponent $e'$ the value on each ordinary edge is unchanged. The new root is exactly $(p^g,p^t)$. Undoing the pairing coordinate changes on the two sides gives a local realization for $B'$ with the required actual root. This procedure never changes the loop condition, since we use the original $z$ and test the ordinary tree separately.

At primes outside $S$ all ordinary labels are units. The path's $d$ edge ensures that $z$ has unit dual content, and successive unit pairings are possible. We now have local trees at every prime with the same integral root. To lift them, build the integral tree from its root, matching at each new vertex both local contents at primes in $S$. At every other prime both contents are automatically zero. If a parent already chosen differs from the local model, the nonprimitive transfer at the end of Section 2 gives a child of the required two contents for that parent. Integral lifting chooses one child simultaneously at all primes. There is no further equation between distinct branches.

Thus the full forest is realizable. Restoring the original signed multiples and scale gives the desired symmetric completion. All case splits are effective and finite, and all restricted queries are disjoint unions of the stated paths. This proves Theorem F. $\square$
