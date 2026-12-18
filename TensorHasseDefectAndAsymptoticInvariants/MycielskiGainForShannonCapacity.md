# The Mycielski gain for Shannon capacity beyond finitely attained graphs

## Headline

**Theorem 1.** Let $F$ be a disjoint union $P_1\sqcup\dots\sqcup P_m$ and $k\ge1$. Put $\pi_j=\alpha(P_j^{\boxtimes k})^{1/k}$. Then the Shannon capacity of the Mycielski-type graph $K(F)=\overline{M(\overline F)}$ satisfies $\Theta(K(F))^N\ge(\pi_1+\dots+\pi_m)^N+1$ for an explicit $N$.

So if each part attains its capacity at some finite power and capacity is additive over the parts, then $\Theta(K(F))>\Theta(F)$, even though $\Theta(F)$ itself need not be attained at any finite power. In the distinguishability language of Csonka and Simonyi this reads $C_{\rm OR}(M(G))>C_{\rm OR}(G)$. It covers every graph $G$ that is a complete join of graphs attaining their OR-capacity at finite length, provided the capacity is additive over the join. This extends the Csonka–Simonyi theorem (arXiv 2312.09224, Theorem 1), which needs $C_{\rm OR}(G)$ itself to be attained.

It settles Lavi–Sason (*Advances in the Shannon capacity of graphs*, AIMS Math. 11 (2026), §8, item 2) for every family they propose there. Every graph of their Theorem 5.6, Corollary 5.7 and Examples 5.8–5.9, including $C_5+K_1$ and unions of Paley graphs, has capacity not attained at any finite power and still has a strictly larger Mycielskian capacity. So none of their candidates is a counterexample.

The general question, Csonka–Simonyi open problem 4 for $r=2$, stays open. The new device is an odd-cycle priority rule that chooses which coordinate block to lift.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For every decomposition $F=P_1\sqcup\dots\sqcup P_m$ and every $k$: $\Theta(K(F))^N\ge(\sum_j\alpha(P_j^k)^{1/k})^N+1$, with $N\le 7^{\lceil\log_2 m\rceil}(ks+1)$ and $s=\max_j\alpha(P_j^k)$ | PROVED |
| 2 | If each $\Theta(P_j)$ is attained at a finite power and $\Theta(F)=\sum_j\Theta(P_j)$, then $\Theta(K(F))>\Theta(F)$. Equivalently $C_{\rm OR}(M(G))>C_{\rm OR}(G)$ for every complete join $G=G_1\vee\dots\vee G_m$ of finitely attained graphs with additive OR-capacity | PROVED |
| 3 | Every graph in Lavi–Sason Theorem 5.6 / Corollary 5.7 / Examples 5.8–5.9 has the Mycielski gain. For instance $\Theta(K(C_5+K_1))^{63}\ge(1+\sqrt5)^{63}+1$ | PROVED |
| 4 | Spectral form: at every point $f$ of Zuiddam's asymptotic spectrum of graphs, $f(K(F))^N\ge f(X)+1$ for a graph $X$ with $f(X)\ge(\sum_j\pi_j)^N$. Hence $f(K(F))>f(F)$ whenever $f(F)=\sum_j\pi_j$ | PROVED |
| 5 | Convention remark: in the confusability convention $\Theta(M(H))\ge\Theta(H)+1$ holds trivially. The question has content only for $K(H)=\overline{M(\overline H)}$ | PROVED |
| 6 | Arbitrary $H$ (e.g. the 20-vertex graph $U+V$ of capacity $13/2$, $\overline{C_7}$, the symplectic polynomial family) | OPEN |

### Conventions

Graphs are finite and simple. We use the confusability convention: adjacent means confusable and codes are independent sets in strong powers. $\alpha$ is the independence number, $\boxtimes$ the strong product, and $G^N$ the $N$-th strong power. $\Theta(G)=\lim_N\alpha(G^N)^{1/N}$.

For letters write $x\perp y$ if $x\ne y$ and $x\not\sim y$ (distinguishable), and $x\simeq y$ otherwise. A **cohomomorphism** $A\le B$ is a map $\varphi:V(A)\to V(B)$ with $x\perp_A y\Rightarrow\varphi(x)\perp_B\varphi(y)$. Then:

- $A\le B$ implies $A^N\le B^N$ and $\Theta(A)\le\Theta(B)$.
- $\Theta(A\sqcup B)\ge\Theta(A)+\Theta(B)$ (Shannon).
- $\Theta(\overline{K_s}\boxtimes A)=s\,\Theta(A)$.

