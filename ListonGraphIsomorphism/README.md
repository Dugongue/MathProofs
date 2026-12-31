# Logarithmic Weisfeiler–Leman dimension under matching edits

**Main result.** There are infinitely many sizes $N$ at which two nonisomorphic graphs are obtained by adding $\Theta(N^{3/4})$ disjoint edges apiece to the same explicitly specified uncoloured graph. The two sets of added edges are drawn from one prescribed matching of nonedges. Counting Weisfeiler–Leman needs $\Omega(\log N)$ dimensions to distinguish the graphs, even with the corrections marked. Each graph is identifiable among arbitrary graphs in $O(\log N)$ dimensions without markings.

Moreover, in each graph the added matching is the **unique** binary correction of row and column weight at most one giving the least possible rank. The minimum is $n^2+5$ for $N=7\binom{n^2}{2}$ in these examples. Both graphs have rank-width $\Theta(\sqrt N)$. The minimum number of vertices to fix pointwise to eliminate all automorphisms is $(\log_3 N)/16+O(1)$, with explicit bounds one apart.

The construction separates two questions. The sparse correction can be read intrinsically by elementary counts. Recognizing what that correction encodes still requires logarithmic counting width in the worst case.

## Proofs

1. [The template and a rank inequality](Template.md) encode any graph by a matching with a unique lift of every isomorphism. A transitive space containing the rows and columns controls arbitrary sparse errors, even though the seven vertex types are individually distinguishable.
2. [Transfer and stabilizer bounds](Transfer.md) use the Latin square of a group. Four group pebbles suffice per output pebble. A perfect matching on ordered representatives resolves the ambiguity of unordered pairs. Central shears and explicit pins give nearly equal bounds on base size.
3. [Canonical forms from commuting tuples](Frames.md) give a direct canonical model and the full transporter for the class-two groups used here and their encoded graphs. For centre dimension three the construction examines at most $3^{3d^2/8+O(d)}$ frames for quotient dimension $d$. All ambiguity in the choice of quotient representatives is retained by one linear system.
4. [Identification among arbitrary graphs](Identification.md) proves the upper bound by recovering a table and checking the full inverse construction with bounded-length tuple codes.

## Dependencies and scope

The logarithmic lower bound uses [Matthew Liston, finite groups with logarithmic Weisfeiler–Leman dimension, Theorem A](https://doi.org/10.5281/zenodo.23579874), specifically its counting Version II pair bound with centre of order 27. The conclusions requiring such pairs are conditional on that preprint. The template, rank inequality, game transfer, pin bounds, canonical model and identification proof are independent of their existence. The canonical model uses the principle of retaining all tied maps from [Liston's canonization proof, Appendix B §2.2](https://doi.org/10.5281/zenodo.24024501), with the required symmetry argument proved directly here.

These are AI-assisted informal proofs for review. No priority claim is made. The lower bound concerns counting dimension. The arguments give no running-time lower bound or polynomial-time solution for unrestricted graph isomorphism.
