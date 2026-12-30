# Exact rational images on the extensions of one fixed plane

## Theorem

Let $S_1\supseteq\cdots\supseteq S_n$ be any finite nested list of computably enumerable subsets of $\mathbb Q$. View them in the affine chart of $\mathbb P^1$. The same result allows arbitrary nested computably enumerable subsets of $\mathbb P^1(\mathbb Q)$, including the point at infinity.

Assume the [Diophantine definition of the integers in the rationals](https://arxiv.org/abs/2611.16130). There exist a smooth rational Fano cubic $C/\mathbb Q$, **one fixed rational linear space** $L\subset C$, and morphisms
$$
 f_k:X_k\longrightarrow\mathbb P^1,\qquad
 X_k=\{\Lambda\subset C\mid L\subset\Lambda,\ \dim\Lambda=\dim L+k\},
 \qquad 1\le k\le n,
$$
with the following properties.

* The $X_k$ are the full extension schemes. They are smooth projective geometrically integral varieties of arbitrarily large dimension with ample canonical bundles. There is no larger geometric extension.
* Each $f_k$ is flat and surjective with geometrically connected fibres. It is smooth above a common open containing every real parameter. The smooth fibres there are geometrically integral with ample canonical bundles.
* On every flag of nested extensions the morphisms agree, scheme-theoretically. Their exact rational images satisfy
$$
 f_k(X_k(\mathbb Q))=S_k .
$$
  Over any parameter in $S_k$ one can choose a rational flag through level $k$.
* Every fibre at a rational parameter has index one and a nonempty étale Brauer–Manin set. This remains true after any number-field extension. In fact a single cubic number field gives simultaneous compatible sections of all the morphisms over the entire parameter line.
* Every adelic parameter on $\mathbb P^1$ lifts at each level to an adelic point of $X_k$ surviving étale Brauer–Manin descent. These points can be chosen compatibly on flags.

Only the passage from enumerable sets to projective families uses the arithmetic definition. There is no conjectural height input. In particular one fixed morphism can have undecidable rational image even when all its rational fibres have the stated index and descent properties.

## 1. Prescribing the accessible slices

Use the projective image construction in [Profiles, §2](../LinesAndFieldsOnCubics/Profiles.md) with ground field $\mathbb Q$ to obtain projective families $Y_i\to B=\mathbb P^1$ with rational images exactly $S_i$. In brief the integer definition and the Davis–Putnam–Robinson–Matiyasevich theorem give affine witnesses on the two charts. Compactify their graphs and apply [Poonen, Theorem 1.3](https://arxiv.org/pdf/0712.1782#page=2) to retain exactly the rational images of the affine opens.

Use [the smooth extension construction, §§2–5](../SmoothExtensions/README.md) with degree bound one. We describe all changes needed to make the parameter line part of the total extension scheme. Let $E$ be the elliptic curve $y^2=x^3-x$, with its finite set $E(\mathbb Q)$ of rational points. Put $A=E^R$ for $R$ chosen below, $T=A(\mathbb Q)$ as a reduced finite scheme and $a_0$ its origin. Use the finite scheme $Z$ of [Towers, §2](../LinesAndFieldsOnCubics/Towers.md) with primes three and five. It has local points everywhere, no rational point and closed points of both degrees.

Adjoin $B\times Z$ to $Y_n$ by disjoint union. Embed these enlarged families in disjoint coordinate blocks of $B\times\mathbb P^N$ with $N\ge1$. For each $j$, take equations of the union of blocks with indices $i\ge j$, of common bidegree $(e,d)$ with $e\ge4$ even and $d\ge1$. This is possible by taking all complementary monomial multiples, which recover the ideal sheaves on charts. Put these equations in column $j$ of a matrix $F(t,x)$ with disjoint rows for different columns. Write $t=[t_0:t_1]$ for the parameter and $x=[x_0:\dots:x_N]$. Pad with zero rows to a total of $m$ rows, with
$$
 m>\max(n,N+1),\qquad m\ge 3n(N+1).
$$
Choose $R$ so large that $R-mn>N+n^2+6$. Put
$$
 P=A\times\mathbb P^N,\qquad
 M=L_A\boxtimes\mathcal O(d),\qquad
 P'=B\times P,\qquad M'=\mathcal O_B(e)\boxtimes M
$$
for a sufficiently high very ample power $L_A$ on $A$. We will construct an $m$ by $n$ matrix $D$ of sections of $M'$. Its incidence varieties are
$$
 J_k=\{(t,a,x,W)\in P'\times\operatorname{Gr}(k,n)\mid
                       D(t,a,x)W=0\}.
$$
The projection to $B$ will be the desired morphism.

Set $g(t)=(t_0^2+t_1^2)^{e/2}$. On the slice $a=a_0$ prescribe $D=\epsilon F$, using a trivialization of $L_A$ there. At each other point of $T$, prescribe in each column the list
$$
 g(t)x_i^d,\qquad \epsilon t_0^e x_i^d,\qquad \epsilon t_1^e x_i^d
 \qquad (0\le i\le N),
$$
on separate rows for all entries and columns, with zeros elsewhere. The scalar $\epsilon$ will be nonzero rational. These latter matrices have full column rank for every geometric $t,x$, including the complex zeros of $g$.

## 2. Smoothness of the total spaces and of all real fibres

First choose a matrix $G$ of sections of $M$ vanishing on the origin slice. On the other prescribed slices use the unscaled entries $x_i^d$ in the first group of rows just described, with all remaining entries zero. Choose $G$ such that every incidence $G(a,x)W=0$ on $P\times\operatorname{Gr}(k,n)$ is smooth of codimension $mk$. This is the construction of [the smooth extension theorem, §3](../SmoothExtensions/README.md). The variations generate the equation bundles off $T$. Over the origin rank loss in the $R$ curve derivatives at a given $x,W$ costs $R-mk+1>N+k(n-k)$ conditions. The jet interpolation used here follows by taking $L_A$ sufficiently positive to prescribe first jets at $T$ and generate the ideal of $T$ after twisting.

Choose a matrix $H$ of sections of $M'$ giving the coefficients of $\epsilon$ in the prescribed slices of §1. Interpolation on $T$ gives such a matrix over $\mathbb Q$. Then
$$
 D_0=gG+\epsilon H
$$
has the required values. For real $t$ the tuples $H(t)/g(t)$ of sections of $M$ are uniformly bounded by compactness. Smoothness of the incidence fibres of expected codimension is open in coefficient space by properness of the Jacobian rank-loss incidence. Thus sufficiently small nonzero rational $\epsilon$ gives geometric smoothness of the prescribed codimension at every real parameter. This property persists on a real neighbourhood of $D_0$ in the affine space of matrices with these fixed values on $T$, again by compactness.

To obtain smooth **total spaces**, vary $D$ in this affine space. Off $T$ the variations generate
$$
 (M'\boxtimes\mathcal S_k^\vee)^{\oplus m}
$$
on $P'\times\operatorname{Gr}(k,n)$, where $\mathcal S_k$ is the tautological subbundle. The universal incidence there is an affine bundle over the ambient open, so generic smoothness for projection to the coefficients gives smoothness of the expected codimension for general coefficients, allowing empty fibres on this open. Over the origin, the first derivatives in the $A$ directions at fixed $t,x,W$ still vary freely, since we prescribed only values on $T$. Each entry can use a section of $\mathcal O_B(e)\boxtimes\mathcal O_{\mathbb P^N}(d)$ nonzero at the given $t,x$. At a zero, failure of surjectivity of these derivatives costs
$$
 R-mk+1>1+N+k(n-k)
$$
conditions. The extra one accounts for the parameter line, including nonreal parameters. The other slices over $T$ have no zeros. Thus a dense Zariski open gives smooth total spaces of the expected codimension simultaneously. It meets the preceding real neighbourhood in rational coefficients by density. Fix such a matrix $D$.

## 3. Arithmetic and geometry of the projections

The inclusions of $B\times Z$ at $a_0$ and of the coordinate subspaces $W_k=\langle e_1,\ldots,e_k\rangle$ give compatible maps
$$
 B\times Z\longrightarrow J_k
$$
over $B$. In particular the projections are surjective. On rational points the $A$ coordinate necessarily lies in $T$, and full rank excludes every member except $a_0$. There the nonzero columns have disjoint supports. The zero columns form an initial segment, since the unions defining successive columns decrease. The kernel contains a $k$-space exactly when the point belongs to the union with indices at least $k$. The extra $Z$ contributes no rational witnesses. By nesting, the rational image is $S_k$, and one may take the coordinate flag through level $k$ over each witness.

The comparison and connectedness proof of [the smooth extension theorem, §5](../SmoothExtensions/README.md) applies directly to $J_k$ with $P',M'$ in place of $P,M$. Indeed $M'$ is ample, the equation bundle has rank $mk$ and the lower bound for positive Levi eigenvalues in the $P'$ directions is now $\dim P'-mk+1$. This gives geometric connectedness and hence geometric integrality by smoothness. The same argument with $P,M$ applies to every fibre on the common open of expected smoothness, which contains every real parameter by §2. Adjunction on the total space gives
$$
 K_{J_k}=
 \left((K_{P'}\otimes (M')^{mk})\boxtimes
        \mathcal O_{\rm Pl}(m-n)\right)|_{J_k}.
$$
All factors are ample, using $emk>2$, $dmk>N+1$, $K_A$ trivial and $m>n$. Dropping the parameter factor gives the corresponding assertion on the smooth fibres. Their dimensions $R+N+k(n-k)-mk$ can be arbitrarily large.

A dominant morphism from an integral variety to a smooth curve is flat, since the local modules over discrete valuation rings are torsion-free. The geometric generic fibre is integral by the same comparison on the smooth open, or by extension of the generic data to the complex numbers. After base change to an algebraic closure, the finite part of Stein factorization is therefore birational and is an isomorphism by normality of the line. This gives geometric connectedness of every fibre.

The two point degrees of $Z$ give index one, and choosing any degree-three point gives simultaneous sections over its residue field. For an adelic parameter choose at each place a point of $Z$ and use the maps above. The resulting adelic points on the proper total spaces project constantly to $a_0$. As in [the descent proof, §5](../SmoothExtensions/README.md), the fundamental group and Brauer comparison with $A$ holds also after connected finite étale pullback on $A$. The extra projective line has trivial geometric fundamental group and contributes only a rational hyperplane class in degree two. Thus every finite torsor pulls back from $A$, and twisting by its fibre at $a_0$ supplies a rational lift of $a_0$. On that lifted component the Brauer classes come from the cover of $A$, so reciprocity proves orthogonality. This proves the stated adelic lifting. The same argument on the smooth fibres at rational parameters works over every number field, with $Z$ supplying points at all completions by base extension.

## 4. A single marked plane

Use the construction of [the smooth extension theorem, §6](../SmoothExtensions/README.md) with $P'$ as the first projective factor and **a point** as the external base. Embed $J_1$ by a sufficiently high Veronese on $P'$ and degree one on $\mathbb P^{n-1}$. The equations are linear in the last coordinates before taking the quadratic presentation, so that construction realizes this embedded $J_1$ exactly as the extension directions of a single linear space $L$ on a smooth rational cubic.

A linear $(k-1)$-plane of directions projects constantly to $P'$ since the first embedding multiplies degrees by an integer at least two. The projection descends in families along the associated projective bundle. The remaining datum is a rank-$k$ subbundle $W$ with $DW=0$, exactly the functor of $J_k$. This identifies $X_k$ with $J_k$ on all tests, and excludes larger extensions since the last vector space has dimension $n$. For a flag the projections to $P'$ agree by restriction to the smaller projective subbundle and uniqueness of descent. In particular their $B$ coordinates agree scheme-theoretically, as required.
