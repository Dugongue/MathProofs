# One prescribed value per edge: crossovers with extension problems, curves on surfaces and intersection forms

Throughout, PAIR(B) is the problem of `OneValueIntegralPairings/Scalar.md`: for a fixed bilinear map \(B:\mathbb Z^m\times\mathbb Z^n\to\mathbb Z\), the input is a finite bipartite graph \(G=(L\sqcup R,E)\) with binary integer edge labels \(c_e\), and the question is whether there are integral vectors \(u_i\) (\(i\in L\)), \(v_j\) (\(j\in R\)) with \(B(u_i,v_j)=c_{ij}\) on every edge. We use its Theorem 1 (the *base trichotomy*): with \(r\) the rational rank of \(B\), PAIR(B) is in P for \(r\le1\), NP-complete for \(r=2\), and c.e.-complete for \(r\ge3\). PAIR(B) is unchanged by independent unimodular base changes on the two sides and by deleting radicals (`OneValueIntegralPairings/Scalar.md`, "Smith coordinates and a fixed frame"). Complexity statements use binary labels and polynomial-time many-one reductions; c.e.-completeness is under computable many-one reductions.

---

## Result 1. Sphere-graph extension problems are exactly one-value Whitehead pairing problems

**Status: PROVED (self-audited).**

### Setting

Fix \(k\ge2\), a finite simply connected \((k-1)\)-connected simplicial complex \(Y\), and a class \(w\in\pi_{2k-1}(Y)\), represented by a fixed simplicial map \(f_w:S_0\to Y\) from a fixed triangulated \((2k-1)\)-sphere \(S_0\) (simplicial approximation). Write
\[
\beta:\pi_k(Y)\times\pi_k(Y)\to\pi_{2k-1}(Y),\qquad \beta(u,v)=[u,v]
\]
for the first Whitehead pairing. It is bilinear because \(k\ge2\) (Whitehead, *Elements of Homotopy Theory*, Ch. X §7; quoted, not reread), and \([v,u]=(-1)^{k}[u,v]\) since \((-1)^{k\cdot k}=(-1)^k\).

**The sphere-graph pair.** Given a labelled bipartite graph \((G,c)\), let \(T\) exceed the bit length of every label. Build a CW pair \((X_{G,c},A)\), \(A=S_0\) with basepoint \(*\), as follows.

1. One \(k\)-sphere \(S^k_v\) for each vertex \(v\in L\sqcup R\), and \((2k-1)\)-spheres \(S_1,\dots,S_T\), all wedged to \(S_0\) at \(*\). Write \(\iota_v,\iota_t\) for the inclusions.
2. *Doubling cells.* For \(0\le t<T\), a \(2k\)-cell attached by \(\iota_{t+1}-2\iota_t\).
3. *Partial sums.* For an edge \(e\) with \(|c_e|=\sum_{l=1}^{s}2^{t_l}\) (\(t_1<\dots<t_s\)), further \((2k-1)\)-spheres \(P_{e,1},\dots,P_{e,s}\) wedged at \(*\), with \(2k\)-cells attached by \(\iota_{P_{e,1}}-\iota_{t_1}\) and \(\iota_{P_{e,l}}-\iota_{P_{e,l-1}}-\iota_{t_l}\) for \(2\le l\le s\).
4. *Edge cells.* For each edge \(e=ij\), one \(2k\)-cell attached by \([\iota_i,\iota_j]-\operatorname{sgn}(c_e)\,\iota_{P_{e,s}}\) (just \([\iota_i,\iota_j]\) if \(c_e=0\)).

Every attaching map is a sum of at most three terms, each a Whitehead product of two bottom \(k\)-spheres or a \(\pm\)identity of a \((2k-1)\)-sphere. Each therefore has one of finitely many constant-size simplicial templates (a pinch of a triangulated \((2k-1)\)-sphere followed by the standard Whitehead attaching map \(\partial(\Delta^k\times\Delta^k)\to S^k\vee S^k\) or by identity maps), as in `Top10CrossoverProofs/UniversalRelativeMappingSchemes.md`. Coning off each template gives a simplicial pair of size \(O((|E|+1)T)\), computable in polynomial time, with \(f_w\) on \(A\).

