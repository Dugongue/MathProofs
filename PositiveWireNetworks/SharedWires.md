# Shared labels for positive wire networks

A routing can use a common label to supply parts of several independent messages. A general nonnegative tensor contraction can also condition on local events of arbitrarily small probability. We determine the asymptotic cost of the common label even with this extra freedom, for planar supplies with demand endpoints on one face. The answer involves maximum **total** multiflow with individual upper bounds. We also prove exponential loss of overlap below the threshold and an exact finite formula for a square with variable edge budgets.

## Model and theorem

Fix a finite undirected graph $G=(V,E)$, integral bit capacities $c_e\ge0$, and a list of pairs of distinct vertices $(s_i,t_i)$ with integral demands $d_i\ge0$. Repetitions are allowed. Write $D=\sum_i d_i$. All logarithms are base two. In a block of length $n\ge1$ the local output $x_v$ consists of one word of $nd_i$ bits for each incidence of a demand at $v$. The target $T_n(x)$ is one if the two copies of each word agree and zero otherwise. Its normalization $P_n=2^{-nD}T_n$ is a probability distribution.

One branch has the form
$$
 Q_j(x)=\sum_z\prod_{v\in V} f_{vj}(x_v,z_{\partial v}),
 \qquad f_{vj}\ge 0,
$$
where $z_e$ ranges over $nc_e$ bits and $\partial v$ denotes the incident edges. Factors can be arbitrary real nonnegative arrays. A common label of size $K$ gives the sum of $K$ branches. Equivalently one adjoins a $K$-valued diagonal tensor shared by all vertices before applying arbitrary nonnegative local maps. There is no requirement of local stochastic normalization.

For $U\subseteq V$ let $I(U)$ be the list of demands crossing the cut and $c(U)$ the sum of the capacities crossing it. Define
$$
 F=\max\left\{\sum_i y_i : \ 0\le y_i\le d_i,\quad
 \sum_{i\in I(U)}y_i\le c(U)\quad\text{for every }U\right\},
 \qquad B=D-F.
$$
Assume $V$ is nonempty.

**Theorem.** Every exact representation of $T_n$ satisfies $\log K\ge nB$. This bound remains valid with any nonzero finite nonnegative tensor as an exactly returned catalyst, of unrestricted size. If $G$ is planar with all demand endpoints on one face, then without a catalyst
$$
 nB\le\log K_{\min}(n)\le nB+O(1),
$$
and equality holds on every multiple of a fixed positive integer. The upper bound uses only zero-one local factors. The same conclusion holds for any instance where a maximizing vector is fractionally routable.

For any graph and any $K$-branch probability distribution $Q$ on the outputs let
$$
 o(P_n,Q)=\sum_x\min(P_n(x),Q(x))=1-\|P_n-Q\|_{\rm TV}.
$$
Writing $r$ for the number of demands, we have
$$
 o(P_n,Q)\le 2^{-\max(0,nB-\log K)/(1+r)} .
$$
This last assertion uses no auxiliary catalyst. A sharper denominator from a cut cover is given below.

## Exact lower bound

Fix a nonzero branch. Its support is contained in the valid outputs by positivity. For each supported output choose any internal assignment with positive product. If two assignments agree on the edges crossing a cut, take the factors and internal edges on one side from the first and on the other side from the second. This gives a positive product, so the two outputs must already agree on every demand crossing that cut. Consequently the projection of the supported words onto $I(U)$ has size at most $2^{nc(U)}$.

Put the uniform distribution on the distinct valid word tuples supported by this branch. Order the demands once and put $h_i=H(X_i\mid X_1,\ldots,X_{i-1})$ for their word entropies. For every subset $J$ the chain rule and conditioning give
$$
 \sum_{i\in J}h_i\le H(X_J).
$$
Taking the cut projections shows that $h/n$ is feasible simultaneously for all cuts. Thus the support has size at most $2^{nF}$. The $K$ supports cover $2^{nD}$ words. This proves the bound, also when positive weights on valid outputs are arbitrary. Keeping all the conditional entropies at once is important. With three vertices, no supply edges and one bit requested on every pair, no single cut sees more than two bits, but all three bits must be shared.

For the catalytic version, at each vertex allow the map to receive a local leg of a nonzero auxiliary array $C$ and output a new such leg. Require the full output to be $T_n\boxtimes C$, with corresponding legs grouped. For fixed $n$ repeat the maps in series $m$ times with fresh supplies, feeding the returned legs to the next use. Expanding the initial $C$ into $L$ nonnegative product terms, and summing the final auxiliary legs and dividing out their positive total, gives a representation of $T_{mn}$ with at most $LK^m$ branches. Indeed all intermediate auxiliary indices are summed locally, and the $m$ independent supply indices on each edge form its longer word. Letting $m$ tend to infinity at fixed $C$ proves the claim. This order of limits allows $C$ to depend on $n$.

