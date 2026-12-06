# Minimum motivic boundary degree as integral transport

Let \(X\) be smooth projective over a characteristic-zero field \(K\), with a specified projective embedding. For two points define \(D_X(p,q)\) to be the least total degree of a chain of projective-line maps over \(K\), or infinity. For a balanced finite signed sum of rational points \(c=\sum_{i=1}^m[p_i]-\sum_{i=1}^m[q_i]\), let \(b_X(c)\) be the least cost of a transfer-free boundary expression
\[
 c=\sum_j n_j([f_j(1)]-[f_j(0)]),\qquad
 \text{cost}=\sum_j |n_j|\deg(f_j).
\]
Here \(f_j\colon\mathbb A^1\to X\), and degree is that of the unique extension across infinity by properness. An empty domain of expressions has cost infinity. Signs and repetitions are allowed. The boundary cost is exactly
\[
 b_X(c)=\min_{\sigma\in S_m}\sum_{i=1}^m D_X(p_i,q_{\sigma(i)}).
\]

Every expression is a finite directed integral flow after reversing the negatively weighted edges and retaining multiplicities. Its divergence is the prescribed signed point multiset. Remove directed cycles, including constant edges if useful. Decompose the remaining flow by following unit paths from a source to a sink, leaving the prescribed balances after each subtraction. A source is a positively supplied copy and a sink a negatively supplied copy, with both conventions obtained by orienting the individual maps as needed. Points appearing on both sides can first be matched at zero cost. The endpoint pairs of the paths form a matching, and each path has cost at least the pairwise distance. Conversely choose any finite matching and realizing chains. Each link with distinct evaluations can be parametrized to place them at \(0,1\); discard links with identical evaluations. Adding the resulting boundaries telescopes to \(c\) with the matching cost. This proves both directions, including the infinite value.

By the proper-variety theorem for zeroth transfer-free \(\mathbb A^1\)-homology, the field-value group is free abelian on \(X(K)/R\). Thus \(c=0\) in this group exactly when \(b_X(c)\) is finite. At the unstable level the identification of point maps with \(R\)-classes for smooth projective schemes in characteristic zero is already established. Over fields, evaluating the naive chain-component sheaf and its next stages gives the same set for these proper targets. The cost result quantifies witnesses within a component and does not depend on growth in the number of sheaf iterations. [Shimizu](https://arxiv.org/abs/2002.05918) · [Cisinski and Kahn](https://arxiv.org/abs/2311.00092) · [Balwe, Hogadi and Sawant](https://arxiv.org/abs/1312.6388)

Over an algebraically closed characteristic-zero field the bounded-cost test on rational input coefficients is decidable uniformly. For a bound \(B\), enumerate matchings and all positive integer link degrees with sum at most \(B\). Describe each degree-\(d\) projective-line map by homogeneous binary forms of degree \(d\), require its target equations and the absence of a common zero, and impose the endpoint and junction equations at \(0,1\). This is a finite search using quantifier elimination in algebraically closed fields. On the rational marks of the conic Manin target the distance is given over all field extensions by the explicit conic word metric. Here the bounded test also works directly via finite word enumeration, and finite optimal witnesses may be taken rational.

## The heat-kernel permanent

On the free rational orbit of the conic target use the graph with one edge per generator move, and let \(L\) be its Laplacian. In spatial normalization each generator step costs two. Write \(k_t(x,y)=(e^{-tL})_{x,y}\). Form the permanent
\[
 F_c(t)=\operatorname{per}\bigl(k_t(p_i,q_j)\bigr)_{i,j=1}^m
\]
with separately labeled copies, even for repeated points. For a connected pair write \(\ell_{ij}\) for its shortest word length and \(a_{ij}\) for the number of shortest generator walks. The exponential series for each entry has leading term \(a_{ij}t^{\ell_{ij}}/\ell_{ij}!\). A disconnected pair contributes the identically zero entry. Therefore for all \(t>0\) the permanent is positive precisely when the motivic sum is zero, and
\[
 \operatorname{ord}_{t=0}F_c(t)=b_Y(c)/2.
\]
Use infinite order for the identically zero function. More precisely, the first nonzero coefficient is
\[
 \sum_{\substack{\sigma\in S_m\\\sum_i\ell_{i,\sigma(i)}=b_Y(c)/2}}
 \prod_i\frac{a_{i,\sigma(i)}}{\ell_{i,\sigma(i)}!}.
\]
All displayed terms are positive, so there is no cancellation at the optimal order. This connects exact motivic boundary degree and weighted counts of optimal witnesses to a single gapped graph operator. The kernel entries are computable at every positive rational \(t\), as is the permanent. Its positivity is c.e.-complete already for one positive and one negative mark. [Heat-kernel proof](BorelAndHeat.md)

## A minimum-degree height envelope of exact degree \(0'\)

On the conic target there is one fixed marked rational \(R\)-class for which the maximum minimum boundary degree of \([p]-[p_*]\), over rational \(p\) of height at most \(H\) in that class, eventually exceeds every total computable function of \(H\). Use algebraic-closure minima and give the maximum of an empty set value zero. This height envelope has exact Turing degree \(0'\).

To fix an injective effective marking, first reduce one universal column-indexed c.e. equivalence relation to word equality through the Manin reduction. Make its list of words injective by multiplying each word by a power of one nontrivial kernel word, selecting the first reduced word not yet used. Multiplication leaves its quotient class unchanged and the infinite-order kernel word gives infinitely many distinct choices. The corresponding rational marks have computable coordinates and no repetitions. Now use the self-indexed star construction of [the Manin paper, Appendix I](https://hexagonmath.org/pdf/2612.00539v1#page=142). In the diagonalization for each partial computable \(g_i\), select increasing leaf heights \(h_{i,n}\) including the center height in the maximum. Once the computations of \(g_i\) on \([h_{i,n},h_{i,n+1})\) have all finished, use the bounded **geometric degree** test at their maximum, and activate the leaf exactly on a negative answer. A positive test would leave an inactive leaf geometrically joined to the center, contrary to the field-independent marked relation. Thus every completed test activates its leaf with cost above the tested bound. For total \(g_i\), the successful intervals cover a tail of all heights. Reserve a disjoint set of leaves and activate these precisely for a standard halting set. A query to the height envelope followed by a bounded geometric degree test decides the corresponding halting predicate. Conversely enumerate the finite height ball of rational points, use \(0'\) to identify points in the rational class of the center, and search the geometric degree minima for those points. This proves both the degree and the domination assertion.
