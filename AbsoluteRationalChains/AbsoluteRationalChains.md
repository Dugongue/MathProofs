# Absolute undecidability of rational-chain reachability

## The pointwise problem

There is a fixed smooth projective geometrically integral variety \(Y/\mathbb Q\) with ample canonical bundle and an effective system of rational marks \(P_w\), indexed by reduced words in a finite alphabet, with these properties.

1. Over **every** extension field \(K/\mathbb Q\), Manin \(R\)-equivalence on the marks is the same universal computably enumerable equivalence relation. In particular it is undecidable whether two specified rational points can be joined by a chain of complex rational curves on this fixed variety.
2. Every positive instance has a chain of embedded conics. On the marks, shortest chain length, allowing maps of arbitrarily high degree, is a subgroup word metric. The least total degree of a chain is exactly twice its length minimum. Each bounded-length test is decidable. No computable function of the input words bounds the necessary length on all positive instances.
3. In one smooth projective model outside a fixed finite set of primes, **every** marked pair is joined over every good residue field. For fixed marks their shortest lengths over these finite fields converge to their characteristic-zero distance in the extended nonnegative integers. In particular a negative instance is joined at every good prime, with shortest lengths tending to infinity.
4. On this same target, equality of the two point maps in the unstable motivic homotopy category and equality after localization of smooth varieties at birational morphisms are each universal for computably enumerable equivalence relations on these inputs.

The words and the coordinates of both points are finite input data. A reduction between equivalence relations is a total computable function on the individual inputs preserving and reflecting equality of classes. A computably enumerable equivalence relation can itself be decidable. Universality means that every such relation reduces to this particular one. These assertions concern two specified points. A variety's rational connectedness is a different predicate about general points.

## A projective realization of a group action

Let \(B/\mathbb Q\) be an abelian variety and \(S\) a nonempty finite list of automorphisms defined over \(\mathbb Q\). Give \(B(K)\) the undirected graph with edges from \(x\) to \(sx\) for \(s\in S\). We construct \(B\hookrightarrow Y\) inducing precisely its graph metric on \(B(K)\) for every \(K/\mathbb Q\). Equal points have distance zero. Distances in different components are infinite.

Choose a very ample line bundle \(L\) on \(B\). Put \(B\) in a common projective block by its complete \(L^2\)-embedding. For each \(s\), use a further disjoint projective coordinate block dual to the sections of \(L\otimes s^*L\). Over \(x\in B\) take the projective line of pairs
\[
 [u:v],\qquad u\in L_x^\vee,\quad v\in L_{sx}^\vee .
\]
This notation denotes the projectivization of the direct sum, so no trivialization is required. Map this line bundle of projective lines into the combined projective space by the following linear functionals in the common and the \(s\)-specific blocks respectively:
\[
 a\longmapsto u^{\otimes 2}a(x)+v^{\otimes 2}a(sx),\qquad
 b\longmapsto (u\otimes v)b(x).
\]
All other blocks are zero. Simultaneous rescaling multiplies every coordinate by the same square. At the endpoints the common system has no base point. In the interior the mixed system has none either. The formulas thus define morphisms on projective bundles. Take the reduced union \(Z\) of their proper images. Their endpoints lie on the same embedded \(B\).

Outside the common block exactly one mixed block is nonzero. Its projective direction is the embedding of \(x\) by \(L\otimes s^*L\), so it recovers \(s,x\) algebraically, including over a nonclosed field. The complement of this open is set-theoretically \(B\), since every geometric point of each proper image has a preimage. If \(x\ne sx\), the two endpoint coefficient vectors are linearly independent and the nonzero mixed coefficient belongs to a separate block. Their fibre image is an embedded quadratic Veronese conic. If \(x=sx\), its fibre image lies on a line meeting \(B\) only at \(x\).

