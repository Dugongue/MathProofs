# A finite test for unmarked lifting

**Status.** Written proof. This note concerns existence of lifts without a prescribed boundary. Its finiteness hypothesis concerns the homotopy groups in the relevant degrees.

Fix $D\ge2$ and a map $p:E\to B$ of finite simply connected simplicial complexes with simply connected homotopy fibre $F$. Suppose $\pi_i F$ is finite for $i\le D-1$. Let $W=P_{D-1}(p)\to B$ be its fibrewise Moore–Postnikov truncation. Use a Kan fibration model, with all maps and homotopies in the slice over $B$.

**Theorem.** Test for a unary map $h:W\to W$ and a ternary map $t:W\times_B W\times_B W\to W$ satisfying

$$
t(x,x,y)\simeq_B h(y),\qquad t(x,y,y)\simeq_B h(x).
\tag{1}
$$

If the test succeeds, deciding whether $g:X\to B$ with $\dim X\le D$ lifts through $p$ up to homotopy is in P. If the test fails, the decision problem is NP-complete under polynomial-time many-one reductions. The test itself is computable from $p,D$ under the hypotheses. The complexity bounds are for fixed $p,D$.

The freedom to choose $h$ is essential to this formulation. If there is a section of $W\to B$, both operations may return the section value. More generally the unary map allows a retraction to a smaller fibration. The proof identifies exactly the retraction needed, without asking a section to exist.

## 1. The finite diagram

