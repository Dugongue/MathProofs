# Quadratic-depth contradictions among false transporter worlds

Let the ambient tensor be the diagonal cubic tensor D=Σ_i e_i⊗e_i⊗e_i over F₂. Its invertible stabilizing triples are exactly common permutation triples. The third-coordinate slice equations are `P diag(R[h,*])Q^T=E[h,h]`. Because the rows of invertible R span all vectors, each rank-one `P E[i,i]Q^T` is a linear combination of these diagonal slices and is therefore diagonal. Thus the corresponding columns of P and Q have the same singleton support, and invertibility makes the supports a permutation. Over F₂ the nonzero scalars equal 1, so P=Q is that permutation matrix and the slices force R=P. Conversely common permutations stabilize D.

Give all n-by-n positions support weight 1, so there are n! transporter triples. For an edge (i,j), define its false world by the condition `pi(i) != j`. A set B of false worlds is **blocking** when no permutation satisfies all its conditions; it is *minimal* when every proper subset of B is consistent.

## Classification theorem

**Theorem.** For n >= 2, the minimal blocking sets B are precisely the complete rectangles `S × T`, where S is a nonempty subset of rows, T a nonempty subset of columns, and `|S|+|T|=n+1`. Such a blocker has `|S||T|` false worlds. The largest possible minimal blocker has

    floor((n+1)^2 / 4)

worlds, and the smallest has n worlds.

**Proof.** Forbid exactly the edges B in the complete bipartite graph. Hall's theorem says the residual graph has no perfect matching exactly when some row set S has fewer than |S| neighboring columns. Let T be all columns with no residual edge from S. Then `S × T ⊆ B` and `|T|=n−|N(S)|>=n−|S|+1`. The rectangle `S × T` alone already blocks every matching, so minimality forces `B=S × T`. If the inequality were strict, restoring one forbidden edge would add at most one neighbor to S and still leave a Hall deficiency; minimality therefore forces `|S|+|T|=n+1`.

Conversely suppose `B=S × T` and `|S|+|T|=n+1`. Rows in S have only the n−|T|=|S|−1 columns outside T available, so B blocks all perfect matchings. Restore any one edge `(s,t)` of B. Match s to t, match the other |S|−1 rows of S bijectively to the |S|−1 columns outside T, and match the remaining n−|S| rows bijectively to the remaining |T|−1=n−|S| columns of T. This gives a perfect matching. Hence every removed prohibition restores consistency, so B is minimal. Its cardinality is `r(n+1−r)` with r=|S|, maximized at the integers nearest `(n+1)/2` and minimized at r = 1 or r = n.

After removing exactly one prohibition `(s,t)` from a minimal blocker, the number of compatible transporter triples is precisely `(|S|−1)!(|T|−1)!`: the restored edge is forced, then the two remaining complete bipartite blocks are matched independently. In particular every proper subset of B is consistent, but the full set is not.

For n = 3, take S=T={1,2}. The four forbidden positions form the upper-left two-by-two block. Each three of the four false worlds coexist in exactly one transporter triple; all four close the world. For n = 4, choosing |S|=2 and |T|=3 gives six minimally inconsistent false worlds. The maximal order grows quadratically, while the companion positive-edge commitment construction has maximal minimal contradiction size n−1 for n >= 3.

## Sharp depth for arbitrary binary supports

**Corollary.** Let A be any n-by-n zero-one support matrix, n >= 2. If every subfamily of at most `floor((n+1)^2/4)` false-edge worlds, including the empty subfamily, has a compatible supported transporter triple, then the whole family does. The threshold is sharp over support matrices, already for the full matrix.

**Proof.** Suppose a false-world family is inconsistent and choose an inclusion-minimal blocking subfamily B. The empty-family hypothesis makes B nonempty. In the graph A\B, choose a Hall-deficient row set S of size r, and let T be the complement of its neighbor set. Every A-edge in S×T must lie in B. Conversely, if some b in B were outside S×T, restoring b would not change the deficient neighbor set, contradicting minimality. Thus B consists exactly of the A-edges in S×T. Restoring any one b in B can add at most one neighbor to S; because the restored graph has a perfect matching, the original neighbor set must have had exactly r−1 columns. Hence `|T|=n−r+1` and `|B|<=r(n−r+1)<=floor((n+1)^2/4)`. The complete-support rectangle at balanced r attains equality. Therefore testing every crossing up to that depth is sufficient, and no smaller universal depth works.

