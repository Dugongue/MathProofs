# Exact additive torsion of all orders in the Grothendieck ring of varieties

Write $R_k=K_0(\operatorname{Var}_k)$, $\mathbb L=[\mathbb A^1_k]$, $M_k=R_k[\mathbb L^{-1}]$ and $\widehat M_k$ for its dimension completion.

**Theorem.** Given any sequence $n_1,n_2,\ldots$ of integers at least two, there are elements $y_i\in R_{\mathbb Q}$ with the following properties over **every field $k$ of characteristic zero**.

1. All products $y_i y_j$ vanish, including squares.
2. Each $y_i$ has additive order exactly $n_i$. More precisely, sending $1$ in summand $i$ to $y_i$ and letting $t$ act by $\mathbb L$ gives injections
$$
 \bigoplus_i(\mathbb Z/n_i)[t]\ \hookrightarrow\
 R_k,\quad M_k,\quad K_0(\operatorname{Stck}_k),\quad \widehat M_k .
 \tag{1}
$$
Here the stack ring uses affine stabilizers. The direct sum in (1) is a module with zero multiplication.
3. In the completion one may replace the domain by
$\bigoplus_i(\mathbb Z/n_i)((t^{-1}))$. In fact, after individual shifts one can take a restricted product, described in Section 6.

