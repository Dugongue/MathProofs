# Finite layers, larger fields and determinant triples

Write $G$ for graph isomorphism and $T,S$ for isomorphism of dense trilinear forms under three independent general or special linear substitutions. The slots are ordered and the dimensions $n_i$ positive. Write $D_F(A,B)$ for the set of determinant triples of all comparisons over $F$, with convention
$$
 B(g_1x,g_2y,g_3z)=A(x,y,z).
$$
Thus $T$ means this set is nonempty and $S$ means it contains $(1,1,1)$. Use deterministic polynomial-time many-one reductions unless a conjunction is specified.

Fix a prime $p$. Write $F=\mathbf F_q$ with $q=p^f$. The degree $f$ may grow. Finite fields have dense irreducible-polynomial presentations over the prime field, so extension degrees are charged. For an extension $E/F$ one can also consider a language with coefficients given in $F$ and witnesses allowed in $E$. This needs no algorithm for arbitrary elements of $E$.

**Results.**

1. For any explicit degree-$d$ finite extension $L/F$, a single translation into cubes over $F$ preserves both decisions when the witness field changes to $L$. It preserves the entire determinant profile on restriction to $F$, up to an invertible monomial coordinate change. The same translation works over the union of the degree-$p^j$ extensions of $L$, and over any enlargement with no further algebraic constants.
2. In the tower $K_q=\bigcup_{j\ge0}\mathbf F_{q^{p^j}}$, allow coefficients in any one explicit finite layer. The infinite-field decision problem and the problem requiring witnesses in the input layer are many-one equivalent, separately for $T$ and for $S$.
3. Over an arbitrary extension $E/F$, even an algebraic closure, finite-field $S$ reduces to a polynomial conjunction of $S$ tests with coefficients in $F$ and witnesses in $E$. Each test asks for just one determinant product on a cube. Finite-field $T$ needs just one ordinary test.

We use the [six-cycle construction, equation (1)](../TensorDeterminantsOnCubes/Cycles.md), the [character separation argument](../TensorDeterminantsOnCubes/Products.md), [fixed-characteristic field transfer for ordinary comparison](../FixedCharacteristicTensorIsomorphism/Proof.md) and the [finite bound for the characteristic-power tower](../IsomorphismAndRestrictedCounts/Tower.md). Requiring the original maps to be rational leaves the auxiliary slot scalars free. Section 2 explains how to descend their determinant contributions.

## 1. Forcing the finite field

Use a system of named spaces, each with one invertible change of basis. Require preservation of the given trilinear form between the two objects. For each original space $V$ of dimension $n$, add the symmetric powers through degree $p$ and the multiplication maps $V\otimes\operatorname{Sym}^{a-1}V\to\operatorname{Sym}^a V$ for $2\le a\le p$. These bilinear maps force the actions, since their values span. Give a new copy of $V$ a linear inclusion into $\operatorname{Sym}^p V$ taking the chosen basis vectors to their pure $p$th powers. The binomial identity forces the new action to be $g^{[p]}$, entrywise powering. The inclusion extends the prescription on the basis by linearity.

Iterate on the new copies, identifying the last copy after $f$ steps with the original by a named identity map. This forces $g^{[q]}=g$. In every extension of $F$ the roots of $X^q-X$ are precisely $F$. Conversely every $F$-comparison extends by the indicated maps. The largest symmetric space has dimension $\binom{n+p-1}{p}$, and there are $O(fp)$ additional maps per original space. All tables have order at most three using duals for output slots. Thus their total dense size is polynomial for fixed $p$.

We recall exactly the six-cycle input used here. For three monomial weights $\chi_i$ in the determinants of named maps, and a positive integer $m$, the compiled cubes have side $N$ divisible by $m$. Over every extension their profile consists of exactly
$$
 (t_i^N\chi_i(g))_{i=1}^3,\qquad t_1t_2t_3=1,
$$
where $g$ ranges over system comparisons. The construction has polynomial cost in the dense system size, $m$ and the sum of absolute weights. In particular ordinary comparison of the output over any extension is equivalent to the original $T$ over $F$.

## 2. Descending the slot scalars

Put $\lambda=\operatorname{lcm}(n_1,n_2,n_3)$. Choose $P\in\operatorname{GL}_3(\mathbf Z)$ with
$$
 (1,1,1)P=(\lambda/n_1,\lambda/n_2,\lambda/n_3).
