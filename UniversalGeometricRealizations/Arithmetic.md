# One fixed section problem for all computably enumerable relations

## 1. One point condition on one section

The use of elliptic endomorphisms to model integers has an important precedent in [Denef's method, discussed by Moret-Bailly](https://arxiv.org/abs/math/0409103). We use the Davis–Putnam–Robinson–Matiyasevich theorem (DPRM) and the classical [universal Diophantine equation](https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/abs/universal-diophantine-equation/113EBF3D928DFC6011C52BECAE81A087).

Fix a computable enumeration $(W_e)$ of the computably enumerable subsets of $\mathbf N$, including zero in $\mathbf N$. Use the universal enumeration by programs, so the relation $x\in W_e$ is computably enumerable and complete for that class under computable many-one reductions.

**Theorem.** There exist a fixed elliptic curve $C$ with origin $o$, a smooth connected projective variety $Y$, a morphism $\pi:Y\to C$ and a closed subscheme
$$
 Z\subset\mathbf P^1\times\mathbf P^1\times Y
$$
such that for all complex numbers $e,x$ in the indicated affine charts,
$$
 \exists\,s:C\to Y,\quad \pi s=\operatorname{id}_C,\quad(e,x,s(o))\in Z
 \quad\Longleftrightarrow\quad e,x\in\mathbf N\ \text{and}\ x\in W_e .
$$
Section witnesses correspond bijectively to integer solutions of one fixed polynomial system with first two coordinates $e,x$. Smoothness is claimed for the total variety $Y$.

**Proof.** Choose the elliptic curve with periods $1,\tau$ for transcendental $\tau$ in the upper half plane. By elliptic uniformization it is projective. A pointed morphism lifts to an entire function with doubly periodic derivative, hence is linear after normalizing the lift at zero. Its scalar $\alpha$ satisfies $\alpha=a+b\tau$, $\alpha\tau=c+d\tau$ for integers $a,b,c,d$. Transcendence forces $\alpha=a=d$ and $b=c=0$. Thus the pointed maps are precisely the multiplications $[a]$. Any elliptic curve without complex multiplication works, including one over $\mathbf Q$ with nonintegral rational $j$ by integrality of CM $j$-invariants.

Apply DPRM to the universal relation. Express nonnegative variables by sums of four integer squares by Lagrange's theorem. Keep the two inputs with their own four-square equations. The result is a fixed finite system $P_a(n_1,\ldots,n_m)=0$ over $\mathbf Z$ whose integer solutions project onto precisely the relation, with $n_1=e,n_2=x$.

Take $Y=\operatorname{Bl}_{(o,\ldots,o)} C^{m+1}$, with blowdown $\beta$ and $\pi=\operatorname{pr}_0\beta$. On the exceptional divisor use homogeneous coordinates $[v_0:\cdots:v_m]$ from a common basis of the tangent line. For projective inputs $[e_0:e_1],[x_0:x_1]$, impose
$$
 e_0v_1=e_1v_0,\qquad x_0v_2=x_1v_0,\qquad P_a^{\mathrm{hom}}(v_0,v_1,\ldots,v_m)=0
$$
for every $a$. These equations on the exceptional divisor define $Z$, with homogenization in $v_0$.

The blowdown of a section meeting that divisor at $o$ has first coordinate the identity and all other coordinates pointed. It is therefore
$$
 t\longmapsto(t,[n_1]t,\ldots,[n_m]t).
$$
Conversely every such graph lifts uniquely to $Y$. The pulled-back ideal of the centre is the ideal of $o$ since the first coordinate is the identity, so it is invertible. Apply the universal property of the blowup. In local parameters the first coordinate is a uniformizer and the others have linear terms $n_i$ times that uniformizer. The lift meets the exceptional divisor at $[1:n_1:\cdots:n_m]$. The locus at infinity introduces no extra witness. This proves the theorem.

For the pullback of the product polarization of degree one on each factor, such a section has degree $1+\sum_i n_i^2$ by the degrees of elliptic multiplication maps. No computable bound in $e,x$ suffices for the least such degree on affirmative integer inputs. A bound would allow finite search of tuples and decide the universal relation. A sufficiently high multiple of the product polarization pulled back and diminished by the exceptional divisor is ample. Its degree on these sections is that multiple of $1+\sum_i n_i^2$ minus one, giving the same conclusion for an ample degree.

## 2. An interpretation inside a single bundle

Fix any smooth connected polarized complex projective surface $S$. Apply [the finite diagram construction](Diagrams.md) and [the ordinary Quot comparison](Quot.md) to $C$, $Y$, two input lines, the graph of $\pi$, the point $o$, and the relation $Z$ with its projections. All these schemes become entire ordinary Quot schemes of **one fixed slope-stable bundle** using also [the stable enlargement](Slope.md) on $S$. A graph or relation projection is read by containment of the corresponding kernels. Identify $C$ with its quotient space. A section is a family of quotients parametrized by $C$, equivalently a morphism $C\to Y$. Membership of $(s(t),t)$ in the graph is imposed by a flag incidence over the whole curve. The graph representative is unique by the graph isomorphism to $Y$. Membership of $(e,x,s(o))$ in $Z$ is another incidence at one point. The input points are the only varying data. All fibre Hilbert polynomials and flag lengths are fixed.

Thus the complexity comes from variation along the parameter curve. Quantifying only over points of fixed finite-type schemes with finitely many algebraic incidence conditions has constructible images by Chevalley's theorem. Such a test cannot have the indicated acceptance set on the complex input lines. This does not give undecidability for nonemptiness of an individual finite-type complex Quot scheme.

Include the addition graph of $C$ in the same finite diagram. Pointed morphisms $C\to C$ give the ring of integers with pointwise addition read by this graph and multiplication by composition. All polynomial identities are identities of actual morphisms.

## 3. Finitely presented finitary algebras, categories and their arrows

Work with finite many-sorted signatures of finite-arity operations, including constants, and finite lists of equational laws. A presentation gives finitely many typed generators and finitely many equations between terms in those generators. Use the term algebra modulo the least congruence containing these equations and all instances of the laws. Allow empty sorts or restrict to presentations whose term model has all required sorts inhabited. Homomorphisms in a given theory fix its named constants but may move presentation generators.

**Conclusion.** With natural numbers coding syntax, the single test above suffices to recover the elements, operations, all homomorphisms between presented algebras of the same theory, identities, composition and evaluation. It tests equality of both elements and arrows. No word-problem oracle is required.

Indeed the following are uniformly computably enumerable relations on codes.

1. A term has a specified sort. Two terms are equal in a presented algebra. For equality enumerate finite proofs by reflexivity, symmetry, transitivity, compatibility with operations, and the generating equations and law instances. These rules generate precisely the least congruence.
2. A tuple of terms in the target is an arrow code when it gives images of the finitely many generators and all finitely many source equations hold after substitution. The required derivations can be sought in parallel. The target satisfies the common laws. Equality of valid codes is equivalence of their generator images. The universal property of the presentation identifies the resulting classes bijectively with **all** homomorphisms.
3. Evaluation and composition are substitution followed by target congruence. Identities are generator tuples. Operations are term formation followed by congruence. These are independent of representatives, with the category and evaluation laws following by substitution.

Tag the query types and combine them into one computably enumerable set using a computable coding of finite strings and lists by natural numbers. A single fixed index $e_*$ and varying input $x$ suffice. This is an interpretation on equivalence classes of inputs with witnesses. Multiple witnesses may certify the same equality.

This includes finitely presented groups, monoids, rings and modules in finite signatures. Finitely presented categories use vertices, paths, relations and typed concatenation. Functors specify images of finitely many vertices and generating arrows subject to the path relations. Natural transformations give component paths subject to naturality on generators. Equality, composition and whiskering again reduce to finitely many syntactic operations and equality searches. This recovers even the functor categories between finitely presented categories. The assertion about all arrows uses finite source presentations. An infinite list of relations would require a separate universal quantifier.

First-order formulas can now be translated by quantifying over well-typed codes and interpreting atomic formulas as above. Negation and alternation need not reduce to one positive existence test. Realizing the data does not decide their entire theory.
