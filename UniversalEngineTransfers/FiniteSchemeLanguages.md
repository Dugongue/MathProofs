# Finite schemes determine the field needed for a universal language

Let $k$ be any field. A fixed projective language consists of finitely many projective schemes over $k$ and finitely many closed relations on products of them. Only the conjunction varies. There are no parameters outside this fixed list.

**Theorem.** The following are equivalent.

1. Some fixed projective language represents every finite local $k$-scheme as an entire solution scheme.
2. A fixed language of unary and binary closed relations on projective lines and planes represents every finite $k$-scheme as an entire solution scheme.
3. $k$ is finitely generated over its prime field.

In fact for necessity one can test only split local algebras with radical cube zero and radical square of dimension two, of a single fixed length depending on the characteristic. For sufficiency, given a rank $n$ algebra by its multiplication table with scalar expressions of total length $s$, the conjunction has size $O(s+n^5)$.

For infinite $k$ these conditions are also equivalent to such universality for a **single smooth cubic** and the unlabelled binary intersection test of [Unlabelled plane graphs](UnlabelledPlaneGraphs.md). Its entire scheme of largest planes can be a disjoint union of projective planes. The size bound persists with a constant depending on the fixed language. The dimension of two is sharp by [the binary dimension threshold](BinaryDimensionThreshold.md).

## 1. A local algebra recording one scalar

Choose four distinct positive integers $m_1,\ldots,m_4$ such that in positive characteristic $p$ none of them and also not
$$
                              n=3+\sum_{j=1}^4 m_j
$$
is divisible by $p$. In characteristic zero use $1,2,3,4$. In positive characteristic use $1,1+p,1+2p,1+3p$, adding one to the last entry when $p=7$.

For $\lambda\in k\setminus\{0,1\}$ let $W$ have basis $u,v$, and take a vector space $V$ with four blocks of basis vectors of sizes $m_j$. Form the unital algebra
$$
                              A_\lambda=k\oplus V\oplus W.
$$
All products in $V\oplus W$ vanish except squares of individual basis vectors of $V$. Their values by block are $u,v,u+v,u+\lambda v$. This is associative because every triple product of radical elements is zero. For the radical $\mathfrak n$ we have $\mathfrak n^2=W$ and $\mathfrak n/\mathfrak n^2=V$.

The determinant of the pairing obtained by composing multiplication with a functional on $W$ gives a binary form on $W^*$, intrinsic up to scaling and linear coordinates. In coordinates $a=\ell(u),b=\ell(v)$ it is
$$
                 a^{m_1} b^{m_2} (a+b)^{m_3}(a+\lambda b)^{m_4}.
$$
Its four roots are individually labelled by their multiplicities. In affine coordinate $-a/b$ their ordered values are $0,\infty,1,\lambda$. Thus the distinguished fourth coordinate after normalizing the first three recovers $\lambda$. This uses the multiplication pairing itself and works in characteristic two.

## 2. Descent detects even purely inseparable scalars

Suppose $A_\lambda$ is obtained by extension of scalars from a finite algebra $B$ over a subfield $k_0\subset k$. The algebra $B$ is local, since a product decomposition would persist. Its residue field $E$ embeds in $k$ by the composite $B\to A_\lambda\to k$. If $E/k_0$ had a nontrivial separable part, tensoring that part with $k$ would give a rational factor and a nonzero complementary factor. This decomposition persists in $E\otimes_{k_0}k$, contradicting its being a quotient of the local algebra $A_\lambda$. Thus $E/k_0$ is purely inseparable.

Every composition factor of $B$ is $E$, so $[E:k_0]$ divides $n$. The length choice implies $E=k_0$. Hence the radical and its powers commute with this scalar extension, and the determinant pencil comes from $k_0$.

Each geometric root of the descended pencil is $k_0$-rational. Indeed all separable conjugates of any one root have the same multiplicity, so there can be only one. A nontrivial inseparable degree would divide that multiplicity by the factorization of its minimal polynomial over an algebraic closure, contrary to our choice. Apply this in a projective coordinate where the root is finite. The unique projective transformation normalizing the first three labelled roots is therefore defined over $k_0$, and we obtain $\lambda\in k_0$.

Any fixed finite projective language has models over some field $k_0\subset k$ finitely generated over the prime field, by taking the coefficients of the finitely many defining equations. All conjunction schemes descend to this same field. If one becomes $\operatorname{Spec}A_\lambda$ over $k$, its projective model over $k_0$ is zero-dimensional and hence finite. The argument above gives $\lambda\in k_0$ for every $\lambda\ne0,1$, proving necessity. This excludes even languages of arbitrarily large fixed arities or dimensions over a field that is not finitely generated.