Let SGEXT\((Y,w)\) be the extension problem for \(f_w\) restricted to these pairs, that is, the input is \((G,c)\).

### Lemma 1.1 (exact obstruction)

\(f_w\) extends over \(X_{G,c}\) if and only if there are \(u_v\in\pi_k(Y)\) (\(v\in L\sqcup R\)) with
\[
[u_i,u_j]=c_{ij}\,w\quad\text{for every edge } ij .
\]

*Proof.* The \((2k-1)\)-skeleton \(X'\) is the wedge of \(S_0\), the \(S^k_v\), the \(S_t\) and the \(P_{e,l}\). Based maps \(X'\to Y\) extending \(f_w\), up to based homotopy relative to \(S_0\), correspond bijectively to arbitrary tuples of classes \(u_v\in\pi_k(Y)\), \(g_t\in\pi_{2k-1}(Y)\) (\(t\ge1\)) and \(p_{e,l}\in\pi_{2k-1}(Y)\), with \(g_0:=w\). A map \(F:X'\to Y\) extends over a cell with attaching map \(\varphi\) exactly when \(F\circ\varphi\) is null-homotopic. Because \(Y\) is simply connected, free and based homotopy classes of maps \(S^{2k-1}\to Y\) agree, so this is the condition \(F_*[\varphi]=0\) in \(\pi_{2k-1}(Y)\). It depends only on the based homotopy class of \(F\). The open \(2k\)-cells are disjoint, so \(f_w\) extends over \(X\) exactly when some \(F\) satisfies all the cell conditions at once. Every extension restricts to such an \(F\).

The map \(F_*\) is a homomorphism on \(\pi_{2k-1}\) (\(2k-1\ge3\)), and by naturality \(F_*[\iota_i,\iota_j]=[F_*\iota_i,F_*\iota_j]=[u_i,u_j]\). The doubling cells give \(g_{t+1}=2g_t\), hence \(g_t=2^tw\). The partial-sum cells give \(p_{e,s}=\sum_l g_{t_l}=|c_e|w\). The edge cell then says \([u_i,u_j]=c_e w\). Conversely, given such \(u\), set \(g_t=2^tw\) and \(p_{e,l}=\sum_{l'\le l}2^{t_{l'}}w\). Every cell condition holds, so \(f_w\) extends. \(\square\)

### Theorem 1.2 (transfer)

Suppose \(w\) has infinite order and \(\beta(\pi_k(Y),\pi_k(Y))\subseteq\mathbb Zw\). Let \(\Lambda=\pi_k(Y)/\mathrm{tors}\cong\mathbb Z^m\). There is a unique integral bilinear form \(B_Y:\Lambda\times\Lambda\to\mathbb Z\) with \(\beta(u,v)=B_Y(\bar u,\bar v)\,w\). Then SGEXT\((Y,w)\) and PAIR\((B_Y)\) are polynomial-time many-one equivalent. Consequently, with \(r=\operatorname{rank}_{\mathbb Q}B_Y\):

| \(r\) | sphere-graph extension into \(Y\) |
|---|---|
| 0, 1 | in P |
| 2 | NP-complete |
| \(\ge3\) | c.e.-complete |

*Proof.* \(\pi_k(Y)\) is finitely generated (Serre; \(Y\) is finite and simply connected). If \(t\) is torsion, then \(\beta(t,v)\) is a torsion element of \(\mathbb Zw\cong\mathbb Z\), so it is zero. Hence \(\beta\) factors through \(\Lambda\times\Lambda\), and the coefficient of \(w\) is an integral bilinear form \(B_Y\). By Lemma 1.1, \((G,c)\) is a yes-instance of SGEXT exactly when there are \(u_v\in\pi_k(Y)\) with \(B_Y(\bar u_i,\bar u_j)=c_{ij}\). Every \(\bar u\in\Lambda\) lifts to \(\pi_k(Y)\). This is precisely the PAIR\((B_Y)\) instance \((G,c)\), with both sides carrying the lattice \(\Lambda\). Both reductions are the identity on \((G,c)\), composed with the polynomial-time construction of the pair. The table is the base trichotomy. \(\square\)

