# Two independent observations of a hidden vertex

A rank bound for **one** observation has little force. We use the joint law of two observations with the same hidden vertex. The graph algorithm below computes neither a matrix factorization nor a sampler for the law. It compares finite row distances.

## 1. A robust inequality for relations

For a probability matrix $P$ write $r_\epsilon(P)$ for the least positive semidefinite rank over the complex numbers of a probability matrix $Q$ at total variation distance at most $\epsilon$ from $P$. A factorization of size $k$ has $Q(x,y)=\operatorname{tr}(M_x N_y)$ for positive semidefinite $k$ by $k$ matrices. See [Jain, Shi, Wei and Zhang](https://arxiv.org/abs/1203.1153), [approximate correlation complexity](https://arxiv.org/abs/1405.6015) and the lower bounds of [Lee, Wei and de Wolf](https://arxiv.org/abs/1407.4308).

**Lemma 1.** Let $E$ be a relation between the two output sets, with section $E_x$ at $x$. Let $\nu$ be a subprobability measure dominated by the second marginal $P_Y$, of mass at least $1-\delta$. Then
$$
 r_\epsilon(P)\ \max_x\nu(E_x)\ \ge\ P(E)-2\epsilon-\delta .
$$

**Proof.** Compress to the support of $\sum_x M_x$, and by congruences with inverse square root and square root on the two sides normalize $\sum_x M_x=I$. This preserves all traces of products. Thus $Q(x,y)\le\operatorname{tr}(M_x) Q_Y(y)$. Scale each column down, if necessary, until its mass is at most $\nu(y)$. The mass removed is at most $\epsilon+\delta$ by total variation on the marginal and the deficit of $\nu$. The remaining mass on $E$ is at least $P(E)-2\epsilon-\delta$, and at most $\sum_x\operatorname{tr}(M_x)\nu(E_x)$. The sum of the traces is at most the original factor size. $\square$

This inequality allows overlapping sections and discards errors on a rare part of a marginal. A probability matrix obtained by measuring a pure bipartite state of Schmidt rank $k$ locally has such a factorization of size at most $k$. Indeed in Schmidt bases, with $D$ the diagonal of Schmidt coefficients and $U_x,V_y$ the compressed positive measurement operators, the probabilities are $\operatorname{tr}(D U_x D V_y^{\mathsf T})$. Shared classical randomness outside the state is not part of this rank bound.

## 2. Graph observations and two distance scales

Fix a partition $\mathcal D$ of the columns of an adjacency matrix $A$ into nonempty sets with fixed invariant names. One set of all vertices suffices. For rows define
$$
 d(u,v)=\max_{D\in\mathcal D}|(N(u)\mathbin{\triangle}N(v))\cap D|.
$$
It is a pseudometric. For a graph with $n\ge1$ vertices fix an integer $r\ge1$. In each $D$ sample independently with replacement
$$
 l_D=\left\lceil |D|\log(100n)/r\right\rceil
$$
uniform columns, using the natural logarithm. An observation reports the ordered column indices and the corresponding bits of a hidden row. Conditional on the same uniform hidden vertex in a nonempty set $C$, draw two independent observations. Write $P_C$ for their joint law. Set
$$
 B_C(s)=\max_{u\in C}|\{v\in C:d(u,v)\le s\}|.
$$

**Theorem 2.** For $0\le\epsilon<0.485$,
$$
 r_\epsilon(P_C)\ \ge\ (0.97-2\epsilon)\frac{|C|}{B_C(3r)}.
$$
In the other direction, if $C$ has a cover by $k$ balls of radius $s$ centered in $C$, then
$$
 r_\eta(P_C)\le k,\qquad
 \eta=\min\left(1,2s\sum_{D\in\mathcal D}l_D/|D|\right).
$$
For just one column set the upper estimate uses $2s\lceil n\log(100n)/r\rceil/n$ before truncation.

**Proof.** Decode a record to any consistent row in $C$, breaking ties by a fixed order used only in the proof. For a true row $u$ and any row $v$ at distance greater than $r$, some $D$ detects their disagreement with probability greater than $r/|D|$ in one draw. The chance of missing all disagreements there is at most $1/(100n)$. A union bound gives decoding distance at most $r$ with probability at least $0.99$, uniformly in $u$.

Use as $E$ the event that the two decoded rows have distance at most $2r$. It has probability at least $0.98$. Let $\nu$ be the second-output marginal restricted to successful second decoding in the joint experiment with the hidden vertex. It has mass at least $0.99$. For a fixed first output, success of the second decoding and membership in $E$ place the true row within $3r$ of the first decoded row. Thus $\nu(E_x)\le B_C(3r)/|C|$. Lemma 1 proves the first inequality.

For the second, replace each hidden vertex by a covering center within $s$. Couple the two experiments by using the same sampled indices. The probability that any reported bit differs is at most the displayed union bound. The center experiment is a mixture of at most $k$ product distributions, hence has a diagonal positive semidefinite factorization of size at most $k$. $\square$

## 3. A deterministic alternative on every graph

Start with the fixed names of $\mathcal D$. Refine vertex colors by recording counts to each current color at each distance $d$, keeping the old color. Equal count data receive equal new colors in a common lexicographic ordering. Use simultaneous naming across two inputs when comparing them. This stabilizes in polynomial time, and within every final color $C$ all closed balls of any fixed radius in $C$ have the same size. Their centers have identical distance histograms to $C$.

Let $0\le\epsilon<0.485$ be fixed, $c=0.97-2\epsilon$, and let $R\ge1$. Use $k=\lfloor R/c\rfloor$. For each final color $C$ form the graph on $C$ joining distinct rows of distance at most $6r$.

**Theorem 3.** The following procedure works for every finite simple graph. Either it exhibits a color $C$ with $r_\epsilon(P_C)>R$, or it supplies the following invariant structure.

* In each fixed color there are at most $k$ parts, with the parts allowed to permute within their color.
* Rows within a part have distance at most $12rk$.
* Complete graph comparison on graphs passing the test is deterministic polynomial time if $R,r$ are bounded constants. With the preprint inputs of [Spectra](Spectra.md) the same holds for
$$
 R=O\left(\frac{\log(n+2)}{\log\log(n+3)}\right),
 \qquad r\le 2^{O(\sqrt{\log(n+2)})}.
$$

In particular the rank bound on every color suffices. A graph can pass the comparison test even when some rank is larger. The first conclusion is a certificate about the specified observation law, with no implication of computational hardness.

**Proof.** Test whether $|C|/B_C(3r)>R/c$ for any color. In that case Theorem 2 proves the rank assertion. Rational fixed thresholds suffice for the test. Otherwise take as parts the connected components at threshold $6r$. Closed $3r$-balls about different components' representatives are disjoint and each has size $B_C(3r)$. Hence there are at most $k$ components. On a shortest path take every second vertex, starting with the first. Their closed $3r$-balls are pairwise disjoint, since an intersection would give a shortcut edge. A path of length $l$ therefore has $\lfloor l/2\rfloor+1\le k$, bounding the row distance between endpoints by $12rk$.

Match the fixed colors and part counts and start with the product of all symmetric groups on parts within colors. In the second regime each coordinate has order at most $k!=n^{O(1)}$ (with the usual harmless adjustment for small $n$). Its composition factors embed in $S_{\max(5,k)}$. In the constant regime the coordinate orders are bounded. [Cosets, Theorem 1](Cosets.md) applies to every subgroup of the product by the coordinate kernel series. Start equitable refinement at the parts with movable names as in [Spectra, Section 2](Spectra.md).

Every final cell $D'$ is contained in an original column set $D$. For a final row cell $C'$ and $x\in C'$, the average over $z\in C'$ of the number of differences on $D'$ is at most $12rk$. By the calculation in [Spectra, Section 3](Spectra.md), the number of exceptions per row in this block after majority toggling is at most the same bound. Apply [Components](Components.md) with $b=\lceil12rk\rceil$. This proves the time bounds and completeness. No sampling or rank computation enters the comparison procedure. $\square$

The distinction between per-block and total disagreement matters. Increasing the number of original fixed colors incurs no multiplicative loss in the valence bound. One can intersect the initial parts with independent geometric codes from Spectra by adjoining their coordinate groups to the product. The same argument then uses [Cosets, Corollary 3](Cosets.md) in the second regime.
