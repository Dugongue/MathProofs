# One changed product measures an entire stabilizer

Let $K=\mathbb F_q$ be explicitly given. Work with dense tensors and based, named vector spaces, with a separate general linear group on each name. Repeated spaces and duals are allowed. The input size includes every dimension, slot and field coordinate. Let $H$ be the ordinary stabilizer of a system $X$ and $h=|H|$. Write $Q=q-1$.

## 1. Exact ratio theorem

**Theorem 1.** For positive integers $k,s$ we can construct two unital associative algebras $B_0,B_1$ over $K$ of the same dimension $N$. They have a common identity, the same radical $J$ with $J^3=0$, split quotient $K^{13}$ and scalar center after every field extension. Their tables in a common basis differ only in the coefficient of $e_3$ in $e_1 e_2$, with difference one. Their multiplication tensors are concise with scalar centroid. For each of the following three meanings of $b$ the same formula holds.

* Order of the algebra automorphism group.
* Order of the ordinary three-tensor stabilizer.
* Order of the special-linear three-tensor stabilizer.

There is an explicit multiplier $C_b$, depending only on the dimensions and parameters of the construction, such that

$$
 b(B_0)= C_b 2^s,\qquad b(B_1)= C_b h^k.
$$

The first group in each comparison is solvable. The second algebra group has a solvable normal subgroup with quotient $H^k$. If $n$ is the size of $X$, the side $N$ is bounded by

$$
 (k+s)\operatorname{poly}(n)(1+\log_2(k+s)).
$$

The construction is deterministic in time polynomial in $n,k,s$. The two tensors have a common nonzero limit under a determinant-one change of basis with a parameter.