**Why this sharpens the known classification.** `ManinExtensionComplexity/FirstUnstableTrichotomy.md` shows the following for arbitrary pairs of dimension at most \(2k\): extension is in P if \(\beta=0\), NP-complete if \(\beta\ne0\) takes only torsion values, and c.e.-complete if \(\beta\) has a nontorsion value. Every target in Theorem 1.2 with \(r\ge1\) lies in the c.e.-complete case. On the sphere-graph class, which has one Whitehead term per top cell, the rational rank of the pairing splits that case into three phases. Result 2 shows that all three occur.

**Weakest step.** The simplicial-template claim for attaching maps relies on the template construction in `Top10CrossoverProofs/UniversalRelativeMappingSchemes.md`; the homotopy-theoretic content is fully written above.

---

## Result 2. Every phase occurs: explicit targets, and the refinement table

**Status: PROVED (self-audited); classical homotopy inputs quoted.**

We use the following inputs, quoted rather than reread: Hilton's theorem on homotopy groups of wedges of spheres (P. J. Hilton, *On the homotopy groups of the union of spheres*, J. London Math. Soc. 30 (1955)); the relative Hurewicz theorem; \(\pi_3(S^2)\cong\mathbb Z\) via the Hopf invariant, with \(H([\iota_2,\iota_2])=\pm2\); vanishing of Whitehead products in H-spaces; and Adams' theorem that \([\iota_k,\iota_k]=0\) exactly for \(k\in\{1,3,7\}\).

**Cell attachment lemma.** Let \(W\) be a simply connected CW complex and \(Z=W\cup\bigcup_l e^{n+1}_l\) with \(n\ge2\) and attaching classes \(\varphi_l\in\pi_n(W)\). Then \(\pi_i(W)\cong\pi_i(Z)\) for \(i<n\), and \(\pi_n(Z)=\pi_n(W)/\langle\varphi_l\rangle\). *Proof:* the pair \((Z,W)\) is \(n\)-connected and \(W\) is simply connected. Relative Hurewicz gives \(\pi_{n+1}(Z,W)\cong H_{n+1}(Z,W)\), free on the cells, with \(\partial\) sending each generator to \(\varphi_l\). The exact sequence of the pair finishes the proof. \(\square\)

**(a) Every rank at \(k=2\).** For \(r\ge1\) let \(W_r=\bigvee_{a=1}^rS^2_a\). By Hilton, \(\pi_3(W_r)\) is free abelian on \(\eta_a\) (the Hopf map into the \(a\)th sphere) and \([\iota_a,\iota_b]\) for \(a<b\). Put
\[
Y_r=W_r\cup\{e^4\text{ along }[\iota_a,\iota_b]\ (a<b)\}\cup\{e^4\text{ along }\eta_a-\eta_1\ (2\le a\le r)\},
\]
so \(Y_1=S^2\). The listed classes span the kernel of the surjection \(\pi_3(W_r)\to\mathbb Z\) with \(\eta_a\mapsto1\) and \([\iota_a,\iota_b]\mapsto0\). Hence \(\pi_3(Y_r)=\mathbb Z w\) with \(w\) the image of \(\eta_1\), and \(\pi_2(Y_r)=\mathbb Z^r\). Here \([\iota_a,\iota_a]=(\mathrm{incl}_a)_*[\iota_2,\iota_2]=2\epsilon\eta_a\) with one sign \(\epsilon=\pm1\) for all \(a\), and \([\iota_b,\iota_a]=[\iota_a,\iota_b]\) dies in \(Y_r\). Bilinearity gives \(\beta(u,v)=2\epsilon(u\cdot v)\,w\), that is, \(B_{Y_r}=2\epsilon I_r\), of rank \(r\). So sphere-graph extension into \(S^2\) is in P, into \(Y_2\) it is NP-complete, and into \(Y_r\) for \(r\ge3\) it is c.e.-complete. All of these are 4-dimensional finite simply connected targets in the c.e.-complete case of the general classification.

**(b) Odd \(k\): the determinant and the rank-four skew form.** \(S^3\) is an H-space, so \([\iota_a,\iota_a]=0\) in \(S^3\vee S^3\). By Hilton, \(\pi_5(S^3\vee S^3)=(\mathbb Z/2)^2\oplus\mathbb Z w\) with \(w=[\iota_1,\iota_2]\), and \([\iota_2,\iota_1]=-w\). So \(\beta(u,v)=(u_1v_2-u_2v_1)w\), and sphere-graph extension into \(S^3\vee S^3\) (likewise \(S^7\vee S^7\)) is NP-complete.

