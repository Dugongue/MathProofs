# Why simply shortening the nilpotent fiber fails

The four-dimensional fiber in [Degrees](Degrees.md) allows a continuous family of real Lie algebra maps with one central vector fixed and an unbounded top evaluation on a single source cycle. Here is an obstruction to doing that with a three-dimensional Heisenberg fiber. It works in every odd contact dimension.

**Proposition.** Let $\mathfrak h$ have dimension $2m+1$, $m\ge1$, and a one-form $\theta$ with $\theta\wedge(d\theta)^m$ a volume form. Suppose its Reeb vector $R$ is central. Let $\mathfrak f$ be a finite-dimensional real Lie algebra with central element $z$. Fix a Lie homology cycle $Z$ of dimension $2m+1$ such that $z\wedge Z$ is a boundary. For any fixed real $a\ne0$, the set of numbers
$$
 \left\langle\phi^*(\theta\wedge(d\theta)^m),Z\right\rangle ,
 \qquad \phi:\mathfrak f\longrightarrow\mathfrak h
 \text{ a Lie homomorphism with }\phi(z)=aR,
$$
is finite.

**Proof.** Take a differentiable path of such homomorphisms, and put $\alpha=\phi^*\theta$, $\beta=d\alpha$. Dots denote path derivatives. We have
$$
 \alpha(z)=a,\qquad \iota_z\beta=0,\qquad
 \beta^{m+1}=0,\qquad \dot\beta\wedge\beta^m=0.
$$
The last two identities follow by pulling back a form of degree exceeding the target dimension and then differentiating. In particular $\eta=\alpha\wedge\dot\alpha\wedge\beta^m$ is closed. Its contraction by $z$ is $a\dot\alpha\wedge\beta^m$. Hence the latter form evaluates to zero on $Z$, by pairing $\eta$ with the boundary $z\wedge Z$. The product rule gives
$$
 \frac{d}{dt}(\alpha\wedge\beta^m)
 =(m+1)\dot\alpha\wedge\beta^m
 -m\,d(\alpha\wedge\dot\alpha\wedge\beta^{m-1}).
$$
Both terms evaluate to zero on the cycle. The parameter space is a real algebraic set in the matrix entries, since preservation of the bracket and the prescribed vector image are polynomial conditions. It has finitely many connected components and each is path connected by piecewise differentiable semialgebraic paths, by semialgebraic decomposition. Thus the evaluation has finite image.

**Application.** On the three-dimensional Heisenberg algebra the dual of the center generator is a contact form with central Reeb vector. The boundary condition above is the vanishing of the class swept out by the central translation circle. For a circle-associated nilmanifold bundle over an oriented surface with nonzero Euler class it is necessary for a rational fiber cycle to be the fiber intersection of a total class. Indeed cut the surface into a punctured surface and a disk. The bundle trivializes over both. For the dual class the restriction from the punctured surface has no mixed component on its sole boundary circle since the boundary is nullhomologous there. The transition loop of Euler number $h$ adds the circle component given by $h$ times contraction by the central generator, as seen on invariant forms. This must vanish in cohomology. Contracting the volume dual to the fiber cycle identifies that obstruction with the homology class of $h z\wedge Z$ under invariant form duality for nilmanifolds.

Thus if the allowed central multipliers lie in a fixed finite set of nonzero values, one cannot get unbounded degrees from finitely many such fixed source classes by varying the fiber homomorphism into this Heisenberg fiber and using bounded base degrees. In [Degrees](Degrees.md) the even-dimensional class-three fiber escapes the proposition. This explains a limitation of the construction in dimension five. Existence of a five-dimensional universal target by other methods is left open.