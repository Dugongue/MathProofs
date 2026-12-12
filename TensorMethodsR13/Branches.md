# Finite and infinite entry sets in rank-two integer completion

Fix a partially specified integer matrix and a target position $(a,b)$. Let $S$ be the set of integers occurring there among integer completions of rational rank at most two. Write $n$ for the total number of rows and columns and $H$ for the maximum of one and the absolute prescribed entries. Put $D=(nH^2)^n$.

**Dichotomy.** Either $S\subseteq[-D,D]$ or the completions contain a line $M+tN$ for every $t\in\mathbb Z$ with $N_{ab}\ne0$. In the second case the two matrices can be chosen with polynomial bit length. Consequently infinitude of $S$ is NP-complete, even for binary prescriptions. The same complexity holds for infinitude of the full set of completions.

When the number of completions is promised finite, counting them is #P-complete in the promise sense. The upper bound means one #P function agrees on all promised inputs. Matrices are counted once, regardless of how many factorizations they admit.

## A movable part of a determinant diagram

Use the [integer determinant representation](../TensorMethodsR11/Branches.md) with one vector per vertex, rows on the left and columns on the right. Each entry is the determinant of its row and column vectors. The graph consists of the specified pairs, including zeros.

Start with a value outside $[-D,D]$. Set all vertices other than the two target endpoints with no nonzero incident label to zero. Ignore zero vectors and their incident constraints in what follows. The endpoints are nonzero. If an endpoint has no nonzero incident label, scaling it freely already gives a line varying the target.

Otherwise every retained vector has content at most $H$. If the endpoints are in different components, act on one component by a shear fixing a primitive direction parallel to neither endpoint. For example, choose a direction among $(1,0),(0,1),(1,1)$ and use

$$z\longmapsto z+t[p,z]p,\qquad [p,z]=\det(p,z).$$

This has determinant one. It changes the target with nonzero slope and makes every matrix entry affine in $t$.

Suppose the endpoints are connected. Among assignments in their component preserving the given large target **value** and the specified entries, minimize the sum of all absolute pair determinants. If every pivot has all consecutive finite slope gaps at most $H$, the path estimate from the [width-two proof](../TensorMethodsR11/Branches.md) gives $|[a,b]|\le D$. Here the path uses only prescribed edges and the extra target value plays no part in its labels.

Hence there is a pivot whose normalization to horizontal exhibits a gap greater than $H$. There are no prescribed edges across that gap. The target pair must straddle it. Otherwise the shear reducing the gap by one preserves the target too, contradicting minimality. Removing all vectors parallel to this pivot therefore separates $a$ from $b$. Apply the displayed shear with pivot direction $p$ to the component of $a$ after removal. Its edges to removed vectors keep their determinants because those vectors are fixed by the shear. The target slope is nonzero since neither endpoint was removed. This proves the line assertion.

## Why a short line certificate exists

Only the following data from the preceding argument need be preserved to obtain a line.

* For endpoint scaling, preserve a nonzero target determinant.
* For a component shear, preserve nonzero endpoints in distinct components.
* For a pivot shear, preserve which vectors are parallel to the pivot, including nonparallelism of both endpoints.

Here is a simultaneous size bound. Keep the nonzero vertex set just used. Divide the vectors with no nonzero incident labels by their contents to make them primitive. On each connected component record which unordered pairs have determinant zero. Minimize the sum of absolute pair determinants subject to that zero pattern, content bounds and the prescribed entries. We no longer fix the target value. Any gap greater than $H$ can now be reduced by one. Crossing determinants stay nonzero since the gap was strictly greater than one, and unimodular shears preserve contents. The width-two path bound and normalization give coordinates bounded by $2D$ in every component with a nonzero edge. A component with only zero edges consists of parallel vectors, which may all be placed on the horizontal axis with their original contents.

If endpoint scaling involves two components, rotate one by a quarter turn if necessary to keep the target nonzero. In the pivot case take the primitive direction of the new pivot. All line constructions now have polynomial bit coefficients by their explicit formulas. Making the zero vertices zero throughout restores all omitted constraints.

An NP verifier can simply take $M,N$, check the prescribed entries and the target slope, and test rank at most two at $t=0,1,2,3$. Every three-rowed minor is a polynomial of degree at most three. Thus these four tests prove the rank condition on the whole line. If only infinitude of the full completion set is asked, guess a varying position. For sparsely indexed matrices, unused rows and columns can be omitted except for target endpoints, with zeros used to extend certificates.

## Hardness and counting

Start with the [binary matching hardness family](../TensorMethodsR11/Branches.md) containing at least one prescribed one. Append a free row and target its entry in a column containing such a one. Every solution extends by putting any integer multiple of the incident row there. Infeasibility is preserved. This proves both hardness claims.

For an explicit rectangular array with finitely many completions, every entry lies in $[-D,D]$. Guess each unknown entry with a unique bounded encoding and test the rank directly. This gives the stated #P extension. The [binary Boolean construction](Boolean.md) gives the parsimonious lower bound with finite fibers.

[Algebraic approaches to matrix completion](https://www.jmlr.org/papers/volume16/kiraly15a/kiraly15a.pdf) also consider finite completability of individual entries. The argument here applies to a specified integer instance, including degenerate configurations, and gives an integral affine line in the infinite case. It does not claim that the entire infinite value set is one progression. Priority is unverified.
