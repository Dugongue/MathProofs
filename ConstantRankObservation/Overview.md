# Simultaneous universal observation without exceptional matrix directions

Let $`T:Z\to\operatorname{Hom}(W,V)`$ be a linear matrix space over an algebraically closed field of any characteristic. Observing $`H\subseteq Z`$ means keeping the restriction $`T|_H`$ up to arbitrary changes of the three bases, including mixing the observed coefficients. Its stack sends $`w`$ to the map $`z\mapsto T(z)w`$ on $`H`$. All the constructions below make **every nonzero coefficient matrix surjective for every input**. Three different prescriptions are possible.

## I. Arbitrary subspaces and entire quiver families

Choose finitely many distinct subspaces $`D\subseteq Z`$ of dimension at least three. Place an independent quiver representation of prescribed dimensions at each $`D`$. One affine family has the following rule for all $`H`$, including oblique subspaces.
```math
 \text{data visible on }H\quad=\quad\text{all representations indexed by }D\subseteq H.
```
The full observation class is exactly determined by these isomorphism classes. Orbit closure recovers their independent degenerations, their defining ideals and the product of the local singularities up to smooth factors. All pencils are equivalent. In particular, assigning ideals $`I_D`$ gives a single reference whose observed isomorphism condition over any commutative base algebra is exactly the ideal $`\sum_{D\subseteq H} I_D`$.

The construction puts information in relations among columns. Every nonzero relation in one block uses all the directions of its label. Extending by free columns on the remaining directions keeps every individual matrix onto. The relations can therefore change while the individual ranks stay fixed.

## II. Maximal ranks even on all stacks

For $`n\ge3`$ give each observer one coefficient and specify any increasing family of polynomial ideals $`J_C`$ zero for $`|C|\le2`$. There is a single affine family and a single reference with
```math
 \operatorname{rank}(W\longrightarrow H^*\otimes V)
 =\min(\dim W,\dim H\cdot\dim V)
```
for **every** subspace $`H`$ at **every** input, with $`\dim W : \dim V = 5 : 3`$. All pencils are equivalent. On each coordinate observation $`C`$ the inverse image ideal of the reference orbit closure is exactly $`J_C`$. Over every commutative base algebra the equations are equivalent to actual isomorphism. With two common directions this realizes arbitrary increasing rules zero only as required at the empty observation.

For example take four observers. On the triple $`123`$ prescribe $`x^2=0`$, on $`124`$ prescribe $`y^3=0`$, and leave the other triples unrestricted. On all four prescribe $`(x^2,xy,y^3)`$. Their simultaneous realization detects the extra mixed equation and the nilpotent structure even though the ranks on **all** subspaces are independent of $`x,y`$. The rule for equivalence in this construction is prescribed on coordinate subspaces. Part I instead gives the rule on all subspaces, with stack ranks that may depend on the subspace.

## III. Prescribing the scheme of rank loss

A different family solves the inverse problem for rank variation. On any fixed Grassmannian of $`d`$-planes, $`d\ge2`$, **every closed subscheme**, including an arbitrary family over affine space, is cut out exactly by the maximal minors of an observation stack. The stack loses just one rank on that locus. Every smaller observation remains a surjection of the same type in its dimension.

Across all dimensions simultaneously, the scheme-theoretic supports of the stack cokernels are exactly the closed diagrams empty on lines and increasing under incidence of subspaces. Here the defining ideals are annihilators. They need not be maximal-minor ideals. The proof uses homogeneous equations in Plücker coordinates, symmetric invariants valid in all characteristics and stabilization of annihilators in high degree.

## Proofs

| Result | Proof |
|---|---|
| 1 | [Free extension of relations](Supports.md), [recovery of moving frames](Frames.md), [simultaneous local products](Products.md) |
| 2–3 | [A prescribed Grassmannian scheme and its thickenings](Grassmann.md) |
| 4–6 | [Maximal stacks with exact observation ideals](Maximal.md) and [the auxiliary tuples](Rigid.md) |
| 7–8 | [Exact isomorphism over rings and fixed integral families](Equations.md) |
| 9 | [Symmetric and alternating systems, individual forms and algebra laws](Transfers.md) |
| 10 | [All determinantal ideals for the containment construction](JumpIdeals.md) |
| 11 | [Uniform bundles with prescribed restriction types](Bundles.md) |
| 12 | [The classification across all dimensions](AllDimensions.md) |

The symmetric and alternating systems have constant rank on all nonzero directions. Single-form versions work in every degree at least three. The arithmetic specializations distinguish integral witnesses from the field of isomorphism. No efficiency bound or priority claim is required for these written proofs.
