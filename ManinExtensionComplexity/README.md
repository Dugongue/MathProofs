# The complexity of extension at and below Manin’s rational threshold

Let $\operatorname{Ext}_D(Y)$ ask whether a prescribed map on a subcomplex extends to a finite simplicial complex of dimension at most $D$, with the target $Y$ fixed. Manin’s work relates decidability to rational homotopy type. The preceding first-relation theorem gives the first dimension of undecidability for simply connected finite targets. The results here distinguish polynomial-time extension from NP-completeness within the decidable range. [Manin, *Rational homotopy type and computability*](https://arxiv.org/html/2007.10632v3) · [Earlier arithmetic and first-relation theorem](https://github.com/Dugongue/MathProofs/blob/55df4ae7a8146e5f8bdf21c7699cf1b743b7b52f/PortfolioTop30/ManinExtensions.md)

## 1. A target-wise classification at the first unstable dimension

Fix $k\ge2$ and a finite $(k-1)$-connected target $Y$. Through source dimension $2k-1$, relative extension is in P by the known stable-range algorithm. In source dimension $2k$, its complexity is governed by the first Whitehead pairing
$$
\beta:\pi_k(Y)\times\pi_k(Y)\longrightarrow\pi_{2k-1}(Y).
$$

| Pairing | Complexity of $\operatorname{Ext}_{2k}(Y)$ | Mechanism |
|---|---|---|
| Zero | P | Suspension preserves the relevant target data and moves the instance into the polynomial range. |
| Nonzero and torsion-valued | NP-complete | The adjoint ring implements Boolean equations. The fixed finite congruence test gives NP membership. |
| Has a nontorsion value | Computably enumerable complete | The first rational relation has degree $2k$ and the earlier integral arithmetic compiler applies. |

The torsion hardness construction uses one fixed marked wedge. It applies even to rationally contractible finite targets. The first Whitehead square gives a direct consequence for ordinary spheres. For odd $k\ge3$ other than $3,7$, extension into $S^k$ is NP-complete for every fixed dimension bound at least $2k$. For $k=3,7$ the algorithm remains polynomial through $2k$. For even $k$, extension is computably enumerable complete starting at $2k$. This sharpens the known decidability result for odd spheres. [Proof and sphere corollary](FirstUnstableTrichotomy.md) · [Čadek et al., stable-range algorithm](https://arxiv.org/abs/1211.3093) · [Vokřínek, decidability for odd spheres](https://arxiv.org/abs/1401.3758) · [Adams, Theorem 1.1.1](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/adams1.pdf)

For rational piecewise-linear systems of $n$ real equations with even $n\ge6$ other than $8$, deciding whether a zero survives every perturbation of a prescribed radius is coNP-complete at source dimension $2n-2$ and every larger fixed dimension. The hardness already distinguishes robustness zero from robustness one for the $\ell_1$ norm. This transfers the odd-sphere classification to computational geometry through the dimension-preserving extension correspondence. [Robust-root corollary](FirstUnstableTrichotomy.md) · [Franek–Krčál, §§3–4](https://arxiv.org/html/1402.0858)

## 2. Two independent dimension thresholds in a fixed target

For every pair of integers $4\le s<r$, one can construct a finite simply connected $Y_{s,r}$ with extension in P for $D<s$, NP-complete for $s\le D<r$, and computably enumerable complete for $D\ge r$. A finite rationally contractible target realizes the first transition at any $s\ge4$ and remains NP-complete for every larger fixed dimension bound. The first mixed Whitehead product gives Boolean multiplication, while an independent integral mixed product controls the first rational relation. The NP reduction uses a fixed map on two marked spheres and simply connected sources. [Proof](TwoDimensionThresholds.md)

## 3. Polynomial time far beyond the stable range

For a homotopy fiber presented by simultaneous primitive Postnikov classes on a product of Eilenberg–Mac Lane spaces, the relative obstruction is affine in the integral or finite cochain variables under the stated finite-detection hypothesis. Computing the extension then reduces to one linear system, including the prescribed marking. For the invariant $\lambda u^d$ over $\mathbb Z/m$ in obstruction dimension $2d$, put $m_0=m/\gcd(m,\lambda)$. Extension in this dimension is in P if $m_0=1$, or if $m_0$ is a prime $p$ and $d$ is a power of $p$. In the remaining cases it is NP-complete. One can keep the source bound and the truncated homotopy groups fixed and obtain two nonzero invariants whose extension problems have these two different classifications. [Proof](PrimitivePostnikovComplexity.md)

## 4. Computing the finite certificates

The earlier congruence theorem proves that one modulus and finite tables suffice under its finite-fiber hypothesis. The new proof gives a terminating procedure to compute them. It checks candidate tables by testing connectivity of a finite-dimensional comparison through a degree bound. It also gives one sufficient modulus in terms of the finite fiber data. The conclusion covers the original finite-fiber promise, including finite deck actions and virtually abelian fundamental groups. Preprocessing is unrestricted. Once the tables are produced, the fixed-target certificate verifier is polynomial. [Effective proof, including congruence descent](EffectiveCongruenceTables.md)

One application concerns Manin’s principal-bundle extension problem. Fix a compact connected Lie group $G$ and a source dimension bound $D$. Choose a faithful unitary representation of $G$ of degree $m$ and let $E=V_m(\mathbb C^N)$ be the Stiefel manifold of unitary $m$-frames, with $N$ large enough that $E$ is $D$-connected. The free action gives a compact smooth quotient $E/G$ whose classifying map to $BG$ is $(D+1)$-connected. The rational type of $BG$ is split. Thus, given a simplicial classifying map into a fixed triangulation of $E/G$, extension of the prescribed principal bundle across a finite pair of dimension at most $D$ is in NP. The prescribed restriction is represented by the classifying map, and homotopy extension makes it exact. [Manin, Corollary 1.1](https://arxiv.org/html/2007.10632v3#S1.SS1) · [Finite certificate construction](EffectiveCongruenceTables.md)

## Verification and the next problem

The topological theorems have written proofs. Lean checks specified parts of the finite-field reductions and the algebra used in the verification arguments. The computably enumerable branches for general targets use the earlier integral compiler and its cited number-ring input. [Declaration-level audit](LeanAudit.json)

The next target is specific. Determine whether extension into $S^3$ in source dimension seven and into $S^7$ in dimension fifteen remains in P. The first Whitehead square vanishes in both cases, so these are the first dimensions left by the trichotomy. Their effective congruence tables provide concrete input for testing whether the next relative invariants give affine constraints or can encode Boolean gates.
