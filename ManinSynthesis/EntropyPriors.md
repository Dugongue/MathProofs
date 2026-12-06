# Relative entropy changes the selection class of Manin/Lens priors

There is a fixed strictly positive, reversible, positive-semidefinite stochastic channel with any prescribed contraction bound \(0<\delta<1\) and computable stationary law \(\pi\) of full support. It still realizes every Baire branch space as a whole probability fibre. On its exact tree targets it also has the following information threshold.

1. A prior of finite relative entropy \(D_2(p\Vert\pi)\) exists exactly when the tree has a branch \(y\) with
   \[
   \sum_{i\ge0}2^{-(i+1)}(y_i+1)<\infty .
   \]
   On a computable sequence of targets, this condition is \(\Sigma^0_2\)-complete even though every target has exactly one prior.
2. For any specified finite rational budget \(B\ge0\), existence of a prior of relative entropy at most \(B\) is co-c.e. in the target law's name. For the fixed budget \(B=2\) this bound is sharp.
3. On the promise that a finite-entropy prior exists, the unique minimum-relative-entropy prior is Weihrauch-equivalent to \(\lim\). On the same channel the square-root cylinder objective for arbitrary feasible branch-space targets has parallel well-foundedness degree. The two rules optimize different functionals.

Here \(D_2\) uses logarithms to base two, and names of laws are fast approximations in total variation. The result is a constrained entropy problem over complete observation fibres. It uses the variational viewpoint of entropic transport, with observation constraints in place of prescribed matrix marginals.

## 1. Calibrate the stationary law for the flow

Write \(\mathcal N=\mathbb N^{\mathbb N}\) and \(T\subseteq\mathbb N^{<\mathbb N}\) for a tree. Recall the prior coordinates in the Manin/Lens channel. For \(\mu\in\mathcal P([T])\),
\[
 p(X_s)=2^{-|s|-2}\mu([s]),\qquad
 p(S_s)=\epsilon_s(\mathbf1_T(s)-p(X_s)),\qquad
 \epsilon_s=2^{-e(s)-4},
\]
where \(e\) is a computable bijection between nodes and the naturals. The spare coordinate takes the remaining mass. The \(X\)-mass is \(1/2\), and the \(S\)-mass is at most \(1/8\). The root, conservation and membership tests force exactly this correspondence. Use the reversible posterior lift of these tests with the following reference law \(A\) on the input alphabet:
\[
 r(k)=2^{-k-1},\qquad
 A(X_s)=\tfrac12\,2^{-|s|-1}\prod_{i<|s|}r(s_i),\qquad
 A(S_s)=2^{-e(s)-3},\qquad A(*_I)=\tfrac14 .
\]
This is a full-support law with an effective total-variation name. For its \(X\)-part, truncate the geometric distribution of the length and then the finitely many geometric digits. The other tail is geometric in \(e(s)\).

In the reversible lift the stationary mass on this alphabet is \(A/2\). The observation fibre of a tree target is supported there, because the latent marker identity forces zero mass on posterior test states. Changing \(A\) preserves that calculation and the full affine correspondence. The reset to stationarity preserves the equality of observations. Thus on every tree fibre we have
\[
 D_2(p\Vert\pi)=1+D_2(p\Vert A).
\]
The prior-to-\(\mu\) correspondence is computable in both directions: the rescaled \(X_s\) coordinates are cylinder masses, and level tails in the prior are uniformly geometric. A target law alone suffices on this marked family, since subtracting the reset and dividing each visible test coordinate by its known positive posterior coefficient recovers the original paired tests. Membership tests give the tree bits by separated values. The full preservation argument is included below.

## 2. Exact characterization of finite entropy

Conditional on the \(X\)-part, let \(\xi\) be the node law for \(p\) and \(\alpha\) that for \(A\). They have the same length weights \(2^{-n-1}\). Given length \(n\), their laws are the \(n\)-prefix marginal of \(\mu\) and \(r^{\otimes n}\), respectively. Every \(S\)-coordinate of \(p\) is at most half the corresponding \(A\)-coordinate. Its total relative entropy contribution is bounded in absolute value since \(u\log_2 u\) is bounded for \(0\le u\le1/2\) and the reference masses are summable. The spare-coordinate contribution is also bounded. Consequently
\[
 D_2(p\Vert A)<\infty\quad\Longleftrightarrow\quad D_2(\xi\Vert\alpha)<\infty .
\tag{1}
\]

