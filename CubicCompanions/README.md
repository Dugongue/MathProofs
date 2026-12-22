# Exact genera of smooth cubics and punctual shortest schemes

For every positive integer $m$ we construct three genera over $\mathbb Q$, each of size **exactly** $2^m$.

* Smooth cubic hypersurfaces in $6m$ variables, with projective linear equivalence.
* Local Artin algebras of Hilbert function $(1,6m,6m,1)$, with algebra isomorphism.
* Cubic forms in $12m+2$ variables, with projective linear equivalence. Each has geometric symmetric border rank $12m+2$ and a unique shortest spanning scheme, even infinitesimally. This scheme is smoothable and supported at one rational point. Its coordinate algebra is the corresponding member of the second genus.

Here a genus includes **all** rational objects of the indicated type equivalent to the given one over every completion, including the real place. For forms we allow an overall scalar. The three sets of classes correspond bijectively. The count grows with dimension. It gives no infinite genus in fixed dimension.

For wider context see David Ganz on [companions of sixfolds](https://hexagonmath.org/pdf/2612.01546v1) and [minimal border rank](https://hexagonmath.org/pdf/2612.04058v1). Our equivalences are linear on the cubic side. The argument below uses neither a transfer of abstract variety isomorphisms nor a complexity reduction.

## 1. The complete list of étale algebras

Choose disjoint pairs of distinct primes $p_i,q_i$, all congruent to 1 modulo 8, with $q_i$ congruent to 1 modulo $p_i$. Dirichlet's theorem supplies them successively. Write $K_i=\mathbb Q(\sqrt{p_i},\sqrt{q_i})$. Independently choose one algebra per row and take their product $E$.

$$
K_i\times\mathbb Q^2
\qquad\text{or}\qquad
\mathbb Q(\sqrt{p_i})\times\mathbb Q(\sqrt{q_i})\times\mathbb Q(\sqrt{p_iq_i}).
$$

Every local decomposition group in the biquadratic group is cyclic. Away from the two primes this follows from unramifiedness, with splitting at 2 and infinity. At either prime the other radicand is a square by reciprocity and Hensel's lemma. Restricted to any subgroup of order two, both six-point sets have two fixed points and two free orbits. This proves local equivalence. Globally the quartic factors distinguish the choices.

To see exhaustiveness, a locally equivalent algebra is étale by descent. Take a common finite Galois splitting field. The permutation characters agree by Chebotarev, since at unramified primes Frobenius counts degree-one factors. Elements acting trivially on the first set fix every point on the other. Thus both actions factor through the compositum group $G=(C_2)^{2m}$ by independence of the prime square classes.

In the dual vector space the nontrivial characters occurring are exactly the nonzero vectors of the $m$ independent coordinate planes, each once. An orbit $G/H$ contributes each character of the annihilator of $H$ once, by the regular representation of the quotient. Any such subspace with positive dimension lies in a single plane, since a sum across planes is missing. So each plane contributes one quartic orbit or three quadratic orbits. The degree forces exactly two fixed points per quartic orbit in total. This proves the count.

## 2. Smooth cubics and projective descent

Set $f_E(x)=\operatorname{Tr}_{E/\mathbb Q}(x^3)$. It becomes a sum of independent cubes, hence defines a smooth hypersurface. Over an algebraic closure the space spanned by first derivatives is the span of the coordinate squares. The only squares in it up to scale are those coordinate squares, by the cross terms. Thus the unordered set of coordinate lines in the dual is intrinsic and recovers the étale algebra by Galois descent.

Any companion is geometrically equivalent to this diagonal form. Indeed the finite type scheme of equivalences has a point over a completion, hence a geometric point. Its intrinsic lines yield an algebra $D$ in the genus above. Choosing a generator on one line per orbit over its field of definition and taking all conjugates gives coordinates identifying the original vector space with $D$. Uniqueness of the coefficients then gives the companion as $\operatorname{Tr}_D(a x^3)$ for a unit $a$. Over each completion a projective equivalence permutes the lines and rescales them. The permutation descends as an étale isomorphism and the rescalings form a unit tuple. Consequently $a$ locally belongs to a scalar times cubes.

In $D\otimes D$ the ratio $(a\otimes1)/(1\otimes a)$ is therefore locally a cube everywhere. This implies it is a cube globally on each number field factor. Indeed an irreducible cubic binomial has a transitive Galois group containing a three-cycle, giving a place without a root by Chebotarev. Take a field factor $L$ of $D$ of degree $d$ equal to 1, 2 or 4. Norm down from $D\otimes L$ shows that $a^d/N_{L/\mathbb Q}(a_L)$ is a cube in $D$. Since $3$ is coprime to $d$, the original coefficient is a scalar times a cube globally. This proves the first assertion.

## 3. Passing to a single support point

For a concise cubic $f$ with symmetric polarization $T$ normalized by $T(x,x,x)=f(x)$ on $U$, form the graded algebra

$$
A(f)=k\oplus U\oplus U^*\oplus ks,
\qquad xy=T(x,y,-),\quad x\ell=\ell(x)s.
$$

All other positive-degree products vanish. Symmetry proves associativity. Concision means contraction is injective, so the products span $U^*$ by duality. The grading induces the radical filtration. Triple multiplication on the first layer recovers $f$ with values in the socle line. Conversely a similarity of cubics induces an algebra isomorphism by acting on the dual by the inverse transpose times the similarity scalar, and on the socle by that scalar.

Every algebra locally isomorphic to $A(f_E)$ has this presentation over $\mathbb Q$. Indeed it is geometrically isomorphic by the same finite type argument. In characteristic zero the radical commutes with separable extension, so the residue field is rational and the layer sizes and perfect layer pairing descend. Write $J$ for the radical. Lift $U=J/J^2$ and $U^*=J^2/J^3$ linearly after choosing $s$ in $J^3$. The sole extra product term is a symmetric bilinear form $b(x,y)s$ in the first-layer products. Replacing the lift of $x$ by itself minus the lift of $b(x,-)/2$ kills it because $J^4=0$. Thus the second genus is exactly the first.

## 4. A cubic on the whole algebra

Write $A=A(f_E)$, $n=\dim A$, and let $\lambda$ extract the coefficient of $s$. Put $F_A(a)=\lambda(a^3)$. The pairing $\lambda(ab)$ is perfect by the graded description. We detail the general incidence argument in [Marked slices](Slices.md). It gives the unique length $n$ scheme $\operatorname{Spec} A$ in the projective space of lines in $A^*$, embedded by all elements of $A$. Shorter schemes are impossible.

Every rational companion $F'$ has a rational vector $e$ giving an invertible slice, since the determinant is geometrically nonzero as a polynomial. The slice construction produces an algebra $B$ and a perfect functional $\mu$. Over each completion a similarity identifies the marked vector with some $u$ in $A$. Invertibility forces $u$ to be a unit and the new product is $xy/u$, isomorphic to the old one by division by $u$. Hence $B$ belongs to the second genus. Conversely on any such $B$, fix the graded functional $\lambda$. By perfectness $\mu=\lambda(v\,-)$ for a unit $v$. Divide $v$ by its nonzero rational residue. The resulting principal unit has a cube root by the finite binomial expansion in the nilpotent radical. Multiplication by that root gives projective equivalence to $F_B$. This proves exhaustiveness and injectivity.

## 5. Smoothing

Work over the algebraic closure. In split coordinates the positive-degree basis is $x_i,y_i,s$ with only $x_i^2=y_i$ and $x_i y_i=s$ nonzero. For one index the algebra is $k[x]/(x^4)$, smoothable by separating the roots. For more indices write $x,y$ for the last pair. Change only

$$
xy=s+t y,\qquad y^2=t s+t^2 y.
$$

The basis stays free. Associativity follows from $x(xy)=y^2$ and $x y^2=(xy)y$, with mixed triples zero. For $t\ne0$, $x^3=s+t y$ and $x^4=t x^3$, so $x^3/t^3$ splits off a one-dimensional factor. In the quotient by that idempotent, $y=-s/t$ and the remaining algebra is the smaller one with a single extra generator $z=x$ annihilating its radical and satisfying $z^2=c s$, where $c=-1/t$.

Deform this last relation to $z^2=c s+u z$. Associativity again follows from radical annihilation. When $u\ne0$, the idempotent $z/u+c s/u^2$ splits off one point and the quotient is precisely the smaller algebra. Products with a point preserve smoothability by taking disjoint unions. Twice taking closed limits in the space of algebra laws proves smoothability by induction. In the complete linear embedding these free families give flat families of schemes, and perfectness of the functional is open. Thus $F_A$ lies in the closure of sums of $n$ cubes. The invertible slice gives the matching lower bound.
