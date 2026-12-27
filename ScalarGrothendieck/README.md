# Scalar optimization for the real Grothendieck constant

These research papers address [ProofAtlas problem 203](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). They do not evaluate the unrestricted constant $K$.

## What an extremizing sequence requires

[Finite matrices and sparse limits](Finite.md) argues that no nonzero finite matrix attains $K$. It also proves a uniform strict gap if the number of nonzero entries per row and per column is bounded by a fixed integer. Thus to approach the supremum the number of rows, the number of columns and the maximum number of entries incident to a single row or column must all diverge.

The proof uses [Heilman, Jones and Malavolta, Lemma 3.5(ii)](https://arxiv.org/pdf/2610.10477). Their graded Gaussian representation would force equality in local sign choices. A Fourier argument rules out this equality at a sign boundary except for tests depending on one linear coordinate. The final contradiction uses only two Hermite coefficients. This leaves open the behavior with fixed vector dimension and arbitrarily many matrix entries.

## Which scalar games can be optimal?

[The cubic game](ScalarLaw.md) evaluates the scalar operator $\Pi_1-a\Pi_3$ exactly for $0\le a\le13/25$ in unrestricted Gaussian input dimension. A common halfspace attains the value $2(1-a/6)/\pi$. For $a>2/3$ that strategy is strictly suboptimal.

[The three-residue test](ScalarGame.md) excludes period and antiperiod six for optimal dual multipliers. Along any asymptotically sharp sequence for the absolute-coefficient score, the cubic, quintic and seventh coefficients must tend to zero. The proof uses the cited numerical bound and the König theorem.

## Checks and scope

Run [scalar_law.py](scalar_law.py) and [scalar_game.py](scalar_game.py) with Python 3.10 or later and assertions enabled. They check the finite arithmetic in the two scalar papers. The finite-matrix result is an analytic argument. None of these proofs has been formally verified.

The main unresolved step is to find a scalar game with a proved global maximum that matches an attainable rounding score, or to prove equality by another method.