This gives a negative answer in characteristic zero to the [question of additive torsion in the Grothendieck ring](https://mathoverflow.net/questions/225599/does-the-grothendieck-ring-of-varieties-contain-torsion). In particular one can take infinitely many independent copies of each finite cyclic group inside a single square-zero ideal. The assertion about exact order does not require that the classes remain nonzero upon reduction modulo their orders.

We build on [Ganz, *Square-Zero Classes of Infinite Order in the Dimension Completion of the Grothendieck Ring of Varieties*](https://hexagonmath.org/2612.05881v1). Specifically we use the two-prime permutation-torus relation of Theorem 3.1 there, the two orientations of split prime ideals, and the transfer and integral Hodge detectors of that work. The additional steps are to pass from products of differences to **integer multiples of single differences** on fourfolds, and to start with a larger cyclic order so that the losses at two and three leave exactly the desired order. We include the arguments. No priority claim is intended.

## 1. Preparing a quadratic ideal class and two primes

For one desired order $n\ge2$ put
$$
 c=2^8 3^3,\qquad m=cn .
$$
We need an imaginary quadratic field $K$ of discriminant prime to $6n$ with an ideal class of order exactly $m$. Here is an elementary construction with a Jacobi sum.

Choose a sufficiently large prime $r\equiv1\bmod 2m$ by Dirichlet's theorem. Write $g$ for a generator of $\mathbb F_r^\times$, $U=(\mathbb F_r^\times)^m$. There exists $a\ne1/2$ with
$$
 a\in gU,\qquad 1-a\in g^{-1}U.
$$
Indeed the number before excluding $1/2$ is $(r-2)/m^2+O(\sqrt r)$ by expanding the two indicators with characters of order dividing $m$, extended by zero at zero including for the trivial character. Only the pair of trivial characters gives $r-2$ before normalization. Every other Jacobi sum has modulus at most $\sqrt r$.

For clarity, the bound follows from the classical Jacobi–Gauss identity, also used in [the Dwork-family character-sum file of the anonymous project *gln*](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/SmallRank/EtaleCohomology/DworkFamily/JacobiAndGaussSums.lean). With nontrivial characters and nontrivial product, grouping the two Gauss sums by the sum of their arguments gives the Jacobi sum times the Gauss sum of the product. Each nontrivial Gauss sum has modulus $\sqrt r$, by squaring and summing over ratios of nonzero arguments using additive orthogonality. For inverse nontrivial characters change variable to $x/(1-x)$ in the Jacobi sum to get modulus one. One trivial character also gives modulus one.

Choose a positive integer $x$ divisible by $6n$ with $x^m\equiv a(1-a)\bmod r$. Put
$$
 K=\mathbb Q\big(\sqrt{1-4x^m}\big),\qquad
 \alpha=(1+\sqrt{1-4x^m})/2 .
$$
The discriminant is prime to $6n$ by the displayed radicand, and the only units are $\pm1$. The element $\alpha$ has trace one and norm $x^m$. Thus the ideals of $\alpha$ and its conjugate are coprime and $(\alpha)=I^m$ for an integral ideal $I$ of $\mathcal O=\mathcal O_K$. Its class has exact order $m$. Otherwise $\alpha=\pm\beta^\ell$ for some prime $\ell\mid m$ and $\beta\in\mathcal O$, by taking a generator of $I^{m/\ell}$.

Reduction modulo $r$ can send $\alpha$ to $a$ in $\mathbb F_r$ since its polynomial has distinct roots $a,1-a$ there, so the order it generates is maximal at $r$. But $-1$ is an $m$-th power and $a$ is no $\ell$-th power. This proves the claim.

Choose distinct rational primes $p,q$, split in $K$, each with a prime ideal of class $[I]^{-1}$ above it. Require that each prime be congruent to
$$
 3\bmod8,\qquad 4\bmod9,\qquad
 2\bmod\ell\quad(\ell\ge5\text{ prime dividing }n).
 \tag{2}
$$
Indeed the Hilbert class field of $K$ is Galois over $\mathbb Q$ and unramified at the primes in these moduli. Its intersection with the corresponding cyclotomic field is $\mathbb Q$, since the intersection is unramified at all finite primes. In the compositum prescribe the Artin element of the desired ideal class together with these cyclotomic actions. Chebotarev supplies infinitely many primes. We can specify the prime above each to obtain that representative of the Frobenius conjugacy class.

## 2. The integral multiple

In $A_m=\mathbb Z[s]/(s^m-1)$ let
$$
 J_p=(1-ps,s-p),\qquad J_q=(1-qs,s-q).
$$
Set
$$
 N=(p^2-1)(q^2-1),\qquad b=\frac{N}{2^6 3^2}.
$$
By (2), $b$ is an integer prime to $n$, and $cb$ is divisible by $N$. We claim
$$
 mb(1-s)\ \in\ (1-s)^2 J_p J_q .
 \tag{3}
$$

Put $v=s-1$. Expanding $(1+v)^m=1$ gives
$$
 m(1-s)=v^2 A,\qquad
 A=\sum_{j=0}^{m-2}\binom m{j+2}v^j .
$$
It suffices to prove $bA\in J_p J_q$, which may be checked after localizing the integers at every prime. We have $p^2-1\in J_p$, and similarly for $q$. Away from two and three this proves the inclusion. At $\ell=2,3$ put $e=3,1$ respectively. Both $p^2-1$ and $q^2-1$ have valuation $e$, with $p,q\equiv1\bmod\ell$. Thus $J_p$ contains both $\ell^e$ and $v^e$, the latter by reducing modulo $s-p$. The same holds for $J_q$. For $j<2e$,
$$
 v_\ell\binom m{j+2}\ge v_\ell(m)-v_\ell(j+2)\ge2e .
$$
Indeed at two the denominator index is at most seven, and at three it is at most three. Hence $A$ belongs locally to $(\ell^{2e},v^{2e})\subseteq J_p J_q$. This proves (3).

## 3. The two-prime relation

For a prime $p$ write $D_p=(\mathbb Z/p)^2$. For translation actions or more generally finite étale $D_p$-torsors $U\to U/D_p$ with all intermediate quotients varieties, define
$$
 B_p(U)=[U]-\sum_{|\ell|=p}[U/\ell]+p[U/D_p],
$$
summing over lines. For distinct primes $p,q$ there is a monic $P_{p,q}\in\mathbb Z[t]$ such that
$$
 P_{p,q}(\mathbb L)\,B_p(U)B_q(V)=0 .
 \tag{4}
$$

We recall the proof of the cited theorem of Ganz. Take the two $D_p$-sets
$$
 A_p^+=D_p\sqcup p\{\ast\},\qquad
 A_p^-=\coprod_\ell D_p/\ell .
$$
There is an integral equivariant map $f$ between their permutation lattices from plus to minus, invertible over $\mathbb Z[1/p]$. Send each regular basis vector to the sum of its line quotient images, and the $p$ fixed vectors to the constant vectors on the first $p$ quotients. To see invertibility, let $e_H$ denote averaging over $H$. The $e_\ell-e_{D_p}$ are orthogonal idempotents summing to $1-e_{D_p}$, by counting group elements. These summands map isomorphically to the nonconstant parts of the respective quotients by averaging lifts. On constants the regular constant vector maps to $p$ times the sum of all quotient constant vectors, giving the rest of a basis after inverting $p$.

Use $g$ for the analogous map at $q$. The same-sign products $++$ and $--$ taken together form a set $S$ for $D_p\times D_q$, and the other two products form $T$. Their integral permutation lattices are isomorphic. Choose integral $f'=p^a f^{-1},g'=q^d g^{-1}$ and $up^a+wq^d=1$. In orders $(++,--)$ and $(+-,-+)$ the maps
$$
 \begin{pmatrix}g&uf'\\ f&-wg'\end{pmatrix},
 \qquad
 \begin{pmatrix}wg'&uf'\\ f&-g\end{pmatrix}
$$
are inverse, with identity factors suppressed.

For a finite group $G$ and finite $G$-set $D$, the class of the permutation torus twisted by a $G$-torsor is obtained from a polynomial $Q_D$ with coefficients in the Burnside ring of $G$. Apply $[G/H]\mapsto[\text{torsor}/H]$ additively to coefficients and put $t=\mathbb L$. Indeed, stratifying the twisted affine space by the support of its nonzero coordinates gives recursively
$$
 Q_D=t^{|D|}-\sum_J\operatorname{Ind}_{G_J}^G Q_J,
$$
starting with $Q_\varnothing=1$. Here $J$ represents an orbit of proper subsets and $Q_J$ uses its stabilizer $G_J$. The initial affine space is a vector bundle on the quotient. For a subgroup $H$ the fixed-point mark of this polynomial is
$$
 \prod_{O\in H\backslash D}(t^{|O|}-1),
$$
by the recursion since $H$-invariant subsets are unions of orbits.

With $G=D_p\times D_q$, the difference $r=[S]-[T]$ has vanishing marks at all proper subgroups and mark $pq$ at $G$, by the elementary fixed-point counts in each factor and coprimality. Marks are jointly injective by triangularity on transitive sets. Thus $S,T$ are isomorphic on restriction to every proper subgroup, so every coefficient of $Q_T-Q_S$ is a rational multiple of $r$. This multiple is integral because the regular orbit has coefficient one in $r$. The top terms cancel and the next coefficient is $r$ by counting singleton orbits. Hence $Q_T-Q_S=P_{p,q}(t)r$ with $P_{p,q}$ monic. The lattice isomorphism gives an equivariant isomorphism of the permutation tori. Twisting by the product torsor gives (4), since $r$ maps to the product of the two $B$ expressions.

## 4. From ideals to torsion classes

Use the ideal $I$ from Section 1 and elliptic curves $E_j=\mathbb C/I^j$ with indices modulo $m$ up to isomorphism. Put
$$
 A_j=E_0\times E_j,\qquad W_j=E_0^3\times E_j .
$$
By complex multiplication these curves have algebraic models. The Steinitz classification for lattices over the Dedekind domain $\mathcal O$ gives $A_i\times A_j\simeq W_{i+j}$, since the determinant ideal determines the class of a projective module of fixed rank. The module isomorphisms extend complex-linearly and the resulting isomorphisms of complex abelian varieties are algebraic.

Take the subgroup in $A_j$ killed by a prime ideal over $p$ of class $[I]^{-1}$. On its lattice $\Lambda=\mathcal O\oplus I^j$ this is $\mathfrak p^{-1}\Lambda/\Lambda\simeq\mathbb F_p^2$. Every line is $\mathcal O$-stable since the action factors through $\mathbb F_p$. The corresponding overlattice has determinant $\mathfrak p^{-1}\det\Lambda$, by length one at $\mathfrak p$. The full subgroup gives length two instead. Thus the quotients by the lines and by the full subgroup are isomorphic to $A_{j+1}$ and $A_{j+2}$ respectively. The conjugate prime ideal gives shifts $-1,-2$. The same statements apply at $q$.

Choose a finite Galois extension $F/\mathbb Q$ over which all these varieties, torsion points and isomorphisms are defined. Such a field exists since torsion points are algebraic and isomorphisms over $\mathbb C$ between varieties defined over $\overline{\mathbb Q}$ can be spread and specialized over $\overline{\mathbb Q}$. Write additive maps
$$
 \mu,\lambda:A_m\to R_F,\qquad
 \mu(s^j)=[A_j],\qquad\lambda(s^j)=[W_j].
$$

Thus $\mu(f)\mu(g)=\lambda(fg)$, and $\lambda(f)=[A_0]\mu(f)$. The images under $\mu$ of
$$
 s^j(1-s^{\pm1})(1-ps^{\pm1})
$$
with the same sign in both factors are precisely the expressions $B_p(A_j)$ for the two actions above. These polynomials generate $(1-s)J_p$ additively as $j$ varies, since $s$ is a unit of finite order. Consequently (4) gives
$$
 P_{p,q}(\mathbb L)\lambda((1-s)^2J_pJ_q)=0.
$$
This uses only additive maps, with no assumption that shifts act on $R_F$. By (3),
$$
 nP_{p,q}(\mathbb L)\,cb\,\lambda(1-s)=0 .
 \tag{5}
$$
In addition $cb\,\lambda(1-s)$ belongs to the ideal generated by $B_p(A_j)$ for the two actions at $p$ since $p^2-1$ divides $cb$. The analogous assertion holds separately at $q$.

Use this construction at index $i$ for $n_i$, writing $p_i,q_i,F_i,K_i,I_i,b_i$ and so forth. Choose all primes $p_i,q_i$ pairwise distinct. Choose elliptic curves $C_i/F_i$ without complex multiplication so that all their conjugates indexed by pairs $(i,\sigma)$ with $\sigma:F_i\hookrightarrow\mathbb C$ are pairwise nonisogenous. Indeed take a different rational prime splitting completely in $F_i$ for each $i$, a single prime ideal $\mathfrak l_i$ above it, and $j_i\in\mathfrak l_i^{-1}\setminus\mathcal O_{F_i}$. Take a curve with invariant $j_i$. Its sole negative valuation is at $\mathfrak l_i$, excluding complex multiplication by integrality of singular moduli. Conjugates have distinct negative places, since the decomposition group is trivial. Isogenies preserve integrality at each place by the integral modular polynomials monic in either variable, applied in a common extension.

Let $\operatorname{Tr}_i:R_{F_i}\to R_{\mathbb Q}$ denote additive transfer, composing structure maps. Set
$$
 x_i=\operatorname{Tr}_i\big([C_i]\lambda_i(1-s)\big),\quad
 P_i=P_{p_i,q_i}\prod_{j<i}P_{p_j,q_i},\quad
 y_i=cb_i P_i(\mathbb L)x_i .
 \tag{6}
$$
By (5), $n_i y_i=0$. We also have $y_jy_i=0$ for $j\le i$. Indeed $cb_jx_j$ is an integral sum of expressions $B_{p_j}(U)$ on torsors over $\mathbb Q$. To see this, absorb the factors $C_j,A_0$ into the varieties with trivial action on those factors, then view the torsor, its base and intermediate quotients over $\mathbb Q$ by composition. The same action still gives a torsor for the constant group and the quotients are unchanged. Similarly $cb_ix_i$ uses $q_i$. Thus (4) applies over $\mathbb Q$ directly, and $P_i$ includes the required monic factor. Transfer commutes with multiplication by $\mathbb L$ by base change.

## 5. Exact orders by an integral Hodge detector

Work over $\mathbb C$, using fixed embeddings of the $F_i$. Write $H^j$ for integral singular cohomology modulo torsion with its Hodge structure. Put
$$
 U_i=H^1(E_{i,0}),\quad V_i=H^1(C_i),\quad T_i=U_i\otimes V_i ,
$$
where $E_{i,j}$ denotes the curve $E_j$ for the $i$-th field. For a weight-two integral Hodge lattice $H$, the group $\operatorname{Hom}_{\rm HS}(T_i,H)$ is a finitely generated torsion-free $\mathcal O_{K_i}$-module by precomposition on the first tensor factor, since nonzero elements act invertibly on the rational source. Denote the class of its determinant over that Dedekind domain by $d_i(H)$, in additive notation.

Define an additive invariant of $M_{\mathbb C}$ with values in Laurent series in $t^{-1}$ over this class group by
$$
 D_i([X]\mathbb L^{-h})
 =\sum_{j\in\mathbb Z} d_i\big(H^{2+2j+2h}(X)(j+h)\big)t^j
 \tag{7}
$$
on smooth projective $X$, with $(a)$ the Tate twist lowering weight by $2a$. This is the split integral Hodge realization used by Ganz, following [Efimov, Section 3](https://arxiv.org/abs/1707.08997). Indeed $d_i$ is additive on direct sums. For each index the integral blowup and projective bundle decompositions, which remain direct after dividing out torsion, give the relations of [Bittner's presentation](https://arxiv.org/abs/math/0111062). The identity $\mathbb L[X]=[X\times\mathbb P^1]-[X]$ shows multiplication by $\mathbb L$ acts by $t$, giving compatibility of denominators.

The filtration $F^r M_k$ is generated by $[X]\mathbb L^{-h}$ with $h\ge0$ and $\dim X-h\le-r$. By resolution and compactification its generators may be taken smooth projective without increasing dimension. Hence on $F^r$ the exponents in (7) are at most $-r-1$. The invariant extends continuously to $\widehat M_{\mathbb C}$ and is linear for the action of $\mathbb Z((t^{-1}))$ by convergent series.

We claim
$$
 \deg_t D_i(x_j)\le3,\qquad
 [t^3]D_i(x_j)=
 \begin{cases}
 [I_i]&j=i,\\
 0&j\ne i .
 \end{cases}
 \tag{8}
$$
Here zero series have degree $-\infty$.

We supply the Hodge details. For $U=H^1(E)$ from a CM elliptic curve with endomorphism field $K$, and $V,V'$ from non-CM elliptic curves, use rational coefficients temporarily. Then
$$
 \operatorname{Hom}_{\rm HS}(U\otimes V,U\otimes V')
   = K\otimes_{\mathbb Q}\operatorname{Hom}_{\rm HS}(V,V').
$$
Indeed $\operatorname{End}(U)$ as a Hodge structure splits as the trivial structure $K$ plus a simple two-dimensional part of types $(1,-1),(-1,1)$. This follows from the identification of Hodge maps with elliptic homomorphisms in reverse order and semisimplicity of polarizable rational Hodge structures. The dual of the two-dimensional part cannot map nontrivially to $V^\vee\otimes V'$. Otherwise its image would account for both outer types and leave two independent trivial constituents, whereas the space of Hodge maps between the non-CM curves has dimension at most one. This proves the formula by tensor adjunction.

Taking $V=V'$ shows $U\otimes V$ is simple with endomorphism field $K$. Thus mixed terms from different CM fields cannot give maps to one another, since isomorphic simple objects have isomorphic endomorphism fields. For the same CM field the CM factors are rationally isomorphic by isogeny, and the formula excludes all nonisogenous non-CM factors. Also $U\otimes V$ has no maps to Tate structures or to products of two first cohomologies of elliptic curves with the same CM field, since the latter split into constituents of dimensions at most two by the decomposition of $\operatorname{End}(U)$ and polarization.

After base change to $\mathbb C$, each $x_j$ uses all embeddings of $F_j$. Each summand is a product of five elliptic curves. Degree ten contributes only Tate classes and degree eight with twist three has the same integral direct-sum description as degree two. Indeed in Künneth, degree eight has four factors in degree two, or three in degree two and two in degree one. Each degree-two factor is the integral Tate lattice of weight two.

Thus only mixed first cohomologies for $j=i$ and the fixed embedding can contribute to (8). On those summands rational maps are $f\otimes 1_{V_i}$ and are integral precisely for integral $f$, by taking a basis of $V_i$. For $W_0$ and $W_1$ the resulting integral modules from all four CM factors are, respectively,
$$
 \mathcal O_{K_i}^4,\qquad
 \mathcal O_{K_i}^3\oplus I_i^{-1}.
$$
Indeed an elliptic homomorphism $E_{i,1}\to E_{i,0}$ is a scalar carrying $I_i$ into $\mathcal O_{K_i}$, and precomposition in cohomology corresponds to postcomposition on elliptic curves. Integral Hom groups are torsion-free, so rational vanishing suffices for all discarded summands. This proves (8).

## 6. Independence and passage to arbitrary fields

Since $[I_i]$ has order $cn_i$ and $(b_i,n_i)=1$, the class $cb_i[I_i]$ has exact order $n_i$. Put $w_i=\mathbb L^{-\deg P_i} y_i$ in the completion. Monicity and (8) give
$$
 \deg_t D_i(w_j)\le3,\qquad
 [t^3]D_i(w_j)=\mathbf 1_{i=j}\, cb_i[I_i].
$$
All $w_i$ have virtual dimension at most five. Thus the following map is defined and injective over $\mathbb C$:
$$
 (f_i)\ \longmapsto\ \sum_i f_i(\mathbb L)w_i,\qquad
 f_i\in(\mathbb Z/n_i)((t^{-1})),\qquad
 \deg_t f_i\longrightarrow-\infty .
$$
Use arbitrary integer lifts of coefficients, preserving zero coefficients. The result is independent of lifts by (5)–(6).

For a nonzero tuple choose $i$ attaining the maximum degree $h$. The coefficient of $t^{h+3}$ under $D_i$ is the leading coefficient of $f_i$ times a class of exact order $n_i$, hence nonzero. By continuity, all products in the image vanish.

This detection works after extension to any characteristic-zero field $k$. If the image vanished there, truncate to the finitely many lifted terms that can contribute modulo $F^{-h-4}$, using the dimension bound five. The discarded terms have virtual dimension at most $h+4$. The retained finite sum thus belongs to $F^{-h-4} M_k$. This single membership descends to a finitely generated field over $\mathbb Q$. Indeed, express it as a finite sum of filtration generators, clear denominators including any further power of $\mathbb L$ witnessing equality after localization, and descend all varieties, isomorphisms and scissor relations in that equality. Dimensions are preserved. Embed the finitely generated field into $\mathbb C$. Since the original classes are rationally defined, the same membership now holds over $\mathbb C$.

For this last step of detection note that a smooth projective variety of dimension $d$ has degree-$2d$ cohomology consisting entirely of Tate classes, invisible to $T_i$. Thus (7) on virtual dimension at most $h+4$ actually has degree at most $h+2$. This contradicts the detected coefficient of $t^{h+3}$. It also explains why the truncation discards no term of the test.

This proves the restricted product statement, hence the finite-sum version for the unshifted $y_i$ as well. The map from $R_k$ to $\widehat M_k$ factors through $M_k$ and through the stack ring by [Ekedahl's localization theorem](https://arxiv.org/abs/0903.3143), since $\mathbb L^j-1$ for $j>0$ is invertible in the completion. This proves (1). $\square$
