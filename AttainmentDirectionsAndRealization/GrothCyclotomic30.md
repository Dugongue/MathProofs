# Cyclotomic annihilators for permutation relations and the reduced Artin–Tate ring

Let $k$ be a field of characteristic zero, $G$ a finite group and $U\to B$ a $G$-torsor over a $k$-variety. Write $A(G)$ for the Burnside ring and
$$
 \rho:A(G)\longrightarrow K_0(\mathrm{Var}/B),\qquad
 [S]\longmapsto[U\times^G S\to B].
$$
Write $L$ for the relative affine line. Define $I$ to be the ideal of differences of finite $G$-sets with isomorphic integral permutation lattices. Sums and negatives are represented by disjoint unions and interchange, and multiplication by a set tensors the lattices.

**Theorem 1.** There is a finite product $F_G(t)$ of factors $t^j-1$, $j>0$, depending only on $G$, such that
$$
                L F_G(L)\rho(I)=0.
$$
In particular $\rho(I)$ vanishes after stack localization. On $\rho(I)$, vanishing after inverting $L$ is equivalent to annihilation by $L$ itself. For an individual relation between two sets of cardinality $n\ge2$, one has the explicit identity
$$
 L^{n-1+(n-1)(n-2)|G|/2}
 \prod_{i=1}^{n-2}(L^{i|G|}-1)\,\rho([S]-[T])=0.
$$

A subgroup is called hypoelementary if for some prime $p$ it has a normal $p$-subgroup with cyclic quotient of order prime to $p$. Trivial subgroups and cyclic subgroups are included. Let $J$ be the common kernel in $A(G)$ of the fixed-point marks $m_H$ at hypoelementary subgroups. Put
$$
 C=\mathbb Z[t,t^{-1},(t^j-1)^{-1}:j\ge1],\qquad D=A(G)\otimes_{\mathbb Z}C.
$$

**Theorem 2.** Suppose $B=\operatorname{Spec} k$ and $U$ is the spectrum of a Galois field extension with group $G$. Consider the images of $D$, with $t\mapsto L$, in the Grothendieck ring of stacks and in the dimension completion of $K_0(\mathrm{Var}_k)[L^{-1}]$. In **each** image the nilradical is exactly the image of $JC$. It has square zero and is killed by $|G|$. The natural map between these images induces an isomorphism on their reduced rings, both canonically
$$
    D/JC\ \hookrightarrow\ \prod_{(H)\ {\rm hypoelementary}} C
$$
by the marks. After inverting $|G|$ this is the full product with the corresponding coefficients. In particular no restriction on commutativity or solvability of $G$ is needed.

The conclusion addresses the indicated subrings. It does not assert that all locally equivalent lattices give equal stack classes integrally, or that completion is injective on the full stack ring.

## 1. Two identities for finite sets

