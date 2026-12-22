# Exact rational rates over rings and the geometry of fits

A ring is commutative, nonzero and unital. For a single-unicast instance a width $t$ fit of length $l$ over $R$ assigns matrices $E_i:R^t\to R^l$ and $D_i:R^l\to R^t$ with $D_iE_i=I$ and $D_iE_j=0$ on every ordered interference pair $ij$. The messages other than the demand unknown to receiver $i$ are its interferers. We require both encoding and decoding linear. Undirected means that interference is symmetric. Write $L(G,t)$ for minimum length and $W(G,r)$ for the positive widths with a fit of length $rt$, with integrality implicit. An interference clique forces length at least its size times width, by reduction to a residue field.

The argument uses [Nunley, The threshold of two, sections 5–6](https://hexagonmath.org/pdf/2612.05480v2), denoted T, and [Nunley, Prime spectra, Proposition 18](https://hexagonmath.org/pdf/2612.05482v2), denoted P. Section references below are to these versions. We address exact widths over rings where dimension counts alone can miss nilpotent equations.

## Theorem 1. Denominator scaling over semilocal rings

Fix rational $r>2$ with reduced denominator $b$. Given a nonempty undirected instance $G$ in which every vertex belongs to an interference triangle, one can construct an undirected instance $H$ with the following properties over every semilocal ring, including every finite ring.

$$
L(H,t)\ge rt,\qquad W(H,r)=b W(G,3),\qquad
L(H,bs)-rbs\le L(G,s)-3s .
$$

The construction does not depend on the ring.

**Construction.** Adding $h$ vertices that interfere with everyone adds exactly $ht$ to length. Split off their columns using the corresponding decoders. The remaining kernel is projective of constant rank, hence free over a semilocal ring. Indeed lift simultaneous residue bases by Chinese remaindering and apply Nakayama to the resulting map and its split kernel. This settles integer rates.

Otherwise write $r=h+2+a/b$ with $h\ge0$ and $0<a<b$. Add $a-1$ such vertices to $G$, obtaining $G'$ with every vertex in an interference clique of size $k=a+2$. Apply the two-anchor construction T Proposition 9 exactly as in T §6.4, with these cliques as frames, omitting preparation and symmetrizing missing arcs. Add $h$ universally interfering vertices at the end.

Write $e=1/b$ and $q=2+a/b$. The forward recipe of T §6.4 changes width $s$ and length $l$ on $G'$ to width $bs$ and length $l+2(b-1)s$ before the final addition. It works over rings because it uses whole blocks. Within each frame distinct blocks have zero cross pairings in both directions. The two exterior lists of $b-1$ coordinate blocks are common. In each walk or subsidiary cap the new messages use sets of $b$ blocks with the corresponding stacked rows. Each tested union at cap size $x$ can be enlarged to $b+bx$ blocks within the $2b+a$ available, leaving at least $b$ for the complementary choice. The simulation pairs use disjoint exterior lists and the old zero products. This proves the excess bound. Reduction to any residue field and the polymatroid lower bound of T Proposition 9 give the length lower bound.

**Reverse over Artinian local rings.** Strip off the final vertices. At length $qt$ take the rank function of a set of vertices to be the composition length of the sum of their column images divided by $t$ times the length of the ring. Also take the corresponding dimension function after reduction to the residue field divided by $t$. Both are polymatroids bounded by $q$ having unit increments on each directed demand conditioned on its interferers. Indeed the decoder splits off the demand.

For either function $g$ let $U$ denote the two anchors together and use the representatives $A_i,B_i,C_i$ of T §5.2. The two-step walk gives $g(U)\ge 2-2e$. The two capped paths give $g(U,A_i,B_i),g(U,C_i)\le 2-e$, since each successive cap adds at most $e$ after the common unit. Independence of $A_i,C_i$ forces

$$
2\le g(U,A_i,C_i)\le g(U,A_i)+g(U,C_i)-g(U)\le2.
$$

Thus $U$ has rank $2-2e$, adjoining $A_i$ adds $e$, and adjoining $B_i$ thereafter adds nothing.

A matrix of residue rank $j$ whose image length is $j$ times the ring length has split image of rank $j$. Pivot on a unit minor. The residual block has image of length zero, so vanishes. Consequently the anchor span $U$ and $U+A_i$ split with the prescribed ranks, and $B_i\subset U+A_i$ by length equality. In the quotient by $U$ the images of $A_i$ are free summands of rank $et$ in ambient rank $ket$.

Write $D$ for the decoder of $B_i$. It kills $A_j$ for any old interferer $j$, of which there is at least one by the frame. The image $D(U)$ has normalized length at most $g(U,A_j)-g(A_j)=1-e$. It has at least that much because $D(U+A_i)$ is the whole target and the increment from $A_i$ is at most $e$. The same reasoning over the residue field gives residue rank $(1-e)t$. Hence $D(U)$ splits. Modulo this image the decoder maps the projected $A_i$ onto a free module of equal rank, thus isomorphically, and kills all projected interference. This gives the fit of $G'$ at width $t/b$. Removing the first added vertices proves the assertion.

**Passage to arbitrary semilocal rings.** Each of the matrices of columns for $U,U+A_i,U+A_i+B_i$ and the matrix obtained by applying $D$ to the anchor columns has constant residue rank, and every minor one size larger vanishes. For the latter assertion first work in the finitely generated integer algebra of the fit entries. At any maximal ideal localize and reduce modulo every positive power of its maximal ideal. The resulting rings are Artinian local and the preceding proof applies. Krull intersection gives vanishing in the localization and hence globally by varying the maximal ideal. Base change returns the assertion over the given ring. Local pivoting now gives split constant-rank images globally, since the presented cokernels are locally free of constant rank and finitely presented. Equality of the two nested sums with and without $B_i$ follows locally from their identical residue images and splitting. All required projectives are free by semilocality. The same decoder construction finishes the proof. ∎

## Two constructions used below

**Exact matrix diagrams.** For a finite system of integer noncommutative polynomial equations use the directed single-unicast diagram of [Ganz, One extra symbol, §3](https://hexagonmath.org/pdf/2612.03015v1). At length three widths it realizes exactly solutions in square matrices of order the width over any local ring.

Here are the ring details. Use separate occurrences for each point. A point is a split column block of width $s$. To equate two occurrences $P,Q$ add fresh receivers $A,B$ missing respectively $P,Q$ and $A,P,Q$. The triple $B,A,P$ has invertible column matrix by triangular pairing, as does $B,A,Q$. Thus $P,Q$ are both the joint kernel of the two fresh rows. Equal copies extend by complementary basis blocks. Use chains to identify all copies. To request a basis triple let its second receiver miss the first, its third both predecessors. To request collinearity of three points let a fresh receiver miss all three. When the first two extend to a basis this forces containment of the third in their sum, since the fresh row kills them and pairs invertibly with its own block. Conversely use the complementary block.

Use coordinate points $H,V,O$, with $I,J$ on $H+O,V+O$. Require $H,V,O$, $H,V,I$, $H,V,J$, $I,O,V$ and $J,O,H$ as basis triples. Normalize so $I,J$ are the block columns $(1,0,1),(0,1,1)$ in vertical notation. Wires on $H+O$ completing $H,V$ are $X(A)=(A,0,1)$. The following intersections, each imposed by two collinearities, implement the gates.

$$
\begin{aligned}
D&=(H+V)\cap(I+J)=(1,-1,0),\\
Y(B)&=(X(B)+D)\cap(O+V)=(0,B,1),\\
F&=(X(A)+V)\cap(Y(B)+H)=(A,B,1),\\
X(A+B)&=(F+D)\cap(O+H),\\
D_A&=(J+X(A))\cap(H+V)=(A,-1,0),\\
X(AB)&=(Y(B)+D_A)\cap(O+H).
\end{aligned}
$$

These identities follow by matching coordinates. Each pair has invertible projection to two coordinate blocks. A split block contained in the indicated intersection equals it by the square left-inverse criterion. Use collinearity with $V$ for equality and reverse addition for subtraction. This construction also gives length $3s+1$ whenever the wires are evaluated exactly and each equality difference factors through a single free coordinate. Indeed on that test put the fresh demand block along the first axis and use row $(1,0,-A)$ on the three original blocks. If $B-A=uv$, put the extra row $v$ on the occurrence of $X(B)$ and add the decoder column $-u$. Each test has private occurrences. All other decoders can ignore the extra coordinate.

**Symmetry.** Use P Proposition 18 with the table of T §6.2. For a fixed directed graph on $n$ vertices, over local rings with residue field size above $6n+3$ the length $3s+h$ construction gives a symmetric fit at the same width and length $3s+3h$. The size cutoff needs to be independent of $s,h$. We include the justification.

First work over the residue field. After the two exterior additions of §6.2 the demand block $B$ has dimension $a=s+h$ and the complementary kernel $P$ has dimension $2a$. Choose a common map $\phi$ to the dual. Over a finite field of size $q$ choose all entries uniformly and independently. Its singularity probability is at most $1/(q-1)$ by exposing columns. For each receiver expose $\phi|_P$. Perfect pairing on $P$ and full column rank of its rows on $B$ cost at most two such failure probabilities, using a fixed square submatrix for the second test. Then $D_0=\operatorname{ann}\phi(P)$ complements $P$ and the projection $A$ of $B$ onto $P$ along $D_0$ has dimension $a$. The independent map on $B$ must pair perfectly with each of $A,D_0,B$. Each fails with probability at most $1/(q-1)$. The original demand pairing costs one more such probability unconditionally. A union bound works. Over infinite fields use the generic argument of T §6.2.

Lift the common pairing and form the same decompositions over the ring by unit determinants, using the free kernel of $\phi(B)$ in $P$ as complement to $A$. For the normalized matrix $K$ of T §6.2 with $K,1+K$ invertible, replace its scalar parameter by a polynomial $T_0$ in $K$. Modulo each distinct irreducible factor of the residue minimal polynomial choose a value avoiding $0,1,-x$ and the roots of $z^2=-x$, where $x$ denotes the class of the indeterminate. Combine by Chinese remaindering and lift coefficients. Then $T_0,T_0-I,T_0+K,T_0^2+K$ are invertible. The two arm parameters $T_0,-T_0^{-1}K$ commute with each other and $K$, so the same products in the table vanish and all self-pairings are invertible. Restrict to $s$ paired columns and rows, then split incidences by complementary bases as in T §6.3. Every vertex belongs to an interference triangle.

Conversely at length $3s$ each triangle gives a basis with dual rows. In each incidence position of P, $M_k,M_{k+1},L_k$ each complete the same adjacent pair $P_k,Q_k$ to a triangle. Hence their column images and decoder kernels agree, allowing the unsplit representatives. In T §6.1 the triangle $V,B,C$ forces both $X_j$ inside $B+C$. The triangles at $Z_j$ force $Y_j$ inside $X_j+O_j$. Thus $B,C,O_1,O_2$ span the ambient module since they span the triangle $Y_1,Y_2,C$. The decoder at $U$ kills all but $B$ among those four blocks and kills every original interferer. Its product with $B$ is surjective and therefore invertible. This recovers the old fit with the principal columns intact up to basis changes.

## Theorem 2. Local retractions onto arbitrary affine schemes

Fix rational $r>2$ of reduced denominator $b$. For every affine scheme $X$ of finite type over the integers there is an undirected instance $H$ whose width-$b$ fits at length $rb$ have the following property. For every field $K$ of sufficiently large cardinality and every $x\in X(K)$, there is a $K$-point $y$ of the fit scheme such that the pointed scheme germ of $X$ at $x$ is a retract of the germ of the fit scheme at $y$. Both germs are taken over the integers. The size threshold is uniform in $x$. The fit scheme is defined by the indicated matrix identities in affine space. In particular the assertion includes nilpotent structure.

**Proof.** Present $X$ by integer polynomial equations, with any fixed ordering of each monomial. Apply the matrix diagram, symmetry and Theorem 1. At scalar width the diagram takes exactly the specified equations. For the universal solution in the local ring at $x$, choose complementary columns and rows and the common pairing and private parameters by the preceding constructions over that ring. The last threshold construction uses only frame and exterior blocks. Since only finitely many elements and identities occur this gives a map on a neighborhood of $x$, with value $y$ at $x$.

In the local ring of the fit scheme at $y$ perform the reverse construction of Theorem 1, then the reverse symmetry operation and the frame normalization in the diagram. The recovered scalar wire values solve the polynomial equations, hence give a map to $X$ defined on a neighborhood. Verify the composite in the local ring at $x$. In the forward anchor walks the anchor span is exactly the two exterior lists together. Each representative $A_i$ projects modulo them to the original column line. Removing universally interfering vertices just discards the corresponding coordinate summands in this forward model. The reverse symmetry construction retains the old principal lines. Thus the original diagram configuration is recovered up to common invertible coordinates and changes of individual generators. At scalar width the three coordinate lines and $I,J$ fix projective coordinates uniquely, since a diagonal map preserving both normalized lines has all three entries equal. The recovered wire values therefore agree identically in the local ring. This proves the retraction after shrinking. ∎

In particular take $X$ defined by $p^N=0$ for a prime above the graph cutoff. The chosen point then lifts to the cyclic rings through exponent $N$ and cannot lift to exponent $N+1$. For arbitrary prescribed $p,N$ the same argument works over any sufficiently large finite residue extension using monic lifts of irreducibles to form the corresponding local extensions of the cyclic rings. The reverse germ applies to any proposed lift since an open set containing the closed point contains the image of the local spectrum.

## Theorem 3. Exact characteristic periods with bounded excess

At each rational rate $r>2$ of reduced denominator $b$ there is one undirected instance $H$ with

$$
rt\le L(H,t)\le rt+O_H(1)
$$

over every semilocal ring. For characteristic zero there is no attaining width. For positive characteristic $n$ the attaining widths are all divisible by $bn$ and include every sufficiently large multiple thereof. If all residue fields exceed a fixed cardinality, **every** positive multiple of $bn$ attains. Thus reduction through the tower $\mathbb Z/p^j$ gives precisely the successive eventual divisors $bp^j$, although the limiting rates agree.

**Proof.** Apply the same three constructions to the Weyl relation $AB-BA=I$. In width $s$ its trace forces $s=0$ in the ring. On the basis $1,x,\ldots,x^{s-1}$ take formal differentiation and multiplication by $x$ truncated at degree $s$. The residual is zero except for the top diagonal entry $-s$. Thus the diagram fits at length $3s+1$ for every width and at length $3s$ whenever the characteristic divides $s$. Place the residual only in the final equality test.

Over a local ring with large residue field the symmetry construction gives excess at most three and preserves exact widths. Over any semilocal ring with large residue fields the same construction works. All kernels arising in the forward argument are projectives of constant rank, hence free. Choose the pairing simultaneously by lifting residue choices by Chinese remaindering. The private polynomials lift the same way after padding coefficient lists by zeros. Theorem 1 then gives excess at most three at multiples of $b$. In the reverse direction the trace argument applies over each localization at a maximal ideal, hence in the original ring. This proves the necessities without a field-size restriction.

For an arbitrary semilocal ring and every sufficiently large degree $m$ choose a monic polynomial reducing modulo each maximal ideal to an irreducible of degree $m$ at finite residue fields, and to a power of the variable at infinite ones. Its quotient algebra is free of rank $m$ and semilocal, with all residue cardinalities above the fixed cutoff. Indeed maximal ideals contract to maximal ideals under this integral extension. It suffices to take $2^m$ above the cutoff. Restriction of scalars multiplies length and width by $m$. Starting at width $bn$ upstairs proves the eventual assertion. Fixing one such $m$ gives excess at most $3m$ at multiples of $bm$. At an intervening width restrict the input from the next such multiple and project the decoder outputs accordingly. This gives a uniform upper bound $3m+rbm$ and proves the theorem. ∎