Use the cochain tower model of $W$. Its tables through each fixed degree are computable by [Čadek, Krčál and Vokřínek, Theorem 3.3](https://arxiv.org/abs/1307.6444) and finite because the finitely many cochain coordinates on a simplex take values in finite groups. At stage $i$ one adds an $i$-cochain whose coboundary equals the prescribed $(i+1)$-cocycle evaluated on the lower-stage simplex. Thus above degree $D$ any full compatible boundary over a base simplex has a unique filler. All cochain values and equations are already on the boundary. In degree $D$ there is at most one filler. In particular $W$ is relatively $D$-coskeletal, meaning its simplices above degree $D$ are determined freely by compatible data through degree $D$ over the base.

The comparison from the total space to the stage is $D$-connected on fibres. Obstruction theory therefore identifies existence of lifts in dimension at most $D$ with existence of lifts to $W$. A strict simplicial lift into $W$ computes this homotopy lifting question, since the source is cofibrant and the target fibrant in the slice.

Make a finite relational structure $A$ with disjoint sorts $W_j(\sigma)$ for $0\le j\le D,\ \sigma\in B_j$, the simplices over $\sigma$. Use unary sort predicates and binary graphs of all simplicial operators between these sorts. There are no singleton predicates for boundary values. The lift question is a finite constraint satisfaction problem on $A$, with a variable for each simplex through degree $D$ and constraints for the operators. Its size is polynomial because $D$ is fixed.

A well-typed instance of the constraint problem converts back as follows. Generate a free truncated simplex for each variable over its indicated base simplex. For each operator constraint identify its output with the corresponding face or degeneracy, closing the identifications under all operators. The quotient extends to the $D$-skeletal simplicial set obtained by adding degeneracies above $D$. Maps over $B$ from this set to $W$ are exactly satisfying assignments by the universal property of the quotient. Each generator contributes boundedly many truncated simplices. If complexes are required use the dimension-preserving polynomial conversion of [Čadek et al., §3.4](https://arxiv.org/abs/1302.2370) with its natural weak equivalence to the simplicial set, composing with the base map. Weak equivalences of sources over $B$ preserve the lifting decision.

Each occurrence in a relation prescribes a sort. Drop unused variables. Conflicting sorts give an immediate negative answer, and in the hardness branch they can be sent to a fixed negative instance. Indeed if $B^{(D)}\to B$ lifted, the corresponding section of $W$ through degree $D$ would extend by relative coskeletality and give (1). This also handles a syntactically inconsistent input when some sorts are empty.

## 2. From the identities to a polynomial algorithm

We can make (1) strict. The two homotopies on the partial diagonals restrict on the full diagonal to tracks $\alpha_y,\beta_y$ from $t(y,y,y)$ to $h(y)$. Append the loop $\alpha_y^{-1}\beta_y$ to the first track, using the surviving coordinate $y$ on that partial diagonal. The tracks now agree up to homotopy relative to their ends on the intersection. Homotopy extension first makes them agree there, then extends the resulting homotopy on the union of the partial diagonals to the triple product. These inclusions are monomorphisms and mapping spaces into the fibration are Kan, so the track compositions and homotopy extensions work in the simplicial slice.

Let $C$ be a core of $A$, obtained by taking the image of a minimum-image endomorphism and iterating to get an idempotent retraction $\rho:A\to C$ with inclusion $i$. Indeed the restriction to the image is a permutation by minimality and a suitable power fixes it pointwise. Every endomorphism of $C$ is an automorphism, since otherwise composing with $\rho$ and $i$ contradicts minimality. The core and $A$ give equivalent constraint problems by composition.

Strict maps on fibre products restrict to sortwise operations preserving all operator graphs. For a one-sorted presentation, extend the operations arbitrarily on tuples from mixed sorts, which never arise in testing a relation coordinate. On $C$, $\rho h i$ is an automorphism, and

$$
(\rho h i)^{-1}\rho\,t(i x,i y,i z)
$$

is a Mal'cev polymorphism. On mixed tuples choose the extension to satisfy the same identities, since they have no conflicting requirements. The [Bulatov–Dalmau algorithm](https://doi.org/10.1137/050628957) gives polynomial time.

## 3. Why failure forces hardness

The image of $\rho$ is a truncated simplicial subdiagram, since $\rho$ commutes with every operator. Extend it uniquely by relative $D$-coskeleton to $V\to B$. The inclusion and retraction extend as well, making $V$ a retract of $W$ over $B$. Hence it is a Kan fibration with connected, simply connected fibres, by retraction on each fibre.

By the finite CSP dichotomy of [Bulatov](https://arxiv.org/abs/1703.03021) and [Zhuk](https://arxiv.org/abs/1704.01914), failure of the Taylor condition on the idempotent polymorphisms of the core gives NP-completeness. We show that the Taylor condition implies (1). By [Barto and Kozik's cyclic term theorem](https://arxiv.org/abs/1201.0557), it gives an idempotent cyclic polymorphism of prime arity $r\ge3$ larger than the core. It commutes with every simplicial operator on like-sorted arguments, so by relative coskeletality it extends to a cyclic map $c:V^{\times_B r}\to V$ with strict diagonal identity.

With $y$ fixed in a fibre, put $s_y(x)=c(x,y,\ldots,y)$. All axes agree by cyclicity. On each higher homotopy group at $y$ the diagonal identity gives $r(s_y)_*=1$, since the diagonal is the sum of the axes on homotopy groups. Multiplication by $r$ thus inverts $(s_y)_*$ on these abelian groups. The fibres are connected and simply connected, so $(y,x)\mapsto(y,s_y(x))$ is a fibrewise weak equivalence over the first copy of $V$. It has a homotopy inverse $(y,x)\mapsto(y,u_y(x))$ in this slice, as both objects are cofibrant and fibrant there. Now

$$
m(x,y,z)=u_y\big(c(x,z,y,\ldots,y)\big)
$$

satisfies $m(x,y,y)\simeq_B x$ and $m(y,y,z)\simeq_B z$ by cyclicity. Composing on inputs with the retraction and on the output with the inclusion gives (1) with $h=i\rho$ on the full stage. Thus failure of (1) implies failure of Taylor, and the reverse reduction in Section 1 gives the asserted NP-hardness. Membership in NP follows from the forward reduction.

Finally (1) can be tested directly. Enumerate unary and ternary operations on the finite sorts commuting with the operators and satisfying the strict identities on those sorts. Relative coskeletality extends successful operations, and strictification shows this finite search is complete. No estimate on the running time of this preliminary test as $p,D$ vary is used. $\square$
