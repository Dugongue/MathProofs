# Arithmetic and automorphisms from rational chains on one smooth projective variety

Let \(R_Y\) mean Manin equivalence under finite chains of rational curves over the ground field. For a proper variety a direct step uses a morphism from the projective line with two rational parameter values. Let \(U_a(y)\) mean \(a\,R_Y\,y\) for one fixed rational point \(a\). We use the field language together with this single predicate on points of \(Y\). Equivalently, one can use a fixed-arity predicate on field coordinates in finitely many projective charts. The target, its embeddings and distinguished point are defined over \(\mathbb Q\). The field language has constants zero and one.

**Theorem.** There is a smooth projective geometrically integral \(Y/\mathbb Q\) with ample canonical bundle and trivial geometric fundamental group, with a rational point \(a\), having the following properties.

1. Over every \(K/\mathbb Q\), the integers with addition and multiplication have the same positive existential interpretation in \((K,U_a)\). Every computably enumerable predicate on natural numbers has a positive existential definition on the resulting integer codes. Over \(\mathbb C\) and \(\mathbb R\) the positive existential theories are each computably enumerable complete.
2. The full first-order theory of \((\mathbb C,U_a)\) is computably many-one equivalent to true first-order arithmetic. Over \(\mathbb R\), \(U_a\) and the usual subset \(\mathbb N\subset\mathbb R\) are interdefinable over the field, and the theory is many-one equivalent to full standard second-order arithmetic. Both degree statements also hold for the full binary predicate \(R_Y\).
3. There is a smooth projective family over an open of the affine line over \(\mathbb Q\), with \(Y\) at zero and Brody hyperbolic complex fibres at all but finitely many parameters. The complex fibres in the smooth family are diffeomorphic. For every rational hyperbolic parameter the field expanded by the fibre's binary \(R\)-equivalence has decidable theory over both \(\mathbb C\) and \(\mathbb R\).
4. One map \(j\) from a fixed abelian variety to \(Y\) has the following universal property in the birational localisation of smooth varieties. The effective permutation groups induced by finitely generated subgroups of one fixed free group on their orbits of \(j\) are precisely the finitely generated recursively presentable groups, up to isomorphism. A corresponding finitely generated group of automorphisms of abelian-group-valued presheaves has a universal computably enumerable word-equivalence relation.
5. An explicit commutator construction gives undecidable word equality in a finitely generated group of automorphisms of one finite sum of geometric \(S^1\)-suspension spectra. For every extension \(K/\mathbb Q\), \(j_*\) annihilates the **whole integral degree-zero Chow group** of the source after base change. In particular all designated point inputs have the same integral zero-cycle class. Their \(S^1\)-stable motivic classes still realize universal computably enumerable equivalence. Over \(\mathbb C\) the same symbols all coincide after \(\mathbb P^1\)-stabilisation.

Here “true arithmetic” means the set of sentences true in the *standard* natural numbers. Full standard second-order arithmetic also quantifies over **all** subsets of the natural numbers. The reductions concern finite sentences or finitely encoded morphisms. A unary predicate on variety points supplies geometric information to the field. The displayed complexity degrees concern these expanded structures.

## Realising graph orbits by rational chains

Start with an abelian variety \(B/\mathbb Q\) and a finite nonempty list \(S\) of algebraic self-maps that are automorphisms or the isogenies specified below. We construct a graph variety \(Z\) with vertex subvariety \(B\). Fix a very ample line bundle \(L\) and embed \(B\) in a projective block by \(L^2\). For each \(s\in S\) add a private block dual to the sections of the very ample \(L\otimes s^*L\). Indeed \(s^*L\) is globally generated. Over \(x\in B\) take the projective line of pairs \([u:v]\) in \(L_x^\vee\oplus L_{sx}^\vee\). The coordinates in the common block and the \(s\)-block are respectively the functionals
\[
 a\longmapsto u^{\otimes2}a(x)+v^{\otimes2}a(sx),\qquad
 b\longmapsto (u\otimes v)b(x).
\]
All other blocks vanish. The endpoint system and the mixed system are basepoint-free on the loci where they are used. The formulas are homogeneous of degree two and define a morphism on the projective bundle. Let \(Z\subset\mathbb P^m\) be the reduced union of the proper images. Off the vertices the unique nonzero private block recovers \(s\), and its projective direction recovers \(x\) by a closed embedding. Points in the common block are exactly the vertices, by properness and the formulas. For distinct endpoints the fibre image is an embedded conic. At a fixed point it is a line meeting the vertices only at that point.