For \(Z_4=(S^3)^{\vee4}\cup e^6\)'s along \([\iota_1,\iota_3]\), \([\iota_1,\iota_4]\), \([\iota_2,\iota_3]\), \([\iota_2,\iota_4]\) and \([\iota_1,\iota_2]-[\iota_3,\iota_4]\), Hilton gives \(\pi_5((S^3)^{\vee4})=(\mathbb Z/2)^4\oplus\mathbb Z^6\); weight-three products contribute \(\pi_5(S^7)=0\). The cell lemma gives \(\pi_5(Z_4)=(\mathbb Z/2)^4\oplus\mathbb Z w\), with \(w\) the class of \([\iota_1,\iota_2]\), and
\[
\beta(u,v)=(u_1v_2-u_2v_1+u_3v_4-u_4v_3)\,w .
\]
This has rank four, so sphere-graph extension into \(Z_4\) is c.e.-complete. Using \(s\) hyperbolic blocks realizes skew rank \(2s\) for every \(s\).

**(c) Torsion values: two phases inside the NP-complete case.**
- \(Y=S^k\) with \(k\) odd and \(k\notin\{1,3,7\}\). Here \(w=[\iota_k,\iota_k]\) has order exactly 2 (Adams; \(2w=0\) by antisymmetry), and \(\beta(a,b)=ab\,w\). Take labels \(c\cdot w\). By Lemma 1.1 the instance is feasible exactly when there are integers with \(u_iu_j\equiv c_{ij}\pmod2\). Mark the endpoints of odd-labelled edges as 1; the instance is feasible iff no even-labelled edge joins two marked vertices. This is a **linear-time** test, whereas general extension into this \(S^k\) in dimension \(2k\) is NP-complete (`ManinExtensionComplexity/FirstUnstableTrichotomy.md`, case 2).
- \(V_p=(S^3\vee S^3)\cup_{p[\iota_1,\iota_2]}e^6\), \(p\) prime. By the cell lemma \(\pi_3(V_p)=\mathbb Z^2\) and \(\pi_5(V_p)=(\mathbb Z/2)^2\oplus\mathbb Z/p\cdot w\), with \(\beta(u,v)=\det(u,v)\,w\). Every value is torsion and \(\beta\ne0\), so this is again case 2. The sphere-graph problem asks for \(\det(u_i,u_j)\equiv c_{ij}\pmod p\), and every vector of \(\mathbb F_p^2\) lifts, so it is the \(\mathbb F_p\)-determinant problem. It lies in NP (finite domain). It is **NP-complete**: from a graph without isolated vertices, put a row per vertex and, for each edge in each of its two orientations \(i\to j\), a column \(z\) with labels \(1\) at \(i\) and \(0\) at \(j\). Each vertex is the tail of some arc, so \(u_i\ne0\). Also \(z\ne0\), and \(\det(u_j,z)=0\) gives \(u_j\in\mathbb F_p^\times z\). Then \(\det(u_i,u_j)\ne0\), so adjacent rows are distinct points of \(\mathbb P^1(\mathbb F_p)\). Conversely, a colouring by the \(p+1\ge3\) points of \(\mathbb P^1(\mathbb F_p)\), with representatives \(u_i\), is realized by \(z=\det(u_i,u_j)^{-1}u_j\). Graph \((p+1)\)-colourability is NP-complete.

**Theorem 2.1 (refinement table).** On sphere-graph pairs, the three cases of the first-unstable classification refine as follows.

| general class (dimension \(\le 2k\)) | phases occurring on sphere-graph pairs |
|---|---|
| \(\beta=0\): P | P only (feasible iff \(c_e w=0\) for all \(e\)) |
| \(\beta\ne0\) torsion: NP-complete | P (\(S^k\), \(k\) odd \(\notin\{1,3,7\}\)) and NP-complete (\(V_p\)); never harder than NP |
| \(\beta\) nontorsion: c.e.-complete | P (\(S^2\)), NP-complete (\(Y_2\), \(S^3\vee S^3\)), c.e.-complete (\(Y_r\), \(r\ge3\); \(Z_4\)) |

