# Affine covers and projected quadratic systems

Let \(S\subseteq\mathbb F_2^n\). Write \(w(S)\) for the least number of affine flats contained in \(S\) whose union is \(S\), with \(w(\varnothing)=0\). A projected quadratic presentation consists of a finite system of degree-at-most-two equations in \((x,u)\in\mathbb F_2^n\times\mathbb F_2^h\) whose common-zero set projects onto \(S\). The auxiliary dimension \(h\) is arbitrary. Its simultaneous isotropic codimension is the smallest codimension of a linear subspace on which all the polar forms vanish. Its generic polar rank is the rank of the pencil of polar forms over an independent indeterminate for each equation.

## Exact characterization

**Theorem.** The minimum simultaneous isotropic codimension over all projected quadratic presentations of \(S\) is
\[
   b(S)=\left\lceil\log_2\max(1,w(S))\right\rceil.
\]
If \(r(S)\) is the minimum generic polar rank over the same presentations, then \(b(S)\le r(S)\le 2b(S)\). An explicit cover by \(w>0\) flats with a total of \(L\) affine defining equations gives a presentation with \(k=\lceil\log_2 w\rceil\) selector coordinates and \(O(k(L+w))\) auxiliary coordinates and equations when \(k\ge1\). When \(k=0\), the flat itself has a linear presentation.

**Proof.** Fix a presentation and a common isotropic subspace \(W\) of codimension \(k\). On a coset of \(W\), the restrictions of each quadratic equation are affine functions over \(\mathbb F_2\). This follows by writing \(q(v+w)=q(v)+q(w)+q(0)+B_q(v,w)\) and observing that \(q|_W-q(0)\) is additive when \(B_q|_{W\times W}=0\). The zero set on the coset is empty or affine. A linear projection of a nonempty affine set is affine. Project all \(2^k\) cosets to obtain a cover of \(S\), hence \(w(S)\le 2^k\).

Conversely, assign each flat in a minimum cover a distinct selector value \(a\) in \(\mathbb F_2^k\). In a valid selector branch impose each affine defining equation \(f(x)=0\) of its flat by requiring \(f(x)I_a(s)=0\), where \(I_a(s)=\prod_{j=1}^k(1+s_j+a_j)\). Introduce a chain of auxiliary coordinates with \(v_1=f(x)(1+s_1+a_1)\) and \(v_j=v_{j-1}(1+s_j+a_j)\) for \(2\le j\le k\), then impose \(v_k=0\). Each step is a quadratic equation, and the chain is uniquely determined by \((x,s)\). For each unused selector value use the same chain with \(f=1\) and again impose \(v_k=0\). Every quadratic monomial in the system touches a selector coordinate, so the subspace where selector coordinates vanish is common isotropic of codimension \(k\). The case \(S=\varnothing\) uses the constant contradiction \(1=0\).

For any individual quadratic presentation of \(S\), the radical elimination theorem gives a simultaneous isotropic subspace of codimension at most the generic polar rank. Conversely, a common isotropic subspace of codimension \(k\) puts the generic pencil in block form with a zero lower-right block and first block of size \(k\), giving rank at most \(2k\). Apply these statements to a minimum-rank presentation and to the selector construction, respectively. \(\square\)

A version over any fixed finite field \(\mathbb F_q\) holds for the minimum codimension with \(\lceil\log_q\max(1,w(S))\rceil\) whenever \(q\) is odd and \(w(S)\) counts \(\mathbb F_q\)-affine flats. The lower bound again follows by restricting quadratics to cosets. For the upper bound, the selector indicator can be built from the factors \(1-(s_j-a_j)^{q-1}\). Compute powers incrementally with equations \(v_{\ell+1}=(s_j-a_j)v_\ell\) using inputs \(v_0=1\). To avoid multiplying two auxiliary coordinates, carry the previous running product \(r\) through this same power chain starting at \(v_0=r\), then impose \(r_{\rm next}=r-v_{q-1}\). All quadratic monomials still touch selectors. Start at \(r=f(x)\) for a flat equation, or \(r=1\) for an unused branch. In characteristic two over an extension of \(\mathbb F_2\), restrictions can instead be viewed as \(\mathbb F_2\)-affine. The Boolean case uses the same field for the two affine structures.

## Three explicit applications

### Independent positive OR clauses

Write \(T=\{01,10,11\}\) and consider \(T^m\). Each affine flat contained in \(T^m\) projects to a flat of size at most two in each block, and is hence of size at most \(2^m\). This gives \(w(T^m)\ge (3/2)^m\). Every product of two-point subsets of \(T\) is an affine flat. Choose each block's two-point set independently and uniformly. Each point lies in the resulting box with probability \((2/3)^m\). A union bound applied to \(\lceil(m\log 3+1)(3/2)^m\rceil\) independent boxes gives positive probability of covering every point. Consequently
\[
b(T^m)=m\log_2(3/2)+O(\log(m+1)).
\]

The exact cover problem here is the total domination problem in \(K_3^{\times m}\) under the categorical product convention. Each flat in \(T^m\) is contained in a product of two-point sets by extending each nonempty projected singleton. A box indexed by the omitted symbols consists exactly of the vertices that differ from those symbols in every coordinate, which is the open neighborhood of its index vertex. Independent-OR cover growth therefore applies even to quadratic encodings with unrestricted auxiliary dimension and ensures a linear minimum generic polar rank for this easy satisfiability family.

