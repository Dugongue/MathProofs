# Normalizing a hierarchy of majority words

Work with a bipartite matrix $M$ with named sides, obtained by ordinary MSO transduction from a nonuniversal host class. We allow fixed finite copying and unary advice. The submatrices on any fixed number of points in total must eventually have parity factorizations of load $k$, meaning that row and column points each carry at most $k$ labels and an entry is the parity of the size of the intersection. The threshold in “eventually” is allowed to depend on the sample size. This is an assumption on a sequence of matrices. We require no coherence between samples.

Let $F_0$ be the distinct row words and $F_{s+1}$ the words obtained from $q_{s+1}$ distinct words in $F_s$ with at most $k$ disagreements at every coordinate. Thus the new bit at each column is the nearly unanimous bit. Choose every $q_s$ sufficiently large in terms of $k$ so that every family of $q_s$ distinct sets of size at most $k$ contains a sunflower of size $2k+1$, and $q_s>2k$. We use the [Erdős–Rado sunflower lemma](https://doi.org/10.1112/jlms/s1-35.1.85). All families up to fixed depth are first-order definable as words represented by tuples of rows, using extensional equality throughout.

**Normalization lemma.** Fix $0\le i<k$. On all sufficiently late matrices there is a fixed MSO procedure with advice giving a transformation $T$ on row words such that

* $T(F_i)$ has bounded point multiplicity after duplicates and the zero word are dropped.
* For every word $x$, the difference $x+T(x)$ belongs to the binary span of $F_{i+1}\cup\cdots\cup F_k$.
* Each output coordinate is a Boolean function of boundedly many input coordinates. These coordinates and the truth table may depend on the matrix, advice and output position, but are independent of the input word. The transformation fixes zero.

All bounds are uniform on the sequence. In particular nonzero images can be named by ordinary MSO. The same result applies after transposition.

## Two local consequences

Temporarily suppose the entire matrix, finite or infinite, has a factorization. Represent each row word by the labels of any row giving it. Inductively each word of $F_s$ is represented by a set of at most $k-s$ labels for $0\le s\le k$. Indeed the distinct words in a generating list have distinct representing sets. On a sunflower of $2k+1$ such sets, the common core gives the majority at every column since at most $k$ petals meet its label set. The majority is also the prescribed new word. At least one petal is nonempty, so the load drops by one. Thus $F_k$ contains at most the zero word.

Fix $s<k$ and an arbitrary map $U$ on row words each of whose coordinates depends on at most $b$ input coordinates. If the images of $F_{s+1}$ under $U$ all vanish, then $U(F_s)$ has bounded point multiplicity. In fact, if many distinct images contain coordinate $a$, choose one source word per image. Extract a sunflower of size
$$
L=\max(q_{s+1},bk+1).
$$
Again the core represents a word of $F_{s+1}$, using any $q_{s+1}$ petals. At most $bk$ petals meet the labels on the input positions for coordinate $a$. One source therefore agrees with the core throughout that test, so the image of the core has a one at $a$, a contradiction.

These two consequences transfer to all sufficiently late matrices for any fixed $b$. For the second consequence it is enough to test each list of at most $b$ input positions and each Boolean function individually. If it vanishes on $F_{s+1}$ then only boundedly many **distinct source words** of $F_s$ pass that test, by the very same sunflower argument. This stronger formulation is first-order and avoids quantifying over transformations. Every matrix whose finite submatrices have load $k$ admits a global factorization by compactness. Use constants for its points, their atomic diagram, an extra sort of labels, bounded incidence axioms and the parity rule, then restrict the point sorts to the constants. The universal theory forbidding all finite matrices without such a factorization thus implies the two first-order consequences. By compactness finitely many forbidden matrices suffice, proving the transfer.

## Elimination

Start with $U$ the identity, which kills $F_k$. For $s=k-1,k-2,\ldots,i+1$ assume $U$ kills all levels above $s$. The nonempty supports $\mathcal D$ of $U(F_s)$ have bounded point multiplicity $p$ by the preceding argument. They are definable by a predicate on sets, irrespective of the number of tuples defining any one support. Use the [bounded overlap lemma](Foundations.md) to name them and the coloring argument there to color their intersection graph with boundedly many colors under nonuniversality.

For each $D\in\mathcal D$ choose at most $p$ points of $D$ that together belong only to supersets of $D$ among dictionary members. Take one point, then one witness against each of its other incident members failing to contain $D$. For any word $y$ let $h_D(y)$ be the conjunction of the bits at these points. On indicator words of dictionary members $E$ its value is exactly $[D\subseteq E]$. It vanishes on zero. Store the lists simultaneously by unary marks per color and position, using the disjointness of same-color supports. Define $g_D(y)$ by descending substitution in
$$
 h_D(y)=\sum_{E\supseteq D}g_E(y)
$$
over the binary field. Only the at most $p$ supersets of $D$, including $D$, enter this inversion. On a dictionary word the resulting coefficients are the corresponding unit vector. They are all zero on zero.

Replace $U$ by
$$
 U'(x)=U(x)+\sum_{D\in\mathcal D}g_D(U(x))\,1_D .
$$
This kills level $s$ and preserves all earlier vanishings. Each output bit uses at most $1+p^3$ bits of $U(x)$, so the input dependence bound changes from $b$ to at most $b(1+p^3)$. The update is MSO-definable by bounded enumeration. If $U(x)+x$ always belongs to the span of the levels above $s$, each $1_D$ belongs to the span of the levels at or above $s$, by applying the invariant to a word mapping to $1_D$. This proves the asserted span invariant after the update.

The iteration has fixed length, and the finite local tests used at each step depend only on bounds already obtained. At the end apply the point multiplicity consequence once more at $s=i$ and name the nonempty images as before. This proves the lemma.

The span conclusion permits arbitrarily long binary sums. An arbitrary majority functional that vanishes on each summand need not vanish on their sum. Preserving any particular functional consequently requires a separate argument.
