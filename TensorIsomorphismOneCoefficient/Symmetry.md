# Orbit characters and permutation degrees

## 1. Many nonisomorphic stabilizers with a common orbit character

**Theorem.** For each fixed odd prime $p$, every sufficiently large side $N$ and every finite field $K$, at least

$$
p^{(2/27-o(1))(\log_p N)^3}
$$

absolutely indecomposable tensors of side $N$ have pairwise nonisomorphic GL stabilizers and pairwise nonisomorphic SL stabilizers. All their complex orbit permutation representations are isomorphic for GL, and the same holds for SL. They have full slice rank in every power, subrank at least $N-2$ and one common determinant-one degeneration to the diagonal unit tensor.

GL and SL mean three independent mode actions. The error in the exponent is independent of $K$.

**Encoding groups.** Recall the [two additional coordinates construction](../GraphAndTensorIsomorphismRecovery/Encoding.md) for loopless directed graphs. The transporter consists exactly of simultaneous graph permutations fixing the two added coordinates, times the triples of scalars with product one. It also gives the claimed rank and degeneration properties. For graph groups of odd order every permutation is even. Thus the stabilizers in GL and SL are respectively the direct products of the graph group with $(K^\times)^2$ and with $\mu_N(K)^2$, where $\mu_N(K)=\{x\in K^\times:x^N=1\}$.

For a group $H$ with ordered nonidentity generators $s_1,\ldots,s_d$, take $d$ disjoint layers indexed by $H$. Within layer $i$ give each $x$ the arc to $xs_i$. Between consecutive layers insert directed matching arcs from earlier to later with identical labels. Outdegree one distinguishes the last layer from all preceding layers. Peeling it off recovers all layers. The matchings force a common permutation and the internal arcs make it commute with every right multiplication. It is a left translation, and every left translation works. To pad, use a disjoint directed path of any positive length in vertices, including a singleton. It is pointwise fixed since exactly the original vertices are on directed cycles.

Two groups of the same order and exponent $p$ with the same layer count give the same permutation cycle distribution. Every nonidentity element acts by $p$-cycles on all layers and fixes precisely the padding. Pair elements by cycle type and scalars. Each pair of lifts is conjugate in the ambient product group. In SL a permutation conjugator can have its determinant corrected on a fixed added coordinate. Thus the stabilizers meet every conjugacy class in the same number of elements. For any finite group $G$ and subgroup $A$, the permutation character on $G/A$ at $x$ is $|C_G(x)|\,|x^G\cap A|/|A|$, by counting conjugators. This proves equality of complex orbit representations.

**A pair for all $N\ge57$.** Use $H=C_3^3$ and $H=\mathrm{UT}_3(\mathbb F_3)$, the upper unitriangular group. The latter has exponent three since $(I+M)^3=I+M^3=I$ for strictly upper triangular $M$ of size three. In the first group choose a basis $a,b,c$. In the second choose the elementary generators on positions $12,23$ and their commutator on $13$. Use just two layers with internal arcs for $a,b$, a forward identity matching and a backward matching $x\mapsto xc$ from the second layer to the first. Add one source with arcs to every first-layer vertex. It is the unique vertex of outdegree 27, recovering the layers, and the two matchings force a common permutation commuting with $c$. As before the full group is left translation. Padding by a separate directed path is harmless since the source and its connected component are intrinsic. There are $55$ vertices before padding and the tensor adds two coordinates. The two tensor groups differ by commutativity for either action.

