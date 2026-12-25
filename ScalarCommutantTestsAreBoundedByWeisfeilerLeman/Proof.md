# Scalar-commutant isomorphism tests are bounded by Weisfeiler–Leman

## 1. Setting

Graphs are finite and may carry a vertex colouring; $V$ is the vertex set and $n=|V|$. For $m\ge2$, $C^m$ is first-order logic with counting quantifiers $\exists^{\ge k}$ and at most $m$ variables (infinitary conjunctions allowed). For pairs we write $(G,u,v)\equiv_{C^m}(H,u',v')$ if the two pointed graphs satisfy the same $C^m$-formulas with two free variables. We use:

* **Hella's theorem** [He]: $(G,\bar u)\equiv_{C^m}(H,\bar u')$ iff Duplicator wins the bijective $m$-pebble game from the position $\bar u\mapsto\bar u'$. In each move Duplicator chooses a bijection $\beta:V(G)\to V(H)$, Spoiler then places a pebble on some $w$ and its partner on $\beta(w)$ (possibly after lifting a pebble pair), and Duplicator must keep the pebbled map a partial isomorphism.
* **Cai–Fürer–Immerman** [CFI, Theorem 5.2]: for $k\ge1$, the $k$-dimensional Weisfeiler–Leman algorithm assigns two vertices the same colour iff they satisfy the same $C^{k+1}$-formulas with one free variable.

**Constructions of width $m$.** A *construction of width $m$* assigns to every coloured graph $G$ finitely many matrices $B_1(G),\dots,B_r(G)\in\mathbb Q^{V\times V}$ such that:

* **(E)** it is equivariant: $B_s(G^\sigma)=P_\sigma B_s(G)P_\sigma^{-1}$ for every bijection $\sigma$, where $G^\sigma$ is the relabelled graph and $P_\sigma$ the permutation matrix;
* **(W)** if $(G,u,v)\equiv_{C^m}(G,u',v')$ then $B_s(G)[u,v]=B_s(G)[u',v']$ for all $s$;
* **(Z)** there is a nonzero integer $D(G)$ with $D(G)B_s(G)\in\mathbb Z^{V\times V}$ for all $s$ (automatic for rational matrices).

For a field $K$ with $\mathrm{char}\,K\nmid D(G)$, the matrices $B_s(G)$ have well-defined images in $K^{V\times V}$. Put
$$Z_K(G)=\{X\in K^{V\times V}: XB_s(G)=B_s(G)X\ \text{for all } s\}.$$
The *scalar-commutant test over $K$* accepts $G$ if $Z_K(G)=K\cdot I$. The *generation test over $K$* accepts $G$ if the $B_s(G)$ generate $K^{V\times V}$ as a $K$-algebra.

(Motivation. If $G$ passes the scalar-commutant test and $\pi:G\to H$ is an isomorphism, then by (E) $B_s(H)=P_\pi B_s(G)P_\pi^{-1}$, and the solutions of the linear system $XB_s(G)=B_s(H)X$ are exactly $K\cdot P_\pi$; so one linear system recovers $\pi$.)

**Examples.** Fix an expression built from the adjacency matrix $A$, the diagonal indicator matrices of the colour classes, $I$ and $J$ by sums, rational scalar multiples, products, transposes, entrywise products and inverses of invertible matrices. Evaluating it on each $G$ gives a construction of width $3$. Equivariance is clear. Property (W) follows from Lemma 2.1 below: the indicator matrices of the $C^3$-types of pairs of $G$ span an algebra $\mathcal W$ that contains $A$, $I$, $J$ and the colour-class matrices (adjacency, equality and colours are recorded in the type) and is closed under all these operations; for inverses note that $M^{-1}$ is a polynomial in $M$ by the Cayley–Hamilton theorem.

## 2. Three lemmas

**Lemma 2.1 (coherent configuration of $C^m$-types).** Let $m\ge3$ and let $\chi$ be the partition of $V\times V$ into $C^m$-types of pairs of $G$. Let $\mathcal W\subseteq\mathbb Q^{V\times V}$ be the span of the indicator matrices of the classes of $\chi$. Then $\mathcal W$ contains $I$ and $J$ and is closed under products, transposes and entrywise products.