Csonka–Simonyi and Lavi–Sason §8 item 2 use the distinguishability convention, with $C_{\rm OR}(G)=\Theta(\overline G)$. Their Mycielskian $M(G)$ has vertices $V\cup V'\cup\{w\}$. It has the edges of $G$ on $V$, edges $u'v$ for $uv\in E(G)$, and $w$ adjacent to all of $V'$.

**Definition.** For a graph $H$ put $K(H)=\overline{M(\overline H)}$, so that $C_{\rm OR}(M(G))=\Theta(K(\overline G))$. Computing the complement gives the following description.

- $V(K(H))=V\cup V'\cup\{w\}$, and $K(H)[V]=H$.
- $u'\sim v$ ($v\in V$) iff $v\in N_H[u]$ (closed neighbourhood).
- $V'$ is a clique.
- $w\sim v$ for all $v\in V$, and $w\not\sim u'$ for all $u'\in V'$.

Distinguishability of letters in $K(H)$:

| pair | distinguishable iff |
|---|---|
| $u,v\in V$ | $u\perp_H v$ |
| $u'\in V'$, $v\in V$ | $u\perp_H v$ |
| $u',v'\in V'$ | never |
| $w$, $u'$ | always |
| $w$, $v\in V$ | never |

**Lifted words.** For $x\in V^N$ and $P\subseteq[N]$ let $x^P$ be $x$ with the letters at positions in $P$ replaced by their primed copies. The table gives

$$
x^P\perp y^Q \ \text{ in } K(H)^N\iff \exists\, i\notin P\cap Q:\ x_i\perp_H y_i, \qquad\qquad w^N\perp x^P\iff P\ne\emptyset. \tag{L}
$$

### Item 5 (convention remark)

In $M(H)$ the vertex $w$ has no neighbour in $V$, so $H\sqcup K_1$ is an induced subgraph and $\Theta(M(H))\ge\Theta(H)+1$. Hence "the capacity of the Mycielskian is strictly larger" is trivial in the confusability convention. The Csonka–Simonyi theorem and Lavi–Sason's question concern $C_{\rm OR}(M(G))=\Theta(K(\overline G))$. $\square$

### Item 1 (main theorem)

**Theorem 1.** Let $F=P_1\sqcup\dots\sqcup P_m$, where the $P_j$ are vertex-disjoint graphs with no edges between different $P_j$. Fix $k\ge1$ and put $s_j=\alpha(P_j^k)$, $\pi_j=s_j^{1/k}$ and $\beta=\max_j s_j$. Fix a binary tree $\mathcal T$ with leaves $[m]$, in which every internal node has two children. Define $\Lambda(\text{leaf})=k\beta$ and $\Lambda(\nu)=3(2\max(\Lambda(\nu_0),\Lambda(\nu_1))+1)$, and let $N=\Lambda(\text{root})$. Then

$$
\Theta(K(F))^N\ \ge\ \Big(\sum_{j=1}^m\pi_j\Big)^N+1 .
$$

For a balanced tree, $N\le 7^{\lceil\log_2m\rceil}(k\beta+1)$. For $m=1$ we get $N=k\beta$, which is the Csonka–Simonyi length.

**Proof.** Fix for each $j$ an independent set $C_j\subseteq V(P_j)^k$ of size $s_j$, and label its words $0,\dots,s_j-1$ by a map $\mathrm{idx}$.

For $x\in V(F)^N$ let $\sigma(x)\in[m]^N$ be its **type sequence**: $\sigma(x)_i=j$ iff $x_i\in V(P_j)$. Two words with different type sequences are distinguishable, at any position where the types differ.

*Step 1: a decision rule.* We assign to every $\sigma\in[m]^N$ a leaf type $T(\sigma)$ and $\beta$ disjoint blocks $b_0(\sigma),\dots,b_{\beta-1}(\sigma)\subseteq[N]$. Each block has $k$ positions, all of type $T(\sigma)$. The rule is the recursive procedure $\mathrm{Choose}(I,\nu)$. Here $I$ is an ordered list of positions whose types all lie in the leaf set of the subtree at node $\nu$, and $|I|\ge\Lambda(\nu)$. It starts with $\mathrm{Choose}([N],\text{root})$.

