# Independent Frobenius flock spectra and noncomputable periods for multilinear and entropic representations

For a finite matroid $M$ let $W_K(M)$ be the set of positive integers $d$ for which one can assign $d$-dimensional subspaces over $K$ to its elements, with the span dimension on each subset $I$ equal to $d r_M(I)$. We use loopless matroids. A positive integer $q>1$ is an **entropy alphabet size** if finite random variables satisfy

$$
 H(X_i:i\in I)=r_M(I)\log q
$$

for every $I$. The variables need not be linear or given by any specified operations. Use consistent logarithm bases. A set of widths has eventual period $a$ here if it consists of the positive multiples of $a$ with finitely many omissions. For such a set $a$ is both its gcd and its least eventual period in the usual sense.

## 1. The simultaneous prescription

Fix positive integers $m,k$, any Frobenius flock characteristic set $S$ of a finite matroid, and any finite $L\subseteq S$. Equivalently, $S$ is the set of primes admitting a finite-field solution to a fixed system of integer difference polynomial equations, with the field and its automorphisms existentially chosen [Li, Theorem 1.1]. Choose any positive integer function $g$ on the primes satisfying

$$
 g(p)\mid mp^k,\qquad g(p)=1\ \ (p\in L),\qquad
 \{(p,t):t\ge1,\ g(p)\mid t\}\text{ is computably enumerable}.
$$

**Theorem.** There is a simple 3-connected rank-three matroid $M$ with all the following properties.

1. The linear characteristic set is $L$. The algebraic and Frobenius flock characteristic sets are both $S$ for $M$ and for $M^*$.
2. There are no multilinear representations in characteristic zero. For every prime $p$ and **every** field $K$ of characteristic $p$, the sets $W_K(M)$ and $W_K(M^*)$ have eventual period $g(p)$. The finite exceptional range can be chosen independently of $K$ at that prime.
3. For every entropy alphabet size $q$ of $M$,
   $$
   g(p)\mid v_p(q)\quad\text{for every }p.
   $$
   Conversely this condition suffices if the positive valuations exceed thresholds depending on the individual primes. In particular, for every integer $b>1$, the set of positive $t$ for which $b^t$ is an entropy alphabet size has eventual period
   $$
   \operatorname{lcm}_{p\mid b}\frac{g(p)}{\gcd(g(p),v_p(b))}.
   $$
   Even if one starts with an arbitrary real scale $\lambda>0$ in the entropy identities, necessarily $\lambda=\log q$ for such an integer $q$.

Thus the computable enumerability condition is sharp inside the displayed divisor bound. Indeed if all prime-field width sets have the prescribed eventual periods, enumerate finite matrices over $\mathbb F_p$ and take the running gcd of successful widths. Its positive multiples exhaust exactly the divisibility relation. A scalar representation over some field of characteristic $p$ forces period one there. We make no assertion that all matroids obey the divisor bound.

**Example.** Choose $m=1$, $k=2$, $S=L=\varnothing$, and arbitrary nested computably enumerable sets of primes $B\subseteq A$. Assign period $1$ on $B$, $p$ on $A\setminus B$ and $p^2$ elsewhere. The divisibility table is enumerable by starting with multiples of $p^2$ and adding multiples of $p$ or $1$ on receipt of the corresponding enumeration events. Both tests for a width prime to $p$ and for a width not divisible by $p^2$ can therefore be undecidable on a **single** fixed matroid admitting every positive characteristic. The same two tests on exponents of entropy alphabets $p^t$ have the same answers. Neither the algebraic nor the flock spectrum has to contain any information about the answer. One may equally well set $S$ to all primes.

More generally, for $m=1$ and $L=\varnothing$, any nested c.e. sets $A_1\supseteq\cdots\supseteq A_k$ can be read from a single matroid. Set $h(p)=|\{i:p\in A_i\}|$ and $g(p)=p^{k-h(p)}$. Enumerate multiples of the current power, lowering the exponent once for each newly observed membership. Then $p\in A_i$ exactly when some width is not divisible by $p^{k-i+1}$, since eventually every multiple of $g(p)$ occurs. The same equivalence holds for exponents of entropy alphabet sizes $p^t$.

