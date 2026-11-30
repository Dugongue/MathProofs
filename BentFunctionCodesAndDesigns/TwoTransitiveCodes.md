# Two-transitive codes from projected field multiplication

Let $K=\mathbb F_{2^m}$, $V=K^2$, and $0\ne U\le K$ be an $\ell$-dimensional $\mathbb F_2$-subspace, with $1\le\ell\le m$. Define
$$
 q_u(x,y)=\operatorname{Tr}_{K/\mathbb F_2}(u\,xy),\qquad
 C_U = \operatorname{RM}(1,2m)+\{q_u:u\in U\}.
$$
Choosing an ordered basis of $U$ produces the vectorial map whose components are the corresponding $q_u$. All equivalences below mean ordinary binary coordinate-permutation equivalence. The proofs in this note are mathematical proofs.

## 1. Every parameter pair admits a two-transitive example

For $u\ne0$, the polar form of $q_u$ is
$$
 B_u((x,y),(x',y'))=\operatorname{Tr}_{K/\mathbb F_2}(u(xy'+yx')).
$$
It is nondegenerate. For a nonzero first argument, its determinant pairing onto $K$ is surjective, and the nonzero trace functional remains nonzero after multiplication by $u$. The standard character-sum square verifies bentness directly. For any linear $a:V\to\mathbb F_2$, the square of $\sum_v(-1)^{q_u(v)+a(v)}$ is
$$
 \sum_{h\in V}(-1)^{q_u(h)+a(h)}\sum_{v\in V}(-1)^{B_u(v,h)}=2^{2m}.
$$
Translation adds an affine term to each $q_u$. Every matrix in $\operatorname{SL}_2(K)$ preserves $xy'+yx'$ on the two arguments, so its pullback changes each $q_u$ by an affine function. Thus $V\rtimes\operatorname{SL}_2(K)$ acts by code automorphisms. Any nonzero $v\in K^2$ extends to a determinant-one ordered basis. Mapping two such bases shows that $\operatorname{SL}_2(K)$ is transitive on $V\setminus\{0\}$. Its semidirect product with the translations is two-transitive.

## 2. Exact equivalence classification

