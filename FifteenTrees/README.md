# Terminality in fifteen variables for every genus-zero stable tree

For every smooth cubic $Y\subset\mathbf P^{n-1}$ over an algebraically closed field of characteristic zero with **$n\ge15$**, the stack $\overline{\mathcal M}_{0,b}(Y,e)$ is integral and locally a complete intersection of dimension $(n-3)e+n-5+b$, with terminal singularities in smooth charts, for all $e\ge1$ and $b\ge0$. Its coarse space is integral with rational singularities.

We strengthen the [eighteen-variable estimate](../SharperTrees/README.md) by giving an elementary estimate for small groups of outgoing lines and counting multiplicities on each positive component. We use the charts and partial smoothing slices of [the general tree proof](../GeneralTrees/README.md). All costs are codimensions over the ground field $k$ and we put $A=k[t]/(t^N)$.

## 1. A system on a directed graph

Let $C$ be a cubic in $d\ge9$ variables defining a smooth projective hypersurface, with polarization $P$. Suppose that each of $m$ vertices points to a distinct vertex from itself, denoted by $j(i)$, that all directed cycles have length two and that $2\le m\le d-5$. Different vertices may point to the same vertex. For $v_i\in A^d$ the equations
$$
 C(v_i)=0,\qquad P(v_i,v_i,v_{j(i)})=0
 \qquad(1\le i\le m)
 \tag{1}
$$
cost $2mN$.

For the proof let $h(v)$ be the second Smith order of the **full** matrix $P(v,-,-)$ with zero assigned order $N$. The prefixes of length $h$ of vectors with $h(v)=h$ cost at least $(d-1)h$. Indeed, over the ring of length $h$ the matrix has a free radical summand of rank at least $d-1$. On each Smith stratum, first variations of the matrix vanish on pairs from this summand by differentiating its congruence orbit in characteristic zero. On its reduction $K$ the covectors $P(z,z,-)$ for $z\in K$ span at least $\dim K$ dimensions by finiteness of the gradient. In a lifted basis the resulting linear conditions on the vector variation are triangular in successive coefficients with the same diagonal block of rank at least $d-1$. This bounds the dimension of every stratum by the tangent space bound, as in [the fixed-endpoint proof, §2](../FixedEndpoint/README.md). The argument allows nonprimitive vectors.

With $v$ fixed, the two rows $C(u)$ and $P(u,u,v)$ on $u$ cost at least $2N-h(v)$. This follows from the quadratic and cubic part of [the step estimate, §2](../StableCubicTrees/README.md). For clarity, the only hypotheses needed here are smoothness of $C$ and the two Smith orders $a\le h$ of the given quadratic. Restrict to a general free seven-space preserving the orders and with smooth cubic reduction, permissible by homogeneity. For $a=h<N$ divide the quadratic by $t^h$ and specialize coefficients by rescaling $t$ to obtain a constant quadratic of rank at least two. The full-length pair costs $2N$ by [the cubic path estimate, §4](../CubicPathJets/README.md), so shortening the quadratic costs at most $h$. For $a<h<N$, diagonalize and rescale $t$ by $\lambda^2$ and the first coordinate by $\lambda^{h-a}$. After dividing the quadratic by $\lambda^{2h}$ the limiting pair is
$$
 C_0(y),\qquad t^a x^2+t^h Q'(y)
$$
with $Q'$ nonzero. A general five-space for $C_0$ is smooth projectively by the finite singular locus of a hyperplane section of a smooth cubic. At $j=\min(N-h,\operatorname{ord}Q'(y))$ the cited step estimate gives costs at least $N+j/2$ on $y$ and $N-a-(h-a+j)/2$ on $x$. Their sum suffices. For $h=N$ use only the cubic, costing $N$. All the specializations here concern homogeneous equations and thus bound dimension from above by projectivization.

Fixing a prefix of length $c$ of $u$ reduces the last two-row bound on the remaining variables by at most $5c$. Substitute $u=u_{<c}+t^c w$ with free unused lift coefficients and retain the top homogeneous terms of degrees three and two in $w$. They are the same equations shortened by at most $3c$ and $2c$. Taking these parts bounds dimension from above by the associated graded ideal, allowing a zero part when a row disappears. Shortening costs at most the number of scalar equations dropped, by intersecting a largest component of the homogeneous locus with the omitted equations through the origin.