The variable here is the characteristic, keeping the matroid fixed. For comparison, Yangcheng Li [D] varies the matroid to obtain undecidability of a period at a fixed field. The earlier all-width construction [F] allows every width above one over infinite fields, so its periods carry no such information. The proof below uses the separated gate construction of [F] together with the matrix equations in [G]. Two additional ingredients are a triangular system of difference equations forcing divisibility by $p^k$ and a recovery of group operations from the private gate points.

## 2. The equations

Use signed sums and ordered products, with constants from the integers and unary symbols $\sigma_j$. The field interpretation uses automorphisms of a finite field. In an endomorphism ring interpret a unary symbol as conjugation by an invertible endomorphism. Distinct unary symbols need not commute in the endomorphism interpretation. We will need only matrix lifts in which all the unary operations are the identity.

We use a finite collection of alternatives. Implement them by idempotents $e_b$ summing to one, pairwise orthogonal in both orders. Each variable for alternative $b$ is supported on its corner, $X=e_bXe_b$. In that alternative replace the unit by $e_b$ and require every unary symbol to fix every idempotent. Every matrix solution therefore splits into such alternatives. An empty corner need not satisfy any nonvanishing condition since inverse equations also use its corner unit. On fields precisely one alternative is nonzero.

Write $N=\prod_{p\in L}p$ with empty product one. Use fixed difference equations for $S$ from [Li] with their own operators. The following are the **field alternatives**.

* Allow $Ne_b=0$ as one alternative with no other constraints.
* In a second alternative require $mN$ to be invertible and impose the equations for $S$. Use pairwise commuting $z,w,x_1,\ldots,x_k$ with $w$ invertible and fresh operators $\sigma_0,\ldots,\sigma_k$. Require
  $$
  \Phi_m(z)=0,\qquad \sigma_0(z)=z,\qquad \sigma_0(w)=zw,
  $$
  $$
  \sigma_i(x_i)=x_i+1,\qquad \sigma_i(x_j)=x_j\quad(1\le j<i\le k),
  $$
  where the shift equation holds for every $1\le i\le k$. Here $\Phi_m$ is the cyclotomic polynomial. Express inverses by two polynomial identities. No constraint on $\sigma_i(x_j)$ for $i<j$ is needed.
* For each prime $p\mid m$ outside $L$ use an alternative with $pe_b=0$, the equations for $S$, and $f_p(x)=0$, $\sigma(x)=x^p$ for a fresh operator. Take $f_p$ to be an integer lift of a monic irreducible polynomial of degree $mp^k$ over $\mathbb F_p$.

In finite fields these alternatives realize exactly $S$. For the second, enlarge a solution field to contain a primitive $m$th root $z$. Choose a power $Q_0>1$ of the characteristic fixing $z$ under exponentiation, solve $w^{Q_0-1}=z$ in the algebraic closure, and let $\sigma_0$ be the $Q_0$th power map. Successively for $1\le i\le k$, choose a power $Q_i>1$ of the characteristic whose power map fixes all previously chosen field elements and take a root of $x_i^{Q_i}-x_i=1$. Use the $Q_i$th power map for $\sigma_i$. All data lie in one finite extension and all earlier automorphisms extend by keeping their Frobenius powers. The last alternative likewise uses Frobenius and a root of $f_p$. With every operator the identity, the field alternatives work precisely in $L$, even allowing infinite fields. The second is impossible by the first shift, and a root in the last would have to belong to $\mathbb F_p$.

