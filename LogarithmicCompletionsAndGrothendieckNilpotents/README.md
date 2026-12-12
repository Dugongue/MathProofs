# Independent genus-one nilpotents invisible at every selected logarithmic completion

Let $q_1,q_2,\ldots$ list the rational primes and set $a_i=q_{2i-1}q_{2i}$. Put $F=\mathbb Q(T_1,T_2,\ldots)$. Select one place of $F$ above each place $v$ of $\mathbb Q$ by the substitutions
$$
T_i\longmapsto\log_v a_i ,
$$
using the real logarithm at infinity and $\log_p p=0$ at finite places.

**Conditional part.** These are simultaneous field embeddings into $\mathbb R$ and the respective $\mathbb Q_p$ under the complex and $p$-adic logarithm independence results in OpenAI's December 12 release. See the [complex logarithm statements](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/ComplexLogarithms.lean) and the [finite-place manuscript](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-conjectures-of-Leopoldt-and-Gross-Kuzmin-December-11-2026/build/main.tex#L205-L223). We use the claims as hypotheses and make no independent verification claim.

**Theorem.** The common kernel of the corresponding completion maps
$$
K_0(\operatorname{Var}_F)\longrightarrow
K_0(\operatorname{Var}_{\mathbb R})\times
\prod_p K_0(\operatorname{Var}_{\mathbb Q_p})
$$
contains an isomorphic copy of the augmentation ideal of
$$
\mathbb Z[X_1,X_2,\ldots]/(X_i^2:i\ge1).
$$
The generators are differences of genus-one curves with a **single constant Jacobian**. Their squarefree monomials are linearly independent even modulo the affine line. In particular the kernel contains nilpotents of every index at least two. We use the specified family of places only. This assertion imposes no condition at the other valuations of the function field.

The algebraic construction is unconditional and already works with countably many classes over a one-variable rational function field. The logarithm hypotheses identify explicit compatible specializations on the whole countably generated field. The proof extends the [genus-one torsor construction](https://github.com/Dugongue/MathProofs/tree/main/GenusOneTorsorsGiveSquareZeroClassesInTheGrothendieckRing) and concerns a different question from [nonreducedness in characteristic zero](https://hexagonmath.org/pdf/2612.01162v1).

## The places

Any rational linear dependence of the real logarithms gives a multiplicative relation on clearing denominators, impossible by disjoint prime supports. For a finite $p$ the same calculation gives a positive rational number in the kernel of $\log_p$, hence a power of $p$. Indeed the logarithm is injective on $1+p\mathbb Z_p$ for odd $p$ and $1+4\mathbb Z_2$ at $2$, so a unit in the kernel is torsion. Every pair defining $a_i$ contains a prime different from $p$, which forces all exponents zero. The two independence hypotheses now give algebraic independence at each place, so every nonzero denominator stays nonzero. The completions are as displayed because the images contain $\mathbb Q$.

For $f_i=1+5T_i$, the value of $f_i$ is a fifth power at every selected place. The real assertion is automatic. For each $p$, $\log_p a_i\in p\mathbb Z_p$ by the unit decomposition. For $p\ne5$ use Hensel lifting at $1$. At $5$ the value lies in $1+25\mathbb Z_5$, the fifth powers of $1+5\mathbb Z_5$ by the logarithm isomorphism.

## Independent torsors with the same Jacobian

Take $E_0:y^2+y=x^3-x^2$. The tangent at $P=(0,0)$ gives $2P=(1,-1)$ and the line $y=-x$ gives $P+2P=-2P$, so $P$ has order five. Put $E=E_0/\langle P\rangle$. Dualizing the isogeny gives
$$
0\longrightarrow\mu_5\longrightarrow E\longrightarrow E_0\longrightarrow0
$$
over $\mathbb Q$. Write $\xi_i\in H^1(F,E)$ for the image of $f_i$ by Kummer theory and this inclusion. These classes are independent over $\mathbb F_5$. Indeed $E_0(F)=E_0(\mathbb Q)$ by descending one variable at a time, since maps from a projective line to an elliptic curve are constant. Each point involves only finitely many variables. The kernel of $F^*/F^{*5}\to H^1(F,E)$ therefore consists of images of constant classes by exactness. Taking the valuations at the distinct linear divisors $f_i=0$ proves independence.

Write $C_\xi$ for the torsor curve of class $\xi$ and
$$
x_i=[C_{\xi_i}]-[C_{2\xi_i}].
$$
Both curves become isomorphic to $E$ at each selected completion. Also $x_i^2=0$ already in the full ring. Indeed the three products in its square correspond to $(\xi_i,\xi_i)$, $(\xi_i,2\xi_i)$ and $(2\xi_i,2\xi_i)$. The coefficient vectors are nonzero modulo five, and $\operatorname{SL}_2(\mathbb Z)$ acts transitively on these nonzero vectors modulo five by elementary matrices. Each matrix acts by an automorphism of $E^2$, so the three twists are isomorphic.

## Distinguishing all squarefree products

Work modulo $\mathbb L=[\mathbb A^1]$. By the Larsen–Lunts description in characteristic zero, classes of smooth projective geometrically integral varieties can be distinguished here by their stable birational classes. Equivalently, for the required independence one may use the stable birational measure from Bittner's presentation, sending a smooth projective connected variety to its stable birational class. In a blowup along a smooth center the exceptional projective bundle has the stable birational class of the center. The measure kills $\mathbb L$ and its multiples.

Two products of torsor curves that are stably birational are isomorphic as torsors up to an isomorphism of the acting abelian varieties. Indeed their Albanese varieties with their Albanese torsors are stable birational invariants for smooth projective varieties. In this case this also follows directly. Over an algebraic closure rational maps from a smooth variety to an abelian variety extend, and every map from a projective space into one is constant. Thus the two inverse stable birational maps induce inverse maps on the torsor factors, descending over $F$. Isomorphisms of abelian torsors are translations followed by group isomorphisms after choosing origins.

Here $\operatorname{End}_F(E)=\mathbb Z$. An endomorphism acts faithfully on the tangent line by a scalar in $F$, and the scalar is an algebraic integer by the complex lattice description after embedding $F$ into $\mathbb C$. It therefore lies in $\mathbb Z$ since $\mathbb Q$ is relatively algebraically closed in $F$. Consequently the allowable group automorphisms for $r$ factors are precisely $\operatorname{GL}_r(\mathbb Z)$.

Expand $\prod_{i\in I}x_i$ for a finite nonempty ordered index set $I$ of size $r$. Its terms have torsor columns $(c_i\xi_i)_{i\in I}$ with $c_i\in\{1,2\}$. Their span in $H^1(F,E)[5]$ recovers $I$, so no other index set can cancel them. For the same $I$, an isomorphism between two columns would force its integral matrix to reduce modulo five to the diagonal matrix with entries $c'_i/c_i$, by independence. The determinant must be $\pm1$ modulo five. Since $2$ has order four and $2^2=-1$ modulo five, this requires that the two counts of entries equal to $2$ have the same parity. Thus isomorphic terms have the **same sign**. No squarefree product vanishes or cancels against any other. The unit is distinguished by Albanese dimension zero.

This proves the claimed embedding. For $r\ge1$, the element $x_1+\cdots+x_r$ has $r$th power $r!\,x_1\cdots x_r\ne0$ and $(r+1)$st power zero. The one-variable version of the algebraic argument uses $1+5iT$ for $i\ge1$, whose distinct linear divisors give the same independence.