Every nonconstant \(\mathbb P^1_K\to Z_K\) stays in a single edge image. Its image belongs to one irreducible piece. If it meets a private block, the decoded map to \(B\) extends across the finitely many missing points by properness and is constant, since an abelian variety contains no rational curves. Closedness of that fibre image proves the claim. A curve wholly in \(B\) is constant. Distinct edge interiors are disjoint because of the decoding map. Moving between vertices by a chain is therefore precisely walking the undirected graph of these maps, including any field-rational backwards choices. Every graph edge can be traversed over \(K\) using its two rational sections. In particular there are no additional vertex identifications after arbitrary characteristic-zero field extension. On the whole fibre the class of a rational vertex is the union of vertices in its connected graph component and the points on incident conics or lines. A smooth conic with a rational endpoint is a projective line over the field, as is the line image of a loop.

## A simply connected target and its deformation

We include the construction of the ambient variety since the topology and the deformation are part of the conclusions. Choose \(a_1>m+1\) large enough that degree-\(a_1\) forms \(f_1,\ldots,f_c\) generate the ideal sheaf of \(Z\). Choose \(N>c+m+5\). There exists a smooth projective hypersurface \(D\subset\mathbb P^{N+1}\) over \(\mathbb Q\), of general type, with a rational point \(p\) and no nonconstant rational curves through \(p\) over any extension of \(\mathbb Q\). Here is an explicit choice. Put \(r=N+2\) and take degree \(d>r(r-2)\) and equation
\[
 X_1^d+\cdots+X_{r-1}^d=(r-1)X_r^d,\qquad p=(1:\cdots:1).
\]
Smoothness follows from the partial derivatives. For the curve assertion work over an algebraically closed field of characteristic zero, write a proposed projective-line map by homogeneous coordinate forms of equal degree, and dehomogenize in a chart containing the parameter of \(p\). All forms \(g_i\) are nonzero. Powers of pairwise nonproportional such polynomials are linearly independent when \(d>r(r-2)\). To see this, take a minimal dependence with \(s\le r\) terms, divide their underlying forms by their common gcd, and let \(D_0\) be the maximum remaining degree. The case \(s=2\) would mean proportionality. For \(s\ge3\) the Wronskians formed by omitting one term are nonzero scalar multiples. Nonvanishing follows by passing to a basis of distinct polynomial degrees and taking its leading Vandermonde determinant in characteristic zero. At a finite root omit a polynomial nonvanishing there. Differentiation of order at most \(s-2\) lowers each positive vanishing order by at most \(s-2\). Summing the resulting lower bound at all finite roots gives
\[
 \deg W\ \ge\ d\sum_i\deg g_i-(s-2)\sum_i\deg\operatorname{rad}g_i .
\]
Omitting a maximal-degree term bounds \(\deg W\) above by \(d(\sum_i\deg g_i-D_0)-(s-1)(s-2)/2\). Since \(D_0>0\), the bounds contradict \(d>s(s-2)\). Grouping proportional coordinates in the diagonal equation now gives a vanishing sum for each group separately. At \(p\) each such group contributes a subsum of \(1,\ldots,1,-(r-1)\), with a common nonzero factor. Only the full sum vanishes, so all coordinates are proportional and the map is constant. This is an instance of the polynomial Fermat decomposition. [De Bondt, Theorem 3.2](https://arxiv.org/pdf/0707.0434#page=7)

Write \(V=\mathbb P^m\times D\) and \(F=\mathbb P^m\times\{p\}\). Lift the \(f_i\) to sections of \(M=\mathcal O(a_1)\boxtimes H\), with \(H\) a sufficiently high very ample power on \(D\). All initial partial intersections can be required smooth. Indeed, on \(F\) at a common zero of the first \(j\) forms, the \(j\)-by-\(N\) transverse derivative matrix varies freely, by generation of the spatial forms and separation of first jets on the base. Rank failure has codimension \(N-j+1>m\). Off \(F\) variations vanishing twice on \(F\) prescribe arbitrary first jets: multiply the square of a base section vanishing at \(p\) but nonzero at the specified base point by a jet-separating system. At any such point, vanishing of all \(j\) sections and derivative rank failure have total codimension \(\dim V+1\). Incidence dimension counts for the finitely many \(j\) leave a nonempty parameter open with rational choices. Call the final smooth intersection \(W\). Its scheme-theoretic fibre over \(p\) is \(Z\). The successive ample smooth sections are connected and preserve the fundamental group by Lefschetz. The hypersurface \(D\) itself is simply connected by the same theorem. [Grothendieck, SGA 2, XII.3](https://grothendiecksga.com/read/sga2/en/XII-3.html#corollary-3-5)

Fix a very ample line bundle \(A=\mathcal O(1)\boxtimes H_0\) on \(V\). Take a further divisor on \(W\) from \(A^\ell\), with \(\ell\) arbitrarily large, whose defining section on \(V\) vanishes identically on \(F\). At a point of \(Z\) its \(N\) normal derivatives vary freely. Require independence of this additional row from the preceding \(c\) rows (choose the earlier rows full rank in the transverse directions as above). Failure has codimension \(N-c>\dim Z\). Off \(F\) the same jet argument works. Thus the special cut \(Y\) is smooth, contains \(Z\) as its fibre over \(p\), and is a connected smooth ample divisor of \(W\). Its canonical bundle is ample by adjunction, increasing \(\ell\) as necessary. It is geometrically simply connected by Lefschetz. A chain starting at a vertex never leaves \(Z\): its projection to \(D\) either is constant at \(p\) or gives a forbidden rational curve through \(p\). This proves the vertex orbit assertion inside \(Y\).

Choose \(\ell\) sufficiently large also for Brotbek's theorem on general members of \(|(A|_W)^\ell|\). A nonempty Zariski open consists of smooth Brody hyperbolic divisors. Rational points of this projective parameter space are Zariski dense even after base change to \(\mathbb C\). Choose such a rational member and form its pencil with the special cut. Remove the singular parameters, retaining the special parameter and the hyperbolic member, and use an affine coordinate with the special member at zero. The universal divisors on this open give a smooth proper family. The hyperbolic open misses at most finitely many parameters of the pencil. Ehresmann's theorem gives diffeomorphic complex fibres on this connected smooth base. A Brody hyperbolic fibre admits only constant projective-line maps, so its binary \(R\)-relation is equality. For rational parameters of this kind the field expansion is a definitional expansion of the algebraically closed or real closed field, with decidability by quantifier elimination. [Brotbek, *On the hyperbolicity of general hypersurfaces*](https://arxiv.org/abs/1604.00311)

One can also read off \(\operatorname{Br}(Y_{\overline{\mathbb Q}})=0\) and \(\operatorname{Br}(Y)=\operatorname{Br}(\mathbb Q)\). Indeed take all dimensions above at least four and \(m\ge 4\). Weak Lefschetz, first for \(D\) and then for the ample flag, gives \(H^1(Y_\mathbb C,\mathbb Z)=0\) and \(H^2(Y_\mathbb C,\mathbb Z/n)=(\mathbb Z/n)^2\) generated by the two restricted hyperplane classes for all \(n\). The integral statement in degree two also holds, with both generators of Hodge type \((1,1)\). The exponential sequence and comparison give geometric Picard group \(\mathbb Z^2\) on these rational generators, and Kummer gives the geometric Brauer assertion. Hochschild–Serre now gives the assertion over \(\mathbb Q\), since \(H^1(\mathbb Q,\mathbb Z^2)=0\) for this trivial action and \(Y\) has a rational vertex. These are statements about the target.

## The coupled group and arithmetic actions

Choose a finitely presented group \(G\) containing copies of all finitely presented groups. Higman's embedding theorem also says that the finitely generated subgroups of this one group, up to isomorphism, are exactly the finitely generated recursively presentable groups. Its word equality is a universal computably enumerable equivalence relation: \(G\) contains a finitely presented group with universal word equality, and substituting fixed generator words for an embedded copy is a computable reduction. Word equality in every fixed finite presentation is computably enumerable. [Higman](https://www.jstor.org/pss/2414348) · [Nies and Sorbi](https://arxiv.org/abs/1609.03371)

Write \(q:F_r\to G\) for the quotient of a finite presentation, with \(r\ge2\), and put
\[
 D_0=F_r\times F_r,\qquad H=\{(u,v):q(u)=q(v)\}.
\]
This subgroup is generated by the diagonal generator pairs and \((r_j,1)\) for the finitely many relators. Indeed conjugating the latter elements by diagonal words supplies every \((n,1)\) for \(n\in\ker q\), and a diagonal factor then gives all of \(H\). [Mihailova](https://www.mathnet.ru/eng/sm4223)

Let \(E\) be \(y^2=x^3-2\), with origin \(O\) and \(P=(3,5)\) of infinite order by Nagell–Lutz. Use the abelian variety \(B_0=E^8\), viewing its coordinates as two pairs of two-component columns. Embed \(F_r\) in \(\mathrm{SL}_2(\mathbb Z)\). For example the matrices \(U=\left(\begin{smallmatrix}1&2\\0&1\end{smallmatrix}\right)\) and \(V_1=\left(\begin{smallmatrix}1&0\\2&1\end{smallmatrix}\right)\) generate a free group by ping-pong on the regions \(|t|<1\) and \(|t|>1\) of the real projective line. The \(r\) conjugates \(V_1^i U V_1^{-i}\) freely generate a rank-\(r\) subgroup by the reduced-word normal form. Let each factor of \(D_0\) act on its own pair of columns by matrix multiplication. The rational point \(b\) whose two pairs are both \(((P,O),(O,P))\) records the full matrices faithfully. Write \(A_w\) for the action of \((w,1)\) on \(B_0\).

Now take \(B=B_0\times E^2\). On \(B_0\) use the generators of \(H\), and also the two scalar edges \([2]\) and \([M_0]\), where
\[
 M_0=8!\prod_{i=1}^8(2^i-1).
\]
Each of these acts as the identity on \(E^2\). On \(E^2\) use the single automorphism \(T(x,y)=(x+P,y+2x+P)\) acting trivially on \(B_0\). Apply the construction of the preceding sections to this list. Let \(a=(b,O,O)\) denote its image in \(Y\), and let \(j:B_0\to Y\) be the embedding with both arithmetic coordinates zero.

The scalar edges add no identifications between the points \(j(A_u b)\). On any finite graph walk from \(A_u b\) to \(A_v b\) in the first factor, there are positive integers \(l,m'\) and an \(h\in H\) with \(l h A_u b=m'A_v b\). Induct along the walk, commuting the scalars across all matrices and multiplying the appropriate side when a scalar edge is traversed backwards. This argument uses no cancellation of isogenies on field points. The infinite-order coordinate \(P\) and the two identity columns recover the resulting equality of integer matrices. Determinants in one two-by-two block give \(l^2=(m')^2\), hence \(l=m'\). Thus \(h=(vu^{-1},1)\), which requires \(q(u)=q(v)\). Conversely this particular \(h\) supplies a path whenever \(q(u)=q(v)\). The argument works over every extension \(K/\mathbb Q\). It also works with the generic point of \(B_0\) replacing \(b\): equality at that point is equality of morphisms, hence of the scalar matrices and their products. This generic version will control equality of maps.

## Interpreting arithmetic with one class

In the slice with \(B_0\)-coordinate \(b\), the trace \(S(x,y)=U_a(b,x,y)\) is exactly
\[
 S(x,y)\ \Longleftrightarrow\ \exists n\in\mathbb Z\quad x=nP,\quad y=n^2P .
\]
Indeed the other edges leave \(E^2\) unchanged, and \(T^n(O,O)=(nP,n^2P)\) for all signed integers. The recurrence follows from \((n+1)^2=n^2+2n+1\) and invertibility of \(T\). Thus \(D(x)\equiv\exists y\,S(x,y)\) picks out a copy of the standard integers, unchanged by field extension. Zero and one are \(O,P\), and addition is the elliptic group law. For \(x,y,z\in D\), multiplication is
\[
 \exists u,v,w\quad S(x,u)\ \land\ S(y,v)\ \land\ S(x+y,w)\
                         \land\ w=u+v+2z.
\]
If \(x=a'P,\ y=b'P,\ z=c'P\), this says \((a'+b')^2=(a')^2+(b')^2+2c'\) in \(\mathbb Z\), equivalent to \(c'=a'b'\). Typing \(z\) in \(D\) matters here, since the ambient elliptic curve can have 2-torsion. Projective points are encoded by finitely many normalized affine charts. Polynomial equations and inverse witnesses for nonvanishing give positive existential descriptions of these charts and of the elliptic addition graph. Rational constants have fixed defining equations. Lagrange's four-square theorem defines the nonnegative codes. By the Davis–Putnam–Robinson–Matiyasevich theorem every computably enumerable relation on them is consequently positive existential in the expanded field. [Matiyasevich's account](https://logic.pdmi.ras.ru/~yumat/H10Pbook/foreword.htm)

For the upper bound over \(\mathbb C\) or \(\mathbb R\), enumerate lengths and degrees for every positive occurrence of \(R_Y\) or \(U_a\) in a positive existential sentence. At fixed degrees a map from \(\mathbb P^1\) to the embedded \(Y\) is represented by a tuple of homogeneous forms of that degree. Basepoint freeness over the algebraic closure, the identities cutting out \(Y\), equality of endpoints and the two field-rational parameter values for each step are field-definable effectively. For real fields use pairs of real coordinates to quantify complex roots when testing basepoints. Constants and chains of length zero are allowed. Each bounded test is a sentence of real or algebraically closed fields and is decidable by quantifier elimination. Dovetailing enumerates all positive answers. The lower bound follows from the preceding interpretation, including many-one hardness for the halting set.

## Exact first-order theories over the complex and real fields

**Complex field.** A countable algebraically closed subfield \(L\subset\mathbb C\) of countably infinite transcendence degree has a computable copy, obtained by taking a computable algebraic closure of the rational function field in countably many indeterminates. For two points in \(Y(L)\), equivalence over \(\mathbb C\) descends to \(L\). A given chain involves finite length and degree, and its parameter conditions are field formulas over \(L\) as above. Algebraically closed subfields are elementary in the field language. Thus the restriction of the relation is exactly \(R_{Y_L}\), which is computably enumerable in the computable copy. [Rabin, *Computable Algebra, General Theory and Theory of Computable Fields*](https://doi.org/10.1090/S0002-9947-1960-0113807-4)

In the expanded language \(L\) is still elementary in \(\mathbb C\). Given finitely many parameters in \(L\) and a finite witness tuple in \(\mathbb C\), there is a field automorphism of \(\mathbb C\) fixing the parameters and moving that tuple into \(L\). Embed its finitely generated field over the parameters into \(L\) using spare transcendence basis elements, and extend the isomorphism to algebraic closures and then to \(\mathbb C\) by extending transcendence bases. Every such automorphism preserves the geometrically defined \(R_Y\) and the rational anchor. Tarski–Vaught gives the assertion. Replacing field operations and the enumerable predicate on this fixed countable presentation by arithmetic definitions translates its individual first-order sentences effectively into arithmetic sentences. In the reverse direction interpret arithmetic as above. This proves the many-one equivalence for both predicates. The same two reductions work over a countable computably presented characteristic-zero field with the chain predicate enumerable there: verifying basepoint freeness of univariate tuples is effective by polynomial gcd, including the point at infinity. In particular they work over the real algebraic numbers.

**Real field.** We show first that the internally represented integers \(nP\) can be matched definably with ordinary nonnegative integers on the real line. The real locus of \(y^2=x^3-2\) is a compact connected one-dimensional Lie group, hence a circle. Positive multiples of the infinite-order \(P\) are dense in it. The rational numbers \(f(t)=x(tP)\), for positive integer \(t\), are consequently dense in the interval \((2,3)\). Their exact signed numerators and positive denominators are computable from \(t\), by rational elliptic arithmetic. The graph of that computation is first-order definable inside the interpreted standard integers. [Real elliptic uniformization](https://people.math.rochester.edu/faculty/doug/otherpapers/Husemoller.pdf#page=43)

For an ambient real \(r\) and an internally represented rational \(q_0\), both in \((2,3)\), the following formula expresses \(r<q_0\): there exists an internal positive \(t\) whose actual elliptic coordinate satisfies \(r<x(tP)\) in the real field and whose internally computed fraction satisfies \(f(t)<q_0\) in the interpreted arithmetic. Density gives both directions. Reversing the two inequalities expresses \(q_0<r\). Their joint failure identifies equality across the two sorts. Order is definable in the real field. For an ambient \(m>0\), compare \(2+1/(m+1)\) with the internally computed \(2+1/(n+1)\) for some internal \(n\ge1\). They agree exactly for the ordinary positive integers \(m=n\). Adding zero defines the actual subset \(\mathbb N\subset\mathbb R\).

The field with this subset can quantify over all subsets of \(\mathbb N\). For instance encode a subset by the real \(\sum_{k\ge0}d_k5^{-k-1}\), with digit 3 for membership and 1 otherwise. Integer arithmetic defines powers of 5, and comparisons with rational endpoints recover each digit without endpoint ambiguity on these codes. One can quantify over arbitrary reals in \([0,1]\) using the digit-3 test, identifying two codes extensionally. Every subset occurs. Conversely standard second-order arithmetic codes reals by fast Cauchy sequences of rationals and translates field operations and order. A chain can be described by integer lengths and degrees and a set coding its finite list of real coefficients. This translates the binary \(R_Y\) predicate as well as \(U_a\); hence the upper bound matches the lower bound.

In fact both predicates are definable in the real field with \(\mathbb N\) named. To implement the preceding chain description inside that field, one real codes a subset of \(\mathbb N\) as above. A fixed arithmetic pairing function can therefore code tables of digits for finitely many arbitrary real numbers, after a semialgebraic injection of the line into \((0,1)\). The equality of a decoded digit sequence to a specified real can be checked by comparison to every rational interval of the successive prefixes, using the named standard integers. This permits quantification over finite arrays of field coefficients of unbounded length, evaluation of a coded finite list of polynomial operations by a coded table of intermediate results, and verification of each curve and endpoint. It proves interdefinability. This coding principle is classical for the real field with the integers named. The geometric contribution here is furnishing the predicate by a single Manin class. [Hieronymi and Tychonievich](https://arxiv.org/abs/1203.6299)

The real algebraic subfield and the real field therefore give genuinely different expanded theories. One explicit distinguishing sentence asks for a real whose digit-3 membership set is the halting set of a fixed universal machine. The ordinary integers, powering and that halting predicate are interpreted as above. The dense-cut argument also identifies ordinary integers in the real algebraic subfield. Every real algebraic number has computable digits (with a fixed convention at terminating expansions), whereas the full real field contains the indicated Cantor code. This difference occurs even though the same integer codes and the same answers for their marked chain tests work in both fields.

## One morphism realises a spectrum of group actions

Let \(\mathcal C=S_b^{-1}\mathrm{Sm}(\mathbb Q)\) be the category of smooth varieties with birational morphisms inverted. For a smooth source \(X\) and smooth proper target \(Y\), Kahn and Sujatha identify \(\mathcal C(X,Y)\) naturally with \(Y(\mathbb Q(X))/R\). Write \(j_w=j\circ A_w\) for the actual maps from \(B_0\). The generic-point argument above proves
\[
 j_u=j_v\ \text{in }\mathcal C \quad\Longleftrightarrow\quad q(u)=q(v).
\]
Indeed the two generic images are vertices. An \(R\)-chain gives a graph walk and hence the scalar-cleared matrix equality at the generic point. A word of \(H\) gives actual conic edges in the reverse implication. The \(A_w\) are distinct in \(\mathcal C(B_0,B_0)\) because \(B_0\) has only constant rational curves. Thus we have one genuinely free subgroup \(F_r\) of source automorphisms. [Kahn–Sujatha, Theorem 1](https://arxiv.org/abs/0805.3753)

For any finitely generated subgroup \(L\le F_r\) the orbit of \(j\) under precomposition by \(L\) is a copy of \(q(L)\) with its regular right action. Its faithful permutation group is \(L/(L\cap\ker q)\). Each finitely generated subgroup of \(G\) is obtained by choosing finitely many lifts of generators to \(F_r\). Higman's theorem now gives the asserted exact classification. This is an existence statement up to group isomorphism. The variety, the map, and the ambient free group are fixed. No algorithm for recognising isomorphism types of the resulting groups is required.

For a concrete automorphism group, write \(H_T(X)=\mathbb Z[\mathcal C(X,T)]\) for the free abelian group on the indicated maps, as a presheaf on \(\mathcal C\). These are the linearised representable functors. For smooth proper \(T\), their values on smooth integral schemes also have the description by zeroth transfer-free \(\mathbb A^1\)-homology. [Shimizu, Corollary 4.2](https://arxiv.org/pdf/2002.05918#page=18)

On \(H_{B_0}\oplus H_Y\) take the block diagonal automorphisms induced by the generators \(A_w\) on the first summand, and the shear \((x,y)\mapsto(x,y+j_*x)\) induced by \(j\). Denote the group they generate by \(\Gamma\). The conjugates of the shear add the maps induced by the \(j_w\), with the index possibly inverted depending on conjugation convention. Two such lower triangular shears commute. Distinct elements \(g=q(w)\) index linearly independent maps: evaluate a combination at \([\mathrm{id}_{B_0}]\in H_{B_0}(B_0)\) and use the distinct basis symbols \([j_w]\) in \(H_Y(B_0)\). The diagonal free group is faithful and has trivial intersection with the shear subgroup. Consequently
\[
 \Gamma\simeq \mathbb Z[G]\rtimes F_r,
\]
with \(F_r\) permuting the additive basis of the group ring by the regular action through \(q\) (in a right-action convention, right multiplication by the inverse). Every group word can be expanded effectively into a free-group word and a finite signed list of \(G\)-words. Equality on these expressions is enumerable: freely reduce the first component, and enumerate matchings of positive and negative basis occurrences and proofs of the corresponding equalities in the finite presentation. Conversely two conjugates of the one shear agree exactly when their \(G\)-labels agree. The entire word-equivalence relation of this fixed finitely generated group is therefore universal among computably enumerable equivalence relations.

There is also a word-problem consequence on finite sums of suspension spectra, without taking an additive functor category. In the \(S^1\)-stable motivic homotopy category over \(\mathbb Q\), use
\[
 \mathbf 1\ \oplus\ \Sigma^\infty_{S^1}(B_{0,+})\ \oplus\ \Sigma^\infty_{S^1}(Y_+).
\]
Use diagonals for \(A_w\), the elementary shear in position \((2,1)\) for the point \(b\), and that in \((3,2)\) for \(j\). Conjugation by the diagonal replaces the point map by \(e_w=A_w b\). In the additive category the commutator of the latter two shears, taken in the order \((3,2),(2,1)\), is the shear in \((3,1)\) adding \(j e_w\). This follows by multiplying the three-by-three unitriangular matrices, whose off-diagonal squares vanish individually. Shimizu's Corollary 4.2 and Remark 4.10 identify the group of these point symbols with the free abelian group on \(Y(\mathbb Q)/R\), compatibly with the point maps. Thus two explicitly produced commutators agree exactly when their \(G\)-words agree. This proves universal hardness on a family of words in a single finitely generated automorphism group in this category. The upper bound for the whole word problem above applies to the linearised representables. [Shimizu, Remark 4.10](https://arxiv.org/pdf/2002.05918#page=20)

## Universal integral Chow collapse on the source

For *every* extension \(K/\mathbb Q\) we now show
\[
 j_*\alpha=\deg(\alpha)[j(0)] \qquad (\alpha\in\mathrm{CH}_0(B_{0,K})).
\]
The two scalar edge types were introduced specifically for this strengthening. They ensure \(j(x)\) and \(j([s]x)\) are \(R\)-equivalent for \(s=2,M_0\) and every \(K\)-rational point \(x\) of \(B_0\). The points hence have the same class as zero-cycles: a principal divisor on the parameter line has these two values as its pushforward difference.

For \(x=(x_1,\ldots,x_8)\) put \(F_x(t)=[j(tx)]-[j(0)]\) for nonnegative integers \(t\). On an elliptic curve \([t x_i]=[O]+t([x_i]-[O])\) in the integral Chow group by the identification of its degree-zero divisor classes with the elliptic group law. Expanding the external product of these eight identities and pushing forward by \(j\) gives an identity of values \(F_x(t)=\sum_{i=1}^{8}c_it^i\) with coefficients in the abelian group \(\mathrm{CH}_0(Y_K)\). In particular this uses no division in a Chow group.

The polynomial with abelian-group coefficients \(p(t)=F_x(2t)-F_x(t)=\sum_i(2^i-1)c_i t^i\) vanishes at all nonnegative integers. In the basis of falling factorial polynomials \(t^{\underline{i}}\), the change of basis from monomials is integral unitriangular. If \(b_i\) are the coefficients in this basis, then \(\Delta^ip(0)=i!b_i=0\). Thus \(8!\) kills every \(b_i\) and every \((2^i-1)c_i\). Our choice of \(M_0\) kills every \(c_i\). We conclude \(F_x(1)=F_x(M_0)=0\). For an arbitrary closed point of \(B_{0,K}\), apply the pointwise identity over its finite residue extension and push it down to \(K\). Additivity on cycles yields the formula.

In particular the maps \(j_w\) have identical pushforwards on integral zero-cycles after *every* field extension. Their equality as maps in birational localisation nevertheless realises the entire universal word relation. The point classes in transfer-free \(S^1\)-stable motivic homotopy separate exactly the same coded pairs. Passing to ordinary zero-cycles loses all those distinctions on the source. No claim about every zero-cycle on the target is needed.

Over \(\mathbb C\) this gives a further exact comparison. The designated point maps all agree after \(\mathbb P^1\)-stabilisation. Asok and Haesemeyer identify the group of such stable point symbols with the twisted Chow–Witt group of zero-cycles, with comparison to \(\mathrm{CH}_0\) induced by forgetting the quadratic data. In top degree over \(\mathbb C\) this forgetful map is an isomorphism. Indeed all closed points have residue field \(\mathbb C\), for which the rank map from the Grothendieck–Witt group to \(\mathbb Z\) is an isomorphism, including one-dimensional twists. In the preceding term of the residue complex the map from twisted Milnor–Witt \(K_1\) onto Milnor \(K_1\) is surjective (trivialize the one-dimensional twist over the residue field). The differentials commute with forgetting. The two cokernels therefore agree. Naturality of the Hurewicz map identifies the image of a point with its ordinary point cycle. Thus the computably universal relation of the \(S^1\)-stable *point* symbols becomes a single class on exactly the same inputs in \(\mathbb P^1\)-stable homotopy over \(\mathbb C\). [Asok–Haesemeyer, Theorems 4.3.1–2](https://arxiv.org/pdf/1108.3854#page=38)

## A finite-type representability consequence

Kahn and Sujatha also ask about internal Homs in their Question 8.8(5). There is an exact criterion when the target is an abelian variety. Work over an algebraically closed field \(k\) of characteristic zero in \(\mathcal C=S_b^{-1}\mathrm{Sm}(k)\). For any smooth projective connected \(X\) and any abelian variety \(A\), the internal Hom \([X,A]\) exists as a finite-type object precisely when \(\operatorname{Hom}_{\rm ab}(\operatorname{Alb}X,A)=0\). When it exists it is \(A\). In particular \([E,E]\) does not exist for any elliptic curve \(E\). This is a separate consequence of the birational Hom formula and abelian rigidity. [Kahn–Sujatha, §8.8](https://arxiv.org/pdf/0805.3753#page=60)

To prove the criterion, fix \(x_0\in X(k)\). Products survive this localisation: product with a fixed variety preserves birational arrows, so products descend as bifunctors and the usual natural pairings, diagonals and projections still satisfy the cartesian identities. For a smooth integral test variety \(T\), a localised map from \(T\times X\) to \(A\) is an actual morphism. Indeed the Hom formula gives rational maps into \(A\), where \(R\) is equality, and Weil's extension theorem makes each rational map regular. Subtract its evaluation on \(T\times\{x_0\}\). Abelian rigidity then shows that the remaining map is independent of the \(T\)-coordinate: applying the rigidity lemma to its difference from its value on \(\{t_0\}\times X\) uses properness of \(X\) and connectedness of \(T\). The pointed morphism \(X\to A\) thus obtained is the composite of the Albanese map with a unique abelian homomorphism. Conversely each such homomorphism and each translation parametrised by \(T\to A\) give a family. This proves representability by \(A\) when the homomorphism group vanishes. [Milne, *Abelian Varieties*, §§2–3](https://jmilne.org/math/articles/1986b.pdf)

If there is a nonzero homomorphism, its integer multiples are pairwise distinct. Were a finite-type object to represent the functor, replace it birationally by a smooth projective model using resolution and a projective closure of a dense affine open. Every localised point of that model is represented by an ordinary \(k\)-point by the proper-target Hom formula. Its evaluation map would be an actual family as above, realising at most one homomorphism on each connected component. There are only finitely many components, contradicting the infinitely many multiples. The obstruction concerns representability inside the finite-type category.

## Verification scope

The geometric, model-theoretic and motivic arguments above are written proofs. Five Lean lemmas check the elliptic-orbit recurrence in an additive group, the integer polarization identity, recovery of the square at a code, the interpreted multiplication formula for an infinite-order point, and the triangular commutator identity for additive groups. The global theorems use the stated literature and the constructions in the text.

```lean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Abel
import Mathlib.Algebra.Group.Hom.Basic

namespace ManinTrace

def parabolaStep {A : Type*} [AddCommGroup A] (p : A) (v : A × A) : A × A :=
  (v.1 + p, v.2 + (v.1 + v.1) + p)

theorem parabola_step_graph {A : Type*} [AddCommGroup A] (p : A) (n : ℤ) :
    parabolaStep p (n • p, (n * n) • p) =
      ((n + 1) • p, ((n + 1) * (n + 1)) • p) := by
  have h : (n + 1) * (n + 1) = n * n + n + n + 1 := by nlinarith
  simp [parabolaStep, h, add_zsmul, add_assoc]

theorem square_trace_recovers_mul (a b c : ℤ) :
    (a + b) * (a + b) = a * a + b * b + 2 * c ↔ c = a * b := by
  constructor <;> intro h <;> nlinarith

def squareTrace {A : Type*} [AddCommGroup A] (p x y : A) : Prop :=
  ∃ n : ℤ, x = n • p ∧ y = (n * n) • p

theorem trace_at_code {A : Type*} [AddCommGroup A] (p : A)
    (faithful : Function.Injective (fun n : ℤ => n • p)) (a : ℤ) (u : A) :
    squareTrace p (a • p) u ↔ u = (a * a) • p := by
  constructor
  · rintro ⟨n, hn, hu⟩
    exact faithful hn ▸ hu
  · intro hu
    exact ⟨a, rfl, hu⟩

theorem interpreted_product {A : Type*} [AddCommGroup A] (p : A)
    (faithful : Function.Injective (fun n : ℤ => n • p)) (a b c : ℤ) :
    (∃ x y z : A, squareTrace p (a • p) x ∧ squareTrace p (b • p) y ∧
      squareTrace p (a • p + b • p) z ∧ z = x + y + (c • p + c • p)) ↔ c = a * b := by
  rw [← add_zsmul]
  simp only [trace_at_code p faithful]
  constructor
  · rintro ⟨x, y, z, rfl, rfl, rfl, hz⟩
    rw [← add_zsmul, ← add_zsmul, ← add_zsmul] at hz
    have h := faithful hz
    nlinarith
  · rintro rfl
    refine ⟨_, _, _, rfl, rfl, rfl, ?_⟩
    rw [← add_zsmul, ← add_zsmul, ← add_zsmul]
    congr 1
    nlinarith

theorem triangular_commutator {A B C : Type*}
    [AddCommGroup A] [AddCommGroup B] [AddCommGroup C]
    (e : A →+ B) (j : B →+ C) (a : A) (b : B) (c : C) :
    let upper (u : B →+ C) (x : A × B × C) := (x.1, x.2.1, x.2.2 + u x.2.1)
    let lower (v : A →+ B) (x : A × B × C) := (x.1, x.2.1 + v x.1, x.2.2)
    upper j (lower e (upper (-j) (lower (-e) (a,b,c)))) = (a,b,c + j (e a)) := by
  dsimp
  simp [map_add, map_neg]
  abel

end ManinTrace
```
