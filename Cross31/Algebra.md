# Diophantine relations as tensor restrictions with exact matching at every power

For three-tensors over a commutative ring $R$ with identity write $X\to_R Y$ if three linear maps carry $X$ to $Y$. Write $\mathcal W(X,Y)$ for the affine scheme of triples of such matrices, given by the coefficient equations. The product $\boxtimes$ groups corresponding sites. We use products of positive length.

**Theorem 1.** Let $\mathcal V$ be any affine scheme of finite type over $\mathbb Z[\mathbf p,\mathbf q]$, and write $\mathcal V(p,q)$ for its fiber after specializing the parameters. There are two integer three-tensor pencils $A(p),B(q)$ of the same format, effectively given by a polynomial presentation of $\mathcal V$, with these properties.

* Every parameter occupies just one entry, equal to that parameter. All other entries are zero or one.
* For all $n\ge1$ there is a retraction of schemes over the parameter base with $n$ independent copies of each parameter list
$$
 \mathcal W\left(\mathop{\boxtimes}_{i=1}^n A(p_i),
                 \mathop{\boxtimes}_{j=1}^n B(q_j)\right)
 \quad\longrightarrow\quad
 \coprod_{\pi\in S_n}\prod_{i=1}^n\mathcal V(p_i,q_{\pi(i)}).
 \tag{1}
$$
Here the products on the right are fiber products over that base. The retraction has a section. The same pencils work at all lengths.

In particular over every nonzero connected ring the product restriction exists exactly when there is a perfect matching of the inputs to the outputs by soluble instances. Over a general nonzero ring the permutation may vary on a finite clopen partition of its spectrum. For **all** commutative rings and all $n\ge1$,
$$
 A(p)^{\boxtimes n}\to_R B(q)^{\boxtimes n}
 \quad\Longleftrightarrow\quad A(p)\to_R B(q)
 \quad\Longleftrightarrow\quad \mathcal V(p,q)(R)\ne\varnothing .
 \tag{2}
$$
The retraction retains the given equations over nonreduced rings as well. In particular every affine scheme of finite type over $\mathbb Z$ is a retract of a restriction scheme of binary tensors, with the same assertion for every equal power of the constructed pair. For the latter statement use the first projection of the product on each component in (1), and the diagonal section in the identity component.

