# Source history, counterexamples and citation impact

## What the manuscripts actually assert

The issue concerns **abstract isomorphism of two generated solvable groups**. Let $D^0G=G$ and $D^{i+1}G=[D^iG,D^iG]$. The step under review amounts to
$$
 \left(\forall i,\ D^iG/D^{i+1}G\simeq D^iH/D^{i+1}H\right)
                 \Longrightarrow G\simeq H .
$$
The reverse implication holds because the series is characteristic. The displayed implication fails. The sources below distinguish the text inspected from bibliographic records.

| Source | Evidence |
| --- | --- |
| Arvind and Vinodchandran, [1997 article](https://doi.org/10.1016/S0304-3975(96)00100-4) and [author manuscript](https://cse.unl.edu/~vinod/papers/solv.ps) | The article abstract includes a randomized bound with an SPP oracle. The manuscript proof of Corollary 5.4, p. 18, uses the displayed criterion. |
| Vinodchandran, [1997 conference paper](https://doi.org/10.1007/BFb0058033) | An intermediate publication on improved lowness bounds. The citation trail was checked. No claim is made here about its exact proof text. |
| Vinodchandran, [doctoral dissertation](https://cse.unl.edu/~vinod/thesis/thesis.ps) | The author-hosted text states the criterion on printed p. 21 and uses it on printed p. 60. These are pages 27 and 66 in the PostScript sequence. |
| Vinodchandran, [SIAM Journal on Computing 33 (2004), 852–869](https://doi.org/10.1137/S0097539703420651), [author manuscript](https://cse.unl.edu/~vinod/papers/SIAMFinal.ps) | The criterion occurs on manuscript p. 5 and in the proof of Theorem 4.8 on p. 16. The algorithm compares orders in independent generating lists of the abelian factors. It supplies no additional test for compatibility of the extensions. |

The [author's publication index](https://cse.unl.edu/~vinod/papers/index.html) associates the manuscript with the SIAM article. Page and theorem references above are to the versions actually read. The publisher PDFs of the two journal papers were unavailable for a line-by-line comparison. An assessment of the precise journal text should retain that qualification.

## Three tests that fail the criterion

**Within the original model.** Use the group family
$$
 B_m=D_8\times Q_8\times C_2^m
$$
with ordinary unique coordinates. The ambient order is $64\cdot2^m$ and the operations have polynomial cost. Supply generating lists of the two embedded order-eight factors. The derived subgroup of each is its order-two center and the quotient is $C_2^2$. Both conjugation actions on that center are trivial. Yet the dihedral group has four reflections and one central involution, while the quaternion group has only its central involution. This is an infinite family of valid inputs even with the same ambient group and a known ambient order. Comparing the correct lists of factor types would give a false positive even with perfect subroutines.

**Odd order and equal element-order statistics.** Fix an odd prime $p$ and set $V=\mathbb F_p^4$. Take alternating forms $\omega$ of ranks two and four, obtained respectively from one and two standard alternating planes and a zero summand as needed. Define multiplication on $V\times\mathbb F_p$ by
$$
 (v,z)(w,t)=(v+w,z+t+\tfrac12\omega(v,w)).
$$
Bilinearity gives associativity and the commutator has last coordinate $\omega(v,w)$. Both derived subgroups are the last coordinate, both abelianizations are $V$, and both actions are trivial. Every nonidentity element has order $p$ since the power rule is repeated addition. The center is $\operatorname{rad}(\omega)\times\mathbb F_p$, of order $p^3$ in one group and $p$ in the other. Thus even augmenting the test by all element-order counts and the induced actions would fail.

**Split extensions.** Let $V=\mathbb F_{11}^2$ and take an element $\lambda$ of order five in $\mathbb F_{11}^\times$. Form $V\rtimes C_5$ with generator acting respectively by $\lambda I$ and $\operatorname{diag}(\lambda,\lambda^2)$. In each case the difference from the identity is invertible, so the commutator group is $V$. An isomorphism would identify the actions up to conjugation and an automorphism of the cyclic quotient. No nonidentity power of the second action is scalar. Thus even when splitting is guaranteed the action must be checked.

## The missing condition and its replacement

For an abelian kernel $A$, quotient $Q$ and fixed section, write the extension law using action $\rho$ and factor set $c$. A comparison inducing maps $\beta$ on the kernel and $\alpha$ on the quotient must have the form $(a,x)\mapsto(\beta a+t(x),\alpha x)$. Substitution requires both
$$
 \beta\rho(x)=\rho'(\alpha x)\beta
$$
and
$$
 \beta c(x,y)-c'(\alpha x,\alpha y)
     =t(x)+\rho'(\alpha x)t(y)-t(xy).
$$
Conversely these equations give an isomorphism for isomorphic endpoints. This is the standard extension criterion. Compare [Grochow and Qiao, Main Lemma 3.7](https://arxiv.org/pdf/1309.1776). In a black-box presentation $Q$ may have exponentially many elements. Replacing a false equivalence by these two equations alone would not establish the complexity bound.

The [layer proof](layers.md) evaluates relations on lifted generators and keeps the whole group of earlier compatible changes. For the order-eight example the square data already obstruct the lift. For the odd-order examples it is the commutator or the conjugation relation that obstructs it. The [large-prime proof](large.md) imposes the bracket, quotient arrows and prescribed actions in a common comparison. Neither endpoint procedure uses the disputed classification.

There is a second issue in Definition 2.7 and Lemma 2.9 of the author-hosted SIAM text. Ordinary element orders cannot always serve as digit ranges for the proposed unique words. The quaternion example and its relative-order repair are in [Section 1](layers.md). The two issues are logically separate. Repairing the digit ranges alone leaves the isomorphism inference invalid. A later citation to a membership bound should therefore be assessed separately from any reliance on isomorphism.

## Citation audit

The search distinguished four questions. Is the paper cited? Is the isomorphism statement cited? Does a proof use it? Does a later source supply the missing implication or an independent proof of the same computational bound?

For the 2004 paper the [OpenAlex work record](https://openalex.org/W2114529219) returned five citing works, the [Semantic Scholar citation list](https://api.semanticscholar.org/graph/v1/paper/DOI:10.1137/S0097539703420651/citations?fields=title,contexts,intents&limit=50) seven, and the [Crossref record](https://api.crossref.org/works/10.1137/S0097539703420651) a referenced-by count of four at the time of review. Counts are dynamic, reflect different coverage and may combine versions. They must not be added. None is a count of uses of Theorem 4.8. The union of named records in the first two lists was screened as follows, merging versions by title.

| Citing work | Citation or dependency assessment |
| --- | --- |
| Arvind and Kurur, [Graph Isomorphism is in SPP](https://doi.org/10.1016/j.ic.2006.02.002), §7 | The black-box citation occurs in the concluding discussion of earlier lowness bounds. The proof of graph isomorphism uses permutation groups and a subgroup recovery procedure. The disputed solvable-isomorphism inference is not a step in that proof. |
| Morimae, Nishimura and Le Gall, [Modified Group Non-Membership](https://arxiv.org/pdf/1602.06073#page=2), introduction | Cites solvable group **nonmembership** in SPP. This is a different result. The preferred-series argument also supplies an independent signed membership bit. |
| Hemaspaandra, Hemaspaandra, Spakowski and Watanabe, [The Robustness of LWPP and WPP](https://par.nsf.gov/servlets/purl/10247750) | The journal text gives black-box group problems as natural examples in LWPP. The relevant citation concerns LWPP, not the abstract-isomorphism argument. The shorter [conference version](https://doi.org/10.4230/LIPIcs.MFCS.2018.51) should not be used as a substitute for checking that citation. |
| Vinodchandran, [Learning DNFs and Circuits Using Teaching Assistants](https://cse.unl.edu/~vinod/papers/mDNF.ps), manuscript pp. 2–3 | Motivation for SPP via algebraic examples. No application of the derived-factor test was identified. |
| Spakowski, [Completeness for Parallel Access to NP and Counting Class Separations](https://docserv.uni-duesseldorf.de/servlets/DerivateServlet/Derivate-3172/1172.pdf#page=87), introduction and §7.1 | General background on group problems in SPP and LWPP. No use of the isomorphism criterion was identified. |
| Spakowski and Tripathi, [LWPP and WPP are not uniformly gap-definable](https://doi.org/10.1016/j.jcss.2006.01.002) | The reference to the 2004 paper is confirmed by the [bibliographic record](https://api.crossref.org/works/10.1016/j.jcss.2006.01.002). The journal citation context was not verified. The related dissertation is separate evidence. |
| Brewbaker, [The exact query complexity of hidden subgroup detection for the symmetric group](https://www.semanticscholar.org/paper/3f93be36dc87bbb7b93e95bde56e8e629e197848) | Index record only. The underlying citation context was unavailable. No inference about dependency is made from its title. |

### How far the negative search goes

We checked title variants, the authors' listings, journal metadata and searches combining solvable group isomorphism, black-box groups, SPP, lowness, canonical generators, derived factors, erratum, correction and proof gap. We also checked citing records of the [earlier joint paper](https://openalex.org/W2083075972) and the [conference paper](https://openalex.org/W2157446547), arXiv full-text search, indexed ECCC and Hexagon material, and related group-extension and counting literature. The three Crossref records returned no linked update or correction at inspection. That metadata check alone cannot rule out an erratum.

The test for an independent repair was an integer gap of zero or one for **abstract** isomorphism of solvable groups given by generators in polynomial encoding length. A structural classification involving extension data, a permutation-group result in the explicit permutation degree, a procedure polynomial in the order of a group, and tests fixing the quotient and kernel maps in advance do not by themselves supply that result. For example, [extension equivalence](https://arxiv.org/pdf/1305.1327#page=1) imposes different constraints on the endpoints.

No separate repair meeting that test was located. Nor was a later proof found to require the failed implication. Five accessible citation contexts and two unresolved ones are small samples. The evidence supports describing an independent proof of an earlier statement and identifying the specific errors in the texts inspected. It does not support claims of unique priority, a false SPP inclusion or widespread invalidation of later results.
