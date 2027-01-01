# One polynomial family realizes every arithmetical second-level preorder

The parameters are nonnegative integers. The inputs at size $m$ are a real $m\times m$ matrix $X$ and a scalar $Y$. All the decision sets below are smooth irreducible hypersurfaces, each carried to a coordinate hyperplane by a triangular polynomial automorphism. Even the monomial support of the graphing polynomial is independent of the parameter. Yet the existence of efficient reductions between the decision problems can encode any $\Sigma^0_2$ preorder.

## External hypothesis and models

Use the all-sufficiently-large-size permanent graph lower bounds from [Samuel Everett's manuscript, Theorems A–E](https://github.com/samueleverett01/NP_R-neq-PAR_R/blob/0dbcbbdf59adf6654c0d6611792e5c18ed4878a0/main.pdf). The conclusions here are conditional on the corresponding bounds. These include a dependence on the border complexity lower bound cited as Theorem 2.3 there. Section 1.7 and Appendix A explain which inputs are hypotheses in the formalization. The arguments below are informal mathematical proofs.

We compare a source language with a target oracle. Allow polynomial time with adaptive, exact membership queries. A query of length $q$ costs at least $q$ and consists of explicit field elements. Off-format inputs are rejected. Consider any of the following verifier models over the reals, allowing arbitrary real constants.

* Deterministic computation, one existential or one universal block of polynomial length, or an existential block followed by a universal block, both polynomial in length.
* Interactive verification with Boolean messages, private coins, and polynomial verifier time.
* Public coins with real replies, polynomial verifier resources and a bounded number of rounds.

Use the manuscript's tree conventions and completeness and soundness bounds. Count all certificates, message lengths and coins in the resource bound as well as time. We can take either uniform machines or nonuniform trees with a polynomial bound common to all sizes. Only the verifier needs oracle access. The oracle is exact even on malformed certificates. Comparisons use one verifier of the specified type, without iterating an operation of closure under reductions. The only lower bound needed for each model is that polynomial resources cannot verify the permanent graph even along an infinite subsequence of increasing matrix sizes. For bounded-round public coins this follows by the per-size sampling estimate of Lemma 7.7 and the existential lower bound. Indeed the sampled game has polynomially many histories of coin indices, so a single existential certificate supplies one reply at every such history. Identical coin histories may be required to have identical replies, and the sampled acceptance fraction is then checked deterministically.

## Theorem

There is one sequence of polynomials $F_m(T,X)$ over the rationals, with a single parameter $T$, such that the joint graph is in real parallel polynomial time. Write $G_a$ for the graph language with $T=a$ fixed. For every $\Sigma^0_2$ preorder $R$ on the natural numbers there is a computable injection $h$ such that

$$
i\ R\ j \quad\Longleftrightarrow\quad G_{h(i)}\text{ reduces to }G_{h(j)}.
$$

The same injection works simultaneously for every model above. Each positive comparison uses just one deterministic uniform query of the same size or no query. Each negative comparison excludes even the nonuniform adaptive verifiers above. The comparison relation on parameters and the set of parameters admitting polynomial verification without an oracle are both $\Sigma^0_2$-complete under computable many-one reductions, in each model.

The polynomial $F_m(a,X)$ is homogeneous of degree $m$, multilinear in the rows and in individual entries, with exactly the $m^m$ monomials that choose one entry per row. All coefficients are positive and, for each fixed $a$, belong to $\{1,2\}$ for all sufficiently large $m$.

## A computable collection of cuts

A $\Sigma^0_2$ relation has the form $\exists u\,\forall v\ P(i,j,u,v)$ for a computable predicate. Fix one universal $\Sigma^0_2$ preorder $U$. Here is a construction. Enumerate programs for predicates by $e$. Within column $e$, put an edge from $i$ to $j$ if some $u$ has no refutation, where a refutation is a computation of the program on $(i,j,u,v)$ returning false for some $v$. Take reflexive transitive closure within each column, with no edges between columns. Code pairs as natural numbers. A witness for a comparison consists of a finite path and one $u$ per edge. A bounded search for a refutation up to stage $s$ tests all inputs $v\le s$ for $s$ steps on each edge. Thus $U$ has the asserted complexity, and a column for a total predicate presenting a preorder reproduces that preorder exactly.

We need a least vertex whose lower cone is complete. Let $H$ contain the codes $(e,i)$ for which some $u$ has no refutation in the program test above with inputs $(i,0,u,v)$. This is $\Sigma^0_2$-complete since each defining predicate of a $\Sigma^0_2$ set can use a total program ignoring the second input. Enlarge $U$ by adding a global least vertex $\bot$ and vertices $w_j$. Keep reflexivity. A vertex $w_j$ is below every vertex if $j\in H$, and below only itself otherwise. No old vertex is below a new one. This gives a transitive $\Sigma^0_2$ relation retaining all the original columns. Recode its domain by natural numbers and continue to call it $U$.

Construct an infinite sequence of finite sets $A_k$ by one fixed discrete computation. For each $n$ consider the vertices $0,\ldots,n$. At stage $s\ge n$, draw an arrow $x\to y$ when some comparison witness for $x\ U\ y$ of code at most $n$ has survived the bounded search to stage $s$. For each ordered pair $(i,j)$ of these vertices, the first time there is no directed path from $i$ to $j$, emit the set of vertices reachable from $i$, including $i$. Replace any emitted set containing $\bot$ by the empty set. Emit at most once for each triple $(n,i,j)$. Process $n\le s$ in turn at each stage and emit an extra empty set at the end of the stage.

Put $S_a=\{k:a\in A_k\}$. Then

$$
a\ U\ b\quad\Longleftrightarrow\quad S_a\subseteq^* S_b,
$$

where the star permits finitely many exceptions. For a true comparison, once $n$ covers both vertices and a genuine witness, the arrow is always present. Every emitted set containing $a$ then contains $b$. Only finitely many emissions come from smaller $n$. For a false comparison, fix any $n$ covering the two vertices. All false candidates in this finite graph eventually disappear. The remaining arrows belong to $U$, so transitivity precludes a path. For all sufficiently large $n$ the arrow $\bot\to b$ is permanently present. The set emitted for $(n,a,b)$ therefore omits $\bot$, so it survives the replacement rule and contains $a$ while omitting $b$.

To impose a time bound, serialize these emissions in an ordinary machine computation, with at most one completed output per step. Redefine $A_k$ to be the output completed at step $k$, or the empty set if none. This preserves almost inclusion and finiteness. The set at step $k$ is recoverable in time polynomial in $k+1$ by simulation.

## One family and a separation of lengths

Let $m_0=2$ and $m_{k+1}=2^{m_k}$. At $m=m_k$, let $p_m(T)$ be the Lagrange interpolating polynomial on $0,\ldots,m$ taking value $1$ on $A_k$ and $0$ elsewhere on these nodes. At other sizes put $p_m=0$. Define

$$
B_m(X)=\prod_{r=1}^m\sum_{s=1}^m X_{rs},\qquad
F_m(T,X)=B_m(X)+p_m(T)^2\operatorname{per}(X).
$$

The support and coefficient claims follow by expansion. Subtracting $F_m$ from the last coordinate straightens the graph, with inverse given by addition. This also proves the geometric assertions for the joint graph. The special lengths are detected in polynomial time in $m$ by capped exponentiation, and the simulation and interpolation use polynomial resources. The permanent can be evaluated in parallel by a balanced sum over permutations, with invalid index strings contributing zero. Each summand is specified in polynomial time from its address. This gives uniform polynomial depth and at most exponential size. For fixed $a$, at every $m\ge a$ the coefficient of the permanent in the displayed formula is exactly the indicator of a special length $m_k$ with $k\in S_a$.

If $S_a\subseteq^* S_b$, compute the finitely many exceptional sizes directly. At the remaining sizes test $Y=B_m(X)$ when the source coefficient vanishes. Otherwise the target coefficient also equals one and the identity query suffices.

Conversely suppose $S_a\setminus S_b$ is infinite. At its sufficiently late special lengths the source is the graph of $B_m+\operatorname{per}$ and the target is the graph of $B_m$. Given a putative polynomial verifier with target oracle, replace the scalar input $Y$ by $Y+B_m(X)$ to verify the permanent graph. Eliminate every query as follows.

* At nonspecial matrix sizes and at size $m$ evaluate the target directly using row sums.
* At a smaller special size $r$, one has $2^r\le m$. Compute the permanent in $O(2^r\operatorname{poly}(r))$ operations. Indeed sum $(-1)^{r-|D|}\prod_i\sum_{j\in D} X_{ij}$ over column subsets $D$. Inclusion-exclusion retains precisely the choices hitting every column. Compute the target coefficient by interpolation, including small sizes below $b$.
* The next special matrix size is $2^m$, beyond the length of every permitted query for sufficiently large $m$.

The simulation is exact along every branch, with polynomial overhead, no additional messages and no extra quantifiers. Boolean transcripts and conditional coin distributions are preserved. In a nonuniform tree each oracle node is replaced by its deterministic decision tree. This contradicts the corresponding per-size lower bound. The proof also works over the complex numbers for deterministic, existential and universal verification using Theorem C, with the same specializations and equality tests on field data.

## Exact index complexity

On these parameters comparison is precisely $U$. Membership without an oracle is precisely finiteness of $S_a$, by the same argument omitting all queries. Both are $\Sigma^0_2$ predicates, since eventual inclusion and eventual emptiness each use one existential cutoff followed by a universal time test.

Since $S_{\bot}=\varnothing$, finiteness of $S_{w_j}$ is equivalent to $w_j\ U\ \bot$, which tests $j\in H$. Thus one computable map reduces $H$ to membership without an oracle and another reduces it to comparison. This finishes both completeness claims.

The undecidable property concerns a whole sequence of smooth graph tests. Each individual graph has an explicit finite evaluation algorithm. No separation of classical Boolean complexity classes follows.

## Additional oracles for graph and tensor isomorphism

The same preorder and completeness statements hold when a deterministic or existential real verifier can also query any fixed finite list of languages in $\mathrm{NP}_{\mathbb R}$, adaptively, in arbitrary order with its target queries. In particular it can use all the following tests together.

* Graph isomorphism on explicit Boolean adjacency matrices, by guessing a permutation.
* Tensor isomorphism on explicit three-way real arrays under independent changes of basis, by guessing three matrices and their inverses and checking both invertibility and the transformed entries.
* Real solvability of explicit polynomial equation systems, by guessing the coordinates and evaluating the equations.

Each oracle rejects malformed instances. Query lengths and the number of queries count towards the polynomial bound. Real constants are allowed. For nonuniform reductions the extra oracles can themselves have nonuniform polynomial-depth existential trees with polynomial-length certificates.

Positive comparisons ignore these oracles. On a separating sequence of lengths, eliminate the target oracle by the deterministic simulation above. Guess the original existential certificate, if present, all the extra answer bits, and certificates for the answers marked yes. Replay the adaptive computation with these bits, checking acceptance and every yes certificate. Use a universal block of polynomial total length to test that for each answer marked no its verifier rejects the proposed certificate. Pad unused slots, and use only the required prefix for each actual query. This condition forces every answer to be correct, since a false negative has some accepting certificate that the universal block can present. Conversely a genuine accepting computation supplies all the existential data. The resulting verifier for the permanent graph has one existential block followed by one universal block and polynomial resources. Theorem B rules it out.

Thus these tests cannot change even one comparison on the indexed family. This concerns extra oracle access during verification. It gives no separation between graph isomorphism and tensor isomorphism themselves.
