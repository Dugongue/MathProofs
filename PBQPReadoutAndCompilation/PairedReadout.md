# Two-copy readout and the complexity of average ambiguity

Viktor Diakin's Hexagon model encodes a vertex word over $\mathbb F_2$ as flag parities and one qubit per pair of data edges. Section 5 of the preprint proves that if the records are collectively distinguishable with zero error, two copies and fixed local bases suffice information-theoretically. The theorem below gives the decoder and describes the computational cost of evaluating its average ambiguity on arbitrary instances. Both statements hold independently of P = BQP. [Diakin, Lemmas 2 and 4 and Corollary 5](https://hexagonmath.org/pdf/2611.01068v1)

## Theorem

For every input of Diakin's paired readout model, the measurement record obtained by using local basis $B_0$ on one copy and $B_1$ on the other admits a deterministic polynomial-time algorithm that computes the full set of compatible messages as an affine subspace. In particular, a collectively decodable instance has a uniform two-copy zero-error decoder with classical polynomial-time postprocessing. The readout bases for this decoder are fixed before the measurements.

Let $A$ be the number of compatible messages other than the one sent, and let $p$ be the number of data pairs. For each fixed sent message, $2^p\mathbf E[A]$ is the same integer function of the flagged graph. Computing that integer is #P-complete under deterministic polynomial-time one-query metric reductions. The hardness holds on simple bipartite graphs of maximum degree three with flag paths and a matching of data edges. A factor-two randomized polynomial-time approximation to the mean on all such graphs would imply NP = RP. Under the working language equality P = BQP it would imply P = NP.

### Decoding and the actual transcript law

Choose a gauge with one root bit zero and first impose the observed flag equations. At data site $j$, let $a=\ell_j(x)$ and $c=m_j(x)$ be the two encoded edge parities of the candidate word $x$. The stored state belongs to basis $B_{a+c}$ and has label $a$ in that basis. For outcomes $y_0,y_1$, compatibility means $a=y_{a+c}$. Over $\mathbb F_2$ this is
$$
\ell_j(x)+(y_0+y_1)(\ell_j(x)+m_j(x))=y_0.
$$
Thus if $y_0+y_1=0$ the equation uses the first edge form, and otherwise it uses the second. Elimination gives the full affine solution set, including a consistency check for arbitrary records. One can instead solve along a spanning forest of the graph of flags and the selected edge from each pair, using the measured parity as the edge label. A nonempty solution space has one free bit for each component after the component of the gauge vertex is fixed.

On actual records one of the two outcomes at each site is the forced label $a$, and the other is a fair bit by mutual unbiasedness. Hence the selector $y_0+y_1$ is fair for every sent message. The selectors are mutually independent because the stored records are product states across sites and the copies are independent. For each selector vector, the set of other compatible messages is obtained by adding nonzero elements of the kernel of the selected homogeneous equations. This proves independence of the sent word for the distribution of $A$.

The paper's orthogonality criterion says that for every nonzero difference $h$ annihilating the flags, some pair satisfies $\ell_j(h)=m_j(h)=1$. That pair kills $h$ in the kernel for every choice of selector. Conversely, if a nonzero $h$ has no such pair, selecting a vanishing form at every site produces a kernel containing $h$. Then some readout records are ambiguous. This gives the equivalence between collective zero-error decodability and uniqueness for every physically possible paired-basis transcript. [Diakin, Lemma 2](https://hexagonmath.org/pdf/2611.01068v1#page=2)

### Counting ambiguity

Write $K$ for the homogeneous flag space modulo the gauge. The exact first moment is
$$
\mathbf E[A]=\sum_{0\ne h\in K}
     \prod_{j=1}^{p}\frac{\mathbf 1[\ell_j(h)=0]+\mathbf 1[m_j(h)=0]}{2}.
$$
The scaled integer lies in #P. Guess both a selector vector and a nonzero gauged difference. Accept exactly when the difference satisfies each flag equation and each selected edge equation. Every accepting guess contributes once. This representation also gives a purely classical model of the distribution of $A$: sample one edge from each pair, add the flags, count components, and output $2^{c-1}-1$.

To reduce counting independent sets, take a source graph $G$ with $n$ vertices and $m$ edges. Use logical vertices $A_0,S$ and one logical vertex per source vertex. Gauge $h_{A_0}=0$ and let $s=h_S$. Logical edges are written below as their parity forms.