**Large families.** We use the class-two counting idea of [Higman](https://doi.org/10.1112/plms/s3-10.1.24). Put $a=\lfloor2k/3\rfloor$, $b=k-a$, $V=\mathbb F_p^a$, $W=\mathbb F_p^b$. For an alternating bilinear map $B:V\times V\to W$ give $V\times W$ the law

$$
(x,u)(y,v)=(x+y,u+v+B(x,y)/2).
$$

Bilinearity gives associativity, negation gives inversion and the group has exponent $p$. The commutator is $B$. Require that the image spans $W$ and the joint radical is zero. Among the $p^{b\binom a2}$ maps, the fraction failing either test is at most

$$
(p^b-1)p^{-\binom a2}+(p^a-1)p^{-b(a-1)}=o(1).
$$

For the first term fix a nonzero functional killing the image, and for the second fix a nonzero vector in the radical and take it as first basis vector. The constraints are independent in each test.

The center and the derived group now both equal $W$. Even after taking a direct product with an arbitrary abelian group, the quotient by the center and the derived group recover $V,W$ and their commutator map. Isomorphism forces linear equivalence of $B$ in these two spaces. Each orbit contains fewer than $p^{a^2+b^2}$ maps. This leaves at least $p^{2k^3/27-O(k^2)}$ types distinguished even after adjoining the scalar groups. Use the $a$ standard generators from $V$, which generate $W$ as well by commutators. Choose the largest $k$ with $\lfloor 2k/3\rfloor p^k\le N-2$. Then $k=\log_p N-O(\log\log N)$. The layer construction proves the theorem.

**Identical stabilizers.** On $n=N-2\ge2$ vertices put in every forward arc from $i$ to $i+1$ with weight one, give all other forward arcs arbitrary field weights and keep the reverse arcs zero. Reachability recovers the linear order. Thus $q^{(n-1)(n-2)/2}$ different tensors have exactly the scalar kernel as stabilizer and are pairwise inequivalent, even over field extensions.

## 2. Permutation bounds by counting characters

For background on small degrees of classical groups see [Kantor](https://doi.org/10.1016/0021-8693(79)90112-1). We prove lower bounds directly and make no claim of sharpness. Let $D$ be the degree of any faithful permutation representation of the indicated group or its projective image. Each unipotent subgroup used below meets the scalar kernel trivially, so it acts faithfully in either case.

* For $\mathrm{SL}_n(q)$, $n\ge3$, one has $D\ge q^{n-1}$.
* For $\mathrm{Sp}_{2m}(q)$ put $r=m-1\ge1$. Then
  $$
  D\ge\begin{cases}
  q^{2r}+(q-1)q^r/2 & q\text{ odd},\\
  1+(q-1)(q^{2r}-q^r)/2 & q\text{ even}.
  \end{cases}
  $$
* For $\mathrm{SU}_{d+2}(q)$, $d\ge1$, one has
  $$
  D\ge 1+(q-1)q^d+M_d ,
  $$
  where $M_1=(q^2-1)/\gcd(3,q+1)$, $M_2=q^2-1$ and for $d\ge3$
  $$
  M_d=\min\{(q^d-(-1)^d)(q^{d-1}-(-1)^{d-1}),(q-1)q^{d-1}(q^d-(-1)^d)\}.
  $$

Work on the complex permutation space. Restriction to an abelian group decomposes it into character spaces by simultaneous diagonalization. Normalizing elements permute the characters occurring, with multiplicities preserved. There is always at least one trivial character. For the special linear group use the elementary abelian subgroup with arbitrary first row to the right of the diagonal and identity elsewhere. Its nontrivial characters form one orbit under the lower-right special linear group, by transitivity on nonzero vectors and the field trace pairing. Faithfulness proves the bound.

### Two contributions from a Heisenberg group

Suppose a subgroup $U$ has central subgroup $Z=[U,U]$ of order $q$, with $U/Z$ the additive group of a $2s$-dimensional space over $\mathbb F_q$. Suppose the commutator gives a nondegenerate alternating form over that field, identifying $Z$ with its additive group.

The $Z$-fixed space is the permutation representation on the set of $Z$-orbits. Here $U/Z$ acts nontrivially. Otherwise each $U$-orbit would be transitive under $Z$. Any permutation commuting with that transitive abelian group on one orbit acts by a translation, since its value at one point determines it. The action of $U$ on each orbit would then be abelian, contradicting faithfulness on $[U,U]$. Thus this fixed space contains at least the trivial character and one whole normalizer orbit of nontrivial characters of $U/Z$.

Each nontrivial central character occurring contributes at least $q^s$ further dimensions. In its eigenspace choose a common eigenvector for the inverse image of a maximal totally isotropic subspace of dimension $s$, obtained from a symplectic basis. That inverse image is abelian. Translating the eigenvector by representatives of the $q^s$ cosets gives distinct characters on the inverse image, because the difference of two distinct representatives pairs onto all of $Z$ with the isotropic subspace. There is at least one nontrivial central character by faithfulness.

### The symplectic group

Split off a hyperbolic pair $e,f$ with $\omega(e,f)=1$ and let $W$ be its orthogonal complement of dimension $2r$. Use transformations

$$
e\mapsto e,\qquad w\mapsto w-\omega(w,v)e,\qquad f\mapsto f+v+t e
$$

for $v\in W,t\in K$. They preserve the form by pairing the displayed images. Their law is $(v,t)(w,u)=(v+w,t+u+\omega(v,w))$. The embedded $\mathrm{Sp}(W)$ acts on $v$ naturally, and scaling $e,f$ inversely by $a,a^{-1}$ sends $(v,t)$ to $(av,a^2t)$.

In odd characteristic the commutator is $2\omega$. Apply the two contributions with $s=r$ and $Z=\{(0,t)\}$. The nonzero dual vectors form one orbit of size $q^{2r}-1$ under $\mathrm{Sp}(W)$ by extending to symplectic bases. Each nontrivial central character has at least $(q-1)/2$ conjugates. This proves the odd case.

In even characteristic the displayed group is elementary abelian. A character nontrivial on $Z$ has the form

$$
(v,t)\mapsto (-1)^{F(v)+\operatorname{Tr}(bt)},\qquad
F(v+w)=F(v)+F(w)+\operatorname{Tr}(b\omega(v,w)),
$$

where $b\ne0$ and the trace is to $\mathbb F_2$. Every $b\ne0$ occurs since squares exhaust the units. Fix $b$ and one such character. For each $v$ there is a unique $c_v$ with $F(tv)=\operatorname{Tr}(t c_v)$ for all $t$, by additivity on that line. Let $A=q^{2r}$ and $S=\sum_v(-1)^{F(v)}$. Then $S^2=A$, by grouping pairs by their sum and summing the resulting linear character, which is nontrivial for every nonzero sum. Consequently

$$
J=|\{v:c_v=0\}|=q^{-1}(A+(q-1)S)\ge q^{2r-1}-(q-1)q^{r-1}.
$$

Indeed average $(-1)^{F(tv)}$ over $t$ first.

For each line choose $v\ne0$ on it. The symplectic transvections $w\mapsto w+a\omega(w,v)v$ change $F(w)$ by the linear form

$$
\operatorname{Tr}\big((a c_v+\sqrt{ba})\omega(w,v)\big)
$$

using trace invariance under squaring. As $a$ varies this coefficient takes $q$ values when $c_v=0$, otherwise $q/2$ by the kernel of the additive map. The nonzero changes on distinct lines are disjoint by nondegeneracy and the trace pairing. Including the original character yields at least

$$
1+\frac{A-1}{q-1}(q/2-1)+\frac{J-1}{q-1}\frac q2
\ \ge\ (q^{2r}-q^r)/2
$$

characters for each $b$. Adding the trivial character proves the even bound.

### The unitary group

Use a Hermitian form $h$ over $\mathbb F_{q^2}$ linear in the first argument. Split off a hyperbolic pair $e,f$ with $h(e,f)=1$, leaving $W$ of dimension $d$. To recall the elementary basis facts, a nonzero nondegenerate Hermitian space has a vector of nonzero norm by polarization with all field scalars and surjectivity of trace. Scale it to norm one by norm surjectivity and proceed on its perpendicular complement. In dimension at least two the diagonal form has a nonzero isotropic vector by norm surjectivity. Pair it to one with a second vector, making the second isotropic by adding a suitable multiple of the first using trace surjectivity.

Use the same three transformation formulas as in the symplectic case with $h$ in place of $\omega$, now with $t+t^q=-h(v,v)$. Pairing the images proves preservation, and every map is unipotent. The last coordinate of the product is $t+u-h(w,v)$, so the commutator form is $h(v,w)-h(v,w)^q$ in the trace-zero line. It is alternating, bilinear over $\mathbb F_q$, and pairs each nonzero vector onto that line by surjectivity of $z\mapsto z-z^q$ onto it. Thus the two contributions apply with $s=d$.

For any $a\in\mathbb F_{q^2}^\times$, scale $e,f$ by $a,a^{-q}$ and act on $W$ by a unitary $B$ of determinant $a^{q-1}$, available by scaling one orthonormal vector. This normalizing element acts by $(v,t)\mapsto(a^q Bv,a^{q+1}t)$. Hence all $q-1$ nontrivial central characters occur. On $W$ the $\mathbb F_q$-dual can be identified with $W$ for the embedded special unitary group by the commutator form and the absolute trace. For $d=1$ the multiplier on $W$ is $a^{2q-1}$, giving orbit size $M_1$ also on its nonzero character group by the field trace pairing.

For $d\ge2$ the special unitary group is transitive on vectors of each given nonzero norm. Extend to orthogonal bases and correct the determinant on a complementary line. For $d\ge3$ the same holds on nonzero isotropic vectors by extending to hyperbolic pairs and correcting on the complement. There are $q^{d-1}(q^d-(-1)^d)$ vectors of each specified nonzero norm. Indeed the number $A_d$ of norm-one vectors satisfies $A_1=q+1$ and $A_d=(q+1)q^{2d-2}-q A_{d-1}$ by first choosing the first $d-1$ coordinates. Subtraction gives the first term of $M_d$ for the nonzero isotropic count. The second counts all nonisotropic vectors, whose characters form one orbit under the enlarged normalizer because the additional norm multipliers exhaust $\mathbb F_q^\times$ (the dual uses inverse multipliers).

For $d=2$ the unitary group has order $A_2 A_1$ by counting orthonormal bases, so the special unitary group has order $q(q^2-1)$ by determinant surjectivity. A nonzero isotropic vector has stabilizer of order $q$, by the possible additions of a trace-zero multiple of it to its hyperbolic partner. Thus each orbit suffices for $M_2$. This proves all the bounds without classification or a list of exceptions.

### Application to tensors

In dimension $2m+1$ the alternating three-form $\lambda\wedge\omega$, where $\lambda$ is the coordinate on the extra line and $\omega$ a nondegenerate alternating form on its complement, is concise. Contracting a vector gives both its extra component times $\omega$ and the contraction on the complement wedged with $\lambda$, forcing zero kernel. The stabilizer contains $\mathrm{Sp}_{2m}(q)$ acting trivially on the extra line. The argument uses exterior forms also in characteristic two. A nondegenerate Hermitian form over $\mathbb F_{q^2}$, read as an $\mathbb F_q$-bilinear map with two-dimensional output, is concise by nondegeneracy and surjectivity. Its stabilizer contains $\mathrm{SU}_n(q)$ acting simultaneously on the arguments. For the special linear family use an ordinary perfect pairing with contragredient argument maps.

The bounds therefore apply to faithful permutation representations of these stabilizers. They also give examples in the scalar-centroid cubic family of [the triangle construction](Cubes.md) by letting the subgroup act on the three edges of the triangle. Every such edge action satisfying the original bilinear identity extends to an algebra automorphism and hence to a tensor automorphism, faithfully. These conclusions concern representations that retain the subgroup action. Arbitrary reductions of decision problems need not do so.
