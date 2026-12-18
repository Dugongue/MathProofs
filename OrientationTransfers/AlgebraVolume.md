# Three tensor determinants from one volume condition on associative algebras

*Research note with an informal proof*

Fix $k=\mathbb F_q$. All spaces have specified ordered bases. An oriented algebra comparison asks whether two unital associative $k$-algebras admit an algebra isomorphism of determinant one on their underlying spaces. The input has no distinguished vertices, subspaces or extra operations.

**Theorem.** Special-linear three-tensor isomorphism and oriented algebra comparison are equivalent by deterministic polynomial-time reductions with a constant number of nonadaptive queries. In the tensor-to-algebra direction it suffices to use algebras of dimension linear in the sum of the three side lengths plus one, with split commutative semisimple quotient of bounded dimension and radical of bounded nilpotence index. Both bounds depend only on $q$. The reverse direction takes one multiplication tensor pair, even for arbitrary unital associative algebras.

The same bounded class with the orientation condition removed is equivalent to ordinary tensor isomorphism. Thus, under polynomial-time Turing reductions, the unresolved comparison of the two tensor problems is exactly the comparison of the two algebra problems on this bounded class. The single volume test is still a restriction on the isomorphism. Ordinary algebra comparison does not supply it.

For the general ordinary tensor and algebra correspondence see [Grochow and Qiao](https://arxiv.org/abs/1907.00309). The issue here is controlling all changes of determinant introduced by auxiliary vertices.

## 1. Multiplication in the reverse direction

For a unital associative algebra write its multiplication tensor as $(x,y,f)\mapsto f(xy)$. Its comparisons correspond to invertible linear triples satisfying $P(x)Q(y)=R(xy)$, where the third tensor map is $R^{-\mathsf T}$. Put $u=P(1),v=Q(1)$. The maps $L_u,R_v$ of left and right multiplication are invertible since $R=L_u Q=R_v P$. Thus $u,v$ are units. Then
$$
 \sigma(x)=u^{-1}R(x)v^{-1},\qquad
 P=L_u\sigma,\quad Q=R_v\sigma,\quad R=L_uR_v\sigma
$$
give a unital algebra isomorphism by substitution. Consequently $\det\sigma=\det P\det Q/\det R$. A determinant-one triple gives determinant-one $\sigma$ and the converse takes $P=Q=R=\sigma$.

A test for any prescribed nonzero algebra determinant reduces to determinant one by changing the target basis with that determinant, expressing its multiplication in the changed basis.

## 2. Why individual character tests suffice

For a concise trilinear form $T$ on $X,Y,Z$, write $\mathcal D$ for the set of determinant triples of comparisons $T=T'(F,G,H)$. Concision means zero contraction kernel in each mode. If nonempty, $\mathcal D$ is a coset of the determinant image of the source stabilizer by composition. Put $m=q-1$. For each character
$$
 \chi(a,b,c)=a^i b^j c^l,\qquad 0\le i,j,l<m,
$$
we construct two algebras whose isomorphism determinants form exactly $\chi(\mathcal D)$. The zero-exponent character tests ordinary existence.

A desired triple $d$ belongs to $\mathcal D$ if and only if $\chi(d)\in\chi(\mathcal D)$ for every such character. Indeed for a point outside a nonempty coset divide by a coset representative and pass to the quotient by the subgroup. Some cyclic factor detects the nonidentity class, and its order divides $m$, so it embeds in $k^\times$. The corresponding character is constant on the coset and different at $d$. This argument is essential because the separate coordinate projections can lose correlations.

Over $\mathbb F_3$ a single prescribed triple needs at most seven nontrivial character tests, since empty sets also fail them. Over general fixed fields testing all values of all characters even recovers the entire joint set with constantly many queries. The algebra witnesses for different tests need not coincide.

## 3. The algebra before balancing

Take an upper triangular algebra $B$ with scalar diagonal vertices $0,1,2$ and off-diagonal blocks
$$
 B_{01}=X,\qquad B_{12}=Y,\qquad B_{02}=Z^* .
$$
Multiply $x y=T(x,y,-)$, and use the evident diagonal actions. Its radical $J$ consists of the off-diagonal blocks. The products span $Z^*$ by concision. The three vertices form a directed chain modulo $J^2$. A vertex-fixing comparison is exactly a tensor comparison, taking the maps $F,G,H^{-\mathsf T}$ on these blocks, with total determinant $ab c^{-1}$ for $(a,b,c)=(\det F,\det G,\det H)$.

To modify this exponent add independent source vertices. Each has a local diagonal algebra $R$ and a block to the old vertices which is a left $R$, right $B$ bimodule. There are no blocks between the new vertices and no incoming blocks from old vertices. The resulting upper triangular algebra is associative by the bimodule law.

For a source start with one of these cyclic right modules, with generator $v$ at the indicated old vertex. Write $N=MJ$ for the part beyond the generator.

| Initial module $M$ | Generator vertex | $N$ | Desired factor |
|---|---:|---|---|
| $e_0B/e_0J^2$ | 0 | $X$ | $a$ |
| $e_1B$ | 1 | $Y$ | $b$ |
| $e_0B$ | 0 | $X\oplus Z^*$ | $ac^{-1}$ |

These exponent vectors generate $(\mathbb Z/m)^3$, so at most $3(m-1)$ sources suffice. The difficulty is that a free change of generator would ordinarily multiply each desired factor by an unwanted power of an arbitrary scalar.

## 4. Cancelling that scalar

Use $R=k[z,w]/(z^L,w^H)$ with $L>H$ distinct multiples of $2m$, choosing distinct products $LH$ among the sources. Let $D=m^2+1$, $H>D$, $L>2mD+1$. Use the same choices in both inputs. These sizes are bounded for fixed $q$.

Write $h=\dim N$ and choose $0\le r<m$ congruent to $-h$ modulo $m$. Take a quotient $P$ of $R$ with surviving monomials $z^i w^j$ for
$$
 0\le j<D,\qquad 0\le i<2m(D-j)+\epsilon_j ,
$$
where $\epsilon_j=1$ on the first $r$ multiples of $m$ starting at zero and is zero elsewhere. The row lengths decrease, so the excluded monomials generate an ideal. Then $\dim P+h\equiv0\bmod m$. Both sums of exponents over surviving monomials vanish modulo $m$. For $z$ use the triangular number for each row of length $2mt$ or $2mt+1$. For $w$ the only exceptional rows have index divisible by $m$. Both sums vanish for the full rectangle of $R$ too.

Replace the generator component $kv$ by $P$, leaving $N$ unchanged. The old idempotents act according to the same vertices. The action of $J$ on $P$ uses the constant term followed by the action on $v$, and on $N$ it is unchanged. Let $R$ act naturally on $P$ and by its residue on $N$. These actions commute. In particular no new generator choice has been marked in the input.

For any vertex-fixing isomorphism the ring comparison on $R$ preserves its maximal ideal filtration. Its linear part sends $w$ to a multiple of $w$, because a nonzero $z$ coefficient would survive as a pure $z^H$ term in the $H$-th power. The two diagonal coefficients are nonzero. On the associated graded monomials the action is triangular within each degree with diagonal entries the corresponding powers of these coefficients. The determinant on $R$ is one by the exponent sums.

The map on $P$ takes $1$ to a unit of $P$ with residue $u\ne0$, since it is a bijection semilinear for the ring comparison and $P$ is cyclic. Its annihilator ideal must therefore be respected. The same triangular calculation on surviving monomials gives determinant $u^{\dim P}$. The action on $N$ is forced by the products of the generator with $J$. It is the transported old action in the table times $u$, hence contributes the desired factor times $u^h$. The unwanted scalar cancels. Conversely every old comparison extends with the identity on each $R$ and $P$ and the indicated maps on $N$.

## 5. Why arbitrary isomorphisms obey the calculation

The radical of the enlarged algebra consists of the old radical, the local maximal ideals and the source bimodules. Its quotient is a product of copies of $k$ and the ideal is nilpotent: a nonzero product can spend at most $L+H-2$ radical steps inside one local ring, cross once and take at most two further old radical steps. Thus the nilpotence bound is uniform in the side lengths.

An isomorphism permutes the vertex idempotents modulo the radical. Two complete orthogonal systems $f_i,e_i$ agreeing there are simultaneously conjugate by the unit $\sum_i e_i f_i$, which is one modulo the radical and intertwines them. This inner correction has determinant one since it acts identically on the successive radical quotients including the semisimple quotient. After alignment, the corner dimensions $LH$ distinguish every source and the old vertices are ordered by the chain in the old subalgebra. Therefore all comparisons have the determinant already calculated. The bases used are concatenations in identical block orders.

Finally, unequal shapes or unequal flattening ranks reject. For equal shapes quotient out the three contraction kernels. In adapted bases a positive kernel permits every determinant by choosing the kernel map freely. At a zero kernel keep the requested determinant adjusted by the source-to-target basis ratio. Test the constant number of compatible quotient triples by §2, accepting any successful triple. Two zero forms compare directly. This gives the stated nonadaptive equivalence without a concision promise on the original tensor inputs.
