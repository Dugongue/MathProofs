# Sparse sections of special-linear orbit closures

Work over $\mathbb C$. An orbit closure carries its reduced structure. A section below is **scheme-theoretic**. We substitute into all polynomials of the vanishing ideal, keeping the resulting ideal before taking radicals. All actions on forms are by invertible substitution, with either one common map or a separate map per slot.

## The determinant tests

Let $B$ be an $m$ by $m$ matrix, $m\ge 4$, and let $\delta=\det B$. Use scalar coordinates $a,b$ and column coordinates $u,v$ of length $m$. Consider the cyclic tensor and the cubic

$$
T_B=a_1a_2a_3+\sum_{\rm cyc}a_1u_2^{\mathsf T}Bv_3,
\qquad
F_B=a^3+a^2b+b^3+a u^{\mathsf T}Bv .
$$

In each case take the orbit closure of the object for $B=I$. On the open set $\delta\ne0$ the pulled-back ideal in $\mathbb C[B_{ij},1/\delta]$ is as follows.

| Object | Acting group | Dimension condition | Ideal |
|---|---|---|---|
| Cyclic tensor | diagonal $\mathrm{SL}_{2m+1}$ | $m\equiv1\pmod 3$ | $(\delta-1)$ |
| Cyclic tensor | independent $\mathrm{SL}_{2m+1}^3$ | any | $(\delta^3-1)$ |
| Irreducible cubic | $\mathrm{SL}_{2m+2}$ | $m\equiv2\pmod 3$ | $(\delta^2-1)$ |

Every object on this open set has a supplied ordinary equivalence. Replace $v$ by $Bv$ in the identity model. The tensors are concise, meaning contraction in any slot is injective, as follows directly from their coefficients. The cubics also use all variables since their first partial derivatives are linearly independent.

**Proof for the tensor.** In each slot the hyperplane $H=\{a=0\}$ consists precisely of the contractions of matrix rank at most two. Inside $H$ there are at most two rank-one terms. Outside $H$ the other two slots have a submatrix proportional to $B$ of rank $m$. Thus a substitution taking $T_I$ to $T_B$ has first coordinates $s_i a_i$. Evaluating with two inputs in $H$ shows that the restricted maps on $H$ preserve the two summands separately. Indeed the left and right kernels of $u_i^{\mathsf T}Bv_{i+1}$ are respectively the $v_i$ and $u_{i+1}$ summands. Write the blocks as $P_i,Q_i$. Indices are cyclic, and

$$
s_{i+2}P_i^{\mathsf T} Q_{i+1}=B.
$$

The images of the three scalar basis vectors have no components in $H$. Evaluating with just $u_i$ nonzero in one slot and scalar basis vectors in the others forces the $v_{i+1}$ component to vanish. Using $v_{i+1}$ instead forces the $u_i$ component to vanish. Hence $\prod_i s_i=1$.

For a common substitution, $s^3=1$ and its determinant is $s^{1-m}\delta$. For $m\equiv1\pmod3$ this is $\delta$, and the supplied map suffices when $\delta=1$. For independent maps the product of their determinants is $\delta^3$. Conversely take $s_i=1$, choose $P_i$ with determinants $1,\delta^{-1},\delta^{-2}$ in order, and set $Q_{i+1}=P_i^{-\mathsf T}B$. The individual determinants equal one when $\delta^3=1$.

**Proof for the cubic.** Irreducibility follows by viewing the cubic as linear in $u_1$. Neither factor of its leading coefficient $a(Bv)_1$ divides the constant term, which contains $b^3$. The affine singular locus is

$$
a=b=0,\qquad u^{\mathsf T}Bv=0.
$$

Indeed if $a\ne0$, the partials in $u,v$ force $u=v=0$, and the remaining equations $3a^2+2ab=a^2+3b^2=0$ are incompatible. The singular locus spans the space $H=\{a=b=0\}$ since both coordinate summands lie in it. A substitution therefore induces an invertible map on the two-dimensional quotient. Comparing the terms quadratic in $H$ forces $a'=sa$ and a restriction $P$ on $H$ with $q_I(Px)=s^{-1}q_B(x)$, where $q_B=u^{\mathsf T}Bv$. The terms linear in $H$ force both possible translations from the quotient into $H$ to vanish by nondegeneracy. Writing $b'=ra+tb$, the $ab^2$ coefficient forces $r=0$. The pure cubes and $a^2b$ then give $s^3=t^3=s^2t=1$, hence $s=t$. Taking determinants of the quadratic forms gives full determinant $\pm s^{2-m}\delta$. Both signs occur by interchanging the first hyperbolic pair of the identity form. This proves the cubic criterion.

