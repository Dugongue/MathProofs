# Diamond's certificate criterion: witness uniformity, arithmetic placement and complexity

**Status: informal, not independently audited.**

We apply a logic, uniformity and complexity analysis to the open problem studied by the hodge.computer `sextics` project. The problem is the generalized Hodge conjecture for $H=H^4(X,\mathbb{Q})^{\tau}$ on smooth sextic fourfolds $X=V(F)\subset\mathbb{P}^5$ that are even under $\tau:(X,Y)\mapsto(X,-Y)$. We use it in the form of B. Diamond's rational-certificate criterion (arXiv 2603.29157): $F^{q+1}\mid A-q\,dF(v)+F\,\mathrm{div}(v)$, with $v=N/D$ and $F\nmid D$.

Several results take as inputs hodge.computer's theorems: Diamond's equivalence, coefficient descent, specialization of certificates, the generic support criterion of their §4.4, and strictification. These results are labelled "modulo" those inputs.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For fixed $q$, target $A$ and denominator degree $e$, the set $\Sigma^q_e(A)$ of smooth even sextics admitting a certificate of degree $\le e$ is constructible over $\mathbb{Q}$ and increasing in $e$. It is not closed in general. | PROVED |
| 2 | **Uniformity theorem.** These are equivalent: GHC for $H$ on every smooth even sextic; on one very general one; one degree bound $e$ serving every target on every smooth even sextic; certificates of bounded degree for the single target $X_0X_1X_2Y_0Y_1Y_2$ on a Zariski-dense set; certificates for that target on a set of positive measure; a universal polynomial witness $D,N\in\mathbb{Q}[c][Z]$ in the 236 coefficients $c$. | PROVED modulo cited inputs |
| 3 | **Zero–one law.** Either everything is supported with one uniform degree bound, or for every target with generically nonzero class the supported locus is a countable union of proper subvarieties (null and meagre). In the second case minimal certificate degree is unbounded on every Zariski-dense set where certificates exist. | PROVED modulo cited inputs |
| 4 | Every proved family (quadratic nets, two-reflection, cyclic-six, additive 4+2, block-sign 3+3, paired-sign exchange, polarized split) has a uniform, possibly ineffective, certificate-degree bound over all its smooth members. | PROVED modulo their support theorems |
| 5 | **Arithmetic placement.** Per instance over a number field: $\Sigma^0_1$. The family statement: $\Sigma^0_1$, via a universal witness. So if true it is provable in $\mathrm{I}\Sigma_1$, and it is not independent of ZFC unless false. Failure cannot be detected by finite search. For fixed $e$, generic existence and existence everywhere are decidable. Contrast: a Hodge-conjecture instance is $\Pi^0_2$; the involution removes the Hodge-class identification step. | PROVED modulo cited inputs |
| 6 | **Pointwise barrier.** No certificates at explicit algebraic sextics, of any degree, imply the general case by these formal means. The known supported locus lies in a finite union of proper subvarieties of dimension $\le127$ in $\mathbb{P}^{235}$, so it can never supply the density hypothesis. | PROVED |
| 7 | **Single-point deformation test.** If at one smooth even $F_0$ a certificate has surjective linearization in the unknowns $(D,N,C)$, GHC for $H$ holds for every smooth even sextic. Necessary conditions: multiplication by $[A]$ from $(R_{F_0})^+_e$ onto $(R_{F_0})^-_{e+6q}$ is surjective, and a counting bound. For $q=1$ the test is possible only for $e$ roughly $\ge 60$–$70$ (about 160 for $q=2$); below that the system is overdetermined. | PROVED (sufficiency); the converse is OPEN |
| 8 | **Complexity.** Verification is polynomial time (coRP for sparse or factored input). Fixed denominator: linear algebra (sizes tabulated). Unknown denominator, fixed degree: in PSPACE, in AM under GRH (Koiran), in NP over $\mathbb{F}_p$. Generic existence at fixed degree is decidable, with a randomized reduction to one rational instance. | PROVED (upper bounds); lower bounds OPEN |
| 9 | Strict and ordinary uniform bounds agree up to a factor $6q$. Trace descent from a degree-$r$ extension multiplies the bound by $r$. | PROVED from cited inputs |
| 10 | Any certificate for a nonzero $q=1$ target needs a component of $X\cap V(D)$ whose resolution has $h^{2,0}>0$. An irreducible section with rational singularities never works. | PROVED |
| 11 | Density of Hodge loci of $H$ (level 2) via Green's criterion reduces to one Jacobian-ring rank condition. | CONJECTURAL (finite check not done) |

Sanity checks against the Fermat subset-Euler certificate and other proved cases are in `Proof.md` §8. That certificate is obstructed for the deformation test: the image has dimension at most 96 out of 208. Its support components are cones over the Fermat sextic surface with $h^{2,0}=10$, consistent with result 10.

## Credits

- Certificate criterion and its equivalence with divisor support: **B. Diamond**, arXiv 2603.29157.
- The certificate book (key equation, prescribed support, descent, specialization, the §4.4 generic support criterion, strictification, polynomial criterion, the instance catalogue): the **hodge.computer** `sextics` project.
- Hodge coniveau of $H$, and the link to Voisin's conjecture for K3 double planes: **C. Voisin**.
- Standard tools: Chevalley, Baire, Green (density of Noether–Lefschetz loci), Deligne (weights), Koiran (the Nullstellensatz problem in AM under GRH).
- Ours: results 1–11 as assembled here. The pattern follows our earlier note *HodgeSandwichAndUniformWitnessReductions* (bounded-witness loci, uniform-bound reductions, $\Sigma^0_1$ placement).

## Open questions

1. Run the single-point deformation test (result 7) at a random rational even sextic for $q=1$, $e\approx70$. This is one exact sparse rank computation.
2. Is $\Sigma^q_e(A)$ closed? A Hilbert-scheme argument for divisor supports of bounded degree would give closedness of the support-degree locus, as for cycles. The obstacle is specializing Gysin images of non-algebraic $H^2$ classes.
3. Is fixed-degree certificate existence NP-hard (over $\mathbb{F}_p$) or $\exists\mathbb{R}$-like (over $\overline{\mathbb{Q}}$) for the sextic systems, or does their structure make it easier?
4. A universal witness would be a polynomial formula in the 236 coefficients. $E_1$ already has one (the Hessian adjugate). Find a universal correction for $E_2$, even conditionally.
5. Effective bounds for result 4 from the explicit constructions on each proved family.
