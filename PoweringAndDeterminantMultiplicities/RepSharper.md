# Multiplicity comparison at determinant size of order $m^8\log^2 m$

We sharpen the [elementary multiplicity bound](../PaddedMultiplicityComparison/RepMultiplicity.md) by constructing many independent functions at small widths. At heights at least two we use the centered quadratic coefficient as a metric. Two symmetric operators and one vector generate a basis by words of logarithmic length. This allows the higher coefficients to be read with small determinant weight cost.

**Theorem.** There is an absolute constant $C$ with the following property. Let $r\ge16m$, $m\ge1$ and
$$
                      n\ge C r^4\log^2 r .
$$
Let $Z$ be an invariant closed cone of degree-$n$ forms on $n^2$ variables, each equal to $L^{n-m}f$ for some linear form $L$ and degree-$m$ form $f$ using at most $r$ variables. Write $Z'$ for the closure of the restrictions to the first $r+1$ variables. Assume for every $j\ge n$ that
$$
                        \dim \mathbb C[Z']_j\le (j+1)^{4r^2}.
$$
Then $M_Z(\lambda)\le M_{\Omega_n}(\lambda)$ in every degree and partition, with notation as in the [elementary proof](../PaddedMultiplicityComparison/RepMultiplicity.md). More precisely equality with the ambient multiplicity holds on the determinant side for tail area $S\le n$, and if $S>n$ and $M_Z(\lambda)>0$ then the comparison is strict.

This applies to every fixed padded orbit. Indeed the restricted forms in the orbit are obtained from a single form by $r+1$ linear substitutions of linear coordinates, involving $(r+1)^2$ parameters. A coefficient function of degree $j$ has degree $nj$ upon evaluation. Hence for $j\ge n$ the dimension is at most $(nj+1)^{(r+1)^2}\le(j+1)^{4r^2}$. In particular one can take $r=m^2$ for the permanent with $m\ge16$.

We may assume $r$ sufficiently large in the proof, taking a larger $C$ if necessary. For clarity on this reduction, one may replace $r$ by a larger fixed threshold $R$ in the auxiliary constructions only. The original upper bound with $r$ stays in force, using the same first $r+1$ coordinates and padding the partition by zeros. The hypothesis $n\ge C r^4\log^2 r$ with enlarged constant ensures room for this change.

## 1. The upper bound and the width budget

As in [the occurrence proof](../PaddedMultiplicityComparison/RepWeights.md), only weights with tail $\mu$ of height at most $r$ and area $S\le md$ need be treated. Take $S>n$ since smaller tails are handled by the trace argument. Each ambient highest-weight polynomial has a common factor equal to the leading coefficient to power $\max(0,d-S)$. Indeed the total number of factors other than the leading coefficient is at most $S$ in each coefficient monomial. Thus the multiplicity on $Z$ is bounded by the Hilbert function of $Z'$ in degree $\min(d,S)$. If $d<n$, this degree is below the range of the hypothesis, but the Hilbert function is nondecreasing for a nonzero reduced cone. A linear form avoiding all its irreducible components acts injectively. The zero cone is immediate. Hence
$$
                       M_Z(\lambda)\le(S+1)^{4r^2}.                \tag{1}
$$

Use natural logarithms. Set $K=\lceil100r^2\log r\rceil$. For each height $1\le h\le r$ we construct $K$ highest-weight functions with rectangular tails of that height, algebraically independent on a family of determinants with leading coefficient one. Different heights may use different families. Let $B_h$ be the sum of their widths and $D_h$ the sum of their coefficient degrees. We will have
$$
            \sum_h h B_h=O(r^4\log^2 r),\qquad
            \max_h D_h=O(r^3\log^2 r).                              \tag{2}
$$

## 2. A short basis from two operators

Fix $2\le h\le r$. Take coordinates $t,y_1,\ldots,y_h$ and write an input form as
$$
             F=a t^n+\ell(y)t^{n-1}+\cdots .
$$
When $a\ne0$ define $g_j$ by
$$
              a^{-1} F(t-\ell(y)/(na),y)
                    =t^n+\sum_{j=2}^n t^{n-j} g_j(y).
$$
These are unchanged by shearing the $y$ basis vectors by the first basis vector, which amounts to replacing $t$ by $t+L(y)$. The form $a^j g_j$ is polynomial in the coefficients of $F$, homogeneous of degree $j$. Scaling $t$ by $z$ scales $g_j$ by $z^{-j}$.

Use symmetric multilinear tensors for the $g_j$. Let $Q$ be the matrix of $g_2$, and on $\det Q\ne0$ put $P=Q^{-1}$. Contract two of the indices of $g_3$ with $P$ and use another $P$ to raise the last index, obtaining a vector $v$. Contract the entries of $g_4,g_6$ in pairs with copies of $P$ until each has two indices left, then raise one index to obtain endomorphisms $A,B$. At $Q=I_h$ these tensors can prescribe any vector and any two symmetric matrices. Indeed each partial trace map is onto since its dual is multiplication by a power of the nonzero quadratic form. In each degree $3,4,6$ choose a fixed list of monomials mapping onto a basis, using $O(h^2)$ monomials altogether.

There are $h$ fixed words in $A,B$ of length at most $\lceil\log_2 h\rceil$ whose values on $v$ are generically a basis. Take a breadth-first binary tree with $h$ vertices, $v$ the root vector, $A,B$ the symmetric adjacency matrices for left and right edges respectively.
 Use the words along the paths from the root, applied in path order, including the empty word. At maximum possible depth each resulting vector has exactly the prescribed endpoint with coefficient one, since a walk reaching that depth can only move downward. This is triangular when ordered by depth. Denote the vectors by $v_i$.

For any multiset $i_1,\ldots,i_j$ in $[h]$, $j\ge7$, take the scalar
$$
                   g_j(v_{i_1},\ldots,v_{i_j}).
$$
The scalar is invariant under changes in the $y$ coordinates by contraction. It uses $u=O(j\log(2h))$ copies of $P$, with exactly $2u$ lower tensor indices supplied by the $g$'s since all contractions are complete. Multiply it by
$$
                      a^{2hu} (\det Q)^u .
$$
This is a denominator clearing multiplier. Indeed replacing $P$ by $\operatorname{adj}Q$ leaves total tensor index weight $2u+2(h-1)u=2hu$ among the $g$'s. The resulting polynomial is homogeneous of coefficient degree $2hu$. It has weight $2u$ on each $y$ direction by the determinant character, and $2hu(n-1)$ on the $t$ direction. Its invariance under the shear and the upper unitriangular group in the $y$ directions makes it highest weight. It remains highest weight in any larger space.

## 3. Choosing the functions and realizing the tests

For $h=2$ choose $K$ distinct monomials of degrees $7$ through $k_h=O(\sqrt K)$ in the $y$ variables. For $h\ge3$ choose $K$ monomials of degrees $7$ through
$$
                    k_h=O(1+K^{1/3}/h).
$$
Indeed one can use all triples of distinct indices, giving each index a positive exponent between $3$ and $2+\lceil(K/\binom h3)^{1/3}\rceil$. For each chosen monomial use the function in Section 2 with that multiset of indices.

Set $a=1$, $\ell=0$, $Q=I_h$ and use the sparse choices in Section 2 giving the tree basis. In degree $j\ge7$ the chosen evaluations are independent linear forms in the coefficients of $g_j$ since the $v_i$ are a basis. Restriction to a suitable set of standard monomial coordinates keeps them independent by choosing pivot columns. Set the remaining coefficients to zero. Across these degrees we have used only $K$ monomials, regardless of how dense the basis change is.

This family is contained in $\Omega_n$. Indeed every expression $t^n+\sum t^{n-j}c_M M(y)$, with $M$ of degree $j\ge2$, is a size-$n$ determinant when $1+\sum_M(j-1)\le n$. Use the cycles with one common central vertex from [the occurrence proof](../PaddedMultiplicityComparison/RepWeights.md). Here $O(h^2+K k_h)=O(r^3(\log r)^{3/2})$ vertices suffice. The $K$ functions are thus independent on a determinant family, and
$$
                   B_h=O(K k_h\log(2h)),\qquad D_h=hB_h .
$$

For $h=1$ take the degree-two functions with even widths $2,4,\ldots,2K$ in Section 2 of [the elementary multiplicity proof](../PaddedMultiplicityComparison/RepMultiplicity.md). That argument works with these widths directly. The family uses $O(K^2)$ vertices, within the bound on $n$ for large enough $C$. Thus $B_1=O(K^2)$ and $D_1=2K$.

For $h\ge3$ the quantity $hB_h$ is $O(K(r+K^{1/3})\log r)=O(r^3\log^2 r)$, and the height-two contribution is $O(K^{3/2})$. This proves both bounds in (2).

## 4. Finishing the comparison

Take $S_0=C_0 r^4\log^2 r$ with a fixed $C_0$ large enough that
$$
                 \sum hB_h\le S_0/2,\qquad
                 m\max D_h\le S_0/4 .
$$
Take $C\ge C_0$ in the theorem. Fix $C_0$ before choosing the sufficiently large lower cutoff for $r$. For the finite smaller values, enlarge only $C$ as described above. Let $L=\lfloor S/S_0\rfloor\ge1$. Since the column counts $c_h$ of $\mu$ satisfy $\sum h c_h=S$, there exists $h$ with $c_h\ge 2L B_h$. Take the monomials in that height's $K$ functions with all exponents between zero and $L$. Widths are at most $L B_h\le c_h/2$ and degrees at most $L D_h\le d/4$. Some common width has at least
$$
                  \frac{(L+1)^K}{S+1}>(S+1)^{4r^2}
$$
monomials. Indeed $\log(S+1)\le 5\log r+\log(L+1)$ for sufficiently large $r$, and $\log(L+1)\ge\log2$.

Normalize degrees by the leading coefficient, which equals one on the test family. Remove the common rectangular tail from $\mu$. The remaining partition has area at least $S/2$, so the [block construction](../PaddedMultiplicityComparison/RepWeights.md) realizes it in degree at most $3S/r\le3d/16$. Apply this common multiplier, then pad to degree $d$ with the leading coefficient. Independence persists by irreducibility. This strictly exceeds (1), proving the theorem.

In terms of large permanent size $m$ this gives full multiplicity domination once $n\ge C' m^8\log^2 m$. The threshold for occurrence alone in the companion proof is smaller.