Put \(F(s)=\sum_{i<|s|}(s_i+1)\). Under \(\alpha\), the exponential moment \(\mathbb E_\alpha[2^{F/4}]\) is finite. For a single digit,
\[
 M=\sum_{k\ge0}r(k)2^{(k+1)/4}=\frac{2^{-3/4}}{1-2^{-3/4}}<2.
\]
The length mixture gives moment \(\sum_{n\ge0}2^{-n-1}M^n<\infty\). The elementary relative entropy inequality, applied first to the bounded truncations of \(F/4\), gives
\[
 \mathbb E_\xi[F]/4\ \le\ D_2(\xi\Vert\alpha)+\log_2\mathbb E_\alpha[2^{F/4}].
\]
For a bounded function \(f\), this inequality follows from nonnegativity of relative entropy against the tilted law proportional to \(2^f\alpha\). Monotone convergence handles the truncation. Thus finite relative entropy gives finite \(\mathbb E_\xi F\). Changing the order of nonnegative summation gives
\[
 \mathbb E_\xi F
 =\int_{[T]}\sum_{i\ge0}2^{-(i+1)}(y_i+1)\,d\mu(y).
\tag{2}
\]
In particular some branch has finite cost. Conversely, for the Dirac law at a branch \(y\), condition on node length. Its conditional entropy is the negative base-two logarithm of the \(r^{\otimes n}\) mass of that prefix, namely \(F(y\upharpoonright n)\). The entropy in (1) is exactly the cost in (2), hence finite for any finite-cost branch.

For hardness use a standard enumeration of the c.e. sets \(W_e\). Define the computable branch \(y_e\) by putting \(y_e(i)=2^{i+1}\) if a new distinct element of \(W_e\) enters at stage \(i\), and \(0\) otherwise. Its prefix tree is uniformly computable. Its cost is \(1\) plus the number of such stages, with an infinite value allowed. Every exact observed law is feasible and has a single prior. Finite entropy is equivalent to \(W_e\) being finite. That index set is \(\Sigma^0_2\)-complete: for a predicate \(\exists u\,\forall v\,R(e,u,v)\) with \(R\) computable, enumerate at stage \(s\) the least \(u\le s\) passing all tests \(v\le s\), and \(s+1\) if there is none. Its range is finite exactly when the predicate holds. The upper bound follows from the bounded-budget analysis below by existential quantification over integer budgets.

## 3. Effective compactness at a fixed budget

For an event \(E\) of stationary mass \(b\), put \(h=p(E)\). Data processing to this two-element partition yields
\[
 D_2(p\Vert\pi)\ \ge\ h\log_2(1/b)-1 .
\tag{3}
\]
Indeed, the two-point entropy is at most one bit and the omitted cross term \((1-h)\log_2(1/(1-b))\) is nonnegative. For the tail after a finite alphabet window, choose its stationary mass effectively small enough that (3) forces \(h\le2^{-k}\) for all priors in the budget sublevel. The required windows are computable from the full-support stationary law and \(B\). These explicit tail inequalities put the sublevel inside a computably compact set of laws in total variation. One construction of finite nets truncates the tail to the first state and rounds other retained masses downward, assigning the rounding remainder to the first state. Both operations preserve the prescribed tail bounds.

The relative entropy sublevel is effectively closed inside that compact set. Relative entropy is the supremum of the entropies of the finite partitions that retain the first \(N\) states and collect the rest in one tail symbol. Each term is continuous and computable, with \(0\log 0=0\). To see convergence, the separated coordinate terms converge as an extended-real series because negative contributions are bounded by a constant times the corresponding stationary masses. The tail term is bounded below by minus a constant times the stationary tail mass, and data processing bounds the finite entropy from above by the full one. This also proves effective lower semicontinuity. A prescribed output law imposes a further effectively closed equality because the channel is computable. Emptiness of this intersection is semidecidable by a finite cover of the compact ambient set by open violations. Thus bounded-budget feasibility is co-c.e.

For sharpness with \(B=2\), take the named tree consisting of the all-zero branch until a \(1\) is observed in a supplied binary stream, after which it is cut off above that depth. This can be presented by a uniformly computable tree predicate using stage-bounded tests. On the all-zero stream the sole branch has \(X\)-conditional entropy \(1\) bit. The full \(X\) contribution is \(1/2\) bit, the \(S\) contribution is nonpositive, the spare contribution is at most \(1/2\) bit, and the stationary mixture adds one bit. So the prior is within budget two. Whenever a \(1\) occurs there is no branch and no exact prior. This is the co-c.e.-complete all-zero test.

