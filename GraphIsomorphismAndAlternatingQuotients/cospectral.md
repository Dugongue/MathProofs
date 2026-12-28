# Uncolored semisymmetric graphs with a tensor comparison quotient

## 1. Statement

Let $k=\mathbb F_p$ with $p$ a prime given in binary. Let $b:X\times Y\to U$ be a concise bilinear map in bases. Thus its values span $U$ and a vector annihilating the opposite space is zero on either side. Denote by $\mathcal I(b,b')$ the triples of linear isomorphisms $(A_0,B_0,C_0)$ with
$$
                 b'(A_0x,B_0y)=C_0 b(x,y).
$$
Write $\operatorname{Aut}(b)=\mathcal I(b,b)$. No symmetries exchanging tensor slots are included.

**Theorem.** There is a polynomial-time construction of an ordinary simple graph $\Gamma_b$ given by a bilinear adjacency equation. It has the following properties.

1. It is connected, regular, bipartite, of diameter four, and semisymmetric. A group of nilpotency class at most two acts regularly on its edges, yet no automorphism interchanges the sides. No vertex colors, distinguished vertices or specified actions are part of the graph.
2. Abstract isomorphism of these graphs is polynomial-time equivalent to prime-field three-tensor isomorphism in the equation encoding. The constructions preserve comparisons in the stronger sense of a surjection
$$
         \operatorname{Iso}(\Gamma_b,\Gamma_{b'})\longrightarrow
                              \mathcal I(b,b')
$$
respecting composition and having a section respecting composition. The logarithm of graph order is $O((1+\dim X+\dim Y+\dim U)\log p)$.
3. Every graph isomorphism has a unique polynomial-length description, with polynomial-time verification and evaluation. From black-box access to the values of a promised isomorphism one can recover this description with polynomially many queries. The number of descriptions per tensor comparison is the explicit integer in Section 6, computable in deterministic polynomial time in the input size.
4. In particular, isomorphism for this family belongs to $\mathrm{SPP}$ assuming the uniform tensor comparison theorem in *Exact signed counts for tensor isomorphism over finite fields*, and counting all abstract graph isomorphisms belongs to $\#\mathrm P$. Ordinary graph isomorphism reduces to this family even at a fixed prime. For the reduction in Section 7 the exact number of comparisons and generators of the entire automorphism group in the short encoding are available by signed bits.
5. Three-tensor isomorphism still reduces to the problem with the additional promise that the two graphs are cospectral. In Section 8 the entire adjacency spectrum depends only on the field, the two matrix dimensions and the dimension of the slice span.

Here a signed bit is a sum of polynomial-time signs in $\{-1,0,1\}$ over polynomial-length witnesses, equal to the requested bit. The size measure is the charged size of the equations and their based spaces. The claims concern isomorphism of the expanded graphs with no constraints on vertex permutations. They do not give the same bound for graphs given by arbitrary adjacency circuits.

Bipartite graphs defined by equations of the form $u+v=f(x,y)$ have an extensive literature, including [the survey on graphs defined by systems of equations](https://bpb-us-w2.wpmucdn.com/sites.udel.edu/dist/3/7714/files/2022/03/Lazebnik_Sun_Wang_12_2016.pdf). Incidence constructions from semifields also relate graph symmetries and isotopy, see [*Distance-transitive graphs of type $q.K_{q,q}$ and projective planes*](https://www.sciencedirect.com/science/article/pii/S0195669813801369). Here the original bilinear map is arbitrary. We use three extra evaluation directions and one scalar equation to recover its full linear comparison set from uncolored adjacency.

## 2. Two enlargements of the map

Put $T=k^3$, $Z=U\oplus k^h$ with $h=2+\dim Y$, and
$$
 L=X\oplus\operatorname{Hom}(T,Z),\qquad R=Y\oplus T.
$$
Write $m=\dim L$, $n=\dim R$, $a=\dim Z$ and $d=m+n$. Thus $m>n$. Use the bilinear map
$$
 \beta((x,D),(y,t))=b(x,y)+Dt\in Z .
$$
It is concise. On the left, vanishing on $Y$ forces $x=0$ and then vanishing on $T$ forces $D=0$. On the right a nonzero $t$ gives a surjection, and a zero $t$ reduces to conciseness of $b$. The subspace $Y$ consists exactly of the right arguments whose left-variable map is not onto. Its left annihilator is $\operatorname{Hom}(T,Z)$ and its joint image spans $U$.

Define $\Gamma_b$ on two disjoint sets with the following coordinates and adjacency.
$$
 \begin{aligned}
 & (x,g,u,z)\in L\times R^*\times Z\times k,\qquad
 (y,j,v,w)\in R\times L^*\times Z\times k,\\
 & u+v=\beta(x,y),\qquad z+w=g(y)+j(x).
 \end{aligned}                                                    \tag{1}
$$
We use $x,y$ from now on for the enlarged inputs. Equivalently the two input spaces of dimension $d$ carry the bilinear map
$$
 F((x,g),(y,j))=(\beta(x,y),g(y)+j(x))\in Z\oplus k.
$$
The graph has order $2p^{d+a+1}$ and valency $p^d$. In composite notation for (1), left $(s,c)$ and right $(t,e)$ are adjacent when $c+e=F(s,t)$. For any parameters $s_0,t_0,c_0$ the transformations
$$
 (s,c)\mapsto(s+s_0,c+F(s,t_0)+c_0),\qquad
 (t,e)\mapsto(t+t_0,e+F(s_0,t)+F(s_0,t_0)-c_0)
$$
form a group acting regularly on edges. Indeed the images of the zero edge give each edge once, and substitution proves closure with additive input parameters and a central output correction. The same formulas apply to the equation for $\beta$ alone.

Every value of $F$ occurs on a pair of arguments. Choose $y$ with nonzero $T$ coordinate to prescribe $\beta(x,y)$, then choose $g$ to prescribe the scalar. From the zero left vertex one reaches any right vertex $(t,e)$ in three steps via $(t_1,0)$ and $(s_1,F(s_1,t_1))$ by realizing $e=F(s_1,t-t_1)$. Left transitivity therefore gives distance at most three across parts and at most four in a part. Distinct vertices $(s,c),(s,c')$ have no common neighbor. This proves connectedness and diameter four.

## 3. Intrinsic recovery of two quotients

Let $M$ be the incidence matrix of the bipartition. The two sides are intrinsic up to interchange by connectedness. We describe the same intrinsic partition on each using the orthogonal projector onto the eigenvalue $p^d$ of $MM^*$ on the left, or $M^*M$ on the right. This is a proof of invariance only. The expanded matrix need never be constructed.

On the left decompose complex functions by the additive characters in the output coordinate, writing them as $\phi(s)\zeta^{\lambda(c)}$ for a fixed primitive $p$-th root of unity and $\lambda\in(Z\oplus k)^*$. On such a summand the operator on $\phi$ is
$$
             \phi(s)\longmapsto p^d\sum_{s'-s\in K_\lambda}\phi(s'),
 \quad K_\lambda=\{s: \lambda F(s,-)=0\}.
$$
Indeed summing over the middle input $t$ gives the displayed character orthogonality. The only possible nonzero eigenvalue is $p^d|K_\lambda|$. For nonzero scalar coefficient of $\lambda$, the pairing is nondegenerate by testing first against $j$ and then against $y$. For zero scalar coefficient its rank is strictly less than $d$. Thus the $p^d$ eigenspace is precisely the space of functions summing to zero over each scalar fibre $(x,g,u,*)$. The projector has a nonzero off-diagonal entry exactly between distinct elements of one such fibre. The right side is identical. Any graph comparison therefore maps scalar fibres onto scalar fibres.

In the simple quotient by these fibres, ask only whether an edge exists between two classes. The resulting equation is $u+v=\beta(x,y)$ with redundant $g,j$ coordinates. Equal open neighborhoods within a side occur exactly at fixed $(x,u)$ or fixed $(y,v)$ respectively. This follows by evaluating the affine functions at zero and using conciseness. The twin classes on the left have size $p^n$ and on the right $p^m$. Since $m>n$, every isomorphism preserves the sides. This proves semisymmetry and leaves the intrinsic bipartite base graph
$$
                    (x,u)\sim(y,v)\quad\Longleftrightarrow\quad
                         u+v=\beta(x,y).                       \tag{2}
$$
The degree determines $p,d$ by prime factorization, the order then gives $a$, and the twin sizes give $m,n$. Consequently the original dimensions are determined as well.

## 4. The base comparison is affine

For a fixed left vertex $(x,u)$ of (2), its neighbors are indexed by $y\in R$. We claim the induced bijection of the neighbor indices is affine over $k$. Write it as $y\mapsto Y(y)$, and let $g\mapsto G(g)$ be the bijection of twin indices at this left vertex. Denote the left permutation of scalar values at $g$ by $f_g$. Compare the edges from $(g,z)$ and $(0,z-g(y))$ in this class to the same right vertex over $y$. Equation (1) gives
$$
 f_g(z)-f_0(z-g(y))=(G(g)-G(0))(Y(y)).
$$
Subtract the equation at $y=0$. It follows that $f_0(z)-f_0(z-r)$ is independent of $z$ for every $r$, since the values $g(y)$ fill $k$. Thus $f_0$ is affine with nonzero slope $\lambda$ because $k$ is a prime field. We obtain
$$
                  (G(g)-G(0))(Y(y)-Y(0))=\lambda g(y).
$$
The left functionals fill the dual, proving the claim. Interchanging sides gives the same claim for right stars. The argument also makes every scalar permutation at the chosen star affine with the same slope. Adjacent scalar permutations have equal slope by (1). The base is connected as a quotient of a connected graph, so this slope is global.

We give the passage from local to global affinity explicitly. Let $\phi(y,v)$ be any scalar function on the right that is affine in $y$ on every set $v=c+\beta(x,y)$ for fixed $c,x$. For $x=0$ it is affine in $y$ at each fixed $v$. If the $T$ components of $y_1,y_2$ are independent, prescribe $\beta(x,y_1)=v_1$ and $\beta(x,y_2)=v_2$ arbitrarily using $D$ in Section 2. Thus
$$
 \phi(y_1+y_2,c+v_1+v_2)=
 \phi(y_1,c+v_1)+\phi(y_2,c+v_2)-\phi(0,c).
$$
Setting $c=0$ and varying the two values separately shows that these three functions of the second coordinate are constants plus one common additive function. Indeed after subtraction of their respective values at zero the identity reads $f(v_1+v_2)=g(v_1)+h(v_2)$. All arguments with nonzero $T$ component have the same additive part, by joining any two proportional directions through an independent one. For fixed $v$ the difference $\phi(y,v)-\phi(y,0)$ is affine in $y$. The set of arguments with nonzero $T$ component affinely spans $R$, since their differences span $Y$ and every vector in $T$ is a difference of two nonzero vectors. The difference is therefore independent of $y$ everywhere. This proves global affinity, also at two.

Apply this observation to all coordinates of the right base map. On each left star they are affine by the star argument and the target adjacency equation. Normalize the image of the zero edge of (2) by the unique inverse translation of Section 2 for $\beta$, which lifts to (1) by using zero dual and scalar parameters. The right map is now linear. It sends the directions of the stars, the graphs of $\beta(x,-)$, onto the corresponding target directions. These determine $x$ uniquely by conciseness. Consequently the first coordinate of the left map depends only on $x$. By the opposite star at zero it is linear, say $A x$, and it is bijective. Here surjectivity follows from the full vertex bijection and the equality of dimensions.

The star of the zero left vertex is preserved. Write the linear right map as $(y,v)\mapsto(By+Jv,Cv)$ with $B,C$ invertible. The directions give
$$
 C\beta(x,y)=\beta'(Ax,By+J\beta(x,y)).
$$
For any $z$ with $\beta(z,y)=0$, subtraction of this identity at $x,z$ from the one at $x+z$ gives $\beta'(Az,J\beta(x,y))=0$. For each $y$ with nonzero $T$ component, $\beta(x,y)$ ranges over $Z$. The kernels for $y=(0,t_1),(0,t_2)$ with independent $t_i$ together span $L$, because a linear map on $T$ is a sum of maps vanishing on one or the other basis vector. Thus $J=0$ by conciseness. The left output coordinate is $Cu$ by using the neighbor at $y=0$. We have proved that the normalized base map is exactly
$$
                   (x,u)\mapsto(Ax,Cu),\qquad
                   (y,v)\mapsto(By,Cv),\quad
                   \beta'(Ax,By)=C\beta(x,y).                \tag{3}
$$
Every such comparison lifts by the inverse dual changes on $g,j$ and the identity on $z,w$.

## 5. A polynomial description of the remaining kernel

By removing the translation and the lift of (3), it remains to describe the automorphisms inducing the identity on (2). The star computation forces precisely the following form with $\lambda\in k^\times$.
$$
 \begin{aligned}
  (g,z)&\mapsto(\lambda g+G(x,u),\lambda z+P(x,u)),\\
  (j,w)&\mapsto(\lambda j+H(y,v),\lambda w+Q(y,v)).
 \end{aligned}
$$
Here the notation omits the unchanged base coordinates. Indeed the equation at $y=0$ in Section 4 forces the scalar offset to be independent of $g$, and the other side is identical. The remaining condition is
$$
               P(x,u)-G(x,u)(y)=H(y,v)(x)-Q(y,v)
           \qquad (u+v=\beta(x,y)).                           \tag{4}
$$
Thus the four functions correspond bijectively to one scalar function $f(x,y,u)$ on base edges, affine in $y$ at fixed $x,u$ and affine in $x$ at fixed $y,u-\beta(x,y)$. The constant and linear terms on the two stars recover the four functions. Every solution gives an automorphism by (1).

**Degree lemma.** Every such $f$ is a reduced polynomial of total degree at most four, meaning each individual degree is less than $p$.

**Proof.** On edge coordinates use the following transformations, acting on functions by substitution.
$$
 \begin{aligned}
 X_r &: (x,y,u)\mapsto(x+r,y,u+\beta(r,y)),\\
 Y_s &: (x,y,u)\mapsto(x,y+s,u),\\
 Z_c &: (x,y,u)\mapsto(x,y,u+c).
 \end{aligned}
$$
Write $\partial_D=D-1$ on functions. Star affinity gives $\partial_{X_r}\partial_{X_{r'}}f=0$ and $\partial_{Y_s}\partial_{Y_{s'}}f=0$ for every pair. The $Z_c$ commute with all the operators. The commutator difference
$$
 \partial_{X_r}\partial_{Y_s}-\partial_{Y_s}\partial_{X_r}
                     = X_rY_s-Y_sX_r
$$
is an invertible translation times $\partial_{Z_{\pm\beta(r,s)}}$, with sign determined by the substitution order.

Given arbitrary $c_1,c_2,c_3\in Z$, choose $s_i=(0,t_i)$ for a basis $t_1,t_2,t_3$ of $T$ and $r_i=(0,D_i)$ with $D_i t_j=\delta_{ij}c_i$. Operators from distinct pairs commute. Expand the product of the three displayed commutator differences on $f$. In each summand two of the three rightmost factors within their pairs have the same kind, either $X$ or $Y$ differences. By commuting across distinct pairs these two can be moved to the extreme right, killing the term. Removing the invertible translation gives
$$
                 \partial_{Z_{c_1}}\partial_{Z_{c_2}}
                         \partial_{Z_{c_3}}f=0
$$
for all triples. Signs are immaterial since the $c_i$ were arbitrary.

At fixed $x,y$, vanishing of all third differences gives degree at most two in $u$. For a direct proof take the basis of products of $\binom{u_i}{a_i}$ with $0\le a_i<p$. Unit differences lower those indices, and evaluating the corresponding iterated differences at zero gives the coefficients. This also proves the assertion in characteristics two and three.

Fix $y$. In the variables $x$ and $v=\beta(x,y)-u$, the expression on the right of (4) is affine in $x$. Its coefficients have degree at most two in $v$, by evaluating at zero and the basis vectors of $x$ and using the preceding bound. Changing back by the linear substitution gives degree at most three in $x,u$ for this $y$. Finally use affinity in $y$ at fixed $x,u$, evaluating at zero and the basis vectors of $y$. The total degree is at most four. Reduction by $t^p=t$ cannot increase it. $\square$

Let $\delta_b$ be the dimension of this function space. It is obtained by ordinary linear algebra in polynomial time. Start with all reduced monomials of degree at most four. Impose affinity in $y$, then substitute $u=\beta(x,y)-v$, reduce and impose affinity in $x$. The expanded degree never exceeds eight. Polynomial identities of reduced functions are coefficientwise identities by interpolation. Thus these equations are necessary and sufficient. A basis of their solution space gives generators of the additive part of the kernel, and the order of the whole kernel is
$$
                            (p-1)p^{\delta_b}.
$$
The degree lemma removes an otherwise exponential description of the remaining symmetry. It uses the three independent evaluation directions even though two would suffice for the base rigidity argument.

## 6. Projection, counts and search

The subspaces identified in Section 2 force every $(A,B,C)$ in (3) to induce a comparison on $X=L/\operatorname{Hom}(T,Z)$, on $Y$ and on $U$. Conversely fix a comparison $(A_0,B_0,C_0)$ of $b,b'$. All extensions have the form
$$
 \begin{aligned}
 B(y,t)&=(B_0y+D_0t,Et),\\
 C|_U&=C_0,\qquad C\text{ invertible},\\
 A(x,D)&=\left(A_0x,\big(CD-b'(A_0x,D_0(-))\big)E^{-1}\right).
 \end{aligned}
$$
Here $E\in\operatorname{GL}(T)$ and $D_0:T\to Y'$ is arbitrary. These equations follow by substituting in (3) and conversely give all its solutions. Choose $E=1$, $D_0=0$, $C=C_0\oplus1$ for a functorial lift. Projection respects composition because the linear parts of the affine base comparisons compose, and restriction and passage to the indicated quotient are functorial. The lifts of Section 4 preserve composition as well. In particular the resulting map on automorphism groups is a split epimorphism.

Combining the kernel in Section 5, the simply transitive translations on base edges and the displayed extensions gives
$$
 |\operatorname{Iso}(\Gamma_b,\Gamma_{b'})|
 =|\mathcal I(b,b')|\,
 (p-1)p^{\delta_b}\,p^{d+a}\,
 |\operatorname{GL}_3(p)|\,p^{3\dim Y}\,
 |\operatorname{GL}_h(p)|\,p^{h\dim U}.                     \tag{5}
$$
This formula is for matching formats, with mismatches rejected by the intrinsic dimensions. Every factor except the original tensor comparison count is computable in deterministic polynomial time with polynomial output length. No division by an unknown counting function is used.

The proof gives a unique encoding of a comparison by the base translation, the linear triple in (3), the global multiplier and the reduced polynomial of Section 5, in that order of removal. Verification and evaluation are polynomial in the equation size. Given a comparison by queries on vertices, read its induced base values using representatives with dual and scalar coordinates zero. The images of the zero edge and the origin and basis tests after translation recover all of (3). Remove those known actions. Read the multiplier from a unit scalar difference and evaluate the left side of (4) by reading $P,G$ at the zero dual and scalar. To recover $f$ use unit differences at zero for the basis of binomial products through degree four. The total number of required queries is polynomial, uniformly in $p$. Thus composition and inversion on descriptions also have polynomial cost, since each displayed action and its inverse can be evaluated pointwise.

For general three-tensors one first matches the three dimensions and removes the left and right radicals and the redundant output complement. The resulting map is concise. An isomorphism there extends by arbitrary matching bases on the omitted spaces. This proves the decision reduction, with any dimension mismatch sent to a fixed negative pair. Conversely the input equations in the construction are specified by $p$ and the original table of $b$. The uniform finite-field comparison theorem of *Matrix cosets from tests on products of fields*, Theorem 2 and its tensor application, now gives the signed bit. The unique polynomial encodings give the $\#\mathrm P$ assertion directly. The projected comparison and its section also give reductions in both directions for finding one comparison on the concise family.

## 7. Ordinary graphs and equality of all comparison counts up to known factors

For a finite simple graph $D$ on $r\ge1$ vertices let $s$ be twice its number of edges. Over the chosen fixed prime field take the unital algebra $A_D$ with orthogonal idempotents $e_i$ summing to one and one arrow $a_{ij}$ for each ordered adjacent pair. The arrow ideal $J$ has square zero and
$$
               e_i a_{jk}=\delta_{ij}a_{jk},\qquad
               a_{jk}e_i=\delta_{ki}a_{jk}.
$$
This is an associative algebra of dimension $r+s$ and $J$ is its Jacobson radical since the quotient is $k^r$. Use the multiplication table as $b_D$. It is concise by the identity element.

We record all comparison factors to distinguish the statement from a decision-only reduction. An algebra isomorphism permutes the primitive idempotents modulo the radical and intertwines the induced bimodule action on the arrow ideal. Thus it induces a graph isomorphism, and each graph isomorphism has its natural algebra lift. After removing that lift, let $f_i$ denote the images of the $e_i$. The element $u=\sum_i f_i e_i$ belongs to $1+J$ and satisfies $f_j u=u e_j$. Its conjugation is the unique such inner adjustment by $1+J$, since the arrow ideal has no diagonal component commuting with every $e_i$. Once the idempotents are fixed, the remaining automorphisms scale each arrow independently. Hence the factor per graph comparison is $p^s(p-1)^s$.

For a multiplication tensor comparison $(A,B,C)$ between unital associative algebras put $a=A(1)$ and $b=B(1)$. The equations $C(x)=A(x)b=aB(x)$ imply both are units by bijectivity and finiteness. Then $\phi(x)=a^{-1}C(x)b^{-1}$ is a unital algebra isomorphism, and conversely
$$
        A(x)=a\phi(x),\qquad B(x)=\phi(x)b,\qquad
        C(x)=a\phi(x)b
$$
give every triple uniquely. There are $(p-1)^r p^s$ units by reduction modulo $J$. Thus for matching $r,s$ the additional factor from ordinary graph comparisons to tensor comparisons is
$$
                     p^s(p-1)^s\big((p-1)^r p^s\big)^2 .
$$
Multiply by (5) for the full graph-to-graph count. The empty graph and mismatches can be handled directly using fixed instances. The maps on comparisons preserve composition after removal of the two unit factors since the unital part of a composite is the composite of the unital parts.

Finally the ordinary graph transporter and stabilizer generators have signed-bit selection by [*Graph Isomorphism is in SPP*](https://doi.org/10.1016/j.ic.2006.02.002), or by signed selection in the symmetric group. These yield a comparison if one exists and the exact number of comparisons via stabilizer orders and the displayed formulas. To obtain generators of the entire expanded graph automorphism group lift the ordinary graph generators and include the following kernel generators at the successive projections.

* At the algebra step take conjugations by $1+$ basis arrows and independent arrow scalings. For the unit factors take left and right copies of generators of $1+J$ and of the independent diagonal units.
* At the enlargement step take generators of $\operatorname{GL}_3(k)$ and $\operatorname{GL}_h(k)$, and basis shears for $D_0$ and the off-diagonal block of $C$. The displayed formulas show generation by the two block triangular groups.
* At the base step take the translations for basis input and output parameters. Their additive projections generate the full input pair and the central output translations are included.
* At the scalar step take a basis of the polynomial solution space and the constant-field multiplier generators.

All field scalars in this last ordinary graph application are over a fixed prime field. Elementary operations give the required general linear generators. At each stage lifts of generators of a quotient together with generators of the kernel generate the full group. In particular the method accounts for arbitrary permutations of the exponentially many vertices preserving adjacency, without assuming that a graph isomorphism was supplied in geometric form.

## 8. A cospectral reduction

We now give a second reduction for the decision problem. Let an arbitrary tensor be specified by a linear matrix space $D\le\operatorname{Hom}(Q,P)=P\otimes Q^*$ with the two sides distinguished. A list of slices gives this space by taking the span. For equal input dimensions, equality of the spans up to the two changes of basis suffices even if the slice lists are dependent, since two surjections from the same slice coordinate space onto a common space differ by a basis change. First compare dimensions of these spaces. Take $P,Q$ nonzero.

Put $I=P\oplus P$, $J=Q^*\oplus Q^*$ and
$$
 \Delta D=\{\operatorname{diag}(M,M):M\in D\}\ \le I\otimes J,\qquad
 W=(I\otimes J)/\Delta D .
$$
Every nonzero element of $\Delta D$ has rank at least two. For $i\in I$ let $L_i:J\to W$ send $j$ to the class of $i\otimes j$. Every nonzero $i$ gives an injection. The bilinear map
$$
       b_D:J\times W^*\to I^*,\qquad
       b_D(j,f)(i)= f(L_i j)
$$
is concise because nonzero simple tensors survive and their images span $W$. Every nonzero output functional gives a scalar bilinear form of rank exactly $\dim J$.

Comparing these bilinear maps amounts, by permuting slots and taking duals, to comparing the quotient maps $I\otimes J\to W$. This is precisely equivalence of the doubled matrix spaces under the two independent changes of basis. We justify cancellation of doubling. An equivalence induces a linear bijection $\rho:D\to D'$ of the undoubled parameter spaces. Choose a basis $M_1,\ldots,M_s$ of $D$ and the matched basis $\rho(M_i)$ of $D'$. Regard each list as a representation of the quiver with two vertices and $s$ arrows from the source to the target. The equivalence is an isomorphism between the twofold direct sums of these representations. Krull–Schmidt cancellation gives an isomorphism of the original lists, exactly the required equivalence.

For completeness, the cancellation here uses only finite-dimensional linear algebra. Decompose a representation into indecomposables by successive proper direct sums. On an indecomposable, the stable kernel and stable image of any endomorphism form a direct sum of subrepresentations. Thus every nonunit is nilpotent. The sum of two nonunits cannot be invertible, since multiplying by the inverse of their sum would express the identity as two nonunits, whereas one minus a nilpotent is a unit. For two decompositions, projecting one indecomposable summand through all the summands of the other decomposition and back expresses its identity as a sum. One composite is invertible. Projection to that summand of the second decomposition is then a split injection, hence an isomorphism by indecomposability. Replacing the latter summand by the first leaves a direct sum since the projection is an isomorphism. Quotient by the common summand and induct. The multiplicities in the twofold sums are therefore twice the original multiplicities, proving cancellation.

Apply (1) to $b_D$. For a functional $\lambda$ on $Z$ with restriction $\lambda_0$ to $U$, the scalar matrix $\lambda\beta$ has rank
$$
       \operatorname{rank}(\lambda_0 b_D)+3[\lambda\ne0].
$$
Indeed the input blocks are disjoint and $D_1\mapsto\lambda D_1$ maps $\operatorname{Hom}(T,Z)$ onto $T^*$ when $\lambda\ne0$. By construction the first term is $\dim J$ for $\lambda_0\ne0$ and zero otherwise. Functionals on the extra scalar slot of (1) with nonzero coefficient give rank $d$ as before. Thus the multiset of ranks $r$ of all scalar contractions of $F$ depends only on the dimensions and $p$. For each such contraction the computation in Section 3 gives the nonzero eigenvalue $p^{2d-r}$ of $MM^*$ with multiplicity $p^r$, since the functions constant on the cosets of $K_\lambda$ have that dimension. The remaining eigenvalues are zero. The adjacency eigenvalues are the two signed square roots of each nonzero eigenvalue with the same multiplicities, and zeros to complete the dimension. This proves cospectrality.

The graph descriptions remain polynomial in size, now with a quadratic intermediate dimension. For mismatched formats or early rejections one can use a fixed cospectral negative pair from this construction, taking one-dimensional matrix spaces spanned by a rank-one and a rank-two matrix in size two. Trivial positive cases can use two copies of one of these graphs. The proof gives a decision equivalence without identifying the automorphism count of the doubled representation with that of the original one.

### Exact counts and generators on the cospectral images of ordinary graphs

For the algebra $A=A_D$ of Section 7 take as matrix space the left regular action $\{L_x:x\in A\}$ on $A$, using a different letter for the graph than for the matrix space. This is a faithful slice presentation of the multiplication tensor. Here the change in multiplicity under doubling can be accounted for completely.

Consider the map from comparisons of the matrix spaces to the induced linear comparison on the parameter $x$. Its image before and after doubling is identical by the cancellation just proved, applied at fixed parameter comparison. Before doubling the kernel consists of source and target basis changes which are equal by the arrow $L_1=1$ and commute with every $L_x$. They are precisely invertible right multiplications, of order $|A^\times|$. After doubling the same reasoning gives the kernel $\operatorname{GL}_2(A^{\rm op})$, of order
$$
                     p^{4s}|\operatorname{GL}_2(k)|^r.
$$
Indeed reducing modulo the square-zero arrow ideal gives $r$ independent invertible two-by-two matrices, each choice lifting with $p^{4s}$ possibilities. The comparison on the quotient $W$ is forced by its surjective arrow. Hence for these inputs the number of tensor comparisons of the cospectral construction before applying (5) is the ordinary graph comparison count multiplied by
$$
                p^s(p-1)^s\,|A^\times|\, p^{4s}
                         |\operatorname{GL}_2(k)|^r.
$$
After multiplication by (5) for the new tensor this gives the exact number of abstract isomorphisms of the cospectral graphs.

To generate the doubled stabilizer lift the original stabilizer by repeating both basis changes and include the full new kernel. The latter is generated by blockwise generators of the $r$ copies of $\operatorname{GL}_2(k)$ lifted using the diagonal subalgebra and by identity plus basis matrices over the arrow ideal. The forced changes on $W$ and the duals then give the tensor stabilizer required in Section 6. Thus the signed-bit generator and count assertions of Section 7 hold for this cospectral reduction as well.
