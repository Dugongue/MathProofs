# Review notes on the base cutoff proof

These notes concern [SmoothImmersionCutoff/README.md](../SmoothImmersionCutoff/README.md). The three points flagged there for independent review were rechecked:
- §2: the row cycles survive the surgeries;
- §3: the fixed-homotopy-type realization B = N # (−N), including the cancellation of the surgery obstruction and the Arf invariant;
- §5: the periodicity lemma and the effective multiplier.

No gap was found in the mathematics. Three points of exposition should be stated explicitly.

1. **Injectivity in §1.** The argument identifies a stable class on X with its image under the collapse X → X/W. This uses that [X/W, BSO] → [X, BSO] is injective. The Puppe sequence gives this: the next map is induced by the suspended attaching maps, and these are suspended Whitehead products, hence null.

2. **Sign of the normal invariant in §3.** The normal invariant may be taken to be h^*f_t or −h^*f_t. Either choice works, since p_{c/2}(−y) = −p_{c/2}(y) on a wedge of spheres. The proof should fix one convention.

3. **The final equation in §5 is inhomogeneous.** It has the form "a quadratic polynomial in the free Euler coordinates equals a constant", with linear terms coming from the coset base point. Cite Grunewald and Segal's treatment of inhomogeneous integral quadratic equations (J. reine angew. Math. 569 (2004)) alongside, or instead of, the 1981 paper on quadratic forms.

**Priority check.** Manin–Weinberger, Theorem 3.1 (arXiv:1812.09413v4):
- decidability when the codimension c is odd, or m ≤ 2c−1;
- undecidability when c is even and m ≥ 4c, including on closed manifolds.

Their hard instances change homotopy type from instance to instance, and they describe their dimension bound as "probably not optimal". The cutoff at m = 2c+2, its c.e.-completeness, and the single homotopy type are not in that paper.