Now fix the orders $h_i=h(v_i)$ and count from each two-cycle outward along the reverse arrows. The four rows at its pair of vertices cost $4N$ without order constraints by [the binary frame estimate, §2](../FixedEndpoint/README.md). For the member with larger order $c$ fix its prefix of that length. The same highest-parts argument shortens the four rows by at most $(3+2+1)c$. Allowing the prefix to vary therefore gives cost at least
$$
 4N+(d-7)c .
$$
For each other vertex the prefix argument with $c=h_i$ gives cost at least
$$
 2N-h_{j(i)}+(d-6)h_i
$$
over the preceding choices. The total charges from vertices pointing to either member of the cycle, excluding the pair itself, are at most $(m-2)c$. At any noncycle vertex they are at most $(m-2)h_i$. All are covered since $m\le d-5$. This proves (1), with the opposite inequality by the equation count.

## 2. Nearest neighbours in a contracted subtree

Use the initial system (5) in [the general tree proof, §3](../GeneralTrees/README.md) for a set of $m\ge2$ outgoing lines at a contracted subtree with fixed incoming jet. First suppose the incoming tangent rank is zero. Thus $C$ is smooth projectively in $d=n-2$ variables. Adopt the previous notation $R_0$ for the sum of smoothing orders and $H=\sum_i a_i$ for the sum of lengths of prescribed transverse prefixes. We show for $m\le d-5$ that after fixing the actual prefixes, the cost of the $2m$ rows on remaining variables is at least
$$
 2mN-R_0-6H .
 \tag{2}
$$

Write $u_i=u_{i,<a_i}+t^{a_i}v_i$ using full lifts, and take the degree-three parts in all $v_i$ together. The equations retained are
$$
 t^{3a_i} C(v_i),\qquad
 t^{2a_i}P\left(v_i,v_i,\sum_{j\ne i} \tau_j c_{ij}t^{a_j}v_j\right).
$$
Here $\tau_j$ is the terminal smoothing parameter at $j$ and $c_{ij}$ the coefficient from the pole coordinates. Give each internal edge length the order of its smoothing parameter and each terminal edge length $\operatorname{ord}\tau_j+a_j$, using orders capped at $N$ before addition. Root the tree at the incoming point. Put $D_j$ equal to the depth of leaf $j$ and $D_{ij}$ equal to the depth of the last common ancestor. By the one-entry case of [the core minor formula, §1](../ArbitraryCore/README.md), the coefficient of $v_j$ inside the sum has order
$$
 \min(N,\delta_{ij}),\qquad \delta_{ij}=D_j-D_{ij}.
$$
In particular the distance used in this row is directed.

Set $\delta_i=\min_{j\ne i}\delta_{ij}$. We have
$$
 \sum_i\delta_i\le R_0+H .
$$
Indeed order the leaves cyclically so every descendant subtree is an interval. Use the successor of each leaf as a possible target. Each edge contributes its length once when this cyclic order enters its descendant set, or zero times if the set is the entire list.

Remove the initial powers of $t$ to leave cubic rows of lengths $(N-3a_i)_+$ and polar rows of lengths $(N-2a_i-\delta_i)_+$. The total shortening is at most $R_0+6H$. In every retained polar row specialize the coefficients after division by $t^{\delta_i}$ to their constants by rescaling $t$. This keeps exactly the neighbours attaining the minimum. Indeed nonzero rescalings give isomorphic systems by the change on all jets, and the equations are homogeneous, so fibre dimension can only rise at zero. Break ties by assigning distinct positive integer weights to the vertex vectors and retaining highest weight in each row. Only the maximizing neighbour among the minimizers remains, with a nonzero constant multiplier. For empty rows choose the same neighbour by the abstract length rule.

This choice gives exactly the type of graph in §1. If the weights are $w_i$, the selected target uniquely minimizes the symmetric quantity
$$
 D_i+D_j-D_{ij}-\epsilon(w_i+w_j)
