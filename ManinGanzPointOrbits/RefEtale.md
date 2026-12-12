# Finite étale maps of prescribed square degree

*Research draft. This uses the proposed [ordinary projective isomorphism theorem and its geometric construction](https://github.com/Dugongue/MathProofs/tree/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism). No conjectural arithmetic input is required.*

## 1. A divisibility relation on smooth projective varieties

There are smooth projective families $V_{m,p}$ over the projective line over $\mathbb Q$, one for each integer $m\ge1$, all of a common dimension, and a universal computably enumerable equivalence relation $\sim$ on rational parameters, such that
$$
 V_{m,p}\longrightarrow V_{n,q}\text{ by a dominant morphism}
 \quad\Longleftrightarrow\quad n\mid m\ \text{and}\ p\sim q .
$$
In every positive case **all** dominant morphisms are finite étale of degree $(m/n)^2$. The tests give the same answers over every characteristic-zero field. All the varieties are geometrically integral, of Kodaira dimension zero, of irregularity one, and birational to one fixed product of K3 surfaces and an elliptic curve. At distinct indices $m,n$ the varieties are never isomorphic.

Consequently for each fixed $r\ge2$, deciding existence of a finite étale morphism of degree $r^2$ to the **single fixed** $V_{1,1}$ is c.e.-complete on the rational inputs $V_{r,p}$. Even the question of existence of an arbitrary dominant morphism to that target has precisely the same answers. In particular these are examples where no degree-one dominant morphism can occur. All source varieties for a given $r$ have diffeomorphic complex manifolds.

## 2. Pulling back the levels

Use the [geometric construction, §§1–3](https://github.com/Dugongue/MathProofs/blob/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism/OrbitSurfaces.md) on
$$
 Z=Y\times B,\quad Y=\prod_i S_i^3,\qquad
 B\colon y^2=x^3-x+1,\quad P=(1,1).
$$
The geometric endomorphism ring of $B$ is $\mathbb Z$ and $P$ has infinite order. Use the fixed system of the [main theorem, §5](https://github.com/Dugongue/MathProofs/blob/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism/Ordinary.md) with the first endpoint pinned. Replace its last variable graph by a single variable point mark $p$ on the output curve at a new level, as in [the projective line argument, §3](https://github.com/Dugongue/MathProofs/blob/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism/SimplyConnected.md). Keep the elliptic curve as the level space. For the complete list of levels, including this last one, use
$$
 S=\{jP:j\in I\},\qquad I=\{0,1,\ldots,h-2,h\},\qquad h\ge4 .
$$

Denote the model by $V_{1,p}$. Its isomorphism test is exactly $p\sim q$ meaning $q\in N(p)$, for the kernel subgroup $N$ of the main theorem. Indeed the elliptic-level proof recovers all centers, and the new point center transforms by the output action just as on the K3 levels. The point $1$ has trivial stabilizer in the ambient free group by the projective line argument. Thus $\sim$ is universal and the class of $1$ is c.e.-complete on rational parameters.

For $V_{m,p}$ use base change of the map to $B$ by multiplication $[m]$ on $B$. Since this map is finite étale the resulting models are blowups of the same product $Z$, with each marked level repeated over all its $m^2$ preimages. In particular they are geometrically integral. All repetitions are made over the ground field by scheme-theoretic pullback. The resulting families are smooth projective over the parameter line by base change along the étale covering of the total space and projectivity. Birationality gives the stated Kodaira dimension and irregularity. Proper smooth local triviality gives the common diffeomorphism type at a fixed index.

## 3. Forcing the degree

Suppose $f:V_{m,p}\to V_{n,q}$ is dominant. Work first geometrically. Write $\pi_m,\pi_n$ for the maps to $B$. The composite $\pi_n f$ is constant on the unmodified fibres of $\pi_m$, since a product of K3 surfaces has no nonconstant morphism to an elliptic curve. Indeed a nonconstant map would pull a nonzero one-form back nontrivially in characteristic zero. Restricting to a constant section over the unmodified open of $B$ and extending over this smooth curve gives $\pi_n f=\beta\pi_m$ everywhere by separatedness. Dominance makes $\beta$ nonconstant. Thus $\beta(t)=[k]t+c$ for a nonzero integer $k$ and a point $c$.

On a dense open of levels, $f$ induces dominant morphisms $Y\to Y$ because the generic map is generically finite. Each is an automorphism. A nowhere vanishing top form pulls back to a nonzero scalar multiple of itself, so the morphism is étale, hence finite étale by properness. The product is simply connected over the complex numbers, and the result in any characteristic-zero field follows by descending finite data. This family of automorphisms is constant since the derivative in each base direction gives a global vector field on $Y$ and there are none. We conclude that the map on blowdowns is $a\times\beta$ for a fixed automorphism $a$ of $Y$. The equality after composition with the blowdowns holds everywhere by separatedness.

Every preimage of a marked target level is a marked source level. Otherwise the inverse image of the first target center near such a level has codimension at least two, since $a\times\beta$ is étale and the source is unmodified there. Its ideal must be invertible by pullback of the target exceptional divisor under the dominant map, a contradiction. Thus
$$
 ([n]\beta)^{-1}(S)\subseteq [m]^{-1}(S).
$$

Put $b=nk$ and $c'=[n]c$. Choose preimages $t_0,t_1$ of $0,P$ under $t\mapsto[b]t+c'$. Then $[m]t_i=j_iP$ for $j_i\in I$. Subtraction gives $b(j_1-j_0)=m$ by infinite order. In particular $A=m/b$ is an integer. Taking a preimage of each $jP\in S$ gives
$$
 j_0+A I\subseteq I
$$
because $[m]t=[A]\big([b]t\big)= [A]\big(jP-c'\big)$. This inclusion is equality by cardinality. Comparing the extremes forces $|A|=1$, and reflection is excluded because the set contains $1$ but misses $h-1$. Thus $A=1$, $j_0=0$, and $c'=0$. We have proved
$$
 n\mid m,\qquad [n]\beta=[m].
$$

## 4. Recovering the isomorphism test

Factor $f$ through the pullback of $V_{n,q}$ by $\beta$ on the source base. This pullback is canonically $V_{m,q}$ because $[n]\beta=[m]$. The induced map $V_{m,p}\to V_{m,q}$ is dominant by dimension and is over the identity of $B$. The resulting $a\times\mathrm{id}$ matches the first centers exactly. In fact each target center pulls back inside the source center at its level by the same Cartier argument, and equality follows by irreducibility and equal dimensions. Apply the same argument on the first blowups to match the second quadric centers. Thus the induced map is an isomorphism by functoriality and agreement on the dense open. These conditions on $a$ are precisely those on the index-one models. Every center is repeated by the same étale base change on both sides, so one may identify the normal coordinates to each repeated level by the differential of $[m]$. Hence $p\sim q$ is necessary.

Conversely an isomorphism of the index-one models exists over $\mathbb Q$ for rational parameters with $p\sim q$ and is over the identity of $B$. Pull it back along $[m]$ and use the natural map to index $n$ induced by $[m/n]$. Every dominant map has this form geometrically up to the possible translation $c\in B[n]$ in the base map. In particular its degree is $(m/n)^2$ and it is finite étale. The degree and étaleness descend, and the universal reduction is already rational. This proves the assertions.
