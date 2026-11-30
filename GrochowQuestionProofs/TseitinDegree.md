# Exact Geometric IPS degree for compressed Tseitin systems

We connect the geometric variant of the Ideal Proof System with MaxCut. This gives a family of Boolean systems with short geometric certificates where deciding their minimum degree is NP-complete. The models are those of Grochow and Pitassi, Appendix B. A certificate vanishes identically after substituting the axiom outputs and equals one at the origin. [Grochow and Pitassi](https://www.cs.toronto.edu/~toni/Papers/jacm-gp.pdf#page=50)

## Short certificates for inconsistent XOR systems

Encode each XOR equation by its standard CNF, with a clause for each falsifying assignment. Let $Y_v$ be the sum of these clause placeholders for equation $v$. On the axiom image it becomes that equation's multilinear violation indicator. Pick a set $J$ of equations with odd total right-hand side and each variable occurring an even number $m_e$ of times. This exists by linear algebra over $\mathbb F_2$ for every inconsistent XOR system. For characteristic different from two, on the axiom image
$$
1-2Y_v=(-1)^{\sigma_v}\prod_{e\text{ in equation }v}(1-2x_e),
\qquad
(1-2x_e)^2=1+4b_e,\qquad b_e=x_e^2-x_e.
$$
The first equality holds as a formal polynomial by uniqueness of multilinearization on the Boolean cube. Thus
$$
\frac12\left(\prod_{v\in J}(1-2Y_v)+\prod_e(1+4b_e)^{m_e/2}\right)
$$
has value zero on the image and one at the origin. Its circuit size is linear in the encoded CNF and Boolean axioms. In characteristic two, $1-\sum_{v\in J}Y_v$ works because each violation indicator is the corresponding affine linear polynomial in characteristic two. These certificates also apply when each $Y_v$ is itself a single axiom, the compressed encoding used below.

## Exact degree in the compressed encoding

Let $G=(V,E)$ be a nonempty connected loopless graph with an odd syndrome $\sigma$ on its vertices. The variable $x_e$ belongs to each endpoint equation. Use one compressed violation polynomial per vertex and one Boolean axiom per edge. For $A\subseteq V$ write $E(A)$ for edges with both endpoints in $A$. In characteristic different from two the minimum degree is
$$
\min_{A\subseteq V}\max\{\,|A|+|E(V\setminus A)|,\ |V\setminus A|+|E(A)|\,\}.
$$
In characteristic two the minimum is one by the construction above and the impossibility of a nonzero constant vanishing on the image.

For the degree proof work in affine coordinates $t_v=1-2Y_v$, $u_e=1+4b_e$ and $z_e=1-2x_e$. The invertible affine changes preserve total degree. On the image the map sends $t_v$ to $(-1)^{\sigma_v}\prod_{e\ni v}z_e$ and $u_e$ to $z_e^2$. Evaluation at the original origin becomes evaluation at all ones. Group the monomials of any certificate in $t,u$ by their common exponent after mapping to $z$, ignoring signs. Each group has signed coefficient sum zero. Since the certificate is nonzero at all ones, one group has nonzero unsigned coefficient sum. That group contains two monomials of opposite sign under substitution. Removing their common monomial factor cannot increase either degree. Write their exponent difference as $(k_v,l_e)$ with signed integers $k_v,l_e$. The shared image exponent gives
$$
k_v+k_w+2l_e=0\qquad(e=vw),
$$
and their opposite signs give $\sum_v \sigma_vk_v$ odd. By connectedness the parity of $k_v$ is constant, so every $k_v$ is odd.

Replace each $k_v$ by its sign, so it is now $+1$ or $-1$, and recompute $l_e=-(k_v+k_w)/2$. The magnitudes of all positive and negative exponents weakly decrease separately. In particular, when endpoint signs differ the new edge exponent is zero, and when they agree its sign agrees with the old edge exponent and its magnitude weakly decreases. If $A$ is the set of positive vertices, the new two monomial degrees are $|A|+|E(V\setminus A)|$ and $|V\setminus A|+|E(A)|$. This proves the lower bound. Conversely, for every $A$ the clipped pair maps to opposite signs in one fiber, so half the sum of the two monomials is a certificate. This proves the formula. Substitution of each compressed placeholder by a sum of clause placeholders gives the same degree upper bound in the standard CNF encoding. The lower bound proved here concerns the compressed encoding.

## Complexity even at maximum degree three

In any fixed characteristic different from two, the degree-threshold problem for this class is in NP by the cut certificate. For hardness, given a connected graph $G$ with $n$ vertices, $m$ edges and an unused degree-two port, join two copies by a bridge between corresponding ports, obtaining $H$. If the maximum cut of $G$ has size $M$, the maximum cut of $H$ is $2M+1$. For each $A$ in the formula for $H$, the maximum of its two quantities is at least their arithmetic mean, hence at least
$$
\frac{2n+(2m+1)-(2M+1)}2 = n+m-M.
$$
That value is attained by taking an optimal cut on the first copy and its color complement on the second. Both sides have $n$ vertices, the bridge crosses, and each side has $m-M$ internal edges. So the optimum degree determines $M$ exactly.

Start from MaxCut on simple cubic graphs. To create degree-two ports, replace an edge with a path of three edges. For any fixed endpoint colors, the attainable number of cut edges increases by exactly two. To connect multiple components in a chain, create adequate ports in each and use one bridge per neighboring pair. A bridge contributes exactly one to the optimum, since each component's cut can be complemented along the chain. Create a further unused port for doubling. These operations maintain maximum degree three, and all changes in the threshold are known. Hence deciding the minimum degree is NP-complete even for compressed equations of degree at most three with linear-size certificates. [Alimonti and Kann, cubic MaxCut](https://par.cse.nsysu.edu.tw/resource/paper/2016/160607/Some%20APX-completeness%20results%20for%20cubic%20graphs.pdf)