## Attainment

The [Okamura–Seymour theorem](https://doi.org/10.1016/S0095-8956(81)80012-3) gives a fractional path routing for the optimal demands $y_i$ in the planar case stated above. For any instance admitting a routable optimum, choose a rational such routing by rationality of the bounded path polytope on simple paths. Take a common denominator $m$.

At length $m$ reserve a distinct bit coordinate on every traversed edge for each path unit. Propagate that bit using equality tests at internal vertices and identify the two ends with the corresponding bits of the demand. Fix every unused supply bit to zero. Assign the $mB$ remaining demand bits using one branch for each assignment, checking them at both ends. Each valid output has a unique branch and unique internal assignment, and no invalid output is accepted. This uses only indicator factors. Concatenation gives the claim at multiples of $m$. At length $n=qm+s$, $0\le s<m$, share all bits in the final $s$ positions for a total cost $qmB+sD=nB+sF$.

## Exponential overlap bound

Suppose $o=o(P_n,Q)>0$, put $a=\log(1/o)$ and let $R(x)=\min(P_n(x),Q(x))/o$. Under $R$ every output is valid, so it is equivalent to the tuple $X$ of once-counted demand words. Its entropy is at least $nD-a$ by the largest atom bound.

Lift $Q$ to include the branch $J$ and all supply indices $Z$, using the summands in the model as joint probabilities. Lift $R$ by the same conditional law of these hidden variables given the output. The relative entropy of the lifted laws is at most $a$, since their density ratio is bounded by $1/o$.

Fix a cut and let $W$ be the branch and the indices on crossing edges. Under the lifted $Q$, outputs on the two sides are conditionally independent given $W$, by factorization. Under $R$ their conditional mutual information is at most $a$. Indeed the relative entropy on the two sides and $W$ decomposes into that conditional mutual information, the divergence of the $W$ marginals and the two conditional marginal divergences. Projection does not increase divergence. Both sides recover the same crossing tuple under $R$, hence
$$
 H_R(X_{I(U)}\mid W)\le a,\qquad
 H_R(X_{I(U)}\mid J)\le nc(U)+a.
$$
Now $h_i=H_R(X_i\mid J,X_1,\ldots,X_{i-1})$ satisfies the caps $nd_i$ and the cut constraints with additive slack $a$. Also
$$
 nD-a-\log K\le H_R(X\mid J)=\sum_i h_i.
$$
Replacing each $h_i$ by $(h_i-a)_+$ restores feasibility at scale $n$, since each violated cut loses at least $a$. This proves the stated bound.

More precisely take any nonnegative numbers $\lambda_U,\eta_i$ with
$\eta_i+\sum_{U : \ i\in I(U)}\lambda_U\ge1$ for each $i$. Summing the relaxed constraints gives
$$
 (1+\sum_U\lambda_U)a\ \ge\
 n\left(D-\sum_U\lambda_U c(U)-\sum_i\eta_i d_i\right)-\log K .
$$
For dual optimal prices the parenthesized expression is $B$. In particular when one cut alone certifies the deficit, the denominator is two. This is sharp already for one demand, no edges, and $K=2^k$ with $0\le k\le nd_1$ and $nd_1-k$ even. Share $k$ uniform bits, choose the next $(nd_1-k)/2$ bits independently and uniformly at both ends and fix the rest to zero. Every agreed tuple in this construction has probability $2^{-nd_1}$, and the overlap is $2^{-(nd_1-k)/2}$.

## Rigidity at saturation

Take a square of supply alphabets $A,B,C,D'$ in cyclic order. Write $a,b,c,d$ for their cardinalities. The vertices between $A,B$ and $C,D'$ request the same symbol $y$ from an alphabet of size $N$. The other two vertices request the same symbol $x$ from an alphabet of size $M$. Assume
$$
 ac=bd=MN.
$$
Then a single nonnegative branch represents the equality target if and only if there are positive integers $p,q,r,s$ satisfying
$$
 a=pr,\qquad b=ps,\qquad c=qs,\qquad d=qr,\qquad M=pq,\qquad N=rs.
$$

Indeed distinct outputs need distinct opposite-edge pairs by splicing, for either choice of opposite edges. Equality of the sizes shows that every such pair has exactly one possible output and each output uses just one such pair. Consequently the positive configurations, ignoring their weights, correspond bijectively to the outputs, to $A\times C$ and to $B\times D'$. For each vertex the local output at any used pair of indices is unique, since changing it alone would violate equality.

For $\alpha\in A$ let the symbols adjacent to it in $B,D'$ be those occurring with it in a positive configuration. Every combination of two such neighbors occurs with $\alpha$. In fact the neighbors, being opposite, occur in a configuration together. Replace its $A$ index by $\alpha$ and use the local outputs witnessing the two adjacencies. All factors are positive, so this is a valid configuration. Distinct neighbor pairs give distinct outputs. The $x$ symbol depends only on the $D'$ neighbor and the $y$ symbol only on the $B$ neighbor. Thus the outputs using $\alpha$ form a rectangle $X_\alpha\times Y_\alpha$ of area $c$. The same argument applies cyclically to each edge index.

For adjacent $\alpha,\beta$ in $A,B$, the possible $x$ symbols with that adjacency are all of $X_\alpha$ by the independence of the two neighbor choices, and also all of $X_\beta$. Thus $X_\alpha=X_\beta$. Likewise $Y_\beta=Y_\gamma$ for adjacent indices in $B,C$, with the corresponding equalities around the square. Every $\alpha,\gamma$ occurs together. Taking the area of the intervening $\beta$ rectangle gives
$$
 |X_\alpha|\,|Y_\gamma|=d
 \quad\text{for all }\alpha,\gamma.
$$
Hence these sizes are constant. The rectangle areas and adjacency equalities now give constant size pairs $(q,s),(q,r),(p,r),(p,s)$ for the four edge families respectively. Their areas give the claimed edge sizes.

For each $x$ there are $N/s$ indices $\alpha$ whose rectangle contains it in its first projection, because the $A$ rectangles partition the outputs. For fixed $\gamma$, each $\alpha$ rectangle intersects the $\gamma$ rectangle in exactly one output. Summing the first-projection intersection sizes over $\alpha$ gives $pN/s=a=pr$. Thus $N=rs$, and $M=pq$ follows. Conversely split $x$ into factors of sizes $p,q$ and $y$ into factors of sizes $r,s$. Carry the $p$ factor along $A,B$, the $q$ factor along $C,D'$, the $r$ factor along $D',A$, and the $s$ factor along $B,C$. Equality checks give a unique realization. This proves the criterion.

## Two crossing wires

Place four vertices in cyclic order. Request $n$ bits between each opposite pair. A branch may now choose its own nonnegative integer widths $a,b,a,b$ in cyclic order, subject to $a+b\le L$. Write $t=\min(n,\lfloor L/2\rfloor)$. Then
$$
 K_{\min}=
 \begin{cases}
 2 & \text{if }L=2n\text{ and }n\text{ is odd},\\
 2^{2(n-t)} & \text{otherwise}.
 \end{cases}
$$

Indeed either pair of opposite edges separates both demands, so a branch covers at most $2^{2\min(a,b)}\le 2^{2t}$ tuples when $t<n$. For $t=n$ the trivial bound suffices. For attainment set all four widths to $t$. Send $u$ bits of one demand and $v$ bits of the other, with $u+v=2t$ and both even, routing half of each in each direction. Every edge carries exactly $t$ bits. Use $u=v=t$ if $t$ is even and $u=t-1,v=t+1$ if $t$ is odd and $t<n$. Share the remaining bits by the label. When $t=n$ is odd use $u=n-1,v=n$, splitting the latter as evenly as possible. Every edge load is at most $n$, leaving one bit to be shared.

For odd $n$ and $L\ge 2n+1$, split each demand into path loads $(n+1)/2,(n-1)/2$. Choose the two larger paths to meet on the first edge. The loads around the square are then $n+1,n,n-1,n$, so widths $n+1,n,n+1,n$ suffice with one branch. Finally if $L=2n$ and one branch works, both widths must be $n$ by the two cuts. Apply the saturation criterion with all four sizes and both request sizes equal to $2^n$. Its equations give $r=s$ and $r^2=2^n$, impossible for odd $n$.

Even when widths vary between branches the overlap of any normalized output with the uniform target satisfies
$$
 o\le \min(1,\sqrt{K}\,2^{t-n}).
$$
For $t<n$ choose the cheaper separating cut as a function of $J$ and use the preceding relative entropy proof with that cut. Given $J$ one knows which outputs form each side and can order the two crossing words consistently. The crossing indices have conditional entropy at most $2t$, so $2n-a-\log K\le H_R(X\mid J)\le2t+a$. For $t=n$ the claim is automatic.

## Source and scope

The alternating widths are the two side matchings in the anonymous project *gln*, [ThinCycles](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Uncrossing/ThinCycles.lean). Its [network definition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Uncrossing/ChordMultigraphsNetwork.lean) counts edge assignments passing simultaneous local tests. Here the optimization includes arbitrary nonnegative factors and a shared label. All lower bounds rely on positivity. Signed superpositions and the valued-field hull operation there have different rules. No assertion about those costs or any arithmetic theorem is required. This is an informal proof.