The bare arithmetic slices are based on [Barez, *Universality of exact tensor catalysis*](https://hexagonmath.org/2612.06915v1). The proof here uses a separate rank-one summand to detect the individual factors, weighted markers to align their labels even in characteristic two, and a second argument over rings to turn the residue-field alignment into exact equations. All construction and extraction steps are given below.

## 1. Encoding scalar equations

Take a presentation by polynomial equations and add variables for a finite circuit of additions, subtractions and products, including a unit variable set to one. Equality of variables is allowed and zero can be formed by subtraction. Introduce a variable for each parameter to be fixed separately. Before introducing circuit auxiliaries, also impose $XY=YX$ for every pair of original witness variables by equating two new product variables. This redundant step will be used in Section 7. These additions give an isomorphic scheme over the parameter base since all intermediate values are uniquely forced.

Number the variables by $1,\ldots,s-1$ and use a further index 0. We specify matched slices consisting of a source matrix $M$ of size $s$ and a target scalar $N$. Use the anchor $(E_{00},1)$ and all ties $(E_{i0}+E_{0i},0)$ for $i>0$, where $E_{ij}$ is a matrix unit. In a scalar sandwich $P M Q=N$, the anchor forces $P_0 Q_0=1$, and after normalizing both to one the ties read $Q_i=-P_i$. Interpret $P_i$ as variable $i$. The following table gives the remaining ordinary slices, with indices named by variables.
$$
\begin{array}{c|c|c}
 \text{equation}&M&N\\ \hline
 X=1&E_{X0}&1\\
 X=Y&E_{X0}+E_{0Y}&0\\
 Z=XY&E_{Z0}+E_{XY}&0\\
 Z=X+Y&E_{X0}+E_{Y0}+E_{0Z}&0\\
 Z=X-Y&E_{X0}+E_{0Y}+E_{0Z}&0
\end{array}
$$
Copy variables by equality if necessary so no position is repeated in a sum. Use each ordinary slice pair three times, adding redundant triples as needed. For each source parameter $p$ with variable $X$ use the single special pair $(E_{0X}+pE_{00},0)$. For each target parameter $q$ with variable $Y$ use $(E_{Y0},q)$. Thus the normalized sandwiches give precisely the desired equations. Conversely any solution supplies the normalized row and column with entries $1,X_i$ and $1,-X_i$.

## 2. A marker and a separate unit

Let $t$ be the number of special pairs and $N_0$ the number of ordinary pairs including repetitions. Arrange $N_0\ge4t+12$. Put $m=N_0+t$, label the special pairs first and let $O$ denote the ordinary labels. For slice coefficients $x=(x_1,\ldots,x_m)$ write $M(x),N(x)$ for the sums of the bare slices with these coefficients. Choose integers $b>s$ and $H>20m^2 b$. Define
$$
 D(x)=\bigoplus_{i\in O} x_i I_{4H}
 \ \oplus\
 \bigoplus_{\substack{i<j\\\{i,j\}\cap O\ne\varnothing}}
 (x_i+x_j) I_{H+(i+j)b}.
$$
With a new slice coordinate $x_0$, use
$$
 A(x_0,x)=[x_0]\oplus\big(M(x)\oplus D(x)\big),\qquad
 B(x_0,x)=[x_0]\oplus\big(N(x)\oplus D(x)\big).
$$
Parameters in $M,N$ are suppressed. Pad the smaller tensor with zeros on the two matrix sites for equal formats. We can discard padding throughout the proof. Indeed inclusion on a source and projection onto an output give a retraction on the witness schemes, split by projection at the source and inclusion at the output. The same works for products.

At each pencil the map from coefficients to matrices is split injective over every ring. Read $x_0$, each ordinary singleton and then each special coordinate by subtracting a singleton from a pair. The product slice parametrizations are also split injective by tensoring these linear inverses.

## 3. The first two layers over a field

A product restriction gives fixed matrix-side maps $L,T$ (one written transposed) and an invertible transformation $G$ of the product slice coordinates satisfying
$$
 L\,A[z]\,T=B[Gz].
 \tag{3}
$$
Here $A[z],B[z]$ indicate the product pencils. In fact if $F$ is the transpose of the first-site map, the restriction reads $L A[Fz] T=B[z]$. Split injectivity of $B[-]$ gives a left inverse of the square matrix $F$, hence an inverse by determinants, even over the original ring. Put $G=F^{-1}$.

We first work over any field. A product label has a support, the positions where its index is not 0. The slice pencil is block diagonal by support, using in each factor either its separate unit or its remaining matrix block. Mixed row and column supports give zeros. We call the empty support layer zero, and the sum over one-element supports layer one.

Consider the vector of diagonal entries of $D(x)$ including repetitions. A nonzero vector $x$ yields at least $N_0 H$ nonzero entries. More precisely, if $u$ ordinary and $v$ special coordinates are nonzero, crossings to zero ordinary coordinates and nonzero singletons alone contribute at least
$$
 H\big((u+v)(N_0-u)+4u\big).
$$
When $u+v\ge2$ this is at least $2N_0H$. For $u=0,1$ this follows directly, and for $u\ge2$ use concavity of $u(N_0-u+4)$ on $[2,N_0]$. When $x$ has only one nonzero coordinate at $i$ write $M_i^*$ for the marker rank. Then
$$
 M_i^*=
 \begin{cases}
 N_0H+b(N_0 i+\sum_{j\in O}j),& i\notin O,\\
 (m+3)H+b((m-2)i+\sum_{j=1}^m j),&i\in O .
 \end{cases}
$$
These ranks increase in label order with gaps greater than $s$. All $M_i^*+s<(m+4)H<2N_0H$.

On any support of size $k$ a nonzero coefficient array gives rank at least $(N_0H)^k$ just on the all-marker diagonal. Indeed the minimum nonzero support size of the tensor product of the marker evaluation codes is at least the product of the separate minima. For two codes a nonzero column has at least the first minimum many nonzero rows, and each such row has at least the second minimum many nonzero entries. Induct on $k$ using injectivity of the code maps. This argument handles arbitrary linear combinations of product labels.

By (3) ranks cannot increase. The empty label is therefore carried to a nonzero multiple of itself. Each single layer-one basis vector maps, modulo layer zero, to a nonzero multiple of exactly one layer-one basis vector. Indeed a higher support would cost at least $(N_0H)^2$, two singleton supports would cost at least $2N_0H$, and two labels in one support are excluded by the preceding estimate. The new label index is at most the old one by the gaps. Invertibility of $G$ makes this a permutation of layer-one basis vectors modulo layer zero, so every index is preserved.

Fix two different labels $i,j$ in the same input factor, at least one ordinary. Test their difference. Its rank is at most
$$
 M_i^*+M_j^*-2(H+(i+j)b)+s .
$$
The common pair cancels, and the core has side $s$. If the outputs use different factors the rank is at least $M_i^*+M_j^*$. If they use the same factor but their multipliers are unequal, it is at least $M_i^*+M_j^*-(H+(i+j)b)$. Both are impossible. Since the graph of these tested pairs is connected, every input factor goes to one output factor with a single common nonzero multiplier. This gives a permutation $\pi$ of the factors. We have not needed to control higher layers or the empty-label components of the images.

## 4. Exact recovery over a ring

Apply the field result at every prime of $R$. For a given permutation the locus inducing it is open: require for each input factor the indicated coefficient at one chosen ordinary label in its matched output factor to be nonzero in the residue field. These opens partition the spectrum, so they are clopen. Via the corresponding idempotents split the ring and work on one piece with fixed $\pi$. This splitting commutes with base change, since the residue-field pattern is unchanged by field extension.

For input factor $i$ use the slice variables of its singleton support in (3) and project the two matrix sites to the singleton output support $\pi(i)$. The empty-label terms and every other support disappear. We obtain
$$
 P\big(M(x)\oplus D(x)\big)Q=N(Kx)\oplus D(Kx),
 \tag{4}
$$
using the parameters $p_i,q_{\pi(i)}$. Here $K$ is the matched $m\times m$ block of $G$. Modulo every prime, $K$ is a nonzero scalar matrix. In a ring with nilpotents that fact alone does not identify its action on the cores.

Split $P,Q$ into core and marker blocks. Set the special coefficients to zero and choose the ordinary coefficients in each triple to be independent indeterminates $u,v$ and $-u-v$, using separate variables across triples. The source core vanishes. Every marker form after substitution has a coefficient $1$ or $-1$, so it is nonzero over every residue field and is a non-zero-divisor over the polynomial ring over $R$ (change variables using a unit coefficient). Reduce first modulo any maximal ideal and pass to the rational function field of these indeterminates. The bottom block of (4) now reads
$$
 P_{22}D(x)Q_{22}=D(Kx)
$$
with invertible right side since the reduction of $K$ is a nonzero scalar. The square constant blocks $P_{22},Q_{22}$ are therefore invertible modulo every maximal ideal, hence over $R$. Returning to the polynomial identity over $R$, the off-diagonal equations give $P_{12}=Q_{21}=0$ by cancellation of the regular marker forms.

Now (4) for unrestricted $x$ yields $P_{22} D(x)=D(Kx) Q_{22}^{-1}$. For the marker row with form $f$ and column with form $g$ this says
$$
 (P_{22})_{ij}\,g=(Q_{22}^{-1})_{ij}\, fK
$$
as row vectors of coefficients (here $i,j$ index diagonal positions). If $f\ne g$, the forms $g,f$ have a two-column minor $\pm1$ since their supports are distinct sets of size one or two. The corresponding minor of $g,fK$ is a unit by reduction modulo maximal ideals. Both entries must then vanish. For $g=f$, pick a coordinate where $f$ is one and let $\lambda_f$ be the corresponding coordinate of $fK$. Reading this coordinate and substituting back gives
$$
 (Q_{22}^{-1})_{ij}(fK-\lambda_f f)=0
$$
for every column in the row, including those just shown to vanish. Since the row generates the unit ideal, $fK=\lambda_f f$. Each $\lambda_f$ is a unit.

The ordinary singleton forms and their pair sums force one common multiplier $\lambda$ on ordinary rows. For a special row $k$, its sum with any ordinary row $j$ is proportional to $e_k^\top+e_j^\top$. Using two distinct ordinary $j$ shows the special row itself is $\lambda e_k^\top$. Thus $K=\lambda I$ exactly.

The core identity is $P_{11} M(x)Q_{11}=\lambda N(x)$. The anchor gives $(P_{11})_0(Q_{11})_0=\lambda$, so both factors are units. Divide the two blocks by their respective anchor entries. The scalar solution now follows from Section 1.

## 5. Splitting

These operations give a natural map on ring points to the right side of (1). In fact a point of the disjoint union specifies exactly the idempotent decomposition and the corresponding tuples of solutions. Conversely on each piece assemble the scalar solution rows and columns, extend them by identities on markers and the separate unit, and take the identity first-site map. Tensor these conversions and permute the factors simultaneously at the three output sites according to the prescribed matching. Glue by the specified idempotents.

The residue-field permutation of this conversion is the prescribed permutation. On each matched singleton block its core row and column are exactly the normalized ones used to assemble it because all inactive factors have unit entry one. The extraction therefore returns every original variable. These two natural constructions define scheme morphisms by the functor of points and their composite on the disjoint union is the identity. This proves (1). For repeated parameters a solution on each piece gives one solution over $R$ by gluing, proving (2). For the zero ring both sides have the unique point in the ring-point interpretation.

## 6. A bounded catalyst can be read at every power

A catalyst is a nonzero three-tensor $C$ over the same ring, of width the maximum of its three side lengths. Let $J_h$ be the one-slice tensor with slice $I_h$.

**Theorem 2.** Fix any positive integer $d$. Take the pencils of Theorem 1 with the extra choices $H>d$ and $N_0>d(t+4)$. For every principal ideal domain $R$ with fraction field $F$, every specialization over $R$, every $1\le D\le d$ and every $n\ge1$, the following are equivalent.

1. $A(p)^{\boxtimes n}\boxtimes C\to_R B(q)^{\boxtimes n}\boxtimes C$ for some catalyst of width at most $D$.
2. The fiber has a point in a field extension of $F$ of degree at most $D$, with all coordinates integral over $R$.
3. $A(p)\boxtimes J_h\to_R B(q)\boxtimes J_h$ for some $1\le h\le D$.

In implication 1 to 2 the degree bound can be sharpened to the minimum nonzero matrix rank in the $F$-span of the slices of the particular catalyst. The construction depends on $d$, with no dependence on $n$ or on the domain.

**Proof.** Write $W$ for this slice span and $\rho$ for its minimum nonzero rank. Work first over $F$. Allow product coefficient arrays with values in $W$, replacing a product matrix slice at each label by its tensor product with the matrix coefficient at that label, and summing. Then (3) still holds for an automorphism $G$ of the space of such arrays. Indeed the span of output slices is contained in the image under $X\mapsto LXT$ of the input span by the restriction. The spans have equal dimension by split injectivity, so this containment is equality and the linear transformation on the spans is an isomorphism.

The automorphism preserves, in both directions, the lattice of arrays valued in $W_R=W\cap\operatorname{Mat}(R)$ (rectangular matrices of the two catalyst matrix-site dimensions). In fact $G$ maps that lattice into itself by the integral split inverse of the output pencil applied to $LXT$. On the other hand, letting $\Lambda$ denote the $R$-span of actual catalyst slices, $G^{-1}$ maps arrays valued in $\Lambda$ into that same lattice of $\Lambda$-valued arrays by the first-site restriction equations. Both lattices are free of full rank. Thus both $\det G$ and its inverse lie in $R$, proving the assertion by the adjugate formula.

A nonempty support of size $k$ costs rank at least $\rho(N_0H)^k$. Indeed each nonzero diagonal marker evaluation is a matrix of rank at least $\rho$, and applying a linear functional that leaves some coefficient nonzero reduces the count of such evaluations to Section 3. In particular the empty-support space is invariant and mapped onto itself since its ranks are at most $d$.

Let $w\in W$ have rank $\rho$. For one label $i$ in factor $f$, the input $e_{f,i}\otimes w$ has rank at most $(M_i^*+s)\rho$. The estimates in Section 3 with all bounds multiplied by $\rho$ show that modulo empty support its image has one nonzero singleton coordinate, of label at most $i$. Its coefficient has rank **exactly** $\rho$. Indeed a higher rank costs at least $N_0 H(\rho+1)>(m+4)H\rho$ by the extra choice of $N_0$.

Let $V$ be the linear span of the minimum-rank matrices in $W$. Modulo empty support the subspace of singleton coordinates valued in $V$ with labels at most $i$ maps into itself for each $i$, hence onto itself by injectivity. No minimum-rank input at label $i$ can therefore drop to a smaller label. Test two labels in one factor as in Section 3, using the same $w$ for both. Distinct output factors are excluded by the same rank gap multiplied by $\rho$. In a common output factor, unequal coefficient matrices have a nonzero difference in $W$, costing at least rank $\rho$ on each common pair position. Again the gap excludes this. Thus for some factor $g$ and rank-$\rho$ matrix $w'$ independent of $i$,
$$
 G(e_{f,i}\otimes w)=e_{g,i}\otimes w'\pmod{\text{empty support}}\qquad(1\le i\le m).
$$
We need no bijectivity of $f\mapsto g$ at fixed $w$ because parameters are repeated. Take $w$ integral by clearing denominators. Then $w'$ is integral. Projecting as in (4) gives fixed integral matrices $P,Q$ with
$$
 P\big((M(x)\oplus D(x))\otimes w\big)Q
   =(N(x)\oplus D(x))\otimes w'.
 \tag{5}
$$

## 7. Recovering integral arithmetic

For a rank-$\rho$ integral matrix $w$, let $I(w)$ denote its ideal of $\rho$-rowed minors. At an ordinary anchor label $i$, both sides of (5) before applying the sandwich consist, up to zeros and permutations, of $\ell=M_i^*+1$ copies of $w$ or $w'$. Their ideals of $\ell\rho$-rowed minors are $I(w)^\ell$ and $I(w')^\ell$, since every nonzero maximal minor uses exactly $\rho$ rows and columns per copy. Cauchy–Binet gives $I(w')^\ell\subseteq I(w)^\ell$, hence $I(w')\subseteq I(w)$ in the principal ideal domain.

