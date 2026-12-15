# Sharp adaptive prices for tree tensors and restriction witnesses

Over a sufficiently large finite field a single scalar beyond the geometric dimension suffices for exact recovery of any tensor in a fixed tree network. If the network imposes a genuine constraint, that extra scalar is necessary even with arbitrary questions returning one field element. The upper bound uses only rank-one probes. We also give a tensor product that turns the dimensions of rational strata in arbitrary full-restriction problems into exact recovery prices over extensions.

Throughout, $e,t\ge 0$ are integers. Up to $e$ field replies may be replaced by arbitrary field elements and up to $t$ others marked erased. We minimize the worst-case number of queries of a deterministic adaptive strategy. Computation and preprocessing are unrestricted. The goal is to identify the hidden object itself.

## 1. A finite table that meets the counting bound

Let $Y\subseteq\mathbb F_Q^N$ be contained in a closed algebraic set $Z$ over the algebraic closure, of dimension at most $d$ and total degree at most $\Delta$. Total degree here sums the degrees of all geometric irreducible components. Suppose

$$
|Y|>Q^d.
$$

Set $h=d+2e$ and

$$
B=\Delta\sum_{j=0}^{d-1}\binom hj+\binom{\Delta}{2}\binom hd,
\qquad L=(N-1)B+h+t+1.
$$

**Table theorem.** If $Q\ge L$, choose any $L$ distinct field elements as sensors. Sensor $z$ reads

$$
P_x(z)=\sum_{j=0}^{N-1}x_j z^j.
$$

The exact price is $d+1+2e+t$. No sensor is used twice. This holds both for adversarial replies during play and for a table corrupted in advance. The latter model permits changing any $e$ entries and erasing any other $t$ entries, or fewer.

For tensor entries indexed by $0\le i_a<n_a$, use the mixed radix order $j=\sum_a i_a\prod_{b<a}n_b$. The coefficient $z^j$ factors over the modes, even at $z=0$ with $z^0=1$. All sensors are therefore rank one in the original modes.

**Proof.** After any history, for each subset $S$ of nonerased positions let $Z_S$ consist of points of $Z$ matching the replies at those positions. Keep the dimension at most $d-|S|$ whenever $|S|\le d$, allowing empty sets. Total degree remains at most $\Delta$ under linear sections. Indeed for each component a hyperplane either contains it or cuts its projective closure in degree equal to that component's degree, counting multiplicities. Discarding multiplicities, duplicate components and pieces at infinity can only decrease the sum.

For every $S$ of size less than $d$, take two distinct geometric points on each positive-dimensional component of $Z_S$. For every $S$ of size $d$, take every pair of distinct points of $Z_S$. Until $h+1$ field replies arrive there are at most $B$ such pairs. Each pair forbids at most $N-1$ sensors where its two polynomials agree. There is an unused unforbidden sensor since at most $h+t$ have been used. If erased, discard this sensor. Otherwise each previous positive-dimensional component under consideration is cut properly by the reply, preserving the dimension bound. On each zero-dimensional set for $|S|=d$ the reading is injective.

Thus any $d+1$ received field positions have at most one common solution, by considering their last position. Two explanations with at most $e$ errors each would share at least $d+1$ matched positions among the $h+1$ field replies. This proves sufficiency.

For necessity, pad a shorter strategy to $d+2e+t$ positions. Erase the first $t$. Among truthful continuations of length $d$ two signals must agree on a transcript by counting. Follow this prefix and give truthful answers for the first signal during $e$ more questions, then for the second during the last $e$. Each explanation uses at most $e$ replacements. For the pre-corrupted model the questions on the path are distinct, so both patterns may be fixed in advance. Rereading an acquired table entry could always be simulated for free. The counting argument does not use linearity. $\square$

## 2. Every tree network

Let a finite tree have physical dimensions $n_v\ge 1$ at vertices and bond dimensions $r_f\ge 1$ at edges. At each vertex take an arbitrary array with a physical index and one index for each incident edge. Contract by summing over equal indices at the ends of each edge. The hidden object is the resulting tensor, with $N=\prod_v n_v$ entries.

First simplify the tree. If at an endpoint $v$ of $f=vw$ one has

$$
r_f\ge n_v\prod_{g\ni v,\ g\ne f}r_g,
$$

merge the endpoints, multiplying their physical dimensions and deleting $f$. This leaves the model unchanged over every field. Every merged array, flattened across the old endpoints, factors through a space of dimension $r_f$ by the displayed inequality. Iterate to exhaustion. In the formulas below use this reduced tree with edge set $E$. Put

$$
H=\sum_v n_v\prod_{f\ni v}r_f,\qquad
D=H-\sum_{f\in E}r_f^2.
$$

**Tree theorem.** For fixed format and corruption budgets, over every sufficiently large finite field the optimal depth using rank-one probes is

