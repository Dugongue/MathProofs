# The kernel of passage to all completions on an abelian twist ring

Let $k$ be a number field. Write $R(k)=K_0(\mathrm{Var}_k)$ and $S(k)=R(k)/(\mathbb L)$ with $\mathbb L$ the affine line. Consider extension to the product of the corresponding rings over all completions, allowing omission of any finite set of places.

**Theorem.** For $r\ge2$ put $V=\mathbb F_2^r$. In both rings there is a copy of
$$
T=\mathbb Z[X_a:a\in V]/(X_a^2:a\in V)
$$
on which the kernel is exactly
$$
I=(X_a X_b-X_c X_d:a+b=c+d\ne0).
$$
Each $X_a$ is a difference of abelian varieties of a fixed dimension independent of $k,r$. The possible nilpotence indices of nonzero homogeneous quadratics in $I$ are exactly
$$
3,4,\ldots,2^{r-1}+1.
$$
Thus elements represented using only varieties of one fixed dimension have unbounded nilpotence index in the everywhere-local kernel. Below we also determine the integral obstruction to prescribing their quadratic coefficients at a full set of Frobenius tests.

The ingredients are the square-zero method in motivic rings and restriction of quadratic Artin characters to decomposition groups, a finite case of the reciprocity theme of [*gln*](https://github.com/constantterm/gln). No conjectural reciprocity assertion is used.

## Geometric input

We use [Ganz, Theorem 5.1, Corollary 5.7 and the ideal construction in Sections 2–3](https://hexagonmath.org/pdf/2612.01162v1) as a preprint input. Over $\mathbb Q$ take the pair $A=I_0\otimes_{\mathcal O}B,B$ there with $I_0$ the nonprincipal right ideal. They are geometrically nonisomorphic and
$$
A^2\simeq A\times B\simeq B^2.
$$
The product isomorphisms come from the rank-two module isomorphisms of the construction. Geometric nonisomorphism follows from persistence of the difference. These are the only properties needed. Ganz's Corollaries 4.13 and 5.3 give global precedents for twisting and independent square-zero generators. Here we control simultaneous local identifications.

Base change to $k$. Choose a finite Galois extension $F/\mathbb Q$ containing $k$ and defining all geometric homomorphisms among the two varieties, possible by finite generation. Homomorphisms of abelian varieties do not change under algebraically closed field extension by rigidity.

Choose successively rational primes $p_i$ unramified in $F$, congruent to one modulo eight and modulo every earlier prime, by Dirichlet. Let $K$ be the compositum of the first $r$ fields $\mathbb Q(\sqrt{p_i})$. The square classes are independent and every nontrivial quadratic subfield ramifies at some $p_i$, so $K\cap F=\mathbb Q$. All decomposition groups in $K$ are cyclic. At $p_i$ every other radical splits by reciprocity and Hensel, at two and infinity all split, and elsewhere the extension is unramified. Cyclicity persists over $k$ by restriction.

Identify $V$ with the quadratic characters of $kK/k$, including the trivial one. Put $x_a=[A^a]-[B^a]$ using twists by inversion. Group isomorphisms commute with simultaneous inversion, so the product isomorphisms twist and $x_a^2=0$.

## Independence

Between different labels all homomorphisms over $k$ vanish. An element fixing $F$ can be chosen to give opposite signs on the two labels. On the untwisted Hom group the action is trivial, so descent forces a homomorphism to equal its negative, hence to vanish.

Use the characteristic-zero stable birational measure on $S(k)$ as in Section 2 of the cited preprint. Smooth projective geometrically integral varieties map to stable birational classes in a free abelian group. Stably birational abelian varieties are isomorphic by birational invariance of the Albanese and invariance under products with projective space. In each expanded squarefree monomial every term is a product with at most one factor of each label. An isomorphism, translated to preserve zero, must be block diagonal by Hom vanishing, as must its inverse. It therefore recovers the label set and the choice of factor at each label by geometric nonisomorphism. This separates every term, including the empty product. It proves independence in $S(k)$ and hence in $R(k)$.

## Local tests

At every place there are at most two restricted characters. When there are two, write the restricted labels as $t(a)\in\mathbb F_2$ for a linear functional $t$. A quadratic monomial is zero locally when the restrictions agree. Otherwise it is the product of the two local differences. Thus its image depends only on $t(a+b)$, proving $I$ lies in the kernel. Every cubic belongs to $I$. For distinct $a,b,c$ use
$$
X_a X_b X_c=(X_a X_b-X_c X_{a+b+c})X_c .
$$

Conversely fix any nonzero $t\in V^*$. By Chebotarev for $FK/k$, choose a finite place outside the omissions, split in $F/k$ and with Frobenius $t$ in $kK/k$. These prescriptions are compatible by disjointness. Over the completion the two differences $u,v$ generate a copy of $\mathbb Z[u,v]/(u^2,v^2)$ even modulo the line. Indeed all untwisted homomorphisms are defined locally and the nontrivial unramified sign separates the two labels, so the preceding independence proof applies.

Consequently the constant coefficient of a kernel element is zero. Its linear coefficients sum to zero on each fiber of every nonzero $t$, hence vanish by Fourier inversion on $V$. Let $C_s$ sum the quadratic coefficients over unordered edges $\{a,b\}$ with $a+b=s\ne0$. The coefficient of $uv$ at the chosen places is the vector $HC$ for
$$
H_{ts}=\mathbf 1_{t(s)=1},\qquad t,s\ne0.
$$
In dual coordinates identify indices with nonempty supports. By expanding parity as half of one minus a product of signs,
$$
H=Z\,\operatorname{diag}((-2)^{|J|-1})\,Z^\top,\qquad Z_{T,J}=\mathbf 1_{J\subseteq T}.
$$
Indeed the entry sums $(-2)^{|J|-1}$ over nonempty subsets of the intersection. The inclusion matrix is unitriangular in size order. Thus $HC=0$ forces $C=0$. Within each direction the integral vectors of sum zero are generated by differences of edges, proving the ideal assertion. Since every $C$ is possible, the cokernel of quadratic evaluation is exactly
$$
\bigoplus_{j=2}^r(\mathbb Z/2^{j-1})^{\binom rj}.
$$

## A definite form and the sharp range

For a quadratic $q=\sum_e c_e X_e$ in the kernel, where $X_e$ denotes the endpoint product, sum the coefficients of $q^2$ on squarefree quartics whose labels add to zero. Distinct edges in a common direction are disjoint. Conversely any contributing ordered edge pair has common direction. The sum is therefore
$$
\sum_{s\ne0} C_s^2-\sum_e c_e^2=-\sum_e c_e^2.
$$
This proves the lower bound on the index. The upper bound follows by degree. For every $2\le m\le 2^{r-1}$ take $m$ edges in one direction with weights $1,\ldots,1,1-m$. The weighted quadratic has $m$th power $m!(1-m)$ times the product on their union, and its next power vanishes.

In fact with $\mathfrak m=(X_a:a\in V)$ one has $\mathfrak m I^h=\mathfrak m^{2h+1}$ for every positive $h$. In a squarefree monomial of degree $2h+1$ reserve one label $c$ and pair all other labels. Replace each pair $X_a X_b$ by $X_a X_b-X_c X_{a+b+c}$. The reserved factor kills every correction. The reverse inclusion follows by degree.