In fact **equality** holds. Modulo empty support, $G$ induces an automorphism $J$ of the direct sum over factors of copies of $V$ at the anchor label alone. It preserves the lattice with entries in $V\cap W_R$ in both directions, by applying $G$ and $G^{-1}$ to integral representatives and discarding empty support. Starting at $z=e_f\otimes w$ in this direct sum, every $J^kz$ for $k\ge1$ is supported at one factor with a rank-$\rho$ coefficient. The preceding inclusion iterates, so every $\rho$-rowed minor at every slot of every such vector belongs to $I(w')$. Each minor is an integral linear functional on the $\rho$-fold tensor power evaluated at the pure power of the vector, by determinant expansion. By Cayley–Hamilton applied to $J^{\otimes\rho}$ on the free lattice, its identity operator is an integral linear combination of positive powers since the constant term is a unit. Consequently the same minors at $z$ belong to $I(w')$, giving equality.

Take Smith forms on the catalyst sites of (5), absorb the invertible changes into $P,Q$ and discard zero rows and columns. This replaces $w,w'$ by square integral matrices $U,U'$ of order $\rho$ with nonzero associate determinants. Over $F$ the generic triple substitution of Section 4 makes the source core zero and the two marker blocks invertible. Exactly as there the off-diagonal equations force $P_{12}=Q_{21}=0$ in the compressed sandwich. The remaining integral identity reads
$$
 \sum_{i,j=0}^{s-1} M(x)_{ij} P_i U Q_j=N(x) U'