$$
D+\mathbf 1_{E\ne\varnothing}+2e+t.
$$

The lower bound holds for arbitrary scalar probes. For $b\ge1$ fixed independent tensors sensed jointly as one array with a batch index, the corresponding price is $bD+\mathbf 1_{E\ne\varnothing}+2e+t$. The field threshold may depend on $b$.

### Geometry and point count

The model over any field is exactly the set with flattening rank at most $r_f$ across each edge cut. Necessity follows by factoring through the bond. For sufficiency root the tree. Across each cut take the column space on the descendant side. At a vertex this space lies inside the physical space tensored with the child column spaces, since contracting outside the subtree leaves all child factors in those spaces. This last inclusion can also be checked by extending bases of the child spaces separately. At the root the full tensor satisfies the corresponding inclusion. Express bases recursively in these products and pad unused bond coordinates with zeros. This gives the required arrays. Thus minors define the model. In particular its total degree is bounded independently of $Q$, for instance by multiplying the degrees of all defining minors by the hypersurface degree inequality.

Call a tuple of arrays full if each local flattening toward each incident bond has rank $r_f$. Over the algebraic closure such tuples are dense in the affine parameter space. Each required rank is attainable separately by the strict inequalities on the reduced tree, hence the nonempty open rank conditions intersect. On either side of any edge the contracted map from the bond to the physical factors is injective by induction outward from the leaves. Each step composes a local injection with a tensor product of injections. Thus all edge cuts have the specified ranks. Conversely these cut ranks require each local rank by factorization.

For a tensor with those ranks the contracted maps from the parent bonds into the descendant factors give bases of the intrinsic column spaces just described. Conversely choosing any such bases independently determines the local arrays uniquely by the recursive expansions. It follows that the full fiber over a tensor is a product of general linear groups, one for each bond. This is algebraic on the full locus, since coordinates in bases are obtained by solving with invertible minors. The dimension of the image is therefore $D$ by the fiber dimension theorem. Equivalently, normalize each descendant basis to identity on a chosen invertible minor. This gives rational coordinates for the bases and the normalized arrays on each chart. The full image is dense in the model by density in the parameter space.

Now take uniform independent local entries in $\mathbb F_Q$. For a bond of size $r$ against a local complementary dimension $m>r$, the chance of deficient rank is at most $\sum_{j=0}^{r-1}Q^{j-m}=O(Q^{-2})$ by exposing columns. There are a fixed number of incidences. Dividing the number of full tuples by the exact number of bases per fiber gives the number of tensors with all cuts full,

$$
\frac{Q^H(1+O(Q^{-2}))}
{\prod_{f\in E}\left[Q^{r_f^2}\prod_{j=1}^{r_f}(1-Q^{-j})\right]}
=Q^D\left(1+\frac{|E|}{Q}+O(Q^{-2})\right).
$$

The error estimates are uniform in the characteristic. When $E$ is nonempty this count alone exceeds $Q^D$ for large $Q$. Apply the table theorem. For $b$ copies use the product variety and raise this lower count to the $b$th power.

If no edge remains the model is the full array space, with $D=N$. For $b$ copies use $bN+2e+t$ distinct evaluation points. Two different coefficient arrays agree at at most $bN-1$ points, so unique decoding works. Apply the lower-bound argument with $d=bN-1$. This completes the proof.

### The strict counting inequality even over the binary field

In fact the number of full tensors on the reduced tree with $E\ne\varnothing$ exceeds $Q^D$ for **every** finite field. Thus only the sensing construction needs a large field. This also gives a local existence argument over small fields, where intersecting nonempty Zariski open conditions alone would not suffice.

Write $g_j=\prod_{a=1}^j(1-Q^{-a})$. At each vertex we prove that the probability of simultaneous local fullness is strictly greater than

$$
\prod_{f\ni v}\sqrt{g_{r_f}}.
$$

Independence across vertices and division by the basis counts then give the assertion.

Ignore size-one bonds when some larger bond is present. Fullness on a larger bond implies a nonzero array and hence fullness on all size-one bonds. Dropping their factors on the right only strengthens the target. If all bonds have size one, strictness forces $n_v\ge2$. The probability is at least $1-Q^{-2}>\sqrt{1-Q^{-1}}$.

Write the remaining sizes as $a_1\ge\cdots\ge a_\ell\ge2$, and let $b_i=n_v\prod_{j\ne i}a_j-a_i\ge1$. The probability of failure at $i$ is strictly less than $Q^{-b_i}/(Q-1)$ by the column bound. For $\ell\ge3$ and $i\ge2$,

$$
b_i\ge 2^{\ell-1}-2
$$

because the complementary product includes $a_1\ge a_i$ and $\ell-2$ other sizes at least two.

