# Tensor isomorphism on one affine line of multiplication tables

Let $K=\mathbb F_q$, $Q=q-1$. Ordinary tensor isomorphism (TI) uses three independent general linear groups and ordered modes. A bilinear map $X\times Y\to Z$ represents a tensor in $X^*\otimes Y^*\otimes Z$. We write transporters as triples $(F,G,H)$ satisfying $H(xy)=F(x)G(y)$ in the target. The first two covariant matrices are inverse transposes. The determinant-one condition is the same in either convention.

## Results

**Theorem 1.** Over every finite field, ordinary TI reduces deterministically to the following comparison, with recovery of a transporter from any solution. The side grows linearly in the sum of input dimensions.

* Both inputs are multiplication tables of associative unital algebras $B$ of dimension $N$ on the same space with the same unit. Their radicals $J$ are the same subspace, $J^3=0$, $B/J=K^5$ and their centers are $K$ even after field extension.
* They differ in exactly one structure constant, by one. In common coordinates the difference is $e_1^*\otimes e_2^*\otimes e_3$. Their algebra automorphism orders agree, as do their full tensor stabilizer orders and their special-linear orders.
* Algebra isomorphism, tensor isomorphism and special-linear tensor isomorphism on this pair all give the original answer. The determinant image of each full tensor stabilizer is all of $(K^\times)^3$.

**Theorem 2.** Fix $0<\varepsilon\le1$ and $c\ge0$. Instead of deciding isomorphism, ask which of two orders is larger under the promise that the absolute difference of their binary logarithms exceeds

$$
N^{1-\varepsilon}(1+\log_2 q)^c.
$$

Use any of the three orders in Theorem 1. On the same restricted inputs, now with this gap in place of equal orders, **a promise UP test in one direction suffices to put ordinary TI in UP and coUP**. In fact the comparison is hard for every deterministic polynomial-time computation using $O(\log l)$ adaptive TI queries over the same field, where $l$ is the input bit length. The field may be fixed or supplied in common.

**Theorem 3.** For the two tensor actions one may additionally require subrank at least $N-N^{1-\theta}$ for any fixed $0<\theta<\varepsilon$ in Theorem 2, or $0<\theta<1$ in Theorem 1. This version uses polynomial growth and drops the requirement of associative multiplication. All tensors in these theorems are concise with scalar centroid after every field extension. In each pair both tensors degenerate to the same nonzero tensor under the same determinant-one one-parameter subgroup.

