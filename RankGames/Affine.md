# Recovering affine geometry with no choice of origin

Use the poles of [Support](Support.md). On either sign we can already recognize the closed distance-two relation, distance four, and the midpoint of a distance-four pair. We now give first-order definitions of all affine lines, unrestricted midpoints, equality of lengths, and the pairing of opposite signs at the same physical point. No metric symbol is added. This works for the full, supported and class graphs.

## A local perpendicular test

Distance exactly two holds for an endpoint and the midpoint of a distance-four segment, and every length-two segment occurs this way. For ordered length-two segments $(x,u)$ and $(y,v)$ allow a step when the diagonals $(x,v)$ and $(u,y)$ have length four and the same midpoint. Write $h=u-x$. Equality of midpoints gives $v=y+h$. The two length equations now say

$$
\|y-x+h\|^2=\|y-x-h\|^2=16.
$$

They are equivalent to $y-x$ perpendicular to $h$ and $\|y-x\|=\sqrt{12}$. Thus a step transports the directed segment by precisely such a displacement.

For $y$ within distance two of $x$, two successive steps from $(x,u)$ ending at a segment starting at $y$ exist exactly when $y-x$ is perpendicular to $h$. Indeed every such displacement $b$ is a sum of $b/2+w$ and $b/2-w$ with $w$ perpendicular to both $h,b$ and squared norm $12-\|b\|^2/4$. This includes zero. The converse follows by addition.

For distinct $x,y$ and both $y,z$ within distance two of $x$, require that every length-two direction at $x$ perpendicular to $y-x$ is perpendicular to $z-x$. This is exactly collinearity. If $z-x$ had a nonzero component perpendicular to $y-x$, rescale that component to contradict the requirement.

## From local tests to whole lines

A trace on one sign is the set of poles of that sign containing a particular vertex. These sets of points are the available zero sets, using complementation if necessary. Call a trace closed under the local test when for every triple as above, membership of the first two points and local collinearity force membership of the third.

Given two distinct points at distance at most two, intersect all traces containing them and closed under this test. This means universally quantifying **vertices**. Every such trace contains the whole line, first by filling a length-four interval about the first point and then by successive overlapping intervals. Conversely the line through $x$ with unit direction $e$ is itself a trace, using a small positive multiple of

$$
1-\exp\left[-\big(\|t-x\|^2-\langle t-x,e\rangle^2\big)\right].
$$

It is entire with bounded derivative, and uses only the coordinates of $x,e$ and the total norm. Every line has a short defining pair. Thus arbitrary collinearity is first order, even though the construction of the line from short intervals in the proof used arbitrarily many steps.

Two distinct intersecting lines span a plane. Its points are the two lines together with the points on lines between distinct points on them. Indeed relative to directions through the intersection, a point with two nonzero coordinates is the midpoint obtained by doubling the two respective coordinates separately. Parallelism of distinct lines means coplanarity and disjointness. For any distinct pair $x,y$ choose a point $p$ off their line and complete the parallelogram with consecutive vertices $x,p,y,q$ by parallels. The intersection of the diagonals is the required midpoint. Coincident endpoints use that point itself.

Equality of directed differences $u-x=v-y$ is the common-midpoint test for $(x,v)$ and $(u,y)$. This gives translations and all fixed dyadic affine combinations. Perpendicularity of lines through a point follows by taking a length-two direction on the first and a short nonzero segment on the second. Compare lengths by translating to a common starting point $x$. For distinct endpoints $p,q$ the lengths are equal precisely when $x$ is the midpoint of $p,q$ or lies on a perpendicular through that midpoint. Equal endpoints need no test.

## Identifying the two signs

On one sign distance at most one is now definable by doubling a displacement and testing distance at most two. For an opposite pole the disjoint poles on this sign form the closed unit ball about its center. Two different centers have different unit balls by extending their joining line. The unique point with the indicated ball is therefore the correct partner. This defines a single point domain by identifying partners. All constructions agree upon exchanging signs, since complementation preserves the family of available traces. A temporary choice of constants can be quantified inside each formula without imposing any global orientation.