*Proof.* Entrywise products: the indicators of classes are $0/1$ matrices with disjoint supports. $I\in\mathcal W$: whether $u=v$ is recorded in the type. $J\in\mathcal W$: it is the sum of all indicators. Transposes: $(u,v)\equiv_{C^m}(u',v')$ iff $(v,u)\equiv_{C^m}(v',u')$, by renaming the two free variables. Products: it suffices that for classes $R,S$ and pairs $(u,v)\equiv_{C^m}(u',v')$,
$$|\{w:(u,w)\in R,(w,v)\in S\}|=|\{w':(u',w')\in R,(w',v')\in S\}|.$$
By Hella's theorem Duplicator wins the bijective $m$-pebble game on $(G,G)$ from $(u,v)\mapsto(u',v')$; let $\beta$ be her bijection in the next move. Since $m\ge3$, Spoiler may place a third pebble on any $w$, and the position $(u,v,w)\mapsto(u',v',\beta(w))$ is still winning for Duplicator. Lifting the pebble pair on $v$ (respectively on $u$) shows $(u,w)\equiv_{C^m}(u',\beta w)$ and $(w,v)\equiv_{C^m}(\beta w,v')$. So $\beta$ maps the first set bijectively onto the second. ∎

**Lemma 2.2 (semicontinuity).** Let $B_1,\dots,B_r\in\mathbb Q^{n\times n}$ have $DB_s\in\mathbb Z^{n\times n}$, and let $p\nmid D$ be a prime and $K$ a field of characteristic $p$. Then $\dim_K Z_K\ge\dim_{\mathbb Q}Z_{\mathbb Q}$, and if the reductions of the $B_s$ generate $K^{n\times n}$ as a $K$-algebra then the $B_s$ generate $\mathbb Q^{n\times n}$.

*Proof.* $Z_K$ is the kernel of the linear map $X\mapsto(XB_s-B_sX)_s$. After multiplying by $D$, its matrix with respect to the standard bases is an integer matrix $M$, and over $K$ it is the reduction of $M$ modulo $p$ (times the unit $D$). Since $\mathrm{rank}_{\mathbb F_p}(M\bmod p)\le\mathrm{rank}_{\mathbb Q}M$ and ranks do not change under field extension, the kernel over $K$ is at least as large. For generation: the algebra generated by $n\times n$ matrices is spanned by the words of length $<n^2$ in them. If the reduced words span $K^{n\times n}$, the integer matrix whose columns are the vectorized words $D^{\ell}w$ ($\ell$ the length of $w$) has rank $n^2$ modulo $p$, hence rank $n^2$ over $\mathbb Q$. ∎

**Lemma 2.3 (double commutant).** Let $\mathcal A\subseteq\mathbb C^{n\times n}$ be a subalgebra containing $I$ and closed under conjugate transpose. If the commutant $\mathcal A'$ equals $\mathbb C\cdot I$, then $\mathcal A=\mathbb C^{n\times n}$.

*Proof.* $\mathcal A$ is semisimple: if $N$ is a nilpotent two-sided ideal and $x\in N$, then $x^*x\in N$ is nilpotent and positive semidefinite, hence $0$, so $x=0$. Therefore $\mathbb C^n$ is a semisimple $\mathcal A$-module, and by the Jacobson density theorem $\mathcal A$ equals the algebra of $\mathcal A'$-linear endomorphisms of $\mathbb C^n$, that is $\mathcal A=\mathcal A''$ (see e.g. [La, Chapter XVII, §3]). With $\mathcal A'=\mathbb C I$ this gives $\mathcal A=\mathbb C^{n\times n}$. ∎

## 3. The barrier

**Theorem 3.1.** Let $m\ge3$ and let $(B_s)$ be a construction of width $m$. Suppose a coloured graph $G$ passes the scalar-commutant test or the generation test over $\mathbb Q$, or over a field $K$ with $\mathrm{char}\,K\nmid D(G)$. Then the $n^2$ pairs $(u,v)\in V\times V$ have pairwise distinct $C^m$-types. In particular every vertex of $G$ has its own $C^m$-type, and $(m-1)$-dimensional Weisfeiler–Leman assigns distinct colours to all vertices of $G$.

*Proof.* *Reduction to $\mathbb Q$.* By Lemma 2.2 (and invariance of ranks under extension of $\mathbb Q$), acceptance over $K$ implies acceptance over $\mathbb Q$: for the scalar-commutant test, $1\le\dim Z_{\mathbb Q}\le\dim Z_K=1$ because $I\in Z_{\mathbb Q}$; for the generation test, directly.

*The coherent algebra.* Let $\mathcal W$ be as in Lemma 2.1. By (W) each $B_s(G)$ is constant on the classes of $\chi$, so $B_s(G)\in\mathcal W$.

*Generation test.* If the $B_s$ generate $\mathbb Q^{n\times n}$, then $\mathcal W=\mathbb Q^{n\times n}$ because $\mathcal W$ is an algebra containing them.

*Scalar-commutant test.* The commutant of $\mathcal W$ is contained in the commutant of $\{B_s\}$, which is $\mathbb Q I$. Let $\mathcal W_{\mathbb C}=\mathcal W\otimes\mathbb C\subseteq\mathbb C^{n\times n}$. Its commutant is the solution space of a linear system with rational coefficients, of dimension $\dim_{\mathbb Q}\mathcal W'=1$, so $\mathcal W_{\mathbb C}'=\mathbb C I$. $\mathcal W$ has a basis of real $0/1$ matrices and is closed under transpose, so $\mathcal W_{\mathbb C}$ is closed under conjugate transpose. By Lemma 2.3, $\mathcal W_{\mathbb C}=\mathbb C^{n\times n}$, so $\dim\mathcal W=n^2$.

In both cases $\chi$ has $n^2$ classes, i.e. all pairs have distinct types. The diagonal pairs $(v,v)$ have distinct types, so the vertices have distinct $C^m$-types (a one-variable formula distinguishing them is obtained by substituting $u=v$). The last statement follows from [CFI, Theorem 5.2] with $k=m-1$. ∎

**Corollary 3.2.** Under the hypotheses of Theorem 3.1, $G$ has a canonical form computable in polynomial time for fixed $m$: apply $(m-1)$-dimensional Weisfeiler–Leman with canonical colour names and order the vertices by colour. So on graphs accepted by a width-$m$ scalar-commutant or generation test, over any field, the test offers nothing beyond what bounded-dimensional Weisfeiler–Leman already gives, and there is no gap between deciding isomorphism and canonizing.

**Remark 3.3 (sharpness).** Conversely, every graph on which $(m-1)$-dimensional Weisfeiler–Leman individualizes all pairs is accepted by some width-$m$ construction: take the $B_s$ to be the class indicators of $\chi$; they span $\mathbb Q^{n\times n}$.

## 4. Individualization does not help on CFI graphs

The next statement uses only the equivariance (E), so it applies to every equivariant family of matrices, not only to constructions of bounded width. It concerns coloured graphs, in particular graphs with some vertices individualized.

**Lemma 4.1.** An equivariant scalar-commutant test rejects every coloured graph with a nontrivial automorphism.

*Proof.* If $\sigma\ne\mathrm{id}$ is an automorphism, $G^\sigma=G$, so $P_\sigma\in Z_K(G)$, and $P_\sigma$ is not a scalar matrix. ∎

**CFI graphs.** Let $H$ be a connected graph. The graph $\mathrm{CFI}(H)$ has, for each vertex $x$ of $H$ and each edge $f\ni x$, two vertices $(x,f,0),(x,f,1)$, and for each $x$ and each even-size subset $S$ of the edges at $x$ a vertex $(x,S)$, adjacent to $(x,f,1)$ for $f\in S$ and to $(x,f,0)$ for $f\notin S$. For each edge $f=xy$ of $H$, $(x,f,i)$ is adjacent to $(y,f,i)$ for $i=0,1$. (The twisted variant exchanges the two connections at one edge; everything below applies to it too.) The *gadget* of $x$ consists of the vertices $(x,f,i)$ and $(x,S)$.

For an even subgraph $Q$ of $H$ (every vertex has even degree in $Q$), the map exchanging $(x,f,0)\leftrightarrow(x,f,1)$ for $f\in Q$ and sending $(x,S)\mapsto(x,S\,\triangle\,(Q\cap E(x)))$ is an automorphism, since $|Q\cap E(x)|$ is even; it is nontrivial if $Q\ne\emptyset$, and it fixes every vertex of the gadget of each $x$ not incident with $Q$.

**Corollary 4.2.** Let $\bar v$ be a tuple of vertices of $\mathrm{CFI}(H)$ and let $F\subseteq V(H)$ be the set of $x$ whose gadget contains an entry of $\bar v$. If $H-F$ contains a cycle, every equivariant scalar-commutant test rejects $\mathrm{CFI}(H)$ with $\bar v$ individualized. Hence acceptance requires $|\bar v|\ge|F|\ge\mathrm{fvs}(H)$, the minimum size of a feedback vertex set. If $H$ is connected and cubic with $N$ vertices, $\mathrm{fvs}(H)\ge(N+2)/4$.

*Proof.* A cycle $Q$ of $H-F$ is an even subgraph not incident with $F$, so the corresponding automorphism fixes $\bar v$ pointwise; apply Lemma 4.1. For the bound, if $H-F$ is a forest then it has at least $3N/2-3|F|$ edges and at most $N-|F|-1$ (if $F\ne V(H)$), so $|F|\ge (N+2)/4$; if $F=V(H)$ the bound holds trivially. ∎

So an "individualize, then apply a scalar-commutant test" procedure must individualize a linear number of vertices on CFI graphs over cubic bases, i.e. try $n^{\Omega(n)}$ tuples if it tries all of them.

## References

* [CFI] J.-Y. Cai, M. Fürer, N. Immerman, An optimal lower bound on the number of variables for graph identification, Combinatorica 12 (1992) 389–410.
* [He] L. Hella, Logical hierarchies in PTIME, Information and Computation 129 (1996) 1–19.
* [La] S. Lang, Algebra, revised 3rd ed., Graduate Texts in Mathematics 211, Springer 2002.
