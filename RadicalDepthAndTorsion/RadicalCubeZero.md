# Tensor orientation already occurs at radical cube zero

*Research note with an informal proof*

Fix $k=\mathbb F_q$, $m=q-1$. Compare finite-dimensional unital associative algebras with supplied ordered bases. Oriented comparison requires an algebra isomorphism of determinant one. Write $J$ for the Jacobson radical.

**Theorem.** For algebras with $J^3=0$ and quotient $k^s$ with $s\le3+4m$, oriented comparison and special-linear three-tensor isomorphism are equivalent by polynomial-time reductions with a constant number of nonadaptive queries. Ordinary comparison and ordinary tensor isomorphism are likewise equivalent. The constructed algebras have dimension linear in the sum of the tensor side lengths for fixed $q$. They have no radical loops, and their directed graphs of radical generators are acyclic.

For $J^2=0$ with the same bounded split quotient, both comparisons have deterministic polynomial algorithms. Thus cube zero already captures the unrestricted comparison question in this hierarchy. The result does not imply a separation of complexity classes.

This strengthens *Three tensor determinants from one volume condition on associative algebras* by replacing the local rings with a small arrangement of vector spaces. For the ordinary algebra correspondence see [Grochow and Qiao](https://arxiv.org/abs/1907.00309).

## 1. The character tests can be shortened

For nonzero concise trilinear forms in three labeled modes, the set of determinant triples of all comparisons is either empty or a coset $dH$ in $(k^\times)^3$, by composition with automorphisms. It suffices to test whether a desired triple has a value occurring among the comparisons for each character whose exponent in at least one coordinate is $-1$ modulo $m$. There are at most $3m^2$ such tests.

For $m>1$, a point outside a nonempty coset is separated by a character of prime power order $\ell^a$ dividing $m$. Indeed project its class after division by $d$ to a cyclic primary factor of the quotient by $H$ where the result is nontrivial. Embed that factor into $k^\times$. The resulting exponent vector is $(m/\ell^a)v$ with some coordinate of $v$ a unit modulo $\ell^a$. Multiply $v$ by a unit making that coordinate $-1$ and lift modulo $m$ with the coordinate exactly $-1$. Raising this new character to $m/\ell^a$ gives a unit power of the separating character. Consequently the new character also separates the point. An empty comparison fails every test. If $m=1$ ordinary comparison suffices.

Over $\mathbb F_3$ this gives the seven nonconstant characters. Testing all values of the chosen characters recovers the full joint determinant set by the same membership criterion. Testing the three coordinate projections alone would miss, for example, the distinction between the two parity cosets.

## 2. A chain and paired leaves

Permute the labels to put the chosen $-1$ exponent last. Write $X,Y,Z$ for the resulting spaces, $T$ for the form, and $(a,b,c)$ for the determinants of a comparison $T=T'(F,G,H)$. Start with scalar diagonal vertices $0,1,2$. Include arrows $X:0\to1$, $Y:1\to2$, and degree-two space $Z^*:0\to2$. The product is $xy=T(x,y,-)$ and spans $Z^*$ by concision. Products are written in path order. The diagonal idempotents act by the indicated endpoints.

Choose $1\le i,j\le m$. At vertex zero attach $i$ pairs of fresh leaves. For each pair use arrows
$$
 D:s\to0,\qquad C:0\to t
$$
of positive dimensions $d,h$ satisfying
$$
 d\equiv-1,\qquad h\equiv-1-\dim X\pmod m .
$$
Add degree-two spaces $D\otimes X:s\to1$ and $D\otimes C:s\to t$. The products of $D$ with $X$ and its paired $C$ are the tensor products. Products with other leaves are zero.

At vertex two attach $j$ mirrored pairs, with arrows $D:2\to s$, $C:t\to2$, and products into $Y\otimes D:1\to s$ and $C\otimes D:t\to s$. Now use $\dim Y$ in the congruence for $h$. All leaves are distinct. Choose the $d$ values distinct within each side, and likewise the $h$ values, by adding multiples of $m$ with the same choices in the two inputs. All are bounded in terms of $q$.

All other radical products are zero. In particular a product through a degree-two space is zero even if the underlying endpoints would permit a longer path. Associativity follows since both associations of any radical triple vanish and the diagonal actions respect endpoints. The positive-degree part is the radical, since it is nilpotent with quotient $k^{3+2i+2j}$. Its square is exactly the displayed degree-two part. There are no loops or directed cycles.

## 3. Accounting for every isomorphism

Modulo the radical the vertices are permuted. Two labeled systems of orthogonal idempotents $f_v,e_v$ agreeing modulo $J$ can be aligned by the unit $\sum_v e_v f_v$, which is one modulo $J$ and intertwines them. This inner correction has determinant one by the filtration $A,J,J^2,0$. On $J/J^2$ exactly the three core vertices have both incoming and outgoing arrows, and they form a directed chain. The leaves are distinguished by their adjacent core vertex, direction and dimension. Thus the aligned comparison fixes the prescribed vertices.

On the three core blocks the induced maps are $F,G,H^{-\mathsf T}$ with the required tensor comparison, contributing $abc^{-1}$. On a left leaf pair let $u,v$ be the determinants on $D,C$. The actions on the two product blocks are forced by multiplication. The contribution of the four spaces is
$$
 u v\, u^{\dim X}a^d\, u^h v^d
 =a^d u^{1+\dim X+h}v^{1+d}=a^{-1}.
$$
The analogous right contribution is $b^{-1}$. This computes the determinant on the associated graded spaces, hence on the algebra, using identical block orders on the two sides. Conversely every tensor comparison extends using identity maps on the leaf arrows and the forced maps on their products. The complete set of algebra determinants is therefore exactly the set of
$$
 a^{1-i} b^{1-j} c^{-1}
$$
on tensor comparisons. The choices of $i,j$ realize all required residues. A desired determinant on the algebra is tested by changing its target basis by that determinant before asking for an oriented isomorphism.

Ordinary comparison can omit the leaves altogether. For either problem, unequal shapes or unequal corresponding contraction ranks reject. Otherwise remove contraction kernels using adapted bases. Any positive kernel absorbs arbitrary determinants in its mode by scaling one kernel basis vector, and zero kernels require the desired determinant corrected by the ratio of source to target adapted-basis determinants. Enumerate the constant number of compatible quotient triples, taking the disjunction of their character tests. Zero tensors are direct. All queries are determined in advance.

In the reverse direction use $(x,y,f)\mapsto f(xy)$. A comparison gives $P(x)Q(y)=R(xy)$, with third mode $R^{-\mathsf T}$. Put $u=P(1)$ and $v=Q(1)$. Left multiplication by $u$ and right multiplication by $v$ are bijective by this equation, so both are units. Then $\sigma(x)=u^{-1}R(x)v^{-1}$ is an algebra isomorphism with determinant $\det P\det Q/\det R$. A determinant-one triple gives oriented comparison. Conversely take $P=Q=R=\sigma$. This direction uses a single tensor pair.

## 4. The preceding depth

For $J^2=0$, compute the radical and split quotient by [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18) on the regular representation. Lift the quotient coordinate idempotents to a complete orthogonal system. Explicitly a lift $x$ with error $c=x^2-x\in J$ is corrected by $x+(1-2x)c$ since $c^2=0$. Continue in the complementary corner taking the last idempotent to be the remaining identity.

Try each of the boundedly many permutations of vertices and compare dimensions of $e_iJe_j$. This suffices for ordinary comparison since all radical products vanish and block maps are independent. If $J\ne0$, varying a single nonzero block gives every determinant even after allowing for basis changes. If $J=0$, compute the determinant of each vertex permutation in the actual supplied bases. This proves the polynomial bound. In particular determinant-one decision can be easy even on algebras where realizing exactly the allowed maps by an auxiliary structure is expensive.

## 5. Exact counts and the auxiliary symmetries

The same construction permits an exact count comparison. For a given choice of leaves write
$$
 L=q^{\dim J}\prod_{\text{leaf pairs}}
 |\mathrm{GL}_{d}(k)|\,|\mathrm{GL}_{h}(k)|.
$$
The number of algebra isomorphisms of any prescribed determinant $t$ is $L$ times the number of original concise tensor comparisons for which $a^{1-i}b^{1-j}c^{-1}=t$, in the chosen mode order.

Indeed the choices of vertex lifts on the target form a free transitive orbit of $1+J$. Transitivity was shown in §3, and a stabilizer would commute with every vertex idempotent, so its radical component would be a sum of radical loops, all zero. After alignment no arrow has the same ordered endpoints as a degree-two space. Thus there is no shear left from an arrow into a product. Every leaf arrow map is arbitrary invertible and all products are forced. This proves the formula without dividing by a presumed common subgroup of inner and outer symmetries.

For each character used, divide the measured counts by this known factor before comparing different constructions. Summing one normalized table gives the total ordinary tensor count. The supports of the tables determine the joint determinant coset by §1, and every nonempty determinant fiber has equal cardinality by composition. Thus these tables determine every joint count. This is a reconstruction from **oriented** counts. Summing away the determinant first leaves the same normalized number for every choice of leaves, so ordinary counts of just these constructions cannot recover the missing correlation.