For a nonzero matrix corner the second alternative excludes characteristic zero by trace of the first shift. In characteristic $p$ extend scalars to the algebraic closure. For each $i$ decompose into simultaneous generalized eigenspaces for the prefix $x_1,\ldots,x_i$. These decompositions successively refine one another by commutativity, starting with the whole space at $i=0$. In each summand at level $i-1$ the conjugator implementing $\sigma_i$ preserves that summand and permutes its level-$i$ pieces by translation of the new eigenvalue by $-1$. Indeed $T x_i T^{-1}=x_i+1$ gives $(x_i-(a-1)I)T=T(x_i-aI)$ for its conjugator $T$. The cycles have length $p$ and equal dimensions along each cycle. Backward induction gives divisibility by $p^{k-i}$ at level $i$, hence by $p^k$ for the whole corner. This argument requires no simultaneous control of the conjugators.

Independently, the joint generalized eigenspaces of $(z,w)$ are permuted under $\sigma_0$ by $(c,d)\mapsto(c,c^{-1}d)$. On each such space the coordinates are scalars plus commuting nilpotents, so the substitution gives the indicated generalized eigenvalues. As $p\nmid m$, each $c$ is primitive of order $m$, and $d\ne0$. Thus $m$ also divides the dimension, giving divisibility by $mp^k$. In the last field alternative Frobenius permutes the roots of $f_p$ transitively with orbit length $mp^k$, giving the same divisibility. In the first alternative $g(p)=1$ already.

### Matrix alternatives

For every $a\mid m$ and $j\in\{0,\dots,k\}$ let
$$
 H_{a,j}=\{p:g(p)\mid a p^j\}.
$$
These are computably enumerable. We use the matrix systems of [G, Sections 7–8, Lemma 8.1 and Proposition 8.2]. For any computably enumerable prime set $H$, the system with acceptance set $H$ and no rejections has the following two properties. Every positive-dimensional solution over any field is in a characteristic belonging to $H$. At every $p\in H$ there are solutions in all sufficiently large sizes over $\mathbb F_p$. Only these two exact statements about integer polynomial systems in noncommuting variables are needed.

Use one alternative for $(a,j)$. With independent variables impose the following:

* the matrix system for $H_{a,j}$;
* $[U,V]Z=1$ with $[U,V]=UV-VU$;
* a full set of $a$-by-$a$ matrix units with diagonal sum one;
* commuting coordinates $D_1,\dots,D_j$ and invertible maps $T_1,\dots,T_j$ satisfying
  $$
  T_iD_\ell T_i^{-1}=D_\ell+\delta_{i\ell}.
  $$
  All these coordinates and maps commute with the matrix units.

Every such alternative is impossible in a field interpreted by scalars. In positive matrix size it requires characteristic $p\in H_{a,j}$ and dimension divisible by $ap^j$. Indeed matrix units give $a$ isomorphic diagonal summands, and on one of them the translations preserve the multiset of simultaneous eigenvalues of the $D_\ell$. Their orbits have size $p^j$.

Conversely over an infinite field of this characteristic every sufficiently large dimension divisible by $ap^j$ works. Use ordinary matrix units on a factor of size $a$ and use diagonal coordinate functions on $\mathbb F_p^j$ and permutation translations on a factor of size $p^j$, repeating as needed. Independently use the accepted system in the full size. A diagonal matrix with distinct entries and a cyclic permutation give an invertible commutator in every size at least two. Take $Z$ to be its inverse. All unary operations can be identities. At each $p$, the divisor $g(p)$ itself has the form $a p^j$ with $a\mid m,\ 0\le j\le k$, even if $p\mid m$. Thus every matrix solution has size divisible by $g(p)$ and all sufficiently large multiples admit solutions over infinite fields of that characteristic.

## 3. A rank-three configuration and the three readings of its labels

We spell out the transfer to distinguish the matrices needed for constructing a representation from the more general ones that a representation might return. Use the construction in [F, Sections 1–3], based on [Li, Sections 6–9], with the ordered syntax of Section 2 in place of the equations in [F, Section 3]. Here are the precise features used.

