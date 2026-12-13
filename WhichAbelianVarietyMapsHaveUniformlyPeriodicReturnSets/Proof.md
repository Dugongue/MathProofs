# Which self-maps of abelian varieties have uniformly periodic return sets?

Let $A$ be an abelian variety over a number field $k$ and $f:A\to A$ any morphism over $k$. Write $f(x)=u(x)+a$ with $u$ a group endomorphism, by rigidity. Set $g=\dim A$, $B=u^g(A)$ and $Y=f^g(A)$, a translate of $B$. The images stabilize by dimension. On $Y$, the linear part $\phi=u|_B$ is an isogeny.

Consider the following property for **every** closed $V\subset A_{\bar k}$ and every $d\ge1$. There exist $N,M\ge1$ such that
$$
f^n(P)\in V\quad\Longleftrightarrow\quad f^{n+M}(P)\in V
\qquad(n\ge N,\ [k(P):k]\le d). \tag{1}
$$
Both constants are independent of the starting point and the field of definition within the degree bound.

**Classification.** Property (1) holds exactly when $Y$ contains a geometric periodic point of $f$ and one of the following alternatives holds.

1. $\phi$ has finite order.
2. Every abelian subvariety of $B_{\bar k}$ is periodic under $\phi$, and no eigenvalue of $\phi$ on $H_1(B(\mathbb C),\mathbb Q)$ is an algebraic unit.

The choice of complex embedding is immaterial, since the minimal polynomial is that in the rational endomorphism algebra, which acts faithfully. Equivalently, one may require (1) for every fixed finitely generated extension $F/k$, with $[F(P):F]\le d$, keeping the target defined over $\bar k$ and allowing $N,M$ to depend on $F$. In either formulation it suffices to test hypersurface sections for any projective embedding, since finite intersections preserve (1).

For a polarized isogeny of weight $q>1$, the only condition is periodicity of all abelian subvarieties. Indeed a polarization gives a positive definite Hermitian form for which the complex analytic representation scales lengths by $\sqrt q$. All homology eigenvalues and their algebraic conjugates thus have absolute value $\sqrt q$, excluding units. Already on an elliptic curve with complex multiplication by $\mathbb Z[i]$, the map $(2+i,2-i)$ on its square is polarized but fails the test. The diagonal is not periodic since $(2+i)/(2-i)$ is not a root of unity.