For two nonzero subspaces $U,U'\le K$,
$$
 C_U\cong C_{U'}\quad\Longleftrightarrow\quad
 U'=c\,U^{2^j}\quad\text{for some }c\in K^\times,\ 0\le j<m.
$$

Indeed, every word $q_u+a$ with $u\ne0$ and $a$ affine has weight $2^{2m-1}\pm2^{m-1}$. The weight-$2^{2m-1}$ words together with the zero and all-one words recover $\operatorname{RM}(1,2m)$ intrinsically. Any coordinate permutation preserving that subcode is affine. Its coordinate functions are affine because it pulls back each coordinate linear form to an affine word. Translation has no effect on the polar form, so equivalence of the codes is equivalent to congruence of the polar spaces $\{B_u:u\in U\}$ and $\{B_{u'}:u'\in U'\}$. Here equality of polar forms means that the corresponding quadratic functions differ by an affine function.

Choose $a\in U\setminus\{0\}$. Identify a form with the map $V\to V^*$ given by its first argument. For $b\in U$, the relative operator $B_a^{-1}B_b$ is scalar multiplication $M_{b/a}$ on $K^2$. If an invertible binary linear map pulls the polar space for $U'$ back to that for $U$, it takes a suitable $B_{a'}$, $a'\in U'\setminus\{0\}$, back to $B_a$. It conjugates the normalized scalar spaces $M_{U/a}$ and $M_{U'/a'}$. The binary algebras they generate are $M_E$ and $M_{E'}$, with
$$
 E=\mathbb F_2(U/a),\qquad E'=\mathbb F_2(U'/a').
$$
Conjugacy forces equal sizes. Finite fields have a unique subfield of each size, so $E=E'$. The induced field automorphism of $E$ is a Frobenius power and extends to that power on $K$. Consequently $U'/a'$ is a Frobenius image of $U/a$, giving the claimed relation. In the other direction, $ (x,y)\mapsto (c x,y)$ pulls $q_u$ back to $q_{cu}$, and componentwise Frobenius on the domain pulls the coefficients back by its inverse. These permutations preserve the affine part of the code.

The field $E$ above is independent of the choice of $a$. If $a_1\ne0$ is another member of $U$, then $U/a_1=(a/a_1)(U/a)\subseteq E$. The reverse inclusion follows by interchanging $a$ and $a_1$.

## 3. Full automorphism groups and their orders

Normalize $U$ by a scalar to contain $1$, which replaces the code by an equivalent code. Let $E=\mathbb F_2(U)=\mathbb F_{2^d}$ and $s=m/d$. The determinant form traced to $E$,
$$
 \beta((x,y),(x',y'))=\operatorname{Tr}_{K/E}(xy'+yx'),
$$
is nondegenerate alternating and $E$-bilinear, on a space of $E$-dimension $2s$. Nondegeneracy follows from surjectivity of the determinant pairing and of the finite-field trace. By transitivity of trace, $B_u=\operatorname{Tr}_{E/\mathbb F_2}(u\beta)$.

The full group equals $V\rtimes H_U$, where $H_U$ is the following subgroup of the semilinear symplectic similitudes:
$$
 H_U=\{L\in\Gamma\mathrm{Sp}(V,\beta):
  \ \lambda U=\sigma(U)\},
 \qquad \beta(Lv,Lw)=\lambda\,\sigma(\beta(v,w)).
$$
The automorphism $\sigma$ is the semilinearity of $L$ over $E$ and $\lambda\in E^\times$. To prove this, the recovery of the affine code from weights first makes every coordinate automorphism affine. Its linear part stabilizes the polar space. The relative-operator argument shows that it normalizes $M_E$, hence is $\sigma$-semilinear for some $\sigma\in\operatorname{Gal}(E/\mathbb F_2)$. Since it preserves the polar space, $B_1(Lv,Lw)=B_b(v,w)$ for some $b\ne0$ in $U$. Testing this equality on $(t v,w)$ for every $t\in E$ gives
$$
 \operatorname{Tr}_{E/\mathbb F_2}
   (t\,\sigma^{-1}(\beta(Lv,Lw)))
  =\operatorname{Tr}_{E/\mathbb F_2}(t\,b\,\beta(v,w)).
$$
The trace pairing yields $\beta(Lv,Lw)=\sigma(b)\,\sigma(\beta(v,w))$. Conversely a semilinear similitude pulls $B_u$ back to $B_{\sigma^{-1}(\lambda u)}$. Thus it preserves the polar space exactly under the displayed condition.

Every pair $(\lambda,\sigma)$ is realized as the multiplier and semilinearity of a semilinear similitude, by using a symplectic basis and scaling one member of each hyperbolic pair, together with coordinatewise $\sigma$. Each realized pair has $|\operatorname{Sp}_{2s}(2^d)|$ preimages. In particular
$$
 |\operatorname{Aut}(C_U)|=2^{2m}\,|\operatorname{Sp}_{2s}(2^d)|\,
   \#\{(\lambda,\sigma)\in E^\times\times\operatorname{Gal}(E/\mathbb F_2):
                       \lambda U=\sigma(U)\}.
$$
Here $\left|\operatorname{Sp}_{2s}(q)\right|=q^{s^2}\prod_{i=1}^s(q^{2i}-1)$.

## 4. Abundance of two-transitive classes

Let $N(m,\ell)$ count equivalence classes of these projected-multiplication codes. The exact classification identifies it with the number of $\Gamma\mathrm L_1(2^m)$-orbits on the binary $\ell$-subspaces of $K$. Therefore
$$
 N(m,\ell)\ \ge\
   \frac{\genfrac{[}{]}{0pt}{}{m}{\ell}_2}{m(2^m-1)}
   \ \ge\ \frac{2^{\ell(m-\ell)-m}}m .
$$
In the Gaussian product, every factor $(2^m-2^i)/(2^\ell-2^i)$ is at least $2^{m-\ell}$. For each fixed $\ell\ge2$ this lower bound is exponential in $m$. It is compatible with the vanishing fraction of two-transitive bent codes.

Trace orthogonal complement interchanges $\ell$ and $m-\ell$. Indeed $(cU^{2^j})^\perp=c^{-1}(U^\perp)^{2^j}$. This gives $N(m,\ell)=N(m,m-\ell)$ for $1\le\ell<m$ and, in particular, $N(m,1)=N(m,m-1)=1$ whenever both indices are positive. Also $N(m,m)=1$.

## 5. Exact count when $\ell=2$

For $m\ge2$, every normalized two-space is $\langle1,x\rangle_{\mathbb F_2}$ with $x\in X=K\setminus\{0,1\}$. Changing the ordered basis gives the six transformations
$$
 x,\quad x+1,\quad 1/x,\quad x/(x+1),\quad 1/(x+1),\quad (x+1)/x.
$$
They form $S_3$ acting on the projective line and permute $\{0,1,\infty\}$. They commute with Frobenius. Thus equivalence classes are orbits of $S_3\times C_m$ on $X$.

For $0\le j<m$, write $g_j=\gcd(m,j)$ and $n_j=m/g_j$, with $g_0=m$. Define
$$
 T_j=\begin{cases}2^{g_j}&2\mid n_j,\\0&2\nmid n_j,\end{cases}
 \qquad
 P_j=\begin{cases}
  2^{g_j}+1&3\mid n_j,\\
  2&3\nmid n_j\ \text{and both }m,j\text{ are even},\\
  0&\text{otherwise}.
 \end{cases}
$$
Then
$$
 N(m,2)=\frac1{6m}\sum_{j=0}^{m-1}(2^{g_j}-2+3T_j+2P_j).
$$

To verify the fixed-point counts, let $\sigma:x\mapsto x^{2^j}$, with fixed subfield $E_0=\mathbb F_{2^{g_j}}$. The identity Möbius map leaves $2^{g_j}-2$ points of $X$ fixed after composition with $\sigma$. For a transposition use $x\mapsto x+1$. The image of $\sigma-1$ is the trace-zero subspace for $K/E_0$, by inclusion and equality of dimensions. Hence $\sigma(x)+x=1$ has $2^{g_j}$ solutions if $n_j$ is even and none otherwise. Neither $0$ nor $1$ solves the equation.

For a 3-cycle $b$, if $3\nmid n_j$ then any fixed point of $b\sigma$ is fixed by $b^{n_j}$, hence by $b$. Its two geometric fixed points are the roots of $x^2+x+1$, and they are in $X$ and fixed by $\sigma$ exactly when $m,j$ are even. If $3\mid n_j$, lift $b$ to $A\in\operatorname{GL}_2(\mathbb F_2)$ of order 3, and set $\tau(v)=A\sigma(v)$ on $K^2$. Then $\tau^{n_j}=1$. Its fixed vectors span $K^2$ over $K$. Otherwise a nonzero $K$-linear functional $f$ vanishing on their $K$-span would give
$$
 0=f\Bigl(\sum_{i=0}^{n_j-1}\tau^i(a v)\Bigr)
   =\sum_{i=0}^{n_j-1}\sigma^i(a) f(\tau^i(v))
 \quad(a\in K,\ v\in K^2).
$$
The distinct powers of $\sigma$ are $K$-linearly independent as functions. Over the finite field this follows by expressing them as distinct monomials with degrees at most $2^{m-1}<|K|$. Therefore $f(v)=0$ for every $v$, a contradiction. Choosing a $K$-basis among fixed vectors identifies the fixed vector space with $E_0^2$. A fixed projective point has a nonzero representative $v$ such that $\tau(v)=a v$ and $N_{K/E_0}(a)=1$. The image of $z\mapsto z/\sigma(z)$ equals the norm kernel, by inclusion and equality of sizes in the cyclic group $K^\times$. Rescaling gives a fixed representative, and two fixed representatives on the same line differ by a scalar in $E_0^\times$. There are thus $2^{g_j}+1$ fixed projective points. They belong to $X$, since $b\sigma$ permutes $0,1,\infty$ cyclically.

Burnside's lemma now gives the formula, with the multiplicities $1,3,2$ of the Möbius types. For $j=0$ the sum contributes $2^m+O(1)$, and $g_j\le m/2$ for $j\ne0$. Therefore
$$
 N(m,2)=\frac{2^m}{6m}\bigl(1+O(m2^{-m/2})\bigr).
$$

## 6. Typical stabilizers and sharp counts for fixed $\ell\ge3$

Let $Q(m,\ell)=\genfrac{[}{]}{0pt}{}{m}{\ell}_2$. For every fixed $\ell\ge3$,
$$
 N(m,\ell)=\frac{Q(m,\ell)}{m(2^m-1)}
 \left(1+O_\ell\!\left(m\,2^{-(\ell/2-1)m}\right)\right).
$$

For a nonidentity scalar $a\in K^\times$, every $a$-stable binary subspace is linear over $\mathbb F_2(a)$. Consequently its degree $d=[\mathbb F_2(a):\mathbb F_2]$ must divide $\ell$ as well as $m$. There are $O_\ell(1)$ such scalars. The fixed subspaces for each are counted by the corresponding Gaussian coefficient over $\mathbb F_{2^d}$, which is $O_\ell(2^{\ell(m-\ell)/d})$ and hence $O_\ell(2^{\ell(m-\ell)/2})$.

For a map $a\sigma$ with $\sigma\ne1$ and fixed field $\mathbb F_{2^g}$, there are at most $2^{g\ell}$ fixed $\ell$-subspaces. To prove this, for each possible binary matrix of the map in an ordered basis of an invariant subspace, the ordered basis tuples solve a homogeneous semilinear fixed-vector equation on $K^\ell$. The fixed space of any invertible $\sigma$-semilinear map on $K^\ell$ has dimension at most $\ell$ over $\mathbb F_{2^g}$: a shortest $K$-linear relation among fixed vectors that are independent over the fixed field can be normalized at one coefficient, and applying the semilinear map and subtracting shows every coefficient belongs to the fixed field. There are at most $2^{g\ell}$ solutions for each of the $|\operatorname{GL}_\ell(2)|$ matrices, and every invariant $\ell$-subspace contributes exactly that many ordered bases. This proves the count.

Sum the nonidentity fixed-space counts. They contribute at most
$$
 O_\ell(2^{\ell(m-\ell)/2})+m(2^m-1)\,2^{m\ell/2}
$$
to the Burnside sum. Divide by $Q(m,\ell)\ge2^{\ell(m-\ell)}$ for the stated relative error. The same bound shows that the fraction of coefficient subspaces with a nontrivial scalar-Frobenius stabilizer tends to zero. A subspace with trivial stabilizer must have $E=K$. Indeed, after normalizing $U$ to contain 1, a proper $E$ would give a nonidentity Frobenius fixing $U$ pointwise. Both the pre-normalization and post-normalization stabilizers are conjugate. The automorphism formula then shows that the full group for these generic subspaces is $K^2\rtimes\operatorname{SL}_2(K)$.

For $\ell=2$, the exact Burnside calculation gives the analogous generic conclusion. An element $(a,\sigma)$ stabilizing $\langle1,x\rangle_{\mathbb F_2}$ sends $(1,x)$ to $(a,a\sigma(x))$, one of its six ordered binary bases. Taking the ratio identifies its stabilizer with the stabilizer of $x$ under the above Möbius-Frobenius action. The sum of nonidentity fixed-point counts is $O(m2^{m/2})$. Thus all but $O(m2^{-m/2})$ of the ratios give a trivial stabilizer and the same full affine special-linear group.

## 7. A characterization by the algebra of relative operators

Consider any quadratic vectorial bent function with nonzero component polar space $\mathcal B$ on $V=\mathbb F_2^{2m}$. Every nonzero member of $\mathcal B$ is nondegenerate, by the character-sum identity in Section 1. Fix $B_0\in\mathcal B\setminus\{0\}$, and let $R$ be the unital binary algebra in $\operatorname{End}_{\mathbb F_2}(V)$ generated by
$$
 T_B=B_0^{-1} B,\qquad B\in\mathcal B .
$$
This algebra is independent of the chosen $B_0$: changing from $B_0$ to $B_1$ replaces the generating set by $\{T_{B_1}^{-1}T_B\}$, which generates the same algebra. Every invertible matrix in a finite matrix algebra has its inverse in the same algebra by taking a positive power. Applying this both ways proves equality. Congruences of polar spaces therefore conjugate the algebra, and linear code automorphisms normalize it.

If $R$ is a field, the code is equivalent to a projected-multiplication code. Write $E=R$, so that its action makes $V$ an $E$-vector space. Every $T_B$ is self-adjoint for $B_0$ because $B$ is symmetric. Sums and products of these commuting generators remain self-adjoint. Define the $E$-valued form $\beta$ uniquely by
$$
 \operatorname{Tr}_{E/\mathbb F_2}(t\,\beta(v,w))=B_0(tv,w)
 \quad(t\in E).
$$
The trace pairing is nondegenerate. Self-adjointness of $E$ therefore gives $E$-bilinearity, and nondegeneracy follows from that of $B_0$. Also for any $t=b^2\in E$ one has $B_0(tv,v)=B_0(bv,bv)=0$, so $\beta$ is alternating. Hence $\dim_E V=2s$ is even and $[E\colon \mathbb F_2]\mid m$. Embed $E$ into $K=\mathbb F_{2^m}$, and choose an $E$-linear isometry from $\beta$ to the nondegenerate alternating determinant form traced from $K^2$ to $E$. The relative operators form a binary coefficient space $U\le E$, and under this isometry the polar forms become
$$
 B_u((x,y),(x',y'))=\operatorname{Tr}_{K/\mathbb F_2}(u(xy'+yx')),\quad u\in U .
$$
Taking polars identifies quadratic functions modulo affine functions, giving the claimed equivalence of codes. The converse follows from the relative operators in Section 2.

If $R$ is commutative and the code is two-transitive, then $R$ is a field. The affine-code recovery from Section 2 applies to every bent code. For a quadratic code, translations always preserve it, and its linear stabilizer is transitive on $V\setminus\{0\}$ by two-transitivity. The Jacobson radical $J$ of $R$ is characteristic and nilpotent. If $J\ne0$, then $JV$ is a nonzero invariant subspace by faithfulness, and $JV=V$ would imply $J^kV=V$ for all $k$, contradicting nilpotence. Thus $J=0$. A reduced finite commutative algebra is a product of finite fields. If there is more than one factor, its primitive idempotents $e_i$ give a nontrivial direct sum $\bigoplus_i e_iV$, with all summands nonzero by faithfulness. The union of its nonzero summands is invariant under the linear stabilizer and proper in $V\setminus\{0\}$, because a sum of nonzero vectors from two distinct summands lies outside. This contradicts transitivity, so there is one factor.

This yields a complete structural criterion in the commutative case. In particular, for $\ell=2$ one may write the relative space as $\langle I,T\rangle_{\mathbb F_2}$, so $R=\mathbb F_2[T]$ is automatically commutative. A quadratic bent code with $\ell=2$ is two-transitive exactly when the minimal polynomial of $T$ is irreducible.

## 8. Classification for all two-transitive DMT codes

For every $m\ge1$, $1\le\ell\le m$, the number of ordinary equivalence classes of two-transitive DMT codes is
$$
 N(m,\ell)+\mathbf 1_{(m,\ell)=(3,3)}.
$$
For $(m,\ell)\ne(3,3)$ the projected-multiplication family gives all of them. At $(3,3)$, the additional class is the second two-transitive class in Meidl, Polujan and Pott, Remark 2.5, represented by $F_3^3$ of Polujan and Pott, Table A.2. In particular Section 5 counts all two-transitive codes when $\ell=2$.

**Translations in the full group.** Let $n=2m$ and suppose a DMT code $C$ has a two-transitive group $G=\operatorname{Aut}(C)$. Bentness makes the half-weight words and the two constant words exactly $\operatorname{RM}(1,n)$, so $G\le\operatorname{AGL}(n,2)$. A finite two-transitive group has a regular elementary abelian socle or a transitive nonabelian simple socle. For $n\ge4$, a simple socle would have a subgroup of index $2^n$. Guralnick's prime-power-index theorem gives in this even-degree case the alternating socle $A_{2^n}$ or a socle $\operatorname{PSL}_k(q)$ of degree $(q^k-1)/(q-1)$ with $k$ prime. The other entries of the theorem have odd index. The alternating possibility is excluded because the $2$-adic valuation $2^n-2$ of its order is greater than the valuation $n(n+1)/2$ of $\operatorname{AGL}(n,2)$. The projective degree is odd if $q$ is even, or if $q$ and $k$ are both odd. Hence $k=2$, $q=2^n-1$, and for even $n\ge4$ this is a product of coprime factors $2^{n/2}-1$ and $2^{n/2}+1$, both greater than one. It cannot be a prime power. For $n=2$, $\operatorname{AGL}(2,2)\cong S_4$ is solvable. Thus the socle $T'$ is regular elementary abelian in every case.

Let $T$ be the standard translations. For each $u\in V$ write the unique member of $T'$ sending $0$ to $u$ as $v\mapsto u+L_uv$. Commutativity gives $(L_u-I)v=(L_v-I)u$, so $L_u=I$ exactly when $u$ belongs to the common fixed space of the linear parts. The linear parts of $T'$ form a $2$-group acting on $V$. Its number of fixed vectors is even by orbit parity, and includes zero. Hence $T'\cap T$ is nontrivial. The intersection is normal in $G$, and minimal normality of $T'$ gives $T'=T$.

**Quadraticity.** Let $G_0$ be the point stabilizer at zero. It acts transitively on $T\setminus\{1\}$ by conjugation. Let $\rho:T\to\operatorname{GL}(C/\operatorname{RM}(1,n))=\operatorname{GL}_\ell(2)$ be the translation action. Its kernel is $G_0$-invariant, so $\rho$ is either trivial or injective. For $n=2$, $\ell=1$ and the target is trivial. For $n=6$, $\ell\le3$ and the largest target $2$-part has order $8<64=|T|$, so injection is impossible. Otherwise Bang–Zsigmondy supplies a prime $p\mid 2^n-1$ with multiplicative order $\operatorname{ord}_p(2)=n$. Since $G_0$ is transitive on $V\setminus\{0\}$, it contains an element $g$ of order $p$. As $\ell<n$, $p$ does not divide $|\operatorname{GL}_\ell(2)|$, so $g$ acts trivially on the quotient. Compatibility with conjugation gives $\rho(gtg^{-1})=\rho(t)$ for each $t\in T$. If $\rho$ were injective, $g$ would centralize every translation. A linear map centralizing every translation is the identity, a contradiction. Thus $\rho$ is trivial for all $n$. Every first difference of each component therefore belongs to $\operatorname{RM}(1,n)$. In its unique multilinear algebraic normal form, a monomial of degree at least three would produce a monomial of degree at least two in some coordinate difference. Hence every component has degree at most two.

**Field structure outside dimension six.** When $n\ge4$, $n\ne6$, the same element $g$ acts trivially on the quotient and hence fixes every component polar form. Since $g$ has prime order $p$ and $\operatorname{ord}_p(2)=n$, every nontrivial irreducible factor of its minimal polynomial has degree $n$. Its action on $V$ is irreducible. The endomorphism centralizer of $g$ is consequently a field. Each relative operator commutes with $g$ because $g$ fixes $B_0$ and every $B\in\mathcal B$. Thus $R$ is a unital subalgebra of that finite field and is itself a field. Section 7 gives the required form of the code. For $n=2$ the polar dimension is one and $R=\mathbb F_2$. For $n=6$, $\ell=1$ is immediate and $\ell=2$ follows from the commutative case of Section 7.

**Dimension-six exception and independent finite check.** At $n=6,\ell=3$, Polujan and Pott's Theorem IV.8 and Table A.2 give thirteen extended-affine classes, of which exactly the first three are quadratic. Ordinary code equivalence is extended-affine equivalence here because the half-weight words recover the affine subcode. This recovery forces the input permutation to be affine, and the image of the component basis in the quotient by the affine subcode gives the invertible output change and affine correction. The stabilizer orders of the three quadratic classes are $677376,10752,4032$, respectively. As a cross-check independent of the published stabilizer calculations, one can enumerate the $168$ possible invertible transformations of the three-dimensional polar space and all ordered six-tuples of nonzero coordinate images for each. At every new column, check the polar values with the preceding columns, and discard any mismatches. A complete tuple preserving a nondegenerate form is automatically an invertible basis. The numbers of full tuples are $10584,168,63$ respectively, and the orbit sizes of the first nonzero basis vector under these linear groups are $63,56,63$. Adding the $64$ translations gives precisely the reported orders and shows that classes one and three are two-transitive. Class one is the field product by Polujan and Pott's Table IV.2, and class three is the extra example. The orders also match the $[64,10,28]$ codes in DMT Examples 8 and 9.

**Two-transitive numerator.** The exact classification gives
$$
 \#\{\text{two-transitive classes}\}
 \le \genfrac{[}{]}{0pt}{}{m}{\ell}_2+\mathbf 1_{(m,\ell)=(3,3)}
 <4\cdot 2^{\ell(m-\ell)}+1 .
$$
The Gaussian product upper bound follows from
$\prod_{j=1}^\ell(1-2^{-j})>1/4$, using the first factor and the estimate
$\prod_{j=2}^\ell(1-2^{-j})\ge1-\sum_{j=2}^\ell 2^{-j}>1/2$.
This is uniformly $2^{O(m^2)}$. In particular, for $\ell=m$ there is exactly one two-transitive class except that $m=3$ has two. For $\ell=m-1\ge1$ there is exactly one class. Every classification and count transfers to the corresponding minimum-weight designs by DMT Theorem 13 and Corollary 14.

## Relation to the cited paper

Ding, Munemasa and Tonchev state the vanishing proportion of two-transitive codes in Conjecture 17 and give the exact Boolean case in Theorem 18. The projected-multiplication family and the published six-variable exception exhaust the two-transitive codes by Section 8. Through their Theorem 13 and Corollary 14 all equivalence, enumeration and automorphism conclusions transfer to the minimum-weight support designs.

- [Ding, Munemasa and Tonchev, Bent Vectorial Functions, Codes and Designs](https://arxiv.org/abs/1808.08487)
- [Meidl, Polujan and Pott, Linear codes and incidence structures of bent functions and their generalizations](https://www.sciencedirect.com/science/article/pii/S0012365X22003636)

- [Guralnick, Subgroups of prime power index in a simple group, Theorem 1](https://www.sciencedirect.com/science/article/pii/0021869383901904)
- [Zsigmondy, Zur Theorie der Potenzreste](https://zenodo.org/records/2131326)
- [Meidl, Polujan and Pott, Linear codes and incidence structures of bent functions and their generalizations, Remark 2.5](https://arxiv.org/abs/2012.06866)
- [Polujan and Pott, On design-theoretic aspects of Boolean and vectorial bent functions, Theorem IV.8 and Tables IV.2, A.1, A.2](https://arxiv.org/abs/2003.12308)

The included "verify_six_variable.py" reproduces the finite polar stabilizer checks in Section 8.