- **Leaf $\nu=T$.** Cut the first $k\beta$ entries of $I$ into $\beta$ consecutive blocks of $k$ and return $(T;b_0,\dots,b_{\beta-1})$.
- **Internal $\nu$ with children $\nu_0,\nu_1$.** Put $M=\max(\Lambda(\nu_0),\Lambda(\nu_1))$ and $L=2M+1$. Cut the first $3L$ entries of $I$ into consecutive segments $I_1,I_2,I_3$ of length $L$. Each position of $I$ belongs to exactly one child subtree. Let $c_a\in\{0,1\}$ be the child holding the strict majority of $I_a$, which is well defined since $L$ is odd. Check the segments in the order $a=2,3,1$, with predecessor $\mathrm{pred}(2)=1$, $\mathrm{pred}(3)=2$, $\mathrm{pred}(1)=3$. At the first $a$ such that $I_a$ contains at least $M$ positions of child $c=c_{\mathrm{pred}(a)}$, stop. Then recurse on $\mathrm{Choose}(I'_a,\nu_c)$, where $I'_a$ is the list of the first $M$ such positions.

*The procedure always stops.* Suppose no segment stops. Then each $I_a$ has fewer than $M$ positions of child $c_{\mathrm{pred}(a)}$, hence more than $L-M>L/2$ of the other child, so $c_a\ne c_{\mathrm{pred}(a)}$ for $a=1,2,3$. This is a proper 2-colouring of a 3-cycle, which is impossible. Sizes are consistent because $M\ge\Lambda(\nu_c)$.

*Step 2: the key invariance.*

> (★) Let $\sigma\ne\sigma'$ differ exactly on a nonempty set $S$. Then there are no blocks $P$ of $\sigma$ and $Q$ of $\sigma'$ with $S\subseteq P\cap Q$.

*Proof of (★).* Suppose such $P$ and $Q$ exist, and let $T=T(\sigma)$ and $T'=T(\sigma')$. On $S$, $\sigma$ has type $T$ (since $S\subseteq P$) and $\sigma'$ has type $T'$ (since $S\subseteq Q$). Since $\sigma$ and $\sigma'$ differ on $S$, we get $T\ne T'$. Let $\nu$ be the lowest common ancestor of $T$ and $T'$ in $\mathcal T$.

*Above $\nu$.* At every node $\mu$ strictly above $\nu$, the types $T$ and $T'$ lie in the same child of $\mu$. So the classification of every position of $\mu$'s list into children of $\mu$ is the same under $\sigma$ and $\sigma'$: outside $S$ they agree, and on $S$ the types $T$ and $T'$ fall in the same child. Hence majorities, stopping decisions and filtered lists coincide. Both runs reach $\nu$ with the same list $I$, since each run's path leads to its leaf, $T$ or $T'$, both below $\nu$.

*At $\nu$.* Say $\sigma$ stops at segment $a$ with child $c\ni T$, and $\sigma'$ stops at segment $a'$ with child $c'\ni T'$, where $c\ne c'$. Then $P\subseteq I_a$ and $Q\subseteq I_{a'}$. Since $\emptyset\ne S\subseteq P\cap Q$, we get $a=a'$ and $S\subseteq I_a$. The majorities $c_b$ for $b\ne a$ agree, because the segments other than $I_a$ are unchanged.

- If $a\in\{2,3\}$: the earlier checks involve only segments $I_1,\dots,I_{a-1}$ and their majorities, which are unchanged, so both runs reach $a$. The child chosen there is $c_{a-1}$ in both runs, so $c=c'$, a contradiction.
- If $a=1$: both runs stop at segment 1 with child $c_3$, which is unchanged, so $c=c'$, a contradiction. $\square$

*Step 3: the code.* For $\sigma\in[m]^N$ with $T=T(\sigma)$, let $X_\sigma$ be the set of words $x$ with $\sigma(x)=\sigma$ and $x|_{b_l(\sigma)}\in C_T$ for every block $l$. Letters at the other positions are arbitrary vertices of $P_{\sigma_i}$. As an induced subgraph of $F^N$,

$$
X_\sigma\cong\overline{K_{s_T}}^{\boxtimes\beta}\boxtimes\boxtimes_{i\notin\cup_l b_l}P_{\sigma_i},
\qquad\text{so}\qquad
\Theta(X_\sigma)\ge s_T^{\beta}\prod_{i\notin\cup b_l}\Theta(P_{\sigma_i})\ge\prod_{i=1}^N\pi_{\sigma_i}.
$$