*Proof.* The first row follows from Lemma 1.1. The second row's upper bound holds because sphere-graph pairs are particular inputs of an NP problem; its examples are in (c). The third row's examples are in (a) and (b), with Theorem 1.2. \(\square\)

**Weakest step.** Correct quotation of Hilton's basis for \(\pi_5((S^3)^{\vee4})\) and \(\pi_3(\bigvee S^2)\) (standard, not reread).

---

## Result 3. Odd sphere dimension: the polynomial phase collapses

**Status: PROVED (self-audited).**

**Theorem 3.1.** Let \(k\ge3\) be odd. Let \(Y,w\) be as in Theorem 1.2 (\(w\) of infinite order, \(\beta\subseteq\mathbb Zw\)). Then \(B_Y\) is alternating and its rank is even. Hence sphere-graph extension into \(Y\) is either trivial (\(B_Y=0\): feasible iff every label is zero), or NP-complete (rank 2), or c.e.-complete (rank \(\ge4\)). No target of odd \(k\) has a nontrivial polynomial-time sphere-graph phase. For even \(k\), rank one occurs (\(S^2\)), and every rank occurs (Result 2(a)). For odd \(k=3\), every even rank occurs (Result 2(b)).

*Proof.* For \(k\) odd, \([u,u]=(-1)^{k^2}[u,u]=-[u,u]\), so \(2\beta(u,u)=0\). Since \(\beta(u,u)\in\mathbb Zw\) is torsion-free, \(\beta(u,u)=0\), so \(B_Y(x,x)=0\) for all \(x\). An alternating integral form has even rank. Apply Theorem 1.2. \(\square\)

This is the extension-theoretic counterpart of a known difference between skew and ordinary completion (`RankTwoCompletionFallout/algebra/SkewCompletion.md` treats one-sorted skew matrices). Here the source class is bipartite and the skewness is forced by the parity of \(k\).

---

## Result 4. Deleting edge cells: the polynomial phase disappears at rank one

**Status: PROVED (self-audited).**

