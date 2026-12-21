# Singularities of commutation and 111 equations for tensors

**Consequence of the Hilbert scheme constructions.** With dimension allowed to vary, arbitrary singularity types occur on the schemes of tensors defined by the normalized Strassen commutation equations or by the 111 rank equations. They occur already on the open with two prescribed invertible slices. For symmetric trilinear forms, one prescribed invertible slice suffices. The underlying algebras can be chosen local Gorenstein of socle degree five. Away from characteristic two the quadratic associativity equations with a fixed standard scalar product also realize all types over $\mathbb Z[1/2]$.

These are the equation schemes with nilpotents. No assertion of universality for the reduced secant variety follows. For background see [Jelisiejew, Landsberg and Pal, *Concise tensors of minimal border rank*](https://arxiv.org/abs/2205.05713) and [*On the quadratic equations for odeco tensors*](https://arxiv.org/abs/2206.01521). We give the comparisons over rings so the singularity statements require no passage from equality of geometric points to equality of schemes.

## 1. Two invertible slices

Let $T:A\times B\to C$ be bilinear on three free modules of equal rank $r$. Fix first basis vectors $a,b$ in the two inputs and require the slices $P=T(-,b)$ and $Q=T(a,-)$ invertible. Identify both inputs with $C$ by these maps. Then
$$
                   x*y=T(P^{-1}x,Q^{-1}y),\qquad e=T(a,b)
$$
is a bilinear law with two-sided identity $e$. Conversely a law with identity and two frames $P,Q$ carrying $a,b$ to $e$ recover $T$. The frames are smooth choices, locally open in the free choices of their remaining columns. The unit extends locally to a basis since in every nonzero residue algebra the unit is nonzero.

The normalized commutation equations say the left multiplications commute. Applying them at the unit first gives commutativity of the law, after which
$$
                    (x*y)*z=z*(x*y)=x*(z*y)=x*(y*z).
$$
The converse is immediate. This is an identity of functors over commutative rings.

For the 111 test take the map on triples of endomorphisms $(D,E,H)$ given by the two differences among
$$
                  (Dx)*y,\qquad x*(Ey),\qquad H(x*y).
$$
Require rank at most $3r^2-r$ by minors. This is the common-intersection test in the three slots, with changes of frames and transpose in the output slot understood. In the kernel, evaluation at $x=e$ and $y=e$ forces
$$
                    D=E=H,\qquad H=L_d=R_d,\qquad d=H(e)
$$
where $L,R$ denote left and right multiplication. In particular on the direct summand $H(e)=0$ the map is split injective locally, since these evaluations recover the triple there. This gives an invertible pivot of size $3r^2-r$. The minors therefore say exactly that the remaining $r$ columns can all be eliminated, so every $d$ has a kernel lift. Equivalently every element commutes and multiplication by every element satisfies the displayed three-way identity, precisely commutativity and associativity. These are scheme comparisons, since the pivot argument works over arbitrary local test rings.

The smooth frame comparison with the scheme of commutative associative unital laws now gives the first claim by [Murphy's Law for points, §4](MurphyLaw.md). One can additionally impose an invertible slice in the third slot at the constructed point by using the Gorenstein input below and choosing a perfect trace.

## 2. Symmetry

For a symmetric trilinear form $T$ on a free module fix a first basis vector $e$ and require $\beta=T(e,-,-)$ invertible. Define $x*y$ by
$$
                     \beta(x*y,z)=T(x,y,z).
$$
The law has identity $e$, is commutative, and $\beta$ is invariant. The preceding equations again impose precisely associativity, by identifying the output dual with the module by $\beta$. The form $\beta$ equals $\tau(x*y)$ on a pair $x,y$, with $\tau=\beta(e,-)$. Conversely a commutative associative law with this unit and a perfect multiplication trace gives the trilinear form $\tau(x*y*z)$. Thus the schemes are isomorphic, also in characteristic two for symmetric trilinear coefficients.

Fixing the unit does not affect the possible types. Work on the open where a specified coordinate of the unit is invertible and change basis regularly, retaining the original unit vector as a free parameter. The assertion follows from [the Gorenstein theorem, §5](GorensteinLaw.md).

## 3. Fixed scalar product

Over $\mathbb Z[1/2]$ an orthonormal frame for a perfect symmetric form is a smooth choice available after étale extension. Indeed diagonalize locally and adjoin square roots of the diagonal units. The derivative of the Gram matrix map at the identity for the standard form is $D\mapsto D+D^{\mathsf t}$, onto symmetric matrices when two is a unit. Thus adjoining this frame identifies the data with a symmetric tensor in orthonormal coordinates and a change of basis. In these coordinates the quadrics are the commutators of the symmetric slice matrices, equivalently associativity for a commutative law with invariant scalar product. The unit need not be fixed. The unital locus is open here, since invertibility of multiplication by some vector $x$ gives the unit $L_x^{-1}x$ by associativity and cancellation, and conversely the unit itself has invertible multiplication. One may allow $x$ to vary and project smoothly. The trace is recovered by pairing with the unit. This proves the fixed-form claim.

In particular these equation schemes have generically nonreduced components of unbounded nilpotence order, by the last argument of the Gorenstein theorem. $\square$
