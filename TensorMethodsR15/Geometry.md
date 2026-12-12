# Measurable controls cannot evade the clock

The [five-generator continuous-time construction](../TensorMethodsR14/Geometry.md) remains exact if an arbitrary measurable convex combination of the five rates is chosen at every instant. A positive-time hit forces the control, up to a null set, to be a finite sequence of pure edges, each lasting exactly $\log 2$. There is also a version with just **one real control parameter entering polynomially**.

The five directed edges are $0\to1,0\to2,1\to3,2\to3,3\to0$. Use a measurable simplex-valued control $\alpha(t)$ on $[0,T]$ and the generator $\sum_e\alpha_e(t)Q_e$. Linear systems with bounded measurable coefficients have unique absolutely continuous trajectories by integral iteration. The common exponential damping still factors out. Work in the undamped coordinates.

## Rigidity under averaging

Recall $v_i=2f+e_i$ in an orthonormal basis. For edge $e=(i,j)$ put $w_e=2v_j-v_i$, $M_e=2w_ew_e^\top/9$, and let $P_e$ project **off** the endpoint plane. Write $M=\sum_e\alpha_e M_e$, $P=\sum_e\alpha_e P_e$. The clock equations are

$$Y'=MY+YM+zP,\qquad z'=\operatorname{tr}(PY),\qquad
Y(0)=v_0v_0^\top,\ z(0)=0.$$

With $U(t,s)$ the propagator of $v'=Mv$, variation of constants gives

$$Y(t)=U(t,0)Y(0)U(t,0)^\top+
\int_0^t z(s)U(t,s)P(s)U(t,s)^\top\,ds.$$

Positive integral iteration as in the preceding construction gives $Y\succeq0$ and nondecreasing $z$. The data block remains positive semidefinite by congruence under its time-dependent propagator. A hit thus forces $z\equiv0$ and $Y(t)=v(t)v(t)^\top$ with $v'=Mv$, starting at $v_0$ and ending on its line. This vector never vanishes by uniqueness. For almost every time,

$$0=z'(t)=\sum_e\alpha_e(t)\|P_ev(t)\|^2.$$

Only edges whose plane contains $v(t)$ can be active. By continuity $v(t)$ is in the finite union of the edge planes at every time.

**The trajectory spends zero time on vertex lines.** On the set where $v(t)$ belongs to $\mathbb Rv_i$, its derivative belongs to that same line almost everywhere. To see this, project off the line and differentiate at nonisolated zeros where the derivative exists. Isolated points are countable. But for nonzero $v(t)=a v_i$ every incident active edge contributes a nonzero component along its other endpoint. In the marker basis the coefficient of the other endpoint is $4a/3$ for an outgoing edge and $-4a/3$ for an incoming edge, before multiplication by the control weight. Distinct incident edges have distinct other endpoints. Since the markers are independent, no convex combination is tangent to the line.

Off the vertex lines the trajectory belongs to exactly one plane. On each connected component of this open time set the plane is constant by continuity and finiteness, so its one edge is active almost everywhere. Both interval endpoints lie on vertex lines, including at $0,T$ for a hit. The explicit exponential formula in the [clock proof](../TensorMethodsR14/Geometry.md) forces traversal from tail to head in time $\log 2$. These equal positive lengths permit only finitely many components. The remaining vertex times have measure zero, proving the claim. Conversely the legal pure schedules are measurable.

## A single polynomial control

Assign the five edges distinct rational nodes $s_i=i/4$, $0\le i\le4$. Let $l_i$ be the Lagrange interpolation polynomials for these nodes. For a measurable scalar $s(t)\in[0,1]$ use the rational polynomial rate family

$$Q(s)=\sum_{i=0}^4 l_i(s)^2Q_i.$$

It has degree at most eight. Its off-diagonal rates are at least $1/5$ since $\sum_i l_i=1$ and $\sum_i l_i^2\ge1/5$. Changing the time variable by $d\tau=(\sum_i l_i(s)^2)\,dt$ gives exactly a convex combination. This time change and its inverse are Lipschitz on finite intervals because the speed is bounded above and below. At any non-node all five polynomials are nonzero. A hit forces pure controls almost everywhere, hence node values almost everywhere. The speed there is one.

Consequently existence of a positive-time hit under a measurable scalar control realizes any prescribed computably enumerable set. In contrast **no continuous scalar control ever hits at positive time** for these same instances. A continuous function taking values in a finite set almost everywhere must be constant at a node, which cannot traverse a nonempty closed walk.

## Finite-horizon separation

For each fixed input, restrict the elapsed time to $0<T_0\le T\le T_1<\infty$. The union of endpoint sets for simplex-valued controls on this window is compact. One proof rescales time to $[0,1]$, extracts convergent durations, then uses uniform Lipschitz bounds on both trajectories and primitives of the controls. Subsequence limits of the primitives have nonnegative derivatives summing to one almost everywhere. The integral equations pass to the limit by uniform convergence of the trajectories and by approximating each continuous integrand against the control by step functions. This is also a special case of [Filippov compactness](https://liberzon.csl.illinois.edu/teaching/cvoc/node89.html).

Thus on a no instance the first probability stays strictly above equilibrium by a positive margin throughout every such window, even under arbitrarily rapid averaging. The margin need not persist on unbounded horizons. The same separation for polynomial controls follows by enlarging the time window using the two speed bounds. This distinction concerns exact reachability, independent of the time-bounded open problems for more general controlled processes.
