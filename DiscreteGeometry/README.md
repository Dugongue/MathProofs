# Discrete geometry

Forty-four written arguments on incidences, distance sets, convexity and lattice grids. The labels below describe the arguments and the results they invoke. No formal verification, external review or claim of priority is implied. Some inputs are recent preprints. A result depending on such an input carries its assumptions.

## Suggested starting points

- [Collapsibility of the k-flat nerve](T3-5.md) treats a [question of Ludwigson and Soberón](https://arxiv.org/abs/2608.27189) by sweeping separately at each lineality rank.
- [Dual VC-dimension of linear partitions](T3-9.md) gives a counting argument in every dimension for [Soberón’s conjecture](https://arxiv.org/abs/2606.23437). [Stars and the Radon number](T3-12.md) studies the associated hull.
- [Strictly isosceles sets](T2-4.md) gives the exact period-20 formula. Read [the structure argument](T2-2.md) and [the small dimensions](T2-3.md) first.
- [Geometric domination of the square grid](T4-1.md) pairs a short lattice direction with boundary estimates. See also [three-dimensional grids](T4-2.md).
- [Local Motzkin–Rabin](T1-13.md) locates monochromatic lines at individual changes of colour.

## Incidences, ordinary lines and visibility

| Proof | Result | Scope and inputs |
|---|---|---|
| [T1-1](T1-1.md) | c-ordinary triangles next to a rich line: c = 3 suffices when a line holds more than half the points and the off-line set is noncollinear, c = 2 fails | Uses Kelly–Moser |
| [T1-2](T1-2.md) | A noncollinear n-set has at least n − 1 pairs on lines with at most three points (t₂ + 3t₃ ≥ n − 1), equality iff near-pencil, n ≥ 5 | Uses Melchior |
| [T1-3](T1-3.md) | With t noncollinear off-line points, the leading coefficients in the stated ranges are t−1 for c ≥ 4 and the minimum ordinary-line count on t points for c = 3 | Uses Melchior (via T1-2) |
| [T1-4](T1-4.md) | At most k points per line: (1 − o(1)) of all triangles are 3-ordinary; fails for c = 2 on y = x³ | Uses Sarkar 2612.21250 (L₄ = o(n²)) |
| [T1-5](T1-5.md) | Five-rich circles number o(n³) under bounded concyclicity; four-rich circles can number Θ(n³) (parabola); inverted-cubic structure statement | Uses Sarkar 2612.21250 |
| [T1-6](T1-6.md) | In ℝ^d, hyperplanes with ≥ d+2 points number o(n^d) for sets in general position with boundedly many points per hyperplane; (d+1)-point hyperplanes can number Θ(n^d) | Uses Sarkar 2612.21250 |
| [T1-7](T1-7.md) | Local Melchior identity: exact weighted count of ordinary points inside a triangular (or convex r-gon) region of a line arrangement; sums to Melchior's global identity | Written proof |
| [T1-8](T1-8.md) | Blocker colouring for visibility: max(2, b) colours instead of b + 1; 2^j colours for blockers on j lines; k-free conic-plus-line bound | Written proof (Brooks' theorem); corollary modulo the proof structure of Sarkar 2605.00918 |
| [T1-9](T1-9.md) | T ≤ ηn² ordinary lines and ≤ k points per line force ≥ c·n²/(n+T) pairwise visible points | Uses Sarkar 2612.21250 (stability theorem), 2605.00918 (cubic visibility lemma), T1-8 |
| [T1-10](T1-10.md) | Blocker colouring by convex peeling: ⌈b/2⌉ + 1 colours suffice for b blockers, sharp for b ∈ {1,…,6, 8, 10}; answers Remark 1 of T1-8 (f(4) = 3) | Written proof with corollaries modulo the proof structure of Sarkar 2605.00918 |
| [T1-11](T1-11.md) | Melchior's identity in a sector of a pencil: between two consecutive points of a spanned line there is always an ordinary line (weight ≥ 1 per gap, exact identity) | Written proof |
| [T1-12](T1-12.md) | Five-point planes in ℝ³ without general position: S₅ ≤ o(n³) + ½(n−3)L₃, matching lower bound, equivalence with a collinear-triples question, no polynomial dependence on k | (a) Uses Sarkar 2612.21250; (b), (c), (e) Written proof |
| [T1-13](T1-13.md) | Local Motzkin–Rabin: a monochromatic line at every colour change along every spanned line; at least c(ℓ)/2 monochromatic lines, sharp | Written proof |
| [T1-14](T1-14.md) | Seven-point conics number o(n⁵) under bounded conconicity, six-point conics can number Θ(n⁵); (d+3)-point spheres in ℝ^d number o(n^{d+1}) | Uses T1-6 (hence Sarkar 2612.21250); (b) Written proof |

## Euclidean distance sets

| Proof | Result | Scope and inputs |
|---|---|---|
| [T2-1](T2-1.md) | Largest isosceles set on a sphere: sph(d) = max{M(d), M(d−1)+2} | Uses Blokhuis/Ionin decomposition, DGS bound, known values of M |
| [T2-2](T2-2.md) | Strictly isosceles sets (every triple spans exactly two distances): v(d) ≤ ⌊9d/4⌋ + 2, slope 9/4 sharp | Written proof |
| [T2-3](T2-3.md) | v(d) for d ≤ 12: 3, 6, 8, 11, 12, 15, 17, 20, 22, 23, 26, 28 | Written proof (given T2-2) |
| [T2-4](T2-4.md) | v(d) in every dimension: ⌊9d/4⌋ + 2 if d mod 20 ∈ {2,3,4,6,7,8,9,11,13,15,17}, else ⌊9d/4⌋ + 1; spherical version | Written proof (given T2-2, T2-3 Lemma C) |
| [T2-5](T2-5.md) | Sets all of whose triangles are right-angled are rectangles or orthogonal paths; maximum max(4, d+1) | Written proof (probably folklore) |
| [T2-6](T2-6.md) | Reverse-ultrametric sets (two shortest sides of every triangle equal): at most 2d+1 points, unique extremal set; d+3 without equilateral triangles; 5 if every apex angle ≥ 90° | Written proof |
| [T2-7](T2-7.md) | All maximum strictly isosceles sets in ℝ^d for d ≤ 9 (unique for d = 1, 2, 3, 4, 9; explicit families otherwise); harmonic lemma for path partitions; general-position values v°(d) | Written proof (given T2-2, T2-3, T2-4) |
| [T2-8](T2-8.md) | Extremal strictly isosceles sets for d ≡ 4, 8, 9, 13, 17 (mod 20): complete recursive description with k, k+1, k, k+1, k+2 free parameters | Written proof (given T2-2 to T2-4, T2-7 Lemma H) |
| [T2-9](T2-9.md) | Fewest distinct distances when every triple spans exactly two: exact minimum (~2 log₅ n) and exact minimum dimension (n−1)/2 for n = 5^j | Written proof (given T2-2; one table entry uses T2-7) |
| [T2-10](T2-10.md) | Sets all of whose triangles are similar: five points force a regular simplex; the four-point sets are disphenoids, rectangles and a one-parameter geometric-progression family 1 < p < φ | Written proof (may be folklore) |

## Convexity, intersections and partitions

| Proof | Result | Scope and inputs |
|---|---|---|
| [T3-1](T3-1.md) | The k-flat nerve of closed convex sets in ℝ^d is (d−k)-Leray; optimal fractional and colourful-fractional De Santis theorems | Theorem A Written proof with corollaries modulo Kalai / McGinnis upper bound theorems |
| [T3-2](T3-2.md) | Smallest triangle of n points in convex position in a convex container K: n³C_n(K) → Λ(K)³/2; exact values for equal-ear hexagons | A, B Written proof with C modulo Trela 2611.33233 |
| [T3-3](T3-3.md) | Amenta-type Helly theorem for k-flats: unions of r disjoint closed convex sets have k-flat Helly number exactly r(d−k+1) | Uses Kalai–Meshulam + T3-1 |
| [T3-4](T3-4.md) | Sweeping sequences: s(P) ≥ n² − n + 2κ(P), κ ≥ 1 for n ≥ 5; S(3) = 6, S(4) = 12, S(5) = 22 | Written proof |
| [T3-5](T3-5.md) | The k-flat nerve is (d−k)-collapsible (the question left open by Ludwigson–Soberón, arXiv 2608.27189) | Written proof |
| [T3-6](T3-6.md) | Dimensional colourful, matroidal and "very colourful" De Santis theorems for intersections containing k-flats | Proposition Written proof with Theorems A–C modulo Rao 2609.36242 |
| [T3-7](T3-7.md) | Tverberg for unions of intervals on the line: exact word reformulation; f_2(1;s_1,s_2) = 2min(s_1,s_2)+1; f_r(1;2,…,2) = L_r + 2r − 2; f_3(1;s,s,s) = 6s − 1; 16 ≤ f_4(1;2,2,2,2) ≤ 18 | Written proof |
| [T3-8](T3-8.md) | Dual VC-dimension of linear partitions of ℝ^d equals d+1 for d ≤ 7 (Soberón's conjecture, arXiv 2606.23437, up to dimension 7); h(1,n) = 1+n+⌊n/2⌋, h(2,4) = 13 | Written proof for d ≤ 7; general d not claimed |
| [T3-9](T3-9.md) | Soberón's conjecture in every dimension: VC*(X_d) = d+1 for linear partitions of ℝ^d, with a closed-form bound on h(t, n) | Written proof |
| [T3-10](T3-10.md) | Tverberg numbers for the convex-splinter and linear-partition hulls: 3r−2 on the line, exact values in general position, T_CS(2,2) = 8, lower bounds showing general position is not extremal | Written proof (hull description cited from Soberón 2606.23437) |
| [T3-11](T3-11.md) | Radon for unions of convex sets, disjoint-pieces model: F = f on the line; exact threshold 2(s₁+s₂) in convex position; F₂(2, s, 1) = 2s+2 | A, B Written proof with C(2) modulo Alon–Smorodinsky 2506.17777 |
| [T3-12](T3-12.md) | Linear-partition hull in d ≥ 2. Maximum star 2d, τ′(X_d) = 2d, Radon number 2d+1 and Tverberg lower bound 2d(r−1)+1. On the line the maximum star is 3 and the Radon number is 4. | Written proofs of A, C, D, E. Part B uses Soberón's Claim τ′ ≤ 2d |

## Lattice grids

| Proof | Result | Scope and inputs |
|---|---|---|
| [T4-1](T4-1.md) | Geometric domination number of the n×n grid: n^{2/3}/4 ≤ D_n ≤ 1700·n^{2/3} | Written proof |
| [T4-2](T4-2.md) | Line-domination of [n]³ needs Θ(n^{6/5}) points; lower bound in every dimension | Written proof |
| [T4-3](T4-3.md) | a×b grids with a ≤ b: Θ(min(a, (ab)^{1/3})) | Written proof |
| [T4-4](T4-4.md) | No-three-in-line in the lattice triangle: at most ⌊(4n+2)/3⌋ points; lattice simplices | Written proof |
| [T4-5](T4-5.md) | Logarithm-free supersaturation of collinear k-tuples in [n]^d | Written proof |
| [T4-6](T4-6.md) | Subsets of [n]^d without non-degenerate parallelograms: Θ(n^{d/2}) for d ≥ 3 | Written proof |
| [T4-7](T4-7.md) | k-fold domination of the n×n grid: Θ(k^{4/3}n^{2/3}) | Uses Szemerédi–Trotter (rich lines) |
| [T4-8](T4-8.md) | Geometric domination number of the triangular grid: Θ(n^{2/3}) | Written proof |


## Reading notes

The stated range of Corollary C in T3-9 follows Theorem B. The two interval arguments in T3-7 and T3-11 use connected components before grouping points. The example range in T3-10 distinguishes dimension five, and T2-3 includes the final bound in the row for ρ(3).

For T1-4 through T1-6, T1-9, T1-12 and T1-14 consult the precise uses of [Sarkar’s rich-line theorem](https://arxiv.org/abs/2612.21250). The visibility arguments also refer to [Sarkar’s cubic-container paper](https://arxiv.org/abs/2605.00918). The numerical two-distance values in T2-1, historical uniqueness attributions in T2-7 and T2-9 and the contextual superpattern lengths in T3-7 have not been independently checked here. The disjoint-pieces convention in T3-11 is discussed in [the paper on disjoint unions](https://arxiv.org/abs/2510.20770).
