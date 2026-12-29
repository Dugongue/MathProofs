# Projective schemes as the full quotient loci of sparse tensors

A single fixed tensor can remember a projective scheme, including its nilpotents, in a Grassmannian of two-dimensional quotients. The tensors below have full flattening ranks and at most three nonzero entries per third slice. Two entries give a field-independent graph invariant. At three, the existence of a shortest formal degeneration can depend on the field exactly as the existence of a point on any prescribed projective scheme does. Ordinary rank stays constant.

The underlying tensor formula is due to David Ganz, [Changing the Domain of a Mathematical Problem](https://hexagonmath.org/pdf/2612.03193v1), §5.2, equation (4) and Theorem 5.2, building on [Constant-factor hardness of complex tensor border rank](https://hexagonmath.org/pdf/2612.02657v1). Theorem 7.1 of [Defining degree and universal linear sections of the unit tensor orbit closure](https://hexagonmath.org/pdf/2612.02199v1) already encodes projective point existence in tensor rank, including at grouped powers. [Three Slices Suffice for Scheme Universality in Tensor Border Rank](https://hexagonmath.org/pdf/2612.07007v1) realizes affine schemes by varying the tensor in a linear section. Here the object realized is the entire projectively feasible quotient scheme of a fixed tensor. Our bound counts entries in each slice. It permits extra columns supported in the common row, as in equation (4) of the first reference.

## 1. The quotient scheme

Let $A$ be free of rank $n$ with a chosen basis. Use the tensor

$$
T=\sum_{i=1}^m(g_i\otimes f_i+h_i\otimes z)\otimes c_i
+\sum_{j=1}^q v_j\otimes z\otimes d_j ,
$$

where $f_1,\ldots,f_m,z$ and $c_1,\ldots,c_m,d_1,\ldots,d_q$ are bases. Each $g_i$ is nonzero over every field considered. Call the first $m$ columns private and the last $q$ columns common. For $s\ge 1$ define $P_s(T)$ inside the Grassmannian of locally free rank-$s$ quotients $\pi$ of $A$ by the equations

$$
\pi v_j=0,\qquad \pi g_i\wedge\pi h_i=0.
$$

We identify quotients up to isomorphism of the target. The equations on the universal quotient define a closed subscheme. Over a field $K$ let $p_K$ denote the largest feasible dimension, allowing the zero quotient. Define $a_K$ using the stronger requirement $\pi h_i\in K\pi g_i$ in place of the wedge equations and still requiring $\pi v_j=0$.

**Theorem 1.** Let $X$ be a projective scheme over a field $k$. There is a tensor as above over $k$, with at most two entries in each private column and at most three in each common column, such that

$$
P_2(T)\simeq X,\qquad P_s(T)=\varnothing\quad(s>2).
$$

The isomorphism commutes with arbitrary base change. All three flattenings have full rank over every field extension $K/k$, and

$$
a_K=0,\qquad p_K=1+\mathbf 1_{\{X(K)\ne\varnothing\}}.
$$

If $X$ is projective over $\mathbb Z$, one can use a single tensor with entries zero and one over $\mathbb Z$. The same conclusions hold over every field, and the scheme isomorphism itself holds over $\mathbb Z$.

### Proof

**Projective coordinates.** Choose a closed embedding into projective space and a finite homogeneous defining list. Use the degree-$d$ Veronese coordinates $x_1,\ldots,x_N$ for $d\ge1$ at least the maximum equation degree. In these coordinates $X$ is cut out by linear forms and binomials

$$
x_i x_j=x_k x_l.
$$

Indeed impose all product equalities for pairs representing the same monomial. A coordinate to the power $d$ then equals the product of corresponding pure-power coordinates, by interchanging factors between pairs of degree-$d$ monomials. Hence pure-power charts cover. On the chart with the coordinate of $y_t^d$ normalized to one, the coordinates of $y_t^{d-1}y_j$ give free ratios. Pairing any monomial with $y_t^d$ and exchanging one variable expresses the monomial in these ratios by induction. Conversely the prescribed monomials in the ratios satisfy every exchange. This proves the chart assertion over the base ring. Multiply each original form by every monomial bringing its degree to $d$ and use the resulting linear forms. Multiplication by the appropriate pure power of $y_t$ recovers its original chart equation. This is the Veronese argument of §7.1 of the unit tensor reference above, used here with linear equations for the input forms.

**Two lists.** Start with basis vectors $a_i,b_i$ for $1\le i\le N$. For now allow arbitrary linear combinations in a private pair $(g,h)$. Impose every pair within each list, meaning that both lists separately have vanishing two-row minors. In a rank-two quotient the opens on which some $\pi a_i,\pi b_j$ form a basis cover, since the images generate and every same-list minor vanishes. On any such open all the images from the first list lie in the line of $\pi a_i$ and those from the second in the line of $\pi b_j$. The two lines are intrinsic and complementary. Conversely two line quotients of the lists give the quotient by direct sum. Thus these equations define exactly $\mathbb P^{N-1}\times\mathbb P^{N-1}$, with coordinates $x,y$. No quotient of higher rank is possible, as can be checked on residue fields.

The pairs $(a_i+b_i,a_j+b_j)$ give $x_i y_j-x_j y_i=0$ and cut out the diagonal. Indeed on a chart with $x_i$ and $y_j$ units these equations make $y_i$ a unit and identify all the normalized coordinates. On that diagonal the pair

$$
(a_i+b_k,\ a_l+b_j)
$$

imposes $x_i x_j=x_k x_l$. For each linear equation $L(x)=0$ use the pairs $(L(a),b_j)$ for every $j$. They give $L(x)x_j=0$, which is the prescribed ideal sheaf because the $x_j$ generate locally. Omit formally zero linear forms. This proves the scheme assertion before the sparsity and rank requirements.

**Sparse columns.** Represent each required linear combination by a basis vector, using fresh auxiliary coordinates for successive additions and scalar multiples. To represent $u+v$ by $w$, append the single common column with vector $w-u-v$. Scalar multiplication uses $w-\lambda u$. Thus the quotient by the common vectors is freely generated by the initial lists, by triangular substitution. In particular the added coordinates introduce no further points or infinitesimal directions. Every resulting private pair uses two single coordinates.

Over $\mathbb Z$ use only relations $w+u$ and $w+u+v$ with distinct coordinates. The former represents negation and the latter the negative of a sum. Two negations allow a fresh copy when summands coincide. Repeated addition and negation represent every nonzero integer multiple. These relations all have a fresh pivot with coefficient one. The final tests of the linear forms remain private pairs, so even a change in the rank of the input equations modulo a prime does not affect independence of the common columns.

**Ordinary rank and conciseness.** Add a final basis vector $e$, one common column $e$, and private pairs $(e,b)$ for every other basis vector $b$, including all auxiliaries. In every projectively feasible quotient $e$ already vanishes, so these pairs impose zero equations. In an affinely feasible quotient they kill every remaining coordinate. Rank-one quotients always exist over fields, since the quotient by the common columns alone is free on the two initial lists and all wedges on a line vanish.

The first flattening is injective on the first dual space because the vectors occurring in the columns span $A$. For the second, the common column $e$ first forces the coefficient at $z$ to vanish in any relation, and each private column then forces the coefficient at $f_i$ to vanish. For the third, the private rows first force the coefficients at the $c_i$ to vanish, and triangular independence treats the $d_j$. This proves all assertions. $\square$

**Geometric consequence.** Over a field, eliminate the common columns by passing to $A/\langle v_j\rangle$. Each remaining nontrivial wedge equation is a Plücker hyperplane with decomposable defining bivector. In the dual description it says that a two-plane is isotropic for an alternating form of rank two. Thus every projective scheme is a scheme-theoretic intersection of these special Schubert divisors in a Grassmannian of two-planes. On $X$ the universal rank-two quotient restricts to $\mathcal O_X(d)\oplus\mathcal O_X(d)$ for the original embedding. In particular the Plücker line bundle restricts to $\mathcal O_X(2d)$.

**Sharpness within this tensor family.** At width at most two, a nonzero common column either kills one coordinate or identifies two up to nonzero scalar. In each connected component of these identifications, propagating along paths gives one free coordinate unless a kill or an inconsistent cycle forces zero. A nontrivial private wedge then relates two surviving coordinates by dependence. Draw an edge for each such pair of distinct coordinates. If the quotient has dimension $s$, extracting a basis from the surviving images gives an independent set of size $s$. Conversely every independent set gives a quotient by killing its complement. The maximum dimension is the independence number, unchanged by field extension. Already a projective scheme gaining its first point over a proper extension rules out universality at width two.

## 2. The rank seen over the ground field

For a field $K$, define $b_K(T)$ to be the least number of simple tensors over $K((t))$ whose sum lies in the tensor space over $K[[t]]$ and has constant term $T$. Individual terms may have poles. This convention keeps the field of definition of a degeneration. Write $\underline R_{\mathrm{top},K}$ for the closure of ordinary rank in the usual topology when $K$ is a nondiscrete locally compact valued field.

**Proposition 2.** For the displayed private and common column format,

$$
b_K(T)=m+n-p_K,\qquad
\underline R_{\mathrm{top},K}(T)=m+n-p_K
$$

with the second equality for the indicated topological fields. Moreover ordinary rank is $m+n-a_K$, and geometric border rank and geometric border cactus rank are both $m+n-p_{\bar K}$.

The ordinary and geometric statements are Theorem 5.2 of the first reference. We give the field-sensitive argument, following its common-subspace proof.

**Upper bound.** Fix a projectively feasible quotient with kernel $W$. When $h_i-\lambda_i g_i\in W$, take the private term $g_i\otimes(f_i+\lambda_i z)\otimes c_i$. In the remaining columns $g_i\in W$. Suppressing the factor $c_i$, use

$$
(g_i+t h_i)\otimes(f_i+t^{-1}z)-t^{-1}g_i\otimes z
= g_i\otimes f_i+h_i\otimes z+t h_i\otimes f_i.
$$

All corrections to the private terms and all common columns together lie in $W\otimes Kz\otimes C$ after scalar extension, where $C$ is the third space. They cost at most $\dim W$ terms by expansion in a basis of $W$. The sum has the form $T+tE$ with $E$ constant. This works formally and along nonzero scalars tending to zero.

**A plane retained by a decomposition.** For any tensor of this format's dimensions, contract the first mode against $u$ and suppose the top left $m\times m$ block is invertible. Normalize by row operations so that the first $m$ columns at $u$ have top block $I_m$ and last row zero. Specifically multiply the top rows by the inverse block and subtract their combination from the last row. At a variable probe $y$ write the normalized blocks as

$$
\begin{pmatrix}M(y)&N(y)\\ w(y)&b(y)\end{pmatrix}.
$$

If there are $s$ simple terms and $u$ is nonzero on each first factor, evaluation of the terms gives matrices

$$
\begin{pmatrix}P\\ p\end{pmatrix}D(y)\begin{pmatrix}Q&Q'\end{pmatrix}
$$

for these blocks, where $D(y)$ is diagonal of size $s$ with entries the ratios of first-factor evaluations at $y$ and $u$. In particular $PQ=I_m$, $pQ=0$ and $D(u)=I_s$. The map $y\mapsto pD(y)(I_s-QP)$ has rank at most $s-m$, since $I_s-QP$ is a projection of that rank. On its kernel $pD(y)=w(y)P$. Hence on a subspace $L$ of dimension at least $n-(s-m)$,

$$
w(y)M(x)=w(x)M(y),\qquad b(y)=w(y)N(u)\qquad (x,y\in L).
$$

The first identity uses commutation of the two diagonal matrices and the second uses $N(u)=PQ'$.

**Specialization.** Take a formal decomposition of length $s$, discarding zero terms. If $s\ge m+n$ there is nothing to show. Choose $u$ with algebraically independent coordinates $U$ over $K$ and work over $K(U)((t))$. Every nonzero first factor evaluates nontrivially by looking at a first nonzero Laurent coefficient. The top left block is invertible over $K(U)[[t]]$ since its reduction is diagonal with entries $u(g_i)\ne0$. In particular $s\ge m$. The normalized entries are integral in $t$. Choose an $(n+m-s)$-plane in the preceding kernel and specialize it at $t=0$ by properness of the Grassmannian. Both identities are closed conditions on the plane, so persist in the special fiber.

For the given tensor the extra top block vanishes, the extra bottom entries are $y(v_j)$, and the first identity in column $i$ reads

$$
\frac{y(h_i)x(g_i)-x(h_i)y(g_i)}{u(g_i)}=0.
$$

Thus evaluation onto $L^*$ gives a feasible quotient over $K(U)$. To descend existence to $K$, specialize the independent variables one at a time at zero using the valuation rings of the corresponding rational function fields. The quotient scheme is projective and defined over $K$, so properness supplies a point after every specialization. This proves the formal lower bound even for finite $K$.

In the topological case choose a probe over $K$ nonzero on every $g_i$. For a sequence of approximations of length at most $s$, perturb this probe by amounts tending to zero to avoid their respective finitely many forbidden hyperplanes. The invertible block persists eventually. If $s<m$ this already contradicts the matrix rank. Otherwise take planes of dimension $n+m-s$ as above, assuming $s<m+n$. Compactness of the Grassmannian over $K$ gives a convergent subsequence. The same identities at the limit give the required quotient. $\square$

## 3. Prescribing arithmetic failures

Put $r=m+n-2$ for Theorem 1. Ordinary rank is always $r+2$, whereas

$$
b_K(T)=
\begin{cases}
r & X(K)\ne\varnothing,\\
r+1 & X(K)=\varnothing .
\end{cases}
$$

The same alternative holds topologically for the local fields above. Geometric border and border cactus ranks use the geometric points instead. These formulas concern the quotient scheme and existence of degenerations. They do not identify the scheme of decompositions with $X$.

For instance take the projective zero scheme over $\mathbb Z$ of

$$
(u^2-13v^2)(u^2-17v^2)(u^2-221v^2).
$$

It has no rational point, including at infinity. It has real points. At an odd prime other than $13,17$, one of the three units is a square modulo the prime because the nonsquare class has order two in the square-class quotient. A nonzero square root lifts. At $13$ use $17\equiv4$, at $17$ use $13\equiv8^2$, and over $\mathbb Q_2$ use $17\equiv1\bmod 8$. Thus a concise binary tensor with at most three entries per slice has formal degeneration length $r+1$ over $\mathbb Q$ and $r$ over every completion, while ordinary rank is $r+2$ throughout.

The discrepancy can be arbitrarily large. Take $h$ copies on separate first and third spaces with separate private rows but identify all their $z$ rows. Any feasible quotient restricts to a feasible quotient onto the image of each first summand, so its dimension is at most the sum of their maxima. Taking the direct sum of the quotient targets attains equality. The same argument applies to affine feasibility. The flattening proof above still works, and the width stays three. Consequently the minimum formal degeneration lengths are $h(r+1)$ globally and $hr$ at every completion. Additivity here follows entirely from the common row.
