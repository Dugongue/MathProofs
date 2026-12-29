# Tensor products, arithmetic comparison, and Frobenius on incidence schemes

**Research proofs for independent review.** Three constructions meet here. One controls exact and approximate tensor restrictions, another places arbitrary projective schemes in one-leg shtuka incidence, and a third varies prescribed geometry inside one motivic class of smooth hypersurfaces. We give the interfaces explicitly because each construction preserves different information. No historical priority claim is made.

## Main results

| Question | Conclusion | Proof |
| --- | --- | --- |
| Does two-error comparison imply exact asymptotic restriction? | Yes for any rational supply and a star of wires as target, including arbitrary assisting legs. The exact copy rate is computed by compressed flattening ranks. | [Stars](Stars.md) |
| What about the two crossed diagonals? | Exact cost is the optimized two-error cost with a crossed-rank penalty. Any separation forces exponential crossing rank. The unrestricted case remains open. | [Forests](Forests.md) |
| Can one shtuka recover all counts of an arbitrary projective scheme? | Yes, from degree-zero subobjects of all Frobenius iterates. The full transport incidence remembers nilpotents and has optimal universal rank three. | [One leg](Shtukas.md) |
| How small can the pole bound be? | The optimal symmetric bound is three with growing incidence rank, for the normalized trivial-bundle model. | [Pole order](Poles.md) |
| Is there a genuine tensor functor? | A fully faithful exact symmetric monoidal realization of representations of a family of algebraic groups in one-leg shtukas, compatible with invariant subspaces and flags. | [Category](Category.md) |
| How much does the balanced pair preserve? | Constant stable motivic homotopy type after inverting the characteristic, and constant Chow motive algebra. For smooth cubics in characteristic two the line motive also stays constant. | [Motives](Motives.md) |
| Can the internal geometry vary at the same time as tensor comparison? | Yes. Both the scheme of enlargements of an intrinsically recovered plane and the input tensor can vary within one fixed motivic class, in polynomial size for fixed characteristic and quadratic input. | [Varying schemes](Varying.md) |
| Can the arithmetic witnesses themselves be represented? | Integral cubic plane charts realize restriction witnesses, their composition, tensor products, local norms and the two error conditions with specified linear observations. | [Arithmetic](Arithmetic.md) |

## A joint consequence

Let $Z$ be any projective scheme over $\mathbb F_2$. Choose a quadratic presentation by a Veronese embedding. The following data can be constructed for this same $Z$.

* A smooth rational cubic and an intrinsically recovered plane whose entire one-step extension scheme is $Z$. At fixed presentation format one may vary both its equations and independent binary tensor data while the ambient Chow motive algebra and the Chow motive algebra of its line variety stay constant with 2 inverted.
* A one-leg shtuka on the projective line with trivial geometric automorphism group, having $Z$ as its whole rank-three transport incidence scheme. The genuine degree-zero rank-three subobjects of its $s$-th Frobenius transition are counted by $|Z(\mathbb F_{2^s})|$ for every $s\ge1$.
* Alternatively, a smooth cubic with $Z$ as the entire scheme of large planes without an incidence condition. For this construction the ambient motive stays constant as the tensor varies with $Z$ held fixed, at the larger size cost of the [preceding theorem](../SimultaneousPlaneSchemesAndTensorIsomorphism/README.md).

The two incidence realizations give scheme isomorphisms by the proofs in the linked notes. They identify arbitrary test-ring families of these incidences, including infinitesimal deformations. Passing to Frobenius-fixed points removes the nilpotents. The zeta function of the **incidence** can thus vary independently of the zeta function of the ambient cubic, within a common sufficiently padded format. For example use the two presentations of the empty scheme and a rational point in one variable by $w^2=0$ and $0=0$ in projective dimension zero, padding by the same forced-zero coordinates as necessary.

## Boundaries

The arithmetic result addresses particular targets in [Eto's Question 4.13](https://arxiv.org/pdf/2612.39031#page=25). It does not assume the announced number-theoretic applications of arithmetic tensor geometry. The geometric tensor functor uses ordinary global shtukas on a curve over a finite field. It makes no construction over the integers. The motivic argument uses purely inseparable changes on projection strata and does not assert equality of ordinary Grothendieck classes. The categorical operations on plane charts are given with the coordinate data. They do not turn arbitrary maps of hypersurfaces into tensor products.
