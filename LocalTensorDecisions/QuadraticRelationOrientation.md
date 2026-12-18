# All remaining orientation can be placed on the quadratic relations

*Research note with an informal proof*

Let $k=\mathbb F_q$ and $m=q-1$. For a commutative local algebra of residue field $k$ and radical cube zero put $U=J/J^2$, $W=J^2$, $v=\dim U$, $w=\dim W$, $N=1+v+w$. Denote its space of quadratic relations by
$$
 K=\ker(\mu\colon \operatorname{Sym}^2 U\longrightarrow W).
$$
Use the symmetric quotient, so this definition works also in characteristic two. A comparison is determined up to free shears by an invertible $F:U\to U'$ taking $K$ onto $K'$ under $\operatorname{Sym}^2 F$. Its induced quotient map is $G:W\to W'$.

**Two results.** For the normalized local inputs with $m\mid N$, ordinary decision together with the attainable determinants on $K$ modulo a known scalar subgroup suffices for oriented decision. This leads to a polynomial ordinary-TI oracle algorithm whenever a computable small list of squares spans all but logarithmically many directions of $K$. Separately, unrestricted special-linear TI is equivalent under constant nonadaptive queries to a problem about a single subspace of quadrics: require determinant one only on the relation space, with no condition on $F$ itself. The latter equivalence uses a different dimension adjustment.

## 1. The determinant identity

Choose ordered bases of $U,W,K$. Let $s$ be the determinant of the included basis of $K$ followed by lifts of the basis of $W$, relative to the usual monomial basis of $\operatorname{Sym}^2 U$. Let $b$ be the determinant of the adapted algebra basis $1,U,W$ in the supplied coordinates, choosing arbitrary lifts of $U$. Use primes on the target and put $R=(\operatorname{Sym}^2 F)|_K$. Then
$$
 \det(\text{algebra map})=
 \frac{b'}{b}\frac{s}{s'}\frac{(\det F)^{v+2}}{\det R}.