The gate labels include the unit $u$. The gates are additions $x+y=z$ and ordered products $xy=z$ with the output distinct from each input and neither product input the unit. Put all labels on a line with two more points $U,V$. Each gate has its own private points numbered from zero. The private pairs $01,02,12,03,13,23$ of an addition have respective directions $x,z,V,V,U,y$, meaning the specified point on the common line lies on the line of the pair. For a product the private sets $012,034,13,23,14,24$ have directions $U,V,u,x,y,z$. These lines and the common line give all collinear triples [Li, Lemma 6.1].

In the following construction a separated matrix assignment means all labels and all differences between distinct labels are invertible, and $u=I$.

* Use two triples of new labels for each term, with sums equal to the term. A product uses the nine ordered products between the first triple of its left input and the second of its right input. Signed relations for evaluation and for the original equalities are converted to additions with auxiliary labels as in [Li, Lemmas 8.1–8.3]. In particular for a signed sum $\sum_i\epsilon_i a_i=0$ of length $h$, use $H_i=I_i+\epsilon_i a_i$ (rearranged for negative sign), $I_{i+1}=H_i+P_i$, $T_i=T_{i+1}+P_i$ with $I_h=T_0$, $T_h=I_0$, indices starting at zero. Adding the increments of $I_i+T_i$ recovers the signed sum in every additive group. Use a nonempty tautological relation as well to guarantee an addition.
* For an operator $\sigma_j$ use a single label $J_j$. On a first-triple entry $a$ of its argument, represent its image by a fresh sum $b+b'$ and use three product labels and one addition imposing $J_j a=bJ_j+b'J_j$. Use one such test per entry and operator. Thus in every separated assignment in an endomorphism ring the term sums solve the original equations with $\sigma_j$ interpreted by conjugation by $J_j$. This follows by distributivity, without commutation of the products.
* Mark all labels of the arithmetic construction other than $u$, the $J_j$ and the three product outputs of each operator test. Attach the weight constraints of [F, Section 2] to the marks. Recall that for a mark $r$ these multiply $r$ by a free label, introduce inverses of that label and of the product, and write each of the four as a sum of three terms, each a product of two factors. The power extensions of [Li, Lemma 9.1] constrain those factors to have weight zero. The tropical addition rule of [F, Section 1] bounds the weights of the four labels above by zero and the inverse pairs force equality, giving weight zero to $r$.
* Finally, for every label $s\ne u$ obtained so far, include $sa=b$ and $cs=d$ with fresh private labels $a,b,c,d$ for this step. Do not iterate this operation. It ensures that each old nonunit label occurs in both input roles. These new gates impose no further restriction on the lifts used here. In a separated matrix assignment take each fresh factor to be a new generic scalar multiple of the identity. The separation from its own output uses invertibility of $s-I$. Other differences are invertible generically by varying the new scalar. For scalar or skew monomial lifts use generic nonzero constants in the infinite algebraic closure. For a positive-degree monomial the product retains positive degree and its coefficient depends nontrivially on the new scalar by a Frobenius power or by ordinary multiplication. For a degree-zero monomial the separation from its factor uses $s\ne1$.

For clarity, the extension steps of [F] apply to the present equations for the following reasons.