* If $Q\ge3$ and $\ell=1$, failure is less than $1/(2Q)$, enough since $1-1/(2Q)>\sqrt{1-1/Q}$. For $\ell\ge2$ the sum of failure probabilities is less than $2/(Q(Q-1))\le1/Q$. For $\ell=2$ use strictness directly. For $\ell\ge3$ use $(\ell-1)Q^{2-2^{\ell-1}}\le Q^{-1}$, immediate at three and decreasing thereafter. The target is at most $1-1/Q$.
* Let $Q=2$ and $\ell=1$. For $a=a_1$ the probability is at least $2g_{a+1}$ by using just $a+1$ complementary coordinates. This exceeds $\sqrt{g_a}$ by direct evaluation for $a=2$. For $a\ge3$, use $g_a\ge g_4(1-\sum_{j\ge5}2^{-j})=g_4(15/16)>64/225$ and $g_{a+1}\ge(15/16)g_a$.
* Let $Q=2$ and $\ell=2$. Strictness gives $n_v\ge2$. For equal sizes both gaps $b_i$ are at least two. For unequal sizes $b_2\ge 2a_1-a_2\ge4$. The probability of fullness thus exceeds $1-1/2-1/16>g_2=3/8$ in either case.
* Let $Q=2$ and $\ell=3$. If $a_1=a_2$, every gap is at least two, giving probability greater than $1/4>g_2^{3/2}$. Otherwise $b_2,b_3\ge4$, giving probability greater than $1-1/2-2/16$. For $\ell\ge4$ the probability exceeds $1-1/2-(\ell-1)2^{2-2^{\ell-1}}\ge 1/2-3/64>g_2^2$.

As a further consequence, on the original tree a tuple of positive prescribed cut ranks is realized over every finite field exactly when at each incidence the rank is **at most** the local complementary dimension. Necessity follows from the recursive basis construction. For sufficiency choose a full local array independently at each vertex. A tree with no edges has no constraints. A vertex with all strict inequalities was handled above. At an equality use the identity matrix across that flattening. Every other incident flattening then also has full rank, since fixing its bond index selects a disjoint nonempty set of basis coordinates in the equality bond. Contracting gives all desired ranks by the injection argument.

### Example with an exact comparison to fixed linear queries

For $m\times n$ matrices, $1\le r<m\le n$, the rank-at-most-$r$ price is $r(m+n-r)+1+2e+t$. Fixed unrestricted linear queries cost exactly $n\min(2r,m)+2e+t$ over sufficiently large finite fields.

To see this put $p=\min(2r,m)$. Differences are precisely the matrices of rank at most $p$, by splitting rank-one summands. They include the $np$-dimensional space supported on the first $p$ rows. Any list of fewer than $np+2e+t$ linear tests has a nonzero such difference annihilating all but at most $2e+t$ tests. Erase up to $t$ discrepancies and split the others between the error budgets.

For the matching construction identify matrices with linear maps from an $m$-dimensional subspace of $\mathbb F_{Q^n}$ into $\mathbb F_{Q^n}$. Use the restrictions of

$$
\sum_{j=0}^{m-p-1}a_j X^{Q^j},\qquad a_j\in\mathbb F_{Q^n},
$$

as a kernel. A nonzero polynomial here has root space of dimension at most $m-p-1$, so gives rank at least $p+1$. For $m=p$ use the zero kernel. This kernel has dimension $n(m-p)$. Read the $np$ quotient coordinates through a polynomial evaluation code of length $np+2e+t$. With $m=2r$ and $r$ fixed, the ratio of the fixed to adaptive costs tends to two as $n$ grows, choosing sufficiently large fields separately at each size.

## 3. Doubling a tensor prices its restriction witnesses

Let $S$ be **any** tensor of format $n\times n\times m$ over $\mathbb F_q$, $n,m\ge1$. Write $\Delta_j$ for the three-way diagonal tensor of size $j$. A witness is a triple of matrices $(A,B,C)$ of sizes $n\times n,n\times n,n\times m$ satisfying $(A\otimes B\otimes C)S=\Delta_n$. Let $W(S)$ be their algebraic set. Denote by $\kappa$ the nullity of the linear map sending a coefficient row to its combination of the $m$ matrix slices.

Partition the geometric points of $W(S)$ into disjoint locally closed irreducible pieces permuted by Frobenius. Remove the pairwise intersections from each irreducible component and repeat on the union of the intersections, which has smaller dimension. For $s\ge1$ let $d_s$ be the largest dimension of a piece fixed as a set by the $s$th Frobenius power. Leave $d_s$ undefined when no such piece exists.

**Doubling theorem.** For all sufficiently large $s$ with $d_s$ defined, the exact adaptive price over $Q=q^s$ of recovering a hidden witness to $S\otimes\Delta_2$ from linear queries on the concatenated matrix entries is

$$
2d_s+2n\kappa+1+2e+t.
$$

