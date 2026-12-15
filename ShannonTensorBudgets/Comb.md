# Local resampling and Shannon capacity without a code constraint

Consider [ProofAtlas 275](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json), uniform approximation of the Shannon capacity of a nonempty finite simple graph $G$. Write $K(x,y)=1$ if the letters are equal or adjacent and zero otherwise. On length $n$ use $K_n=K^{\otimes n}$. Pairs with entry one are called confusable. Put $a_n=\alpha(G^{\boxtimes n})$ and $c=\sup_n(\log a_n)/n$, with binary logarithms.

A classical source $P$ on words can now have **any support**, even every word. Use as its reward

$$
 J(P)=\min I(X;X'),\qquad X,X'\sim P,\qquad K_n(X,X')=1\ \text{almost surely},
$$

where the minimization runs over joint laws with the two stated marginals. A code law has $J(P)=H(P)$. Using a prescribed mutual information functional is related to the coding bounds surveyed in [Rezaei, Entropy and Graphs](https://arxiv.org/abs/1311.5632). For the quadratic formulation compare [Bi and Tang’s Motzkin–Straus discussion of Shannon capacity](https://people.ece.cornell.edu/atang/pub/19/optimization_letters_2019.pdf). We include the finite variational argument. The main point here is a bound obtained by resampling successive parts of a correlated source.

## 1. A variational identity

For every length,

$$
 \max_P J(P)=\log a_n.
$$

To see this, minimize the divergence from $P\otimes P$ on the allowed couplings. On the support of $P$ a feasible coupling positive on every allowed pair exists by giving each allowed off-diagonal pair a sufficiently small common positive mass and filling the diagonal. The minimizer is unique by strict convexity and positive on the same pairs by mixing toward this interior point. It is symmetric by transposition. Lagrange multipliers for the marginal equations give a product of row and column factors times $K_n$. Taking the geometric mean with its transpose gives a symmetric factorization. Normalizing the common factor to a probability vector $u$ gives

$$
 \pi(x,y)=u_xu_y K_n(x,y)/Z,\qquad
 Z=u^\top K_n u,\qquad J(P)=-\log Z-2D(P\Vert u).
$$

Conversely this coupling minimizes for its own marginal $P$. The log likelihood ratio on the allowed pairs is a sum of one-variable functions plus a constant, so any competing coupling pays its extra divergence from $\pi$.

The minimum of $Z$ is $1/a_n$. Given positive weight on two distinct confusable words, shifting their total weight to one endpoint can only improve or preserve the minimum since the form is affine along that segment. Iterate to get a code and apply Cauchy–Schwarz. Uniform weights on a largest code attain equality. This proves the identity. The supremum over strictly positive laws is the same by continuity proved below. Also $J$ adds on products of independent sources. Independent couplings give one direction and subadditivity of joint entropy gives the other.

## 2. The block inequality

Partition the coordinates into blocks $B_1,\ldots,B_m$. Write $X_i$ for each block and $X_{-i}$ for all the others. The following bound uses the dual total correlation of the blocks.

$$
 J(P)\le \sum_i\mathbb E J(P_{X_i\mid X_{-i}})
       + H(X)-\sum_i H(X_i\mid X_{-i}). \tag{1}
$$

Starting with a draw from $P$, in turn replace each block using the optimal conditional coupling given the current other blocks, drawing from its second variable given its first. Each step preserves the whole law. Input and final output are confusable since each coordinate changes just once. Given the input, the final output records all newly drawn blocks, so its conditional entropy by the chain rule is exactly

$$
 \sum_i \big(H(X_i\mid X_{-i})-\mathbb E J(P_{X_i\mid X_{-i}})\big).
$$

Indeed, at each step the input and earlier draws determine the present word, which still has law $P$. This proves (1). Equality holds on every code law. In particular, if $b$ is the maximum block size then some length through $b$ has log rate at least $J(P)/n$ minus the dual total correlation per letter.

For two blocks the last two terms of (1) combine to $I(X_1;X_2)$. Replacing a source by its conditional laws on both sides of a cut thus costs at most this much expected reward. For any retained tree cut the expected mutual information cannot increase. Indeed if the removed block $Z$ lay on one side of that cut, use

$$
 I(U;V\mid Z)=I(U;V,Z)-I(U;Z)\le I(U;V,Z).
$$

## 3. Computable rates under classical information budgets

On a rooted full binary tree with a leaf per letter charge each edge the mutual information across its cut, including both root edges. Let $D$ be the sum. Let $F(B)$ be the supremum of $J(P)/n$ under $D/n\le B$, and $L_m(B)$ the analogous optimization over the convex hull of points $(D/n,J(P)/n)$ at lengths through $m$. Then

$$
 L_{2^h}(B)\le F(B)\le L_{2^h}(B)+B/h,\qquad
 F(B)\le\log a_1+B/2\qquad (h\ge1). \tag{2}
$$

For the upper estimate in (2), select the cheapest residue class of child depths modulo $h$ and split along those edges. Each remaining component has at most $2^h$ original leaves. At each split keep conditional sources on each side by sampling the other side. Section 2 bounds losses by the initial charges in expectation. Remove empty branches and suppress unary vertices, retaining a distinct old edge for each surviving edge. Weighting by leaf counts and averaging gives a feasible hull point. For the one-letter estimate split successively at the root. The two child edges cost equally at each split, so half the initial total pays for all losses. Products give the lower bound by replication, with cuts between factors costing zero. Approximate real length proportions by rational ones, adding an arbitrarily small fraction of zero-cost one-letter sources if needed for slack. At zero budget only zero-cost points are required.

Both rate functions are nondecreasing and concave by mixing. The common value $\log a_1$ at zero and (2) show they are $1/2$-Lipschitz. For clarity, effective continuity of $J$ on each simplex includes its boundary. If $P$ changes to $Q$ by total variation $\delta$, multiply both indices of an optimal symmetric coupling by factors $\min(1,Q_x/P_x)$ where $P_x>0$. At most $2\delta$ mass is lost. Fill the marginal deficits on the diagonal, giving a feasible coupling within $2\delta$ in total variation. Use $J=2H(P)-H(\pi)$ and repeat in reverse. Entropy on $N$ outcomes changes by at most $h_2(\epsilon)+\epsilon\log N$ at total variation at most $\epsilon\le1/2$, by coupling and conditioning on disagreement. Here $h_2$ is binary entropy. This gives an explicit modulus, also for edge charges.

At rational $P$ the feasible couplings form a rational polytope. Enumerate vertices and take rational grids in their convex hull to approximate the maximum entropy to any prescribed precision. Source grids therefore approximate both coordinates to within $\delta$ at fixed finite length. Compute the finite approximate hull at budget $B+\delta$. The result is between $L_m(B)-\delta$ and $L_m(B+2\delta)+\delta$ by the two-sided approximation, so (2) computes $F(B)$ for rational $B$.

There is also a faster bound if the source at every prefix cut has mutual information at most $L$. For example, a latent variable of at most $s$ states making the halves conditionally independent permits $L=\log s$. Let $F_{\rm path}(L)$ denote this rate supremum and $U_b(L)$ the largest such rate through length $b$. Conditioning preserves the information budget only in expectation. A bound with an unrestricted finite maximum is

$$
 U_b(L)\le F_{\rm path}(L)\le
 \max_{j\le b}\frac{\log a_j}{j}+\frac Lb . \tag{3}
$$

Indeed partition into consecutive blocks of size $b$ and a possible remainder. By the chain rule, dual total correlation is the sum over blocks of $I(X_i;X_{>i}\mid X_{<i})$, each bounded by $I(X_{\le i};X_{>i})$. The last term is zero. Apply (1).

For the special class in which each prefix cut admits such an $s$-state latent variable, the finite maximum in (3) can itself be restricted to this same class, giving a computable constrained rate. Indeed fixing any outside letters preserves a mixture of at most $s$ products across every remaining cut by reweighting. The finite feasible sets are compact semialgebraic by using probability simplices for the mixtures on all cuts. A rational mesh of closed boxes, testing intersection by real quantifier elimination and using the continuity modulus above, suffices for effective optimization. No common latent process is required.

## 4. Scope and obstruction

Uniform computability in problem 275 is equivalent to a computable sufficient average budget in (2) for sources with reward within $2^{-t}$ per letter of $c$, depending only on alphabet size and $t$. Sufficiency follows from (2). Conversely, given computability, search for a finite code at strict tolerance and take the maximum ceiling budget over the finitely many graphs at that size. This direction even allows full-support sources by small perturbations with budget slack. The formulation replaces a combinatorial support restriction by classical mutual information and a marginal optimization. It leaves uniform sufficiency open.

There is a caution about replacing the kernel's zeros with a small positive $z$ and trying to bound the new quadratic form on *every* uniform code law. Give a suffix alphabet two disjoint independent sets of size $s\ge2$ with all edges between them. Use the same graph for a first-letter flag, choosing two different vertices from one independent set. For each flag allow all length-$m$ suffixes in its assigned set. This gives $2s^m$ codewords. The original quadratic form on uniform weights is $1/(2s^m)$, while the perturbed form is at least $z/2$ from opposite flags. Thus even a single separating position can carry exponentially many pairs. This example concerns fixed input laws. It does not rule out reoptimizing the distribution.

## 5. A full-support witness

For two uses of the pentagon, assign weight $w=256$ to $(i,2i\bmod 5)$ for $i=0,\ldots,4$ and weight one to all other words. Put $d=K_2w$ and $Z=w^\top d=348300$, now without normalizing $w$. Then $P_x=w_xd_x/Z$ has full support. Section 1 gives

$$
 J(P)=\log Z-2\sum_x P_x\log d_x>2,
$$

about 2.263 bits per pair, exceeding twice the single-letter optimum. The [accompanying check](Checks.md) uses the Universal Engine to count the four types of ordered confusable pairs, verifies the strict inequality by integer powers, and tests five instances of the obstruction above. This example illustrates how a source containing confusable pairs can still certify a strict gain. The finite calculations do not enter the uniform bounds.
