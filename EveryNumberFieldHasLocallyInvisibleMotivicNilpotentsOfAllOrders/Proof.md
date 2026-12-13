# Local isomorphism and global determinants

Let $k$ be any number field. Write $K=K_0(\mathrm{Var}_k)$ for the ring with scissor relations and product over $k$, and $\mathbb L=[\mathbb A^1]$. Let $J$ be the intersection of the kernels of base change to all completions and to an algebraic closure.

**Theorem.** There are smooth projective geometrically integral surfaces $X_i,Y_i$ for $i\ge1$, all geometrically isomorphic to the square of one elliptic curve $E$, with the following properties.

* $X_i$ and $Y_i$ are isomorphic over every completion of $k$.
* For $x_i=[X_i]-[Y_i]$ we have $x_i^2=\mathbb Lx_i=[E]x_i=0$.
* The squarefree monomials in the $x_i$, including $1$, are linearly independent over $\mathbb Z$ even modulo $(\mathbb L)$.

Consequently $K$ contains a copy of $\mathbb Z[z_1,z_2,\ldots]/(z_i^2:i\ge1)$ whose augmentation ideal lies in $J\cap\operatorname{Ann}(\mathbb L)\cap\operatorname{Ann}([E])$. For each $r\ge1$, the sum $x_1+\cdots+x_r$ has nilpotence index exactly $r+1$, since its $r$th power is $r!x_1\cdots x_r$ and its next power is zero.

## 1. Torsors with disjoint local supports

Take $E:y^2+y=x^3-x^2$. Its discriminant is $-11$ and $j=-4096/11$. Thus $\operatorname{End}_{\bar k}(E)=\mathbb Z$, since CM $j$-invariants are algebraic integers. The point $P=(0,0)$ has order five. The tangent $y=0$ gives $2P=(1,-1)$, and $y=-x$ cuts $E$ in $P$ and twice $2P$.

The image $V$ of $H^1(k,\mathbb Z/5)$ in $H^1(k,E)[5]$ via $1\mapsto P$ has infinite dimension over $\mathbb F_5$. Indeed over $\mathbb Q$ the characters of cyclic quintic subfields of cyclotomic fields of distinct prime conductors $q\equiv1\bmod5$ are independent by restriction to inertia at each conductor. There are infinitely many such primes by Dirichlet. Restriction to $k$ has finite kernel since any character in the kernel factors through the Galois group of a normal closure of $k/\mathbb Q$. Passing to $H^1(k,E[5])$ loses only a finite kernel by the cohomology sequence of $\langle P\rangle\subset E[5]$. The final map to $H^1(k,E)$ has finite kernel $E(k)/5E(k)$ by Kummer theory and Mordell–Weil.

For $a\in V$ write $C_a$ for the corresponding genus-one torsor. For $a\ne0$, a character representing $a$ supplies a quintic splitting extension, so pushing down a point gives a divisor of degree five. The support of $a$, the set of places where $a_v\ne0$, is finite. Indeed $C_a$ has smooth proper geometrically connected reduction of genus one away from finitely many places, where the Hasse bound and Hensel's lemma give local points. At each fixed place $v$ the image of $V$ is finite by local class field theory and the finiteness of $k_v^\times/k_v^{\times 5}$.

Inductively pick linearly independent
$$
a_1,b_1,a_2,b_2,\ldots\ \in V
$$
with pairwise disjoint supports. At each step impose vanishing at all previously used places. These finitely many conditions leave an infinite-dimensional space in which we can avoid the previous span.

## 2. When do products coincide?

For a column $u=(u_1,\ldots,u_n)^t$ of torsor classes put $T(u)=\prod_j C_{u_j}$. Two such products of the same length are isomorphic over $k$ if and only if their columns are in the same $\mathrm{GL}_n(\mathbb Z)$ orbit. Choosing geometric origins identifies both products with $E^n$ over $\bar k$. Every isomorphism is a translation composed with a group isomorphism by rigidity. Its linear part is an integral unimodular matrix defined over $k$. Descent says precisely that the translation cocycles are carried one to the other by this matrix up to a coboundary, which also proves the converse. This argument applies over completions as well.

For entries in an $\mathbb F_5$-subspace of the Weil–Châtelet group, columns of the same length spanning the same space of dimension $d<n$ are equivalent. An invertible matrix over $\mathbb F_5$ carries one to the other by elementary linear algebra. After reducing the target column to a basis followed by zeros, scaling a zero coordinate supplies an arbitrary determinant correction. We can therefore use a determinant-one matrix, which lifts to $\mathrm{SL}_n(\mathbb Z)$ by elementary matrices. If $d=n$, the basis change is unique and lifts precisely for determinant $\pm1$ modulo five, by a sign change and the same lifting argument.

