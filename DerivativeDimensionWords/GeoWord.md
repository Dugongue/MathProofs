# Reading a computational output from a unique finite scheme

This note transfers the derivative dimension in [Packing](Packing.md) to two families of sparse projective tensors. The same integer measures cactus rank, border cactus rank and the length of a unique minimal spanning scheme, even after forgetting all symmetries. The ordinary rank can be forced to exceed that integer by an arbitrarily large factor.

We work over the algebraic closure of any field. The sparse input coordinates can lie in the prime field. For an embedded projective variety, cactus rank is the least length of a finite subscheme whose linear span contains the point. Border cactus rank uses the Zariski closure of the union of spans at bounded length. Ordinary rank uses sums of points on the affine cone, and border rank takes their closure. We use the complete linear systems, with coordinates indexed by monomials, so no factorials occur in positive characteristic.

## Two sparse families

Let $F=\sum_{S\subseteq[n]}c_S x_S$ be nonzero and multilinear of degree $D\ge1$, with $x_S=\prod_{i\in S}x_i$. Inhomogeneous inputs are allowed. Set $h=H(F)$ equal to the dimension of the span of all partial derivatives including $F$. Fix $p\ge3$.

* In the degree $pD$ Veronese of $\mathbf P^n$, take the ambient point with coefficient $c_S$ at the coordinate indexed by $z_0^{pD-|S|}\prod_{i\in S}z_i$ and zero elsewhere.
* In the multidegree $(p,\ldots,p)$ Segre–Veronese of $(\mathbf P^1)^n$, take the ambient point with coefficient $c_S$ at the coordinate indexed by $\prod_i u_i^{p-1_{i\in S}}v_i^{1_{i\in S}}$ and zero elsewhere.

In each case the point is specified by exactly the original nonzero weights and their new indices. Embed the first space into the full tensor power by copying each coordinate to all words of its multiplicity type. Do this separately for every site in the second space. The latter tensor is a sum of products with weight $c_S$, using the $p$-qubit one-excitation vector $W_p=\sum_{a=1}^p e_0^{\otimes(a-1)}\otimes e_1\otimes e_0^{\otimes(p-a)}$ on $S$ and $e_0^{\otimes p}$ elsewhere.

**Theorem.** For either construction, both in the indicated embedding and relative to the full Segre variety after forgetting symmetry, the following hold.

1. Cactus rank and border cactus rank equal $h$.
2. There is a unique spanning scheme of length $h$. It is local Gorenstein, with coordinate ring the apolar algebra of $F$.
3. Ordinary rank is at least $1+(p-1)(h-1)$.
4. Border rank equals $h$ exactly when the apolar algebra is smoothable.

The first assertion also holds for $p=2$. For homogeneous $F$ in characteristic zero the first construction is, up to normalization, the padded form $z_0^{(p-1)D}F$. In general the coordinate convention is the divided-power convention.

## The pairing and the spans

Write $R=K[t_1,\ldots,t_n]$, with $K$ algebraically closed. Define $\lambda(t_S)=c_S$ and let $\lambda$ vanish on monomials with repeated variables. Put
$$
I=\{a\in R\mid \lambda(ab)=0\text{ for all }b\in R\},\qquad A=R/I .
$$
Indeed $\lambda(ab)$ evaluates the derivative operator $ab$ on $F$ at zero. Since derivatives of $F$ remain multilinear, testing all $b$ detects every coefficient of $a(\partial)F$. Thus $I$ is the annihilator and $\dim A=h$. All squares $t_i^2$ and all monomials of degree $>D$ vanish in $A$. It is local with residue field $K$. The pairing $\lambda(ab)$ on $A$ is perfect, making $A$ Gorenstein.

Regroup the full tensor into $p$ blocks. A block consists of $D$ copies of $\mathbf P^n$ in the first case and one copy of every binary site in the second. Its space $U$ of multilinear linear-system sections surjects onto $A$ by evaluating each factor at $(1,t_1,\ldots,t_n)$ or $(1,t_i)$ respectively. Surjectivity follows from the spanning monomials. Denote the map by $q$ and the all-zero-index section by $e$, so $q(e)=1$. The full tensor on block sections is
$$
T(s_1,\ldots,s_p)=\lambda(q(s_1)\cdots q(s_p)).
$$
Consequently it lies in the span of the diagonal copy of $\operatorname{Spec} A$ in the specified chart, a closed immersion because the coordinates generate $A$. This holds also before forgetting symmetry, by the same evaluation formula on the original monomial system.

Flatten any one block against all others. The rank is $h$ by perfect pairing and surjectivity, putting $e$ in extra slots. Every length-$r$ spanning scheme gives flattening rank at most $r$, since a block's sections restrict to a line bundle on the scheme with $r$ independent sections. The bound persists by minors under closure. This proves both equalities.

## Why the scheme is forced

Work on the full product. Let $Z$ be any length-$h$ spanning scheme. On every nonempty proper subset of blocks the section restriction is surjective onto the sections of the corresponding line bundle on $Z$. Indeed the same flattening argument gives rank $h$ across that cut. The kernel of restriction is contained in the flattening kernel, and both have codimension $h$. Hence every section annihilating $T$ across the cut vanishes scheme-theoretically on $Z$.

