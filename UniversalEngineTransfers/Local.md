# Local conversion of smooth costs with simultaneous error control

The exact matrix realization in [Matrix.md](Matrix.md) uses a global triangulation. The theorem below keeps the original variables separate and uses only local tables. Its approximation is one-sided, and the natural comparison works for any family of nonnegative weighted sums of the local costs.

## Data and guarantee

The domain is a product of finite probability simplices $D_i$. For each nonempty scope $I_e$ let $f_e$ be nonnegative and twice continuously differentiable on a neighborhood of the product of its simplices, with Hessian operator norm at most $L_e$ on that product. Norms are Euclidean. For mesh size $h>0$ the construction supplies

* a new finite alphabet per variable and one new selector per scope,
* nonnegative pairwise cost tables only between a selector and variables in its scope, and
* continuous piecewise affine functions $g_e$ on the original domains with
  $$
  f_e\le g_e\le f_e+\tfrac32 L_e |I_e|h^2.
  $$

If a zero set of $f_e$ is given as a finite union of products of simplex faces, we can ensure $g_e^{-1}(0)=f_e^{-1}(0)$, including in the presence of overlapping scopes.

Let $B_e$ denote the sum of the indicated pairwise expected costs for scope $e$. Fix any nonnegative real matrix $W$ with one column per scope. For every vector $t$ of thresholds, the mean map constructed below restricts to a homotopy equivalence

$$
\{WB\le t\}\longrightarrow \{Wg\le t\}.
$$

It is the same map for every choice of $W,t$. In particular the corresponding homology maps commute with inclusions. With $\varepsilon_e=\tfrac32 L_e |I_e|h^2$, the original and surrogate spaces satisfy

$$
\{Wg\le t\}\subseteq\{Wf\le t\}\subseteq\{Wg\le t+W\varepsilon\}.
$$

These comparisons give explicit persistence bounds. They do not imply that an arbitrary level of $Wf$ and the same level of $WB$ have equal topology.

## The alphabets and their canonical laws

Choose a finite simplicial subdivision of each $D_i$ with mesh at most $h$, and denote its vertex set by $V_i$. The new variable is a law $\mu_i$ on $V_i$. Decode it by its mean $p_i=\sum_x\mu_i(x)x$. Define

$$
T_i(p_i)=\min\left\{\sum_x\mu_i(x)\|x\|^2:\sum_x\mu_i(x)x=p_i\right\}.
$$

There is a continuous choice $\sigma_i(p_i)$ attaining the minimum. Indeed the lower hull of the convex hull of $(x,\|x\|^2)$ is the graph of $T_i$. It subdivides $D_i$ into polytopes on which $T_i$ is affine. Triangulate compatibly, for instance by barycentric subdivision. Choose a minimizing law at each triangulation vertex and interpolate affinely. The resulting laws have the desired means and costs. Moreover

$$
0\le T_i(p_i)-\|p_i\|^2\le h^2.
$$

The difference is the least expected squared distance from the mean. Barycentric weights in the original mesh give the upper bound.

## Building the tables

A selector for $e$ has one choice per tuple $z\in\prod_{i\in I_e}V_i$. The cost against a tuple $x$ of original mesh vertices is

$$
Q_z(x)=f_e(z)+\nabla f_e(z)\cdot(x-z)+\tfrac{L_e}2\|x-z\|^2.
$$

Taylor's formula along a segment gives

$$
0\le Q_z(x)-f_e(x)\le L_e\|x-z\|^2
$$

throughout the product, including for points that are not mesh vertices. For fixed $z$ this is a constant plus a sum of terms depending on the individual $x_i$. Subtract the minimum over $V_i$ from each term and collect all minima into the constant. The remaining constant is $\min_x Q_z(x)\ge0$ on the product of the finite alphabets. Add it to any one incident table. This gives nonnegative pairwise entries without changing the total.

For each supplied zero box $\prod_i\Delta(S_i)$ add a selector choice with cost

$$
2K_e\sum_{i\in I_e}\sum_{a\notin S_i} x_i(a),
$$

where $K_e$ bounds the gradient norm on the product. Moving the mass outside each $S_i$ onto one chosen letter of $S_i$ gives a point of that box within the displayed sum times two in Euclidean distance. Thus this affine cost dominates $f_e$ and vanishes on the box.

## Proof of the approximation and equivalence

The expected cost of choice $z$ at laws of means $p$ is

$$
Q_z(p)+\tfrac{L_e}2\sum_{i\in I_e}
\left(\mathbb E_{\mu_i}\|x_i\|^2-\|p_i\|^2\right).
$$

The box choices depend only on means. Keeping all means and selector laws fixed, move each $\mu_i$ linearly to $\sigma_i(p_i)$. This weakly decreases every individual choice cost in every scope simultaneously. Hence it is a strong deformation retraction inside any of the indicated sublevels.

Let $g_e(p)$ be the least cost over choices at the canonical laws. The formula for the expectation cancels the quadratic dependence on $p$ and leaves piecewise affine functions, whose finite minimum is piecewise affine. All choices dominate $f_e(p)$. Choosing $z$ within distance $h$ of $p_i$ in each coordinate bounds the Taylor excess by $L_e |I_e|h^2$, and the remaining variance costs at most half as much. A supplied box gives cost zero on that box.

After the deformation, the remaining data are $p$ and the independent selector laws. At fixed $p$ the conditions are linear in these laws, and taking one minimizing choice per scope attains $g$ simultaneously. Thus the image is exactly $\{Wg\le t\}$. Its comparison with the space including selectors is the approximate section argument in [Binary.md](Binary.md), Step 1. To spell out the error, give each choice of cost $c$ weight proportional to $[\delta+g_e(p)-c]_+$ within its own selector. The resulting continuous laws raise each local minimum by at most $\delta$. They lift the base into the space with threshold $t+\delta W\mathbf 1$. These spaces are compact semialgebraic because the finite table entries are constants and the canonical laws are piecewise affine. Neighborhood retractions of the original sublevel and of its base, followed by the two straight interpolations from Step 1, yield the homotopy equivalence. This proves the theorem.

## Refinement and open levels

Choose nested meshes with $h\to0$, keeping all old vertices. Keep the same box choices and bounds at every stage. Then every $T_i$ weakly decreases and old selector choices remain available. The functions $g_e$ therefore decrease pointwise. Extending laws by zero on new letters and selector choices preserves the original costs exactly, since the formula for each old choice on old vertices is unchanged. Individual nonnegative table entries may be redistributed between incident edges when minima are taken again.

For a fixed $W,t$ the direct limit of the singular homology groups at the strict levels $WB<t$ is the singular homology of $Wf<t$. Here and below inequalities on vectors are coordinatewise. To justify use of the comparison at strict levels, first exhaust each strict level by the closed levels at $t-\mathbf1/j$ as positive integers $j$ increase. Every finite singular chain and every bounding chain in a strict level lies in one of those closed levels by compactness. Thus the comparison is an isomorphism on strict-level homology too. The strict levels $Wg<t$ form an increasing union equal to $Wf<t$ by the uniform bounds, and every compact subset of that union lies in one stage. The same finite-chain argument proves the direct limit statement.

The selector alphabet has size $\prod_{i\in I_e}|V_i|$ plus the number of listed boxes. Hence a fixed mesh and bounded local dimensions avoid a product over unrelated variables. No bound uniform in arity or in the requested accuracy is implied.
