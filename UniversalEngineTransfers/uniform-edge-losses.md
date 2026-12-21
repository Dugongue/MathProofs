# Uniform realization of simultaneous edge losses in the graph spectrum

We characterize the continuous response tables that can be uniformly approximated by deleting a fixed number of disjoint edges. All the edits can remain invisible to every auxiliary of any prescribed bounded order, at every block length. The proof gives a direct construction for exact strict inequalities as well.

**Scope.** The full-spectrum conclusion here assumes the graph-join identity cited below. The finite comparison in Lemma 3.9 of the cited arXiv version has a counterexample. With outer graph $K_2$, inner graphs $E_2,E_1$, and type one each of the two binary letters and a blank, the words $01*,*01,1*0$ are pairwise distinguished, whereas the proposed upper comparison graph $K_3E_2$ has independence number two. This does not refute the asymptotic join identity itself. The proof below also works unconditionally on the compact subspace of points satisfying the join identity if capacity is replaced throughout by the minimum over that subspace and minimality is taken within it.

## Statement

All graphs are finite and simple. Write $+$ for disjoint union, juxtaposition for strong product, $\vee$ for complete join and $E_N$ for the edgeless graph of order $N$. A graph spectral point is a normalized nonnegative graph invariant additive on disjoint unions, multiplicative on strong products and monotone under maps preserving distinct nonadjacent pairs. Write $\Delta$ for their compact space with pointwise convergence and $\mathcal M$ for its pointwise minimal elements. We use [Zuiddam's duality](https://arxiv.org/abs/1807.00169), which says that Shannon capacity $\Theta$ is the pointwise minimum of the spectrum, and [Vrana's join formula, Proposition 4.3](https://arxiv.org/abs/1903.01857), which says that every point takes the maximum on a complete join.

Fix $m,s\ge1$. Mark $m$ pairwise vertex-disjoint edges in a graph and let $Y_S$ be the result of deleting those indexed by $S\subseteq[m]$. Define the response table

$$
D_S(\phi)=\phi(Y_S)-\phi(Y_\varnothing).
$$

Require the following invisibility properties. For every nonempty graph $A$ of order at most $s$ and every $j\ge1$, the full collection of maximum independent sets in $AY_S^j$ is independent of $S$, as are both $\Theta(AY_S^j)$ and $\Theta(A+Y_S^j)$.

**Theorem.** A family of continuous real functions $f_S$ on $\Delta$ lies in the uniform closure of these tables if and only if

$$
f_\varnothing=0,\qquad
0\le f_{S\cup\{i\}}-f_S\le1\quad(i\notin S),\qquad
\inf_{\psi\in\mathcal M} f_{[m]}(\psi)=0.
\tag{1}
$$

In the approximants one can further insist that $0\le D_S\le f_S$ pointwise. All maximum codes for the bounded tests can be required to lie in one common edgeless part of the channel, in the sense that they are precisely those of $AE_N^j$ for some $N$ independent of $A,j,S$.

**Necessity.** Deleting an edge can only increase a spectral value. Removing one endpoint instead gives a common induced graph, and splitting that vertex off as an isolated vertex bounds the increase by one. The singleton capacity test gives $\Theta(Y_{[m]})=\Theta(Y_\varnothing)$. A point attaining the minimum at $Y_{[m]}$ can be chosen pointwise minimal by minimizing a positive summable weighted combination of the evaluations divided by the graph orders on the compact set of minimizers. A point below it would still be a minimizer. At this point the entire table vanishes. Taking uniform limits proves (1).

## Integer graph differences approximate real functions

The functions $\phi\mapsto\phi(U)-\phi(V)$ form a ring, allowing the empty graph of value zero. Its uniform closure contains all real constants. Indeed let $t=\phi(C_5)-2$. Then $\sqrt5-2\le t\le1/2$. The lower bound follows from a five-word code $(i,2i)$ modulo five in $C_5^2$, and the upper from the fractional clique cover bound on every spectral point. Equivalently, the latter bound follows from [the spectrum characterization of fractional clique cover](https://arxiv.org/abs/1807.00169). Thus the integer polynomials

$$
t(1-t)\sum_{j=0}^{n-1}(1-2t(1-t))^j
=\frac{1-(1-2t(1-t))^n}{2}
$$

converge uniformly to $1/2$. The closure contains the dyadic rationals and hence all constants. Graph evaluations separate the points by definition. The real Stone–Weierstrass theorem now gives uniform density in $C(\Delta,\mathbb R)$.

Fix $0<\epsilon<1$ and choose $\psi\in\mathcal M$ with $f_{[m]}(\psi)<\epsilon/8$. For every nonempty $T\subseteq[m]$ choose a graph difference $p_T$ within $\epsilon/8$ of $f_T-\epsilon/2$ uniformly. Put $p_\varnothing=0$. Then

$$
g_S=\max_{T\subseteq[m]}\big(p_T-|T\setminus S|\big)
\quad\text{satisfies}\quad
0\le g_S\le f_S,\qquad f_S-g_S<\epsilon .
\tag{2}
$$

Indeed the empty term gives zero, (1) gives $f_T\le f_S+|T\setminus S|$, and the term $T=S$ gives the approximation from below. In particular $g_\varnothing=0$. All $g_S$ vanish off the compact set $K=\{f_{[m]}\ge\epsilon/4\}$, which excludes $\psi$.

## A graph with one copy of each edited edge

Write $p_T=\phi(U_T)-\phi(V_T)$, taking both graphs empty for $T=\varnothing$. With $B=\sum_T V_T$, put $B_T=U_T+\sum_{R\ne T}V_R$. Thus $\phi(B_T)=\phi(B)+p_T$.

Let $L$ be an additional graph to be chosen later. Form one part

$$
C_T=L+B_T+E_{3m-2|T|}
$$

for each subset $T$, making the distinct parts pairwise completely joined. Add $m$ disjoint two-vertex components, initially single edges, with no edges between these components. Join component $i$ completely to $C_T$ when $i\notin T$ and leave it disjoint from that part when $i\in T$. These are the only edges between the parts and the components. Delete the marked edges in $S$ to obtain a graph $J_S$. Put $w_i=1+1_{i\in S}$.

For every spectral point we claim

$$
\phi(J_S)=\max_T\left(\phi(C_T)+\sum_{i\in T}w_i\right)
=\phi(L)+\phi(B)+3m+g_S.
\tag{3}
$$

The lower bound uses a single part together with its disjoint components. For the upper bound, for each $i$ place component $i$ in its own group along with $w_i$ isolated vertices from each part $C_T$ for which $i\notin T$, using different vertices each time. Here isolated means within that part. There are enough since part $T$ has at least $2(m-|T|)$ such vertices, enough for the indices outside $T$. Each group is a complete join of graphs of value $w_i$, so its value is $w_i$. The remaining vertices form the complete join of the residual parts with values $\phi(C_T)-\sum_{i\notin T}w_i$. Discarding the edges between the groups and this residual graph, and between distinct groups, gives an upper bound by additivity. It is exactly the first maximum in (3). Substitution gives the second identity. This argument shares each actual edge among all subsets without duplicating it.

## Keeping bounded observations fixed

There is a nonempty graph $Z$ and a number $b>a=\psi(Z)$ such that every $\phi\in K$ satisfies $\phi(Z)\ge b$. Indeed each point of $K$ exceeds $\psi$ on some graph by minimality. Choose finitely many such graphs $F_i$ and $\gamma>1$ so that at every point of $K$ some $\phi(F_i)>\gamma\psi(F_i)$. Choose $q$ with $\gamma^q>4$ and an integer $M$ so large that $k_i=\lfloor M/\psi(F_i)^q\rfloor\ge M/(2\psi(F_i)^q)$. The complete join of $E_M$ and all $k_iF_i^q$ works with $a=M$ and $b=2M$. If $K$ is empty simply take $Z=E_1$ and $b=2$.

Take $L=Z^r$ in (3) and choose an integer $N$ so that for all sufficiently large $r$,

$$
s\left\lceil a^r+\psi(B)+3m+m\right\rceil<N,
\qquad b^r>(s+1)N .
\tag{4}
$$

Existence follows from $b>a\ge1$. Define $Y_S=E_N\vee J_S$. On $K$ the term $\phi(L)$ already exceeds $(s+1)N$, so the additional joined part does not affect (3) there. Outside $K$ all the $g_S$ vanish. Consequently $D_S=g_S$ everywhere.

At $\psi$ all $Y_S$ have value $N$. On $K$ every $Y_S$ has value greater than $(s+1)N$. Since $1\le\phi(A)\le s$, neither $\phi(A)\phi(Y_S)^j$ nor $\phi(A)+\phi(Y_S)^j$ can attain a minimum on $K$, by comparison with $\psi$. Off $K$ both expressions are independent of $S$. This proves the two capacity assertions.

It remains to control all optimal codes. Put $u=\lceil\psi(J_S)\rceil$, so $su<N$ by (4). In a code of $AY_S^j$, choose independently a uniform letter of $E_N$ per coordinate. Keep words agreeing at every position where they use $E_N$, turning these positions into blanks. A word with $l$ nonblank positions receives weight $N^{-l}$ when kept. Its expected contribution is $N^{-j}$.

At a fixed outcome the all-blank survivors have distinct independent $A$ symbols, and if any nonblank word survives their number is at most $\alpha(A)-1$. Indeed the $A$ symbol of such a word must distinguish it from every all-blank survivor. For each fixed $A$ symbol the nonblank words distinguish one another at positions where both use $J_S$. Expand their blanks freely to letters of $E_u$. This gives a code of size $\sum u^{j-l}$ in $(E_u\vee J_S)^j$, of spectral value $u^j$ at $\psi$. Hence $\sum u^{-l}\le1$ for that class. Since $l\ge1$, the total nonblank weight over all classes is at most $su/N<1$. The full weight is therefore at most $\alpha(A)$, strictly less in any outcome where a nonblank word survives. Every word has positive survival probability. Taking expectations and using the attainable size $\alpha(A)N^j$ in $AE_N^j$ proves the asserted equality of optimum collections. This completes the theorem.

## Exact open conditions

For a single edited edge there is also an exact version. Let $O$ be any finite union of finite intersections of strict comparisons $\phi(G)>\phi(H)$, with the closure of $O$ missing at least one minimal point. Then a single edge can have positive response exactly on $O$, with the same invisibility properties for any prescribed $s$.

To see this, use the positive part $d=\max(\phi(G),\phi(H))-\phi(H)$ for each comparison. Graph differences are closed under maxima since

$$
\max(\phi(A)-\phi(B),\phi(C)-\phi(D))
=\phi((A+D)\vee(C+B))-\phi(B+D).
$$

They are closed under minima by negation. Apply minima to intersections and maxima to unions, clipping the result at one. This gives a graph difference $p_{\{1\}}$ in $[0,1]$ positive exactly on $O$. Use $p_\varnothing=0$ and repeat (3)–(4) with $K=\overline O$. The resulting response is precisely $p_{\{1\}}$, as claimed.