1. In finite fields with automorphisms the split construction gives distinct skew monomials over the algebraic closure, with the marked labels of degree zero. The operators are implemented by distinct positive Frobenius powers, extending the prescribed automorphisms by adding multiples of the field degree to their exponents. The commutative reading of each ordered term is the field reading. Li's monomial lift, together with [F, Section 2], allows every positive power-extension length. For ordinary scalar lifts in $L$, choose a common positive length divisible by the orders of the finitely many factors used in these lifts before the power extensions, taking one if there are none. These choices are possible over the algebraic closures of finite fields. It follows from [Li, Proposition 7.2(c)] that both the matroid and its dual have algebraic representations at every $p\in S$, and from the scalar construction that there are linear representations at every $p\in L$.
2. Conversely, a flock supplies the weights, coefficients and automorphism of [Li, Proposition 6.4] on the original gates. The marks have weight zero. Thus the three products of each operator test have the same weight, that of $J_j$, and their coefficient equation is precisely the indicated difference test with the automorphism raised to the weight of $J_j$. The signed relations recover a solution in a finite field, so $p\in S$. Flock spectra are invariant under duality, and algebraic representability in positive characteristic implies flock representability [Li, Proposition 2.4 and Lemma 4.4(b)].
3. Matrix lifts need only the identity-operator case in size at least two over infinite fields. The separation proof of [F, Section 3] uses two distinct sets of independent scalar parameters for the two triples. For a term with matrix value $R$, each triple is $aI,bI,R-(a+b)I$. Their top homogeneous parts give nonproportional linear forms within each class, and the ordered products between classes have distinct top parts. This works for repeated terms and arbitrary integer constants by sharing each product label for the same ordered pair. The operator tests then use generic scalar $J_j$ and a split of each image into a new scalar and its difference from the entry. The signed relations use independent scalars for $I_0$ and the $P_i$. The extension lemma of [F, Section 2] works for arbitrary separated matrix values of the marks in size at least two, irrespective of the chosen length. Thus every lift required by the final paragraph of Section 2 exists. For scalar lifts and for matrix lifts the block realization of [F, Section 1] gives the corresponding width.

The monomial and scalar lifts above give lower inclusions. To check the exact matrix converse directly over any field, use row spaces in three blocks of size $d$. On the common line put $U,V$ on the axes, the unit at $(I,I)$, and every label at $(I,s)$. Pair ranks give separation. In each private gate separately take point $0$ as the third axis and normalize the last block of every private row to $I$. For a product normalize the first two blocks of points $1,3$ to $(I,0),(0,-I)$, possible by their directions with $0$ and the direction of $13$. Indeed if the nonzero blocks are $P,Q$, then $Q=-P$ and one common right change of the two axes by $P^{-1}$ suffices. This simultaneously conjugates the labels, which does not affect any gate equality. Points $2,4$ must now have blocks $(x^{-1},0),(0,-y)$ by $23,14$. Direction $24$ gives $z=xy$. For an addition normalize point $1$ to $(I,x)$ by the same freedom. Points $2,3$ must be $(I,z),(0,x)$, and $23$ gives $z=x+y$. These deductions use that a difference on any private pair spans its indicated direction since the pair has rank $2d$. Consequently every representation recovers the matrix system of Section 2 in the same size. This also gives the linear upper inclusion. Algebraic representations in characteristic zero would give linear representations there by differentials, impossible for either dual.

The resulting matroid is simple of rank three. A cover by two lines would have to include the common line and then cover the four private points of an addition by one line, which is impossible. This excludes coloops and rank-two against rank-two separations, proving 3-connectivity. Duality preserves widths by taking the kernel of the concatenation of column frames [F, Section 4].

## 4. Nonlinear entropy models on the same gates

Here is an entropy converse for the common line with private gates, rather than the signed polygons of [G, Sections 12–13]. The extra input roles matter for the argument.

Suppose finite random variables on the matroid have entropy proportional to rank, with positive scale. Pass to their supports. Distinct pairs are independent, and on each collinear triple each pair determines the third. At any supported triple of letters the probability masses therefore satisfy $p_1p_2=p_1p_3=p_2p_3$. Since all pairs occur, the marginals are uniform with a common size on that line. The lines cover the configuration and meet the common line, so the common size is one integer $q>1$. Every rule on such a triple is Latin, that is, bijective in one input when the other is fixed. The letters at $U,V$ and any chosen private point $0$ form independent uniform inputs. Every point is a function of them by equality of the basis and total entropies. Thus the identities of functions below hold on a full Cartesian product.

### A common group for all products

Use one product gate. For independent inputs $a,b,w$ at $U,V,0$ write the letters at $1,3,u$ as $f(a,w),g(b,w),h(a,b)$. At a fixed $w_0$ relabel outputs at $1,3$ so that $f(a,w_0)=a$, $g(b,w_0)=b$. The decoder at the unit is now $h$, so
$$
 h(f(a,w),g(b,w))=h(a,b).
