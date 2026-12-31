# A single logarithm for projective and tracial graph colouring

## Result

For a finite nonempty graph $G$ on $N$ vertices, let $\xi_f(G)$ be complex projective rank and $\xi_{\rm tr}(G)$ tracial rank. With natural logarithms,

$$
\boxed{\quad \chi_q(G)\le 40\,\xi_f(G)\log(2N),\qquad
  \chi_{qc}(G)\le 40\,\xi_{\rm tr}(G)\log(2N).\quad}
$$

All colours are projections, with exact orthogonality. No bound on the dimension of an initial representation is assumed. The logarithmic upper bound holds also for the maximally entangled and entanglement-assisted chromatic numbers, with $\xi_f$ on the right, since a projective strategy is available to both.

The construction replaces a recursive division of the vertices by one completion. In two extra measurement slots we arrange a negative overlap between two copies of a residual space, but only at the first binary digit distinguishing the endpoints of an edge. This cancels the original overlap. A Fourier change of basis then gives simultaneous exact measurements. The signs and the choice of ordered slots are important.

## Conventions and parameters

In the matrix case let $M$ be a full complex matrix algebra with normalized trace $\tau$. In the tracial case allow any finite von Neumann algebra with faithful normal tracial state. A packing is a family of projections $P_v$ satisfying $P_vP_w=0$ on edges. Write $\xi$ for the infimum of $1/\min_v\tau(P_v)$ over such packings, in the model in question. In matrices one may trim the ranges to common rank. In the tracial model one may also trim to common trace after enlarging the algebra, by tensoring with a diffuse commutative probability space and multiplying by suitable indicator functions in its factor. A colouring with $c$ colours is a row of $c$ projections summing to the identity at each vertex, with same-colour products zero on edges. Its minimum cost is denoted by $\chi_q$ or $\chi_{qc}$ respectively. See [1,2] for these models.

An edgeless graph uses one colour. Otherwise discard isolated vertices, extending the final colouring by assigning them the identity in one colour. Keep $N$ and $\xi$ from the original graph. We have $2\le \xi\le N$. Set
$$
 t=\frac{1}{2\xi},\qquad h=\lceil 2/t\rceil,\qquad
 L=\lceil\log_2 N\rceil,\qquad m=\lceil 8t^{-1}\log(2N)\rceil.
$$
Choose a packing with $\tau(P_v)\ge t$. Every remaining vertex has a neighbour, so $\tau(P_v)\le 1-t$. Assign distinct binary strings of length $L$ to the vertices. Define
$$
 J=h(2^L-1+NL),\qquad
 \ell=\lceil t^{-1}\log(N(1+4m^2J))\rceil .
$$
We prove the stronger bound $\chi\le \ell+3+hL$.

Tensor products have the product trace and are spatial in the von Neumann case. We shall use the following two facts.

* The trace of a join of projections is at most the sum of their traces, by polar decomposition of $(1-P)Q$ for two projections and induction.
* We can work in a finite factor in each model, where a projection can be moved by partial isometry into any projection of at least its trace. In a finite factor a maximal orthogonal family of matching partial isometries leaves at most one nonzero remainder, since any two nonzero projections have a nonzero corner between them. Trace then gives the assertion. A trace-preserving factor enlargement for the tracial model is recalled at the end.

## A common compression

In $M^{\otimes m}$ write $P_{vj}$ for $P_v$ in slot $j$. For each $v$ the trace distribution of $\sum_j P_{vj}$ is binomial with success probability $\tau(P_v)$. The trace of the spectral projection below $mt/2$ is at most $e^{-mt/8}$. Indeed, exponential Markov with the factor $2^{-\sum_j P_{vj}}$ bounds it by
$$
 2^{mt/2}(1-\tau(P_v)/2)^m
 \le \exp\big(-(1-\log 2)mt/2\big)\le e^{-mt/8}.
