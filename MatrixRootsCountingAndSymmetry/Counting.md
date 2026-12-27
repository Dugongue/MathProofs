# Counting over discrete valuation rings with a specified uniformizer

We answer both questions of [Yifeng Huang, MathOverflow 487945](https://mathoverflow.net/questions/487945). Write $R$ for a discrete valuation ring with uniformizer $\pi$ and finite residue field $k$ of size $q$. We give a direct resolution argument for the first question and a formula for rectangular maps with a joint rank refinement for the second.

[Left to Solve](https://lefttosolve.com/p/mo-487945) records a reduction by bigdegenenergy including the same-ring change of uniformizer for the endomorphism problem. Its [research notes](https://lefttosolve.com/p/mo-487945/agent.txt), in particular Harry-Jing's discussion of note 1780266, already identify motivic transfer and the Hall-number approach via the space of companions. We give the details below. These are written mathematical proofs.

## 1. Polynomial congruences

Fix a finite list of integral polynomials $f_i(x_1,\ldots,x_h,y)$. Outside a finite set of residue characteristics depending only on this list, the number of tuples modulo $\pi^m$ satisfying

$$
 f_i(x,\pi)=0\bmod \pi^{m_i}\quad\text{for all }i,\qquad 1\le m_i\le m,
$$

depends only on $k$ and the thresholds and modulus. The exceptional set works simultaneously for all the indicated integers. There is no restriction on ramification.

Pass to the completion, which leaves every quotient unchanged. Discard identically zero polynomials. A nonzero polynomial on specializing $y=\pi$ stays nonzero as a polynomial in $x$ outside finitely many characteristics. Indeed choose a nonzero coefficient in $\mathbb Z[y]$ and require the coefficient of its lowest power of $y$ to be a unit. Normalize additive Haar measure by giving $R$ volume one. The count is $q^{mh}$ times the volume in $R^h$ cut out by the valuation inequalities.

Use embedded resolution in characteristic zero for the divisor of $y\prod_i f_i$ in affine $(h+1)$-space over $\mathbb Q$. Take a proper modification $\rho$ from a smooth variety, an isomorphism off that divisor, with strict normal crossings total transform. In étale coordinates $z_j$ the pullbacks of $y,f_i$ and the Jacobian determinant of $\rho$ are units times monomials in the divisor coordinates. For the Jacobian this follows from the isomorphism on the complement. These are the standard resolution data of the change of variables method (see Hironaka, *Resolution of Singularities of an Algebraic Variety over a Field of Characteristic Zero*, 1964, and Denef, *Report on Igusa's Local Zeta Function*, 1991).

All these data work over $\mathbb Z[1/D]$ for some positive integer $D$. Indeed spread out the finite sequence of blowups, a finite cover by coordinate charts, the étale maps, unit identities and inverse on the complement, inverting finitely many integers. Smoothness, the chart cover and the étale conditions persist after localization since the bad loci have constructible image missing the generic point. Exclude primes dividing $D$ as well.

Partition integral lifts by their reduction point $P$ on the resolved space over $k$. At each point choose one chart and absorb into the units all factors nonzero at $P$. Write the local expression for $y$ as $u\prod z_j^{a_j}$. Every remaining coordinate in this product vanishes at $P$. Since the required value has valuation one, precisely one exponent is positive and it equals one, or there are no lifts. Call its coordinate $z_0$. Replace $z_0$ by $y=u z_0$. The coordinate change has unit determinant at $P$ and preserves all monomial descriptions up to units.

Thus on this residue class we can fix $y=\pi$ **exactly**. The other $h$ coordinates independently range over their prescribed residue classes by étale lifting over the complete ring. In these coordinates the Jacobian determinant of the map to $x$ on the fixed slice equals the full Jacobian up to a unit, by expansion along the $y$ row. In particular no averaging over uniformizers is required.

For clarity, let $z_1,\ldots,z_s$ be the other divisor coordinates vanishing at $P$. Denote the exponent vectors for $f_i$ by $b_i$ and for the Jacobian by $c$, using indices $0,\ldots,s$. The contribution to volume is

$$
 q^{-(h-s)}(1-q^{-1})^s
 \sum_{\substack{v_1,\ldots,v_s\ge1\\ b_i\cdot v\ge m_i\ \forall i}}
 q^{-\sum_{j=1}^s v_j-c\cdot v},\qquad v=(1,v_1,\ldots,v_s).
$$

Indeed a shell of valuation $v_j$ has measure $(1-q^{-1})q^{-v_j}$. Coordinate zeros can be omitted as null sets. Off the polynomial zero loci every target point lifts uniquely by the inverse on the complement and the valuative criterion for properness. The omitted target loci are null by nonvanishing after specialization and Fubini. The usual analytic change of variables on this open set works in either characteristic, since at a point of nonzero determinant sufficiently small balls map bijectively to translates of their linear images by Hensel lifting. Summing over $P$ proves the assertion.

## 2. Two maps and their ranks

Let $M,N$ have finite lengths and types $\lambda,\nu$ over $R$. Count pairs $X:M\to N$, $Y:N\to M$ satisfying

$$
 YX=\pi\,1_M,\qquad XY=\pi\,1_N.
$$

Let $g^\lambda_{\alpha,\beta}$ count submodules of type $\alpha$ with quotient type $\beta$ in type $\lambda$. Write $A_\mu$ for the automorphism count of a module of type $\mu$. For each possible image type $\mu$ of $X$ put $a=|\lambda|-|\mu|$ and $b=|\nu|-|\mu|$, where size means length. Omit negative values. The number for this image type is

$$
 g^\lambda_{(1^a),\mu}(q)\ g^\nu_{\mu,(1^b)}(q)\ A_\mu(q)\ q^{ab}.
$$

Indeed $K=\ker X$ is killed by $\pi$ and $I=\operatorname{im}X$ contains $\pi N$. Choose $K,I$ with these properties and an isomorphism $M/K\to I$. This accounts for the first three factors. On $I$ the map $Y$ must send $Xm$ to $\pi m$, which is well defined. Lift a basis of $N/I$ to $t_1,\ldots,t_b$ in $N$. For each $t_j$ choose any $y_j$ satisfying $Xy_j=\pi t_j$. Then $\pi y_j=Y(\pi t_j)$ by the rule on $I$. These are all compatibility conditions because any relation modulo $I$ has coefficients in $\pi R$. The resulting extension satisfies both identities and has $q^a$ choices at each lift.

Hall's theorem gives polynomiality of both submodule counts, and

$$
 A_\mu(q)=q^{\sum_j(\mu'_j)^2}
 \prod_{r\ge1}\prod_{i=1}^{m_r(\mu)}(1-q^{-i})
$$

where the prime denotes conjugate partition and $m_r$ counts parts of size $r$. See I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, second edition, Chapter II. Summation with $M=N$ proves the second assertion for every residue characteristic.

### Joint distribution on reduction

Write $d_L=\dim_k L/\pi L$ for any module $L$. For each nonzero summand above set

$$
 u=d_M-d_I,\qquad e=b-d_N+d_I.
$$

The rank of the reduction of $X$ is $d_N-b$. To count just the pairs for which the reduction of $Y$ has rank $e+j$, replace $q^{ab}$ by

$$
 q^{ab-u(b-e)}
 \prod_{i=0}^{j-1}\frac{(q^u-q^i)(q^{b-e}-q^i)}{q^j-q^i},
 \qquad 0\le j\le\min(u,b-e).
$$

To see this, the reduction of $Y$ factors through $N/I$, since $Y(I)=\pi M$. Its composite with $M/\pi M\to I/\pi I$ induced by $X$ is the fixed map $t\mapsto\pi t\bmod\pi I$. This has image $\pi N/\pi I$ of dimension $e$ by subtraction of lengths. The kernel of the map from $M/\pi M$ is the image of $K$, of dimension $u$. Varying the choices of the $y_j$ therefore gives every lift of the fixed map equally often. On its $(b-e)$-dimensional kernel the lift is an arbitrary map into a space of dimension $u$. Its rank adds to $e$. Counting rank $j$ maps by factoring through a $j$-space and dividing by the order of its general linear group gives the product above. This also proves independence of the ring for the joint ranks.