For two distinct blocks, take one factor in each, corresponding to the same binary site in the second construction, or any two projective factors in the first. Write their coordinates as $X,Y$. Each minor $X_iY_j-X_jY_i$ multiplied by arbitrary coordinate sections of the remaining factors in the two blocks annihilates $T$. So does $X_iY_i$ for $i>0$, since $t_i^2=0$ (using the corresponding site variable for a binary factor). The two blocks form a proper subset since $p\ge3$. As the remaining coordinate products generate the residual line bundle everywhere, the displayed equations themselves vanish locally on $Z$.

Thus all corresponding factors agree on $Z$, including factors within a block by comparison through another block. On the support all positive-index coordinates vanish, so the zero-index chart covers $Z$. There we have one set of coordinates $t_i$, with all squares zero. In the first construction all products of $D+1$ variables vanish too, by distributing them across two blocks, filling unused factors with zero-index coordinates and applying the same kernel argument. Every relation in $I$ now reduces to a linear combination of square-free monomials of degree at most $D$ in the first case, or arbitrary square-free monomials in the second. Represent that combination by a single block section. Its $q$-image vanishes, so it vanishes on $Z$. This gives $Z\subseteq\operatorname{Spec} A$, and equality follows by length. The partially symmetric claim follows by the diagonal closed embedding.

## Ordinary rank and the smoothability test

Choose a linear section of $q$ in each block. Restriction gives the $p$-form $L_p(a_1,\ldots,a_p)=\lambda(a_1\cdots a_p)$ on $A$. In any decomposition into simple tensors, the first-slot functionals span $A^*$ by the perfect pairing. Select a basis among them. Choose a dual basis vector $a$ on which the residue functional is nonzero. Then $a$ is a unit killing at least $h-1$ terms upon contraction in that slot. The remaining tensor is equivalent to $L_{p-1}$ by absorbing multiplication by $a$ in a remaining slot. Induction from matrix rank $h$ gives the claimed bound, even after grouping. Since $h\ge2$, the ratio to cactus rank is at least $(p+1)/2$.

Smoothability here means being a limit of the split algebra $K^h$ in the space of multiplication laws on a fixed $h$-space. This agrees with flat smoothing of the finite algebra by choosing a local basis for a finite flat family, or taking the tautological family of laws on the orbit closure. The unit extends regularly near a unital limit by solving the unit equations on a nonsingular minor.

Suppose first that even the full Segre border rank is $h$. Restriction and contraction with units give border rank at most $h$ for $L_3$. For a nearby trilinear form $B$, the maps
$$
P_B(a)=B(a,1,-),\qquad Q_B(b)=B(1,b,-)
$$
are invertible on an open neighborhood of $L_3$. The law on $A^*$ given by
$$
(u,v)\longmapsto B(P_B^{-1}u,Q_B^{-1}v,-)
$$
depends regularly on $B$ there. When $B=\sum_{i=1}^h\alpha_i\otimes\beta_i\otimes\gamma_i$, invertibility forces all three lists to be bases and every $\alpha_i(1),\beta_i(1)$ nonzero. In the $\gamma_i$ basis the law is coordinatewise product divided in coordinate $i$ by $\alpha_i(1)\beta_i(1)$, hence split. At $L_3$ the pairing identifies the law with multiplication on $A$. This proves smoothability.

Conversely vary the law in a smoothing, holding the vectors $t_i$ and functional $\lambda$ fixed and using the varying unit for zero indices. Form each coordinate by applying $\lambda$ to the corresponding product in that law. This varies regularly and gives the required tensor at the limit. On a split law, each character gives one evaluation at the coordinates obtained by applying that character to the $t_i$. The functional is a sum of scalar multiples of those $h$ characters. Thus even the original symmetric or partially symmetric border rank is at most $h$.

## Computational consequence and references

The map from a sparse multilinear list to either sparse list is a logspace relabelling for fixed $p$ or polynomially bounded logspace-computable $p$. It preserves the entire integer $H(F)$ exactly. Thus the one-query output recovery in [Packing](Packing.md) applies unchanged to both cactus ranks and the unique scheme length. On these families one recovers the input list from the indices and uses the polynomial-space derivative algorithm, yielding the matching upper bound. In particular the second least significant bit is PSPACE-complete by the [single-bit construction](../GeometricIPSAndDerivativeBits/RankBits.md), including with any prescribed fixed lower bound on the ordinary-to-cactus rank ratio. For full Segre tensors these statements use the symmetric coordinate encoding, since expanding all words may have exponential cost. They give no algorithm for unrestricted cactus rank and no assertion that the hard algebras are smoothable.

The dehomogenization upper bound has a classical precedent in [Bernardi and Ranestad](https://arxiv.org/abs/1110.2197). The multiplication-tensor criterion is related to [Bläser and Lysikov](https://arxiv.org/abs/1606.04253). The proof above gives the transfers directly with the stated coordinate conventions. The computational source is the derivative problem of [García-Marco, Koiran, Pecatte and Thomassé](https://arxiv.org/abs/1607.05494) and [Huang's rule construction](https://github.com/kolinhuang0427/open-math-results/blob/d1fa85ff4ff0facb5db49b76e52af41016f9d18d/targets/garcia-marco-1607.05494-partial-deriv-dim/PROOF.md).

The restriction to at least three blocks for uniqueness after forgetting symmetry is sharp as a uniform guarantee. For two blocks and $F=x_1$ the tensor $e_0\otimes e_1+e_1\otimes e_0$ lies both in the span of the double point above and in the span of the two distinct displayed simple points.
