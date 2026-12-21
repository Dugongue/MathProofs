# A single smooth cubic presents every projective scheme by descent

Let $k$ be infinite and finitely generated over its prime field. An incidence scheme will mean the solution scheme of a conjunction on largest planes of a fixed smooth cubic, with three fixed largest planes allowed as constants. The sole relation is that two planes meet beyond the intersection common to all largest geometric planes. Use vector dimensions and impose this relation by minors.

**Theorem.** One can choose the cubic and the three constants over $k$ so that every projective $k$-scheme $X$ admits a presentation
$$
                  R \rightrightarrows W \xrightarrow{\pi} X
$$
with the following properties.

* $R,W$ are incidence schemes, and both arrows from $R$ are projections to specified lists of plane variables.
* Both $\pi$ and $R\to W\times_X W$ admit sections locally on their targets for the Zariski topology.
* This diagram is a coequalizer in schemes after any base change on $X$. For every local $k$-algebra $A$, the analogous diagram on $A$-points is a coequalizer of sets. In fact the image of $R(A)$ in $W(A)^2$ is exactly the equivalence relation of having the same image in $X(A)$.
* $X$ has a Zariski open cover whose members are isomorphic to open subschemes of $W$.

In particular the same cubic presents points, infinitesimal neighborhoods and the identifications needed to glue them. The quotient is essential in general. A projective space of dimension larger than the dimension of the fixed plane scheme cannot itself be an incidence scheme. Indeed each morphism from that projective space to the plane scheme must be constant. The pullback of a very ample bundle is either trivial, giving a constant map by the global sections, or ample, giving a map with finite fibers and contradicting dimension.

## 1. Decoding ratios over arbitrary rings

Use the fixed projective types and relations of [the projective point construction](OneCubicProjectiveLogic.md), adding finitely many templates specified below. We recall the relevant details to distinguish scheme identities from pointwise comparisons.

For $s$ positions use a projective pair for each pair of positions, and a projective triple for each triple, with pair consistency by cross multiplication. There is also a projective tuple on the support of each sparse equation, of size at most four, subject to the equation and pair consistency. We allow coefficients to depend on bounded projective parameters, provided the equation is multihomogeneous in the parameters and homogeneous of positive degree in its support positions.

There is a canonical morphism from this scheme to $\mathbb P^{s-1}$ satisfying all the sparse equations. Work first on the open where a particular $i$ has invertible entry in all pairs containing it. These opens cover. Indeed at each residue field the relation of having nonzero entry in a pair is a total preorder by triple consistency. If $i$ dominates $j$ and $j$ dominates $l$ but $i$ fails to dominate $l$, all three entries in their triple would vanish successively. Thus a maximal index exists.

Normalize $z_i=1$ and read $z_j$ from its pair with $i$. Each triple containing $i$ has invertible $i$ entry, as seen at every residue field. Its equations force it to be the corresponding projective triple of the $z$'s. Thus every pair is cross-consistent with $z$, including pairs of positions whose two decoded entries may both be nonunits. The charts agree since any other permissible pivot is a unit in this chart and all its ratios are prescribed.

Locally take a unit entry $t_j$ of any sparse support tuple $t$. Its consistency with the pair on $j,l$ forces the $j$ entry of that pair to be invertible. Therefore
$$
                       z_l=z_j t_l/t_j
$$
for every position $l$ of the support. This identity holds even for nilpotent $z_j$. Each sparse equation on $z$ follows by homogeneity from the one on $t$. Conversely on the open where all $z$ positions are units, the pairs, triples and support tuples are uniquely reconstructed, also on schemes. This proves the claim, including the cases of one or two positions.

## 2. Getting local isomorphisms

Take the quadratic presentation, candidate coordinate changes, symmetric matrix and shifted partial sums of [the projective point construction, Section 3](OneCubicProjectiveLogic.md). Each candidate sparse scheme before encoding by ratios is isomorphic to $X$. Indeed elimination of the shifted sums is exact. The matrix coordinates cannot all vanish because their vanishing would force all shifted sums to vanish. A nonzero symmetric matrix subject to all two-by-two minors has a diagonal unit on a projective chart around any point, by the relation $y_{ij}^2=y_{ii}y_{jj}$. Normalizing that diagonal entry to one, the minors give $y_{jl}=y_{ji}y_{il}$. This identifies the matrix scheme with the second Veronese image, including its nilpotent structure. The linear equations in the matrix entries impose exactly the initial quadrics.