$$
The group of pairs of permutations preserving $h$ acts freely on each input alphabet. Fixing one first letter forces the second permutation to be the identity by Latinness, and then also the first permutation. There are $q$ distinct pairs coming from $w$, so the group has order $q$ and both actions are regular. Label each alphabet by the inverse of the group element taking a chosen origin to its letter. Both actions become simultaneous right multiplication. Write the group as $\Gamma$ and its identity as $1$. Relabel the output of $h$ to obtain $h(a,b)=ab^{-1}$ since the fibres are precisely the simultaneous right orbits.

This fixes the common line inputs once. In every product gate perform the same normalization at its own $w_0$. The permutation pairs preserve the same $h$, so by relabeling the private input the outputs at $1,3$ are $aw,bw$. Write $H_s(a,b)$ for the letter of a label $s$, and $\sim$ for equality up to a bijection of outputs.

In a product gate $xy=z$, normalize the output $F(a,w)$ at point $2$ by $F(1,w)=w$. The inputs $(a,b,w)$ and $(1,bwF(a,w)^{-1},F(a,w))$ agree at $2,3$, so they give equal $H_x$. Latinness forces $wF(a,w)^{-1}$ to be independent of $w$. Hence $F(a,w)=\phi(a)w$ with $\phi$ a permutation fixing $1$, and $H_x\sim\phi(a)b^{-1}$. Similarly point $4$ has output $\psi(b)w$ and $H_y\sim a\psi(b)^{-1}$. The decoder on $24$ is constant under simultaneous right multiplication, giving
$$
 H_z\sim\phi(a)\psi(b)^{-1}.
$$
If two expressions $f(a)g(b)^{-1}$ and $f'(a)g'(b)^{-1}$ with permutations fixing $1$ agree up to output relabeling, the relabeling is a group automorphism postcomposing both inputs. Indeed set each input separately to $1$ and then use the independence of the two factors to obtain the homomorphism law. Since every old nonunit label occurs in both input roles, this comparison makes the two permutations in its respective roles inverse automorphisms. Thus we may use
$$
 H_s(a,b)=aP_s(b)^{-1},\qquad P_u=\mathrm{id}
$$
for automorphisms $P_s$ on all old labels. Setting $b=1$ fixes the output relabeling uniquely. The formula for $H_z$ now gives $P_z=P_x\circ P_y$ on all old product gates.

### The addition gate forces commutativity

For $x+y=z$ write the outputs at $1,3$ as $f(aP_x(b)^{-1},w)$ and $\ell(b,w)$. Normalize $\ell(1,w)=w$ and $f(1,w)=w$. Since $13$ has direction $U$, substituting $b=1$ identifies its decoder and gives
$$
 f(aP_x(b)^{-1},w)=f(a,\ell(b,w)).
$$
Putting $a=1$ and using surjectivity of $P_x$ shows $f(at,w)=f(a,f(t,w))$. Latinness makes this a regular left action. Choose an origin and identify the private alphabet and the two normalized outputs with $\Gamma$ so that $f(a,w)=aw$. The outputs at $1,3$ are now $aP_x(b)^{-1}w$ and $P_x(b)^{-1}w$.

At point $2$ write the output as $g(aP_z(b)^{-1},w)$. The direction of $12$ is $V$. At $b=1$ this implies $g(a,w)$ is a relabeling of $aw$, so normalize it to $aw$. The direction of $23$ is $y$, and $b=1$ identifies the decoder from $H_y$ and point $3$ as group multiplication. Thus
$$
 aP_z(b)^{-1}w=aP_y(b)^{-1}P_x(b)^{-1}w.
$$
We obtain $P_z(b)=P_x(b)P_y(b)$. Because all three maps are homomorphisms, applying this identity to a product $bb'$ shows $P_y(b)$ commutes with $P_x(b')$ for all inputs. Both maps are onto. Hence $\Gamma$ is abelian and every addition gives the ordinary sum in its endomorphism ring.