The last step uses $\Theta(P_j)\ge\pi_j$ and $s_T^\beta=\pi_T^{k\beta}$. Different $\sigma$ give fully distinguishable sets, so $X=\bigcup_\sigma X_\sigma$ induces $\bigsqcup_\sigma X_\sigma$. Superadditivity of $\Theta$ then gives

$$
\Theta(X\sqcup K_1)\ge\sum_{\sigma\in[m]^N}\prod_i\pi_{\sigma_i}+1=\Big(\sum_j\pi_j\Big)^N+1 .
$$

*Step 4: the cohomomorphism $X\sqcup\{z\}\to K(F)^N$.* For $x\in X_\sigma$ put

$$
J(x)=\sum_{l=0}^{\beta-1}\mathrm{idx}(x|_{b_l(\sigma)})\bmod\beta,\qquad \Phi(x)=x^{\,b_{J(x)}(\sigma)},\qquad\Phi(z)=w^N .
$$

By (L), $\Phi(z)\perp\Phi(x)$ for all $x$. Now let $x\perp y$ in $X$, and suppose $\Phi(x)\not\perp\Phi(y)$. By (L), every position $i$ with $x_i\perp_F y_i$ lies in $P\cap Q$, where $P=b_{J(x)}(\sigma(x))$ and $Q=b_{J(y)}(\sigma(y))$.

- **If $\sigma(x)\ne\sigma(y)$:** let $S$ be the set where the types differ. Positions of different types are distinguishable, so $\emptyset\ne S\subseteq P\cap Q$. Positions outside $S$ have equal types, so $\sigma(x)$ and $\sigma(y)$ differ exactly on $S$. This contradicts (★).
- **If $\sigma(x)=\sigma(y)=\sigma$:** the blocks are the same, and $P\cap Q\ne\emptyset$ forces $J(x)=J(y)=:j$.
  - If $x|_{b_l}\ne y|_{b_l}$ for some $l\ne j$, the two distinct codewords of $C_T$ are distinguishable at a position of $b_l\not\subseteq P\cap Q$. This is a contradiction.
  - Otherwise the sums give $\mathrm{idx}(x|_{b_j})\equiv\mathrm{idx}(y|_{b_j})\pmod\beta$. Both indices lie in $[0,s_T)\subseteq[0,\beta)$, so they are equal and $x|_{b_j}=y|_{b_j}$. Then $x$ and $y$ agree on $P\cap Q$, so they have no distinguishable position, contradicting $x\perp y$.

*Conclusion.* So $X\sqcup K_1\le K(F)^N$, and $\Theta(K(F))^N=\Theta(K(F)^N)\ge\Theta(X\sqcup K_1)\ge(\sum_j\pi_j)^N+1$. $\square$

**Why the odd cycle is needed.** A single-region rule cannot work, even for two types. Suppose the lifted type were a function $g$ of the type counts in the lifting region, with the chosen type required to be abundant. Rule (★) for single switches forces: if $g=A$ at count $c_A$ then $g=A$ at $c_A-1,\dots,c_A-k$. Iterating down to $c_A=0$ gives $g=A$ there, where $A$ is absent. The predecessor segment on an odd cycle breaks this, and the binary tree reduces many types to the two-type case. At every level, a switch between two types changes no count at the levels above their common ancestor.

### Item 2 (Mycielski gain for additive unions of attained graphs)

**Corollary 2.** Suppose $F=P_1\sqcup\dots\sqcup P_m$, each $\Theta(P_j)$ is attained at a finite power ($\alpha(P_j^{k_j})=\Theta(P_j)^{k_j}$), and $\Theta(F)=\sum_j\Theta(P_j)$. Then

$$
\Theta(K(F))\ge\big(\Theta(F)^N+1\big)^{1/N}>\Theta(F).
$$

Equivalently, let $G=G_1\vee\dots\vee G_m$ be a complete join, each $C_{\rm OR}(G_j)$ attained at finite length, and $C_{\rm OR}(G)=\sum_jC_{\rm OR}(G_j)$. Then $C_{\rm OR}(M(G))>C_{\rm OR}(G)$.

*Proof.* Take $k=\mathrm{lcm}(k_j)$. Then $\alpha(P_j^k)\ge\alpha(P_j^{k_j})^{k/k_j}=\Theta(P_j)^k$, so $\pi_j=\Theta(P_j)$. Apply Theorem 1. $\square$

This strictly contains the Csonka–Simonyi theorem, which is the case $m=1$. Capacities $\Theta(F)$ of the corollary are typically not attained at any finite power, e.g. $C_5+K_1$ (Lavi–Sason, Example 5.8).

