# Simultaneous plane schemes and tensor isomorphism

**Research proofs for independent review.** The entire scheme of large planes on a smooth hypersurface and its isomorphism problem can be prescribed independently in the following sense. All tensor inputs compared have the same format. Varying the projective scheme changes the fixed part of the construction.

## Main statement

Let $Z$ be **any projective scheme** over $\mathbb F_p$, possibly nonreduced, and fix an ordered three-tensor format over a finite extension $K$. For all sufficiently large $r$ there is a collection of smooth degree-$p+1$ Fano hypersurfaces $X_T$ over $\mathbb F_p$ with
$$
 \begin{gathered}
 F_{r-1}(X_T)\simeq Z,\qquad
 \dim(\text{ambient vector space})=2r+O_Z(1),\\
 X_T\simeq_{\overline{\mathbb F}_p}X_{T'}
 \quad\Longleftrightarrow\quad X_T\simeq_{\mathbb F_p}X_{T'}
 \quad\Longleftrightarrow\quad T\simeq_K T'.
 \end{gathered}
$$
Here $F_{r-1}$ is the entire scheme of projective $(r-1)$-planes. The additive dimension constant depends only on a presentation of $Z$. The threshold for $r$ also depends on the tensor format.

* Every abstract isomorphism decodes a comparison. The decoder has a section compatible with composition. The resulting automorphism kernel is independent of the tensor. The section acts trivially on the prescribed plane scheme.
* All $X_T$ in the collection have identical zeta functions. Their point functors restricted to finite commutative base algebras are naturally isomorphic after choices.
* An arbitrary finite group can occur as a split quotient of the geometric automorphism group with the plane scheme prescribed. At each fixed group order the comparison kernel and zeta function can also be kept fixed.
* The construction of the plane schemes is relative over a space of coefficients. The comparison results extend to arbitrary fields of characteristic $p$ with the tensor comparison still over the prescribed finite field.
* Over characteristic zero, every fixed degree $d\ge3$ works for the full plane scheme and the comparison, using tensors in a finite characteristic dividing $d-1$. This includes cubics over $\mathbb Q$ with independent binary tensor data.

## Two size regimes

| Property | Entire plane scheme | One-step extensions of an intrinsic plane |
| --- | --- | --- |
| Scheme recovered on the same hypersurface as TI | All planes of the chosen rank | All extensions of the recovered plane |
| Ambient comparison | Abstract, unmarked | Abstract, unmarked |
| Common zeta at degree $p+1$ | Yes | Yes |
| General finite-field TI input | Exponential label cost, shared existence choices | Explicit deterministic polynomial time for fixed $p$, given quadrics |
| Binary cubics | Smooth Fano | Smooth rational Fano |

The first construction gives a geometric realization. The second gives a complexity reduction. In particular the latter allows arbitrary singularity and nilpotent behavior on a canonically defined incidence scheme even among rational cubics over the binary field sharing every finite-extension point count.

## Proof guide

1. [Comparison data and intrinsic tensor recovery](comparison.md) gives the encoding, scalar normalization, centroid and behavior of equation differences.
2. [Entire plane scheme](planes.md) proves smoothness, excludes all unwanted planes and checks the relative ideal, including in characteristic two.
3. [Transporters and identical point counts](transport.md) isolates the tensor by rank, recovers the second copy by differentiation, and proves exact trace cancellation and splitting.
4. [Other degrees and characteristic zero](degrees.md) gives the separate polarization and specialization arguments.
5. [Polynomial construction with an intrinsic plane](incidence.md) gives a second proof for a different incidence condition and extends it to moving planes.
6. [Size and limitations](limits.md) covers graph isomorphism, finite groups, and a representation-theoretic obstruction to one proposed compression.

## Context and scope

The earlier [line-scheme realization](https://hexagonmath.org/2612.00619v1) allows the degree to grow. The [finite-field plane construction](../PlanesOnSmoothHypersurfacesOverFiniteAndOrderedFields/matrix.md) fixes degree and lets plane rank grow. The [tensor comparison construction](../TensorIsomorphismAndSmoothFanoHypersurfaces/README.md) recovers basis changes from polarization. The [mixed-characteristic incidence result](../UniversalIncidenceOnSmoothFanoHypersurfaces/algebra.md) separates prescribed generic incidence from comparison in a special fiber. Here incidence and comparison are simultaneously recovered on the same fiber. The transfer uses no Diophantine undecidability assumption.

The claims are about the indicated families, over the specified fields. Equality of finite point functors here is restricted to finite test algebras. No classification by Chow motives, arbitrary scheme-isomorphism algorithm, uniform polynomial bound for the entire-plane construction, or priority claim is made.