For background on reductions for tensor isomorphism see [Grochow and Qiao](https://arxiv.org/abs/1907.00309) and their [linear-length constructions](https://arxiv.org/abs/2306.16317). The earlier [one-coefficient reduction](../TensorIsomorphismOneCoefficient/Cubes.md) addressed isomorphism and comparison of two unknown orders. Here one endpoint has a known order and a solvable group, and the ratio measures the entire other input order. See also the [direct-sum estimates](../IsomorphismOrdersAndOrbitCharacters/Tensor.md). A vector in a list of copies of the natural spaces has trivial stabilizer in the old group. A second vector does the same for a reference group. These vectors will be alternative values of just one product.

### Bilinear systems

Write the data as named bilinear maps $T_i:X_i\times Y_i\to Z_i$ in positive dimensions. Their stabilizer is exactly $H$ up to a specified isomorphism. Include a line with multiplication $1\cdot1=1$, whose only automorphism is the identity. Linear maps use that line as a second input. Evaluation into this line forces the action on a named dual. Represent tensor products by new spaces with the ordinary bilinear tensor product maps. Every action on the factors extends uniquely since pure tensors span, and the prescribed extension is invertible. Mark a vector by a map from the fixed line. A partial tensor product has dimension at most that of the full array. These operations are polynomial in the explicit encoding and preserve comparisons as well. Include the map $V\times K\to V$ for any missing name. Dimension-zero data and scalar comparisons can equivalently be handled separately.

Use $k$ separately named copies of this system and $s$ separately named copies of the multiplication map $K^2\times K^2\to K^2$ with coordinatewise multiplication and a single name for its two inputs and output. The latter group permutes the two primitive idempotents freely, also in characteristic two. The combined group is

$$
 G=H^k\times (S_2)^s.
$$

### An output space that displays every action

Index all the maps in this combined system by $i=1,\ldots,m$. For each introduce separate output summands $X_i',Y_i',Z_i',L_i$, copies of its three spaces and of $K$. Use the bilinear map

$$
F_i((x,a),(y,b))=(bx,ay,T_i(x,y),ab)
$$

from $(X_i\oplus K)\times(Y_i\oplus K)$ into these four summands. Let $F$ be the direct sum over all maps. For each name $V$ also introduce $\dim V$ extra copies of it. Let $W$ comprise all these output summands and extra copies. Regard $F$ as taking values in $W$.

Specify an ordered list of nonzero subspaces of $W$. Include every summand individually. For each name identify all its occurrences and extra copies in a star by including the graphs of the coordinate identities from the first occurrence to each other one. Do the same for the lines $L_i$. Here the $L_i$ are auxiliary and do not belong to the names of the bilinear system. A map preserving all subspaces acts by a common scalar $\lambda$ on the lines and by one common matrix $g_V$ across each name.

Consider the triples of invertible maps preserving $F$ and all these output subspaces. Their two input maps preserve the direct summands indexed by $i$. In fact the kernel in the first argument of the projection of $F$ onto the four outputs of $i$ is the sum of all other first arguments, since taking $y=0,b=1$ detects $(x,a)$. Similarly one detects $(y,b)$. Intersecting these invariant kernels proves the assertion. The $ab$ coordinate forces the last coordinates of the two input maps to be $\alpha_i a,\beta_i b$ with $\alpha_i\beta_i=\lambda$. The $bx,ay$ coordinates force the first coordinates to be $\beta_i^{-1}g_{X_i}x,\alpha_i^{-1}g_{Y_i}y$, with no shears. The remaining equation is

$$
 T_i(g_{X_i}x,g_{Y_i}y)=\lambda g_{Z_i}T_i(x,y).
$$

Equivalently $(\lambda^{-1}g_V)_V$ belongs to $G$. Every such element works. Hence the group of triples is isomorphic to $(K^\times)^{m+1}\times G$, with scalar parameters $\lambda,\alpha_1,\ldots,\alpha_m$.

Choose one line $L_i$ and its unit vector $l$. For each name $V$ let $v_V$ be the sum of the basis vectors, putting the $j$-th vector in extra copy $j$. A common matrix fixing $v_V$ fixes every basis vector. Put

$$
 w_0=l+\sum_{V\text{ from the }k\text{ systems}}v_V,\qquad
 w_1=l+\sum_{V\text{ from the }s\text{ references}}v_V.
$$

Their orbit sizes under the triples are exactly $Q h^k$ and $Q 2^s$. The line detects the scalar and the extra copies detect the entire marked factor.

### A constant number of subspaces

Write $U_1,\ldots,U_a$ for the subspaces just specified. Set $d=\max(1,\lceil\log_2 a\rceil)$, attach distinct $d$-bit strings to their indices and set

$$
 P=\bigoplus_{i=1}^a K^d\otimes U_i.
$$

On $P$ take the forward and backward shifts $A,B$ on each $K^d$ with zero continuation at the ends, and the diagonal $D$ acting on each such factor by the bits of its string. Let $E:P\to W$ sum the inclusions of the first copies of all $U_i$ and vanish on the other coordinates. Use the enlarged output $W'=W\oplus P\oplus P'$ with $P'$ a copy of $P$. Include precisely eight subspaces

$$
 W,\ P,\ P',\ \Gamma(I),\ \Gamma(A),\ \Gamma(B),\ \Gamma(D),\ \Gamma(E).
$$

The first four graphs are from $P$ to $P'$ and the last from $P$ to $W$. The simultaneous stabilizer restricts bijectively to the old subspace stabilizer on $W$. Indeed the identity graph identifies the two extra actions. The shifts generate all matrix units on $K^d$ by first isolating the first diagonal unit and then shifting. Their commutant acts identically on the $d$ coordinates, with arbitrary common action on $\bigoplus U_i$. Commuting with $D$ kills each off-diagonal block since two indices differ in some bit. The graph of $E$ now requires exactly that the action on $U_i$ be the restriction of the action on $W$. This proves existence and uniqueness of extension, including $d=1$. The sum of the dimensions in the old list is $O(\dim W)$ by the star construction. The enlargement thus costs only a logarithmic factor.

### The algebra

Take vertices $o,u,v$ and ten middle vertices $j_1,\ldots,j_{10}$. The diagonal consists of orthogonal idempotents, one per vertex, adding to the identity. Each arrow $x\to y$ below represents a space in $e_x J e_y$, with idempotents acting as indicated. All unspecified radical products are zero.

* Take a line on $o\to u$, a space $W'$ on $u\to v$, and a line on each $j_i\to j_{i+1}$ for $1\le i<10$.
* At each middle vertex take arrows $u\to j_i\to v$. At $j_1$ place the two input spaces of $F$ and multiply by $F$ into $W'$.
* At the next eight vertices take the corresponding subspace $U$ of the new list and a line, with product $(z,b)\mapsto bz$ into $W'$.
* At $j_{10}$ take lines with bases $\alpha,\beta$ and product $\alpha\beta=w$. Use $w=w_0$ or $w_1$.

All products of three radical inputs vanish in both associations. The endpoint rules therefore give associativity, and the off-diagonal ideal $J$ is the radical by nilpotence and the split quotient. Commuting with all vertex idempotents forces a central element to be diagonal, and arrows then equate all its coordinates. This proof works over every extension.

Any automorphism induces a permutation on the split quotient. If an ordered lift of its vertex system, after reordering, is $f_i\equiv e_i\bmod J$, then $z=\sum_i f_i e_i\in1+J$ satisfies $ze_i=f_i z$. This conjugator is unique since the diagonal corners of $J$ vanish. Thus after conjugation the permutation preserves the directed graph of nonzero off-diagonal corners. It fixes the unique source $o$, the unique sink $v$, and the target $u$ of the sole arrow from $o$. The remaining path has trivial directed automorphism group. Hence the automorphism group is the semidirect product of $1+J$ acting by conjugation and the vertex fixer.

The vertex fixer has ten free scalars on the tail and the nine path arrows. Each subspace vertex requires its subspace invariant, with one free scalar on the second arrow determining the first map from the restriction of the output. This contributes eight more scalars. Scale the two marker arrows independently by $c,d'$. Then the output must take $w$ to $cd'w$. Its line coordinate requires $\lambda=cd'$. This leaves the $m$ independent first-input scalars and the unmarked factor of $G$, with all other actions forced. With $j=\dim J$ the common multiplier is therefore

$$
 C_{\rm alg}=q^j Q^{m+20}.
$$

The kernel of the map to the unmarked factor has a normal $p$-subgroup with abelian quotient, $p=\operatorname{char}K$. This proves the algebra assertions on order and solvability.

### Tensor orders

An isotopy $H'(xy)=F'(x)G'(y)$ of unital multiplication has a unique expression

$$
 (F',G',H')=(L_a f,R_b f,L_a R_b f)
$$

where $a,b$ are units and $f$ is an algebra automorphism. Substitution of the unit gives $a=F'(1), b=G'(1)$ and $H'=L_aG'=R_bF'$, proving the unit assertion by bijectivity. Cancellation then gives multiplicativity for $f=L_a^{-1}R_b^{-1}H'$. Every choice works. The units have order $Q^{13}q^j$ and are solvable since the kernel modulo the radical is $1+J$. The triples form an extension of the algebra group by the two unit groups, with opposite multiplication on the right. Thus

$$
 C_{\rm GL}=C_{\rm alg}(Q^{13}q^j)^2.
$$

Scaling just the tail arrow gives any determinant $z$ for $f$. A diagonal unit varying only at the sink $v$ gives arbitrary $x=\det L_a$, and varying only at the source $o$ gives arbitrary $y=\det R_b$, since only one coordinate is affected in each case. The determinants $(xz,yz,xyz)$ exhaust $(K^\times)^3$, since the first two multiplied and divided by the third recover $z$. Passing to dual modes only inverts some determinants. Thus $C_{\rm SL}=C_{\rm GL}/Q^3$.

Unital multiplication has full supports. In a centroid relation $(Sx)y=x(Ty)=U(xy)$, setting either input to one shows that all maps are multiplication by a common central element. This proves the centroid assertion, and in particular absolute indecomposability by considering projections onto any summand.

Take $\alpha,\beta,w_1-w_0$ as the first three basis vectors and complete within the indicated arrow spaces and vertices. The difference of tables is exactly the claimed entry. Give $\alpha$ weight $-1$, the tail arrow weight $+1$ and everything else weight zero. Under the resulting special-linear change of basis the only varying product is $\alpha\beta$, multiplied by the parameter. The common limit still has a unit. Counting the arrow dimensions gives the side bound of Theorem 1. All basis extensions can be fixed by elimination. This proves the theorem.

In particular a group order, with all its prime factors, has been inserted without taking the orbit of a point of unknown stabilizer size as an input. The action on the extra copies makes that stabilizer explicit.

## 2. An unconditional equivalence for a coarse comparison bit

Write $\Omega(m)=\sum_\ell v_\ell(m)$ for the number of prime factors with multiplicity, including $\Omega(1)=0$. Fix $0<\varepsilon<1$ and $c\ge0$. Use the gap

$$
 D(N,q)=N^{1-\varepsilon}(1+\lceil\log_2 q\rceil)^c.
$$

Constants can be rational, or weakened to rational ones in a reduction. Fix one of the three choices of $b$ in Theorem 1. Ask which endpoint has larger $\Omega(b)$ on pairs as there with absolute difference greater than $D(N,q)$. Allow either ordering of the endpoints. A one-sided promise UP verifier has exactly one accepting word for a yes instance and none for a no instance on the promise. It has no requirement off the promise.

**Theorem 2.** The following conditions are equivalent, without a full-order selection assumption.

1. $\Omega(h)$ for ordinary dense systems is computable by a total FUP procedure.
2. The assertion that the first score is greater in the promised comparison belongs to promise UP. It suffices to allow the pairs of Theorem 1 in both orders, with the location of the solvable reference indicated.
3. There is a total FUP additive approximation to the ordinary score $\Omega(h)$ on the two individual kinds of multiplication tensors of Theorem 1 within $O(D(N,q))$, where $N$ is the side.

Here FUP means a polynomial-time transducer with one accepting path and the desired output on that path. For item 3 a domain restricted to the constructed tensors suffices. An unknown offset common to both estimates is harmless in the direction from approximations to exact scores.

**Proof.** The score difference in the canonical order is exactly

$$
                   s-k\Omega(h).
$$

This identity is common to all three actions. Item 1 applied to the ordinary multiplication tensors gives 2 by the sign of the difference, and gives 3 directly. Given 2, run the verifier in one guessed orientation and return the corresponding result. On a separated pair precisely one path succeeds. Write $B=\lceil\log_2 q\rceil\sum_i n_i^2$ for the ordinary ambient bound, using the named input dimensions $n_i$. For each $0\le t\le B$ take $k$ even and $s=k(t+1/2)$. The two scores differ by at least $k/2$ for every integer value of $\Omega(h)$. The answer says whether $\Omega(h)\le t$. The first affirmative threshold gives the exact value. All thresholds may be prepared in parallel.

For $s\le k(B+1)$ the side bound gives $D(N,q)/k\le P(n)k^{-\varepsilon}(1+\log_2 k)^{1-\varepsilon}$ for some polynomial $P$. Choose an even polynomial $k$ making this less than any prescribed positive constant. This makes all queries legal. Using 3 choose $k$ so that the two errors sum to less than $k/2$ and compare the estimates directly. Each input to a call is forced, so the complete transcript of successful calls is unique.

The same proof works for $v_2$ instead of $\Omega$, since both are completely additive, polynomially bounded here and equal one on 2.

### Ordinary comparison without a selector

For systems $X,Y$ of the same format convert to bilinear maps. Make a single system $Z$ with the algebra $A=K^2$ under coordinatewise multiplication, an $A$-module of twice the original dimension over $K$ for each name, and the corresponding module action maps. For every original map put the map of $X$ on the first summands and the map of $Y$ on the second, with mixed products zero. Automorphisms preserve or exchange the two idempotents, hence preserve or exchange all module summands accordingly. Thus

$$
 |\operatorname{Aut}(Z)|=h_X h_Y 2^{[X\simeq Y]}.
$$

Either score in Theorem 2 gives ordinary isomorphism in $\mathsf{UP}\cap\mathsf{coUP}$ by subtraction. This implication needs no record theorem. It includes graphs by using coordinatewise multiplication on the vertex space and the adjacency endomorphism on that same space. Algebra automorphisms are precisely the permutations of primitive idempotents.

## 3. A single orientation suffices for full-order verification

The rest of the argument uses a named mathematical input. For dense tensor systems take the [full-order record result](../TensorUniqueMaxima/FullOrder.md) with its [comparison construction](../TensorUniqueMaxima/Maximum.md). This is an informal proof subject to its structural dependencies. It asserts the following properties.

* Each accepted ordinary source word reports $m\mid h$, and exactly one word reports $h$.
* At the full word a nonempty comparison has exactly one further certificate. An empty comparison never has a certificate.

For the determinant conclusion we also use the character calculation specified below. Neither the ratio theorem nor Theorem 2 depends on these results.

**Theorem 3.** Under the source result alone, exact ordinary stabilizer order in total FUP is equivalent to a one-sided promise UP test on the following family. The reference is always $B_0$. The predicate is that its order exceeds the order of $B_1$ in a fixed one of the three actions. Require only pairs for which the ratio in the larger direction exceeds $2^{D(N,q)}$. The test is needed only on the calibrated pairs below. The same equivalence holds for the predicate $\Omega(b(B_0))>\Omega(b(B_1))$ with absolute score gap exceeding $D(N,q)$.

**Proof.** Guess a source word. For the score test use $s=k(\Omega(m)+1/2)$ with $k$ even, with sorted prime factorization of $m$ certified by products and [primality testing](https://doi.org/10.4007/annals.2004.160.781). The score difference is $k/2$ at equality and at most $-k/2$ otherwise.

For the order test use

$$
 s=\lfloor\log_2(m^k)\rfloor+k/2.
$$

This uses just the bit length of a polynomial-length integer. At equality the binary log ratio is greater than $k/2-1$. For a smaller record $h\ge2m$ and the log ratio is at most $-k/2$. In both constructions take a common polynomial $k$ large enough for the gap by the estimate in Theorem 2. This works for **every** passing source word. No reverse orientation or behavior on the interval of uncertainty is needed. Require the affirmative certificate and return $m$. Exactly one computation succeeds.

Conversely exact ordinary order applied to both ordinary multiplication tensors suffices even for the two other actions, because the ratios agree. It also suffices for the $\Omega$ comparison by the unique factorization certificate. This proves both equivalences.

### A common test for many adaptive calls

The argument works with just **one** affirmative certificate for a whole computation. Let a polynomial-time computation use adaptive ordinary order calls on systems over the same input field. On each call use a proposed record and its order $m_i$. On an accepting path form the disjoint union of the systems actually asked about, using separate names. Its order is $\prod_i h_i$ and the report $\prod_i m_i$ divides that order. The product is correct exactly when every report is correct. Apply the preceding construction once to that union and product, with no new source guess. Use a fixed trivial instance if the list is empty. Each original accepting path extends exactly once. Indeed the first incorrect answer on a guessed path would already make the product too small, regardless of subsequent calls. For an honest path the records and final affirmative certificate are unique. Ordinary comparison uses the exchange construction in Section 2.

### Determinant constraints and negative answers

Here is the additional input for this transfer. Use the full records for systems with homogeneous determinant conditions and the [calculation of the span of transports](../DisconnectedStabilizersAndTensorComparison/counting.md), Section 1. Of the span result, only the two-dimensional diagonal representation $1\oplus\theta^a$ is needed, where $\theta$ is any product of powers of determinants. On a full record it computes with a unique transcript the span of $(1,\theta(g)^a)$ over all members of the stabilizer, and at the positive comparison certificate the corresponding span over all transporters. Thus constancy and the constant value are readable without producing any particular $g$. A one-dimensional span of just the nonzero character values would not give this information.

Start with the exact ordinary order and a known ordinary comparison answer. Maintain the homogeneous source stabilizer $H_i$ with all rows imposed so far, and the comparison coset $gH_i$ for the prescribed values as long as it is nonempty. For a new row $\theta$ compute the order $d$ of $\theta(H_i)\le K^\times$. Starting from $Q$, repeatedly remove a prime divisor from the current exponent whenever $\theta$ to that smaller power is identically one on $H_i$, by the span test. This yields the order by cyclicity. The next homogeneous order is $|H_i|/d$. On the comparison coset $\theta^d$ is constant, with value $z$ supplied by the other span. A prescribed value $\delta$ is attained precisely if $\delta^d=z$, since the $d$-th roots of unity in $K$ form the unique subgroup of size $d$. Thus failure is certified as well as success. On success there must be a comparison certificate at the new homogeneous order. Each step uses just the forced full record and, if applicable, its forced comparison certificate. Once the comparison is empty, the count is zero. Otherwise the count is the final homogeneous order.

This proves the following implication with the stated inputs. Either one-sided test from Theorem 3 suffices for exact FUP counts and both decisions in $\mathsf{UP}\cap\mathsf{coUP}$ for GL, SL and arbitrary prescribed determinant products. The single-test statement still holds by guessing the initial ordinary answers and validating their product as above. Invalid later computations from incorrect initial answers cannot survive product validation. On correct initial answers the character procedure is unambiguous throughout. We do not have the requisite one-sided test for unrestricted inputs.

