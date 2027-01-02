# A finite universal metric for the bidirected cut gap at prescribed terminal count

For $r\ge2$ let $\Gamma_r$ be the supremum of $\mathrm{OPT}/\mathrm{BCR}$ over finite metric Steiner tree instances with **at most** $r$ terminals, at least two, and arbitrarily many other points. We prove an effective reduction to one finite rational metric for each $r$ and each prescribed accuracy. There is no hypothesis on the number of Steiner points in the initial instance or the smallest positive edge cost.

The coordinate set consists of the $D=2^r-1$ nonempty subsets of $[r]$. Define
$$
 P=\{x\in[0,1]^D:x_{A\cup B}\le x_A+x_B
                 \text{ for all nonempty } A,B\subseteq[r]\}.
$$
Use the maximum norm. Put $P_m=P\cap(m^{-1}\mathbb Z)^D$. A placement consists of $r$ points $a_i\in P_m$ with
$$
            (a_i)_{\{i\}}=0,\qquad (a_i)_{[r]}=1.
$$
Labels can coincide. Compute the minimum $\beta_{r,m}$ of the bidirected cut LP value on $P_m$ over these placements, with the placed points as terminals and $a_1$ as root. Coincident labels represent one terminal.

**Theorem.** For rational $0<\epsilon\le1$ and integer $m\ge 10^4 D r/\epsilon^2$,
$$
               \frac1{\beta_{r,m}}\ \le\ \Gamma_r\
               \le\ \frac1{\beta_{r,m}}+\epsilon .
$$
In particular a gap within $\epsilon$ of the supremum is witnessed on a metric with at most $(m+1)^D$ points and distances in $m^{-1}\mathbb Z\cap[0,1]$. The prescription uses only rational linear programs. It supplies a uniform error bound with the number of terminals fixed, rather than just a lower-bound search over small instances.

