# Binary chains with sharp polynomial witness degree

We use the notation and the integral model of *An integral sandwich theorem for Hilbert's tenth problem*. The input is a nonnegative integer $t$ written in binary. Let $h(t)$ be the minimum of $\max_i|n_i|$ among the integer solutions of the fixed homogeneous quadrics with $n_0=n_{0'}=1$, $n_1=t$. Put $h(t)=\infty$ for negative instances.

**Theorem.** The integral sandwich reduction can use a fixed initial block, one of two fixed blocks for each binary digit, and a fixed terminal block. The unknowns shared between successive blocks have fixed bounded number. The total size in equations and variables is $O(1+\log(t+1))$. One can use only equality, addition, multiplication and assignments of $0,1,x,y$. Each variable need occur in at most three equations.

There is a constant $C>0$ independent of $t$ such that, writing $d(t)$ for the minimum maximum total degree among solutions in $\mathbb C[x,y]$,

$$
C^{-1}h(t)^2\le 1+d(t)\le C h(t)^2 .
$$

As usual a missing solution gives infinite degree. In particular no computable function of the binary input length bounds the minimum complex polynomial degree on positive instances. The reduction still gives **integral** polynomial solutions on every positive instance and excludes even continuous solutions on every negative instance. The upper bound on degree here is for complex polynomial witnesses.

## 1. Binary input by addition on a curve

In the integral construction, replace the varying anchor condition on $\Gamma_1'$ by the following chain. Its variable point on that curve is denoted by $z\in E$. An auxiliary triple means a triple over $\mathcal B$ on the plane cubic cone with Bézout multipliers making the triple unimodular. Use the same finite module presentation and ideal membership encoding as before.

Use auxiliary triples $T$ and $A_0$ representing $z$ and $O$ respectively on $\Gamma_1'\cap W$. These are fixed anchor conditions. For each digit $b\in\{0,1\}$, from left to right, add an auxiliary triple $A_{j+1}$ with projective condition on this curve

$$
[A_{j+1}]=[2] ([A_j])+[b] ([T]).
$$

Here brackets around triples denote their projective images. Each graph of this morphism of elliptic curves is closed in a product of projective planes, hence given by finitely many multihomogeneous polynomials with integer coefficients, using closedness of $E$ and clearing rational denominators. Impose their vanishing modulo the single fixed contracted ideal for this curve. This works at exceptional points of affine addition formulas as well. Finally require the principal triple of the original construction to equal the last projective value plus the fixed translation $Q$ on the curve. The other two anchors stay unchanged.

For the prefix with value $a$, the triple $F_{ae_1}$ represents $[a]z$ on the translated curve. Indeed $ae_1$ gives a matrix supported on a single diagonal entry, hence in $\Lambda$. The integral witness argument applies to **every** vector with $nn^{\mathsf T}\in\Lambda$, since only the anchor checks use the three specified coordinates. Thus all auxiliary triples lift, using $F_{e_1}$ for $T$. Conversely any continuous solution satisfies all projective recurrences on the anchor, so the cohomological proof for the principal triple is unchanged.

Convert each fixed block to an arithmetic circuit using fresh unknowns. Integer coefficients can be built by addition and subtraction, with subtraction expressed by addition. Share $T$ by copies across neighbouring blocks and split each variable with many uses by chaining equal copies, one for each use. A copy occurs in its original equation and at most two equalities. The finite blocks still have bounded size and a bounded number of shared variables. These changes increase the maximum polynomial degree by at most a fixed factor plus a fixed additive constant, since all circuits **within** blocks have bounded depth, and the input and output states of each step are already part of the solution.

## 2. Lower bound from an ample curve

Take a solution in complex polynomials of maximum degree $d$. Its principal projective triple on $W$ induces the cohomological matrices $T_i=n_i I_2$ of the integral construction and hence an integer solution vector $n$. Choose a fixed smooth very ample curve $H\subset\Sigma$ not contained in $D$. The projective map on $H\cap W$ extends over the smooth complete curve $H$ by properness of $E$.

The extension has the same pullback on $H^1$ as $\phi_n|_H$, by restriction from $W$ and injectivity after puncturing $H$. Its degree, computed by the cup product of the two pulled-back basis elements, is therefore the same as that of $\phi_n|_H$. This is a positive definite quadratic form in $n$. Indeed if $\omega$ is a nonzero holomorphic differential on $E$, the form is the squared norm of $\sum_i n_i\operatorname{pr}_i^*\omega|_H$ divided by the squared norm of $\omega$, using the area inner product on holomorphic differentials. Restriction $H^1(B;\mathbb C)\to H^1(H;\mathbb C)$ is injective by Lefschetz, so the norm is positive for every nonzero real vector. The degree is at least $c\max_i |n_i|^2$ for some fixed $c>0$.