[Goel, Hexagon 2612.00876v2](https://hexagonmath.org/2612.00876v2) considers decidability for specified orbit data. Here a single starting time must work across the entire bounded-degree set. We do not claim an effective cutoff. The sufficiency proof uses [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem B and (1.2)](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf) as a preprint input. Necessity is independent of that input.

## 1. Reductions

We may freely enlarge $k$ by a fixed finite extension because the two notions of bounded degree differ by at most its degree. Property (1) is unchanged on replacing $f$ by any positive power. In one direction take a multiple of the period divisible by that power's exponent. In the other apply the result for the power separately to each residue class, starting at the corresponding fixed iterate of $P$. It is also unchanged on passing to $f|_Y$, since all orbits enter $Y$ by time $g$ and all closed subsets of $Y$ are closed in $A$. Equivalence under translation of coordinates by an algebraic point is immediate.

Identify $Y$ with $B$, so the restricted map is $x\mapsto\phi x+b$. Modulo $(\phi-1)B$ it induces translation by $\bar b$. If $\bar b$ is nontorsion, take the preimage of zero as target and $P_n=-nb$ as starting points. The unique hit is at time $n$, contradicting (1). If $\bar b$ is torsion, lift it to a torsion point $t$ of $B$ by divisibility of $(\phi-1)B$. A translation of coordinates changes the map to $x\mapsto\phi x+t$, which preserves the finite subgroup killed by the order of $t$ and hence has a periodic point.

Thus a periodic point is necessary. Given one, a positive iterate based there is a group isogeny. Both alternatives of the classification are invariant under taking positive powers, including the condition on units. It remains to treat a group isogeny $\phi$ on $B$. The finite-order case is immediate.

## 2. Necessary conditions on an isogeny

There is a single number field $L$ over which every abelian subvariety $C$ of $B_{\bar k}$ has dense $L$-points. Indeed, choose an isogeny from a product of geometrically simple abelian varieties onto $B$ by Poincaré reducibility. On each factor choose one algebraic nontorsion point. Such points exist since a generically finite map to projective space supplies infinitely many bounded-degree points, whereas bounded-degree torsion is finite by Northcott for a symmetric ample canonical height. The multiples are dense on a simple factor because the identity component of their closure is positive-dimensional. Thus $B(L)$ is dense for some $L$. Enlarge $L$ to define all geometric endomorphisms, possible by finite generation of their additive group via the injection into integral homology endomorphisms. Every $C$ is the image of an endomorphism by Poincaré reducibility and clearing denominators. This proves the assertion.

Apply (1) with target $C$ and degree bound $[L:k]$. For $n\ge N$ the connected identity component of $\phi^{-n}C$ has dense $L$-points, each mapped into $C$ at time $n+M$. At time $n$ this component maps onto $C$ by dimension. Consequently $\phi^M C=C$.

Choose simple abelian subvarieties $S_i$ whose addition map $\mu:\prod_i S_i\to B$ is an isogeny. After taking a power we may suppose each is invariant. Write $\alpha_i=\phi|_{S_i}$. Since $\operatorname{End}^0(S_i)$ is a division algebra, $\mathbb Q[\alpha_i]$ is a number field. The element $\alpha_i$ is integral by its action on integral homology, and the homology eigenvalues on $S_i$ are conjugates of $\alpha_i$. If it is a unit, its inverse is an integral polynomial in $\alpha_i$, so it acts as an automorphism. If this automorphism has infinite order, choose a nontorsion point $T$ on $S_i$. No positive power fixes $T$ since $\alpha_i^m-1$ is a nonzero endomorphism of a simple variety, hence an isogeny. Starting at $\alpha_i^{-n}T$ gives a unique hit on $\{T\}$ at time $n$, over one fixed number field. Thus all unit factors must have finite order.

Take another power to make those factors fixed pointwise. If all factors are fixed, so is $B$. We exclude the mixed case. Let $S$ be a fixed simple factor and $T$ a nonunit simple factor, with restriction $\alpha$. Choose a nontorsion $y\in T(L')$ over a fixed number field. The points $y_n=\alpha^n y$ are pairwise distinct by simplicity. In a projective embedding of $T$, there are two coordinate linear forms $\ell_0,\ell_1$ with $[\ell_0(y_n):\ell_1(y_n)]$ taking infinitely many distinct defined values. Indeed one affine chart contains infinitely many of the points, and finitely many coordinate ratios separate them there.

Choose an integral curve $D\subset S$ and a finite surjection $h:D\to\mathbb P^1$ (by taking a linear projection), all over a fixed enlargement of $L'$. For $(x,z)\in D\times T$ use the incidence condition
$$
 h_0(x)\ell_1(z)=h_1(x)\ell_0(z)
$$
in homogeneous coordinates of $h$. To interpret it inside $B$, use a quasi-inverse $\nu:B\to\prod S_i$ with $\nu\mu=[m]$ for some $m>0$. This isogeny intertwines the actions because $\mu$ does. Take as target the inverse image of the incidence set under $\nu$ followed by projection to $S\times T$. For any defined ratio at time $n$, choose $x_n$ over that value of $h$ and lift $(x_n,y)$, with other coordinates zero, through $\nu$ to $P_n$. All degrees are bounded by a fixed constant using $\deg h$ and $\deg\nu$. At time $n$ this point hits. If (1) held, at every later time in the same residue class it would hit as well. Thus all defined ratios in each residue class after the cutoff would coincide. This contradicts the infinite image and finishes necessity.

## 3. Controlling the field discriminant by balancing with units

Assume alternative 2. We prove the following estimate for each fixed degree bound, writing $H$ for a Néron–Tate height attached to a symmetric ample bundle on $B$. For constants $C>0$ and $\rho>1$,
$$
 \delta(k(\phi^n P))\ \le\ C(1+\rho^{-n} H(\phi^n P)),\qquad
 \delta(E)=\frac{\log|\operatorname{disc} E|}{[E : \mathbb Q]}. \tag{2}
$$
The estimate is trivial in dimension zero. In positive dimension, use the simple factors and addition isogeny of Section 2, defined over a fixed enlargement of $k$. We may prove (2) after replacing $\phi$ by a power fixing the factors, since applying the resulting estimate to each of finitely many starting iterates only changes the constants and exponential base. Enlarging the number field on the left only increases the log root discriminant.

Lift $P$ through $\mu$ to a tuple $(P_i)$ of bounded degree. For each $i$ put $K_i=\mathbb Q[\alpha_i]$ and
$$
 b_i=|\operatorname{Norm}_{K_i/\mathbb Q}\alpha_i|^{1/[K_i : \mathbb Q]}>1.
$$
There are units $\epsilon_{i,n}$ of the order $\mathbb Z[\alpha_i]$ such that $\beta_{i,n}=\alpha_i^n\epsilon_{i,n}$ satisfies
$$
 |\sigma(\beta_{i,n})|\asymp b_i^n
$$
for every embedding $\sigma$ with constants independent of $n$. Indeed the differences $n(\log b_i-\log|\sigma\alpha_i|)$ are conjugation-invariant and sum to zero. Apply Dirichlet's unit theorem and a bounded fundamental domain. The order's units have finite index in those of the full ring of integers since they contain all units congruent to one modulo a nonzero rational integer taking the full ring into the order.

Put $Q_i=\epsilon_{i,n}^{-1}P_i$. They are defined over the same bounded-degree field and $\phi^n P=\mu((\beta_{i,n}Q_i)_i)$. With fixed symmetric ample canonical heights $H_i$ on the factors,
$$
 H_i(Q_i)\ll b_i^{-2n}H_i(\beta_{i,n}Q_i).
$$
In fact the coefficients of $\beta_{i,n}^{-1}$ in a fixed power basis of $K_i$ are $O(b_i^{-n})$ by inverting the embedding matrix. On points modulo torsion tensored with $\mathbb Q$, the square root of $H_i$ is a norm. Each fixed power-basis endomorphism is bounded in this norm by comparison of ample heights, with additive constants eliminated by taking multiples. The triangle inequality proves the claim. The same height comparison on the product, using ampleness of the pullback through $\mu$, gives
$$
 \sum_i H_i(Q_i) \ll (\min_i b_i)^{-2n} H(\phi^n P).
$$

The field generated by the tuple $(Q_i)$ and the fixed ground field contains the hit. Its log root discriminant is $O(1+\sum H_i(Q_i))$. Indeed in projective charts the affine coordinates have heights bounded by this expression, and their number is fixed. Together with a fixed generator of the ground field they generate a field of bounded absolute degree. Take a primitive element by a linear combination with bounded integer coefficients, avoiding hyperplanes that equate distinct embeddings on a grid of side larger than the square of the degree. Its height has the same bound. By Mahler measure its primitive integral minimal polynomial has logarithmic coefficient size of this order. Multiplying the element by the leading coefficient gives an integral generator whose power-basis discriminant has logarithm of the same order by the root bound. The field discriminant divides this discriminant. Monotonicity of the log root discriminant in extensions follows from the discriminant tower formula. This proves (2).

## 4. Sufficiency by induction on target dimension

Use (1) first over number fields. We can decompose the target into its geometric irreducible components over a fixed enlarged ground field and combine cutoffs by maximum and periods by common multiple. Empty targets are clear. For a finite target, any hit on a nontorsion point is impossible for all sufficiently large $n$. Indeed the estimate on $\sum H_i(Q_i)$ in Section 3, applied to the finitely many residue classes used there, forces all $Q_i$ to be torsion by Northcott and the resulting uniform positive lower bound on nonzero heights of bounded-degree points. Then the hit is torsion. Moreover any torsion hit requires a torsion starting point since $\phi$ is an isogeny. On the finite set of bounded-degree torsion points eventual periodicity is automatic.

Now let $V$ be irreducible and positive-dimensional. If the connected translation stabilizer $C$ has positive dimension, pass to a power preserving $C$ **before** taking the quotient. The target is the full inverse image of its closed image under $B\to B/C$. The induced isogeny still satisfies alternative 2. Every abelian subvariety below lifts to one above by taking its full preimage, and homology below is a quotient of homology above. Thus the eigenvalues below are among powers of the original ones. The image target has dimension $\dim V-\dim C$, so induction and the power reduction of Section 1 give the result.

If the stabilizer is finite, $V$ is of general type. Here is a proof. Over $\mathbb C$ consider the Gauss map sending a smooth point to its translated tangent plane $U$ at zero. A positive-dimensional irreducible piece of a fibre would have all its translated tangents in $U$. Hence $U$ would contain the Lie algebra of a positive-dimensional abelian subvariety. Indeed the closures of successive sums of differences of the piece with itself stabilize by dimension to a subgroup, and generic smoothness of the sum maps gives the asserted containment. There are only countably many abelian subvarieties, since they are determined by rational homology subspaces. If the Gauss map had positive-dimensional general fibres, uncountability and closedness of each tangent containment on the smooth locus would supply a fixed positive-dimensional subgroup tangent generically to $V$. The differential of addition shows its sum with $V$ has dimension $\dim V$, so it stabilizes $V$, a contradiction. Therefore the Gauss map is generically finite onto its image. On a smooth projective resolution, top wedges of invariant one-forms from $B$ realize this map in Plücker coordinates on a dense open, proving bigness of the canonical bundle.

Apply the cited Theorem B to $V$ with empty boundary and the restriction of the ample height. There is a proper closed exceptional subset $Z\subset V$ such that, for hits $R=\phi^nP$ outside $Z$,
$$
 H(R)\ll 1+\delta(k(R))\ll 1+\rho^{-n}H(R).
$$
The constants are independent of $P,n$ at our fixed degree bound. Absorb the height term for all sufficiently large $n$. Northcott now places all these hits in a fixed finite subset of $V$. For those times membership in $V$ is equivalent to membership in the union of that finite subset and $Z$. Induction completes the proof.

## 5. Finitely generated extensions

Enlarge $k$ to define $V$ and replace $F$ by its compositum with this field, which does not increase relative degrees of points. For a transcendence basis $t$ of $F/k$, put $c=[F:k(t)]$. Apply the number-field assertion with degree bound $cd$. For each $P$ of degree at most $d$ over $F$, the field $F(P)$ has degree at most $cd$ over $k(t)$. Take an integral finite étale model of this extension over a nonempty open of affine $t$-space, shrinking to make $P$ a morphism to $A$. Closed points above $k$-rational tuples are dense by openness and each has degree at most $cd$. For each $n\ge N$ the inverse images of $V$ under $f^n(P)$ and $f^{n+M}(P)$ agree on these test points. If either closed inverse image contains the generic point, then the other contains a dense set and hence the generic point too. This is (1) over $F$ with the same constants. Taking $F=k$ gives the converse.