## Crossing after true commitments

Fix f pairwise disjoint true edges F in the full n-by-n support, and put m=n−f. A false predicate forbidding an edge of F is inconsistent by itself. A false predicate on any other edge touching a row or column already used by F is automatically satisfied. All remaining false predicates concern the unused m-by-m complete bipartite graph.

For m >= 1, after discarding the automatically satisfied predicates, every inclusion-minimal inconsistent false-world family conditional on F is either a singleton forbidding one of the pinned edges, or a rectangle S×T inside the unused block with `|S|+|T|=m+1`. Consequently its largest possible size is `floor((m+1)^2/4)`. For m = 0, only the pinned-edge singleton contradictions remain.

**Proof.** Every permutation satisfying F is uniquely obtained by adjoining F to a permutation of the unused rows and columns. A forbidden pinned edge defeats every extension; a forbidden other edge incident to F defeats none. The residual false predicates are exactly the complete-support problem of the classification theorem when m >= 2. When m=1, the sole residual edge is itself the only blocker. The balanced rectangle gives the maximum for every m >= 1.

The same numerical upper bound holds for an arbitrary support matrix A, provided the true commitments F are compatible before adding false conditions. After pinning F, apply the arbitrary-support corollary to its m-by-m residual matrix. Thus testing every subfamily of at most `floor((m+1)^2/4)` false predicates suffices for m >= 1; the complete-support residual rectangle shows this depth is sharp over all supports. For m = 0, the pinned permutation is unique and each false predicate can be checked individually.

## Sharp depth for arbitrary mixtures of true and false worlds

**Theorem.** Fix n >= 2 and any binary support matrix A. If every subfamily of at most `h(n)=floor((n+1)^2/4)` edge worlds, each independently chosen to be true or false, has a supported transporter triple in common, then the entire family has one. This universal depth is sharp for every n.

**Proof.** Suppose the full conjunction is inconsistent and choose a minimal inconsistent subfamily W. Write F for its true predicates and B for its false predicates. If F alone is inconsistent, minimality makes B empty. A minimal inconsistent F has at most `max(2,n−1)` edges: an unsupported edge gives a singleton obstruction; shared rows or columns give a two-edge obstruction; otherwise its edges are disjoint, and n disjoint supported edges themselves make a perfect matching, so a minimal obstruction has at most n−1 edges. This is at most h(n).

If F is consistent, every edge in B is essential conditional on F. A false predicate forbidding a pinned edge would contradict that true predicate by itself, making |W|=2. Other false predicates touching pinned rows or columns are vacuous and cannot belong to W. Otherwise B is a minimal blocker in the residual m-by-m support, where m=n−|F|>=1. The arbitrary-support Hall bound gives `|B|<=h(m)`, so `|W|<=|F|+h(m)<=h(n)`; the last inequality follows because h(t+1)−h(t)>=1 for every integer t>=1. The case m = 0 has only the already-treated pinned-edge contradiction. Thus every inconsistent conjunction has an inconsistent subfamily of at most h(n) worlds. The balanced rectangular false-only blocker in the full support has exactly h(n) worlds and every proper subset is consistent, proving sharpness.

## Scope and prior work

These are self-contained informal proofs of the complete-bipartite blocker classification and crossing-depth bounds for arbitrary support and signed predicates. The graph-theoretic object is the established *minimal perfect-matching blocker*: [Boros, Elbassioni and Gurvich, *Transversal hypergraphs to perfect matchings in bipartite graphs: Characterization and generation algorithms*](https://onlinelibrary.wiley.com/doi/abs/10.1002/jgt.20180), *Journal of Graph Theory* 53 (2006), 209–232, characterize such blockers more generally. The tensor-world interpretation does not claim a new blocker classification or a Lean kernel verification.