- Each vertex $v$ contributes a pair $(h_v,h_v+s)$. For $s=0$, compatibility at a nonzero $h_v$ is impossible. This leaves only the zero difference on that branch. For $s=1$, the pair contributes exactly one vanishing choice out of two.
- Each source edge $\{u,v\}$ contributes three pairs $(h_u,h_v)$, $(h_u+s,0)$, and $(h_v+s,0)$. For $s=1$, the three pairs together have two compatible selectors out of eight when $(h_u,h_v)$ equals $(0,0)$, $(0,1)$ or $(1,0)$. They have none for $(1,1)$.

The nonzero differences contributing to the expectation are thus the independent sets of $G$, with $s=1$ even for the empty set. The common weight is $2^{-n-2m}$. The number of pairs is $p=n+3m$, giving
$$
   \mathbf E[A]=2^{-n-2m}\#\mathrm{IS}(G),\qquad
   2^p\mathbf E[A]=2^m\#\mathrm{IS}(G).
$$
All logical forms are edge parities. Use $(A_0,A_0)$ for a zero form. To realize the presentation physically, give each endpoint occurrence a separate terminal. For each logical vertex join its terminals by a flag path. Put a filler vertex between successive terminals requiring equal bipartition color. For each data edge prescribe opposite colors to its two terminals. Terminals occur in one data edge each, so the prescription is consistent, the data edges form a matching, and the full graph is simple, bipartite and subcubic. On the homogeneous flag space the flag paths contract to the logical vertices, including both terminals of logical zero edges. The path expansion preserves every selected constraint and its multiplicity. This is the physical construction of Diakin's Lemma 4. It incurs only linear growth in the logical description. Divide the exact answer by $2^m$ to recover #IS. Exact #IS is already #P-hard on bipartite source graphs by complementation of vertex covers. [Diakin, Lemma 4](https://hexagonmath.org/pdf/2611.01068v1#page=5) · [Provan–Ball](https://doi.org/10.1137/0212053)

### Multiplicative approximation

A factor-two estimate of the mean gives the same factor for #IS after multiplication by the displayed power of two. To recover the maximum independent-set size of an $n$-vertex graph, replace every vertex by $t=n+5$ independent twins and every original edge by a complete bipartite join between its twin classes. The count becomes $\sum_j i_j M^j$, where $i_j$ counts original independent sets of size $j$ and $M=2^t-1$. If the largest size is $k$, this number lies between $M^k$ and $2^n M^k$. The intervals $[M^j/2,2^{n+1}M^j]$ for different $j$ are disjoint, so the approximate count recovers $k$ whenever its factor-two guarantee holds. Amplify bounded-error size decisions and use deletion self-reduction to find a candidate independent set. Accept a yes-instance only if the candidate verifies and has the target size. This yields an RP algorithm for Independent Set and hence NP = RP. Under P = BQP, RP equals P.

This concerns multiplicative estimation of the mean, which can be exponentially small. From a sampled transcript one can compute its own ambiguity exactly in polynomial time. The #P-complete quantity sums over the entire distribution.

### Independent measurement readout errors

Assume an implementation flips each correct-basis binary outcome independently with probability at most $1/2-\gamma$, for a known $\gamma>0$. Use $r$ fresh copies per basis and take the coordinate-wise majority in each basis. Initially suppose the flag values are exact. For each data pair, the majority in the correct basis equals its forced bit except with probability at most $e^{-2r\gamma^2}$. The entry from the other majority can be arbitrary and still defines a compatible row. A union bound over the $p$ sites gives full successful decoding of any collectively decodable instance with probability at least $1-\epsilon$ for $r\ge\log(p/\epsilon)/(2\gamma^2)$ when $p>0$, rounded up to an odd integer. If the flags have the same error model, majority-decode their deterministic bits too and replace $p$ in the bound by $p+|F|$. The computation is uniform in the graph. No identification of the correct basis at a site is needed.

## Scope of verification

The polynomial decoder, exact counting reduction, approximation implication and noise estimate are written proofs. Lean checks the Boolean readout identity and the balanced local counting factors. The literature search found the information-theoretic two-copy result and prior network reliability results. Priority for the exact paired-transversal first-moment theorem remains provisional.
