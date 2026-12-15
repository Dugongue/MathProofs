# Adaptive recovery from polynomial observations with adversarial errors

An unknown world $w$ determines a polynomial $P_w(u)$ in a fixed number of variables over a field $K$, of bounded total degree $a$. A query chooses $u$ and receives one field element $P_w(u)$. An adversary can replace at most $e$ replies by arbitrary elements and mark at most $t$ other replies as erased. We count queries in a deterministic decision tree with unrestricted computation and exact field elements.

**Theorem 1.** Suppose $K$ is infinite. Place the coefficient vectors of all $P_w$ in an affine algebraic set $X$ of dimension $d$ over the algebraic closure of $K$. Then

$$
d+1+2e+t
$$

queries suffice to recover the entire coefficient vector for every world. If the set of possible vectors contains every point of a $d$-dimensional component of $X$ and $K$ is algebraically closed, at least $d+2e+t$ queries are necessary when $d>0$.

For a task allowing a set $A_w$ of answers, the same upper bound holds exactly when each realized coefficient vector has a common acceptable answer across its worlds. Thus the relevant dimension can be that of the observable image, even if the space of worlds has many more parameters. The claim concerns existence of decision trees. It supplies no running-time or numerical stability guarantee.

## Keeping every possible set of truthful replies

Ignore marked erasures by repeating the interrupted query. Index only received field elements. For a set $S$ of earlier positions write

$$
X_S=\{x\in X:P_x(u_i)=y_i\text{ for all }i\in S\},
$$

where $P_x$ has coefficient vector $x$, and $(u_i,y_i)$ are the actual questions and replies. The equations are linear in $x$. Maintain simultaneously for every $S$ of size at most $d$ that $X_S$ is empty or has dimension at most $d-|S|$.

Before the next query choose the following pairs.

* For $|S|<d$, choose two distinct geometric points of each positive-dimensional irreducible component of $X_S$.
* For $|S|=d$, take every pair of distinct points of the finite set $X_S$.

There are finitely many pairs. The product of their polynomial differences $P_x-P_z$ is nonzero, including the empty product. Choose $u$ over $K$ where it is nonzero. This is possible even for coefficients in the algebraic closure, by induction on the variables using the univariate root bound.

For each smaller $S$, every positive-dimensional component is cut properly by the next reply, whatever that reply is. Its dimension drops at least one if it survives. Zero-dimensional components already satisfy the new bound. This proves the invariant by induction. For each $S$ of size $d$, the next observation is injective on $X_S$. Consequently **any $d+1$ positions along the received transcript determine at most one common solution**. Apply the injectivity at the last of those positions.

After $d+1+2e$ replies two vectors with at most $e$ disagreements each would match the same received values on at least $d+1$ positions. They coincide. The true vector qualifies, so decoding by unique consistency works. One can fix choices in advance for every history. Identical polynomials always yield identical truthful transcripts, proving the common-answer criterion in both directions.

**Finite alphabet of probes.** Let $\Delta$ be the sum of degrees of the geometric irreducible components of $X$, including lower-dimensional ones. Put $h=d+2e$ and

$$
B=\Delta\sum_{j=0}^{d-1}\binom hj+\binom{\Delta}2\binom hd.
$$

The proof works with each coordinate of $u$ in any fixed subset of $K$ of size greater than $aB$. In particular it works over finite fields of this size. Indeed a hyperplane section cannot increase the sum of component degrees. Keep components contained in the hyperplane and apply the projective hyperplane degree formula to the closures of the others, discarding components at infinity and multiplicities. Thus each $X_S$ has at most $\Delta$ components, and in dimension zero at most $\Delta$ points. The product above has degree at most $aB$, so the same root argument works on the grid. The field-size condition is sufficient and can be very large.

## Lower bounds that survive adaptivity

**Lemma.** If every noiseless tree of depth $b$ has a transcript shared by two distinct possible signals, then recovery with errors and erasures requires at least $b+1+2e+t$ queries.

**Proof.** Pad a shorter tree to depth $b+2e+t$, ignoring extra replies. Erase the first $t$ queries. The next $b$ form a noiseless tree after that fixed prefix. Choose a common truthful transcript and two signals as in the hypothesis. In the remaining $2e$ steps answer truthfully for the first signal for $e$ steps and for the second signal for $e$ steps. The resulting path is legal for both. $\square$

For the lower bound in Theorem 1, follow one point of the prescribed component for $d-1$ queries. Successive affine hyperplane sections through it leave dimension at least one there, by the principal ideal theorem. Over an algebraically closed field this leaves a second point. Apply the lemma.

## Exact cost of sensing a pure tensor

Let $k\ge 2$, $n_i\ge 2$, and $T$ range over zero and the pure tensors in $\bigotimes_{i=1}^k K^{n_i}$. A probe is a tuple of covectors returning

$$
P_T(u_1,\ldots,u_k)=\langle u_1\otimes\cdots\otimes u_k,T\rangle .
$$

