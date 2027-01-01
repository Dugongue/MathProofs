# An ordinary graph language from a rank test

We give an isomorphism-invariant, polynomial-time recognizable domain. Its test uses a relaxation on **one graph at a time**. It needs neither a promise about nonisomorphic pairs nor an upper bound supplied as advice.

## 1. Fractional constraints

Fix constants $r\ge2$ and $1\le t\le r$. On a graph $X$ let $p_\alpha$ be coordinates indexed by partial bijections of its vertices of size at most $r$, including the empty map. Impose $p_\varnothing=1$, nonnegativity, and zero for each partial map violating the vertex colors or any induced adjacency. For each $\alpha$ of size below $r$ and each unused source vertex $x$, impose
$$
       \sum_{y\text{ unused}}p_{\alpha\cup\{x\mapsto y\}}=p_\alpha,
$$
and likewise with source and target exchanged. In addition require the singleton matrix to commute with adjacency. This is a bounded polytope, since successive marginalization bounds every variable by one. Every actual automorphism gives a point $p(a)$ by indicators of restrictions. These are local consistency constraints of the kind used in [Atserias and Maneva](https://www.cs.upc.edu/~atserias/papers/fractionaliso/fractionaliso-short.pdf). No integrality theorem about the polytope is being assumed.

Write $p^{\le t}$ for the truncation and
$$
             N_t(n)=\sum_{j=0}^{\min(n,t)}\binom nj^2 j!
$$
for its length. For a partition $\mathcal R$ of the vertices, let $V_{r,t}(X,\mathcal R)$ be the linear span of all $p^{\le t}$ from this polytope with $p_{\{x\mapsto y\}}=1$ for **some** $x,y$ in different cells. Define the test
$$
        p^{\le t}(1)\notin V_{r,t}(X,\mathcal R). \tag{13}
$$

This is deterministic polynomial time. For each crossing constraint skip an empty face. For a nonempty face find every inequality tight throughout it by maximizing slack. These equalities together with the original equalities give its affine hull. Indeed averaging one slack witness for each nontight inequality gives a point with a relative neighborhood in that equality space, and if none exist the assertion is immediate. Use rational linear algebra to project a point and a basis of directions, then take the combined linear span. There are polynomially many variables and constraints for fixed $r$, with polynomial bit cost by [rational linear programming](https://www.mathnet.ru/php/archive.phtml?jrnid=dan&option_lang=eng&paperid=42319&wshow=paper). No coefficients are guessed.

## 2. What the test guarantees

Let $H$ be the subgroup of $G=\operatorname{Aut}X$ fixing every cell of $\mathcal R$ setwise. Test (13) implies
$$
                          [G:H]\le N_t(n). \tag{14}
$$
Indeed a linear functional $q$ is one at the truncated identity and zero on the indicated span. On the group put $Q(a)=q(p^{\le t}(a))$. Then $Q(1)=1$ and $Q(a)=0$ outside $H$. For representatives $a_i$ of distinct cosets $a_iH$ the matrix $Q(a_i^{-1}a_j)$ is identity. Its rank is at most $N_t(n)$, since left translation merely permutes the partial bijection coordinates in the column vectors. This proves (14). Values elsewhere inside $H$ are immaterial.

Even for partitions $\mathcal R_f$ varying with a comparison, at most $N_t(n)$ words can pass both (13) and leastness in $fH_f$ using one fixed lexicographic order, for $H_f$ the corresponding exact cell stabilizer. The matrix with entries $Q_f(f^{-1}g)$ on these words is triangular with diagonal one, by leastness. Each row is a linear combination of the same partial comparison coordinates on $g$. This version needs no containment or descent assumption.

## 3. A recognizable class with unnamed cells

Fix any deterministic polynomial-time rule $\mathcal R(X)$ giving a partition carried to the corresponding partition by every isomorphism. Automorphisms may permute its cells. Examples include the component partition and any equivalence relation obtained by taking connectivity in an invariant binary relation. Fix $W=W(n)$ depending only on graph order as in [Orbits, Section 1](Orbits.md). Require cell size at most $W$ and at least one of the following two tests.

* Test (13) holds.
* The deterministic motion test of [Motion, Section 3](Motion.md) holds for this partition with the same fixed $t$. Use the named vertex colors for $\mathcal U$ and any polynomial-time, polynomial-bit nonnegative rational weighting of these colors invariant under isomorphisms.

These conditions define an invariant class $\mathcal D$ in P. The motion test is a single-graph calculation on any fixed partition. Neither it nor (13) needs a comparison.

**Theorem.** The ordinary language
$$
       \{(X,Y):X,Y\in\mathcal D,\ X\cong Y\}
$$
is in FewP. There are zero words on all negative inputs, including isomorphic pairs outside the class. On each positive pair there are exactly $[G:H]$ words and at most
$$
          \max\{N_t(n),\ 12(n^2+t)^{t+1}\}.
$$

**Proof.** Screen the two graphs, compute $H$ by the rectangle procedure of [Orbits, Section 1](Orbits.md) using distinct names for the source cells, and check one comparison $f$ for leastness in $fH$. The names are used only in computing $H$. The words are in bijection with the cosets. The bounds are (14) and (10) with the motion screen, including its explicit zero-mean rule. Empty graphs may be handled directly. $\square$

For example take $W(n)\ge5$. The cycle cells in the coupled family of Motion are intrinsically the connected components inside each named color. The motion rule with the specified weights recognizes them. In fact (13) works already with $t=1,r=2$. The singleton matrix of any feasible crossing obeys the same incidence and cycle equations proved there, so its weighted objective is always $10\cdot2^{d-1}$. Subtracting the objective divided by this constant from the empty coordinate gives a separating functional. Thus even when the product of the individual induced permutation orders grows exponentially in the number of orbits, the test can certify a polynomial joint index.
