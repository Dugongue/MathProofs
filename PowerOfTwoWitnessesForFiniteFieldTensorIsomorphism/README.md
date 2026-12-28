# Power-of-two witnesses for finite-field tensor isomorphism

**Status.** Proposed proof for independent review. The two main ingredients to scrutinize are the uniqueness of the representation certificates and the exact multiplicity of the decorated frames. The proof also depends on earlier subgroup, graded section and short-class arguments linked below. No priority claim is made.

## Statement

For dense tensor isomorphism over explicitly presented finite fields, with no promise on stabilizers, the proposed result is
$$
                  \mathrm{TI}_{\rm fin},\quad
                  \mathrm{TI}_{\rm SL,fin}\ \in\ \mathsf{EP}.
$$
Here EP means a polynomial-time verifier whose number of accepting binary words is zero on negatives and a power of two on positives. The input includes the prime in binary and a dense irreducible defining polynomial. Named dimensions and all slots are charged explicitly. Repeated spaces, duals, tuples of tensors and simultaneous equations on products of determinant powers are allowed, as in the [signed comparison model](https://hexagonmath.org/pdf/2612.09926v1). Prescribe determinant one separately on each space to get the special-linear case. No reduction from the special-linear problem to the general-linear one is assumed or obtained.

More generally one may prescribe a **binary base** $b\ge2$. With $H$ the source stabilizer under the homogeneous constraints, the construction gives a count on positives of the form
$$
                       b^{T+(m+1)\Omega(|H|)}
$$
for known polynomially bounded parameters $T,m$, where $\Omega$ counts prime factors with multiplicity. The actual number of comparisons can have arbitrary prime divisors. A separate conclusion is that each bit of $|H|$, and each bit of its canonically padded sorted prime factorization, has a GapP representation taking just the values zero and one. This gives SPP predicates on the source with a requested bit position. The same holds for the bits of the **number of comparisons**. On a positive this number equals $|H|$, so multiply the source bit by the signed decision gap in [the conversion proof](matrix.md). This also distinguishes an empty comparison set from a nonempty one of any prescribed size by using the corresponding order test. The construction does not give a deterministic polynomial-time algorithm for finding the stabilizer.

## Where the new argument enters

The [earlier construction](../PowerCountsAndWitnessSeparation/structure.md) gave a positive count with an extra known multiplier $Q$. Removing $Q$ can be done with a **signed** statistic of the stabilizer. The [structural criterion](../PowerOfTwoCountsForTensorStabilizers/README.md) supplied this statistic for many stabilizers through a unique optimum. Its missing case was a large quasisimple component of Lie type in the field characteristic acting in a representation with no accessible natural section.

The key change is to keep many descriptions of such a component and make their **signed sum equal one**. An isomorphism of simple quotients lifts to an actual surjection from a perfect cover, called a frame. If there are $a$ frames, for every prime $\ell\mid a$ we give another family whose size is coprime to $\ell$. The sizes are known from the abstract model. Bézout coefficients give the normalization. A score still forces the actual embedded subgroups. Its winning row has signed sum one even if it contains many different generating tuples.

For a large nondefining prime, the construction only guesses the order-$\ell$ part of a homocyclic Sylow group, meaning the subgroup of elements killed by $\ell$. Determinants on its full eigenspaces detect the entire primary order. One can test a normalization for the action of the full Sylow group without constructing its generators. A normalizer count cancels the number of choices of the elementary abelian subgroup. This step applies even without complete reducibility. Complete reducibility is used separately for verification of the frame, and is obtained by an intrinsic refinement of the flags.

## Proof map

| Read | What to check |
|---|---|
| [Hidden order](counting.md) | The score forces the abstract groups before it forces the fine flags. Test the real graded kernel and use the radical filtration of the component action on the coarser quotients. |
| [Signed frames](structure.md) | Sections 1–3, 6–8 give the main argument. Section 8 replaces the explicit torus route in Sections 4–5. The order proof uses the elementary subgroup version, with one root of order $\ell$ and its $\ell-1$ choices counted. |
| [Classical groups of growing rank](algebra.md) | Verify polynomial root matrices digit by digit over the algebraic closure and descend the unique coefficients. The finite action determines those digits even with repeated constituents. |
| [All types through rank eight](circuits.md) | Construct restricted simple modules by divided powers, check the evaluation map and handle the two root lengths in the special twists. The torality proof in Section 7 also applies in growing rank at the indicated primes. |
| [Unsigned conversion](matrix.md) | The top signed row supplies the exponent. The final verifier uses a complement inside a fixed binary domain to eliminate the entire multiplier. |

The effective torus coordinates in the representation notes are optional for the main proof. In particular the elementary abelian argument only uses abstract torality and homocyclicity. Distinct choices of procedures are alternatives and are never pooled as extra witnesses.

## Dependencies and scope

For the earlier parts see the [prime subgroup and right orbit codes](../TensorIsomorphismSPPAudit/subgroups.md), [graded section tests](../TensorIsomorphismSPPAudit/defining.md), [nilpotent subgroup labels](../PowerOfTwoCountsForTensorStabilizers/counting.md), [intrinsic component lemma](../PowerOfTwoCountsForTensorStabilizers/algebra.md) and [short conjugacy classes](../PowerOfTwoCountsForTensorStabilizers/matrix.md). The classification of finite simple groups, multiplier and automorphism theorems, and Steinberg's representation theory are substantive inputs.

The [reduction framework](../UniversalEngineReductions/README.md) applies directly to polynomial-time many-one reductions to these comparisons. The output verifier transports the EP bound regardless of the number of lifts per original witness. For example adding a fixed nondegenerate bilinear form on a named space as a tensor with two dual slots imposes isometry, and the determinant equation imposes determinant one. This covers those orthogonal and symplectic restrictions within the same model. In characteristic two, preserving a polar form alone need not preserve a given quadratic form. The statement makes no extension to arbitrary compressed encodings, oracles for group membership without the required section tests, or infinite fields.
