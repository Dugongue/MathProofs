# Full-order ternary affine polar decoding and switching

Let \(V=\mathbb F_3^d\), \(M=3^d\), and let \(Q\) be a nondegenerate quadratic form. Its affine polar graph joins distinct \(x,y\) when \(Q(x-y)=0\). A labeled model is any placement of \(V\) on the given set of labels. The distance of two labeled graphs is the maximum, over vertices, of the number of incident adjacencies on which they differ. The complementary convention gives the same distance.

**Theorem.** There is a deterministic polynomial-time algorithm recovering the labeled adjacency of a ternary affine polar graph at full vertex order when the maximum incident error is
\[
 e<\frac{4M}{81}-\frac{14}{27}\sqrt M.
\]
The algorithm uses only the noisy adjacency and does not need the form or the error count. At even dimension \(d\ge10\), the reconstructed adjacency also yields exact affine coordinates up to similarity. In particular the minimum distance between distinct labeled split models is at least \(8M/81-(28/27)\sqrt M\).

For all even \(d\ge6\) there are explicit distinct split models with distance at most \((2/9+o(1))M\). There is a corresponding ambiguity at \((1/9+o(1))M\) incident flips. The sharp leading constant for arbitrary labeled placements lies between the two distance bounds.

When both models use the same fixed affine coordinates and only the split form varies, the minimum distance is \((8/27+o(1))M\), attained to leading order by an explicit pair at distance exactly \(8M/27\). This is a different restriction on the permitted relabeling.

The parity test below improves the previous full-order ternary decoding bound \(e\le M/648\) in the asymptotic regime. The earlier algorithm handles erasures and supplies an exact-coordinate decoder once labeled adjacencies have been corrected. [Earlier ternary decoder](https://github.com/Dugongue/MathProofs/blob/b02bc488e1ae0b5316d74496f3c35cbc1a10d9f8/GrochowUniverseFourthRound/TernaryAffinePolarDecoding.md) · [Grochow–Urisman, Question 1.9](https://arxiv.org/html/2606.26244v2#S1.SS3)

## Parity of three neighborhoods

For this calculation complete each neighborhood with its own vertex, so that \(A_x(y)=\mathbf1_{Q(y-x)=0}\), also at \(y=x\). Add these diagonal ones to the observed graph as well. For three distinct labels \(x_0,x_1,x_2\), let \(P(x_0,x_1,x_2)\) be the number of labels \(y\) for which an odd number of the three rows have a one at \(y\). In a clean model,
\[
\left|P(x_0,x_1,x_2)-M\pi(x_0,x_1,x_2)\right|\le\frac{14}{9}\sqrt M ,
\]
where the three possible values of \(\pi\) are

| Geometry of the triple | \(\pi\) |
|---|---:|
| Collinear on a singular line | \(7/9\) |
| Affinely independent | \(13/27\) |
| Collinear on a nonsingular line | \(1/3\) |

Here a line is singular when the quadratic form vanishes on its direction. To prove the estimate, write \(u=y-x_0\), \(v=x_1-x_0\), \(w=x_2-x_0\), and let \(B\) be the polar bilinear form. The three row bits test the zeros of
\[
 Q(u),\qquad Q(u)-B(v,u)+Q(v),\qquad
 Q(u)-B(w,u)+Q(w).
\]
Replace \(Q(u)\) by an independent uniform \(T\in\mathbb F_3\), keeping the joint distribution of the linear terms unchanged. The parity probabilities of this surrogate model give the table. If \(v,w\) are independent the three values are independent uniform elements of \(\mathbb F_3\), giving odd probability \((1-(1/3)^3)/2=13/27\). If collinear, \(w=-v\). With \(L=-B(v,u)\) uniform, the values are \(T,T+L+C,T-L+C\) for \(C=Q(v)\). If \(C=0\), the values are all equal when \(L=0\) and all different otherwise. The odd probability is \((1/3)(1/3)+(2/3)=7/9\). If \(C\ne0\), exactly two values agree and the third differs for each value of \(L\). Only the singleton value gives odd parity, with probability \(1/3\).

To bound the replacement error, write \(\omega=\exp(2\pi i/3)\) and
\[
 h(z)=1-2\mathbf1_{z=0}=\frac13-\frac23(\omega^z+\omega^{-z}).
\]
The parity sign is the product of the three \(h\)-values. In its expansion the terms whose coefficient of \(Q(u)\) is zero have identical expectations in the two models. The other terms vanish in the surrogate model, while the original averages are normalized character sums of a nondegenerate quadratic plus a linear term. Each has modulus \(M^{-1/2}\). Indeed, on squaring a character sum's absolute value and grouping by the difference of the two arguments, the sum over the second argument cancels unless the difference pairs to zero with every vector. Nondegeneracy leaves only the zero difference. The full sum of absolute coefficient weights is \(125/27\). Those whose three indices sum to zero have weight \(41/27\), contributed by the all-zero index, the six permutations of \(0,1,-1\), and the two nonzero constant triples. Passage from sign to parity divides their difference by two and gives the claimed bound.

## Deterministic reconstruction and the distance lower bound

At most \(3e\) coordinates of a triple's parity word can change under the incident-error promise. The threshold \(17M/27\) therefore identifies exactly the singular-line triples whenever \(3e+(14/9)\sqrt M<4M/27\). Every edge is one of the three pairs on a singular line, since two distinct vertices \(x,y\) with \(Q(y-x)=0\) have third line point \(-x-y\), distinct from both. Conversely every pair on a singular line is an edge. The algorithm enumerates all triples, computes their parity counts, and marks all pairs belonging to the selected triples. This costs \(O(M^4)\) bit operations before the exact-coordinate reconstruction. For full model recovery in the stated range, apply the earlier error-free ternary decoder to the corrected adjacency. On arbitrary input one can verify the output by testing the desired quadratic type and recomputing the maximum incident deviations from the observation.

For two different labeled models, some triple is a singular line in one and fails to be a singular line in the other, since the singular-line relation determines all edges. Its parity counts differ by at least \(8M/27-(28/9)\sqrt M\). If the distance of the two graphs is \(\Delta\), then its parity count changes by at most \(3\Delta\). This proves the distance lower bound using nondegeneracy.

## A balanced reflection gives ambiguous observations

For split \(Q\) in even dimension write
\[
 V=\mathbb F_3\oplus W_0\oplus W_1,\qquad
 Q(t,a,b)=t^2+Q_0(a)+Q_1(b).
\]
Take \(t\) as one of the two diagonalized coordinates of a hyperbolic pair and let \(W_0\) consist of \(k/2\) whole hyperbolic pairs from its orthogonal complement. Here \(k=2\lfloor(d-2)/4\rfloor\), and \(r=d-k-1\) is the dimension of the nondegenerate space \(W_1\). Partition \(W_0\) into two sets of sizes \(\lfloor3^k/2\rfloor\) and \(\lceil3^k/2\rceil\) by any fixed enumeration, and use signs \(\epsilon(a)\in\{1,-1\}\) on the two parts. Compare the original placement with that given by the involution
\[
 F(t,a,b)=(\epsilon(a)t,a,b).
\]
Both models use the same split form. They can disagree only between opposite colors with both \(t,t'\) nonzero. For such a pair, the change in the norm of the difference is \(4tt'=tt'\ne0\) in \(\mathbb F_3\): the change replaces \((t-t')^2\) by \((t+t')^2\). For a fixed source and fixed \(t',a'\), the difference becomes a disagreement precisely when \(Q_1(b-b')\) belongs to a set of two distinct values. The same quadratic character sum bound gives at most \((2/3)3^r+(4/3)3^{r/2}\) such values of \(b'\). A fixed row has at most two \(t'\)'s and at most \(\lceil3^k/2\rceil\) opposite-color fibers. Thus
\[
 \Delta\le 2\lceil3^k/2\rceil\left(\frac23\,3^r+\frac43\,3^{r/2}\right)
 = (2/9+o(1))M .
\]
Both colors occur, and for \(r\ge3\) every norm value occurs by the same bound, so the two labeled adjacencies differ.