The unrestricted question [ProofAtlas 474](https://www.proofatlas.ai/open-problems/#problem-integrality-gap-of-the-bidirected-cut-relaxation-for-steiner-tree) asks for $\sup_r\Gamma_r$. This theorem removes the unbounded number of nonterminals at each $r$. It supplies no uniform cutoff on $r$ and does not settle the unrestricted question. See [Paschmanns and Traub](https://arxiv.org/abs/2602.19879) for unrestricted bounds.

## 1. Certificates for Steiner cost

Every placement has Steiner cost at least one. Indeed, root a tree at $a_1$ and add separate zero-length leaf labels for coincident or internal terminals. Remove any unlabeled twigs. For each vertex $v$ carrying point $x$ let $A$ be the nonempty set of descendant labels, including any label at $v$. The coordinate $x_A$ is bounded above by the cost of the subtree below $v$. At a labelled leaf this is the singleton condition. To pass an edge use the maximum norm bound on the difference of the relevant coordinate. To merge child subtrees use the defining inequality of $P$. The claim at the root gives $1\le\mathrm{cost}$. In particular not all labels coincide.

Conversely, take any finite metric $X$ with distinct terminals, and label them surjectively by $t_1,\ldots,t_r$, repeating labels as needed and using $t_1$ as root. Scale to Steiner cost one. For each $v\in X$ and nonempty $A$ let
$$
  x_A(v)=\min\{1,\ \text{minimum cost of connecting }v
                              \text{ and all }t_i,\ i\in A\}.
$$
Unions of connected trees through $v$ prove subadditivity, which truncation preserves. Adjoining the edge between two possible choices for $v$ proves that $x:X\to P$ is 1-Lipschitz. The terminal constraints hold exactly. Round each coordinate up to the next multiple of $1/m$, leaving grid values fixed. This preserves $P$ by subadditivity of ceiling and gives placements $a_i$ within $1/m$ of $x(t_i)$. In particular $P_m$ admits a placement.

## 2. Metric form of the relaxation

Place a directed arc both ways on each pair of points, with the original metric as cost in either direction. The bidirected cut LP pays for capacities requiring that each cut containing a terminal and missing the root has outgoing capacity at least one. Equivalently each terminal can send one unit individually to the root in these capacities, by max-flow min-cut. Repeated labels impose duplicate demands which use the same capacities separately. A demand at the root uses zero flow.

On $E=\mathbb R^{r-1}$, indexed by $i=2,\ldots,r$, use the norm
$$
 \|z\|_E=\max\{\sum_i(z_i)_+,\sum_i(-z_i)_+\}.
$$
For any finite metric the dual of the flow LP is
$$
 \mathrm{BCR}
  =\max_{F: \operatorname{Lip}(F)\le1}
         \sum_{i=2}^r\big(F_i(t_i)-F_i(t_1)\big),                 \tag{1}
$$
where $F$ takes values in $E$. In fact flow conservation gives one potential per demand. The price assigned to demand $i$ on arc $uv$ must be nonnegative and at least $F_i(u)-F_i(v)$, with sum at most the arc cost. Eliminating prices in both directions yields exactly this norm bound. Notice $\|z\|_\infty\le\|z\|_E$.

For later use, every instance satisfies $\mathrm{OPT}\le2\,\mathrm{BCR}$. For a short proof, put a directed capacity solution on undirected edges by summing the two directions. Each cut separating terminals has capacity at least one. Grow an undirected cut dual starting with singleton components, increasing equally on each current component containing terminals until all terminals are together. Whenever a tight edge joins components, merge them along that edge, also processing ties. An edge price is the sum of the dual variables on cuts it crosses and must be at most its length. Until termination a finite next event exists by connectedness. Prune the resulting forest to the minimal subtree containing the terminals. Each retained edge is tight. At any stage the nonempty intersections of the final tree with the current components are connected, since the components are subtrees of the same final forest. Contract them. Inactive vertices of this contracted tree have degree at least two by minimality. The degree sum of the active vertices is therefore at most twice their number. Integrating the rate of increase of the sum of prices on retained edges proves the stated factor by weak duality.

## 3. A dimension-dependent rounding estimate

The ceiling map itself need not have bounded Lipschitz constant. Bounding its error separately on every arc would force dependence on the number of auxiliary points. Instead we smooth dual potentials.

Let $0<\alpha<1$, $z=(1/2,\ldots,1/2)$ and $\rho=\alpha/8$. The cube $z+[-1/8,1/8]^D$ lies in $P$ since $5/8<2(3/8)$. Hence for $x\in P$ the cube of radius $\rho$ about $c(x)=(1-\alpha)x+\alpha z$ lies in $P$ by convexity. Given any 1-Lipschitz $F:P_m\to E$, define $J(u)=F(\lceil mu\rceil/m)$ coordinatewise on $P$ and set
$$
  G(x)=\frac{1}{(2\rho)^D}\int_{[-\rho,\rho]^D} J(c(x)+u)\,du .
$$
For any $a\in P_m$ within $1/m$ of $x$, the triangle inequality gives
$$
        \|G(x)-F(a)\|_E\le \alpha+2/m.                         \tag{2}
$$
We claim
$$
                 \operatorname{Lip}(G)\le 1+\frac{D}{m\rho}.  \tag{3}
$$
To prove this, compare cubes at two centers separated by $h v$ with $h>0$ and $\|v\|_\infty=1$. Slice parallel to $v$. A line crossing the original cube in an interval of parameter length $L$ crosses the translated cube in the shifted interval. For any two arguments,
$$
            \|J(u)-J(u')\|_E\le\|u-u'\|_\infty+2/m .
$$
In the difference of integrals cancel the overlap on this line. The remaining pieces of length $\min(h,L)$ correspond by translation through $\max(h,L)v$. Thus the norm of their difference in parameter measure is at most
$$
       \min(h,L)\big(\max(h,L)+2/m\big)\le h(L+2/m).
$$
In these line coordinates use transverse measure equal to Euclidean projection measure times $|v|_2$, so integrating $L$ gives volume. The transverse measure of lines meeting the cube is at most $(2\rho)^{D-1}\sum_j |v_j|$, by projecting the entry faces with the normal cosine factor. Dividing the integrated inequality by volume yields the claim since the centers themselves vary with Lipschitz constant $1-\alpha$. This proof works for arbitrary finite-dimensional normed targets.

## 4. Both inequalities

Take a normalized instance $X$ as in §1, with relaxation value $B$ and rounded placement $a_i$. Choose $F$ from (1) maximizing the objective at this placement on $P_m$. Evaluate $G$ on $x(X)$ and use (3) in the dual formula for $X$. By (2),
$$
     \beta_{r,m}\le \mathrm{BCR}(P_m,(a_i))
       \le\left(1+\frac{8D}{m\alpha}\right)B
                            +2(r-1)(\alpha+2/m).
$$
Write $\beta=1/\Gamma_r$, the infimum of these normalized $B$. We have $1/2\le\beta\le1$ by §2 and feasibility of orienting any Steiner tree to the root. A minimizing placement for $\beta_{r,m}$ has integral cost at least one by §1, giving $\beta\le\beta_{r,m}$. Taking the infimum on the right now yields
$$
 0\le\Gamma_r-\frac{1}{\beta_{r,m}}
     \le4\left(\frac{8D}{m\alpha}+2r(\alpha+2/m)\right).
$$
Use $\alpha=\epsilon/(32r)$ and the stated lower bound on $m$. The first contribution is at most $1024\epsilon/10^4$, the second $\epsilon/4+16\epsilon/10^4$, proving the theorem.