For each prime $p\mid q$ pass to the sum of the layers
$$
 \bigoplus_{i\ge0}p^i\Gamma_p/p^{i+1}\Gamma_p
$$
of the primary subgroup. The induced map on endomorphisms respects products, sums and unit. It takes every automorphism to an invertible linear map over $\mathbb F_p$. The layer dimensions sum to $v_p(q)$ by telescoping orders. Thus the old gate equations recover the original system with unary symbols acting by conjugation in this dimension. Section 2 forces $g(p)\mid v_p(q)$. The recovery did not assume any linearity of the random variables.

## 5. Descent and sufficiency

Fix a prime $p$. Over any infinite field of this characteristic the construction gives all sufficiently large multiples of $g(p)$. The threshold is uniform there by [G, Proposition 8.2] and the generic lifts. Choose consecutive integers $r,r+1$ large enough that the widths $rg(p),(r+1)g(p)$ both occur. For each width the prescribed ranks form a first-order sentence on the field by minors. It holds over all sufficiently large finite fields of this characteristic, since otherwise a nonprincipal ultraproduct of counterexamples of increasing sizes would be an infinite counterexample by Łoś's theorem.

Choose consecutive extension degrees $a,a+1$ large enough that both widths occur over both extensions of $\mathbb F_p$. Restriction of scalars realizes the four products of a width and an extension degree over $\mathbb F_p$. Their gcd is $g(p)$. Direct sums add widths. Positive sums of finitely many positive integers contain every sufficiently large multiple of their gcd, as is seen after division by the gcd by taking residues modulo the first generator. Thus the prime field itself works for all sufficiently large multiples, and scalar extension preserves the rank table. This proves assertion 2.

Over $\mathbb F_p$, apply a uniform random linear functional to the ordered bases of the representing spaces. Every joint output is uniform on an image of dimension $d r_M(I)$, giving entropy alphabet size $p^d$. Pair independent realizations at each point to multiply alphabet sizes. Together with Section 4 this proves assertion 3, including the formula for $b^t$ by considering each prime of $b$.

**An ineffective transition on a fixed matroid.** Choose $B$ undecidable in the example of Section 1. No total computable function of $p$ bounds, for $p\in B$, the first prime-to-$p$ width over the prime field, or even the first prime-to-$p$ exponent of an arbitrary entropy alphabet $p^t$. For the second assertion, feasibility at fixed alphabet size is decidable here. The uniform supports and the basis argument in Section 4 reduce the question to finitely many tables on $q^3$ equally likely inputs. On each subset of rank $r$ a basis inside it gives $r$ independent uniform variables and determines the others. Thus the exact check is uniformity on $q^r$ outcomes. A bound for either problem would decide $B$ by finite search.

## Sources and scope

* [Li] Yifeng Li, [Frobenius Flock Characteristic Sets of Matroids and Existential Difference Equations](https://hexagonmath.org/pdf/2612.12794v1), especially Theorem 1.1, Propositions 6.4 and 7.2 and Sections 8–9.
* [F] [Arbitrary Frobenius flock spectra with multilinear representations at every width above one](../JointTestsAndRankProfiles/Flocks.md), Sections 1–3, for the weight constraint, separated matrix lifts and gate geometry.
* [G] D. Ganz, [Multilinear Characteristic Sets of Matroids](https://hexagonmath.org/pdf/2612.03102v1), Sections 7–8 for the characteristic-reading systems and Sections 12–13 for the group argument underlying Section 4.
* [D] Yangcheng Li, [Universal Dimension Spectra and Undecidable Periods of Multilinear Matroid Representations](https://hexagonmath.org/pdf/2612.10179v1), Sections 1 and 5.

This is an informal proof relying on the indicated results. The assertion on arbitrary finite entropy models concerns $M$ itself. No closure of entropy representability under matroid duality is used.
