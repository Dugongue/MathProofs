# Inseparable projections and the complete cone of one-block discrepancy increments

Fix a nonempty finite label set $N$ and one more label $i$. Partition affine coordinates into these blocks of arbitrary positive sizes over an algebraically closed field of **any fixed positive characteristic** $p$. For a normalized divisorial valuation centered at the origin let $A(S)$ be the log discrepancy of its restriction to the coordinates in $S$, with the induced scaling and $A(\varnothing)=0$. Put
$$
 D_i(S)=A(S\cup\{i\})-A(S),\qquad S\subseteq N.
$$

**Theorem.** The closed conical hull of these increment vectors, over all block sizes, is exactly
$$
 \boxed{\{D:D(\varnothing)\ge0,\quad D(S)\ge D(\varnothing)\ \text{for every }S\ne\varnothing\}.}
$$
In particular after subtracting the singleton contribution the cone is the entire nonnegative orthant on nonempty subsets. This classifies all homogeneous linear inequalities involving the increments of one distinguished block. By contrast, in characteristic zero the increments are nondecreasing by the [linear rank theorem](../DiscrepancyRankCone/README.md).

## Already three coordinates suffice for failure of monotonicity

Take independent coordinates $x,y,z$ and assign monomial weights $1,Pr,r$ in the polynomial coordinate system
$$
 x,\qquad y-x^P,\qquad z-x,
$$
where $P>1$ is a power of $p$ and $r>1$ is integral. Then
$$
 A(x,y,z)=1+Pr+r,\quad A(y)=P,\quad
 A(x,y)=A(y,z)=1+Pr .
$$
Indeed $z$ and $y-z^P$ have algebraically independent initial forms in the weighted ring, of weights $1,Pr$, by Frobenius. The discrepancy excess
$$
 A(x,y,z)+A(y)-A(x,y)-A(y,z)=-(P-1)(r-1)
$$
is arbitrarily negative. The increment of $x$ over $y,z$ divided by its increment over $y$ can tend to zero.

## Necessity

Apply the [divisorial Brascamp–Lieb inequality](../DivisorialBrascampLieb/README.md) on the projection to $S\cup\{i\}$, using its two disjoint coordinate projections and unit weights. Their cotangent spaces are complementary, so the sum of their intersection dimensions with any subspace is at most its dimension. The restricted valuation is divisorial up to scaling by [divisorial projection](../ProjectionAllCharacteristics/README.md). Thus $A(S\cup\{i\})\ge A(S)+A(\{i\})$, as claimed.

## Realizing Boolean profiles by a single high-order coordinate

We prove a stronger construction for the full profile. Choose any anchor label $h$ and any nonempty upward-closed family $\mathcal F$ of subsets of the other labels, with the empty set excluded. Then the function
$$
 B(S)=\mathbf 1_{\{h\in S,\ S\setminus\{h\}\in\mathcal F\}}
$$
is a limit of positive rescalings of full discrepancy profiles.

Here is an explicit linear construction. In an auxiliary vector space of linear forms distinguish a form $t$. For every minimal member $C$ of $\mathcal F$, order its labels. Give its first $|C|-1$ labels fresh independent forms, and the last label the form $t$ minus their sum. Each label keeps all forms assigned to it. Use disjoint fresh forms between different members and add independent dummy forms to any empty labels. The span of the forms held by a set $T$ contains $t$ exactly when $T\in\mathcal F$. Indeed a complete member recovers $t$ by addition. In an incomplete member either the last form is absent or the coefficient of that form must vanish to cancel a missing fresh form. These constraints hold independently for all members.

Use one affine coordinate per assigned form outside the anchor. The vector space of these coordinate linear forms maps onto the auxiliary span by the assignments. Choose a linear splitting and denote by $\tilde t$ the lifted $t$. Choose a basis of the split image and one of the kernel. Add just one coordinate $y$ at label $h$.

Give the split basis weight one, the kernel basis weight $r$, and the new coordinate $y-\tilde t^P$ weight $Pr$. This is a polynomial coordinate system, so monomial order in these weights defines a normalized divisor centered at the origin.

For a set $T$ of nonanchor labels write $d_T$ for its coordinate count and $l_T$ for its assigned linear rank. A basis adapted to the kernel of the assignment on these coordinates has $l_T$ independent initial forms of weight one and $d_T-l_T$ independent ones of weight $r$ in the kernel variables. Hence
$$
 A(T)=l_T+r(d_T-l_T).
$$
Here and below independent initial forms mean algebraically independent. They ensure that the restricted valuation is monomial, with log discrepancy the sum of the weights by the weighted blowup formula, also when the weights require a common scaling.

If $T\notin\mathcal F$, adding $y$ contributes the initial form $\tilde t^P$ independent of all these forms, so the discrepancy increment is $P$. If $T\in\mathcal F$, some linear combination $u$ of its coordinates equals $\tilde t$ plus a kernel form. Then $y-u^P$ has weight $Pr$ and its initial form involves the independent new weighted coordinate linearly, by Frobenius. We obtain exactly
$$
 A(T\cup\{h\})=A(T)+P+(Pr-P)\mathbf 1_{\{T\in\mathcal F\}} .
$$
Dividing by $Pr$ and letting both $P$ and $r$ go to infinity proves the claimed Boolean limit.

## Isolating each increment

The constant vector is a profile of increments by ordinary order with one coordinate in every block. For a nonempty $T\subseteq N$ choose $h\in T$. On all labels except $h$ let membership in $\mathcal F$ mean that either
* some label in $N\setminus T$ is present, or
* every label in $(T\setminus\{h\})\cup\{i\}$ is present.

This is an allowed family. For its Boolean limit, adding $i$ to a subset $S\subseteq N$ increases the value exactly when $S=T$. The cone therefore contains every coordinate ray off the empty set. These rays together with the constant vector generate the entire stated region. $\square$