When $d_s$ is undefined there is no witness. The displayed profile is periodic wherever defined, since a piece is fixed precisely at multiples of its orbit length.

**Proof.** A rational point must belong to a fixed piece. A fixed piece descends to $\mathbb F_Q$ because its closure and boundary do. In each degree the reduced row echelon bases of their vanishing polynomials are Frobenius invariant. By the [Lang–Weil estimate](https://math.mit.edu/~poonen/papers/Qpoints.pdf) applied to the closure and discarding the lower-dimensional boundary, a top fixed piece contributes $Q^{d_s}(1+O(Q^{-1/2}))$ points. A fixed zero-dimensional piece contributes exactly one. Uniformity follows by taking the finitely many pieces over their respective fields of definition.

For every finite extension the witness set for the doubled tensor is a disjoint union of $\binom{2n}n$ copies of

$$
W(S)^2\times\mathbb A^{2n\kappa}.
$$

Indeed for any restriction witness the slice combinations $N_j$ specified by rows of $C$ satisfy $A N_j B^\top=E_{jj}$. Summing shows $A,B$ invertible, so $N_j$ is the outer product of column $j$ of $A^{-1}$ and column $j$ of $B^{-1}$. In the doubled problem every slice combination is block diagonal with two size-$n$ blocks. A nonzero rank-one matrix of this form occupies exactly one block, with both factors supported there. Invertibility forces exactly $n$ columns per block. Order each set of columns increasingly. Within each block one obtains an ordinary $S$-witness. The coefficients for the absent block in every row of $C$ are arbitrary elements of the slice kernel. Conversely these data reconstruct the triple. All operations are regular on their pieces by matrix inversion on the invertible locus.

Consequently the doubled rational points lie in a union of varieties of dimension at most $D_s=2d_s+2n\kappa$, using the closures of the fixed pieces in each factor. Their degrees are bounded independently of $s$ because there are only finitely many such unions in the fixed ambient coordinates. The count is at least

$$
\binom{2n}n Q^{D_s}(1+O(Q^{-1/2}))>Q^{D_s}
$$

for large $s$. The table theorem applies. The doubling preserves witness existence and supplies the strict excess needed to force one extra reading. $\square$

For every fixed power $a\ge1$ the same reasoning applies to $(S\otimes\Delta_2)^{\otimes a}$. Use $S^{\otimes a}$ in place of $S$ and $b=2^a$ blocks. Writing $u=n^a$, let $d_{s,a}$ and $\kappa_a$ be the corresponding stratum dimension and slice nullity of $S^{\otimes a}$. There are $(bu)!/(u!)^b$ ordered block assignments and $b-1$ absent coefficient blocks per row, by the identical rank-one argument. Hence the price is

$$
b d_{s,a}+bu(b-1)\kappa_a+1+2e+t
$$

when defined and for sufficiently large $s$ depending on $a$. No assertion that $W(S^{\otimes a})$ is determined by $W(S)$ is needed.

## 4. Transfer to one-copy coalition access

For each allowed corrupted table encode the recorded symbols on a star of $L$ leaves. The alphabet has size $p=Q+\mathbf 1_{t>0}$. Number its symbols from zero. For each sensor with recorded label $c$ use a fresh central register and its leaf in state

$$
p^{-1/2}\sum_{j=0}^{p-1}\exp(2\pi i cj/p)|j\rangle|j\rangle.
$$

Tensor the pairs. The center is free. Each leaf costs one, acquisitions are classical and acquired systems may be retained. The same adaptive prices for the evaluation tables hold with arbitrary joint quantum instruments of finite outcome sets and memory under a hard worst-case budget. Here corruption means classical substitutions and marked erasures **before** encoding.

A central register without its leaf is maximally mixed. Completed pairs reveal their labels perfectly by an orthogonal measurement. Conversely every fixed transcript probability is determined by the acquired reduced state, by composing the branch operations with identities on later acquisitions. Conditional probabilities on positive histories are ratios of these probabilities, so a classical policy reading the same labels simulates the quantum transcript law. Exact success on finitely many allowed tables lets one fix random choices simultaneously. Thus the classical lower bound transfers. The direct construction uses one central register per sensor and does not optimize storage.

## Context

For tree rank geometry see Jovcheva, Seynnaeve and Vannieuwenhoven, [Minimality of Tree Tensor Network Ranks](https://arxiv.org/abs/2509.09463), and Bernardi, De Lazzari and Gesmundo, [Dimension of Tensor Network Varieties](https://arxiv.org/abs/2101.03148). For related finite-field sampling and rank-metric codes see Tan, Balzano and Draper, [Rank Minimization over Finite Fields](https://arxiv.org/abs/1104.4302). The fixed linear construction above uses the classical Gabidulin code. These are written proofs, with no claim of computational efficiency or priority.
