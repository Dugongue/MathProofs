# Uniform recognition of generalized Paley and Van Lint–Schrijver graphs

There is an absolute effective constant \(C\) with the following property. Let \(q\) be a prime power, let \(k\ge2\) divide \(q-1\), and assume \(-1\) lies in the multiplicative subgroup \(D\) of index \(k\) in \(\mathbb F_q^\times\). If \(q\ge Ck^{10}\), then the additive Cayley graph with connection set \(D\) has a discrete coherent configuration after individualizing at most three vertices. This gives a deterministic polynomial-time algorithm, uniform in \(q,k\), to recognize it and construct an isomorphism from the model to any raw input graph that belongs to the model.

In particular, the algorithm recognizes every Van Lint–Schrijver graph and its complement, with no bound on the index. It decides isomorphism with an arbitrary second graph when one input is promised to be in this family. This treats the unbounded-index Van Lint–Schrijver family in Grochow–Urisman's Open Question 1.9. The proof replaces the full inclusion–exclusion estimate in Ponomarenko's fixed-index recognition argument by a fixed-order lower bound. [Grochow–Urisman, §1.3](https://arxiv.org/html/2606.26244v2#S1.SS3) · [Ponomarenko, Theorem 1.2 and Lemmas 4.2, 5.1](https://arxiv.org/html/2511.18304v1) · [Muzychuk, Proposition 1 and Theorem 3](https://arxiv.org/html/2005.05563)

## Uniform estimates for distinguishing pairs

Write \(X\) for the graph and \(\Delta=N_X(0)=D\). Let \(A_{\beta,\gamma}\) be the vertices of \(\Delta\) adjacent to exactly one of the distinct nonzero vertices \(\beta,\gamma\). Put
\[
s=\frac{2(k-1)}{k^2}.
\]
For any \(j\le4\) disjoint pairs of nonzero vertices, Ponomarenko's Lemma 4.2 gives
\[
\left|\left|\bigcap_{i=1}^j A_{\beta_i,\gamma_i}\right|
-\frac{q}{k}s^j\right|
\le 2^j(2j+1)2^{j^2}\sqrt q.
\]
To apply the lemma, choose the adjacent endpoint in every pair, giving \(2^j\) disjoint patterns. In each pattern there are \(j+1\) membership equations of the form \((x-a)^{(q-1)/k}=1\), including membership in \(D\) at shift zero, and \(j\) inequalities of the same form. All \(2j+1\) shifts are distinct. The count per pattern has main term \(q k^{-j-1}(1-1/k)^j\). The bound follows by adding the errors of the mutually exclusive patterns. The equations and inequalities also treat \(x=a\) correctly, since the graph has no loops.

Allow the constant \(B=9\cdot 2^{20}\) in all four estimates. For \(j=1\), the main term is at least \(q/k^2\). For \(q\ge(200B)^2 k^{10}\) the estimate is therefore positive, so the neighborhoods in \(\Delta\) distinguish every pair of distinct nonzero vertices outside \(\Delta\).

Now suppose \(k\ge64\), and start with any \(k\) disjoint pairs in \(\Delta\). Keep \(t=\lfloor k/2\rfloor\) of the pairs, and apply the four-term Bonferroni lower bound to the union of their sets of distinguishing vertices. Its main term in units of \(q/k\) is
\[
t s-\binom t2s^2+\binom t3s^3-\binom t4s^4.
\]
Set \(a=ts\). Since \(0.96\le a\le1\) and \(s\le1/32\), this expression is at least
\[
a-\frac{a^2}{2}+\frac{a(a-s)(a-2s)}{6}-\frac{a^4}{24}
>0.55 .
\]
There are at most \(4k^4\) intersection terms. Their total absolute error is at most \(4B k^4\sqrt q\), which is at most \((q/k)/50\) under the displayed threshold. Consequently more than half of \(\Delta\) distinguish at least one of the retained pairs, and therefore also at least one of the original \(k\) pairs. The bound is uniform in the index. For \(2\le k<64\), take \(C\) larger, if needed, so that the explicit bounds in Ponomarenko's Remark 5.2 ensure both conclusions. Only an absolute finite list of indices is involved in choosing this constant.

## Three marked vertices and identification

Multiplication by \(D\) acts regularly on \(\Delta\), so \(X[\Delta]\) is a circulant. If it were nonnormal, Ponomarenko's Lemma 3.2 would provide an automorphism \(f\) of it fixing at least half and at most two thirds of \(\Delta\). In its nontrivial cycles, choose disjoint pairs \(\{x,f(x)\}\) by taking alternating consecutive vertices until no further such pair on the cycle can be added. A cycle of length \(\ell\ge2\) supplies \(\lfloor\ell/2\rfloor\ge\ell/3\) pairs. Hence there are at least \(|\Delta|/9\) pairs and, under our threshold, at least \(k\). None can be distinguished by a point fixed by \(f\). The uniform bound shows that more than half of \(\Delta\) distinguish some pair, a contradiction. Thus the local circulant is normal.

By Ponomarenko's Lemma 3.1, the coherent configuration of this normal circulant becomes discrete after marking two vertices \(a,b\) of \(\Delta\). In the coherent configuration of \(X\) extended by \(0,a,b\), the set \(\Delta\) is a union of fibers because \(0\) is marked. Its induced configuration refines the two-point extension on \(X[\Delta]\) and therefore is discrete. Every nonzero vertex outside \(\Delta\) is distinguished from all others outside \(\Delta\) by its adjacency signature into the now individually determined \(\Delta\). Coherence with singleton fibers separates vertices with different signatures. Thus the full three-point extension is discrete. This is the concluding argument of Ponomarenko's Theorem 1.2 with the two uniform estimates substituted for its fixed-index bounds. [Ponomarenko, Lemmas 3.1, 3.2 and §6.3](https://arxiv.org/html/2511.18304v1)

To implement the algorithm, build the explicit field model and check all triples of marked vertices by ordinary stable two-dimensional Weisfeiler–Leman refinement. On the model, a triple yielding singleton vertex fibers exists. Mark each possible ordered triple of an arbitrary candidate of the same size and compare its stable colors to those of the chosen marked model, using simultaneous color names. When both have the same singleton vertex colors, match by colors and verify the full adjacency matrices. An existing isomorphism takes the marked model triple to one that is tried. Every accepting test exhibits a genuine isomorphism. The field model can be constructed in time polynomial in \(q\) by enumerating monic polynomials of the required extension degree and checking irreducibility. Generating adjacency uses just the subgroup test \(x^{(q-1)/k}=1\). All enumerations have fixed polynomial exponents.

## All Van Lint–Schrijver indices

The Van Lint–Schrijver parameters have prime index \(k\), prime characteristic \(p\) of multiplicative order \(k-1\) modulo \(k\), and \(q=p^{(k-1)r}\) for a positive integer \(r\). Therefore \(q\ge2^{k-1}\), and this exceeds \(Ck^{10}\) whenever \(k\) exceeds an absolute constant. For the remaining finitely many possible indices, all graph orders failing \(q\ge Ck^{10}\) lie in an absolute finite range. Compare these bounded orders with their explicit models directly. Thus a single uniform polynomial-time algorithm handles the entire family. It can enumerate the admissible candidate parameters at a given order and it can apply the same test to complements. The full one-dimensional affine rank-three classification has a further Peisert family, whose connection set is a union of two cosets rather than a subgroup. The present proof gives the arbitrary-input comparison for the Van Lint–Schrijver and Paley families in that classification. [Muzychuk, Proposition 1 and Theorem 3](https://arxiv.org/html/2005.05563)

The estimates and algorithms here are written proofs.
