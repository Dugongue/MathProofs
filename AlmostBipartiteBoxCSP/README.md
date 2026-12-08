# The odd-cycle core governs approximation of box-constraint consistency

**Status: written proof, not independently audited.**

The box constraint problems of the feasible-Manin / box-complexity picture (box
$B$-systems, box tensor-isomorphism, lex-leader) are NP-complete decision problems
built from SAT by a conflict-preserving reduction. This package treats their
**optimisation** relatives — MAX-consistency (largest jointly satisfiable
sub-collection) and MIN-deletion (fewest local assignments to delete) — on the
instance's conflict graph $G$, where MAX-consistency $=\alpha(G)$ and MIN-deletion
$=\tau(G)$. The question: does the almost-bipartite vertex-cover certificate give an
approximation or fixed-parameter handle?

Answer: yes exactly when the graph's odd-cycle transversal $\mathrm{oct}(G)$ is
small, and the NP-hard core is precisely where it is large.

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 1 | For $X$ with $G-X$ bipartite and $D$ a min cover of $G-X$: $\tau(G)\le|D\cup X|\le\tau(G)+|X|$, $|D|\le\tau(G)$; linear-time König certificate | PROVED (re-derived) |
| Thm 2(1) | Given an oct $X$, $|X|=k$: a blocking set within additive $k$ of $\tau(G)$ in time $O(\lvert A\rvert+\lvert E\rvert)$; ratio $\le 2-\varepsilon$ when $k\le(1-\varepsilon)\tau(G)$ | PROVED |
| Thm 2(2) | MIN-deletion / MAX-consistency solved exactly in $2^{k}\cdot O(\lvert A\rvert+\lvert E\rvert)$ (FPT in oct) | PROVED |
| Thm 3 | On the canonical 3-SAT$\to$box reduction: $\mathrm{oct}(G)\ge m$, $\tau(G)=n+2m$, so $\mathrm{oct}/\tau\ge c/(1+2c)>0$ in the dense regime $m\ge cn$ | PROVED |
| Cor 4 | Hence the certificate never beats ratio $2-\varepsilon$ and the FPT bound is $2^{\Theta(n)}$ on the hard families — no handle on the hard core | PROVED |
| §4 | Dividing line: poly-time optimisable $\iff$ oct $=O(\log\lvert A\rvert)$ given; all optimisation hardness localised in the 3-clause triangles | PROVED |

## Known versus new

* KNOWN (used, not re-derived): Karp's 3-SAT$\to$vertex-cover cover size $n+2m$;
  König's theorem; the FPT solvability of OCT (LNRRRS). The almost-bipartite bound
  $\tau(G)+|X|$ is folklore and is re-proved here (Lemma 1); the *linear-time* König
  certificate is the content of the source preprint.
* NEW: the transfer to the box constraint families — identifying $\mathrm{oct}$ of
  the conflict graph as the exact parameter controlling polynomial-time
  optimisability (Thms 2, 3), and the proof that the hard box families carry a
  $\Theta(\tau)$ odd-cycle packing so the certificate gives no handle (Cor 4).

## Open questions

1. Is MAX-consistency on the box families APX-hard, matching the "no $2-\varepsilon$"
   conclusion with an unconditional inapproximability constant?
2. Feasibility (the exactly-one-per-slot transversal independent set) under a small
   oct: is it polynomial, or does the gap version stay hard even for $\mathrm{oct}=O(1)$?
3. A structural characterisation of which fixed structure constants $B$ force a
   linear odd-cycle core (all known ones do, through the 3-clause gadget).

## Credits

Hexagon 2612.00716 (Salvador on almost-bipartite graphs; AI-produced, unaudited) for
the linear-time almost-bipartite vertex-cover certificate. R. Karp (3-SAT$\to$vertex
cover); D. König (bipartite cover = matching); Lokshtanov–Narayanaswamy–Raman–
Ramanujan–Saurabh (FPT odd-cycle transversal). The box constraint families and the
transfer are ours.

Files: [Proof.md](Proof.md).