### Sharpness of the lower rank coefficient

Let \(H\subseteq\mathbb F_2^6\) be the graph of \((x,y,z)\mapsto(xy,xz,yz)\). An affine flat in \(H\) has dimension at most one. Indeed, projection onto \((x,y,z)\) is injective on the graph. For two projected independent directions \(u,v\), the vector of mixed second differences of the three outputs is \((u_iv_j+u_jv_i)_{i<j}\), nonzero by independence. Affine restrictions would make those mixed differences zero. For \(H^m\), a flat has size at most \(2^m\) by projection onto each block. There is a cover by \(4^m\) affine flats by partitioning each \(H\) into four pairs. This shows \(w(H^m)=4^m\), hence \(b(H^m)=2m\). The graph equations give a block-diagonal polar pencil with one nonzero \(3\times3\) alternating block per copy on the input coordinates. Its generic rank is \(2m\), so \(r(H^m)=b(H^m)\).

### Sharpness of the upper rank coefficient

Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). The graph \(A\) has no two-dimensional affine flat, since a two-dimensional such flat would be all of \(A\) and the AND function is nonlinear. Two affine lines give a cover by pairing the four points. Thus \(b(A)=1\), and the parity of the rank of an alternating matrix gives \(r(A)\ge2\). The natural graph equation attains \(r(A)=2\). The same block projection and pairing argument shows \(w(A^m)=2^m\) and \(b(A^m)=m\).

**Proposition.** \(r(A^2)=4\).

**Proof.** In any hypothetical presentation of generic polar rank two, the nonzero polar forms are decomposable alternating forms. A nonzero form of rank two is \(f\wedge g\) for independent covectors \(f,g\), whose span is its two-dimensional support plane. Any two distinct support planes must meet in a line, since forms with disjoint support planes have sum of rank four. Rank at each binary specialization is at most the generic rank by polynomial minors.

A pairwise-intersecting family of distinct support planes either has a common line or is contained in a common three-dimensional covector space. In fact, take distinct \(P,Q\), write \(\ell=P\cap Q\) and \(E=P+Q\), and suppose another plane \(L\) omits \(\ell\). Its intersection lines with \(P\) and \(Q\) are distinct, so \(L\subseteq E\). All other planes omitting \(\ell\) are contained in \(E\) by the same argument. A remaining plane containing \(\ell\) meets \(L\) in a line different from \(\ell\), so is also contained in \(E\). A family with at most one distinct plane falls in the common-line case.

If there is a common line spanned by \(f\), all forms vanish on \(\ker f\) and the cover has at most two members. However \(w(A^2)=4\). In the second case choose three coordinates that span \(E\). Quadratic terms only involve those three coordinates, after simplifying on Boolean points. Thus at a fixed value of those coordinates the remaining equations are affine, and their coefficient matrix in the remaining variables is independent of the fixed values. Projecting each nonempty branch produces a coset of the same linear space \(V\) in the visible variables. Consequently every element of \(V\) is a translation stabilizing the union \(A^2\).

For an arbitrary block, a translation \((a,b,c)\) stabilizes the AND graph only if \(c=ay+bx+ab\) for all \(x,y\). This forces \(a=b=c=0\), hence the product graph also has trivial translation stabilizer. It follows that \(V=0\). Each of the at most eight possible values of the three fixed coordinates gives at most one visible point, but \(|A^2|=16\). The natural equations attain rank four. \(\square\)


**Conjecture.** For all \(m\ge1\), \(r(A^m)=2m\). A counterexample is a projected quadratic presentation of the simultaneous graph of \(m\) independent AND gates with generic polar rank less than \(2m\), with any finite number of auxiliaries allowed. The case $m=2$ is proved above. For arbitrary $m$, the general bounds give \(2\lceil m/2\rceil\le r(A^m)\le 2m\). Together with the case of \(H^m\), the conjecture asks whether two graph families with exact affine-cover rates can attain opposite endpoints in the general rank inequality as \(m\) grows.

## Scope

The theorem concerns the complete set of visible satisfying assignments. A plain SAT decider may exploit equisatisfiable transformations that retain only nonemptiness. The exact characterization identifies what a logarithmic-rank assignment-preserving quadratic encoding buys: a polynomial-size disjunction of explicitly solvable affine systems and exact witness recovery. Independent ORs draw the distinction even for a problem with a direct linear-time decision algorithm.

Affine-cover complexity is the DNF-of-parities term-count measure under the convention of arbitrary affine flats. The use of that measure and the categorical-product covering problem have prior literature. The characterization above is given with a complete informal proof. Priority of its exact quadratic-encoding formulation has not been established.

- [Lower Bounds Beyond DNF of Parities, ITCS 2026](https://drops.dagstuhl.de/storage/00lipics/lipics-vol362-itcs2026/html/LIPIcs.ITCS.2026.112/LIPIcs.ITCS.2026.112.html)
- [Defant and Iyer, Domination and Upper Domination of Direct Product Graphs](https://arxiv.org/abs/1708.01305)
- [Burcroff, Domination Parameters of the Direct Product of Graphs](https://arxiv.org/abs/1908.02445)

