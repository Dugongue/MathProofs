# Finite-point character tests near the minimum degree

Fix $k=\mathbb F_q$, $q>2$, and write $G=\mathrm{GL}_n(k)^3$. On $n$-cubes with the natural action consider **any nonzero function**
$$
 f(gT)=\det(g_1)\det(g_2)\det(g_3)f(T),\qquad f:k^{n^3}\to k .
 \tag{1}
$$
No algebraic equivariance over larger fields is assumed. Let $R$ be its unique reduced polynomial (individual exponents below $q$), and $d$ the total degree of $R$. Put
$$
                \kappa=2+\frac{3}{q-1}.
$$

**Results.**

1. In odd characteristic $d\ge n+(n-1)/\kappa$.
2. In characteristic two, if $d\le n+n/(2\kappa)$, a formal circuit for $R$ must have size
$$
               \exp\left(\Omega_q\left(\frac{\log^2 n}
                                          {(\log\log n)^2}\right)\right).
               \tag{2}
$$
3. Under the same assumptions on $d$ and characteristic as in part 2, bound (2) also holds for a division-free arithmetic circuit computing just the right values on $k$-points under the following restriction. In each monomial of the formal output, at most
$$
                 u=c_q\frac{\log n}{(\log\log n)^2}
                 \tag{3}
$$
distinct variables have exponent at least $q$, with $c_q>0$ sufficiently small. Their locations may differ between monomials. Their exponents can be arbitrarily large, and there are no restrictions on intermediate gates.

The circuit claims use the Hamiltonian-cycle lower bound of [OpenAI, Theorem 1.1](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026) through the characteristic-two projection of [FormalCost](FormalCost.md). The argument applies to every candidate test with (1) in the indicated range, whether or not its values were defined by a mixed discriminant.

## 1. Finding a large isolated matching

Write a monomial in $R$ as a multiset of triples, one triple for each occurrence of a variable. Scaling an individual coordinate of one mode does not change reducedness. By (1) and uniqueness, the degree at **every** index of each monomial with nonzero coefficient is congruent to one modulo $q-1$. Thus every index occurs. Write the total monomial degree as $n+e$ with $e\ge0$.

In one mode the indices of degree greater than one number at most $e/(q-1)$ and use at most $e+e/(q-1)$ occurrences. Delete every edge touching such an index in any mode. The remaining edges are isolated triples, each of multiplicity one. Their number $m$ satisfies
$$
               m\ \ge\ n+e-3e\,q/(q-1)=n-\kappa e .
               \tag{4}
$$

Exchanging two such triples by swapping their endpoints in each mode preserves the monomial. Its coefficient under (1) is multiplied by $(-1)^3$, since permutations preserve reducedness too. In odd characteristic this forbids $m\ge2$, proving the first assertion.

## 2. A block restriction in characteristic two

Choose a monomial with nonzero coefficient and use the $m$ isolated triples from (4). Put all entries meeting both their indices and the remaining indices equal to zero. On this block sum write $S$ for the free cube of side $m$ and $B$ for its complement. The restricted reduced polynomial is reduced in both sets of entries. In its part of degree exactly $m$ in $S$, every monomial on that block is a perfect matching since every index must occur. Permutations of the block in each of the three modes act transitively on these matchings and have determinant one in characteristic two. Hence this part is
$$
                       A(B) I_m(S),
$$
where $I_m$ is (1) of [FormalCost](FormalCost.md). The chosen monomial shows $A\ne0$. It is reduced, so some $B_0$ over $k$ makes it nonzero. This is a nonuniform restriction for a lower bound and does not require finding $B_0$ algorithmically.

If $d\le n+n/(2\kappa)$ then $m\ge n/2$. Set $B=B_0$ and extract the homogeneous degree $m$ component by replacing $S$ by $tS$ and doing truncated polynomial arithmetic through degree $m$ in $t$. A formal circuit of size $s$ for $R$ thus gives a circuit of size $(s+1)n^{O(1)}$ for $I_m$. Its lower bound gives (2).

## 3. Correcting a circuit that only works on finite points

Let $P$ be the formal output. For each of the $n^3$ variables $x$, write $R_x$ for univariate remainder modulo $x^q-x$ and $E_x=R_x-1$, with $1$ the identity operator. These are commuting linear operators. We have the formal identity
$$
          R=\prod_x R_x\,P=
             \sum_{|J|\le\lfloor u\rfloor}\ \prod_{x\in J}E_x\,P,
          \tag{5}
$$
where $J$ runs over subsets of all scalar variables. Indeed every omitted product of the $E_x$ kills each monomial by (3), since at least one selected exponent is below $q$. The left equality follows from uniqueness of the reduced polynomial.

One application of $R_x$ to a circuit output $B$ can be done by univariate interpolation from the $q$ substitutions $x=a\in k$ as
$$
                    \sum_{a\in k} (1-(x-a)^{q-1}) B|_{x=a}.
$$
This agrees with $B$ modulo the monic polynomial $x^q-x$ with the other variables left formal. In particular the cost is independent of the formal degree of $B$.

Consequently an output circuit of size $s$ gives a formal circuit for $R$ of size at most
$$
                (s+1)n^{O_q(1+\lfloor u\rfloor)}
$$
by (5). Choose $c_q$ small compared with the constant in the formal lower bound. This proves part 3.

For example the overlap restriction follows if the output degree is at most $n+b$ and each of its formal monomials involves at least $n-a$ distinct indices in one specified mode, with $a+b\le(q-1)u$. Indeed each variable of exponent at least $q$ adds at least $q-1$ to total degree beyond the number of distinct variables. This covers circuits whose **outputs** transform formally under independent rational diagonal scalings in one mode by the determinant, with $a=0$ and this degree bound, even when the other equivariances hold only pointwise. The condition on reduced degree then follows for large $n$.

The degree bound alone would not justify (5). For example a multiple of a field equation can vanish everywhere on the grid while having many exponents at least $q$ in a single monomial. A product of many field equations provides this example even at total degree at most $n$. The argument gives no lower bound for arbitrary representatives of a finite function.

## 4. What can be tested this way

In both parts 2 and 3 it suffices that **one** reduced monomial has degree at most $n+n/(2\kappa)$. The others may be arbitrarily high, since Section 2 isolates the contribution through the chosen matching. In particular a nonzero value at a diagonal cube with arbitrary nonzero entries suffices. Upon zeroing all off-diagonal variables, the weight conditions force each diagonal exponent to be exactly one in the reduced representative.

In odd characteristic the same observation shows directly that the function vanishes on diagonal cubes for $n\ge2$. This also follows from the sign of a simultaneous transposition. In characteristic two, (1) of [FormalCost](FormalCost.md) is nonzero there. The argument shows the difficulty with replacing that formula by a different low-degree polynomial with the same transformation law and a nonzero diagonal test. It leaves open ordinary TI queries that need not compute such a function, other determinant characters, and the general [special-linear comparison problem](https://arxiv.org/html/2306.03135v2#S1.SS5).
