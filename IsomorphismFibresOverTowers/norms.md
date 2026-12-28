# Multiplication, norms and all finite extensions

Let $L/K$ be any finite Galois extension of global fields. Let $X$ be the variety of the three-SL construction in the comparison theorem for multiplication on either algebra

$$
K\times L[\epsilon]/(\epsilon^2),\qquad
L\oplus L\oplus L^2,\quad
(a,b,u)(c,d,v)=(ac,bd,av+ud).
$$

For each finite $E/K$ put $M=LE$, $H=\operatorname{Gal}(M/E)$ and take decomposition groups $H_w$ at all places of $E$. Define

$$
N_E=N_{M/E}M^\times,\qquad
W_E=\ker\left(E^\times/N_E\longrightarrow
\prod_w E_w^\times/N_{M\otimes_E E_w/E_w}(M\otimes_E E_w)^\times\right).
$$

**Theorem.** The entire fibre of smooth projective varieties locally isomorphic to $X_E$ is identified with $W_E$ in the first case and $W_E^3$ in the second, with origin $X_E$. Every restriction uses the same scalar representatives in the larger field. In particular this treats nonnormal intermediate fields and inseparable base changes. By Tate's norm theorem (1967, p. 198, stated in [Theorem 1.1 here](https://arxiv.org/pdf/2503.14365)),

$$
W_E\simeq\operatorname{coker}\left(\bigoplus_w H_2(H_w,\mathbb Z)\longrightarrow H_2(H,\mathbb Z)\right).
$$

Indeed local norms at every place are equivalent to the idelic condition by surjectivity on units at unramified places. The restriction formula uses scalars, avoiding any assumption that subgroup inclusion gives the cohomological map in this direction.

**Ordinary descent.** We detail the extension of the argument in *Prescribing the full local-global obstruction in a multiplication orbit*. Write $R=L\otimes_K E$, a product of $[L:K]/[M:E]$ copies of $M$ by Galois theory. This remains true over imperfect $E$ since the first factor is separable and normal. Its norm image is $N_E$, compatibly with scalar extension.

Any bilinear tensor locally in the ordinary three-GL orbit can be made into multiplication. Choose inputs $x,y$ over $E$ with $L_x=T(x,-)$ and $R_y=T(-,y)$ invertible, using nonvanishing of the two determinant polynomials and infinitude of $E$. On the output space use

$$
u*v=T(R_y^{-1}u,L_x^{-1}v).
$$

For a local representation $T(a,b)=h(f(a)g(b))$ this is $h(h^{-1}(u)g(y)^{-1}f(x)^{-1}h^{-1}(v))$, hence isomorphic to the given algebra by multiplying on the left by the intervening unit after $h^{-1}$. Thus the new algebra $P$ is associative with identity $T(x,y)$ and has the required local isomorphisms.

An étale algebra locally isomorphic to $R$ is $R$. In a common Galois quotient Chebotarev forces its permutation character to equal that of a multiple of the regular $H$-set. The kernels then agree, and the induced $H$-set is free of the prescribed size.

In the first case $P$ is commutative. Its nilradical $J$ commutes with completion. In characteristic zero this follows from separability. In characteristic $p$ a uniformizer at the place is a $p$-basis both globally and locally by valuation independence and $[E:E^p]=[E_w:E_w^p]=p$. Thus the completion is separable over $E$ and reduced finite algebras stay reduced. Locally checking gives $J^2=0$ and $P/J$ étale. The annihilator of $J$ in the quotient singles out the scalar factor, and the complement is $R$ by the preceding paragraph. Formal étaleness lifts the quotient through $J$. The module $J$ has rank one on each component of $R$, recovering the algebra.

In the second case the centre is $R$ by linear base change and the same étale argument. The commutator span $J$ is a square-zero ideal by local comparison, free of rank two over $R$. Left and right actions of $P/J$ on it are scalar over $R$ by linear descent. Together they identify $P/J$ with $R\times R$, as can be checked locally. Lift the first idempotent through $J$ (correct a lift $u$ by subtracting $(u^2-u)/(2u-1)$ in the algebra it generates). Its complement and the centre split the quotient. A basis of $J$ now recovers the second product.