On the other hand, each entry of the triple is a sum of fixed module generators times polynomials of degree at most $d$ in the two projection functions. On $H$ its pole divisor is bounded by $(d+1)$ times a fixed effective divisor. The induced map to the projective plane therefore has degree at most $C_0(d+1)$ with respect to the hyperplane bundle, since common base points can only decrease degree. This is three times the degree of the map to $E$. The lower bound follows.

## 3. Controlled poles for the direct construction

Write $h=h(t)<\infty$, choose a minimizing $n$ and use the indicated auxiliary vectors. All have maximum norm at most $h$, since $1,t\le h$. For any one of these vectors $v$, write $vv^{\mathsf T}=\sum_s k_s h_s$ in the fixed lattice basis. Then $|k_s|=O(h^2)$. On $\Sigma$, write $L_v=\phi_v^*\mathcal O_E(1)|_\Sigma$, let $f_1,f_2,f_3$ be its three generating plane sections, and let $\tau$ be the meromorphic frame with divisor $\sum_s3k_sD_s$ used in the construction. Thus the entries of $F_v$ are $f_i/\tau$ with poles bounded by $O(h^2)D$.

There are Bézout multipliers with the same order of pole bound. Choose $m=\lceil C_1 h^2\rceil$ large enough that

$$
H^1(\Sigma,\mathcal O(mD)\otimes L_v^{-2})=
H^2(\Sigma,\mathcal O(mD)\otimes L_v^{-3})=0.
$$

Indeed for $j=2,3$ the bundle $\mathcal O(mD)\otimes L_v^{-j}\otimes K_\Sigma^{-1}$ is ample, since each $D_s$ is ample and the coefficients $m-3j k_s$ can all be made larger than any fixed constant. Apply Kodaira vanishing. The exact Koszul complex for $f_1,f_2,f_3$, twisted by $\mathcal O(mD)$, then gives surjectivity on global sections onto $\mathcal O(mD)$ from three copies of $\mathcal O(mD)\otimes L_v^{-1}$. Write the canonical section $s_{mD}$ as $\sum_i g_i f_i$. The functions $g_i\tau/s_{mD}$ give the claimed multipliers. These bounds are uniform across all digit positions.

## 4. Passing to polynomial coordinates

We give details to track degree through the encoding. First a regular function on $W$ with poles bounded by $lD$ admits an expansion in the fixed algebra generators as a module over $\mathbb C[x,y]$ with coefficient degrees $O(l+1)$. In fact use the finite projective-plane map

$$
[s_0^k:s_1^k:s]
$$

of the integral construction. Its hyperplane pullback is $\mathcal O(akD)$. For $q=\lceil l/(ak)\rceil$ multiply by $s_0^{kq}$ to obtain a global section of this pullback to power $q$. By the projection formula, the graded module of all these sections is the section module of the coherent direct image of $\mathcal O_\Sigma$ over the projective plane. It is finitely generated over the homogeneous polynomial ring by Serre's finiteness theorem.
 Dehomogenizing the resulting expression gives polynomials of degree at most $q$ in $r_1^k,r_2$ multiplying fixed regular functions on $W$. Expand these fixed functions once in the given module generators, and use that $r_1,r_2$ are fixed scalar multiples of $x,y$. This proves the claim.

For a fixed polynomial matrix over $\mathbb C[x,y]$, any right side of degree at most $l$ in its image has a preimage of degree $O(l+1)$. Take a Gröbner basis for the column module in a degree-compatible term order and fix one expression of each basis element in the original columns. Division never increases total degree, and substituting the fixed expressions costs only a bounded increase.

The triple and Bézout entries therefore have coefficient representatives of degree $O(h^2)$. For each anchor equation the left side has coefficient degree $O(h^2)$ by the fixed multiplication table and fixed graph polynomials. The module of the contracted ideal over $\mathbb C[x,y]$ gives exactly the vanishing condition, by extension of scalars from the defining kernel over $\mathbb Z$ and flatness of $\mathbb C$ over $\mathbb Z$. Apply the preceding matrix observation to the columns of ideal multiplication together with the module relations. We obtain representatives for the ideal multipliers and relation witnesses of degree $O(h^2)$. The other equations require only the fixed relation matrix. The constants are uniform since there are only finitely many types of blocks. This proves the upper bound, including the circuit encoding.

If a computable degree bound in the binary length existed, substitute polynomials of bounded degree for every variable and solve the resulting finite complex polynomial equations by elimination. The integral and continuous implications make this an algorithm for the chosen complete set, which is impossible.
