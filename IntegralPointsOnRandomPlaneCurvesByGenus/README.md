# Integral points on random plane curves: a genus table

Status: **written proof, not independently audited.** Details in [Proof.md](Proof.md).

For two-unknown equations G(x, y) = 0, with all coefficients of a degree-d polynomial uniform in [−H, H]: how likely is an integral solution, and how hard is the decision on average? Also for fixed shapes F(x, y) = n with random n.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | d = 1: Pr[integral zero] → ζ(3)/ζ(2) ≈ 0.731 | KNOWN (folklore) |
| 2.3 | d = 2 (genus 0): Pr[integral zero] ≪ Pr[locally solvable] ≪ (log log H)^{−1/2}, from an "anisotropic centre" obstruction of probability ≈ 1/(2p) at every prime | PROVED |
| 2.4 | Two-unknown quadratic H10 over Z, NP-hard (Las Vegas) in the worst case, is generically decidable in polynomial time | PROVED |
| 2.5 | Contrast: random conics have rational points with positive probability (Bhargava–Cremona–Fisher–Jones–Keating) | KNOWN; the contrast is an integrality obstruction |
| 3.1 | d ≥ 3: local solvability has density ρ_d ∈ (0, 1) | PROVED (standard: Weil + Ekedahl sieve; codimension count written once) |
| 3.2 | d ≥ 3: Pr[integral zero of sup-norm ≤ H] ≪ 1/H (lattice-point count with all successive minima ≤ t + 1) | PROVED |
| 3.3 | d ≥ 3: Pr[any integral zero] → 0 | OPEN. The announced MordellPlaneCurves bound has exponent (15d)^{2·10⁹}, far beyond counting methods. Alpöge: average number of integral points on Weierstrass curves < 66 |
| 3.4 | d ≥ 4: in NP on a density-1 set (smooth absolutely irreducible G) | PROVED from announced MordellPlaneCurves (via earlier package) |
| 4a | Fixed binary quadratic F, random n: density ≍ (log N)^{−1/2} (Bernays); generically decidable in P; expected polynomial time given the factorisation of n | KNOWN / PROVED |
| 4b | Fixed Thue form, d ≥ 3: density ~ C_F N^{2/d−1} (Stewart–Xiao); "always no" errs with exponentially small probability; P given the factorisation (sketch) | KNOWN / sketch |

Genus table in one line: genus 0 is killed locally almost always (generic P); from genus 1 on, a positive proportion survives every local test, small solutions are rare, and whether large solutions exist on a positive proportion is open.

## Known versus new

KNOWN and cited: Siegel; Faltings; Bernays; Poonen–Voloch and Ekedahl (densities of local solvability); Bhargava et al. (isotropy of random quadratic forms); Davenport's lattice-point lemma; Alpöge (average integral points); Stewart–Xiao; Feldman. Not found in the literature: the integral-point density bound for dense random conics and its generic-decidability consequence (2.3–2.4), the small-point bound 3.2, and the genus table as a statement about average-case complexity.

## Weakest step

Theorem 3.1(iii): the claim that polynomials without a geometrically irreducible reduced factor have codimension ≥ 2 when d ≥ 3, and the transfer of Ekedahl's sieve to affine plane curves. The main new results (2.3, 3.2) do not depend on it.

## Open questions

1. d ≥ 3: does the probability of an integral point tend to 0? Counting must reach points of size between H and H^{C(d)}.
2. The true rate for conics: (log H)^{−c} for which c?
3. Generic polynomial-time decidability for genus ≥ 2.
4. NP membership for general affine plane cubics.

## Credits

C. L. Siegel; G. Faltings; P. Bernays; B. Poonen and J. F. Voloch; T. Ekedahl; M. Bhargava, J. Cremona, T. Fisher, N. Jones and J. Keating; H. Davenport; M. Henk; L. Alpöge (average integral points; announced MordellPlaneCurves and EffectiveMordell, announced December 2026, full proof not yet public); C. L. Stewart and S. Y. Xiao; N. I. Feldman; A. Weil.
