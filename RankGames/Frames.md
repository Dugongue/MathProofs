# Comparing codes on unrelated frames

Let $H_\rho$ be the sets whose transitive closures, counting the root as well, have cardinality below $\rho$. In the [graphs of entire functions](Support.md), the following membership structures have **parameter-free** first-order interpretations.

| Graph | Interpreted structure |
|---|---|
| Full graph of dimension $\kappa$, for any infinite $\kappa$ | $H_{\kappa^+}$ |
| Support bound strictly below uncountable $\rho$, ambient dimension at least $\rho$ | $H_\rho$ |
| All set supports on ordinal coordinates | All sets, formula by formula |

Every row uses the same interpretation. In particular codes selected independently can be compared across frames. [Diagrams](Diagrams.md) proves the upper translation and the exact criterion for elementary embeddings.

## Frames of all permitted sizes

Use the points and traces of [Affine](Affine.md). A frame is any nonempty trace of pairwise distance four. In the supported cases a trace of a function on support $J$ is invariant under rotations outside $J$. If it contains a point with nonzero residual part, it contains distinct points arbitrarily close together. Thus a frame lies in $\ell^2(J)$. It is a set and has size at most $\max(\aleph_0,|J|)$ by separation and density of rational finite vectors. In the full graph the same density argument gives the bound $\kappa$.

Conversely every equilateral set at distance four of the permitted size is a frame. First write it as $a_i=c+\sqrt8\,u_i$ for orthonormal vectors $u_i$. At finite size $n$ the mean has squared radius $8(1-1/n)$ by summing squared distances. Shift the mean perpendicularly by $\sqrt{8/n}$ to get $c$. At infinite size fix a point $p$ of the set. The differences from $p$ of all other points have squared norm 16 and mutual inner product 8. The averages along a sequence of distinct such differences are Cauchy, with squared distance $8(1/m-1/n)$ after $m\le n$ terms. Their limit has squared norm 8 and inner product 8 with each difference. Add it to $p$ to obtain $c$. Polarization now gives the asserted representation.

Write $z=(x-c)/\sqrt8$, $z_i=\langle z,u_i\rangle$ and let $z_\perp$ be the remaining component. The polynomial

$$
(\|z\|^2-1)^2+\|z_\perp\|^2+\sum_i z_i^2(z_i-1)^2
$$

has precisely the desired zero set. Multiply by a sufficiently small positive constant times $\exp(-\|z\|^2)$ for an allowed vertex. All required coordinates form a small union in the supported versions since each vector uses countably many. The squared residual term is available by subtracting the sum of squared projections from the squared norm. Sums of coordinate powers here are continuous polynomials by Cauchy–Schwarz on two factors and supremum bounds on the rest. Polynomial growth of the function and derivative is absorbed by the Gaussian. This also gives all subsets as traces, with the empty case given by a constant.

## Directed relations within a frame

For each ordered pair use the point $(3a_i+a_j)/4$ from the affine interpretation. For an arbitrary relation take the sum

$$
\sum_{(i,j)\text{ excluded},\ i\ne j}
z_i^2 z_j^2(z_i-1/4)^2
+
\sum_{(i,i)\text{ excluded}}
z_i^2(z_i-1/4)^2(z_i-3/4)^2.
$$

An off-diagonal code has just the coordinates $3/4,1/4$. The reversed ordered term vanishes. At a diagonal code only the indicated diagonal term can contribute. Thus the trace transcribes the relation exactly. For the mixed sums the multilinear expansions converge absolutely with a bound by a constant times the product of input norms. Sum over all ordered pairs for an upper bound, applying Cauchy–Schwarz twice and bounding extra factors by suprema. The same Gaussian damping applies.

## Relations across two frames

Enlarge the two given frames to infinite frames $D,E$ of the same size $\mu$, using orthonormal extension in the representations above. In the full graph use the ambient dimension. With restricted support use the maximum of the two sizes and $\aleph_0$, adding fresh coordinate directions as needed. In the class case these are still sets. The formulas only require enclosing frames and the bijections below.

There are subfamilies $A\subseteq D,B\subseteq E$, each of size $\mu$, such that the union of their two families of direction vectors is equivalent by a bounded linear isomorphism of closed spans to two disjoint orthonormal families.

* For uncountable $\mu$, choose one vector from each side at every step below $\mu$, perpendicular to all earlier opposite selections, also making the second perpendicular to the first at that step. A given vector has nonzero inner product with at most countably many of any orthonormal family by the sum of squares bound. Fewer than $\mu$ choices have thus been excluded at each step, including for singular $\mu$.
* For countable $\mu$ select alternately so opposing inner products in rows $i,j\ge1$ are smaller than $2^{-i-j-4}$ in absolute value. Only finitely many choices are excluded for each of finitely many constraints. The squared sum of the resulting matrix entries is below $1/4$. Cauchy–Schwarz bounds the absolute cross inner product by half the product of the coefficient norms. Expanding squared norms gives upper and strictly positive lower bounds relative to the sum of the two squared coefficient norms. Completion gives the required isomorphism.

To read an arbitrary relation between $A$ and $B$ use their midpoints. Subtract the mean of the two frame centers and multiply by $2/\sqrt8$. This leaves a sum of two direction vectors. Apply the bounded coordinate isomorphism just obtained, extended by projection onto the closed span. In the two resulting coordinate families $v_i,w_j$ take the polynomial $\sum_{(i,j)\text{ excluded}}v_i^2w_j^2$ and damp by a Gaussian in the original argument. The same bounds hold after the bounded linear map. Its coordinates use only the union of the vector supports. Consequently a single trace can select any desired pairs by their midpoints.

Now transport arbitrary relations on $D\times E$ through bijections $D\to A,E\to B$ coded by the within-frame construction. Restrict to the original two domains. The formula existentially chooses the enclosing frames, the two subsets, the within-frame codes for bijections and the final trace. Every choice passing the bijection tests defines an actual relation. The geometric estimates prove that every desired relation occurs. There is no need to express the norm estimates in the graph. This remains valid if the original frames overlap or have unrelated centers.

## The quotient

Code a rooted relation on a frame, with edges from child to parent. Require every nonempty subset to have a minimal vertex, distinct vertices to have distinct child sets, and no proper child-closed subset to contain the root. These are first-order requirements since all subsets are available. The descendants of a vertex, including itself, are the intersection of all child-closed subsets containing it.

Well-founded recursion sends a vertex to the set of images of its children. The map is injective by induction on the rank of a common image, using extensionality. Its image is precisely the transitive closure of the singleton of the root value. Conversely every allowed set has such a code by transporting membership to a frame. Two codes represent equal sets exactly when a cross relation is a rooted isomorphism. Membership means rooted isomorphism to the descendants of a child of the other root. These formulas work for **all** representatives. No auxiliary frame or coordinate system is held fixed.