For context, [Grochow and Qiao](https://arxiv.org/abs/1907.00309) give tensor and algebra isomorphism reductions. See also the work on [linear-length reductions](https://arxiv.org/abs/2306.16317). We give the order and transporter arguments explicitly, since a decision reduction alone need not preserve either.

## 1. A small algebra with controlled isotopies

Use vertices $i$ with diagonal idempotents $e_i$ and off-diagonal spaces $J_{ij}=e_i J e_j$ on specified directed edges. The $e_i$ are mutually orthogonal, sum to one, and act on a space $J_{ij}$ by its endpoints. Products of off-diagonal vectors are zero except at specified composable pairs, whose products land in the space for the composite edge. In our constructions all triple products in $J$ vanish in either association. These rules prove associativity by multilinearity. The off-diagonal ideal is the radical since it is nilpotent and the quotient is a product of fields. The center is exactly $K$ for a connected underlying graph. Commuting with all $e_i$ forces a diagonal element and each edge equates two diagonal coefficients. This survives scalar extension.

Here are three counting rules. Write $b$ for the number of vertices and $j=\dim J$.

1. Any isomorphism permutes the coordinate idempotents modulo $J$. After accounting for this permutation, every lifted system $f_i\equiv e_i\bmod J$ of orthogonal idempotents summing to one is conjugate to the given system by a unique element of $1+J$. Indeed $u=\sum f_i e_i$ satisfies $u e_i=f_i u$, and the simultaneous centralizer in $1+J$ is trivial because there are no diagonal radical spaces. Thus there is a free factor $q^j$ in the count before restricting to maps of the displayed vertex systems. Such restricted maps permute the spaces $J_{ij}$ and respect exactly the given products.
2. Every tensor transporter of unital associative multiplication has the unique form
   $$
   (F,G,H)=(L_u f,R_v f,L_u R_v f)
   $$
   with $f$ an algebra isomorphism and $u,v$ arbitrary target units. In fact $u=F(1),v=G(1)$, and $H=L_u G=R_v F$ shows that left and right multiplication respectively are bijective. Thus $u,v$ are units and cancelling them gives $f(xy)=f(x)f(y)$. The full tensor order is the algebra automorphism order multiplied by $Q^{2b}q^{2j}$, since invertibility is equivalent to invertibility modulo $J$.
3. Suppose there is a unique initial vertex $o$ with just one outgoing space, a line $Kh$ ending at $s$, and all products of $h$ with $J$ vanish. Let $t$ be a terminal vertex distinct from $o,s$. Scaling $h$ alone gives an algebra automorphism of arbitrary determinant $d$. Choosing diagonal $u$ nontrivial only at $t$ and diagonal $v$ nontrivial only at $o$ gives arbitrary independent $x=\det L_u,y=\det R_v$, since each affects only one diagonal coordinate. The triples of determinants in the bilinear convention are $(xd,yd,xyd)$. They exhaust all triples by an explicit solution, so the SL order is the full order divided by $Q^3$. Any transporter can be corrected to determinant one.

The multiplication tensor is concise by the unit. Its centroid consists of multiplications by central elements, as seen by setting each argument to one in $f(x)y=xg(y)=h'(xy)$. On dual modes use the transposes. A scalar centroid rules out any nontrivial direct decomposition because the associated projections would be centroid idempotents.

**The triangle.** For an arbitrary bilinear map $C:X\times Y\to Z$ of positive dimensions take vertices $s,i,t$ with spaces $X,Y,Z$ on $si,it,st$ respectively and product $xy=C(x,y)$. The vertices are distinguished by direction, including when $C$ is zero. Write $n=\dim X+\dim Y+\dim Z$ and $a(C)$ for its full tensor order. The algebra order is $q^n a(C)$ and the full order of its multiplication tensor is

$$
Q^6 q^{3n}a(C),\qquad N=n+3 .
$$

In particular inserting $C^{\oplus k}$ gives side $kn+3$ and a known multiplier for every $C$. For concise indecomposable $C$ the order of that input is $k!a(C)^k$ by [uniqueness of direct summands](../IsomorphismOrdersAndOrbitCharacters/Tensor.md).

For a positive integer label $d$ prepend a directed chain of $d$ one-dimensional edges ending at $s$, with all additional products zero. Its vertices are recovered from the directed graph of nonzero spaces. The only vertex of outdegree two is $s$, and the other two triangle vertices are distinguished by which is terminal. The length is intrinsic. Denote the multiplication tensor by $D_d(C)$. It has side $n+3+2d$ and orders

$$
a(D_d(C))=Q^{6+3d} q^{3(n+d)} a(C),\qquad
a_{\rm SL}(D_d(C))=a(D_d(C))/Q^3 .
$$

The label contributes $d$ independent edge scalings at the algebra level. These formulas and the recovery in rules 1 and 2 require no rank assumption on $C$.

There is a distinguished output line $Kh$ on the first chain edge. Every tensor transporter between two tagged triangles takes that line to the corresponding one. Indeed multiplication by a unit on either side scales it, and conjugation by $1+J$ fixes it. Every scalar on the line is possible. We will use a single product to mark any set of these lines simultaneously.

## 2. The common algebra and one variable product

Let $D=\bigoplus_{i=1}^m D_{d_i}(C_i)$ as a bilinear map $U\times V\to W$. Its three dimensions are equal to some $a>1$. Write $h_i$ for the chosen vectors on the distinguished output lines. A tensor transporter of $D$ permutes the indicated summands by [centroid decomposition](../IsomorphismOrdersAndOrbitCharacters/Tensor.md), and takes each $h_i$ to a nonzero multiple of the corresponding vector. Conversely all permutations of matching types lift, with independent choices of multiples. A type is exactly the label and the ordinary isomorphism class of the input in its ordered format.

Take five vertices $o,s,i,j,t$. The spaces and products are

| Edges | Spaces | Product |
| --- | --- | --- |
| $os$ | $Kh$ | All products with the radical vanish. |
| $si,it,st$ | $U,V,W$ | $uv=D(u,v)$ |
| $sj,jt$ | $K\alpha,K\beta$ | $\alpha\beta=w\in W$ |

Call the algebra $B(w)$. All remaining off-diagonal products vanish. Its side is $N=3a+8$, with radical dimension $3a+3$. The nonzero edge spaces distinguish all vertices since $a>1$. The vector $w$ is the only variable.

For $w=\sum \lambda_i h_i$ let $S=\{i : \lambda_i\ne0\}$. At each type $\tau$ let $m_\tau$ count all copies and $s_\tau$ count marked copies in $S$. The possible output images of $w$ under the full tensor stabilizer of $D$ form one orbit of size

$$
P(S)=Q^{|S|}\prod_\tau\binom{m_\tau}{s_\tau}.
$$

This is because the output lines are independent, permute freely within type and allow all scalings. In particular two such algebras on the same $D$ are isomorphic exactly when these **counts per type** agree. For the algebra order the two marker edges can be scaled by any two units, requiring the old output map to send $w$ to their product times $w$. Each choice has exactly $a(D)/P(S)$ solutions, also for $w=0$. Hence

$$
|\operatorname{Aut}_{\rm alg} B(w)|=
q^{3a+3}Q^2\,a(D)/P(S).
$$

Rules 2 and 3 give the two tensor orders by fixed factors independent of $w$. All three order ratios are therefore the inverse ratios of the orbit sizes.

If $w_1\ne w_0$, put $w_1-w_0$ first in a common basis of $W$ and give it global index 3, with $\alpha,\beta$ first and second. The tables now differ by exactly one specified coefficient. Their coordinatewise affine line consists entirely of algebras of the same form. For disjoint nonempty marked sets at the endpoints all other parameters mark the union, and so all those intermediate tables are mutually isomorphic.

A common degeneration uses basis weights $-1$ on $\alpha$, $+1$ on the outer tail $h$ and zero elsewhere. Use the induced change of basis of the algebra, so a structure constant has weight output minus both inputs. Only the product $\alpha\beta$ changes, with weight one. The limit at zero is $B(0)$. The weights sum to zero, so this holds already under the special-linear action over the algebraic closure.

**Proof of Theorem 1.** Take two summands with label one and inputs $C,C'$ of equal format. Mark the first alone and the second alone. The two orbit sizes always agree. Their counts by type agree precisely on equivalent inputs. A transporter gives an algebra map by rule 2, then a map of the displayed idempotents by rule 1. The resulting transporter of $D$ takes the marked summand of the source to that of the target. Repeat rules 2 and 1 inside the summand and read off the desired maps on the triangle edges. Conversely all required lifts exist, including determinant correction at the outer level. All steps use linear algebra and inversion of units. The side is $6n+38$. This proves the theorem.

## 3. Transcripts and a single comparison

First consider a signed list of tests $y_i=[C_i\simeq C'_i]$ over the same field with signs $\sigma_i=\pm1$. We construct a pair with order ratio exactly

$$
\binom{2k}{k}^{\sum_i\sigma_i y_i}
$$

for any positive integer $k$. Give each test its own positive label and include $k$ copies of each of its two tagged inputs. Include $k$ copies of a fixed auxiliary triangle with a fresh label private to that test. Marking all copies of just the first input costs $Q^k\binom{2k}{k}^{y_i}$ in $P$. Marking just the entire auxiliary type costs $Q^k$. Use the first choice in the denominator table and the second in the numerator table for positive signs, and reverse the choices for negative signs. The sets are disjoint, of equal size, and the formula follows. Distinct labels prevent interference.

For a single test use two positive occurrences and a negative constant true test. The exponent is $2y-1$, so one may decide either orientation with a one-sided promise verifier by reversing the construction. For each orientation choose the common basis anew to make the specified difference $+1$.

More generally expand a logarithmic-query deterministic computation into its polynomial-size decision tree. A leaf indicator is a product of answer bits $y$ and complements $1-y$. Expand each accepting leaf and sum to obtain the acceptance bit $b$. There are only polynomially many signed monomials because each path has logarithmic length. Any conjunction of TI tests over this field is a single test. Form on each side the direct sum of the tagged triangles with distinct labels at each position. The uniqueness of summands gives exactly conjunction. Use a fixed true equation for an empty product. Unequal formats and malformed inputs can be replaced by constants. Therefore $2b-1$ is a polynomial-size signed list as required.

With the list fixed the side is $O(k\,p(l))$ for some polynomial $p$ independent of $k$. Since $\binom{2k}{k}\ge 2^k$ by the product formula, a sufficiently large polynomial $k$ ensures the required gap. This proves Theorem 2.

**Consequences.** In particular a total FUP score with absolute error at most $C N^{1-\varepsilon}(1+\log_2 q)^c$ in the binary logarithm of any of these orders suffices. The score may have an arbitrary common offset for the pair, even depending on all the fixed structure constants. Increase $k$ to exceed twice the error. No absolute normalization, accurate estimate on a direct sum, or factorization of an integer order is needed. Only a comparison on the specified pairs is used.

In particular, the single promise comparison suffices for **all five domains** in [the amplification theorem](Amplification.md). Its reductions send graphs, explicit hypergraphs, unital ring tables, unital associative algebras and represented quivers to ordinary TI. Apply the signed-list construction last. Each individual reduction uses just one field, and both orientations of the order comparison are produced deterministically. The two-sided answer also gives the exact counts in Theorem 3 there. This is a sufficient condition. A comparison algorithm has not been obtained from the constructions.

## 4. Padding to high subrank

Let $B=B(w)$ have dimension $b_0$. Use the outer tail $h$, and write $\epsilon_i$ for the character reading the coefficient of $e_i$. Put $R=h\epsilon_t$, the linear map $y\mapsto h\epsilon_t(y)$. This rank-one map is outside the left regular space. Equality $R=L_x$ would force $x=h$ on evaluating at one, whereas $L_h=h\epsilon_s$.

Every multiplication transporter $(F,G,H)$ between the algebras carries the line of $R$ to the corresponding line by $M\mapsto HMG^{-1}$. Indeed $Hh$ is proportional to $h'$ and $\epsilon_t G^{-1}$ is proportional to the target character $\epsilon'_t$, by the unit and isomorphism formula. Write $HRG^{-1}=rR'$.

For $m\ge1$ define a bilinear map on $B\oplus K^m$ by giving the left slice at $(x,z)$ as

$$
M(x,z)=\operatorname{diag}\left(L_x+\left(\sum_{\nu=1}^m z_\nu\right)R,\ \operatorname{diag}(z)\right).
$$

In particular the new tensor restricts to the unit tensor of side $m$. It is concise since the slices are independent and their row and column supports are full. The difference in the original multiplication tables is unchanged.

**Identifying the old slices.** The formal determinant of this matrix is

$$
\prod_{i}\epsilon_i(x)^{\dim e_i B}\ \prod_\nu z_\nu .
$$

For $L_x$ this follows by the filtration by powers of the radical, on whose successive quotients the diagonal part acts with the indicated row characters in total. The added term maps the vertex space into the radical and kills the radical, so it does not change the formula. The only simple factors up to scaling are $\epsilon_t$ and the $z_\nu$, since only the terminal vertex has row dimension one. This is a polynomial identity over every field, including fields too small to recover the polynomial by its values.

Among those factors exactly $\epsilon_t$ is nonzero somewhere on a rank-one slice. Indeed $M(e_t,0)$ has rank one. A nonzero $z$ has positive diagonal rank, and rank one would force a single nonzero entry and $L_x$ equal to a nonzero multiple of $R$, which is impossible. Thus the simultaneous vanishing of all the $z_\nu$ is intrinsic. A transporter preserves the formal determinant up to a constant and change of slice variables, and preserves ranks. It therefore carries the old space to the old space.

The old slices include the identity on the old block. Their total image and common kernel recover the old output and the new input summand respectively. Relative to these blocks the output matrix $H$ is upper triangular and the second input matrix $G$ lower triangular. In $H M(x,z)=M(x',z')G$ the upper-right block on the left is the shear of $H$ times $\operatorname{diag}(z)$ and on the right is zero. The lower-left block similarly kills the shear of $G$ since $z'$ ranges over the whole new quotient. Both matrices are block diagonal.

On the old space this gives a multiplication transporter. On the new space the diagonal slices force $H,G$ to be monomial with a common permutation, by their rank-one directions. The old block equation modulo the target left regular space now gives $\sum z'_\nu=r\sum z_\nu$. Hence $z'$ is exactly $r$ times the permuted $z$ and there is no shear in the first mode either, by injectivity of the regular representation. Conversely every old transporter extends by an arbitrary permutation and an arbitrary nonzero scale on each new second input, with the output scales forced. The full order multiplier is exactly $m!Q^m$.

The determinant image remains full. For rule 3 choose the identity permutation and new second input scales one. The extra first and output determinants both equal $r^m$. Here $r=d$ since the two chosen units do not change $h$ or the terminal character in the formula for $R$. Thus the determinants are $(xd^{m+1},yd,xyd^{m+1})$. The first two divided in product by the third recover $d$, after which $x,y$ are free. The SL order multiplier is therefore also $m!Q^m$.

For clarity the padding creates no new centroid. A centroid element gives endomorphisms $P$ on outputs and $S$ on second inputs with $PM=MS$ in the slice space for each $M$. Testing the old identity slice kills the lower-left block of $P$ and upper-right block of $S$. Testing the new coordinate slices kills the other shears by their diagonal units. On old slices the common value has zero new block, so the old endomorphisms are a common scalar by the old centroid. On a new coordinate slice the equality forces the new endomorphisms diagonal with matching scalar $c_\nu$ at that coordinate. Membership in the slice space forces $c_\nu$ to equal the old scalar, since $R$ is outside the left regular space. Independence of slices fixes the remaining map. This reasoning works over every extension.

Finally the common degeneration of Section 2, with new weights zero, sends the extra $R$ terms to zero because $h$ has positive weight. Both limits coincide. Thus any polynomial invariant under the algebraic special-linear action has the same value on the two tensors, by specialization along this one-parameter subgroup. This conclusion uses invariance over the algebraic closure.

Take $N=b_0+m$ just above $b_0^{1/(1-\theta)}$, increasing $\theta$ slightly to a rational below the permitted endpoint if necessary. Then $m\ge N-N^{1-\theta}$. The logarithmic error threshold in Theorem 2 now grows with $k$ to exponent $(1-\varepsilon)/(1-\theta)<1$ times a polynomial in the input length. Increasing the polynomial $k$ suffices. This proves Theorem 3. The same lower bound on slice rank follows by restriction, and each tensor power restricts to the corresponding power of the diagonal tensor.

## 5. One bit of a single order

Here is a separate consequence that needs no approximation. Fix a prime $p$, modulus $m\ge2$ and residue $r$. Testing

$$
\nu_p(|\operatorname{Aut}(T)|)\equiv r\pmod m
$$

is hard under deterministic polynomial many-one reductions for polynomial time with logarithmically many adaptive ordinary TI queries over a common field. This holds for algebra, GL and SL orders even for the five-vertex algebras above, and for either tensor order with the high-subrank restriction. It holds also for $\Omega$, the number of prime factors with multiplicity, over a fixed field. The statistic $\nu_2$ modulo two, for instance, reads the parity of the exponent of two.

**Proof.** Express the decision bit as a sum of TI tests modulo $m$ by Section 3, using repeated occurrences for signed coefficients. For one test $C\simeq C'$ include $p-1$ copies of $D_d(C)$ and one of $D_d(C')$ with common private tag. The permutation factor on these summands is $(p-1)!\,p^{[C\simeq C']}$. Add separately tagged copies of each input until the two total exponents of $a(C),a(C')$ are multiples of $m$. Each additional copy has its own fresh tag. Thus the unknown order contributions vanish modulo $m$ under the additive statistic, and the permutation factor contributes precisely the test bit under $\nu_p$. For $\Omega$ take $p=2$.

Take the outer algebra with $w=0$. All additional factors from labels, units, radical conjugations, determinant correction and optional padding are explicitly known powers of $q,Q$ or factorials of polynomially bounded integers. Their valuations are computable by division, and the same is true for $\Omega$ when the field is fixed. To adjust the resulting constant residue without altering any of those factors, reserve $m-1$ more tests on one common format, each using the same construction with private tags. Choose either an equal pair of nonzero scalar tensors or a zero and a nonzero scalar tensor at each test. The dimensions and known factors are independent of the choices and unknown orders still cancel. Arrange the total residue to be $r-1$ plus the decision bit. This proves hardness. No upper bound for this residue problem on arbitrary tensors is used.

## 6. An immediate source of large-subrank hard instances

The padding argument also applies directly to a tagged triangle with label one. Use $h$ on its only chain edge, with endpoint $s$, and the character of $t$. Again exactly one vertex is terminal and all arguments apply. Thus already a cube of side $n+5+m$ with subrank at least $m$ realizes the unrestricted order $a(C)$ with the known multiplier

$$
m!Q^{m+9}q^{3(n+1)}
$$

for GL and that quantity divided by $Q^3$ for SL. For successive direct powers of a concise indecomposable the additional factor is exactly $k!$ times the original order to power $k$ before applying this multiplier. This explains why high subrank, scalar centroid and surjective determinants can be imposed simultaneously in order amplification.