$$
The intersection $B$ of all the complementary good spectral projections has trace at least $1/2$. No commutation between vertices is required.

In $A=M_m(\mathbb C)\otimes M^{\otimes m}$ put
$$
 F_v=\operatorname{diag}(P_{v1},\ldots,P_{vm}),\qquad
 Q=uu^*\otimes B,\qquad u=m^{-1/2}(1,\ldots,1)^{\mathsf T}.
$$
Then $F_v$ is again a packing with unchanged traces, $\tau(Q)\ge1/(2m)$, and $QF_vQ\ge (t/2)Q$ by compression to the constant column. In the corner with identity $Q$ invert $QF_vQ$ and put
$$
 X_v=h^{-1/2} F_v Q (QF_vQ)^{-1}.
$$
Thus $F_v X_v=X_v=X_vQ$, $QX_v=h^{-1/2}Q$, and
$X_v^*X_v=h^{-1}(QF_vQ)^{-1}\le Q$.

In $A\otimes A$ consider the two success projections
$$
 A_v^0=F_v\otimes I,\qquad A_v^1=(I-F_v)\otimes F_v,
$$
and the contractions with initial support in $D=Q\otimes Q$
$$
 Y_v^0=X_v\otimes Q,\qquad Y_v^1=(I-F_v)Q\otimes X_v .
$$
Each $Y_v^a$ has range under $A_v^a$. For adjacent $v,w$ we have the exact identities
$$
 (Y_v^a)^*Y_w^a=0,\qquad (Y_v^a)^*Y_w^{1-a}=D/h .
 \tag{1}
$$
For the unequal bits $0,1$ the product is
$X_v^*(I-F_w)Q\otimes Q X_w=X_v^*Q\otimes Q X_w=D/h$.
The other order follows by adjoints. These identities explain the inverse compression and the order of the two slots. Also $\tau(D)\ge1/(4m^2)$ and $\tau(A_v^a)\ge t^2\ge 1/(4m^2)$.

## A small residual

In the trial factor $T=M^{\otimes\ell}$ form the first success projections
$$
 E_{vj}=\left(\prod_{k<j}(I-P_{vk})\right)P_{vj},\qquad
 Z_v=\prod_{k=1}^{\ell}(I-P_{vk}),\qquad Z=\bigvee_v Z_v .
$$
Here the slot notation refers to $T$. At a vertex these projections including $Z_v$ partition the identity. Same-slot successes on adjacent vertices are orthogonal. The join has trace
$$
 z=\tau(Z)\le N(1-t)^\ell\le (1+4m^2J)^{-1}.
 \tag{2}
$$

Work now in $T\otimes A\otimes A$, with an additional factor $M_J(\mathbb C)$ understood throughout for labelling. Begin with the two colours $I\otimes A_v^a$ and the $\ell$ colours $E_{vj}\otimes H_v$ where
$H_v=I-A_v^0-A_v^1=(I-F_v)\otimes(I-F_v)$.
Their sum is $I-R_v$ with $R_v=Z_v\otimes H_v$. They satisfy every edge condition. Write $S=Z\otimes I$ so that $R_v\le S$ for all $v$.

## Orthogonal copies and cancellation

For every $i\in\{1,\ldots,L\}$ and $k\in\{1,\ldots,h\}$ reserve one label for each binary prefix $p$ of length $i-1$ and one private label for each vertex $v$. This uses at most $J$ labels. Write $e_{ikp}$ and $f_{ikv}$ for the corresponding mutually orthogonal rank-one diagonal projections on the last factor. A prefix label and a private label always differ.

For each prefix label take a partial isometry $U_{ikp}$ with initial projection $S$ and final projection under
$$
 (I-Z)\otimes D\otimes e_{ikp}.
$$
For each private label take a partial isometry $V_{ikv}$ with initial projection $S$ and final projection under
$$
 (I-Z)\otimes A_v^{a_i(v)}\otimes f_{ikv},
