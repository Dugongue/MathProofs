# Quotients of one algebra and the local geometry of its laws

**Theorem 7.** The observations of [Theorems 2 and 3](Observations.md) can be implemented by quotients of a single two-step nilpotent Lie algebra, a single commutative associative algebra of cube zero, or a single commutative local unital algebra with radical cube zero. Equivalence and orbit closure here use the full group of basis changes of each observed algebra. No central flag or unit is marked in its multiplication tensor. All inverse image ideal conclusions persist. The single fully observed construction preserves orbit closure germs up to smooth factors.

Use [the doubled bilinear systems](Congruence.md). Write $`Z`$ for the original coefficient space and $`M`$ for the common variable space. On $`M\oplus Z^*`$ let every product with $`Z^*`$ be zero, and define
```math
 (uv)(z)=B(z)(u,v)\qquad(u,v\in M).
```
In the alternating case this is a Lie bracket since all iterated brackets vanish. In the symmetric case it is a commutative associative product for the same reason. These interpretations work also in characteristic two. In the unital case adjoin one identity. For observed $`R\subseteq Z`$, quotient by the annihilator $`R^\perp\subset Z^*`$, obtaining the construction with $`R^*`$ from the restricted system. Thus one fixed family and one fixed reference suffice at all levels.

### Recovering the multiplication system

In each observed algebra before unitization, the image of the multiplication map is exactly $`R^*`$ by linear independence of the coefficient forms, guaranteed by the markers. It lies in the annihilator of the algebra. In the fully observed construction the annihilator equals that image since the full system has zero common radical. We require only the image equality for observations.

On the corresponding rank-open part of the reduced law closure the image varies regularly by minors. Straighten it on a Grassmannian chart. Products with the image vanish throughout the closure, and the remaining data are exactly a bilinear system on the quotient with values in the image. All independent basis changes of image and quotient lift and the choices of lifts of quotient vectors have no effect. Hence locally the orbit, and then its closure, is the product of that chart with the corresponding system orbit or closure. This proves the claimed comparisons for the first two formats, including finite unions.

### Recovering the unit and radical

For unitization let $`L`$ denote the original nonunital algebra. It is the unique hyperplane with all triple products zero, since every element outside it is a unit by the finite inverse formula for a nilpotent perturbation of a scalar. The vertical tangent of the incidence of such hyperplanes, at a model, is a functional $`\eta:L\to k`$ satisfying
```math
 \eta(x)yz+\eta(y)xz+\eta(z)xy=0.
```
If $`\eta\ne0`$, take $`x`$ outside its kernel and $`y,z`$ in it. All products on the kernel then vanish, forcing every scalar multiplication form on $`L`$ to have rank at most two. The marker sizes can and will all be chosen larger than the full coefficient dimension, contradicting that bound. The proper incidence argument of Theorem 2 gives a regular hyperplane locally on the reduced closure near each model point of interest.

The unit also varies regularly. The map sending an element to its left multiplication is injective at a unital model and remains so in an open chart. Containment of the identity matrix in its image is closed on this chart by minors and holds on the orbit. Solving gives the unique unit regularly, since commutativity holds throughout. It is transverse to the recovered hyperplane near the model. Straightening this pair gives a smooth space of choices of hyperplane and transverse vector. In those coordinates the product on the hyperplane has image in it by density, and all other products are prescribed by the unit. Conversely every change of basis on the hyperplane extends by fixing the unit. This gives the same product proof as above in all characteristics.

In particular the local algebras here have residue field $`k`$ and radical layers of dimensions $`1,\dim M,\dim R`$ including the residue layer. Hidden directions need not leave the annihilator constant under arbitrary changes of observation. The recovered multiplication image has the specified dimension on each observation.
