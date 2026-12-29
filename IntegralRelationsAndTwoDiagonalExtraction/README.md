# Integral relations and two-diagonal extraction

**Research proofs.** The unrestricted two-diagonal implication remains open. We give a universal upper bound on its exact copy loss, a proposed extension of spectral interpolation to arithmetic comparison, and a quantitative obstruction to converting a given list of witnesses. No claim of priority is made.

## The question and conventions

Let $X_D=\sum_{i,j=1}^D e_i\otimes e_i\otimes e_j\otimes e_j$ on $a,a',b,b'$, with trivial outputs at any additional helper legs. [Eto, Corollary 8.15](https://arxiv.org/pdf/2612.39031#page=53) singles out (QX). For every nonzero integral tensor $T$ and every $k\ge1$, does
$$
              X_{2^k}\preceq_M T\quad\Longrightarrow\quad X_{2^k}\lesssim T
$$
hold? On integral tensors the two-error relation here agrees with the arithmetic relation used there.

Powers group corresponding legs. A copy is one product of rational local maps applied to a powered supply, with the outputs added. The least exact count $j_n$ for target $S^{\otimes n}$ from $T^{\otimes n}$ gives $\rho(S,T)=\lim n^{-1}\log_2 j_n=\inf n^{-1}\log_2 j_n$. Exact asymptotic restriction means $\rho=0$. The modular relation allows, at every fixed precision $c$ and positive rate $\epsilon$, at most $2^{\epsilon n}$ copies at all sufficiently large $n$, dyadic maps with $O(n)$ bits of height, an integral error divisible by $2^{cn}$ and an entrywise error at most $2^{-cn}$.

The [previous slice theorem](../TwoDiagonalRestrictionsAndNetworkSupplies/Duality.md) replaces this condition by ternary lists. Fix one leg and take the span $U$ of all list slices on that leg. The least length $\lambda$ of an integral relation annihilating $U$ but detecting a target slice must be achievable above $2^{Cn}$ for every fixed $C$ at arbitrarily small list rates. Exact comparison requires a list with no detecting relation at all.

## Main results

* [Universal bound](Diagonals.md). For every supply, modular comparison implies $\rho(X_{2^k},T)\le2(\sqrt2-1)k$. Compactness gives some strictly better universal constant. A directional inequality for every ordinary spectral point also works for matchings of any size. The proof uses geodesic convexity, two-error ranks, a contraction of a four-point metric and the quadratic constraint on wire prices.
* [Modular interpolation](Interpolation.md). The Vrana–Zuiddam paths to singleton ranks preserve modularity. Consequently the rational modular spectrum at every fixed arity is contractible. All noncrossing upper quantum functionals are modular. The proof deletes low-rank words by counting short integer relations, then uses finite-group symmetry to remove the surviving obstructions.
* [Transfer of partition shapes](Shapes.md). A simultaneous nonzero family of compatible Schur projections persists after deleting a small fraction of boxes and allowing a small rate of common labels. The bound is uniform in the projector degree.
* [Common distributions](CommonTypes.md). For a product of wires compared to a labeled sum, each modular point admits a distribution working simultaneously for itself and all singleton ranks. For direct sums of wire networks a tight cut isolating a terminal suffices for full exact comparison, by the earlier routing theorem.
* [Polynomial obstruction](Polynomial.md). A positive exact copy exponent produces homogeneous separating polynomials vanishing to order proportional to degree. Under modular comparison, their log coefficient norm must eventually exceed every constant times block length times degree, even with unbounded degree.

## Recovery and its limitations

* [Short linear tests](Projections.md) allow exceptional rows and columns in a sufficient structural condition for exact recovery.
* [Large contraction loci](Directions.md) give extraction from a positive fraction of the ambient dimension under a precision condition, or from dimension $D\,2^{-o(n)}$ for either pure error.
* [Stable rank lemma](Pencils.md) and [postprocessing lower bound](Lists.md). Even for a fixed supply giving the answer in one exact image, a polynomial list can pass all fixed precision tests on every leg yet require $D^{2/3-o(1)}$ copies of the list for exact recovery, even allowing limits of complex local maps. The proof treats unbounded coefficients in the limiting maps.
* [Scheme realization](Incidence.md). On the same lists the incidence of low slice-rank directions can realize any prescribed projective scheme over the rationals.

## What is still missing

The obstruction in the list theorem is at a single block length. It leaves open what happens with powers of that block or with new maps on the original supply. The contractibility result describes a subspace of the ordinary spectrum, and gives no equality of the two spectra. A failure of (QX) would need an ordinary spectral obstruction outside the modular subspace, consistent with the directional estimate and escaping all the bounded-height polynomial tests. We have neither constructed such a supply nor ruled it out.