Their disagreement graph is bipartite by the two colors. Its edge set has a two-coloring whose two color degrees at any vertex differ by at most one. One construction adds a dummy vertex on each side and joins each odd-degree vertex to the opposite dummy. If necessary join the two dummies to make both degrees even, using parity of the edge count on each side. Split the augmented edges along alternating even Euler circuits, then remove the dummy edges. Taking one model's entries on the first edge color, the other model's on the second, and the common entries elsewhere gives an observation within \(\lceil\Delta/2\rceil\) of both models.

## Distance when the affine coordinate chart is fixed

Let \(Q,Q'\) be nondegenerate quadratic forms whose graphs on the same chart differ. The difference of two nonedge bits at \(v\) is \(Q(v)^2-Q'(v)^2\) in \(\mathbb F_3\). Thus the disagreement set of differences is
\[
 \{v:(Q-Q')(v)\ne0,\ (Q+Q')(v)\ne0\}.
\]
Both \(Q-Q'\) and \(Q+Q'\) are nonzero and their polar ranks sum to at least \(d\), since their sum is the nondegenerate \(2Q\). If both ranks are at least \(d/4\), their joint value distribution is within \(O(3^{-d/8})\) of uniform in each cell. Character orthogonality proves this because over \(\mathbb F_3\) all the nonzero linear combinations of these two forms are scalar multiples of \(Q,Q',Q-Q',Q+Q'\). The resulting distance is \(M(4/9+O(3^{-d/8}))\).

Otherwise let \(D\) be the lower-rank form and let \(s<d/4\) be its rank. In coordinates adapted to its radical, fix the \(s\) active variables. The other form has rank at least \(d-s\) in the whole space and at least \(d-3s>d/4\) on the resulting affine fiber, since a codimension-\(s\) restriction can decrease rank by at most \(2s\). Its nonzero values therefore occupy a fraction \(2/3+O(3^{-d/8})\) of each such fiber, from the character sum estimate on an affine restriction. Any nonzero homogeneous quadratic over \(\mathbb F_3\) is nonzero on at least a fraction \(4/9\) of the points. Rank one gives \(2/3\) directly, and rank \(s\ge2\) has zero fraction at most \(1/3+(2/3)3^{-s/2}\le5/9\). The disagreement proportion is at least \(8/27-O(3^{-d/8})\).

For attainment, in split coordinates \(Q=\sum_i a_i b_i\), set \(Q'=Q+a_1a_2\). This is split by the substitution \(b_1\mapsto b_1+a_2\). The added term is nonzero on the fraction \(4/9\) of vectors with \(a_1,a_2\ne0\). On each such fiber \(Q\) is uniform by varying \(b_1\), so the two graphs disagree on exactly the fraction \(2/3\) of that fiber. The resulting distance is \(8M/27\) in every even \(d\ge4\). In the fixed chart each disagreement row has the same count, by translation.

These results have written proofs. The accompanying finite replay checks the parity identity, the reflection's disagreement counts, and the fixed-chart witness. [Exact replay](check_polar.py)