## 4. A canonical entropy minimizer and its degree

On any exact fibre with a finite-entropy prior, the infimum is attained. Intersect with a computably compact sublevel containing some candidate, and use lower semicontinuity. Strict convexity on finite-entropy laws makes the minimizer unique. Strictness follows coordinatewise from strict convexity of \(u\mapsto u\log u\) at a coordinate on which two priors differ. The other terms are convex and the negative terms are summably bounded.

With the jump of the input name, decide all bounded-budget feasibility tests in parallel. First find an integer cap with a feasible sublevel, then bisect by rational budgets to compute the optimum. In a computably compact set the effectively closed singleton of priors attaining that computed value is computable. One can enumerate open violations of the equality and budget and find arbitrarily small balls whose complements are covered by them. The entire computation therefore uses one \(\lim\) call, the standard parallelization of the individual jump tests. [Brattka–Gherardi](https://arxiv.org/abs/0905.4679)

For the reverse reduction, restrict to nonempty binary tree bodies. Every binary branch has cost at most two, so a finite-entropy law exists. If a live cylinder had zero mass at the minimizer \(p\), choose a finite-entropy Dirac-branch prior \(q\) in that cylinder. Its \(X_s\)-coordinate \(q_j\) is positive while \(p_j=0\). Convexity bounds all other contributions for \((1-u)p+uq\) by the linear interpolation. At \(j\) the contribution is less than that interpolation by \(-u q_j\log_2 u\). For sufficiently small \(u>0\) this gain beats \(u(D_2(q\Vert\pi)-D_2(p\Vert\pi))\), contradicting minimality. Thus the minimizing branch law has full support on these binary fibres.

Given a sequence of binary streams, put an optional point \(0^i10^\infty\) in the cylinder \([0^i1]\) precisely when stream \(i\) stays zero, and include the fixed point \(0^\infty\). This is a uniformly negatively named compact set, hence gives an exact tree target. A positive cylinder mass at the minimizing prior certifies that the corresponding stream stays zero. An observed \(1\) in the input certifies the other case. Using both searches computes parallel \(\mathrm{LPO}\), which has degree \(\lim\). This proves the lower bound on the promised class of finite-entropy fibres.

In fact the same mixing argument shows that the minimizer's branch support is exactly the closure of the finite-cost branches. Finiteness of the optimum forces almost every branch to have finite cost by (2), giving one inclusion. Each cylinder with a finite-cost branch contains a finite-entropy Dirac prior and hence has positive mass at the minimizer, giving the reverse inclusion.

## 5. Exact fibre preservation by a reversible channel

For completeness, the underlying observation tests on the input alphabet \(I\) are the root mass, the difference between total mass of children of a node and half its mass, and the membership slack expression at each node. The targets are \(1/4,0,\epsilon_s\mathbf1_T(s)\), respectively. All coefficients of all tests on point masses have modulus at most one. Enumerate the tests \(L_j\) and target values \(b_j(T)\), and send an input point \(i\) to the paired output \((j,\pm)\) with probability
\[
 2^{-j-2}\bigl(1\pm \gamma L_j(e_i)\bigr)
\]
for fixed rational \(0<\gamma<1\). The target \(y_T\) replaces \(L_j(e_i)\) by \(b_j(T)\). The pair sums show that this defines a stochastic operator \(Q\) and probability targets. The full equality with \(y_T\) forces a conserved unit flow on \(T\) after rescaling and hence exactly the branch laws. Uniform geometric tails make these laws and operators computable.

Use a disjoint visible copy of the test alphabet \(J\). Write \(q=QA\) and let \(B_j=w_jq_j/Z\), where \(w_j=2^{-j-1}\) enumerates \(J\) by single indices and \(Z=\sum_j w_jq_j>0\). Use stationary law \(\pi=(A/2,B/2)\) on \(I\sqcup J\). To generate a latent symbol, apply \(Q\) to an input in \(I\); from a visible test state \(j\in J\), write its own \(j\) with fixed probability \(t\in(0,1)\) and a distinguished marker \(\star\) otherwise. Then resample a visible state from the stationary conditional law \(R\) of the visible state given that latent symbol. This kernel is reversible and positive semidefinite because it is conditional expectation followed by its adjoint. On the visible copy of \(J\) the posterior from latent \(j\) puts just \(c_j=tB_j/(q_j+tB_j)\) at \(j\), while the posterior from \(\star\) puts law \(B\) on \(J\). Thus for any latent law \(v\),
\[
 \sum_j\frac{(Rv)(j)}{c_j}
   =\sum_j v_j+v_\star\sum_j(B_j+q_j/t)
   =1+v_\star/t .
\]
On the target \(R(y_T,0)\) the sum is one. Any prior giving this target has zero latent marker, and therefore zero mass on the visible test states. The remaining test coordinates recover \(Qp=y_T\) since every \(c_j\) is positive. In particular auxiliary states cannot furnish spurious finite-entropy priors. The posterior laws are computable uniformly: their \(I\)-coordinates are bounded by a fixed multiple of \(A\) since the columns of \(Q\) are uniformly comparable to one common law; on \(J\) the posteriors are single spikes or \(B\). Finally, mix the kernel and targets with a reset to \(\pi\), giving weight \(\delta\) to the displayed kernel. This supplies strict positivity and \(\delta\)-contraction without changing any exact fibre.

These are written proofs. The channel uses the previously kernel-checked posterior diagnostic as a supporting identity. Lean also checks the finite weighted-prefix identity used to reorganize the geometric sums. [Lean proof](WeightedPrefixSum.md)

## 6. The stationary Hamiltonian version

The marked Hopf-flow realization in the companion proof gives a second exact entropy classification. For a fixed visible tape \(x\), its feasible stationary laws are precisely \(\lambda\otimes h\), where \(h\) is Haar probability on the periodic phase and \(\lambda\) is supported on the admitted witness tapes. As reference use fair-coin measure for the witness tape and the same Haar phase, with visible tape fixed at \(x\). Under unary decoding \(0^{y_0}1\,0^{y_1}1\cdots\), the fair-coin measure has digit distribution \(r(k)=2^{-k-1}\), independently across digits. Tapes with finitely many delimiters have zero reference mass. Write \(\rho\) for this geometric product measure on Baire space and \(A\) for the closed admitted branch set. [Stationary witness systems](StationaryWitnesses.md)

Relative entropy on the product equals relative entropy of the witness marginal, since its phase law already equals the reference phase law. A finite-entropy admissible stationary law exists exactly when \(\rho(A)>0\). If this mass is zero, a measure supported on \(A\) is singular to the reference. If the mass is positive, the minimum and its unique optimizer are
\[
 \min_{\lambda(A)=1}D_2(\lambda\Vert\rho)=-\log_2\rho(A),
 \qquad \lambda_*=\rho(\,\cdot\mid A).
\]
Indeed for every admissible law absolutely continuous with respect to \(\rho\), changing the reference to \(\rho(\cdot\mid A)\) subtracts the constant \(-\log_2\rho(A)\) from its entropy. Nonnegativity, with equality only for the reference, proves the assertion.

For negative names of closed \(A\), the threshold for a fixed rational budget \(B\) is \(\rho(A)\ge 2^{-B}\), a co-c.e. test because \(\rho(A)\) is upper semicomputable. It is sharp even with a known branch: keep a designated singleton and include all other branches exactly when an input stream stays zero. If any \(1\) is found, remove the complement of the singleton using its computable open name. Finite-entropy feasibility is \(\Sigma^0_2\)-complete, still with a known branch: keep one designated singleton in \([0]\) and include the whole cylinder \([i+1]\) exactly when no new element is enumerated in \(W_e\) after stage \(i\). A negative name can discard a cylinder as soon as a contrary enumeration event occurs. The set has positive mass exactly when \(W_e\) is finite.

On the positive-mass promise, computing the stationary minimizer has degree \(\lim\). For the upper bound, one \(\lim\) call computes \(\rho(A)\) and its cylinder intersections from their upper approximations. Divide to obtain the conditional cylinder masses and append the uniform phase. For the lower bound, include the whole cylinder \([0]\) and put the optional cylinder \([i+1]\) in \(A\) when stream \(i\) stays zero. Positive conditional mass of that cylinder detects the all-zero case, and the original stream detects the alternative. This recovers parallel \(\mathrm{LPO}\). Thus the countable reversible and compact stationary settings both admit an exact information-budget hierarchy, with different criteria for finite information.