$$
among $j\ne i$ for sufficiently small positive $\epsilon$. On a directed cycle of length greater than two the values on consecutive edges would strictly decrease around the cycle. Restoring all shortened rows now gives (1), so their removal loses at most their number of scalar coefficients. This proves (2).

## 3. All group sizes

For larger groups retain the colour probability $\theta=\lfloor m/2\rfloor/m$ in [the eighteen-variable estimate, §2](../SharperTrees/README.md). With $s$ the geometric rank after prescribing prefixes, $b$ the sum of the mixed dual lengths and $d$ the dimension of the smooth cubic section, the displayed colour inequality there gives
$$
 b\le s/(\theta d)+R_0+3H .
$$
Indeed each index is present on either specified side with probability $\theta$ and each internal edge has mean coefficient at most $\theta$. The dimension bound for the remaining dual variables is $s/d+3H$. Thus at tangent rank zero the exponent in that argument is at most
$$
 R_0+6H+\left(\frac{1+1/\theta}{d}-\frac14\right)s .
$$
Here $d=n-2\ge13$. For $m\ge8$ we have $\theta\ge4/9$, so this proves (2) for those sizes as well. For $2\le m\le7$ the preceding proof applies.

At tangent rank one use the independent squares as in the same estimate. The exponent is at most
$$
 R_0/2+9H/2+\left(\frac{1+1/(2\theta)}{d}-\frac14\right)s .
$$
Now $d=n-4\ge11$ and $\theta\ge1/3$ suffice in every size. Thus (2) holds in both ranks. The normal equations contribute $mN$, the transverse prefixes at least $(n-5)H$ after allowing their choices, and the base orders $R_0$. We obtain the group cost
$$
 3mN+(n-11)H .
 \tag{3}
$$

## 4. Counting the outgoing losses with multiplicity

On a positive component of degree $D$, consider the attachments with positive second Smith order $h_j$ of the tangent matrix. Assign weight $w_j=1$ at tangent rank zero and $w_j=1/2$ at tangent rank one. The [low tangent rank lemma](../GeneralTrees/LowTangents.md) gives a nonzero four-rowed minor of the full Hessian along this component, of degree $4D$. At rank zero the full matrix has rank two, so this minor vanishes to order at least two by multilinearity of the determinant. At rank one it vanishes at least once. Thus
$$
 \sum_j w_j\le2D .
$$
By the sharper charge $\eta$ of [the step estimate, §2](../StableCubicTrees/README.md), an individual child line at this attachment loses at most $w_jh_j$, including when imposing a further prefix on that line. The group estimate (3) has no incoming loss. The tree decomposition ensures at most one individual line with positive loss at each attachment.

Select the $D$ largest orders, or all if fewer, and denote their sum by $H_D$. Since each weight is at most one,
$$
 \sum_j w_j h_j\le 2H_D .
$$
For instance, with the orders sorted decreasingly and padded by zeros, the weighted sum is at most the sum of the first $2D$ terms.

Use [the partial smoothing argument, §§4–5](../GeneralTrees/README.md) with precisely those selected prefixes. A positive component of degree at least two gains $(n-12)H_D$ by [the interpolation estimate, §1](../SharperTrees/README.md). Its proof applies for $n\ge15$, since the initial smooth section has dimension $n-4\ge9$ and the smallest order coefficient $n-13$ is positive. An individual line gains $(n-8)H_D$ before the incoming loss. Groups gain at least $(n-11)$ per unit by (3). The initial free vector pays for the root incoming loss. This gives cost on the slice at least
$$
 (3e+1)N+(n-14)\sum H_D ,
$$
summing over components.

Whenever a group is allowed to smooth, its attachment has positive order and the incoming edge from its parent is kept unsmoothed. Thus we have at least one extra unit on the slice and at least one further unit on removing the retained node divisor after inversion of adjunction. Without such a group every edge remains unsmoothed, so at least two nodes again give the two units needed. The [terminality proof for at most one node](../TerminalCubicMaps/TerminalTrees.md) applies directly to the remaining cases. The contact and normality argument of §5 of the general tree proof now gives all the stated conclusions.
