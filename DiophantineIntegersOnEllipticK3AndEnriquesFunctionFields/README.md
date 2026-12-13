# Diophantine integers in function fields of elliptic K3 and Enriques surfaces

Let $k$ be a number field. For each variety $X/k$ in the table, **one polynomial with integer coefficients defines $\mathbb Z$ in every unital subring of $k(X)$**. Its witnesses at integers can all be taken in $\mathbb Z$. The same polynomial works after adjoining arbitrarily many independent variables.

| Variety | Reason for the conclusion |
|---|---|
| A K3 surface admitting a genus-one fibration geometrically | A multisection produces a base change with a point of infinite order |
| An Enriques surface | Its K3 cover admits a genus-one fibration |
| A K3 surface with infinite geometric automorphism group | Infinitely many rational curves over one finite extension of $k$ |
| An abelian variety, or a variety dominated by one geometrically | Compactness of the complex points of an abelian variety |
| A geometrically unirational variety | Specialization on an affine line |

The [proof](Proof.md) gives a rule for towers of function fields. Each new abelian variety in the tower may vary over the preceding base, provided its rational points over that base are Zariski dense. The rule also applies to products and dominant images. It implies that the field of constants is Diophantine in each of the function fields above. For every computably enumerable set of natural numbers, one equation represents membership simultaneously in all the indicated subrings for a fixed $X$.

**Status.** Written proof using the number-field theorem of [Jaswal and Ryan, Theorem A](https://hexagonmath.org/pdf/2612.01489v1) as a named input. Their general number-field case uses the preprint proof of an abc inequality. The transfer argument is independent of the proof of that input. No formal verification or independent audit is claimed.

The question of defining constants in $\mathbb Q(t)$ was studied by [Garcia-Fritz and Pasten](https://arxiv.org/abs/2208.11616). The specialization argument here requires no conjecture on elliptic surfaces in that case. The K3 argument uses [Bartsch, Lemma 3.10](https://doi.org/10.1007/s00229-026-01709-3) and [Bogomolov and Tschinkel](https://intlpress.com/site/pub/files/_fulltext/journals/ajm/2000/0004/0002/AJM-2000-0004-0002-a006.pdf). It leaves open the general case of K3 surfaces with finite geometric automorphism group and no genus-one fibration.