$$
for square blocks of order $\rho$. The anchor gives $P_0 U Q_0=U'$, hence $P_0,Q_0$ are invertible over $R$ by the determinant equality up to units. Normalize by writing
$$
 X_i=P_0^{-1}P_i,\qquad Y_i=U Q_i Q_0^{-1}U^{-1}.
$$
Then $\sum M(x)_{ij}X_iY_j=N(x)I_\rho$, with $X_0=Y_0=I_\rho$. The $X_i$ are integral and the ties force $Y_i=-X_i$ for $i>0$. The circuit now gives a solution by integral matrices, with scalar parameters and commuting original variables by the added equations.

The commutative unital $F$-algebra generated by the witness matrices acts on $F^\rho$. A simple quotient module is a residue field of the algebra, of degree at most $\rho$ over $F$. The images of the matrices give a point and are integral over $R$ by their monic characteristic polynomials. This proves 1 implies 2, including for inseparable extensions.

Conversely the $R$-algebra generated by the coordinates of an integral point as in 2 is finite over $R$ by integrality. It is torsion-free, hence free of rank $h$ between 1 and $D$ by embedding its scalar extension in the given field. Its regular representation supplies commuting integral matrices solving the equations. Use the Section 1 sandwich with matrix entries $I_h,X_i$ and $I_h,-X_i$, extending by identities on the marker and separate unit tensored with $I_h$. This proves 3. Reusing the same $J_h$ successively at each factor proves 1 and finishes the proof.

