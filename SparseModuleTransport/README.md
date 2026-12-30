# Sparse transport across modular quotients

AI-assisted informal proofs. This extends [the modular vertex flag criterion](../ModularVertexFlags/README.md). Graph isomorphism in UP and coUP remains open here.

Keep the fixed prime field, invertible linear intertwiner $f$, vertex module $V$, centralizer $E$ and radical $J$ of the flag construction. Write $E/J=\prod_j M_{d_j}(K_j)$. For a fixed constant $b$, call types with $d_j>b$ large. Let $L_i$ be a polynomial family of computable $E$-submodules of $V$ with zero intersection.

**Theorem.** Graph transport is deterministic polynomial time if, separately on each $V/L_i$, the product of the orders of the general linear groups of the distinct large types occurring there is polynomial. Alternatively one may use the bounded determining observations condition in [the local proof](Quotients.md) on any of the quotients. No bound on the product over all quotients is required.

Indeed each quotient supplies a local transporter coset on its distinct projected points containing every true map, with a known subgroup of polynomial index excluding a fixed alternating section. Reject if a local coset is empty. Use its representative to identify the two alphabets. Each vertex becomes a word of projected points. These words are distinct on each side by zero intersection. Record the vertex set and its colors as one sparse list and the ordered adjacency pairs as a second list over squared alphabets. On squared alphabets use the induced diagonal actions, which are faithful on nonempty alphabets. By [sparse word transport](Words.md) compute both cosets, transfer the second back through the diagonal actions and intersect. All required group operations use the disjoint union of the local domains. A survivor induces a graph isomorphism on the words, and every graph isomorphism respecting the prescribed matrices survives. Include any additional required binary relations as further lists. Restriction to vertex words gives the full requested transporter.

## A family computed from the algebra

Lift each central factor identity of $E/J$ to an idempotent $e_i$ of $E$. Starting at any lift iterate $x\mapsto 3x^2-2x^3$. The error $x^2-x$ is squared up to a polynomial factor at each step and $J$ is nilpotent, so logarithmically many iterations in the algebra dimension suffice. No orthogonality between lifts is needed. Put

$$
L_i=\{v:e_i a v=0\text{ for every }a\in E\}.
$$

These are submodules given by linear equations. Their intersection vanishes since $\sum_i e_i$ is a unit modulo the radical and therefore a unit.

Type $j$ occurs in $V/L_i$ exactly when $e_i E e_j\ne0$. Indeed $e_j$ acts nontrivially on the quotient precisely under that condition by faithfulness on $V$. On the simple layers it acts as identity on type $j$ and zero on the others. If all layers miss that type then it acts nilpotently and hence vanishes by idempotence. This proves the criterion.

Consequently one can check the product bound separately for each row of the incidence matrix $[e_i E e_j\ne0]$. Even when the algebra has one central block, this test only charges the large types in a single row at a time.