### Item 3 (the Lavi–Sason families)

Let $G=p(G_1,\dots,G_r)$ as in Lavi–Sason Theorem 5.6. Here $p$ has nonnegative integer coefficients, and each $G_\ell$ is Kneser, self-complementary vertex-transitive, or self-complementary strongly regular. Their Corollary 3.3 gives $\Theta(G)=p(\Theta(G_1),\dots,\Theta(G_r))$.

**Each $G_\ell$ attains its capacity at power at most 2.**
- Kneser graphs at power 1, by Lovász.
- A self-complementary graph on $n$ vertices with an isomorphism $\varphi:G_\ell\to\overline{G_\ell}$ has the independent set $\{(v,\varphi(v))\}$ of size $n=\Theta(G_\ell)^2$ in $G_\ell^2$. Indeed, if $v\sim w$ then $\varphi(v)\not\sim\varphi(w)$.

**Each copy of a monomial attains it too.** Let $Q=\prod_\ell G_\ell^{e_\ell}$ be one copy of a monomial. Then $Q^{2}=\prod(G_\ell^2)^{e_\ell}$ contains an independent set of size $\prod\Theta(G_\ell)^{2e_\ell}$.

Take the parts $P_j$ to be the copies of the monomials. Then $\sum_j\pi_j=p(\Theta(G_\ell))=\Theta(G)$, and Theorem 1 with $k=2$ gives $\Theta(K(G))>\Theta(G)$. $\square$

For example, take $C_5+K_1$ with parts $C_5$ ($k=2$, $s=5$) and $K_1$, so $\beta=5$, $\Lambda(\text{leaf})=10$ and $N=63$. Then $\Theta(K(C_5+K_1))\ge((1+\sqrt5)^{63}+1)^{1/63}$. The same holds for $P(q_1)+\dots+P(q_\ell)$ (Example 5.9), and for all of Corollary 5.7.

### Item 4 (spectral form)

Zuiddam (arXiv 1807.00169) proved that $\Theta(G)=\min_{f\in\Delta}f(G)$. Here $\Delta$ is the set of maps $f$ on graphs that are additive on $\sqcup$, multiplicative on $\boxtimes$, monotone under cohomomorphism, and normalised by $f(K_1)=1$. This is the graph version of the textbook's Definition 5.1 and Cited result 5.4 (Strassen duality), *Arithmetic Tensor Geometry Done Right*, Chapter 5.

Every step of the proof of Theorem 1 is a cohomomorphism, a disjoint union or a strong product. So for every $f\in\Delta$,

$$
f(K(F))^N\ge\sum_\sigma s_{T(\sigma)}^\beta\prod_{i\notin\cup b_l}f(P_{\sigma_i})+1\ge\Big(\sum_j\pi_j\Big)^N+1 ,
$$

using $f(P_j)\ge f(\overline{K_{s_j}})^{1/k}=\pi_j$. Hence $f(K(F))>f(F)$ at every spectral point with $f(F)=\sum_j\pi_j$.

Duality also gives a reduction of the open problem. $\Theta(K(H))>\Theta(H)$ holds iff every $f\in\Delta$ with $f(H)=\Theta(H)$ satisfies $f(K(H))>f(H)$. Indeed $\Theta(K(H))=f_0(K(H))$ for some $f_0$, and if $f_0(H)>\Theta(H)$ there is nothing to prove. $\square$

## What is new relative to the sources

1. Theorem 1: the odd-cycle priority lifting rule, (★) and the tree recursion are new. Csonka–Simonyi Lemma 2 is the one-part case, with $N=s$ for $K_s$.
2. Corollary 2: it extends Csonka–Simonyi Theorem 1 from attained capacities to additive unions of attained graphs, whose capacities need not be attained.
3. Corollary 3: it answers Lavi–Sason §8 item 2 for every family they propose, so those candidates are not counterexamples.
4. Item 4: a spectral strengthening at all points of Zuiddam's asymptotic spectrum, and the reduction of the general question to minimizing spectral points.
5. Item 5: a clarification of conventions. Read in the confusability convention, Lavi–Sason's phrasing of item 2 is trivially true.

**What the sources supplied.**
- From the repository notes CapacityArithmetic and ShannonTensorBudgets: the 13/2 example and the symplectic polynomial family.
- From ForwardRuleRigidityAndCapacityEntropy: the capacity–entropy dictionary.
- From the textbook: the strict spectral comparison principle, Chapter 5, Cited result 5.4, used in its graph form.