The candidate changes use disjoint sets of evaluation points for the polynomial whose coefficients are the original homogeneous coordinates. The root bound guarantees at each residue field a candidate with all transformed coordinates nonzero. The shifted sums use a common initial value $h y_*$ for a specified matrix coordinate $y_*$. Once all matrix entries are nonzero, each partial sum excludes at most one choice of $h$. Thus finitely many candidates give opens of everywhere invertible coordinates covering $X$.

Require exactly one active candidate by the Boolean type and deterministic binary gates. For each inactive candidate force all its private variables to chosen rational defaults, using a fixed relation per type conditional on the selector. Scalar expressions may instead be imposed unconditionally, since known finite inputs give unique outputs on schemes. In particular inversion is used only on specified nonzero scalars. These requirements make the conjunction scheme a disjoint union of the active candidate schemes. One can use binary AND, OR and NOT with pairwise exclusions and a single OR output required true. The Boolean types are reduced disjoint unions of rational points, so this selection introduces no infinitesimal choices.

By Section 1 the resulting scheme $W$ maps to $X$ and is an isomorphism on the indicated open of each candidate onto the corresponding open of $X$. This proves the local assertion. An empty target can use an impossible Boolean condition.

## 3. A relative version with actual projections

Let $T$ already be a conjunction in this fixed language. For any projective $k$-scheme $Z$ with morphism $g:Z\to T$, there is an enlarged conjunction $D$ containing all the variables and tests of $T$, with a map $p:D\to Z$ admitting local sections such that $gp$ is the coordinate projection.

To see this, write the variables of $T$ as projective factors, with at most four homogeneous coordinates per factor. Use the given embeddings of the singleton and Boolean types too. Embed $Z$ by the graph of $g$ together with a projective embedding of $Z$, then use the Segre embedding of all factors. On this graph each target variable $t$ can be read off from a list of linear slices $L=(L_j)$ of the Segre coordinates. Hold all tensor positions but that of $t$ fixed. Every slice is proportional to $t$, and at each point some slice has a unit entry locally. Consequently the cross equations
$$
                         t_i L_j=t_j L_i
$$
for all slices and all pairs cut out the graph of this target variable exactly over $Z$. This follows by normalizing the unit entry of a slice.

The same description by a list of linear slices persists under a Veronese embedding of degree $a$. Multiply each old slice by every monomial of degree $a-1$ in the old coordinates. At any point one of the multipliers is nonzero. Invertible linear changes merely re-express the linear forms. We may therefore pass first to a quadratic presentation by a high Veronese, then make the candidate coordinate changes, then take the symmetric matrix as in Section 2. The slices are now lists of linear forms in the matrix coordinates.

For each linear form $L_j$ add shifted partial sums as in Section 2, this time leaving the last value free of any return condition. The difference of last and initial values equals $L_j$. Thus each cross equation uses at most four support positions and one bounded external projective parameter $t$. These are finitely many additional templates, including coinciding positions. They are homogeneous of positive degree in the support positions. The shifted sums still have the same finite avoidance property even when the linear form is zero.

Use Section 1 with these extra equations, and Section 2 with the original tests of $T$ imposed throughout. Every decoded solution then lies on $Z$ and has the specified target variables by the slice argument. On each open with all private homogeneous positions invertible, the inverse reconstruction gives a local isomorphism onto an open of $Z$. The target variables need no nonvanishing assumption. This gives the relative assertion. The language remains fixed since only the bounded projective types occur as variables of a conjunction, however many times the construction is applied.

## 4. Descent

Apply the relative assertion to $T=W\times W$, written using disjoint variables, and $Z=W\times_X W$ with its natural closed immersion. The resulting $D$ is $R$. Translate the finite language once using [Intrinsic incidence](IntrinsicIncidence.md) and [Three constants](ThreeConstants.md). Keep both original blocks of variables and their auxiliary variables in the enlarged conjunction. All auxiliary planes for each earlier test are uniquely determined on schemes, so forgetting the added blocks realizes the required arrows exactly.

Local sections persist after every base change. Suppose $h:W\to B$ has equal composites from $R$. Then its two composites from $W\times_X W$ agree by the local sections of the comparison map. Composing $h$ with sections over opens of $X$ gives maps agreeing on overlaps by the same equality. They glue uniquely to a map $X\to B$ factoring $h$, as is seen by comparing any point of $W$ with the local section over its image, functorially on schemes. This argument applies unchanged after base change.

Finally a map from the spectrum of a local ring factors through any open containing the image of the closed point. It therefore lifts along any map with local sections. Applying this twice gives the asserted equivalence relation and coequalizer on local points. $\square$