Every nonconstant map \(\mathbb P^1_K\to Z_K\) belongs to one of these fibre images. Indeed the irreducible source maps into a single closed piece. An image contained in \(B\) is constant, by the absence of rational curves on abelian varieties. Otherwise the mixed direction gives a rational map to \(B\), which extends by properness and is constant. Its value is \(K\)-rational. By closedness of the fibre image the whole map takes values in that image. This argument works also over finite fields when the input abelian variety and bundles are defined there.

To compare distances, give each ordinary graph edge length one. Send a vertex to itself and a point outside \(B\) to the midpoint of its decoded edge, assigning points over a loop to its vertex. Any rational-curve step has assigned endpoints on the same closed edge. A nonloop step moving a positive distance has degree at least two because its image is an embedded conic. Thus a chain moving between vertices has at least their graph distance in steps and at least twice that distance in total degree. A shortest graph path gives conics over \(K\) with \(K\)-rational endpoint parameters attaining both bounds. Parallel edges do not affect these bounds.

## Putting the graph in a smooth canonically polarized variety

Here are the envelope details. Embed \(Z\subset\mathbb P^m\) as above and take a smooth projective elliptic curve \(C/\mathbb Q\) with rational origin. In \(V=\mathbb P^m\times C^N\) put \(F=\mathbb P^m\times\{0\}\), where \(0\) denotes the origin tuple. Choose \(a>m+1\) sufficiently large that degree-\(a\) equations generate the ideal sheaf of \(Z\), and choose a finite nonempty list of \(c\) such generators. Take \(N>c+m\). Let \(H\) be a large power of a very ample bundle on \(C^N\), and take \(c\) sections of \(M=\mathcal O(a)\boxtimes H\) with the specified restrictions to \(F\).

First jets of \(H\) at \(0\) can be assigned freely. The transverse derivatives along \(F\) can therefore be chosen with independent coefficients in the degree-\(a\) spatial forms. At each geometric point of \(Z\) the failure of the normal \(c\)-by-\(N\) matrix to have full rank has codimension \(N-c+1>\dim Z\). An incidence dimension count gives rational choices of these jets for which the zero scheme is smooth along \(Z\). Away from \(F\), independent variations by sections vanishing twice on \(F\) realize all first jets. To see this, square a section of the original very ample base bundle vanishing at \(0\) and nonzero at the chosen base point, then multiply by sections of the remaining very ample product bundle. If \(d=\dim V\), being a singular common zero imposes \(c\) value conditions and derivative rank-failure codimension \(d-c+1\). Their sum exceeds \(d\). Excluding the closure of this bad incidence leaves a nonempty rational parameter open.

The resulting smooth complete intersection \(Y\) satisfies \(Y\cap F=Z\) as schemes. In the Koszul resolution the inverse positive powers of \(M\) have vanishing cohomology below \(d\) by Serre duality and Kodaira vanishing. Since \(c<d\), this gives \(H^0(Y_{\overline{\mathbb Q}},\mathcal O)=\overline{\mathbb Q}\). Connectedness and smoothness give geometric integrality. Adjunction gives ample canonical bundle since \(ca>m+1\) and \(C^N\) has trivial canonical bundle. Embed by restriction of \(\mathcal O(1)\boxtimes H\) to preserve the conic degrees. Projecting any rational curve to \(C^N\) gives a constant. Successive curves of a chain starting on \(Z\) therefore remain in the fibre \(Z\) over every field extension. All the choices consist of fixed rational projective data. One can enumerate candidate sections and test the stated geometric rank conditions by polynomial elimination.

## From finite presentations to rational points