## 8. Consequences

* **Exact widths at all powers.** For each prescribed $d\ge1$ take the parameter-free equation $X^d=2$ in Theorem 2. Over either $\mathbb Q$ or $\mathbb Z$ the same binary pair has minimum catalyst width exactly $d$ at every equal positive power. Indeed the polynomial is Eisenstein at 2 and its roots are integral. The lower bound applies to arbitrary nonzero catalysts, including those with dependent slices.
* **A fixed undecidable family over the integers.** By the Davis–Putnam–Robinson–Matiyasevich theorem (see Y. Matiyasevich, *Hilbert's Tenth Problem*, MIT Press, 1993) choose a polynomial $f(n,x)$ representing a computably enumerable complete set on nonnegative inputs with integer witnesses, using four squares for nonnegative variables. Apply the construction to $f(n,x)(y^2+1)=0$, with just one source parameter. At each $n$ all positive equal powers have a bare restriction over $\mathbb Z$ or none do, exactly according to membership. Yet $J_2$ always works at every power, by taking $y$ a square root of $-1$ and $x=0$ in the quadratic extension. Thus even under this uniform guarantee, it is undecidable whether **any** positive equal power works without a catalyst.
* **Universal implications.** Given two pairs of binary tensors, it is computably enumerable complete to decide whether existence of a restriction for the first implies existence for the second over every commutative ring. Indeed one need only find a point of the second witness scheme over the coordinate ring of the first, by taking the universal witness and then specializing. Existence can be enumerated via polynomial representatives and certificates of ideal membership. For hardness use the identity restriction as antecedent and Theorem 1 for the consequent, with the input integer built into the circuit using unit and addition. Solubility over all rings is equivalent to solubility over $\mathbb Z$. The same proof applies if both pairs are first raised to any prescribed positive equal power.
* **Locally indistinguishable traces.** Use the arithmetic theorem of [*Arbitrary quartic traces in completely split towers of full rings of integers*, Theorem 1 and Sections 1–3](Orders.md), based on [Zhu, Theorem 4.1](https://hexagonmath.org/pdf/2612.09373v1#page=10). Use its plane quartic with parameter $n$ as the fiber in Theorem 1 here. One fixed source pencil with a single varying entry and one fixed binary target now encode every subset $S\subseteq\mathbb N$ over the respective full rings $\mathcal O_{K_S}$, simultaneously at **every** positive equal power. All these bare restrictions hold at every completed local valuation ring, by the integral points upstairs and complete splitting. For every input the output step of the arithmetic construction gives the point $T=t_s,\ z=\sqrt{a_s}$ in its shifted coordinates, integral in a quadratic field since the shift is integral. Theorem 2 with cutoff 2 therefore supplies the same $J_2$ over $\mathbb Z$ at every input and power. This last application of Theorem 2 takes place over $\mathbb Z$ alone. The bare equivalence over the full rings uses Theorem 1 and requires no principal ideal hypothesis.

## 9. Simultaneous tests with almost all denominators

Take the sequence and notation of [*One quartic sequence for all finite base changes and almost all denominators*](Arithmetic.md). There are a fixed source pencil $U(a,b)$ with two varying entries, a fixed binary target $Y$ and a computable sequence $U_i=U(a_i,b_i)$ such that, for every set $A$ and every $E,T,R$ in that theorem, **every finite nonempty list** of indices $i_1,\ldots,i_k\ge N(E,T)$ satisfies
$$
 U_{i_1}\boxtimes\cdots\boxtimes U_{i_k}\to_R Y^{\boxtimes k}
 \quad\Longleftrightarrow\quad \{i_1,\ldots,i_k\}\subseteq A .
$$
Indeed apply (1) to the two-parameter quartic formula with no output parameters. As the target is constant, matching requires every individual fiber to have a point. The arithmetic theorem gives the assertion, with no deterioration of the cutoff as the list grows.

Every list also admits this conversion after borrowing a single $J_2$ over $\mathbb Z$, without a cutoff. At a step serving curve $i$, the chosen integer argument and the newly adjoined square root give an integral point in a quadratic number field, including after the integral coordinate shift. Apply Theorem 2 with cutoff 2 to each factor and reuse the catalyst. If one factor only needs $J_1$, tensor that bare conversion with the identity on $J_2$. Thus the conditions on the lists can all disappear simultaneously under a single returned tensor.

The construction classifies exact restriction for these pencils. It does not assert a general cancellation rule for arbitrary tensors or a bound for catalysts above the chosen cutoff.