**Determinants.** The ordinary stabilizer of multiplication consists of $(L_a s,R_b s,L_a R_b s)$ for units $a,b$ and algebra automorphisms $s$. Evaluating the autotopy at one on either side proves this by cancellation, since the resulting left and right multiplications are invertible. On determinants use coordinates $(x,y,z)\mapsto(z/y,z/x,xy/z)$. This integral torus automorphism separates the two unit determinants and the automorphism determinant. The quotient by their images parametrizes all SL orbits in the ordinary orbit by determinant surjectivity.

For the first algebra both unit determinants are unrestricted by the scalar summand. The other factor has radical and quotient each carrying the same étale automorphism, with an independent unit scaling on the radical. The resulting squared permutation sign is one, leaving precisely all norms. For the second algebra unit determinants are norms of $a^3b$ and $ab^3$ for diagonal entries $a,b$, separately giving every norm. An automorphism acts through the centre with fourth power of its permutation sign. After removing this action it fixes the quotient by the left and right characterizations, and acts on $J$ by any invertible two by two matrix over $R$. Thus the remaining determinant image is exactly the norms of matrix determinants. These field arguments also hold locally for split products. Taking localization kernels and applying the comparison theorem proves the result, including exhaustion. Restriction is well-defined because norms of the base changed étale algebra contain the old norms.

## Prescriptions and a shared splitting field

For any finite abelian $B$ of exponent $m$, the class field construction in *Prescribing the full local-global obstruction in a multiplication orbit*, section “Constructing the extension”, supplies $G=B\times C_m$ with local exterior squares spanning precisely $\bigwedge^2 B$. This existence input uses Chebotarev, idelic class field theory and ramification chosen to realize each pair of generators in $B$, then mutual splitting for the last cyclic factor. Since $H_2(G,\mathbb Z)=\bigwedge^2G$ for abelian groups, the resulting ground fibres are $B$ and $B^3$. After extension one must use the actual local subgroups again.

In particular take the same locally cyclic $C_m^2$ extension as in the persistence construction. For every finite $E$ the local exterior squares vanish and $\bigwedge^2 H$ is cyclic of order $d=|H|/\exp H$ by invariant factors. Thus the first multiplication variety and the finite étale realization for $B=C_m$ with trivial auxiliary action have equal fibre sizes at every level. This numerical agreement alone supplies no identification of their restriction maps or stabilizers. The purely inseparable example in the comparison theorem shows why a general tensor cannot be treated by finite étale descent.

**The restriction maps actually differ.** Let $K$ be a global function field of characteristic $p$, take $m=p$ and put $E=K^{1/p}$. The finite étale fibre restricts bijectively since the Galois image is unchanged. In contrast the entire ground norm fibre dies although the new norm fibre still has order $p$. Indeed $LE=L^{1/p}$ by separability and equality of degrees over $E$. Frobenius identifies the extension $LE/E$ with $L/K$, including places, completions and norms. Under these identifications restriction takes $[a]$ to $[a^p]$, zero in a group of order $p$. Iteration for $m=p^s$ gives multiplication by $p^j$ after adjoining all $p^j$th roots. Thus even the diagrams of pointed sets cannot be identified.

## Étale multiplication as a second realization of the permutation fibres

For a rank $n$ finite étale algebra $R$ use its multiplication tensor with three GL factors and the quadratic construction. The comparison from algebra isomorphisms to tensor comparisons is split by unit normalization. More precisely every comparison from $R$ to $R'$ is a unique triple $(L_a s,R_b s,L_a R_b s)$ with $s$ an algebra isomorphism and $a,b$ units of $R'$, by the same argument over every test ring. Normalization respects composition. Thus the geometric comparison of the associated varieties remembers two extra unit factors, and quotienting by the target units recovers exactly the finite étale comparison.

All forms of this rational model over fields are exhausted by étale algebras of rank $n$. Indeed the automorphism scheme is the semidirect product of two copies of the unit torus with the algebra automorphism scheme. The split projection on first cohomology is surjective, and after twisting by any comparison class of algebras the kernel torus is two copies of the units of the corresponding étale algebra. Its first cohomology vanishes by Shapiro and Hilbert 90, so every fibre is a singleton. Equivalently one first descends the algebra and then trivializes the two unit torsors over it. These bijections commute with all extension maps and hence with localization. This transfers the full permutation examples and their strict intermediate images to rational smooth projective varieties of dimension $\binom{3n+11}{2}-1$. Rationality here follows from the explicit blowup for each representing algebra. Birational comparisons identify them all.
