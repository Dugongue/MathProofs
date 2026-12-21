# Exact query complexity of congruence modulo three

**Informal theorem, self-contained proof.** For n >= 1, let E_n(x,y)=[x=y (mod 3)], with 0<=x,y<2^n and 2n separate query bits. Write e(n) for the least nonnegative residue of n-1 modulo 3. Then

    D = s_1 = bs_1 = C_1 = deg_R = 2n,
    deg_F2 = 2n-1,
    s_0 = 2n-e(n),
    bs_0 = C_0 = 2n-[n != 1 (mod 3)].

At an input z, sensitivity counts single-bit flips that change the function. Block sensitivity is the maximum number of pairwise disjoint sets of bits whose simultaneous flips each change it. A certificate is a set of fixed input coordinates that forces the same answer for all completions; its cost is its number of fixed bits. The subscript 0 or 1 denotes the maximum over inputs with that answer. The deterministic decision-tree depth D is the minimum worst-case number of queried bits. Degrees are for the unique multilinear representations over R and F2. No Lean kernel certificate is claimed.

## One side and deterministic depth

At x=y=0, changing any one bit in either word changes x-y by plus or minus 2^i, nonzero modulo 3. This one-input has sensitivity 2n. Since sensitivity is at most block sensitivity, certificate complexity, and deterministic depth, and all are at most 2n, they equal 2n.

## Zero sensitivity

Fix a zero-input with u=x-y in {1,2} modulo 3. At each position i, classify the pair (x_i,y_i). If the bits differ, their local contribution (x_i-y_i)2^i is either +u or -u. In the +u case both single-bit flips change the total by -u and are sensitive. In the -u case neither is sensitive. If the bits agree, the contribution is zero and precisely one flip changes the total by -u, hence is sensitive.

Let p,q,e be the numbers of differing pairs with contributions +u,-u and of equal pairs. Then p+q+e=n and p-q=1 (mod 3). The number of sensitive bits is 2p+e=2n-(2q+e). The congruence implies 2q+e=n-1 (mod 3), so this deficit is at least e(n). Equality is attained by taking q=0, e=e(n), p=n-e(n): at every differing pair choose the orientation contributing +u, and at every equal pair use (0,0). The resulting total is (n-e(n))u=u modulo 3. Thus s_0=2n-e(n).

## Zero block sensitivity and certificates

For n=1 (mod 3), the witness has 2n sensitive singleton blocks; for n=2 (mod 3), it has 2n-1. When n=0 (mod 3), its two equal pairs each have one sensitive and one insensitive bit. The two insensitive flips each change the residue by +u; together they change it by 2u=-u and form one additional sensitive block disjoint from the 2n-2 sensitive singleton blocks. Thus bs_0>=2n-1 when n differs from 1 modulo 3.

Any two free coordinates of a subcube permit all three residues of x-y: each signed flip is a unit modulo 3, and subset sums of two units cover Z/3Z. Thus every zero-certificate fixes at least 2n-1 bits. At a zero-input, all 2n bits must be fixed exactly when every singleton flip changes the answer: if one flip leaves the answer zero, free that bit and fix all others. The sensitivity formula shows that such an all-sensitive zero-input exists exactly when n=1 (mod 3). Hence C_0=2n then and 2n-1 otherwise. Since bs_0<=C_0, the block-sensitivity lower constructions attain equality.

## Degree over the reals

Let zeta be a primitive complex cube root of unity. The root-of-unity filter and the top multilinear coefficient give

    sum_{x=y (mod 3)} (-1)^(|x|+|y|)
      = (1/3) sum_{t=0}^2 product_{i=0}^{n-1}
          (1-zeta^(t*2^i))(1-zeta^(-t*2^i)).

The t=0 term is zero, and each factor for t=1 or 2 equals 3. The sum is 2*3^(n-1), nonzero. Since 2n is even, this is the coefficient of the full 2n-variable monomial, so deg_R=2n.

## Degree over F2

Work temporarily in F4 with primitive cube root omega satisfying omega^2+omega+1=0. The indicator of residue zero is 1+omega^u+omega^(2u). For a nonempty monomial support S, its ANF coefficient is A_S+A_S^2, where A_S is the product of factors 1+omega^(2^i) for selected x_i and 1+omega^(-2^i) for selected y_i. Each factor is omega or omega^2, so this coefficient vanishes exactly when A_S=1. For full support, the two factors at each position multiply to

    (1+omega^(2^i))(1+omega^(-2^i))=1.

Its coefficient is zero. Omitting any one coordinate makes the product the inverse of its nontrivial factor, so that coefficient is one. Thus deg_F2=2n-1.

## Checks and scope

Direct enumeration agrees for s_0 through n=7, C_0 through n=5, and deg_F2 through n=8. These corroborate the proof and are not assumptions. A targeted literature search found no matching full table but does not establish priority.
