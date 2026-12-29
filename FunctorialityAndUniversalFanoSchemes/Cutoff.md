# How far must the good Frobenius tests go?

Fix $U=\mathbb G_m/\mathbb F_q$. Use complete characteristic polynomials at individual good closed points, and let the determination degree of a finite family be the least $R$ for which the data at all points of degree at most $R$ distinguish all members up to isomorphism. Write $S$ for the common total geometric Swan conductor in the families below.

**Theorem.** For each of the following sequences of finite families, as $S$ tends to infinity along the sequence, the determination degree lies between
$$
       \log_q S+\log_q\log_q S-O(1)
       \qquad\text{and}\qquad
       2\log_q S+O(1).
$$
The families are the rank-three equal-conductor systems of [the quartic construction](Conductor.md) with $V=1$, the rank-248 adjoint systems of [the exceptional construction](Exceptional.md), and a rank-sixteen cuspidal family contained in the latter construction. In each case there is a subfamily of size exponential in $S$ with identical good data through the indicated lower range. Within each sequence, field, base curve, good open, geometric monodromy type, conductor at each omitted place and incidence host are fixed at each conductor value. The bounds assert logarithmic order, with a factor of two still between the leading constants.

For $\mathrm{GL}_3$ and $\mathrm{GL}_{16}$ this applies unconditionally to cuspidal Satake data by Laurent Lafforgue. For the $G_2$ and $E_8$ cuspidal systems use respectively the conditional realizations stated in the linked proofs. The lower examples agree in the full target conjugacy classes, and the upper tests only need their displayed representations.

The general logarithmic upper-bound method is due to Deligne. See [Esnault and Kerz, Section 5](https://arxiv.org/abs/1208.0128). We give the short estimate appropriate to the families here. The examples exhibit the lower bound under extra restrictions, including geometric irreducibility in ranks three and sixteen.

## 1. A counting bound on the initial measurements

Let $b_R$ be the number of closed points of $U$ of degree at most $R$. Then
$$
                 b_R\le\sum_{i\le R}q^i/i=O_q(q^R/R).
$$
This follows by counting the degree-$i$ geometric points in $\mathbb F_{q^i}$ and splitting the sum at $R/2$. If a family has size at least $\exp(c S)$ and at most a fixed $a>1$ local possibilities at each individual point, at least $\exp(c S)a^{-b_R}$ members give the same initial answers. One can take
$$
     R=\lfloor\log_q S+\log_q\log_q S\rfloor-c_0
$$
for sufficiently large fixed $c_0$. This retains exponentially many members. The local alphabet can vary with the point provided its cardinality is bounded.

For the quartic family take $V=1$, $2+2h<k_0$, and allow every monic $H$ of degree $h$. Here $q=4$, $S=7+6h$, and the number is $4^h$. Take $k_0$ of order $h$ by choosing the first suitable power of four in its definition. The Frobenius permutations lie in the fixed group $A_4$. For the $G_2$ version the parameters are compositions with one fixed map from that group, hence there are at most twelve classes at a point.

For the exceptional family $q=2$, $S=224D-288$. For fixed exponents at most sixteen choices of four signs occur at a point. Each choice gives a single $E_8$ class since it modifies each of the eight fixed $\mathrm{SL}_2$ coordinates by a central element. Use semisimple parts throughout.

For rank sixteen choose a plane meeting the affine basis just in the position of leading degree $D$. Such a plane exists by the bit pattern description in the exceptional proof. Vary only that position. Its tensor of four factors is geometrically irreducible, has finite determinant and Swan $16D$, and gives $2^{(D-7)/2}$ different geometric systems. Distinctness follows from the same sign-coset density argument, applied to one trace monomial. The alphabet at each point has size at most two. These are character twists of one fixed tensor product, so any distinction here concerns linear systems. Their projectivizations agree.

## 2. An upper bound with the same logarithmic scale

Take distinct members $F,G$ of one of the three linear families, each of rank $r$ and pure of weight zero. In these examples each is a direct sum of geometrically irreducible summands, and two summands anywhere in the family are geometrically isomorphic only if already arithmetically isomorphic. For rank three this follows by the odd-power polynomials after the cubic base change. For the tensor products in the exceptional family, distinct supports or highest weights differ on the common kernel of all signs by product monodromy. With the same support a nontrivial difference of signs has an odd pole, so is nontrivial geometrically. The trace on a geometric coset where the signs differ is nonzero somewhere by density. Thus any common constituent has identical arithmetic action up to isomorphism. The same reasoning covers rank sixteen.

For $A,B\in\{F,G\}$ consider $M=A\otimes B^\vee$. Then
$$
 \dim H_c^1(U_{\bar k},M)\le r^2+2r S .
$$
Indeed $H_c^0=0$, the dimension of $H_c^2$ is at most $r^2$, and the Swan conductor of a tensor product is at most the rank of each factor times the conductor of the other, summed in both orders, by the upper break decomposition. Apply Grothendieck–Ogg–Shafarevich. On $H_c^2$ the geometric Frobenius acts by $q$ on each common-constituent pairing by duality and the preceding arithmetic observation. On $H_c^1$ its eigenvalues have absolute value at most $\sqrt q$ by the weight bound. All assertions refer to a fixed complex embedding.

Write $t_A(x,n)$ for the trace at $x\in U(\mathbb F_{q^n})$. Apply the trace formula to the four choices of $M$ and use purity to identify dual traces with complex conjugates. This gives
$$
 \left|\sum_{x\in U(\mathbb F_{q^n})}|t_F(x,n)-t_G(x,n)|^2
       -q^n\sum_W (m_F(W)-m_G(W))^2\right|
         \le 4(r^2+2r S)q^{n/2},
$$
where $m_A(W)$ denotes the geometric constituent multiplicity. The integer sum is positive. Hence if $q^{n/2}>4(r^2+2r S)$, some trace differs. A point rational over the degree-$n$ field comes from a closed point of degree dividing $n$. Its trace here is a power sum determined by the full local polynomial. Thus some closed point of degree at most $n$ distinguishes the systems, proving the upper estimate.

For $G_2$ the degree-seven good polynomial determines the rank-three polynomial by the square formula with constant term one. For $E_8$ the adjoint polynomial is determined by the conjugacy class. These implications are enough for the upper bound on the selected systems. The [orthogonal examples](Excursions.md) illustrate why even all one-place classes need not determine an arbitrary group-valued global parameter.
