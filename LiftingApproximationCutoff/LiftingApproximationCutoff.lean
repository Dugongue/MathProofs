import Mathlib.Data.Nat.Basic

/-!
# Approximation thresholds for relative homotopy lift counts

An approximation-preserving reduction uses randomized polynomial time in the input length and inverse requested relative error. The reductions below that merely rescale a count use a known positive rational of polynomial bit length and preserve the relative approximation directly. A fully polynomial randomized approximation scheme is abbreviated FPRAS.

For every fixed finite lifting map in the simply connected setting, with finite fibre homotopy groups through the chosen source dimension, approximating the number of marked homotopy lifts is equivalent under these reductions to approximating a fixed finite constraint problem. Its table has one sort for each possible simplex over the base and records a map on the whole simplex times a circle. Singleton pins are admitted for constant-circle labels. The two reductions go in both directions and preserve the dimension bound of the lifting input.

There is a universal one-dimension window for a further approximation boundary. Let \(d\) be the first integral Mal’cev failure in the relative Postnikov tower, and suppose the relevant fibre groups are finite. Below \(d\), exact counting is already in FP. At \(d+1\) and above, within the finite homotopy range, there is no FPRAS unless \(\mathrm{NP}=\mathrm{RP}\). Indeed the fixed-map decision classification gives NP-complete existence there, so an FPRAS would give a bounded-error randomized test for satisfiability by testing whether the estimated count is zero. Applying the test with amplified accuracy during ordinary satisfiability self-reduction and verifying the final assignment gives a one-sided randomized machine. If exact counting at \(d\) is in FP, these implications locate the approximation threshold as well. When counting is already hard at \(d\), a separate approximation argument is needed.