$$
The row on the right is primitive, since for each prime some $n_i$ attains its largest valuation. Two successive extended gcd operations reduce it to $(1,0,0)$ and do the same for $(1,1,1)$. Composing one operation with the inverse of the other gives polynomially bounded entries, since there are constantly many operations in dimension three and $\lambda\le n_1n_2n_3$. Take $P=I$ for cubes. Matrices act on triples multiplicatively, one monomial per row.

Use the weights $\chi=P(\det g)$ on the three original maps and zero exponents on all auxiliary maps. For $L=\mathbf F_{q^d}$ choose
$$
 m=\lambda d(p+1).
$$
Let $(A',B')$ be the compiled pair. We claim
$$
 D_E(A',B')\cap(F^\times)^3=P D_F(A,B)                       \tag{1}
$$
for $E=L$, for $E=\bigcup_j\mathbf F_{q^{dp^j}}$, or for any field containing $L$ whose algebraic constants over $F$ are contained in that union. The inclusion from right to left uses $t_i=1$.

For the reverse, the original maps are over $F$, so all $t_i^N$ belong to $F^\times$. In particular the $t_i$ are algebraic and lie together in some $\mathbf F_{q^a}$ with $a=dp^j$. Put $M=q-1$, $R=(q^a-1)/M$ and let $R_0$ be the factor of $R$ supported on the primes of $M$, with their full multiplicities. Then
$$
 R_0\mid d(p+1).
$$
Indeed for odd primes $\ell\mid M$, $v_\ell(R)=v_\ell(a)=v_\ell(d)$. This follows by factoring the geometric sum into prime steps. At a step of degree prime to $\ell$ the sum is a unit modulo $\ell$, and at a step of degree $\ell$ the binomial expansion at 1 gives valuation one. If $q$ is odd, odd steps cost nothing at 2. For even $a$ and odd $q$, repeated squaring gives $v_2(R)=v_2(a)+v_2(q+1)-1$ since odd squares are one modulo eight. Here $v_2(q+1)\le v_2(p+1)$ by factoring for odd $f$ and using the same square identity for even $f$.

Project each $t_i$ to the primary factors supported on $M$ in the cyclic group $\mathbf F_{q^a}^\times$, writing the projection as $v_i$. This preserves the product-one relation and $v_i^N=t_i^N$. The order of $v_i$ divides $MR_0$. Hence
$$
 u_i=v_i^{N/\lambda}\in F^\times,\qquad \prod_i u_i=1,\qquad u_i^\lambda=t_i^N.
$$
This is an existence argument and the reduction performs no primary decomposition. Set $s=P^{-1}u$ and $r_i=s_i^{\lambda/n_i}$. Then $\prod_i r_i=\prod_i u_i=1$. The original comparison $(r_i g_i)_i$ is defined over $F$, and
$$
 P\big((\det(r_i g_i))_{i=1}^3\big)=P(\det g)\,u^\lambda.
$$
This gives (1). The adjustment concerns the original comparison, so no change to the auxiliary maps in a fixed compiled witness is required.

As $P$ is invertible, (1) preserves special-linear comparison and any prescribed determinant triple after applying $P$ to the prescription. It does not assert equality of the numbers of witnesses.

## 3. Field presentations and the tower

For an output required explicitly over $L$, an embedding of $F$ into the supplied $L$ can be found deterministically in polynomial time for fixed $p$. The defining polynomial of $F$ splits into distinct linear factors there. To separate its roots use the polynomials
$$
 \operatorname{Tr}_{L/\mathbf F_p}(bX)=\sum_{i=0}^{[L: \mathbf F_p]-1}(bX)^{p^i}
$$
for a prime-field basis of elements $b$. Evaluate modulo the polynomial by successive powering, and split by gcd with each trace polynomial minus each element of $\mathbf F_p$. The trace pairing is nondegenerate, so all distinct roots separate. Sending the field generator to any resulting root suffices. The result is uniform in the two supplied degrees, with no discrete logarithms. The translation of Section 2 itself has coefficients in $F$ and needs only the integer $d$, polynomially bounded in input size.

For the tower let the input layer be $F'=\mathbf F_{q^{p^i}}$. Apply (1) with base $F'$ and $d=1$. This reduces the finite-layer problem to the tower problem without changing the coefficient field. In the reverse direction the [tower theorem](../IsomorphismAndRestrictedCounts/Tower.md) supplies a single explicit finite comparison in extension degree a power of $p$ polynomially bounded in the input length. Its field is again an allowed layer. This proves result 2, including when the tower is enlarged without further algebraic constants. The finite-layer language here takes the layer as part of the input. The reverse reduction can increase it.

## 4. Extensions with arbitrary constants