**Theorem 2.** Over any infinite field, the optimal worst-case depth is

$$
2+\sum_i(n_i-1)+2e+t.
$$

This holds also over finite fields satisfying the grid bound with $a=k$, $d=1+\sum_i(n_i-1)$ and $\Delta=(d-1)!/\prod_i(n_i-1)!$.

**Proof.** The coefficients are the entries of $T$. The pure tensor cone is closed, since vanishing of the two-by-two minors of each single-mode flattening is equivalent to purity or zero by factoring one mode at a time. On a chart where one entry is nonzero, that entry and the ratios from changing one index determine the tensor freely. This gives dimension $d$. The degree follows from the degree-$m$ part of the homogeneous coordinate ring. On the factor parameters this consists of all polynomials of multidegree $(m,\ldots,m)$, since every such monomial groups into $m$ tensor coordinates. Its dimension is $\prod_i\binom{m+n_i-1}{n_i-1}$, with leading coefficient $\Delta/(d-1)!$. Theorem 1 gives the upper bound.

For the lower bound, follow $d-1$ zero replies. Write $\ell_{ji}$ for the covector of probe $j$ in mode $i$. Partition the probes into blocks $I_i$ of sizes $n_i-1$. In mode $i$ choose any nonzero vector in the common kernel of the covectors indexed by $I_i$. The product tensor gives those replies.

In fact at least two distinct tensor lines survive. Suppose only one survives. Then for every partition each mode kernel is a line, and that line $L_i$ is independent of the partition, since a pure tensor line uniquely determines its factor lines. Every probe can be assigned to any chosen mode. Hence every $\ell_{ji}$ annihilates $L_i$. Fix a vector on $L_1$ and vary the second factor freely, keeping all other factors nonzero and fixed. This produces multiple surviving lines, a contradiction.

The next probe cannot distinguish all these signals. If it vanishes on one line, that line collides with zero. Otherwise scale two representatives to give reply $1$. Thus depth $d$ fails even noiselessly. The lemma proves the claim. $\square$

**Matrix comparison.** For $m\times n$ matrices with $m,n\ge2$ over an algebraically closed field the adaptive answer is $m+n+2e+t$. Fixed rank-one probes require exactly $2(m+n-2)+2e+t$. Indeed the differences are exactly the rank-at-most-two cone, of dimension $D=2(m+n-2)$. On a chart with invertible two-by-two pivot, its two rows and columns determine all remaining entries by the Schur complement. Lower ranks have smaller dimension. Fewer than $D$ linear tests have a nonzero common kernel point on this cone by the dimension bound at the origin. For the converse choose $D+2e+t$ fixed probes so every $D$ kill only zero on that cone. Inductively avoid vanishing on any positive-dimensional component left by any subset of fewer than $D$ earlier tests, using one nonzero representative per component and the polynomial product argument. The intersections are cones, so dimension zero leaves only zero. Two signals then disagree on at least $2e+t+1$ positions, exactly the distance needed. Conversely at most $2e+t$ differences can be hidden by erasing up to $t$ and splitting the rest between the two error budgets.

## Two other exact prices

**Real phase retrieval.** For $x\in\mathbb R^n$ up to global sign, $n\ge2$, query $(u^\top x)^2$. The optimal depth is $n+1+2e+t$. The coefficient vector encodes $xx^\top$, whose cone over the complex numbers has dimension $n$ by normalizing one nonzero coordinate of the factor and retaining the overall scale. For the lower bound take $n-2$ zero replies and restrict to a surviving two-plane. If the next form vanishes there, the last form has a nonzero kernel there. Otherwise set the next form to $1$ on an affine line. No two points of the line are antipodal. On it the last squared form is constant or takes the same value at two distinct points by reflection about its root. Apply the lemma.

**Sparse interpolation.** Over any infinite field recover a polynomial supported on at most $s$ of $N$ prescribed distinct monomials, $1\le s<N$, from point evaluations. The exact depth is $s+1+2e+t$. The upper bound uses the union of coordinate $s$-planes. The lower bound holds even for unrestricted linear probes. Start with two distinct affine $s$-planes in that union. On a pair of distinct affine $r$-planes, if the next form is constant on one, give that reply. The retained plane cannot be resolved in $r-1$ further probes. Otherwise the form maps both planes onto the field. Some common value gives distinct affine $(r-1)$-planes as fibers, since equality at every value would make the original planes equal. Continue until two distinct points survive and apply the lemma.

## Context

For the geometry of linear sampling see Breiding, Gesmundo, Michałek and Vannieuwenhoven, [Algebraic compressed sensing](https://arxiv.org/abs/2108.13208), and Gesmundo, Grosdos and Uschmajew, [Identifiability through special linear measurements](https://arxiv.org/abs/2505.24328). Here choices depend on earlier received replies. The simultaneous control of their subsets makes the guarantee uniform over both inputs and corruption patterns. All proofs above are mathematical arguments without formal verification.