Take a finitely presented group with a universal computably enumerable word-equivalence relation. Miller's theorem gives one, and Nies and Sorbi give a construction with uniformly effectively inseparable word classes. Embed it, by Bridson's Theorem B, in a finitely presented group \(G\) with no nontrivial finite quotients. Substitution of the fixed words for the images of generators is a computable reduction, so word equality in \(G\) is still universal. Word equality in a finite presentation is computably enumerable by enumerating products of conjugates of defining relators. [Nies and Sorbi, Theorem 2.5, Corollary 2.6 and Theorem 3.2](https://arxiv.org/abs/1609.03371) · [Bridson, Theorem B](https://arxiv.org/abs/math/9810188)

Fix a finite presentation with free group \(F_r\), quotient map \(q\colon F_r\to G\), and kernel \(N_0\). In \(D=F_r\times F_r\) use the subgroup
\[
 H=\{(a,b)\mid q(a)=q(b)\}.
\]
It is generated by finitely many diagonal pairs of free generators and the pairs \((r_j,1)\) for the defining relators. Conjugating by diagonal words produces the entire \(N_0\times 1\), and factoring out a diagonal pair expresses every element displayed above. This is the fibre-product construction of Mihailova. [Mihailova's paper](https://www.mathnet.ru/eng/sm4223)

For clarity, here is a faithful integral representation with a free rational orbit. The matrices
\[
 U=\begin{pmatrix}1&2\\0&1\end{pmatrix},\qquad
 V_1=\begin{pmatrix}1&0\\2&1\end{pmatrix}
\]
freely generate a free group. On the real projective line nonzero powers of \(U\) send \(|t|<1\) into \(|t|>1\), and nonzero powers of \(V_1\) send \(|t|>1\) into \(|t|<1\). The free-product ping-pong lemma applies since both cyclic factors are infinite. The conjugates \(V_1^i U V_1^{-i}\), \(1\le i\le r\), freely generate a copy of \(F_r\), as seen by expanding a reduced product of powers and grouping identical adjacent indices. Represent each factor of \(D\) by these matrices. It acts on two ordered pairs of column vectors by left multiplication, one pair for each factor. Realize their eight entries as points of the elliptic curve \(E\colon y^2=x^3-2\). Integer matrices act by group morphisms and determinant one gives automorphisms of \(B=E^8\). The point \(P=(3,5)\) has infinite order by Nagell–Lutz since \(25\nmid108\). In each matrix block take the two columns \((P,0)\) and \((0,P)\), with \(0\) the elliptic origin. The resulting point \(b_0\in B(\mathbb Q)\) has trivial stabilizer in \(D\), because the matrix entries can be recovered from the multiples of \(P\). This remains true over every extension of \(\mathbb Q\).

Apply the projective construction to \(B\) with the listed generators of \(H\) as automorphisms. For \(w\in F_r\), put \(P_w=(w,1)b_0\). Reduced words give distinct rational points with computable coordinates. An element carrying \(P_u\) to \(P_v\) must be \((vu^{-1},1)\) by freeness. Its membership in \(H\) is precisely \(q(v)=q(u)\). Consequently
\[
 d_{R,K}(P_u,P_v)=
 \begin{cases}
 |(vu^{-1},1)|_H & q(u)=q(v),\\
 \infty & q(u)\ne q(v).
 \end{cases}
\]
The length is with respect to the displayed symmetric generator set and every \(K/\mathbb Q\) gives the same value. For a given integer bound one can enumerate the finitely many candidate products and compare free words. A computable upper bound on positive instances would decide word equality in \(G\). The result over \(\mathbb C\) concerns rational inputs on a fixed complex variety and requires no convention for encoding arbitrary complex numbers.

## Finite reductions and a computable limit

The kernel \(N_0\) has the same image as \(F_r\) in every finite group image of \(F_r\): the quotient of that finite image by the image of \(N_0\) is a finite quotient of \(G\). Together with the diagonal generators this makes the image of \(H\) equal to that of \(D\) in every finite quotient of \(D\).

Spread the finite projective data out over \(\mathbb Z[1/M]\), increasing \(M\) as needed for smoothness, the abelian schemes, the closed embeddings, and the stated fibre identity. The conic-bundle maps are proper. After discarding finitely many primes their images still cover the entire graph scheme set-theoretically: the constructible locus of uncovered points projects to a constructible subset of the base missing its generic point. The corresponding mixed projections and embedding formulas survive by construction. In particular the graph-metric proof applies in every remaining residue characteristic. All rational vertex marks extend over the base by properness of the elliptic scheme and the integral matrix action. The projections of rational curves to abelian varieties remain constant also in positive characteristic.

At any good prime \(p\), \(D\) acts on the finite set \(B(\mathbb F_p)\). Its image and that of \(H\) agree, so every marked pair is connected by conics over \(\mathbb F_p\). The same statement holds geometrically in that fibre. Indeed starting from a rational vertex the only vertex moves over any extension are by the same generators. For every fixed integer \(b\), the test for distance at most \(b\) compares finitely many points \(hP_u\) with \(P_v\). An unequal pair of rational sections agrees modulo only finitely many good primes, since the equalizer is closed and misses the generic point. Hence outside a finite set depending on \(u,v,b\), the bounded test agrees exactly with its characteristic-zero value. This proves both eventual equality for finite distances and divergence for infinite distances. It gives a decision algorithm at a fixed good prime by breadth-first search in the finite orbit.

There is a simultaneous approximation statement. Fix \(u,v\) and finitely many \(p\)-adic neighborhoods of \(P_v\) in the vertex variety. For every selected prime the compact group \(E(\mathbb Q_p)\) has open subgroups of finite index, supplying neighborhoods in all eight coordinates. Choose a common exponent \(m\) annihilating the selected finite quotients. Congruence of the acting matrices modulo \(m\) then suffices for these approximations. Since \(N_0\) and \(F_r\) have the same image modulo \(m\), choose \(n\in N_0\) with the matrix of \(vu^{-1}\) modulo \(m\). The rational mark \(P_{nu}\) belongs to the global class of \(P_u\) and to all the prescribed neighborhoods. Thus, taking only the designated marks in each class, all classes have the same closure in the finite adelic vertex space. For an inequivalent pair the characteristic-zero theorem still prevents an actual chain over any \(\mathbb Q_p\).

## Word metrics and filling functions

More generally the same construction works for any finitely generated \(H\le F_2\times F_2=D\) acting on the eightfold above. Mark the entire orbit \(Db_0\). The maximum shortest rational-chain length from \(b_0\) to a connected \(g b_0\) with \(|g|_D\le n\) equals the subgroup distortion function
\[
 \max\{|g|_H:g\in H,\ |g|_D\le n\}
\]
exactly, for the fixed generating sets. Olshanskii and Sapir's Theorem 2 identifies the collection of these functions, up to the usual coarse equivalence, with the Dehn functions of finitely presented groups. Thus as the target varies, **every finitely presented group filling-growth type** occurs as a rational-chain distance profile over \(\mathbb C\). The input size here is ambient word length. This is a comparison of mathematical witness sizes and makes no polynomial coordinate-height assertion. [Olshanskii and Sapir, Theorem 2](https://arxiv.org/abs/math/9811107)

## Two categorical decision problems

For a smooth projective target \(Y\) over a characteristic-zero field \(k\), the natural map from ordinary point morphisms identifies their classes in the unstable \(\mathbb A^1\)-homotopy category with \(Y(k)/R\). Independently, localizing the category of smooth varieties at birational morphisms gives the same set of morphisms from \(\operatorname{Spec}k\) to \(Y\). Applying these identifications to the actual maps defined by \(P_u,P_v\) transfers the same reduction to both equality problems. This applies to \(k=\mathbb Q,\overline{\mathbb Q},\mathbb C\), with the same target after scalar extension. In ordinary complex topology all of these point maps are homotopic because \(Y(\mathbb C)\) is path connected. [Homotopy theory of schemes and R-equivalence](https://arxiv.org/abs/2311.00092) · [Kahn and Sujatha, Birational geometry and localisation of categories](https://arxiv.org/abs/0805.3753)

These arguments give a written proof of geometric, arithmetic and categorical consequences. The external group-theoretic and motivic theorems are used in their published or cited forms.
