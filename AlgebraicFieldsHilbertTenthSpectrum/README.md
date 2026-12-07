# Hilbert's tenth problem over algebraic fields: degrees, genericity and measure

**Status: written proof, not independently audited.**

For a field $K$, $\mathrm{H10}(K)$ is the set of integer polynomial systems that are solvable in $K$. $\mathrm{Root}(K)$ is the set of one-variable integer polynomials with a root in $K$. This package locates $\mathrm{H10}(K)$ for algebraic extensions $K$ of $\mathbb Q$ relative to $\mathrm{Root}(K)$. It covers which Turing degrees occur, what happens for a Baire-generic field and for a Haar-random fixed field, and where uniform algorithms work.

Full statements and proofs are in [Proof.md](Proof.md).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For algebraic $K$: $\mathrm{Root}(K)\le_1\mathrm{H10}(K)\le_e\mathrm{Root}(K)$ uniformly. So the two sets have the same enumeration degree, $\mathrm{H10}(K)$ is c.e. in $\mathrm{Root}(K)$, and $\mathrm{H10}(K)\le_1\mathrm{Root}(K)'$. | proved (elementary; folklore level) |
| 1.1 | $\deg\mathrm{Root}(K)$ is the least Turing degree of a copy of $K$ inside $\overline{\mathbb Q}$. If $G_K$ is $e$-generated, it is the least degree of an $e$-tuple $\sigma$ with $\overline{\mathbb Q}(\sigma)\cong K$. Both minima exist. | proved |
| 2 | The bound in 1 fails for non-algebraic countable fields. A function field of a product of conics with independent quaternion classes has computable Root but can encode any set into $\mathrm{H10}$ (Amitsur's theorem). | proved (counterexample) |
| 3 | One truth-table functional $\Psi$ computes $\mathrm{H10}(K)$ from $\mathrm{Root}(K)$ for every PAC field of characteristic 0. For algebraic $K$, $\Psi$ is correct iff $K$ is PAC. | known in substance (Fried–Jarden); the uniform form and the converse are proved here |
| 4 | Every Turing degree is $\deg\mathrm{H10}(K)=\deg\mathrm{Root}(K)$ for some algebraic PAC field $K$, uniformly in a set of that degree. | proved; not found in the literature we checked |
| 5 | For a comeager set of $K\in\mathrm{Sub}(\overline{\mathbb Q})$: $\mathrm{H10}(K)\equiv_{tt}\mathrm{Root}(K)$, this set is not computable, and it computes no fixed non-computable set (in particular not the halting problem). | corollary of Dittmann–Fehm (PAC is comeager) plus 3 |
| 6 | For $\mu_e$-almost all $\sigma\in G_{\mathbb Q}^e$: $\mathrm{H10}(\overline{\mathbb Q}(\sigma))\equiv_{tt}\mathrm{Root}$. Its degree is the least degree of a tuple with an isomorphic fixed field. It computes a Bernoulli($2^{-e}$)-random sequence, and it does not compute the halting problem. | corollary of Jarden's theorem plus 3, 1.1 and Sacks |
| 7 | The fields with $\mathrm{H10}(K)\not\equiv_T\mathrm{Root}(K)$ form a meagre and Haar-null set. Assuming Bhargava–Burungale (arXiv 2611.16130), $\mathbb Q$ is such a field. | proved (non-emptiness assuming Bhargava–Burungale) |
| 8 | Assuming Bhargava–Burungale (arXiv 2611.16130), no Turing functional computes $\mathrm{H10}(K)$ from $\mathrm{Root}(K)$ for all algebraic $K$. | proved |
| 9 | Top of the interval. Over the computable degree it is attained by $\mathbb Q$, assuming Bhargava–Burungale. In every degree $\mathbf d$ it is attained by an explicit multiquadratic field $K_S$, provided $\mathbb Z$ is Diophantine in $K_S$. | conditional |
| 10 | Assuming Bhargava–Burungale (arXiv 2611.16130), Miller's results on subrings of $\mathbb Q$ that were conditional on an existential definition of $\mathbb Z$ in $\mathbb Q$ now hold. This includes that $\mathbb Q$ is HTP-complete in his sense. | known (conditional), now unconditional given Bhargava–Burungale |
| 11 | Zero-one law: none for isomorphism-invariant properties (e.g. $\sqrt2\in K$ has measure $2^{-e}$). For degree-invariant properties it is open. | partly refuted, partly open |

## What is known and what is new

Known: PAC fields have existential theory decidable relative to their algebraic part (Fried–Jarden). Fixed fields of almost all $\sigma$ are PAC (Jarden). Generic algebraic fields are PAC, Hilbertian and $\omega$-free, and $\mathbb Z$ and rings of integers are not definable in them (Eisenträger–Miller–Springer–Westrick; Dittmann–Fehm). For subrings of $\mathbb Q$ there is a full degree-theoretic study of the HTP operator (Kramer–Miller; Miller).

New here, as far as our literature search shows:
* the exact envelope $\mathrm{H10}(K)\equiv_e\mathrm{Root}(K)$;
* the characterisation of exactly where the canonical PAC functional is correct;
* realisation of every Turing degree by PAC algebraic fields;
* the degree-theoretic form of the generic and random results (no cone above a non-computable set);
* the conditional top-of-interval theorem.

All of these are elementary given the cited inputs. Not compared against: M. Jarden and A. Shlapentokh, *Decidable algebraic fields* (J. Symb. Log. 82 (2017)), which relates decidability of large algebraic fields to their computability as subsets of the algebraic closure and may overlap with Results 1.1, 3 and 4.

## Open questions

1. Which pairs $(\deg\mathrm{Root}(K),\deg\mathrm{H10}(K))$ occur strictly between the bottom ($\mathbf d,\mathbf d$) and the top ($\mathbf d,\mathbf d'$)? This is open even for computable Root with a c.e. degree strictly between $\mathbf 0$ and $\mathbf 0'$.
2. Is $\mathbb Z$ Diophantine in some infinite algebraic field? By Result 9 this would give the top of the interval in every degree.
3. Are there uncountably many algebraic fields with $\mathrm{H10}\not\equiv_T\mathrm{Root}$?
4. Is $\deg\mathrm{Root}(\overline{\mathbb Q}(\sigma))$ a random degree for almost all $\sigma$, and is there a zero-one law for degree-invariant properties?
5. If $\mathbb Z$ is Diophantine in an algebraic field $K$, must $\mathrm{Root}(K)'\le_T\mathrm{H10}(K)$?

## Credits

The cited inputs are due to M. Fried and M. Jarden (PAC fields, Hilbert sets, Jarden's measure theorem); S. A. Amitsur (generic splitting fields); K. Eisenträger, R. Miller, C. Springer and L. Westrick (the topology on algebraic fields); P. Dittmann and A. Fehm (genericity of PAC); K. Kramer and R. Miller (the HTP operator); R. Miller (HTP-complete rings); G. E. Sacks (measure of cones); and M. Bhargava and A. Burungale (the Diophantine definition of $\mathbb Z$ in $\mathbb Q$, arXiv 2611.16130), used only where stated.
