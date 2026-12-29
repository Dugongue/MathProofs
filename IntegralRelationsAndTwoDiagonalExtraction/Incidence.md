# Arbitrary schemes on the same examples

The [large cost lists](Lists.md) can simultaneously have any prescribed projective scheme over $\mathbb Q$ as their projective incidence of first-leg contractions of slice rank at most two. Here we stack the list on the first leg and remove padding on that leg. A contraction of the resulting tensor is a three-tensor. For the incidence take the disjoint union over allocations of two dimensions among its three factors. Choose subspaces of the allocated dimensions and require the contraction to vanish in the product of the three quotients. This remembers the scheme structure of the subspace choices. We prove that this incidence is isomorphic to the given scheme, including nilpotents.

## 1. A hereditary condition on the variable slices

Keep the notation $D,H,B,N,W$ of the preceding proof. Write $t=HD$ and $s=\lceil3\sqrt D\rceil$. We may require that **no nonzero linear combination of the $t$ variable slices of the stack vanishes after three arbitrary quotient maps of rank $s$**, over $\mathbb C$. We justify the additional avoidance using degree and dimension, independently of the restrictions on border maps.

Work in the entries of $W$, which are an invertible affine change of the grid coordinates. Cover the bad incidence by normalizing one of the $t$ coefficients to one and normalizing each quotient matrix to the identity on some $s$ columns. There are at most $t\binom{D}{s}^3$ charts. Beyond the stack coordinates each chart has
$$
               p=t-1+3s(D-s)
$$
parameters and $s^3$ equations of degree at most five. Each equation solves for a different entry of the selected slice on the three pivot sets with coefficient one, involving no other such pivot entry. Thus the incidence is a graph of dimension $N+p-s^3$. Its degree is at most $5^{s^3}$ by successive hypersurface intersections and Bézout, since each prefix is again a graph of the expected codimension. Taking the closure of its linear projection to stack coordinates cannot increase degree. Indeed cut the image by generic affine hyperplanes down to finitely many points in the actual image with generic fiber dimension, then intersect the fibers by that many additional generic hyperplanes to obtain at least one point over each. The affine chain change preserves the bound.

An affine variety of degree $e$ and dimension $r$ contains at most $eB^r$ points of the coordinate grid with $B$ values per coordinate. On an irreducible positive-dimensional component cut by each value of a nonconstant coordinate. The sections have dimension at most $r-1$ and sum of component degrees at most $e$ per value, giving induction. Sum over components, using the sum of degrees if dimensions vary. Thus the fraction lost is at most
$$
              t\binom{D}{s}^{3} 5^{s^3} B^{p-s^3}=o(1),
$$
as $p<s^3/2$ eventually. We can impose this condition at the same time as both border exclusions.

## 2. Appending the scheme

Use [the rank-two incidence construction](../TwoDiagonalRestrictionsAndNetworkSupplies/Incidence.md) for the given scheme, once at a fixed sufficiently large dimension $d_0$. Clear denominators and call the resulting tensor $R$. Its nonzero contraction directions of slice rank at most two have second-leg support of dimension exactly two. Only the allocation $(2,0,0)$ occurs, and its subspace is uniquely determined scheme-theoretically. Embed its last three legs in fixed $d_0$-dimensional coordinate blocks and append its first-leg slices to the stack. It adds one padded ternary list member from the same common-label supply for large $D$. When counting full direct-sum copies use $H+1$ in place of $H$ in the two applications at the end of the preceding proof, which leaves their estimates unchanged.

At a geometric point of the incidence, project the last two factors off the fixed marker blocks as well as the allocated subspaces, killing the extra contribution. Each of the three remaining dimensions is at least $s$ for large $D$. By the avoidance property the old coefficients are zero. Hence only allocation $(2,0,0)$ is possible, as padding cannot reduce slice rank by the coordinate retraction. No other allocation has a geometric point and so the other incidence schemes are empty.

For this allocation let $P$ be the universal two-plane on the second leg. After projecting off the last two marker blocks, the map from the old coefficient bundle to the tensor product of the second-leg quotient by $P$ and the remaining two spaces is fiberwise injective. It is locally split injective by maximal minors. Therefore the old coefficient section vanishes over arbitrary test rings. On the marker chart two independent second-leg columns then generate $P$ by an invertible minor, forcing it into the marker block. We recover exactly the original incidence scheme. The error witnesses persist by ignoring the added summand and the lower bounds on detector lengths persist by inclusion of the old slice span. Finiteness still follows from the border exclusion.

Thus even prescribing this scheme leaves room for two very different facts about the same comparison. The displayed lists are expensive to postprocess and the original supply gives the target in a single fresh image.