$$
where $a_i(v)$ is the $i$th bit. Each target has trace at least $(1-z)/(4m^2J)\ge z$ by (2). These choices therefore exist by comparison in the full tensor product factor. In this display and below $S$ and $R_v$ act as the identity on the label factor.

Write $p_i(v)$ for the prefix before position $i$. For each pair $i,k$ define
$$
 C_{v,ik}=(-1)^{a_i(v)}
  (I\otimes Y_v^{a_i(v)}\otimes I)U_{ik,p_i(v)} R_v ,
 \qquad
 W_{v,ik}=C_{v,ik}+V_{ikv}(R_v-C_{v,ik}^*C_{v,ik})^{1/2}.
$$
The square root is defined since $C_{v,ik}$ is a contraction on $R_v$ and zero on its complement. The square root has range under $R_v\le S$. The two summands in $W_{v,ik}$ have orthogonal labels. Hence
$$
 W_{v,ik}^*W_{v,ik}=R_v,\qquad
 W_{v,ik}W_{v,ik}^*\le I\otimes A_v^{a_i(v)}\otimes I .
$$
Their final projections are orthogonal to $S$ and those for distinct pairs $i,k$ are mutually orthogonal even across vertices.

For adjacent $v,w$ let $i_*$ be the first differing bit. Distinct vertices never share a private label. If $i<i_*$ the bits agree, giving zero by (1). If $i>i_*$ the prefixes differ, so the labels force zero. At $i=i_*$ the prefix is shared and the signs are opposite. For the common $U=U_{ik,p_i(v)}$,
$$
 W_{v,ik}^*W_{w,ik}
   =-R_v U^*(I\otimes D\otimes I) U R_w/h
   =-R_vR_w/h .
$$
Consequently
$$
 R_v R_w + \sum_{i,k}W_{v,ik}^*W_{w,ik}=0 .
 \tag{3}
$$
This is an operator identity even when the original residual spaces meet.

## Completion

Put $b=1+hL$. Enumerate the maps $W_{v,ik}$ as $W_{v,j}$, $1\le j<b$, in the same order at every vertex. Adjoin $W_{v,0}=R_v$. With $\omega=\exp(2\pi\mathrm i/b)$ define
$$
 T_{v,c}=b^{-1/2}\sum_{j=0}^{b-1}\omega^{cj} W_{v,j},
 \qquad 0\le c<b .
$$
At a fixed vertex $T_{v,c}^*T_{v,c'}=\mathbf 1_{c=c'}R_v$, by orthogonality of the ranges and the Fourier identity. Thus the $T_{v,c}T_{v,c}^*$ are orthogonal projections whose sum is $R_v+\sum_{j\ge1}W_{v,j}W_{v,j}^*$. Across an edge, terms with different $j$ vanish by the labels and the separation from $S$, and those with equal $j$ cancel by (3). Hence $T_{v,c}^*T_{w,c}=0$.

Subtract each $W_{v,ik}W_{v,ik}^*$ from the original colour $I\otimes A_v^{a_i(v)}\otimes I$. This leaves projections, still satisfying the edge rules since they have only decreased. Adjoin the $b$ new projections. At each vertex their sum restores exactly what was subtracted and fills $R_v$. This proves the asserted bound $\ell+3+hL$.

For the displayed constant use $m\le17N^2$, $h\le5\xi$, $L\le N$, $2^L\le2N$, and $J\le10N^3$ for $N\ge2$. Then $N(1+4m^2J)\le(2N)^{14}$, so $\ell\le28\xi\log(2N)+1$. Also $hL\le 5\xi\log(2N)/\log 2$. These bounds imply the claim.

## Consequences