DEL-SGEXT\((Y,w)\): the input is \((G,c,b)\) with budget \(b\) in binary. The question is whether one can remove the open interiors of at most \(b\) *edge cells* (the only eligible cells) so that \(f_w\) extends over the rest. By Lemma 1.1, this asks for \(E'\subseteq E\) with \(|E\setminus E'|\le b\) such that the instance restricted to \(E'\) is feasible.

**Theorem 4.1.** Under the hypotheses of Theorem 1.2, with \(r=\operatorname{rank}B_Y\):

| \(r\) | edge-cell deletion |
|---|---|
| 0 | P |
| 1 | NP-complete; the minimum deletion number equals the Min-UnCut value of an arbitrary graph |
| 2 | NP-complete |
| \(\ge3\) | c.e.-complete |

In particular, sphere-graph extension into \(S^2\) is in P, but deletion is NP-complete. By contrast, `TopSimplexDeletion/TopSimplexDeletion.lean` (written proofs) gives c.e.-completeness for variable-budget deletion on general sources whenever the pairing has a nontorsion value at dimension \(2k\).

*Proof.* At \(r=0\), exactly the edges with \(c_e\ne0\) must go, so the test is \(\#\{e:c_e\ne0\}\le b\). For \(r=1,2\), membership in NP: guess \(E'\), then decide \(E'\) in P (\(r=1\)) or verify an NP certificate (\(r=2\)). For \(r\ge3\), membership by enumeration. Hardness for \(r\ge2\) is the case \(b=0\).

For \(r=1\), change bases independently on the two sides and remove radicals, so that \(B_Y(x,y)=d\,x_1y_1\) with \(d>0\). Given a graph \(H\), orient each edge \(e=(s,t)\). Make left vertices \(x_s\) for \(s\in V(H)\), right vertices \(y_e\), and labels \(B(x_s,y_e)=d\), \(B(x_t,y_e)=-d\); in coordinates, \(x_sy_e=1\) and \(x_ty_e=-1\).

**Claim:** the maximum number of simultaneously satisfiable edges is \(|E(H)|+\mathrm{maxcut}(H)\).

- *At least:* put \(x_s=\pm1\) by the sides of a maximum cut and \(y_e=x_s\). Both labels of a cut edge hold, and one label of every other edge holds.
- *At most:* take any assignment. If some \(x_s\notin\{\pm1\}\), every label \(x_sy_e=\pm1\) at \(s\) fails. Replacing \(x_s\) by \(1\) and re-choosing each \(y_e\) optimally never lowers the count: every gadget can still satisfy at least one label by \(y_e=x_s\) or \(y_e=-x_t\), and a gadget with a bad endpoint satisfied at most one before. With all \(x\in\{\pm1\}\), a gadget satisfies both labels iff \(x_s=-x_t\), since \(x_sy_e=1=-x_ty_e\) forces it, and otherwise exactly one.

So the minimum deletion is \(|E(H)|-\mathrm{maxcut}(H)\), the Min-UnCut value of \(H\). Max-Cut is NP-complete (Karp 1972), and the objective is preserved exactly, so every inapproximability result for Min-UnCut transfers (compare the Min-UnCut transfers in `UniqueGamesWhitehead/UniqueGamesWhitehead.lean`). The labels lie in the fixed alphabet \(\{\pm d\}\). \(\square\)

---

## Result 5. Red–blue curve systems on a closed surface with prescribed intersection numbers

**Status: PROVED (self-audited), except the genus-two simple-curve case, which is OPEN.**

Let \(\Sigma_g\) be closed and oriented. **CURVES\(_g\)**: given a labelled bipartite graph, are there oriented closed curves \(\alpha_i\) (red, \(i\in L\)) and \(\beta_j\) (blue, \(j\in R\)) on \(\Sigma_g\) with algebraic intersection numbers \(\alpha_i\cdot\beta_j=c_{ij}\) on every edge? **SCC\(_g\)** is the same question with simple closed curves. **GEOM\(_1\)**: given nonnegative labels, are there simple closed curves on the torus whose minimal geometric intersection numbers \(i(\alpha_i,\beta_j)\) equal \(c_{ij}\)?

**Theorem 5.1.**
1. CURVES\(_0\) is trivial (feasible iff all labels vanish). CURVES\(_1\) is NP-complete. CURVES\(_g\) is c.e.-complete for \(g\ge2\).
2. SCC\(_1\) and GEOM\(_1\) are NP-complete, already with labels in \(\{0,1\}\). In the torus case the curves can be taken pairwise in minimal position, so the actual intersection counts equal the labels.
3. SCC\(_g\) is c.e.-complete for every \(g\ge3\).

*Proof.* The algebraic intersection number of transverse oriented closed curves depends only on their classes and equals \(\omega([\alpha],[\beta])\), where \(\omega\) is the intersection form on \(H_1(\Sigma_g;\mathbb Z)\cong\mathbb Z^{2g}\). It is alternating and unimodular, with a symplectic basis \(a_l,b_l\), \(\omega(a_l,b_l)=1\). Every class is represented by an oriented closed curve, since \(\pi_1\to H_1\) is onto. A class is represented by a simple closed curve exactly when it is zero or primitive (Meeks–Patrusky, *Representing homology classes by embedded circles on a compact surface*, Illinois J. Math. 22 (1978); the converse holds because a nonseparating simple curve has a dual curve meeting it once, and a separating one is null-homologous).

(1) CURVES\(_g\) is literally PAIR\((\omega)\), of rank \(2g\). Apply the base trichotomy.

(2) *Upper bound.* The rank-two algorithm of `OneValueIntegralPairings/Scalar.md` sets inactive vertices to zero and guesses a positive content at each active vertex. Restricting every guess to content 1 decides the existence of a solution by vectors that are zero or primitive. So SCC\(_1\in\) NP. For GEOM\(_1\), essential simple closed curves on \(T^2\) up to isotopy correspond to primitive vectors up to sign, with \(i(\alpha,\beta)=|\det(a,b)|\), and inessential curves have \(i=0\) with everything (Farb–Margalit, *A Primer on Mapping Class Groups*, §1.2.3; quoted). Guessing signs reduces GEOM\(_1\) to SCC\(_1\).

*Hardness.* Start from a graph without isolated vertices (3-colourability). Make a red curve \(u_i\) per vertex and, for each edge in each orientation \(i\to j\), a blue curve \(z\) with labels \(\omega(u_i,z)=1\) and \(\omega(u_j,z)=0\) (for GEOM\(_1\), \(|\omega|=1\) and \(0\)).
- *Soundness.* Every vertex is a tail, so \(u_i\) is primitive, and so is \(z\). From \(\omega(u_j,z)=0\) we get \(u_j=\pm z\). Then \(\omega(u_i,u_j)=\pm1\) is odd, so \(u_i,u_j\) reduce to distinct nonzero vectors of \(\mathbb F_2^2\), which gives three colours.
- *Completeness.* Colour by \((1,0),(0,1),(1,1)\). Distinct colours have \(\omega=\pm1\). Take \(z=\omega(u_i,u_j)u_j\).

All vectors used are primitive, so straight lines in the flat torus realize them as simple closed curves, pairwise in minimal position.

(3) Let \(g\ge3\) and let \(I\) be an instance of PAIR\((\omega_2)\), where \(\omega_2\) is the form on \(H_{12}=\langle a_1,b_1,a_2,b_2\rangle\), of rank 4, so c.e.-hard. Build \(I'\):
- a red frame vertex for each basis element \(x\) and a blue frame vertex for each \(y\), with all frame labels \(\omega(x,y)\);
- for every red vertex of \(I\), zero labels against the blue frame vertices \(a_3\) and \(a_l,b_l\) (\(l\ge4\));
- symmetrically for every blue vertex of \(I\), against red frame vertices.

Since \(\omega(v,a_3)=-\beta_3(v)\), \(\omega(v,b_l)=\alpha_l(v)\) and \(\omega(v,a_l)=-\beta_l(v)\), these zeros confine the vertices of \(I\) to \(H_{12}\oplus\mathbb Z a_3\), where \(\omega(h+\lambda a_3,h'+\lambda'a_3)=\omega(h,h')\).
- *If \(I'\) is solvable* (by any vectors): the frame matrices \(P,Q\) satisfy \(P^T\Omega Q=\Omega\), so \(\det P\det Q=1\) and both are unimodular. Replacing red vectors by \(P^{-1}\)-images and blue vectors by \(Q^{-1}\)-images preserves every label and standardizes the frame (`OneValueIntegralPairings/Scalar.md`, frame paragraph). Projecting to \(H_{12}\) solves \(I\).
- *If \(I\) is solvable by \(h_v\):* use \(h_v+a_3\), which is primitive because its \(a_3\)-coefficient in a basis is 1, together with the standard frame, which is primitive. All labels hold.

The upper bound is enumeration. \(\square\)

**Open.** SCC\(_2\): rank four leaves no spare handle for the padding trick.

**Why new.** The closest work is Öztürk, *Curves on surfaces with prescribed pairwise intersection numbers* (arXiv:2508.16323; abstract and summary only read), which characterizes fully prescribed one-family intersection data on the torus and does not treat complexity. Here the data are partial and two-coloured, and partiality alone produces NP-completeness on the torus and undecidability from genus two (genus three for simple curves). I searched the repository for "algebraic intersection", "simple closed curve" and "intersection form" and found no overlapping statement.

**Weakest step.** In (2), the reliance on the base rank-two algorithm accepting a fixed content guess. This is visible in its description ("guess its positive content \(b\)"); each branch decides solutions with exactly those contents.

---

## Result 6. Middle-dimensional intersection numbers on closed manifolds

**Status: PROVED (self-audited); representability theorem quoted.**

Let \(M\) be a closed oriented \(2k\)-manifold and \(Q_M\) the intersection form on \(H_k(M;\mathbb Z)/\mathrm{tors}\cong\mathbb Z^{b_k}\). It is unimodular by Poincaré duality, symmetric for even \(k\) and alternating for odd \(k\). INT\((M)\): given a labelled bipartite graph, are there classes \(x_i,y_j\in H_k(M;\mathbb Z)\) with \(x_i\cdot y_j=c_{ij}\)?

**Theorem 6.1.** INT\((M)\) is in P if \(b_k\le1\), NP-complete if \(b_k=2\), and c.e.-complete if \(b_k\ge3\). For odd \(k\), \(b_k\) is even, so the phases are trivial (\(b_k=0\)), NP-complete (\(b_k=2\)) and c.e.-complete (\(b_k\ge4\)). If \(M\) is a closed simply connected smooth 4-manifold, the same holds when the classes must be represented by smoothly embedded closed connected oriented surfaces, whose algebraic intersection numbers are the labels. Examples: \(\mathbb CP^2\) is in P; \(S^2\times S^2\) and \(\mathbb CP^2\#\overline{\mathbb CP^2}\) are NP-complete; \(\mathbb CP^2\#2\overline{\mathbb CP^2}\) and the K3 surface are c.e.-complete.

*Proof.* Torsion classes pair trivially and every class of the free quotient lifts, so INT\((M)\) is PAIR\((Q_M)\) with rank \(b_k\); apply the base trichotomy. An alternating form has even rank. Every class in \(H_2\) of a closed simply connected smooth 4-manifold is represented by an embedded closed connected oriented surface: represent it by an immersed sphere or surface, resolve double points, and tube components together (Gompf–Stipsicz, *4-Manifolds and Kirby Calculus*, §1.2; quoted, not reread). The algebraic intersection number of transverse surfaces is \(Q_M\) of their classes. \(\square\)

Result 5(1) is the case \(k=1\). Here the content is the dictionary rather than a new mechanism. It shows that the complexity of realizing prescribed intersection numbers is the homotopy invariant \(b_k\), together with the parity of \(k\), and it is independent of the isometry class of \(Q_M\): \(E_8\oplus E_8\)-type and diagonal forms of equal rank behave the same.

---

## Result 7. Integral bipartite Gram dimension is not computable

**Status: PROVED (self-audited).**

For a labelled bipartite graph \(c\), let \(\dim_{F}(c)\) be the least \(d\) with vectors in \(F^d\) whose dot products realize the labels, for \(F=\mathbb Z,\mathbb Q,\mathbb R\). This is the integral analogue of the dimension of a correlation realization by inner products.

**Theorem 7.1.**
1. \(\dim_{\mathbb R}(c)\le\dim_{\mathbb Q}(c)\le\dim_{\mathbb Z}(c)\le\min(|L|,|R|)\).
2. \(\{c:\dim_{\mathbb Z}(c)\le d\}\) is in P for \(d\le1\), NP-complete for \(d=2\), and c.e.-complete for every \(d\ge3\).
3. \(\dim_{\mathbb Z}\) is computable from above but not computable. The relation \(\dim_{\mathbb R}(c)\le d\) is decidable.
4. \(\dim_{\mathbb Z}\ne\dim_{\mathbb Q}\) in general.

*Proof.*
1. The first two inequalities hold by inclusion. For the third, take \(u_i=\sum_{j\sim i}c_{ij}e_j\in\mathbb Z^{R}\) and \(v_j=e_j\), and symmetrically with the sides exchanged.
2. This is the base trichotomy for \(I_d\), with Smith entries all 1.
3. Upper approximations come from enumerating witnesses in each fixed dimension, starting from the bound \(\min(|L|,|R|)\). Computability of \(\dim_{\mathbb Z}\) would decide \(\dim_{\mathbb Z}\le3\), contradicting (2). Real feasibility in a fixed dimension is a first-order sentence over \(\mathbb R\), decidable by Tarski–Seidenberg.
4. Take edges \(u_1v_1=2\), \(u_2v_1=3\), \(u_1v_2=3\). Over \(\mathbb Q\), \(x=(2,3)\) and \(y=(1,3/2)\) work. Over \(\mathbb Z\) in dimension one, \(y_1\mid\gcd(2,3)\) forces \(x_1=\pm2\), so \(y_2=3/x_1\notin\mathbb Z\). Hence \(\dim_{\mathbb Z}=2\) by (1). \(\square\)

**Open.** Whether \(\dim_{\mathbb Z}-\dim_{\mathbb Q}\) is unbounded.

---

## Weakest step overall

The quoted Hilton-basis computations of \(\pi_3(\bigvee S^2)\) and \(\pi_5((S^3)^{\vee k})\), on which the explicit targets of Result 2 rest. They are standard, but they were not reread in the source. The transfer theorem (Result 1) does not depend on them.