## 3. Exact multiplication with a projective boundary

Now suppose $k$ is finitely generated. Write line coordinates $[a:b]$ for the finite scalar $a/b$ when $b$ is invertible. Consider the homogeneous multiplication relation on three lines
$$
                  [a:b]\cdot[c:d]=[e:g],
                             \qquad acg=bde .
$$
It admits a binary presentation with one additional plane variable $[u_0:u_1:u_2]$, by imposing
$$
                         bu_1=au_0,\qquad du_2=cu_1,\qquad
                         gu_2=eu_0 .
$$
The coefficient matrix has determinant $acg-bde$. Its rank is always at least two since its three nonzero rows are supported on three pairs of coordinates with empty common intersection. On each chart with an invertible two-by-two minor, elimination gives the unique kernel line exactly on the determinant equation. Thus projection is an isomorphism, even at points at infinity.

For addition use a plane $[u:v:w]$ with $bu=aw,\ dv=cw$ and $ew=g(u+v)$. With finite inputs this determines the usual finite sum uniquely. With one infinite input and the other finite it forces infinity at the output, as the two input equations force the plane to the corresponding coordinate point. Only these cases of addition are needed.

Fixed singleton conditions for zero, one and a finite list of field generators suffice to construct all scalars by arithmetic expressions, with negation and inversion of known nonzero values using projective transformations. Each such expression has unique finite values on schemes. A unary test can alternatively be a binary test against a point type.

## 4. Making all coordinates finite by monic equations

Let $A$ be a finite $k$-algebra of rank $n>0$ with basis $e_1=1,e_2,\ldots,e_n$. Use a projective line variable $x_i$ for the value of each $e_i$ and impose $x_1=1$. For each $i$ take the monic characteristic polynomial of multiplication by $e_i$ on $A$. Evaluate it at $x_i$ by Horner's rule starting from one, alternating multiplication by $x_i$ and addition of a known coefficient. Require the last value to be zero.

At a geometric point $x_i=\infty$, the first multiplication gives infinity and every subsequent operation preserves infinity. Indeed multiplication by another infinity is determined by the homogeneous equation in Section 3. This contradicts the zero output. Thus the entire solution scheme lies in the open where every $x_i$ is finite. There all these operations are ordinary polynomial substitutions, with no additional choices.

Impose also the multiplication table
$$
                            x_i x_j=\sum_a c_{ij}^a x_a .
$$
On the finite chart these are exactly the equations representing unital algebra maps from $A$. The monic equations add no scheme conditions by Cayley–Hamilton applied to multiplication and then to the unit. Consequently the entire solution scheme is $\operatorname{Spec}A$. The zero algebra uses a contradictory pair of singleton conditions. This proves sufficiency. In particular there is no need to pass to a larger ground field for the finite-scheme language.

## 5. Size and maps

The multiplication equations have size $O(n^3)$ outside the scalar expressions. For completeness the needed characteristic polynomials can be expressed by polynomial-size arithmetic circuits in every characteristic without adding field constants. For a matrix with leading scalar $a$, remaining block $M$ of size $m$, row $b$ and column $c$, its characteristic polynomial is
$$
              (T-a)\det(TI-M)-b\,\operatorname{adj}(TI-M)c .
$$
This follows by expansion, or by block elimination over $k(T)$. Writing $\det(TI-M)=T^m+d_1T^{m-1}+\cdots+d_m$, the successive matrix coefficients of the adjugate start at $I$ and obey $C_j=MC_{j-1}+d_j I$ for $1\le j<m$, by multiplication with $TI-M$. Accordingly the needed row-column coefficients use the vectors $C_j c$, starting at $c$ and formed by matrix-vector products and scalar additions. Each level costs $O(m^3)$ operations, so one characteristic polynomial costs $O(n^4)$ and all $n$ cost $O(n^5)$. A shared scalar value need only be specified once. This gives the stated bound $O(s+n^5)$, in arithmetic expression size, using a basis containing the unit.

An algebra map between two such tables imposes only linear equations for the images of the basis values. These can be added on the forced finite charts to represent its contravariant scheme map by an actual coordinate projection with unique auxiliary values. In particular finite schemes, maps and their fiber products are accessible with the same language. Over infinite fields [Unlabelled plane graphs](UnlabelledPlaneGraphs.md) implements the language by the stated smooth cubic. $\square$
