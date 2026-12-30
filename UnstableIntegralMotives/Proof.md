# Integral noncommutative motives without stabilization

Let $U(X)$ denote the integral additive noncommutative motive of the dg category of perfect complexes on a smooth projective variety $X$. We use the category with
$$
\operatorname{Hom}(U(X),U(Y))=K_0(X\times Y)
$$
and composition by convolution of kernels. This is the smooth projective part of the integral noncommutative Chow category, as in [Tabuada, *Recent developments on noncommutative motives*, Section 2](https://math.mit.edu/~tabuada/Survey_Tabuada.pdf#page=5). The identity is the diagonal sheaf. Thus an isomorphism below gives mutually inverse **classes** of integral kernels. No equivalence of derived categories is asserted.

**Theorem.** Let $A,B$ be abelian varieties over a field of characteristic zero. Suppose
$$
B\times A^r\simeq A^{r+1}\qquad(r\geq 1).
$$
Then $U(B)\simeq U(A)$ integrally. The same holds in arbitrary characteristic if, in the isogeny decomposition of $A$ over the ground field, no simple factor of multiplicity one has both odd dimension and quaternion division endomorphism algebra over its center.

In particular the nonisomorphic quaternionic pair of [Ganz, *The Grothendieck ring of varieties is not reduced in characteristic zero*](https://hexagonmath.org/pdf/2612.01162v1), Corollary 8.2 and Proposition 8.6, has isomorphic integral additive noncommutative motives even before passing to the split Grothendieck group. Their derived categories are inequivalent, and their integral Chow motives are distinguished by first integral homology over $\mathbb C$. The theorem does not decide Question 12.2 there about the Grothendieck ring of pretriangulated categories.

## 1. What has to be glued

We use Sections 1–3 of [Integral stabilization for abelian motives and the nilradical](../IntegralMotiveStabilization/Proof.md). Here is the precise variant needed. In any additive category suppose $f,g:M\to N$ are isomorphisms over $\mathbb Z[1/s]$ and $\mathbb Z_{(S)}$, respectively, where $S$ is a finite nonempty set of primes, $s$ their product and $\mathbb Z_{(S)}$ inverts all primes outside $S$. If rationally
$$
f^{-1}g=\prod_j(1+x_j),\qquad x_j\in\operatorname{End}(M)_{\mathbb Q},\qquad x_j^{b_j}=0,
$$
then $M\simeq N$ integrally.

Indeed write $x_j=c_j y_j$ with $c_j\in\mathbb Q$ and $y_j$ integral and nilpotent. After clearing denominators the specified power of a lift may be torsion, in which case multiplying the lift by its torsion annihilator suffices. Use the polynomial word $\prod_j(1+z_j y_j)$ with polynomial inverse given by the reversed product of finite geometric series. The proof of Section 1 of the cited note works unchanged, with this word replacing the elementary word and with no extra summand. In particular the exact polynomial inverse identities hold integrally. The adjustment at $S$ uses only finitely many torsion coefficients, even when the morphism groups have unbounded torsion.

Write $E=\operatorname{End}^0(A)$ for the rational endomorphism algebra. Section 2 of that note supplies quasi-isogenies $a_0,a_1:A\to B$ invertible over the two indicated rings for a suitable $S$, with $a_0^{-1}a_1$ a product of commutators in $E^\times$. Section 3 shows that pushforward of kernels yields the required local isomorphisms $f,g$. We will prove that on $U(A)_{\mathbb Q}$ each such commutator is a product of units $1+x$ with $x$ nilpotent. This suffices by the preceding paragraph.

## 2. The rational action and complementary degrees

Pass by a rational isogeny to a product of powers $X^m$ of pairwise nonisogenous simple varieties $X$. The action is the external tensor product on the factors, by the graph formula and its extension to quasi-isogenies. Conjugation by an isomorphism and tensoring with identities preserve the required factorization. We can work with one power at a time.

For an abelian variety $Y$ of dimension $g$, use rational Chern character on all products of abelian varieties. It identifies rational kernel classes with Chow correspondences of all codimensions, compatibly with convolution by Grothendieck–Riemann–Roch since the tangent bundles are trivial. Graphs and their transposes go to the corresponding cycles for the same reason. We may therefore work with the rational Chow decomposition
$$
U(Y)_{\mathbb Q}=\bigoplus_{i=0}^{2g} V_i
$$
in the idempotent completion, where pullback by $[n]$ acts by $n^i$. The pullback action of $\operatorname{End}^0(Y)^{\rm op}$ on $V_i$ is multiplicative polynomial homogeneous of degree $i$ by [Moonen, Section 2, especially Corollary 2.6](https://arxiv.org/pdf/1110.4264#page=8), using the Deninger–Murre and Künnemann decompositions. Using the idempotent completion does not enlarge the endomorphisms of the whole object.

For quasi-isogenies pushforward equals degree times inverse pullback, with degree extended multiplicatively by fractions. The assertion holds for isogenies by the projection formula and rational invertibility. Thus on commutators it suffices to work with pullbacks, allowing inverses and reversing order. Moreover $V_i\simeq V_{2g-i}$ without any equivariance requirement. Indeed the Poincaré Fourier–Mukai transform exchanges pushforward by $[2]$ with pullback by $[2]$ on the dual by Section 3 of the stabilization note. The former acts by $2^{2g-i}$ on $V_i$. A polarization identifies the dual rationally with $Y$ compatibly with scalar multiplication.

If $m\geq2$, the commutator subgroup of $\mathrm{GL}_m(\operatorname{End}^0(X))$ is generated by transvections, by elimination over a division ring and the Dieudonné determinant. The pullback of $1+t e$ for $e$ a single off-diagonal entry is polynomial in $t$. Its value $u$ at $1$ is unipotent because the values at nonnegative integers $n$ are $u^n$, so a sufficiently high forward difference at zero gives $(u-1)^b=0$. This treats every repeated factor.

Suppose now $m=1$, $Y=X$. Pair the degrees $i$ and $2g-i$ for $i<g$. On either member every commutator acts by a commutator of units. After identifying these isomorphic objects the elementary identity from Section 2 of the stabilization note expresses $\operatorname{diag}([u,v],1)$ as a product of transvections, and likewise with the entries reversed. These are units of the required kind, extended by the identity on the other degrees. It remains to treat only $V_g$.

## 3. An algebra lemma in middle degree

Let $D$ be a central division algebra of degree $d>1$ over a number field $F$. Suppose $\rho:D\to H$ is a unital multiplicative polynomial over $\mathbb Q$ homogeneous of degree $g$, where $H$ is any rational algebra. Assume
$$
g\not\equiv 1,-1\pmod d .
$$
Then every commutator from $D^\times$ acts through a product of units $1+x$ with $x^2=0$ in $H$.

To prove this, take the rational span $C$ of $\rho(D^\times)$. This is a finite-dimensional algebra because the polynomial has finitely many coefficients and is multiplicative. Left multiplication on $C$ gives a faithful representation of $C$ and an algebraic representation of $G=\operatorname{Res}_{F/\mathbb Q}\mathrm{GL}_1(D)$. Indeed the rational points are dense in this principal open of affine space, so the polynomial takes values in $C$ and the identities persist after base change. Over $\overline{\mathbb Q}$ the group is a product of copies of $\mathrm{GL}_d$, indexed by embeddings of $F$. Complete reducibility in characteristic zero and the span property show that $C$ is semisimple. Each geometric simple block is the full matrix algebra on an irreducible constituent $W$, with different blocks corresponding to inequivalent constituents.

We record the descent bound needed here. For a simple factor of $C$ with center $L$, its index divides $d$. To see this, fix an embedding of $L$ and its geometric block $\operatorname{End}(W)$. Over $\overline{\mathbb Q}$ write $W$ as the tensor product of the irreducible representations of the split factors with their respective highest weights. Use fixed rational models of these representations of split $\mathrm{GL}_d$. The Galois group over $L$ preserves the tuple of highest weights under permutation of the embeddings, since it fixes this block and the additional twisting on the split group is inner on each factor.

More explicitly the descent on $G$ consists of ordinary action on coefficients, permutation of the factors and conjugation on each factor by a projective matrix. Lift each projective matrix to determinant one over $\overline{\mathbb Q}$. All data may be chosen through a finite Galois extension, enlarging a splitting field to include these finitely many lifts. On $W$ apply the coefficient action, permute the tensor factors and act by the lifted matrices. These semilinear operators induce exactly the descent on $\operatorname{End}(W)$, since they implement it on the group image which spans the block. In a composition the lifts differ from the prescribed lift by central $d$-th roots of unity in each factor. These act by scalar $d$-th roots on $W$. Hence the projective descent cocycle has scalar obstruction killed by $d$, or equivalently the $d$-fold tensor power descends as an endomorphism algebra of an actual vector space. The Brauer exponent divides $d$. For clarity, choose a degree-$d$ extension of $L$ of full local degree at the finitely many finite places with nonzero invariant and totally imaginary above each ramified real place. Such an extension exists by weak approximation on monic polynomials, imposing Eisenstein conditions at the specified finite places and one auxiliary place, and no real roots at the indicated real places (which occur only for even $d$). Local invariants multiply by the local degrees and so vanish. The Albert–Brauer–Hasse–Noether theorem gives splitting over this extension, proving the index bound.

A noncharacter irreducible constituent has dimension at least $d$. Equality requires just one noncharacter factor, the standard or dual representation up to determinant twist. Indeed the Weyl dimension formula is strictly increasing in each successive highest-weight difference, and the individual fundamental representations have dimensions $\binom dj$. All other factors in the equality case are determinant powers. Thus the simultaneous scalar $z$ would act with exponent congruent to $1$ or $-1$ modulo $d$, whereas homogeneity gives exponent $g$. This excludes equality.

It follows that every noncommutative block over its center has degree $\dim W>d$ and index at most $d$. It is a matrix algebra of size at least two over a division ring. Its unit commutators are products of elementary transvections, and the character blocks have trivial commutators. Extending by identities on the other blocks proves the lemma.

## 4. Conclusion

Apply Section 3 with $D=\operatorname{End}^0(X)^{\rm op}$ and $H=\operatorname{End}(V_g)$, ignoring a zero summand. A commutative $D$ needs no argument. For noncommutative $D$, one always has $d\mid 2g$. Indeed the rational Tate module at a prime different from the characteristic, extended to an algebraic closure of its coefficient field, is a module over a product of degree-$d$ matrix algebras and has dimension $2g$. Thus $g\equiv\pm1\bmod d$ can occur only for $d=2$ and odd $g$.

In characteristic zero even that case is impossible. Descend $X$ and a finite rational basis of its endomorphisms to a finitely generated field and embed it in $\mathbb C$. Rational first homology then carries a unital action of the division algebra $\operatorname{End}^0(X)$, so $[F : \mathbb Q]d^2$ divides $2g$. In particular a quaternion algebra forces $g$ even. In positive characteristic the stated hypothesis excludes precisely the remaining case of this argument. The middle-degree lemma now supplies the last factors in Section 2, and Section 1 glues the desired integral isomorphism.