Stable birationality of such products implies isomorphism. Over $\bar k$ a birational map between projective-space stabilizations, projected to the target torsor, extends to a morphism by Weil's extension theorem. It is constant on projective-space fibres since abelian varieties contain no rational curves. It therefore factors through the source torsor, and the resulting morphism descends by uniqueness. Doing this in both directions gives inverse morphisms by the original birational identities. In particular different lengths cannot become stably birational. This argument works for arbitrary products of torsors under abelian varieties, including the empty product.

By the stable birational theorem of Larsen–Lunts in the characteristic-zero form of [Nicaise–Shinder, Theorem 2.4.2](https://arxiv.org/abs/1708.02790), smooth projective connected varieties map modulo $(\mathbb L)$ to basis elements indexed by stable birational classes. We use only the additive assertion, after expanding products.

## 3. The surfaces

Put
$$
X_i=C_{a_i}\times C_{b_i},\qquad Y_i=C_{2a_i}\times C_{b_i}.
$$
At every completion the two columns have the same span of dimension at most one, so the surfaces become isomorphic. Globally the determinant is $2$, excluding even stable birationality. Appending one zero gives isomorphic products, proving $[E]x_i=0$. All three products $X_i^2,X_i\times Y_i,Y_i^2$ have columns of length four spanning the same plane, so are isomorphic. Thus $x_i^2=0$.

The degree-five divisor on $C_{a_i}$ allows us to apply [Lin–Shinder, Proposition 3.6 and Lemma 3.5(1)](https://arxiv.org/abs/2207.07389). Their smooth projective link with codimension-two centres $C_{a_i}$ and $\mathrm{Pic}^2(C_{a_i})$ gives
$$
\mathbb L([C_{a_i}]-[\mathrm{Pic}^2(C_{a_i})])=0.
$$
The latter torsor is $C_{2a_i}$ up to isomorphism, as translating an origin by a point changes its degree-two divisor by twice that point. Multiplication by $[C_{b_i}]$ proves the asserted annihilation.

For a nonempty finite set $I$ of size $r$, expand $\prod_{i\in I} x_i$. Every column is a basis of the same $2r$-dimensional subspace. A term involving $s$ factors $Y_i$ has determinant $2^s$ relative to the all-$X$ basis. Since $2^2=-1$ modulo five, the isomorphism class depends exactly on the parity of $s$. Thus the expansion is
$$
2^{r-1}([U_I]-[W_I]),
$$
where $U_I$ is the all-$X$ product and $W_I$ has one $X$ replaced by $Y$. These give distinct stable birational basis elements. Different $I$ give different spans by independence, so their supports are disjoint, also from the class of a point. This proves the theorem.

## 4. Primitive version

If the elliptic curve may vary with $i$, the embedding can be made split as a map of abelian groups even after projection modulo $(\mathbb L)$. In particular the squarefree monomials remain independent after tensoring with any coefficient ring.

Choose pairwise geometrically nonisogenous curves
$$
E_t \colon\quad y^2+(1-t)xy-ty=x^3-tx^2
$$
for a sequence of positive rational primes $t$. The tangent at $P=(0,0)$ gives $2P=(t,t^2)$, and $y=tx$ cuts out $P+2(2P)$ as a divisor, so $P$ has order five. Direct Weierstrass calculation gives $\Delta=t^5(t^2-11t-1)$ and $c_4=(t^2-6t+1)^2-24(t^2-t)$. Hence $j$ is nonintegral at $t$. Take each new prime away from all earlier discriminants. Earlier curves have good reduction there, whereas the new curve lacks potentially good reduction. This excludes a geometric isogeny, since good reduction is isogeny invariant over any finite extension by Néron–Ogg–Shafarevich. Again all geometric endomorphism rings are $\mathbb Z$.

Use Sections 1–3 separately for each curve $E_i$ in the sequence, taking one pair per curve. Each $x_i$ is killed by $[E_i]$ and $\mathbb L$. Linear parts of isomorphisms of products split into blocks by the vanishing of homomorphisms between nonisogenous elliptic curves. The underlying abelian varieties determine the index set by the same vanishing. Every term in each squarefree monomial therefore has a different stable birational class, with coefficient $1$ or $-1$. Reading off the all-$X$ coefficient for each finite set gives the claimed additive splitting.
