# Determinant signs from coupled scalar equations over extensions

Work over $k=\mathbb F_3$. Suppose an ordinary tensor comparison has named spaces on which the unknown maps $g_i$ are linear over specified fields $E_i=\mathbb F_{3^{e_i}}$ in aligned frames. These may also be simple subquotients of the original spaces, linked by inclusions and quotient arrows. Put $d_i=\det_{E_i}g_i$. We seek a product of their ternary determinant signs
$$
\chi=\prod_i N_{E_i/k}(d_i)^{p_i},\qquad p_i\in\{0,1\},
$$
up to fixed frame corrections. The spaces can be arbitrarily large over their coefficient fields. This includes fixed-sign comparisons but requires no fixed-sign promise.

## Arithmetic closure test

Suppose that for every true transporter the following multiplicative equations hold, indexed by $j$:
$$
\prod_{i,t}\iota_{jit}(d_i)^{m_{jit}}=c_j.
$$
Each equation lives in a finite extension $F_j/k$. The maps $\iota_{jit}:E_i\to F_j$ used in that row are given field embeddings, possibly including different Frobenius twists of the same field. The integer exponents are given in binary. Each right side is either a constant or the multiplier of a field line enforced in the ordinary diagram, possibly formed by products and powers of other line multipliers. All input fields are explicit in ternary bases. The equations may be necessary only. No assertion of independent realizability is needed.

For a field $E$ put $a(E)=v_2(|E|-1)$ and let $U(E)$ be the subgroup of order $2^{a(E)}$. Replace each multiplicative group in the left sides by its subgroup $U$. Call the resulting homomorphism $M$. On $\prod_i U(E_i)$ write $\ell$ for the restriction of $\chi$.

**Theorem.** If $\ell$ vanishes on $\ker M$ in additive sign notation, the requested sign reduces to one ordinary tensor comparison of polynomial size. More generally let $B$ be a chosen set of indices and append to $M$ the individual sign characters for $i\in B$. The same test for the enlarged map gives one ordinary query of size
$$
2^{O(\max_{i\in B}\dim_{E_i}g_i)}\operatorname{poly}(N),
$$
where the maximum of the empty set is zero. Here dimension means the side length of the invertible matrix and $N$ includes the field descriptions. Thus the test can charge only small factors even when the large factors occur to odd multiplicity. No common splitting field is constructed.

**Proof.** The test is deterministic polynomial time. For odd $e$, $a(\mathbb F_{3^e})=1$. For even $e$ it is $2+v_2(e)$ by successive difference of squares. In particular $|U(E)|\le4[E:k]$. One can find its elements by factoring $x^{|U(E)|}-1$ over $E$ in fixed characteristic. Equivalently split the corresponding finite reduced algebra by the joint eigenspaces of multiplication by a basis of its cubing-fixed subspace. This works because the algebra is a product of copies of $E$ and the fixed subspace is a product of copies of $k$. Pick any generator and tabulate these small cyclic groups. Each embedding then gives an explicit cyclic homomorphism on the tables. Integer Smith reduction of this system, including columns for the target moduli, gives generators of the kernel modulo the source moduli. In generator coordinates each norm sign is parity because a generator of the full two-part is a nonsquare. Test the chosen parity sum on the kernel generators.

Retain the original diagram. Introduce a free field-line multiplier $z_i$ for each determinant, and impose the displayed equations **on these new multipliers**, using the actual right sides. On the chosen small indices link the norm sign of $z_i$ to the actual determinant sign. Pin the requested product of norm signs of the $z_i$. If a true transporter has the required sign, its actual determinants supply the auxiliaries. Conversely, for any witness the ratios $z_i/d_i$ solve the homogeneous system. Their two-primary components still solve it, since homomorphisms carry two-parts to two-parts, and have exactly the same signs. They lie in the tested kernel. Hence the sign of the witness on the original spaces is the requested sign. This establishes sufficiency. Failure of the kernel test means only that the scalar equations alone cannot determine the product, since the genuine transporter constraints may impose more relations.

To implement field lines include multiplication by a field basis as fixed operators, forcing arbitrary maps on that vertex to be multiplications. Embeddings are linear arrows and products bilinear arrows. Repeated squaring implements powers, inversion is imposed by product one, and fixed multipliers by vector pins. The field norm uses exponent $(|E|-1)/2$ and the ground-field inclusion. Actual determinants on small factors use successive exterior products over their fields, of total dimension at most $[E:k]2^{\dim_E g}$. Variable lists are packed with projections onto named summands and linear arrows listed by a fixed index space, pinned by a shift and its first vector. Bilinear outputs can be given separate copies tied by identity arrows to their intended spaces. One then uses [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/pdf/2306.03135) for the fixed signature.

## Sources of equations and a twisted cycle

A matched nonsingular pairing between two extension spaces of the same dimension $n$ with a field-line output gives
$$
g_i^t B' g_j^{(3^s)}=c B,
\qquad d_i d_j^{3^s}=c^n\det B/\det B'.
$$
The parentheses indicate entrywise Frobenius. This is a ternary bilinear diagram by using the form $(x,y)\mapsto x^t B y^{(3^s)}$. Different embeddings can be used on the two arguments after extension. More generally any invertible marked map between equal-dimensional tensor words gives an equation by taking determinants. Each occurrence contributes its field twist and the product of the dimensions in all other positions, with a minus sign in the exponent for a dual. Direct sums multiply contributions. Such equations use no large exterior powers.

Consider a connected cycle of these pairings over a common field $E$ of degree $e$. On homogeneous ratios $u_i$ each directed edge gives $u_i=u_j^{-3^s}$, and traversing backwards replaces Frobenius by its inverse. Going around a cycle of length $l$ gives
$$
u=u^{(-1)^l3^S},
$$
where $S$ is the signed sum of the twist indices modulo $e$. Every vertex on a connected graph has the same ratio sign. For odd $l$ and even $e$, a single cycle forces that sign to be positive: $v_2(1+3^S)$ is one or two, strictly below $a(E)$. Thus **every vertex determinant sign** can be queried at polynomial cost, irrespective of dimension, even with moving line multipliers. Merely reducing the pairing equations to signs would leave one free bit. For even $l$ the same conclusion holds if $S$ is odd and $e$ even, or more generally whenever $v_2(1-3^S)<a(E)$, with $v_2(0)=\infty$.

## Breaking an apparent sign ambiguity by changing fields

Let $E/k$ have even degree and $K\subset E$ have odd degree. Suppose an arbitrarily large $E$-linear mode has a determinant relation
$$
d^2=\iota(d_0)c
$$
with $d_0$ the determinant on an arbitrarily large $K$-linear mode and $c$ an accessible field-line multiplier. Such equations arise, for example, from a nonsingular arrow on two copies of the first space compared with the extended second space, with a scalar-output twist. If $a(E)\ge3$, a homogeneous solution satisfies $u^2=\iota(u_0)$ with the two-part of $u_0$ of order at most two. The two-part of $u$ therefore has order at most four, making $u$ a square. Once again the sign on the first mode is forced despite both matrices being large. Taking ground-field norms of the original equation alone loses this information.

The open issue is how to obtain a sufficiently informative collection of scalar equations on general transporter spaces. The criterion is exact for a supplied collection as a system of multiplicative constraints. It does not claim that such constraints describe every fixed-sign instance.