We use the torus polynomial of [Rökaeus](https://arxiv.org/abs/0708.4396), as in [Ganz, §§3–4](https://hexagonmath.org/2612.05881v1), [Barez, §3](https://hexagonmath.org/2612.09882v1) and [Li, §§3–5](https://hexagonmath.org/2612.10928v1). We include the relative argument. For a finite $G$-set $S$ there is a polynomial $Q_S$ over $A(G)$ with
$$
 m_H Q_S(t)=\prod_{O\in H\backslash S}(t^{|O|}-1)
$$
such that evaluation by $\rho$ at $L$ is the class of the twist of $(\mathbb G_m)^S$.

Indeed the empty set gives 1. Stratify the vector bundle twisted from $\mathbb A^S$ by the orbits of its coordinate supports. For each orbit of proper subsets with representative $W$, subtract from $t^{|S|}$ the polynomial $Q_W$ for the stabilizer $G_W$, induced additively to $G$. Geometrically this forgets the map to $U/G_W$ after twisting by the $G_W$-torsor over that base. At $H$ one sums over the $H$-invariant proper subsets, because each fixed coset in the induction formula specifies just such a subset and gives its corresponding mark. Including the full subset in the proposed product formula gives the sum
$\prod_O(1+(t^{|O|}-1))=t^{|S|}$. This proves both assertions by induction.

Let $n=|S|$. The coefficient of $t^{n-1}$ for $n>0$ is $-[S]$. The constant term $u_S$ has marks $(-1)^{|H\backslash S|}$ and satisfies $u_S^2=1$. The coefficient of $t$ is $-u_S[S]$. All these follow from the displayed product and injectivity of all marks, which follows from the triangular orbit table with nonzero diagonal.

If $r=[S]-[T]\in I$ with the indicated lattice isomorphism, then $Q_T-Q_S$ evaluates to zero because the lattice isomorphism gives an equivariant monomial isomorphism of tori. Also $u_S=u_T=u$ since orbit counts are dimensions of invariant spaces over $\mathbb Q$. All coefficients of $Q_T-Q_S$ belong to $I$. Indeed
$$
 t^nQ_S(t^{-1})=\left(\sum_{a\ge0}[\operatorname{Sym}^a S]t^a\right)^{-1}
$$
by counting invariant multisets on every orbit, and symmetric powers of the permutation lattice are the permutation lattices on these multisets. Thus for $n\ge2$ we have
$$
 Q_T-Q_S=\sum_{i=1}^{n-1} b_it^i,\qquad b_{n-1}=r,\quad b_1=ur,\quad b_i\in I.
$$

## 2. Separating powers without inverting integers

The additive operations $\Psi_d$ used here are the coefficients of
$$
 z\frac{d}{dz}\log Z_X(z)=z Z_X'(z)/Z_X(z),\qquad
 Z_X(z)=\sum_{a\ge0}[\operatorname{Sym}^a_B X]z^a .
$$
The right side uses integral coefficients. These relative symmetric powers may be taken piecewise on quasi-projective strata. On a decomposition into locally closed pieces, stratifying cycles by their multiplicities on each piece gives the product of the corresponding series. This also proves independence by common refinement and additivity of $\Psi_d$.

For clarity, $Z_{\mathbb A^1\times X}(z)=Z_X(Lz)$. Stratify cycles over $X$ by the multiplicities of their distinct points in a fiber. The ordered configuration cover of each such stratum, ordering separately among points of equal multiplicity, is a finite étale torsor under the product of the corresponding symmetric groups. Over it the lifts of the cycle are a product of $\operatorname{Sym}^{a_i}\mathbb A^1=\mathbb A^{a_i}$ in elementary symmetric coordinates. Permuting equally sized factors is linear, so descent gives a vector bundle of rank $\sum a_i$. The description of the strata follows by taking the quotient of the distinct-point locus with each point repeated its specified multiplicity. In characteristic zero finite group quotients commute with passing to invariant closed and open pieces by averaging. This proves the formula and hence $\Psi_d(L^i x)=L^{di}\Psi_d(x)$.

For $\rho([S])$ symmetric powers are twists of multisets. At $H$ the logarithmic derivative of $\prod_O(1-z^{|O|})^{-1}$ has coefficient $\sum_{|O|\mid d}|O|$ in degree $d$ after multiplying by $z$. When $d$ is coprime to $|G|$ this is $m_H(S)$. Thus $\Psi_d$ fixes $\rho(A(G))$ for these $d$. We use no multiplicativity of $\Psi_d$.

Put $h=n-1$ and $g=|G|$. Applying $\Psi_{1+jg}$ to the vanishing relation gives
$$
          \sum_{i=1}^h L^i\rho(b_i)(L^{ig})^j=0\qquad (j\ge0).
$$
Take the linear combination for $0\le j<h$ with the coefficients of $\prod_{i=1}^{h-1}(z-L^{ig})$. Only $i=h$ survives. Factoring powers of $L$ yields precisely the explicit annihilator in Theorem 1.

For uniformity choose a finite additive generating family for $I$, possible since $A(G)$ has finite rank. Trivial relations can be omitted. Multiply the cyclotomic factors in their explicit identities and take the largest initial exponent, enlarged to at least one. Then $L^aF_G(L)$ kills the entire ideal image. The coefficient at degree one in Section 1 gives
$$
 L\rho(r)=-\sum_{i=2}^{n-1} L^i\rho(ub_i),
$$
with $ub_i\in I$. Iteration puts $L\rho(I)$ inside $L^a\mathbb Z[L]\rho(I)$, proving the uniform assertion. Finally $F_G(0)=\pm1$, so $F_G(t)$ is invertible modulo every $t^m$. If $L^m\rho(r)=0$, apply this inverse to $L F_G(L)\rho(r)=0$ to conclude $L\rho(r)=0$. This finishes Theorem 1. The explicit identity and uniform one use different products.

## 3. The two Burnside inclusions

We give the argument of [Li, Propositions 6.1 and 7.1](https://hexagonmath.org/2612.10928v1) in the form needed here. If $K$ denotes the kernel of the cyclic marks, then
$$
               KJ\subset I,\qquad |G|J\subset I.
$$
Indeed cyclic marks detect rational equivalence, and the hypoelementary marks for a given $p$ detect isomorphism of permutation modules over $\mathbb F_p$ by [Artin and Conlon induction, Theorems 2.3–2.4 here](https://arxiv.org/pdf/1709.10031#page=6).

Represent $r\in K$ and $s\in J$ by pairs of permutation lattices $A,B$ and $C_0,D_0$, respectively. Clearing denominators gives an integral intertwiner $f:A\to B$ of nonzero determinant $a$. For every prime dividing $a$, choose an isomorphism $C_0\to D_0$ modulo that prime. Equivariant matrices between permutation modules have entries constant on the orbits of the two index sets taken together. Hence the Chinese remainder theorem on the entries indexed by these orbits gives an integral intertwiner $g:C_0\to D_0$ with determinant $b$ prime to $a$. If $a$ is a unit, choose any nonsingular integral intertwiner using rational equivalence. Use bases of equal ranks in each pair. The adjugates $f',g'$ intertwine in the reverse directions. With $ua+vb=1$, the matrix
$$
 \begin{pmatrix} f\otimes 1&-v\,1\otimes g'\\
                   1\otimes g&u f'\otimes1\end{pmatrix}
$$
from $(A\otimes C_0)\oplus(B\otimes D_0)$ to $(B\otimes C_0)\oplus(A\otimes D_0)$ has inverse
$$
 \begin{pmatrix}u f'\otimes1&v\,1\otimes g'\\
                 -1\otimes g&f\otimes1\end{pmatrix}.
$$
This proves the first inclusion. Zero pairs can just be omitted.

On the poset of all cyclic subgroups choose integers $e_H$ by downward recursion so that $\sum_{H\supseteq P} e_H=1$ for every cyclic $P$, with only cyclic $H$ in the sum. Then
$$
 c=\sum_H |H| e_H [G/H]
$$
has mark $|G|$ at cyclic subgroups and zero elsewhere. Indeed the mark at $P$ sums $\sum_{H\supseteq g^{-1}Pg}e_H$ over $g\in G$. Consequently $|G|\cdot1-c\in K$ and $cJ=0$ by the marks, proving the second inclusion.

Since $J\subset K$, the ideal $JC$ maps into a square-zero ideal killed by $|G|$ in either image in Theorem 2. Here we use Theorem 1, [Ekedahl's localization](https://arxiv.org/abs/0903.3143), and the fact that $(L^j-1)^{-1}=\sum_{a\ge1}L^{-ja}$ in the completion.

## 4. Detecting coefficients in the completion

Write $\Gamma$ for the absolute Galois group of $k$. For each integer $m$ and prime $p$, define an additive invariant on the localization on smooth projective generators by
$$
 [X]L^{-b}\longmapsto
 [H^{2(b+m)}_{\mathrm{et}}(X_{\bar k},\mathbb F_p)(b+m)]
$$
in the **split** Grothendieck group of finite-dimensional continuous $\mathbb F_p$-representations of $\Gamma$. Set negative cohomology to zero. For fixed $b$ the expression respects [Bittner's presentation](https://arxiv.org/abs/math/0111062) by the equivariant blowup and projective bundle decompositions. In codimension $c$, the added summands in the blowup are the cohomologies of the center with degrees lowered by $2j$ and twists lowered by $j$ for $1\le j<c$, precisely the nonconstant summands for the exceptional divisor. These are direct sums by the usual pullback, hyperplane and Gysin maps, so exact-sequence relations are unnecessary. The projective line decomposition gives compatibility under simultaneous multiplication of the numerator by $L$ and increase of $b$ by one.

This invariant vanishes on all terms with virtual dimension strictly below $m$, by cohomological dimension on smooth projectives and resolution with induction on the boundary for general varieties. Thus it factors through a single filtration quotient and extends additively to the completion. On $\sum_i L^i\rho(z_i)$ with $z_i\in A(G)$, a finite sum with arbitrary integer exponents, it returns just the inflated virtual permutation module over $\mathbb F_p$ attached to $z_m$. This follows by increasing $b$ to clear all negative exponents and using the projective line formula.

If the Laurent sum vanishes in the completion, each of these virtual modules vanishes. An equality in the split group gives an actual isomorphism after adding a common summand. The finitely many continuous representations involved factor through one finite quotient of $\Gamma$, so Krull–Schmidt cancels that summand. Surjectivity of $\Gamma\to G$ then gives isomorphism over $G$. Conlon induction for every $p$ gives $z_m\in J$ for every $m$.

Now let $x\in D$ have nilpotent image in the completion. Clear the denominators $t^j-1$ to get a Laurent polynomial $y$. Some positive power of $y$ vanishes after realization. Its coefficients belong to $J$ by the preceding paragraph. For every hypoelementary $H$ the Laurent polynomial $m_H(y)$ therefore has zero power in an integral domain. It vanishes, so $y$ and hence $x$ belong to $JC$. Nilpotence in the stack image implies nilpotence in the completion, proving the reverse inclusions for both images. The simultaneous mark map on $D$ has the indicated kernel by clearing denominators. After inverting $|G|$ its projection to the selected marks is surjective, since the full mark matrix is triangular with diagonal entries $|N_G(H):H|$ dividing $|G|$. This proves Theorem 2.

**Scope.** These are informal proofs. The comparison is for subrings generated by finite étale classes from a fixed splitting extension, the affine line and the specified inverses. The same square-zero conclusion applies to the union over finite Galois extensions, since any finite list of generators admits a common splitting extension. The annihilating integer in that assertion may depend on the extension.