**Why the ideals are exact.** Use the standard orbit facts for linear algebraic groups in characteristic zero. An orbit is smooth and open in its closure, the boundary consists of smaller-dimensional orbits, and its tangent space is the image of the differential of the action. Here the special-linear group is normal in the corresponding general-linear group, so all its orbits inside one ordinary orbit have equal dimension. Thus passage to closure adds no points on the invertible slice.

At each accepted $B$, a matrix variation tangent to the pulled-back scheme yields a form variation tangent to the special-linear orbit. Consequently the perturbed object for $B+\epsilon D$, $\epsilon^2=0$, is obtained by an actual special-linear substitution over the dual numbers, by composing a transporter with an infinitesimal group element. Compare this substitution with the supplied ordinary one. Their quotient stabilizes the identity object. On that stabilizer the characters

* determinant in the first row of the table,
* product of determinants in the second,
* squared determinant in the third

are identically one by the calculations at $B=I$. These identities hold on dual points as well since algebraic group schemes of finite type in characteristic zero are smooth, in particular reduced. Thus the corresponding $\delta^j-1$ vanishes to first order on the variation. This polynomial has nonzero differential at every accepted point, by scaling one row. By the Nullstellensatz every pulled-back equation is divisible on the open set by the squarefree $\delta^j-1$. At each accepted point at least one quotient is a unit locally, since otherwise all equations would have zero differential there. Off the accepted set the ideal is the unit ideal locally. This proves the table.

**All residue classes.** With the same proof, for the diagonal tensor when $m\not\equiv1\pmod 3$ the ideal is $(\delta^3-1)$, and for the cubic when $m\not\equiv2\pmod 3$ it is $(\delta^6-1)$. Indeed the powers of $s$ now run through all cube roots of unity. For the cubic the independent sign enlarges this to all sixth roots. Use the cube or sixth power of determinant as stabilizer character. In particular the chain example below for the cubic in these dimensions gives a degree bound of $6d$.

## Affine schemes and contact

**Theorem.** Any affine scheme of finite type over $\mathbb C$ is the inverse image of a single product-group orbit closure under an affine-linear family of sparse objects of any one row of the table. For a presentation with $h$ equations, $2h$ factors suffice. Near the entire inverse image every component has an explicit ordinary transporter. If the equations are supplied by arithmetic formulas, the sum of matrix orders is linear in the sum of formula sizes plus $h$.

**Proof.** Represent each polynomial $p$ by a directed acyclic network with distinct source $s$ and sink $t$, whose path products sum to $p$. Leaves give single edges, addition uses parallel branches, and multiplication joins in series. Introduce fresh terminals with unit edges for each sum, and a connecting edge for each product. This gives linear size, indegree and outdegree at most two, no parallel edges and entry labels that are constants or variables. Order topologically and write $P$ for the weighted adjacency matrix. As in the path reduction, the $(s,t)$ entry of $(I-P)^{-1}$ is $p$. Hence

$$
B_c=I-P+c e_t e_s^{\mathsf T},\qquad \det B_c=1+cp .
$$

Add isolated identity slots to meet the dimension condition. Each row and column has at most three nonzero entries, including the feedback because the sink has no outgoing edges and the source no incoming ones. Thus there are only linearly many nonzero coefficients in the object and its supplied map.

For each equation use $c=1,3$. On the zero set of $p$ the local pulled-back ideal of each test is $(p)$, since $(1+cp)^j-1$ is $p$ times a local unit there. At a point with $p\ne0$, if one test is singular the other determinant is $-2$ or $2/3$, so the other rejects. When both are invertible at most one can satisfy $|1+cp|=1$, since for real positive $c$ this requires $2\operatorname{Re}(p)+c|p|^2=0$. Thus some invertible test rejects. This proves global ideal equality for one equation. Independent factors have product orbit closure and the ideal of the inverse image is the sum of the individual ideals. This proves the assertion even for nonreduced schemes. $\square$

For example, a length-$d$ chain with each edge labeled $x$ gives contact of exact order $d$ with a single orbit closure at $x=0$. In the independent case every separating polynomial at a generic point of this line has total degree at least $3d$, since its restriction is divisible by $(1+x^d)^3-1$ and the family is affine-linear. The parameter occurs on several edges. A different example uses $x_{i+1}-x_i^2$ for $0\le i<k$ and $x_k=0$. With linear total size the inverse image has coordinate ring $\mathbb C[x_0]/(x_0^{2^k})$. This last exponent measures nilpotence after elimination and makes no assertion about degree in a single tensor entry.