$$
Indeed $\det(\operatorname{Sym}^2 F)=(\det F)^{v+1}$, as follows on diagonal generators and transvections. The exact sequence expresses the same determinant as $(s'/s)\det R\det G$. The algebra determinant in adapted bases is $\det F\det G$.

Suppose $m\mid N$. Let $H=(k^\times)^{v+2}$. The scalar automorphisms acting by $\lambda$ on $U$ and $\lambda^2$ on $W$ have determinants $\lambda^{v+2w}=\lambda^{-v-2}$, ranging over $H$. Thus for any demand $\delta$ the **exact** test is
$$
 \det R\in\frac{b'}{b}\frac{s}{s'}\delta^{-1}H
$$
for some comparison. No assumption of independence of $\det F$ and $\det R$ is made. Once a comparison passes this test its algebra determinant can be corrected by an actual scalar automorphism. In particular if $\gcd(v+2,m)=1$, ordinary existence alone suffices. Over the ternary field the remaining case is even $v$, when the frame-adjusted orientation is exactly the sign on $K$.

## 2. Using multiplication without reconstructing the mode map

Use the finite solution certificate in [Recovering orientation from small sets defined by multiplication](MultiplicationLoci.md) for $\mu(x^2)=0$ in $U$. If it succeeds, form the polynomial list of the actual squares $x^2$ in the **free symmetric square**, before applying $\mu$. They lie in $K$. Let $L$ denote their span. Assume $\dim K-\dim L=O(\log N)$. This allows $K$ itself to have quadratic dimension.

Maintain the actual product comparison and the action on $\operatorname{Sym}^2 U$ via its defining bilinear product into the free symmetric square. Include $K$ by its inclusion. These are named tensors of order at most three, hence permit ordinary TI queries by the packing in the linked note. Choose a basis of $L$ among the listed squares and test its images one by one among target squares. Then choose images of the remaining basis elements first modulo $L$ and then one lift coordinate at a time. Congruences are imposed by quotient maps, since the entire restriction on $L$ is then fixed. There are polynomially many alternatives at each step. This fixes the map on $K$ without prescribing a map on all of $U$.

For each feasible alternative along one successful path complete a single map on $K$ by the same tests. Comparing its determinant with the main one gives generators for the source determinant image on $K$: each completed alternative supplies the image of a stabilizer-chain transversal, and after all marks the kernel is trivial on $K$. This reasoning only uses existence of lifts, so no oracle witness is needed. Translate the generated subgroup by the main value and test the coset in §1. The same algorithm works without a square list if $\dim K$ itself is logarithmic.

For example in odd characteristic take $K$ spanned by $e_i^2$ for $1\le i\le r<v$. The solutions are the union of the first $r$ coordinate lines, since the other coordinates have square zero and distinct supported coordinates have nonzero cross term. The field equations and these quadrics reduce all monomials to constants or single-variable powers of degree at most $q-1$: the excluded variables vanish by $x^2=0$ and $x^q=x$. Thus a fixed degree certificate succeeds. The squares span $K$, although the vectors miss $v-r$ dimensions of $U$. For $q=3$ take $v$ even and $r$ near $v/2$ with parity chosen so $N=1+v+\binom{v+1}{2}-r$ is even. The scalar subgroup is then trivial and the relation test applies with both $r$ and $v-r$ unbounded.

## 3. A restricted subspace problem of full special-linear degree

Consider the problem of matching two based subspaces $K,K'\subseteq\operatorname{Sym}^2 k^v$ by $\operatorname{Sym}^2 F$, requiring determinant one on the map of subspaces in their given bases. Restrict to $m\mid v+2$ and codimension $O_q(v)$. This problem and unrestricted special-linear tensor isomorphism have the same polynomial-time nonadaptive degree at fixed field, using constantly many queries.

For one direction build the algebra $k\oplus U\oplus(\operatorname{Sym}^2 U/K)$ with the quotient product and zero radical triple products. Here $m\mid N$ is unnecessary. The identity of §1 with $m\mid v+2$ converts the subspace test to one prescribed algebra determinant, hence one special-linear multiplication tensor comparison after adjusting the target basis. This uses $P(x)Q(y)=R_0(xy)$ and the associated algebra map of determinant $\det P\det Q/\det R_0$ as in [One local algebra and one constrained mode suffice](LocalOrientation.md).

Conversely use that note's construction with a modified padding rule. Write $x,y,z$ for the reordered input side lengths. For a character $(a,b,c)\mapsto a^{1-i}b^{1-j}c^{-1}$ the generator dimension before adding extra indices satisfies
$$
 v\equiv x(1-i)+y(1-j)-2(i+j)\pmod m .
$$
Each extra index changes $v$ by $-2$ modulo $m$. For odd $m$ one can always arrange $m\mid v+2$. For even $m$ it suffices to use the tests with $x(1-i)+y(1-j)$ even. We justify that restriction next.

If the ordinary comparison set is nonempty and a given triple is outside it, use a separating prime-power character as in §1 of the local construction. Write its exponent vector as $(m/\ell^a)t$, with $t$ primitive modulo $\ell^a$, and choose its unit coordinate to be the last after reordering. Multiply $t$ by a unit making the last coordinate $-1$. When $\ell$ is odd and $m$ is even, lift its first two coordinates to even integers without changing them modulo $\ell^a$. When $\ell=2$, the separating character is trivial on all scalar symmetries $(\lambda I,\lambda^{-1}I,I)$, giving $xt_1\equiv yt_2\bmod 2^a$. Thus the required parity holds for every lift. Raising the lifted character to $m/\ell^a$ still gives a unit power of the original separating character. Empty comparison sets fail every test, and the family always includes first two exponents zero.

Use at most $m-1$ extra indices, now to obtain $m\mid v+2$. For rectangular inputs the original output dimension $z$ may be as large as $xy$. To guarantee linear codimension, make one further adjustment. Increase one auxiliary dimension $h_t$ by a multiple of $m$ to at least $z$, taking the smallest such increase. This preserves every congruence, every rank separation and the proof of intrinsic recovery in the local construction, which uses only the lower bound on $h_t$. It ensures $v\ge z$ and adds $O_q(z+1)$ product dimensions since $d_t$ stays bounded. Thus the codimension bound holds uniformly. This adjustment is used only for the forward reduction, with no need to enumerate that auxiliary space.

Apply §1 to convert each desired character test on the resulting algebra into a prescribed determinant on its relation space. The relation space has positive dimension, for example it contains all generator basis squares in the model construction. Absorb the prescribed value by a basis change there. Trim contraction kernels and take the constant disjunction over compatible quotient demands as in the linked note. This proves the equivalence. The problem still requires orientation on the relation space. Merely comparing its underlying subspace would discard the condition.


