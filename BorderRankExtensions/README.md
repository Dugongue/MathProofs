# Border rank, defining equations and tensor decompositions

These are written mathematical arguments for independent review. The main object is the locus of tensors in $k^r\otimes k^r\otimes k^r$ of border rank at most $r$. Over an algebraically closed field it is the orbit closure of the diagonal unit tensor. We take the Zariski closure there. A real or local topological border rank instead takes limits of decompositions over the indicated field.

## What can be encoded in the closure?

* [A degree lower bound from a single entry](Degree.md). For every $r\ge19$ set $k=\lfloor(\sqrt{4r+5}-3)/6\rfloor$. An explicit integral tensor has border rank exactly $r+1$, yet every polynomial separating it from the locus has degree at least $2^k$ in one specified entry. Changing only that entry yields precisely $2^k$ successful complex parameters, all real. The same lower bound holds for border cactus rank.
* [Scheme-theoretic linear sections](Schemes.md). Any finitely presented affine scheme over an algebraically closed field occurs as an affine-linear section of some such orbit closure. The ideal is preserved, including multiplicities. A variant of the one-entry line has intersection length $2^k$ concentrated at a single point. Both ideal computations persist at every positive grouped power with the corresponding threshold.
* [Projective feasibility and resultants](Projective.md). The existence of a common projective zero of homogeneous forms reduces to the threshold test by an affine-linear map of coefficients. There is a converse on a specified promise class. The construction gives a supplied optimal complex decomposition for the real hardness reduction.
* [The extension theorem](Sections.md) supplies the common construction. It preserves an arbitrary projective rank-one section and adds isolated reduced points spanning a prescribed hyperplane in the enlarged space. A Hilbert-function test excludes limits of spans of finite schemes when too few reduced points remain.

## How large can the decision gap be?

[Additive approximation](AdditiveGap.md) gives a reduction from three-colorability with rank $r$ in one case and complex border cactus rank at least $r+s$ in the other, for each fixed positive integer $s$. The gap persists under grouped powers with $r$ replaced by $r^a$. The proof includes a relative distance estimate for fixed $s$ and a separate conditional consequence for growing errors.

## Fields, symmetry and positivity

* [Prescribing local decisions](Places.md) makes a single tensor test independent real and integral $p$-adic feasibility instances at specified completions. Every unlisted prime attains the optimum. A parameter version uses one varying entry.
* [One entry and exact rank](OneEntry.md) uses the cited Bhargava–Burungale preprint on totally real fields. Exact rank over subrings can encode a computably enumerable set in one entry even when every local test succeeds. Undecidability here concerns exact decompositions.
* [Positive powers and separability](PositivePowers.md) treats exact quantum separability, symmetric tensor nuclear norms, positive powers, truncated moments and limits with separate positive and negative budgets. It gives reductions from the existential theory of the reals and matching membership arguments.

## Scope

The degree bound is for separating a particular exterior point. Low-degree equations still exist. The constructions do not classify arbitrary border-rank degenerations, give a fixed multiplicative approximation gap for tensor border rank, or settle unrestricted signed symmetric border rank. No priority claim or proof-assistant certification is made.

The slice arguments build on David Ganz, [Complex Tensor Border Rank Is NP-Hard](https://hexagonmath.org/2612.02001v1). Each note describes its own dependencies. [Finite checks](Checks.md) gives a reproducible small-instance test of the one-entry construction.

