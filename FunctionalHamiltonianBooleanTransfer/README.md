# FunctionalHamiltonianBooleanTransfer

Status: **written proof, not independently audited.**

The question: can the formal lower bound VP ≠ VNP for the Hamiltonian cycle polynomial (claimed in the AI-written preprint hexagon:2611.00954v1, unchecked by humans) be turned into a Boolean lower bound by going through *functional* computation on the Boolean cube (Forbes–Kumar–Saptharishi)? This package pins down the exact transfer. A functional lower bound for the directed HC polynomial over F_2 is **equivalent** to ⊕P ⊄ P/poly. Given the preprint, any functional-to-formal reduction for HC is equivalent to that same open problem.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | What FKS 2016 prove: functional LBs for homogeneous depth 3 and for depth 4 with O(1) individual degree. Their Boolean link is #P vs ACC^0 in large characteristic. They give no general-circuit or F_2 statement | KNOWN (restated) |
| A | L^fn_{F_2}(ĝ) = B_{∧,⊕}(g) exactly; B(g)/5 ≤ L^fn_{F_2}(ĝ) ≤ 3B(g) | PROVED (folklore) |
| B | Over F_p: L^fn ≤ 3B + 2⌈log p⌉ and B ≤ O(log^2 p) L^fn | PROVED (folklore) |
| C1 | Parity of directed Hamiltonian cycles is ⊕P-complete; perm = det in char 2; undirected HC is 0 mod 2 | KNOWN (Valiant 2005; Björklund–Husfeldt 2013) |
| C2 | perm mod p (p odd prime) on 0/1 matrices is Mod_pP-hard, and Mod_pP ⊆ P/poly iff it is in P/poly | KNOWN in substance (Valiant 1979); proof written out |
| D | ⊕P ⊄ P/poly ⟺ L^fn_{F_2}(HC_m) superpolynomial; Mod_pP ⊄ P/poly ⟺ L^fn_{F_p}(perm_m) superpolynomial; an a.e. functional bound s(m) gives De Morgan size > s(m)/3 for ⊕DHC_m | PROVED |
| E(a) | The qualitative transfer "HC functional-poly over F_2 ⟹ HC formal-poly" is equivalent to "⊕P ⊆ P/poly ⟹ HC ∈ VP over F_2" (Valiant ⟹ Cook direction) | PROVED |
| E(b) | Given the preprint's HC theorem over F_2, that transfer is equivalent to ⊕P ⊄ P/poly | CONDITIONAL (Hexagon-HC over F_2) |
| E(c) | A PIT-conditional transfer would give "PIT ∈ P ⟹ ⊕P ⊄ P/poly" | CONDITIONAL (same) |
| E-rem | Downward self-reduction of HC preserves the cube, so it only maps functional circuits to functional circuits | PROVED (remark) |

## Known versus new

Theorems A, B and C are folklore or cited. The equivalence D is an elementary combination of them; it is not found stated in this form in the literature. Theorem E is a short observation, not found in the literature. It shows the planned "functional-to-formal" step for HC is not an intermediate lemma but the Boolean lower bound itself.

## Weakest step

Citation-level facts: ⊕P-completeness of directed Hamiltonian-cycle parity (Valiant, COCOON 2005, as cited by Björklund–Husfeldt), and the entries of Valiant's 1979 permanent reduction together with complement-closure of Mod_pP for prime p (Beigel–Gill). The conditional parts rest entirely on the unchecked preprint.

## Open questions

- Does the parsimonious-reduction route give Mod_pP-completeness of directed HC mod p for odd p? (perm suffices for odd p.)
- Is there any natural functional measure on the cube (like shifted evaluation dimension) that the preprint's spectral method could be rephrased in? This package does not address that; it only shows that no reduction can bypass it cheaply.

## Credits

M. A. Forbes, M. Kumar, R. Saptharishi (functional lower bounds, CCC 2016); L. G. Valiant (permanent 1979; parity completeness 2005); A. Björklund, T. Husfeldt (parity of directed Hamiltonian cycles, 2013); P. Bürgisser (Cook's versus Valiant's hypothesis, 2000); S. Toda; R. Beigel, J. Gill; V. Kabanets, R. Impagliazzo. The formal lower bound used conditionally is from the preprint hexagon:2611.00954v1.