For the disjunctive product, adjacency means adjacency in at least one coordinate. Tensoring packings gives $\xi(G^{\vee n})\le\xi(G)^n$. The converse follows by taking, for each first letter $v$, the join $B_v$ of all projections over that letter. These joins pack $G$. If the minimum trace of the product packing is $u>0$, the remaining coordinates pack their graph in the corner under $B_v$ with minimum normalized trace at least $u/\tau(B_v)$. Thus $\tau(B_v)\ge u\,\xi(G^{\vee(n-1)})$. Iteration proves equality. A colouring gives a packing of minimum trace $1/c$ by taking the direct sum of its $c$ entries at each vertex and normalizing the trace on the block sum. Therefore, for either corresponding pair of parameters,
$$
 1\le \frac{\chi(G^{\vee n})}{\xi(G)^n}
 \le 40(\log 2+n\log N).
$$
The loss in the integer colouring cost is at most linear in blocklength. No assertion of a bounded loss or sharp leading constant is needed.

The argument also gives a density-sensitive completion. If a graph contains a packing with minimum trace $t>0$ and its residual projection $Z$ after $\ell$ trials satisfies (2), one may use those trials directly, regardless of the union bound. The construction needs only the joint span estimate and the common compression. For the two-slot trace estimate remove isolated vertices as above.

## Factor enlargement in the tracial case

For completeness embed $M$ in slot zero of the bilateral tensor product
$D_0=\overline{\bigotimes}_{j\in\mathbb Z}(M\,\overline\otimes\,M_2(\mathbb C))$
with the product trace. Let $\sigma$ shift the slots. In the tracial crossed product $B_0=D_0\rtimes_\sigma\mathbb Z$ the trace takes the trace of the constant Fourier coefficient. The regular representation gives a faithful normal trace and orthogonal decomposition $L^2(B_0)=\bigoplus_j L^2(D_0) u^j$ with $u x u^*=\sigma(x)$ [3]. A central element has coefficients $a_j$ satisfying $xa_j=a_j\sigma^j(x)$ for $x\in D_0$. For $j\ne0$ approximate $a_j$ in trace two-norm by a finite tensor sum $a$. Choose a trace-zero self-adjoint unitary $x$ in a matrix slot so far out that both this slot and its $j$-translate avoid the support of $a$. Then
$\sqrt2\|a\|_2=\|xa-a\sigma^j(x)\|_2\le2\|a-a_j\|_2$,
forcing $a_j=0$. The remaining coefficient $a_0$ is shift invariant. Product trace gives $\tau(x\sigma^n(y))\to\tau(x)\tau(y)$ for finite tensor sums and hence by two-norm approximation for $x,y\in D_0$. Taking $x=a_0^*,y=a_0$ shows that $a_0$ is scalar. Thus $B_0$ is a finite factor. We may replace $M$ by this factor before any of the constructions. Finite spatial tensor products of factors are factors. No such enlargement is needed for matrix packings.

## References and scope

1. L. Mančinska and D. E. Roberson, *Graph Homomorphisms for Quantum Players*. [Preprint](https://arxiv.org/abs/1212.1724).
2. V. I. Paulsen, S. Severini, D. Stahlke, I. G. Todorov and A. Winter, *Estimating quantum chromatic numbers*, Journal of Functional Analysis 270 (2016), 2188–2222. [Preprint](https://arxiv.org/abs/1407.6918).
3. M. Takesaki, *Theory of Operator Algebras II*, Encyclopaedia of Mathematical Sciences 125, Springer, 2003, Chapter X.

The ordered-slot construction and the square-root correction take inspiration from two different problems. An Ju, [*Symmetry, ordered words and arithmetic at scalar saturation of multiplication tensors*](https://hexagonmath.org/2612.13386v1), uses ordered slots to constrain which cross terms survive. Y. Sultan Abylkairov, [*Four mutually unbiased qutrit bases are maximally incompatible under arbitrary noise*](https://github.com/OpenRSI-Foundation/physics-commons/issues/11558), uses positive Gram terms to implement measurement constraints. Neither specific theorem nor a numerical certificate is an input here.