For completeness we give the separation argument behind result 3. Work on nonempty profiles, which are cosets of subgroups of $(F^\times)^3$. In the determinant coordinates $(x,y,z)=P(\det g)$ use $(x,y,Z)$ with $Z=xyz$ instead. The universal slot scalings $(a,b,(ab)^{-1})$ act with exponent matrix
$$
 \begin{pmatrix}n_1&0\\0&n_2\\-n_3&-n_3\end{pmatrix}
$$
in the original coordinates. In the new coordinates the last row is zero. The upper two rows have full rank and Smith factors $a_1\mid a_2$ with $a_1a_2=\gcd(n_1n_2,n_1n_3,n_2n_3)$ by invariance of the gcd of minors. Thus the group of characters on $(x,y)$ trivial on the scalar image has exponent dividing $b_0=\gcd(a_2,M)$. Here a character takes values in $F^\times$.

Test $Z=1$ first, including to rule out the empty profile. For every prime $\ell\mid b_0$ put $e=v_\ell(M)$ and $s=\ell^{v_\ell(b_0)}$. Test each equation
$$
 Z^\alpha (x^u y^v)^{M/s}=1,\qquad
 0\le u,v<s,\qquad
 \alpha\in\{0\}\cup\{(M/\ell^e)\ell^j:0\le j<e\}.
$$
One may include all displayed choices, since each passes if the identity belongs to the profile. The witnesses in different tests need not coincide. The list is polynomial since $a_2$ is polynomially bounded and only the small integer $b_0$ needs factoring.

If the profile misses the identity, some prime-power-order character is trivial on its direction subgroup and nontrivial on the coset. Project the quotient to a primary cyclic factor detecting the coset and embed this factor into $F^\times$ using its exponent bound $M$. A pure power of $Z$ cannot separate after the first test passes. The remaining two-coordinate part is trivial on universal scalings, hence its prime divides $b_0$ and it has order dividing $s$. Its exponents are multiples of $M/s$. Raising to a power prime to $\ell$ normalizes any nonzero exponent on $Z$ to one of the displayed choices while retaining separation. This proves that some test fails.

For each character $\chi$ reduce its original determinant exponents modulo $M$ and use the base-$p$ digits as weights on the successive Frobenius copies in Section 1. This is valid because the original changes are forced to be over $F$. Only digits through position $f-1$ are needed. Use the three compiled weights $(\chi,1,1)$ and $m=1$. The output product of determinants equals $\chi$. When it equals one a lift with all determinants one is available by taking every $t_i=1$. Thus the product test and $S$ agree over every extension on these outputs. This completes the conjunction reduction. It uses no claim that separate determinant tests pack into a single special-linear instance.

## 5. Consequences for class placements

Consider any class of languages closed downward under deterministic polynomial-time many-one reductions. For a fixed $p$ all finite-field $T$ problems in that characteristic have the same placement, even for the uniform family of supplied fields, by [ordinary field transfer](../FixedCharacteristicTensorIsomorphism/Proof.md). Write $T_p$ for a representative. There is the chain
$$
 G\le_m^p T_p\le_m^p S(F)\le_m^p S(L).
$$
Here the first reduction is the [graph-to-tensor reduction](../UniformTensorIsomorphism/GraphTransport.md). The middle uses field transfer and one unused coordinate per slot. Any ordinary comparison extends to determinant one on the padded spaces, while a padded comparison induces an ordinary comparison on the quotients by the radicals of the forms in each slot. These quotient maps lift by arbitrary ordinary isomorphisms of the original radicals, which have equal dimensions. The last reduction is result 1 for fixed fields $F\subseteq L$.

Consequently the degrees $f$ for which $S(\mathbf F_{p^f})$ belongs to the class form a divisor-closed set. A separation of $S$ from ordinary $T$ in such a class at a single degree propagates to every multiple. In particular the degrees at which $S(\mathbf F_{p^f})$ many-one reduces to $T_p$ are divisor-closed by taking the class of languages many-one reducible to $T_p$. The same deduction works for polynomial-time Turing reducibility using its own downward class.

For the family of input layers in result 2, replacing finite-layer witnesses by tower witnesses leaves all three placements unchanged. Thus any strict difference between these placements holds on one side exactly when it holds on the other. For classes also closed under polynomial conjunctions, result 3 allows the downward inference for $S$ even from a witness field with unrestricted extra constants.

These implications give no descent from $S(L)$ to $S(F)$ for general extensions and no general reduction from $S$ to $T$. A collection of separate reductions for fixed fields does not by itself yield one uniform reduction for fields given as inputs.