We supply that argument for the entire single-variable cup-polynomial family over prime fields, with arbitrary base coefficients and with or without a section. In its counting-only dimension the relative count is approximation-equivalent to \(\#\mathrm{SAT}\) even for one fixed marking and with positive counts on all oracle inputs used by the reduction. The relevant obstruction term is detected by its derivative in the loop direction. When the derivative is independent of the lower lift but a non-Frobenius term remains, the next dimension is approximation-equivalent to \(\#\mathrm{SAT}\) via the primary obstruction. The all-Frobenius case is exactly computable for the two-stage fibration.

There is also a sharp cutoff for every map with a \((k-1)\)-connected fibre in dimension \(2k-1\), the first dimension in which nonlinear counting can occur at that connectivity. The bottom Whitehead pairing gives the criterion. Its vanishing gives exact polynomial-time counting. Any nonzero pairing gives approximation equivalence to \(\#\mathrm{SAT}\) with a constant base map and a fixed marking. In particular this classifies all the maps in scope in source dimension three.

For a fixed characteristic-two cup-power map, explicit nested source classes in the same dimension exhibit an FPRAS, \(\#\mathrm{BIS}\)-equivalence and \(\#\mathrm{SAT}\)-equivalence. Without a marking, another construction realizes all homogeneous bilinear systems and transfers binary matroid approximation hardness. A sufficient algebraic hardness criterion covers any positive-weight realization of a finite nonzero one-sided linear table. The remaining general question is to classify the actual constant-circle constraint languages at \(d\) for arbitrary maps when the loop obstruction first fails. The companion Lean theorem checks the exact Boolean gate score used by the marked approximation reduction.

## An approximation-preserving equivalence for every finite-stage lifting problem

Fix \(p:E\to B\) between finite simply connected complexes, with simply connected homotopy fibre \(F\), and fix a source dimension bound \(D\ge2\). Suppose \(M_i=\pi_i(F)\) is finite for \(i\le D\), and let \(N_{p,D}\) count homotopy classes of lifts over the prescribed base map and relative to the prescribed lift on a subcomplex. The input is a finite simplicial pair of total dimension at most \(D\). Lifts are interpreted in the fibration replacement of \(p\), with homotopies fixed on the marking.

There is an explicit finite constraint language \(\Gamma_{p,D}\) such that
\[
 N_{p,D}\equiv_{\rm AP}\#\operatorname{CSP}(\Gamma_{p,D}).
\]
Each reduction uses at most one oracle query. It replaces the exact oracle output by its product with a known positive rational of polynomial bit length, so it preserves any multiplicative approximation guarantee, including the required output of zero when the true count is zero. The reverse direction compiles arbitrary instances of the indicated language to valid lifting instances of the same dimension bound.

### A state sum with a positive normalization

Take \(W=P_D(p)\) in the standard relative simplicial cochain model. The map \(E\to W\) has \(D\)-connected homotopy fibre. Consequently relative lifts and their relative homotopies on sources of dimension at most \(D\) have the same classes in \(E\) and \(W\), by obstruction theory on the source and its cylinder. Write \(C=\Delta^1/\partial\Delta^1\) and \((Y,H)=(X\times C,A\times C)\). Pull the base and marking back from \((X,A)\). The mapping space of relative lifts into \(W\) on \((Y,H)\) is the free loop space of the corresponding mapping space for \((X,A)\).

For a finite homotopy type \(Z\), write \(|Z|_{\rm h}\) for the sum over components of the alternating product of their positive homotopy group orders. Free loop evaluation on a connected component has the same fibres as the based path fibration. The homotopy cardinality of that component of the loop evaluation total space is therefore one. In particular the required ordinary class count is the homotopy cardinality of the lift space on \((Y,H)\). [Faria Martins and Porter, finite homotopy cardinality](https://arxiv.org/abs/2301.02491)

Let \(n_j\) count the relative nondegenerate \(j\)-simplices of \((Y,H)\), and let \(S(Y,H)\) be the number of strict cochain-model lifts. The normalization is
\[
 N_{p,D}=c(Y,H)S(Y,H),\qquad
 c(Y,H)=\prod_{i=2}^D |M_i|^{\sum_{j<i}(-1)^{i-j}n_j}.
\]
At stage \(i\) the space of lifts over a fixed lower lift is either empty or a relative \(K(M_i,i)\)-torsor. Its strict representatives form a translate of the \(i\)-cocycles, while its homotopy groups are the relative cohomology groups in reversed degrees. Alternating group orders telescope, giving the displayed factor at that stage. The calculation holds with a weight constant on homotopy components, because every component of the torsor has the same number of raw representatives. Summing along the tower is therefore valid even when upper stages extend only some lower components. Bounded-dimensional products and all integer and rational factors have polynomial size. [Čadek, Krčál and Vokřínek, simplicial Moore–Postnikov cochains](https://arxiv.org/abs/1307.6444)

### The permitted constraint language

The sort \((n,\sigma)\), for \(0\le n\le D\) and \(\sigma\in B_n\), consists of all maps \(\Delta^n\times C\to W\) over \(\sigma\circ\operatorname{pr}\). There are finitely many labels, computed by enumerating bounded-degree tables of finite cochains. Include the unary sort predicates, the graphs of precomposition by the simplicial operators \(\theta\times\operatorname{id}_C\), and singleton relations **only for labels constant along \(C\)**. The sorts form a tagged disjoint union. A single constraint variable records a whole simplex prism. This choice allows arbitrary conjunctions of operator constraints, including identifications and degeneracies.

For the forward reduction, the variables are the source simplices through degree \(D\), with all operator compatibilities and the given constant-circle marking. Solutions are in bijection with strict maps on the entire product \((Y,H)\) by the simplicial colimit description of \(X\). Use \(c(Y,H)\) to rescale the count.

For the reverse reduction, every typed variable freely generates a truncated representable simplex of its indicated base sort. Quotient these free generators by the operator constraints, closing under all operators through degree \(D\). This is a polynomial-size congruence computation, since the number of operators per generator is fixed. Extend the truncated source by degeneracies with no additional nondegenerate simplices above \(D\). A demanded empty sort, a conflict of sorts or incompatible pinned restrictions gives zero. Unconstrained variables contribute a known power of the universe size. Consistent pins generate a marked subcomplex \(A\) with a well-defined map \(a:A\to W\), because the allowed pins have no circle dependence. Assignments to the original instance are in bijection with the strict lift maps on \((X\times C,A\times C)\) for this stage marking, apart from the known unconstrained factor.

Return a mark in \(E\) without adding source cells in dimension \(D+1\). The marking in \(W\) factors through the fixed finite \(T=\operatorname{sk}_D W\). Fix once a map \(T\to\operatorname{Ex}^{\infty}E\) whose composite to \(\operatorname{Ex}^{\infty}W\) is homotopic to the inclusion. Existence follows by connectivity. Choose such a homotopy and project to \(\operatorname{Ex}^{\infty}B\). Pull this base track back along the mark. Extend it to a track on \(X\) with the original base map at its initial endpoint. Induct over the nondegenerate source simplices, filling from the boundary prism and the initial simplex. These inclusions are anodyne. Every filler needed in fixed degree comes from a fixed finite table, since the initial labels and marked tracks form finite sets and the possible lower-dimensional face tracks have already been chosen from finite tables. All chosen data lie in one finite iterate \(\operatorname{Ex}^r\). Use the final endpoint together with the chosen \(E\)-mark, and apply \(\operatorname{Sd}^r\dashv\operatorname{Ex}^r\). The returned square has the original dimension bound. The track transports the prescribed-boundary lift space by a homotopy equivalence, so its class count agrees with the original stage-marked count. If finite simplicial complexes are required, apply the bounded-dimensional simplicial-set conversion to the pair. [Čadek et al., Section 3.4](https://arxiv.org/abs/1302.2370)

In the output use the **pre-transport** factor \(c(X\times C,A\times C)\) from the original simplicial quotient. Divide by it and multiply by the unconstrained factor. Both are positive and explicitly known. For an oracle answer within a factor \(e^{\pm\varepsilon}\) of the class count, rescaling gives an answer within the same factor of the constraint count. Source dimension exactly \(D\) can be enforced by a fully marked constant simplex of that dimension.

### Consequence for the approximation cutoff

Thus finding an FPRAS, a reduction from approximate satisfiability counting, or an intermediate approximation degree for \(\Gamma_{p,D}\) gives exactly the same result for \(N_{p,D}\). In particular the equivalence applies at the dimension where the exact count first becomes hard but deciding existence is still polynomial-time. The general finite-language approximate counting problem cannot be classified by the exact counting criterion alone. Known classifications include Boolean languages and certain conservative families with all unary weights. The present proof uses only the constant-on-the-circle pins and gives no right to adjoin arbitrary singleton or unary weight constraints on nonconstant loop states. [Dyer, Goldberg and Jerrum, Boolean approximation trichotomy](https://arxiv.org/abs/0710.4272) · [Chen et al., conservative counting CSPs](https://arxiv.org/abs/1208.1783)

## Approximation hardness for one-sided linear tables

Let \(S\) be a fixed finite set and \(B_0,H\) be fixed finite abelian groups. Let \(L_s:B_0\to H\) be a homomorphism for each \(s\in S\). Assume some \(L_s\ne0\) and that there is an \(s_0\) with \(L_{s_0}=0\). Instances have unknowns in \(S\) and in \(B_0\), and consist of equations
\[
 \sum_{\ell}\epsilon_\ell L_{s_\ell}(b_\ell)=0,
 \qquad \epsilon_\ell\in\{1,-1\}.
\]
Each \(s_\ell\) can be a variable or a fixed element of \(S\). The \(B_0\)-variables remain unpinned. Count all assignments, including the \(B_0\)-variables. Then the count is \(\#\mathrm{SAT}\)-equivalent under approximation-preserving reductions, even with a fixed arity bound depending only on the table. Every such instance is satisfiable, by taking all \(B_0\)-variables zero.

The statement is also a sufficient condition for approximation hardness of a homotopy counting problem. It suffices to realize these counts in that problem with a known positive rational multiplier of polynomial bit length. The theorem leaves open which arbitrary free-loop Postnikov obstructions supply a table of this form.

### Boolean states by maximal kernel size

Let \(G\) be the subgroup of \(\operatorname{Hom}(B_0,H)\) generated by the \(L_s\). Choose a nonzero \(J\in G\) with the smallest image order and write \(K=\ker J\), \(W=\operatorname{im}J\), \(U=B_0/K\). The induced map \(\bar J:U\to W\) is an isomorphism. Fix an expression \(J=\sum_{j=1}^m\eta_jL_{t_j}\) with \(\eta_j\in\{1,-1\}\). A wire is represented by \(m\) independent \(S\)-variables with group value \(L=\sum_j\eta_j L_{s_j}\). Both wire values \(0,J\) occur, by setting all slots to \(s_0\) or using the chosen expression. Let \(d_0,d_1\ge1\) be their respective multiplicities. These are constants of the fixed table. All uses of sums of maps can be expanded into permitted terms, with \(J\) using fixed \(S\)-pins.

For a wire with value \(L\), impose a local system on a private variable \(b\in B_0\),
\[
 Jb=0,\qquad Lb=0.
\]
It has at most \(|K|\) solutions, attaining that number exactly when \(L|_K=0\). On a second private pair \((b,c)\) impose
\[
 Jb+Lc=0,\qquad Lb+Lc=0.
\]
The first equation alone has at most \(C=|B_0|^2/|W|\) solutions. This follows by taking the kernel of the homomorphism with image \(W+\operatorname{im}L\). Equality requires \(\operatorname{im}L\subseteq W\). When the first local system also attains its maximum, \(A=\bar J^{-1}\bar L\) is a well-defined endomorphism of \(U\). Then the first equation says \(\bar b=-A\bar c\), and the second holds for every such pair exactly when \(A^2=A\). If \(A\ne0\), minimality of \(|W|\) forces \(|\operatorname{im}L|\ge|W|\). Since \(L\) lands in \(W\), this makes \(A\) onto. A surjective idempotent is the identity. Thus the two systems simultaneously attain their upper bounds exactly for \(L=0\) or \(J\). Each strict loss in either system makes its kernel a proper subgroup of the maximal allowed size, of size at most half that size. For the second system this uses the index of \(W\) in \(W+\operatorname{im}L\) if the first equation already has fewer than \(C\) solutions, and otherwise the index of the second equation's kernel inside the kernel of the first.

### Gates and amplification

For wire values \(L_a,L_b,L_o\) representing two inputs and an output, the AND check uses a private pair \((u,v)\) and equations
\[
 Ju+L_av=0,\qquad L_bu+L_ov=0.
\]
Again it has at most \(C\) solutions for every choice of wires. On Boolean wire values it attains \(C\) exactly when \(A_o=A_b A_a\), by eliminating \(\bar u\) from the first row. A complemented-wire check uses a private \(u\) with
\[
 (L_a+L_{\bar a}-J)u=0.
\]
Its upper bound is \(|B_0|\), achieved exactly when the two Boolean values are complementary. A final acceptance uses \((L_o-J)u=0\), with the same upper bound. A violated check loses at least a factor two. All these conditions concern the number of solutions of equations on private variables, and require no pin on a \(B_0\)-variable.

Start with a Boolean circuit for a given satisfiability formula, expressed using AND and NOT. Use a wire and a complementary wire for every input and gate output, and enforce their complementary relation. The number of physical assignments of all the \(S\)-slots representing any valid Boolean evaluation is
\[
 b_0=(d_0d_1)^w,
\]
where \(w\) is the number of ordinary wires. For a NOT gate with input \(a\) and output \(o\), apply the complemented-wire check to \(a,o\) as well, keeping the two physical wires separate. Add the Boolean-state gadgets and the acceptance check. Distinct satisfying input assignments produce distinct valid evaluations, and each one determines every gate output and complementary value.

Write \(M\) for the product of the upper bounds of all the local systems, and \(n\) for the number of \(S\)-slots. Replicate every local system \(r\) times, using new private \(B_0\)-variables and sharing all wire slots. For each good wire assignment the extension count is \(M^r\). Every other wire assignment has at most \(M^r2^{-r}\) extensions, by the uniform upper bounds and at least one failed check. The resulting count \(Z\) therefore satisfies
\[
 \frac{Z}{b_0M^r}=\#\mathrm{SAT}+e,\qquad
 0\le e\le |S|^n2^{-r}.
\]
For \(0<\varepsilon\le1\), choose \(r\) so that the error bound is at most \(\varepsilon/16\). This uses only polynomially many replicas. Query an approximator for \(Z\) with relative accuracy expressed as the factor interval \(e^{\pm\varepsilon/4}\), then divide by \(b_0M^r\). If the result is below \(1/2\), return zero. On a successful oracle call, the zero case indeed falls below \(1/2\), and the positive case exceeds \(1/2\) and is within \(e^{\pm\varepsilon}\) of the true satisfiability count. The arithmetic has polynomial bit length. All individual equations have bounded arity because the expansion of \(J\) and the wire width depend only on the fixed table.

The opposite approximation reduction follows from \(\#P\) membership, or directly by encoding each finite-domain variable with a unique Boolean codeword and every constraint by a Boolean circuit with unique auxiliary gate evaluations. This maps assignments bijectively to satisfying assignments of a CNF representation of the circuit. Thus the two problems are equivalent under approximation-preserving reductions. In particular an FPRAS for this count would give one for \(\#\mathrm{SAT}\), and deciding satisfiability by self-reduction and checking the selected witness would imply \(\mathrm{RP}=\mathrm{NP}\).

## The first possible nonlinear dimension for a highly connected fibre

Let \(k\ge2\), let \(p:E\to B\) be a fixed map of finite simply connected complexes, and suppose its homotopy fibre \(F\) is \((k-1)\)-connected. Assume the homotopy groups of \(F\) are finite through \(D=2k-1\). Write \(A_0=\pi_k F\), \(M=\pi_{2k-1}F\), and let \(\kappa\) be the integral Postnikov class with coefficients in \(M\) which classifies the stage of the fibre in degree \(2k-1\). There is a bilinear map
\[
 b:A_0\times A_0\longrightarrow M
\]
given by the cross part of the pullback of \(\kappa\) along the lower-stage multiplication. It is the bottom Whitehead pairing up to the choice of convention for signs. The cross-class definition below fixes the convention and suffices for the proof.

**Theorem.** Exact counting is in FP through dimension \(2k-2\). In dimension \(2k-1\) it remains in FP if \(b=0\), and is approximation-equivalent to \(\#\mathrm{SAT}\) if \(b\ne0\). The latter reduction uses a constant base map in the fibration model and a fixed marking. Deciding existence is polynomial-time in dimension \(2k-1\) in both cases. This result applies to maps without a section, even when their lifting diagrams are twisted over the base.

### The positive criterion

For a sectioned version of the map, put \(Q=P_{2k-2}(p)\). The fold on \(Q\vee_B Q\) extends to a multiplication \(\mu:Q\times_B Q\to Q\) with strict unit in suitable simplicial models. In fact the inclusion of the wedge into the product is \((2k-1)\)-connected as a comparison on fibres over the base. On a fibre this is the usual wedge-to-product connectivity of two \((k-1)\)-connected spaces. The target has fibre truncated in degree \(2k-2\), so the restriction of fibrewise maps to the wedge is an equivalence. Fix a top-stage cocycle vanishing on the section. The difference
\[
 \delta(\mu)=\mu^*\kappa-\mathrm{pr}_1^*\kappa-\mathrm{pr}_2^*\kappa
\]
has a relative class for the product modulo the wedge. The relative Serre spectral sequence for this pair identifies its cohomology in degree \(2k\) with the degree-\(2k\) cohomology of the fibre pair. Indeed all relative fibre groups below \(2k\) vanish, and the base is simply connected. The bottom homology of the fibre smash product is \(A_0\otimes A_0\) in degree \(2k\), by Hurewicz and Künneth, and the preceding homology group vanishes. Thus this class is exactly \(b\in\operatorname{Hom}(A_0\otimes A_0,M)\). The computation on a fibre is independent of the extension \(\mu\) up to homotopy relative to its wedge by the same truncation argument.

If \(b=0\), a primitive of \(\delta(\mu)\) relative to the wedge corrects the sum of the two tautological cochains in the principal upper stage. The result is a fibrewise multiplication on \(P_{2k-1}\) with the section as unit. For a general map consider the diagonal pullback \(E\times_B^h E\to E\), sectioned by the diagonal. It has the same fibre and the same class \(b\) on that fibre. Its stage multiplication with diagonal unit is equivalent to the relative Mal’cev operation on the corresponding stage of \(p\), by the truncation argument of the fixed-map lifting classification. This also applies to every lower stage, where the wedge multiplication already extends by connectivity. The exact counting cutoff applied to these stages gives the asserted polynomial algorithms for any marking.

### Realizing the bilinear derivative

For hardness take a constant base map. Write \(Q=P_{2k-2}F\), pointed at its zero. Start from a wedge of spheres of dimension \(k\), with unmarked ones for variables \(a_j\in A_0\) and marked ones carrying fixed \(A_0\) labels. Use one marked sphere for every distinct constant needed by the reduction. Also use unmarked spheres of dimension \(k-1\), one for each loop variable \(z_i\). For a signed equation of the form \(\sum_\ell\epsilon_\ell b(a_{j_\ell},z_{i_\ell})=0\), attach a degree-\(D\) cell along the signed sum of the product top attaching maps of the corresponding \(S^k\times S^{k-1}\). Use the chosen spheres as the two axes. The pinched sum of characteristic disks maps the new cell to the auxiliary union of the full products and acts in relative degree by the stated signs. Hence the cell is an absolute cycle and cup evaluations on it are the signed sums of the evaluations on the product cycles. The same construction works for \(k=2\), since the cellular boundaries of the product cycles are zero and the pinch uses based attaching maps.

Every lower label tuple gives one class into \(Q\). For existence, collapse the \((k-1)\)-spheres and project each auxiliary product onto its \(k\)-sphere. This gives a map to the wedge of \(k\)-spheres on the comparison space and thus on the new source. Compose with the selected \(A_0\) labels. For uniqueness, any two matching maps on the wedge are homotopic relative to the marked spheres there, and the degree-\(D\) cells add no filling choices up to homotopy because \(\pi_D(Q)=0\). Each lower class admits an upper lift, since the upper obstruction would have degree \(D+1\). Prescribe the marks by representatives into the homotopy fibre, realized as the fibre of a fibration replacement. These are fixed choices of sphere maps. In the strictly commuting finite input convention, transport the marked comparison track by the dimension-preserving construction for finite templates. The returned base map is homotopic to the constant map.

Over a fixed lower class, use multiplication and the relative shear equivalence of the pointed H-space \(Q\) to write any lower loop as \(\mu(\alpha,\gamma)\) up to homotopy, with \(\alpha\) the chosen lower lift and \(\gamma\) its difference loop based at zero and fixed on the mark. Translation by a fixed element in a connected H-space is homotopic to the identity, so the shear gives a homotopy equivalence over its fixed factor. Thus \(\gamma\) is a relative map from \(\Sigma(X/A)\) into \(Q\), where \(A\) is the marked wedge. The suspension of each product attaching map is null. This follows from the split suspension of a product along its two factors, or from the vanishing of suspended Whitehead products. The sums are therefore null after suspension and \(\Sigma(X/A)\) has the homotopy type of a wedge of spheres in dimensions \(k\), \(k+1\) and \(2k\). The pullback of \(\kappa\) along \(\gamma\) vanishes, because the low spheres have dimension below \(2k\) and maps on the \(2k\)-spheres into \(Q\) are null. The term coming from \(\alpha\) also vanishes after slanting.

It remains to evaluate the cross class. In degree \(2k\) this class is pulled back from the cross class of the bottom \(K(A_0,k)\)-coordinates, since the projection induces the Hurewicz isomorphism in the first nonzero fibre homology degree. Thus slanting along the circle gives the pairing of the degree-\(k\) labels \(a_j\) with the degree-\((k-1)\) loop labels \(z_i\). Every tuple of loop labels is possible, by choosing the independent maps from the degree-\(k\) spheres in \(\Sigma(X/A)\) to \(Q\). On each product block the value is precisely \(b(a_j,z_i)\), since the two factors and the circle orientation give the product evaluation of the bottom cross class. It follows that the image of the action on the upper lift torsor consists exactly of these signed lists of equation values.

There is one upper coordinate per row and the relative upper torsor is a copy of \(M^{m}\) for \(m\) rows. For each fixed \(a\), its number of orbits is \(|M|^m\) divided by the order of the image of the homomorphism on the \(z\)-variables. This is \(|M|^m/|A_0|^v\) times the number of solutions in \(z\), where \(v\) is the number of loop variables. Consequently the count differs by a known positive factor from the count of the one-sided linear-table equations with table \(a\mapsto b(a,-)\). Fixed sphere templates and signed pinches give a polynomial-size simplicial realization in total dimension \(D\). If \(b\ne0\), the linear-table theorem gives the lower bound, and membership in \(\#P\) gives the converse approximation reduction to \(\#\mathrm{SAT}\).

## Approximation cutoffs for single-variable cup-polynomial fibrations

Fix a finite simply connected base \(B\), a prime \(p\), and \(N\ge4\). Let \(K=K(\mathbb F_p,2)\) with its degree-two class \(x\), and let
\[
 \kappa=\sum_{j=0}^{\lfloor N/2\rfloor} a_j\smile x^j,
 \qquad a_j\in H^{N-2j}(B;\mathbb F_p).
\]
Take the homotopy fibre of the classifying map \(B\times K\to K(\mathbb F_p,N)\) and project it to \(B\). A relative lift of \(g:X\to B\) consists of a degree-two \(K\)-coordinate and a nullhomotopy of the evaluated classifying map extending the prescribed data on the marking \(A\subseteq X\). Count the ordinary fibrewise homotopy classes relative to \(A\).

**Theorem.** If \(a_h\ne0\) for some \(h\ge2\) with \(p\nmid h\), the first source dimension at which approximating the relative lift count is AP-equivalent to \(\#\mathrm{SAT}\) is \(N-1\). If no such exponent exists but some nonzero nonconstant term has exponent other than a power of \(p\), the first such dimension is \(N\). In both cases counting in smaller dimensions is in FP. If every positive exponent with nonzero coefficient is a power of \(p\), counting is in FP for the two-stage fibration in every source dimension. The conclusions about dimensions at most \(N\) hold for fixed finite simply connected total-space approximations. At the first boundary \(N-1\), testing existence is in P. An arbitrary prescribed marking is allowed in the hard problems and the reductions use just one fixed marking for each fixed map and chosen exponent.

The AP-completeness assertions use the usual multiplicative approximation convention. For \(0<\varepsilon\le1\) an estimate must lie within factors \(e^{\pm\varepsilon}\) of the nonnegative target count, including an exact zero on the success event when the count is zero. In particular, a fully polynomial randomized approximation scheme at either hard boundary would give one for \(\#\mathrm{SAT}\).

### Relative orbit counts

Fix an extension of the lower marked coordinate if one exists. All its possible classes are then its translates by the affine parameter space \(H^2(X,A;\mathbb F_p)\). For \(\alpha\) a lower coordinate, the upper obstruction is in \(H^N(X,A;\mathbb F_p)\). When the obstruction is zero, the lift torsor over that coordinate is \(H^{N-1}(X,A;\mathbb F_p)\). Its classes in the whole relative lifting space are obtained by dividing out the translations from loops in the lower space. For \(\beta\in H^1(X,A;\mathbb F_p)\) the translation is
\[
 L_\alpha(\beta)
   =\sum_{j\ge1} j\,g^*a_j\smile \bar\alpha^{j-1}\smile\beta.
\]
Here \(\bar\alpha\) denotes the absolute class of the chosen lower coordinate. The formula follows by pulling back along the coordinate \(\bar\alpha+\beta\smile t\) on \(X\times S^1\) and slanting with the circle class, whose square is zero. The difference formula also holds relative to a nonzero marking. Form the classifying-map discrepancy on the universal pair \(B\times K\times K\) relative to \(B\times K\times\{0\}\). Restriction is split by projection, hence the relative discrepancy is determined by its absolute binomial expansion. Pulling back to the marked problem preserves the given nullhomotopy in the discrepancy calculation.

It follows that the exact count is a sum over obstruction-free lower coordinates of
\[
 p^{\dim H^{N-1}(X,A;\mathbb F_p)-\operatorname{rank} L_\alpha}.
\]
The obstruction and this rank are polynomial-time computable in normalized finite-field cochains for the fixed classifying map. Thus the full count is in \(\#P\), by guessing a canonical basis-coordinate tuple for the lower cohomology parameter, testing the obstruction, and guessing a second tuple with the indicated quotient dimension. Out-of-range binary representations are rejected. Consequently the count AP-reduces to \(\#\mathrm{SAT}\) by the parsimonious verifier-to-circuit construction and a gate encoding of that circuit with unique auxiliary values.

For dimension at most \(N-2\), only the affine lower coordinate contributes. If every exponent \(j\ge2\) with \(a_j\ne0\) is divisible by \(p\), the derivative is independent of the lower coordinate, so it also gives an exact polynomial-time count through dimension \(N-1\). If all positive exponents are powers of \(p\), the relative obstruction difference is additive by Frobenius and can be counted by linear algebra in arbitrary dimension. These prove the easy cases. It remains to give approximation-preserving lower bounds for both kinds of hard boundary.

### The degree \(N-1\) boundary

Choose \(h\ge2\) with \(p\nmid h\) and \(a_h\ne0\), and set \(r=N-2h\). Fix a finite \(T\to B\) of dimension \(r\) on which \(a_h\) restricts nontrivially. If \(r=0\), use a point. Otherwise use the \(r\)-skeleton of \(B\), whose restriction on \(H^r\) is injective. There is no degree-one case because \(B\) is simply connected. Put \(b=\dim H^r(T;\mathbb F_p)\ge1\).

For \(n\) variables, start with a wedge of \(n\) two-spheres and one anchor sphere \(S^2_*\). A linear test on the variables \(u\in\mathbb F_p^n\) is an equation \(\ell(u)=0\) for an affine linear expression \(\ell\). For each test attach one copy of \(S^1\times\mathbb CP^{h-1}\) along \(\{*\}\times\mathbb CP^1\), using a map of that two-sphere into the wedge whose degree vector lists the coefficients of \(\ell\), including its constant coefficient on the anchor. Use mapping cylinders for the attaching maps. Denote the result by \(Z\), take \(X=T\times Z\) and \(A=T\times S^2_*\), and give \(X\) its base map through \(T\). Prescribe degree one on the marked anchor in the \(K\)-coordinate. A prescribed upper nullhomotopy can be fixed once, since \(\dim A=r+2\le N-2\). The dimension of \(X\) is at most \(N-1\), so all lower coordinates extending this mark lift.

The degree-two cohomology of \(Z\) restricts isomorphically to that of the initial wedge. Indeed each block has degree-two cohomology restricting isomorphically to the attaching sphere, and that sphere has no degree-one cohomology. The pushout sequence then gives independently chosen labels on the wedge spheres. The restriction to a block equals \(\ell(u)z\), where \(z\) is the projective-space generator. Each block supplies its own degree-one circle class and degree-\(2h-1\) top class. In the borderline \(h=2\) pushout sequence the restriction in degree two from the block onto its attaching sphere is surjective, so there are no extra degree-three classes. Restriction to the anchor is surjective in degree two, and relative Künneth for \(T\times(Z,S^2_*)\) therefore gives exactly one lower variable per unmarked sphere, one loop direction per block and \(b\) upper coordinates per block. All lower labels and their loop directions come from \(Z\). Terms with \(j<h\) vanish by their coefficient degree on \(T\), and terms with \(j>h\) vanish in the loop translation by their product degree on \(Z\).

In the block for \(\ell\), the one private loop translates its top coordinates by the fixed vector \(a_h|_T\) multiplied by \(h\ell(u)^{h-1}\). Distinct blocks act on independent summands of upper cohomology. Let \(m\) be the number of test blocks and \(s(u)\) the number of satisfied linear tests. The exact relative lift count is consequently
\[
 p^{(b-1)m}\sum_{u\in\mathbb F_p^n}p^{s(u)}.                 \tag{1}
\]
All factors are explicit and have polynomial bit length. This construction works for any list of affine linear tests of bounded support with coefficients in a fixed finite set, including repeated tests and signed fields implemented by the anchor.

#### A Boolean compiler using only linear-test rewards

Start with a Boolean circuit in AND and NOT gates and require its output to be one. Assign a field variable to every input and gate-output wire. On Boolean labels write \(\Delta_{xy}=[x\ne y]\). For an AND gate with inputs \(x,y\) and output \(z\), use the nonnegative integer reward
\[
 R_{\land}
  =x+y+2(1-z)+\Delta_{xy}+2(1-\Delta_{xz})+2(1-\Delta_{yz}).
\]
The identity \(2xy=x+y-\Delta_{xy}\) shows that this is \(6-2(xy-2xz-2yz+3z)\). The quantity in parentheses is nonnegative and equals zero exactly if \(z=xy\), as seen by checking \(z=0\) and \(z=1\). Thus the reward is at most six and attains six exactly on a valid AND gate. Use \(\Delta_{xz}\) for NOT and \([z=1]\) for the output requirement. Every complement term is a positive indicator. On all field labels implement \(x\) by \([x=1]\), \(1-x\) by \([x=0]\), equality by \([x-y=0]\), and inequality by the sum of \([x-y=c]\) over \(c\in\mathbb F_p^\times\). These are all rewards realized by one or more tests in (1). Integer multipliers are implemented by repetition.

Let \(m_0\) be the number of test blocks before Boolean guards. Add \(m_0+1\) repetitions each of \([x=0]\) and \([x=1]\) for every wire variable \(x\). A wire with any other field value loses \(m_0+1\) reward units and cannot reach the score attained when all guards and all gate tests attain their maxima. Thus there is a known integer \(M\), the sum of these guard maxima and the gate and output maxima, such that \(s(u)\le M\) for every field assignment. Equality gives precisely one label assignment per satisfying input of the circuit. All remaining assignments have score at most \(M-1\). This includes \(p=2\), when the guard contribution is constant.

Repeat every test \(R\) times, with \(R\) large enough that \(p^{n-R}\le\varepsilon/32\). Divide the answer in (1) by its known prefactor and by \(p^{RM}\). The resulting number is \(S+\eta\), where \(S\) is the desired Boolean satisfying-assignment count and \(0\le\eta\le\varepsilon/32\). Ask for accuracy parameter \(\varepsilon/8\). On the oracle success event, thresholding the scaled reply at \(1/2\) returns zero if \(S=0\). For \(S>0\) it retains a relative \(\varepsilon\)-approximation. The source has polynomial size because \(R\) grows linearly in \(n+\log(1/\varepsilon)\). This proves the required AP-hardness in dimension \(N-1\).

### The degree \(N\) boundary

Suppose the first case is absent and choose \(h\ge2\) with \(a_h\ne0\) and \(h\) other than a power of \(p\). Choose positive \(d,e\) with \(d+e=h\) and \(\binom{h}{d}\ne0\pmod p\). Such a split exists by expanding \((1+t)^h\) as a product of powers of \(1+t^{p^j}\) according to the base-\(p\) digits of \(h\). Select one nonzero digit and a power whose subtraction leaves a positive remainder.

Use the same detecting \(T\to B\) and let \(Z\) consist of vertex two-spheres and, for each graph edge \(ij\), a copy of \(\mathbb CP^d\times\mathbb CP^e\) attached along its two \(\mathbb CP^1\) axes to the two endpoint spheres. Here one may mark \(T\times\{*\}\) with the zero coordinate. In \(X=T\times Z\), each edge block yields an obstruction coordinate proportional to
\[
  a_h|_T\,\binom{h}{d}\,u_i^d u_j^e.
\]
The other terms of the polynomial vanish by their degree on \(T\) or on \(Z\), as in the preceding construction. The displayed obstruction vanishes if and only if at least one endpoint has label zero. The complex \(Z\) has an even-cell model, so \(H^1(X,A;\mathbb F_p)=0\) and the upper choice count is independent of the labels. More explicitly the upper coordinate group is \(H^{r-1}(T;\mathbb F_p)\otimes H^{2h}(Z,\{*\};\mathbb F_p)\), since the omitted degree-\(2h-1\) group in \(Z\) is zero. It follows that after dividing by a known power of \(p\), the count is the independent-set partition function at fixed activity \(\lambda=p-1\). Each nonzero label gives \(\lambda\) choices. This first geometric reduction preserves relative error by positive scaling.

To AP-reduce \(\#\mathrm{SAT}\) to that fixed-activity partition function, construct a graph from a Boolean circuit. Use a two-vertex clique for each wire, with the two labels as its vertices. Use a clique of valid local tuples for each gate and a clique enforcing the accepted output. Join each tuple to every inconsistent choice on the wire cliques it mentions. If there are \(c\) cliques, then an independent set has size at most \(c\). The size-\(c\) sets correspond bijectively to satisfying assignments, since each wire value and every associated gate tuple must be chosen exactly once. For an integer \(t\), replace each graph vertex by \(t\) independent twins and each edge by complete bipartite adjacency between its twin sets. At activity \(\lambda\), summing the choices of a nonempty twin subset replaces the activity of the old vertex by \(\Lambda=(1+\lambda)^t-1\). Divide the resulting partition function by \(\Lambda^c\). It differs from the number of size-\(c\) sets by at most \(2^v/\Lambda\), where \(v\) is the number of old vertices. Choose \(t=O(v+\log(1/\varepsilon))\) so this tail is at most \(\varepsilon/32\). The same thresholding and accuracy argument as above establishes AP-hardness.

### Finite models

The source gadgets and handle maps come from fixed finite CW templates. Products with fixed \(T\), simplicial mapping cylinders and a bounded-dimensional simplicial conversion give polynomial-size finite simplicial pairs of the stated dimensions. Their base maps are the specified projections and their marks are fixed maps on the shared subcomplex. The two-stage total space has a simply connected finite-type CW model. Take a fixed finite skeleton connected to it through degree \(N+2\) over \(B\). The comparison preserves relative lift classes through source dimension \(N\), by lifting the relative map and the relative homotopies of dimension at most \(N+1\). The markings used by the reductions lift once into the finite approximation. If needed, a fixed homotopy extension on that marked object gives strictly commuting finite models. Padding with a disjoint constant simplex preserves the count in a larger exact source dimension. Polynomial-time statements in every dimension for the all-Frobenius case refer to the two-stage fibration itself. Higher stages of a finite skeleton can affect its counts beyond the comparison range.

## Three approximation behaviours for one fixed map and source dimension

There is a fixed sectionless map of finite simply connected complexes with simply connected homotopy fibre for which source dimension eight supports three nested classes of always-positive counting instances. The first admits an FPRAS despite exact \(\#P\)-hardness. The second is AP-equivalent to \(\#\mathrm{BIS}\). The third is AP-equivalent to \(\#\mathrm{SAT}\). The classes are specified by the allowed attachments in an explicit source construction. The attachment list is part of the input.

Take \(B=S^3\times S^9\) and the finite replacement of the cup-polynomial fibration with obstruction \(c_9+a_3x^3\) over \(\mathbb F_2\). Its fibrewise homotopy-class count agrees in dimension eight with the count for the two-stage fibration. A section is impossible on the \(S^9\) slice. Use one vertex two-sphere for every bit, and one marked anchor two-sphere with degree-two value one. For each chosen affine constraint \(\ell(x)=0\), attach a private copy of \(S^1\times\mathbb CP^2\) along its projective line, mapping that line to the degree combination of vertex spheres and the anchor specified by \(\ell\). Multiply the source by \(S^3\) and use the first-factor projection to the base. The fixed marking is the product of the sphere with the anchor.

Every assignment of bits extends. The derivative on the private loop of a block is multiplication by the square of \(\ell(x)\), since the exponent three is odd in characteristic two. The block contributes a factor two if \(\ell(x)=0\) and a factor one otherwise. The relative cohomology calculation is the same projective-block calculation for the cup-polynomial cutoff. In particular the exact count is
\[
 Z=\sum_{x\in\{0,1\}^n}2^{\#\{\text{chosen affine constraints satisfied by }x\}}.
\]
Every attachment uses a fixed template of bounded size. Repetition uses distinct private blocks and adds their score terms.

### Pair equality with no unary preferences

Use only \(\ell=x_i+x_j\), rewarding equality of the two bits. The count is the zero-field ferromagnetic Ising partition function with edge matrix \(\left(\begin{smallmatrix}2&1\\1&2\end{smallmatrix}\right)\). Jerrum and Sinclair's theorem gives an FPRAS. The same matrix is a connected positive matrix of rank two, so Bulatov and Grohe's theorem gives exact \(\#P\)-hardness. This class has no unary blocks, and one can omit the unused anchor from the source. [Jerrum–Sinclair](https://epubs.siam.org/doi/10.1137/0222066) · [Bulatov–Grohe](https://www.sciencedirect.com/science/article/pii/S030439750500530X)

### Pair equality and arbitrary unary preferences

Now also allow \(\ell=x_i\) and \(\ell=x_i+1\). These weight an individual bit toward zero or toward one, respectively. The result is the ferromagnetic Ising partition function with varying local fields. Its approximation problem reduces to \(\#\mathrm{BIS}\) by Goldberg and Jerrum's theorem. Repeated blocks encode the integer powers of two in the fields and edge weights, with polynomial bit size. [Goldberg–Jerrum](https://doi.org/10.1017/S096354830600767X)

For the reverse reduction take a bipartite graph with \(n\) vertices and \(m\) edges. Let bit \(a=1\) mean a left vertex is chosen, and bit \(b=0\) mean a right vertex is chosen. For each edge between those vertices use the three preferences
\[
 a=b,\qquad a=0,\qquad b=1.
\]
Their total score is two on \((0,0),(0,1),(1,1)\) and zero on \((1,0)\). Hence the maximum total score is \(2m\), attained exactly on the independent-set assignments. Repeat each block \(t\) times and divide the resulting count by \(2^{2tm}\). The result is the independent-set count plus a nonnegative tail of size at most \(2^{n-2t}\). For any requested error \(\varepsilon\in(0,1]\), a choice \(t=O(n+\log(1/\varepsilon))\) makes the tail at most \(\varepsilon/32\). The independent-set count is at least one, so approximating the normalized count to relative error \(\varepsilon/8\) suffices. All oracle inputs have lifts. The two reductions prove AP-equivalence.

### Shifted pair and unary preferences

Finally allow \(\ell=x_i+x_j+1\), rewarding inequality as well. These two pair forms and the two unary forms suffice for a Boolean circuit reduction. For an AND gate \(z=xy\), the polynomial \(xy-2xz-2yz+3z\) is nonnegative on bits and vanishes precisely on valid gate tuples. For NOT use \((x+z-1)^2\), and for acceptance use \(1-z\). Multiply the sum of penalties by two. On bits,
\[
 2xy=\mathbf 1[x=y]-1+x+y.
\]
Consequently the negative of the doubled penalty is a constant plus integer combinations of unary and pair-equality indicators. Replace each negative indicator coefficient by a positive coefficient on the complementary preference and adjust the constant. This gives a nonnegative integer score of the permitted type with known upper bound \(M\). The assignments attaining \(M\) are exactly the accepting computations of the circuit, with one gate assignment per accepted input.

For \(n\) wires repeat each preference \(t\) times and normalize by \(2^{tM}\). The result is the Boolean satisfying-assignment count plus a tail at most \(2^{n-t}\), so \(t=O(n+\log(1/\varepsilon))\) makes the tail at most \(\varepsilon/32\). An approximation at accuracy \(\varepsilon/8\) followed by thresholding at \(1/2\) distinguishes zero from positive and yields the requested approximation when positive. Thus the lifting count is \(\#\mathrm{SAT}\)-hard under an approximation-preserving reduction whose oracle inputs always have lifts. The displayed finite weighted sum is also a \(\#P\) function, so it reduces parsimoniously to \(\#\mathrm{SAT}\). Shifted pair terms alone already encode cut scores. The full \(\#\mathrm{SAT}\)-equivalence here uses both the shifted pair and unary terms.

## Counting without a marking in the first hard dimension

Let \(p\) be prime, \(s\ge1\), \(h=1+p^s\), \(r\ge3\), and \(N=r+2h\). Take the two-stage fibration over \(B=S^r\times S^N\) defined by \(c+a x^h\), where \(c,a\) are the fundamental sphere classes and \(x\) is the universal class of degree two over \(\mathbb F_p\). We consider unmarked inputs in dimension \(D=N-1\). The same result holds for a fixed finite total-space comparison as in the cup-polynomial theorem.

**Theorem.** This unmarked lift count is equivalent, by one-query polynomial-time reductions with known positive rational scaling, to counting solutions of arbitrary homogeneous bilinear systems over \(\mathbb F_p\). For \(p=2\) it is \(\#\mathrm{BIS}\)-hard to approximate, including on positive instances. In contrast, the graph subclass given by the usual edge-difference blocks for the same fixed map has a fully polynomial randomized approximation scheme when \(p=2\).

### From unmarked counts to bilinear equations

All lower coordinates \(\alpha\in H^2(X;\mathbb F_p)\) lift in dimension \(D\). The upper translation is \(\beta\mapsto g^*a\smile \alpha^{p^s}\smile\beta\) on \(H^1(X;\mathbb F_p)\). The Frobenius power is linear over \(\mathbb F_p\), so this is a fixed bilinear map of the two input cohomology groups into \(H^D(X;\mathbb F_p)\). Its matrix of coefficients is polynomial-time computable using cochains. If \(b_j=\dim H^j(X;\mathbb F_p)\), the exact count is
\[
p^{b_D-b_1}\,
  \#\{(u,v): u\in H^2(X;\mathbb F_p),\ v\in H^1(X;\mathbb F_p),
               \ g^*a\smile u^{p^s}\smile v=0\}.
\]
Indeed, for each \(u\) the upper quotient size is \(p^{b_D}\) divided by the size of the image of its translation, which is also \(p^{b_D-b_1}\) times the kernel size. This proves one reduction.

### Realizing all homogeneous bilinear systems

Put \(d=2h-1\). Start from a wedge of one two-sphere for each first-group variable \(u_i\) and one circle for each second-group variable \(v_j\). For every nonzero term \(c_{qij}u_iv_j\) of every equation, use a copy of \(S^1\times\mathbb CP^{h-1}\). Its axes are \(S^1\times\{*\}\) and \(\{*\}\times\mathbb CP^1\), joined at their basepoint. Glue them to the circle for \(v_j\) by degree one and to the sphere for \(u_i\) by the fixed degree representing \(c_{qij}\). Use the mapping-cylinder gluing so that these maps need not be embeddings. Keep the entire block except its open degree-\(d\) cell. Call the resulting common lower complex \(Z_0\), and let \(Z_{\rm full}\) be the comparison space obtained by putting all those cells back.

Restriction to the wedge identifies \(H^1\) and \(H^2\) of \(Z_{\rm full}\) with the displayed coordinate spaces. The block cohomology restricts isomorphically onto its axes in these degrees, and the connected gluing produces no degree-one connecting class. The same groups occur on \(Z_0\), since \(d\ge5\). The cellular boundary of the top cell of each product block is zero. It remains zero on gluing along the axes.

For row \(q\), attach a new degree-\(d\) cell to \(Z_0\) along the sum of the attaching maps of the top cells belonging to that row. The attaching maps are based at the common wedge point, using the based product templates. A pinch of the boundary sphere takes this sum, and pinching the disk to the wedge of disks extends it to a map into \(Z_{\rm full}\) with each prescribed summand of relative degree one. This gives a comparison from the resulting complex \(Z\) to \(Z_{\rm full}\) which is the identity below the new cells. Each new cell still has zero cellular boundary, and the only degree-\(d\) cells of \(Z\) are the row cells. The comparison sends the fundamental cycle of the row cell in homology to the sum of its block cycles. Empty rows may be included as cells attached by a constant map.

On a full block the degree-two class restricts to \(c_{qij}u_i z\), with \(z\) the generator of the projective factor. Its \(p^s\)-th cup power times the degree-one class evaluates on the block top cell to
\[
(c_{qij}u_i)^{p^s}v_j=c_{qij}u_iv_j.
\]
Thus evaluation on the new row cycle gives exactly the input equation. Use \(X=S^r\times Z\), with base map through the first sphere. Its cohomology in degrees one and two gives the same variable groups, and its degree-\(D\) cohomology has one coordinate per row, tensored with the base sphere class. This follows from Künneth and the dimension bound on \(Z\). The first calculation now gives the desired positive scaling. All per-term blocks are fixed templates and the pinch maps are linear in the number of terms. Mapping-cylinder and cone subdivision within bounded dimension makes this a polynomial-size simplicial construction. Using a dummy row or padding with a disjoint constant simplex enforces exact dimension without modifying the claimed equivalence.

### The graph and matroid subclasses

For a matrix \(M\) with rows \(M_e\), use one private second-group variable per row and equations \((M_eu)v_e=0\). The number of pairs satisfying this system is
\[
 \sum_{u\in\mathbb F_p^n}p^{\#\{e:M_eu=0\}}
   =p^n\sum_{J\subseteq E}(p-1)^{|J|}p^{-\operatorname{rank}M_J}.
\]
Expand the product \(\prod_e(1+(p-1)[M_eu=0])\) to see the identity. The right side is a known multiple of the partition function of the represented vector matroid at \(q=p\) and positive interaction \(p-1\). When \(p=2\), binary matroids are allowed, and their partition function at any fixed positive interaction is \(\#\mathrm{BIS}\)-hard to approximate by Goldberg and Jerrum. When rows are differences of two vertex coordinates, the left side is the ferromagnetic Potts partition function of a graph. For \(p=2\) it is the ferromagnetic Ising partition function, which admits the Jerrum–Sinclair approximation scheme. Both transfers preserve relative error. [Goldberg and Jerrum, binary matroids](https://arxiv.org/abs/1006.5234) · [Jerrum and Sinclair, ferromagnetic Ising](https://doi.org/10.1137/0222066).

One obstruction to importing the marked proof is visible already in the bilinear model. Fix a first-group coordinate to \(c\). For every fixed right-hand vector, the equations for the remaining first-group coordinates are linear, with a right-hand side depending on \(c\). The number of solutions is zero or the homogeneous kernel size, and at \(c=0\) the latter always occurs. After summation, the count conditioned at a nonzero value is at most the count conditioned at zero. In particular positive marginalization of homogeneous bilinear systems does not favor a nonzero anchoring value. The equivalence above leaves the approximation classification of the whole unmarked bilinear family as a separate question.
-/

def bitDiff (x y : Bool) : ℕ := if x = y then 0 else 1

def andReward (x y z : Bool) : ℕ :=
  x.toNat + y.toNat + 2 * (!z).toNat + bitDiff x y +
    2 * (1 - bitDiff x z) + 2 * (1 - bitDiff y z)

theorem andReward_max (x y z : Bool) :
    andReward x y z ≤ 6 ∧ (andReward x y z = 6 ↔ z = (x && y)) := by
  cases x <;> cases y <;> cases z <;> decide