None of these already contained a Mycielski statement.

**What the method does not reach.** The 13/2 graph $U+V$ and the symplectic family $P(G,H)$ have capacity carried by mixed or unbalanced components that are lossy relative to the capacity. So Theorem 1 does not reach them; see Open question 1.

## Enumeration-only data

All runs used C++ (`g++ -O2 -std=c++17`), each under two minutes unless marked. The programs `myc.cpp`, `jcol.cpp`, `pat.cpp`, `kn.cpp` and `kn2.cpp` are kept in the subfolder `prog` beside this report.

1. **No gain at length 2.**
   - $\alpha(K(\overline{K_3})^2)=9=\alpha(\overline{K_3}^2)$, and $\alpha(K(\overline{K_2})^3)=10$ (note $K(\overline{K_2})=C_5$).
   - $\alpha(K(C_5+K_1))=3$ and $\alpha(K(C_5+K_1)^2)=10=\alpha((C_5+K_1)^2)$.
   - So the gain in Theorem 1 genuinely needs longer words.
2. **Single-lift maps fail for $C_5$.**
   - There is no map $J:V(H)^n\to[n]$ making the single-lift map $x\mapsto x^{\{J(x)\}}$ a cohomomorphism, for $H=C_5$ with $n=2$, nor for $H=\overline{K_3}$ with $n=2$ (exhaustive). It exists for $\overline{K_3}$ with $n=3$, which is the Csonka–Simonyi case.
   - Allowing every content-preserving pattern map (each letter kept, primed or replaced by $w$, with at least one prime), there is still none for $H=C_5$ with $n=3$. This search was exhaustive.
   - For $n=4$ the search did not finish in 600 s.
   - So a one-part lifting argument is not available for $C_5$ at small lengths. Theorem 1 avoids this by lifting only edgeless-coded blocks.
3. **Complement of the Petersen graph.** Let $U=\overline{K(5,2)}=L(K_5)$.
   - $\alpha(U^2)=5$.
   - $\alpha(U^3)=12$. A verified certificate in $U^3$ (letters are 2-subsets of $[5]$; distinct words are disjoint in some coordinate):
     - {12}{12}{12}, {45}{25}{25}, {25}{34}{35}, {13}{45}{25},
     - {14}{24}{34}, {14}{13}{45}, {23}{12}{35}, {35}{24}{14},
     - {35}{13}{24}, {13}{35}{13}, {45}{15}{13}, {24}{34}{12}.
   - The matching upper bound is elementary. The words with first letter containing a fixed point form a code in $U^{m-1}$, and each word is counted twice. So $\alpha(U^m)\le\lfloor\tfrac52\alpha(U^{m-1})\rfloor$, giving $2,5,12,30,\dots$.
   - This gives $\alpha(U^3)=12$. It is enumeration data only; the capacity of this graph is the value 5/2 used in the repository note ShannonTensorBudgets.

## Open questions

1. **(Csonka–Simonyi problem 4, $r=2$; Lavi–Sason §8 item 2 in general.)** Is $\Theta(K(H))>\Theta(H)$ for every graph $H$? By Item 4 it suffices to treat spectral points minimizing $H$. The first cases outside Theorem 1:
   - $H=U+V$ (capacity $13/2$, with $\Theta(U)$ unknown);
   - $H=\overline{C_7}$;
   - $H=P(G,H_0)$ for the 63-vertex symplectic pair $(G,H_0)$ with an interior minimum.
2. Is there, for every $H$, a length $n$ and a cohomomorphism $H^n\sqcup K_1\le K(H)^n$? This holds for edgeless $H$. Data item 2 shows it fails for $C_5$ at $n\le3$ with content-preserving maps.
3. Is $\Theta(\overline{K(n,k)})=n/k$ for all $n\ge2k$? A positive answer would make every rational $\ge2$ an explicit Shannon capacity. That would remove the denominator-dependent thresholds in the repository note CapacityArithmetic. Data item 3 is consistent with $\Theta(U)=5/2$: the values $2,5,12$ meet the slicing bound.
4. Does $\vartheta(K(H))$ or a fractional Haemers bound of $K(H)$ depend only on the same invariant of $H$? This is Csonka–Simonyi problem 5 ($\mathcal{AS}\subseteq\mathcal C_{\rm Myc}$?). Theorem 1 gives only the lower bound in Item 4.
