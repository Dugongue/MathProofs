# All degrees and all stable trees in eighteen variables

The conclusion of [Terminal singularities on the entire genus-zero stable-map stack](../GeneralTrees/README.md) holds for **$n\ge18$**. Thus for every smooth cubic $Y\subset\mathbf P^{n-1}$ over an algebraically closed field of characteristic zero and arbitrary degree $e\ge1$ and number $b\ge0$ of markings, the stack $\overline{\mathcal M}_{0,b}(Y,e)$ is integral, locally a complete intersection of dimension $(n-3)e+n-5+b$, and terminal in smooth charts. Its coarse space has rational singularities. This is a sufficient bound.

We give two replacements in the proof of the cited theorem. The first uses a weighted initial system for several prescribed prefixes. The second counts the actual orders lost from the mixed cubic tensor before applying two differences.

## 1. Several initial segments on a positive component

Use the notation of [the general tree proof, §§1–2](../GeneralTrees/README.md). Let the component have degree $d\ge2$ and an incoming primitive vector $p$ over $A=k[t]/(t^N)$ solving the cubic. At up to $d$ further points disjoint modulo $t$ impose the closed evaluation prefix restrictions $D_{a_i}$, with $\dim D_{a_i}\le2a_i$. Put $H=\sum a_i$. We claim cost at least
$$
 3dN+(n-12)H
 \tag{1}
$$
on the remaining coefficients.

Write the tuple as $p+\sum_{i=1}^d s^i x_i$ in an affine chart with incoming point zero and the remaining points finite units $s_j$. First fix the actual prefixes. The linear equations are the prescribed coefficients of the evaluations modulo the indicated powers of $t$, possibly after specified unit frame changes. Give every coefficient of $x_i$ weight $i$. The cubic rows are weighted homogeneous in these variables because $p$ has weight zero.

Taking **highest** weighted parts of suitable combinations of the linear equations imposes
$$
 \operatorname{ord}x_d\ge a_1,\quad
 \operatorname{ord}x_{d-1}\ge a_2,\quad\ldots
$$
in the initial system, after ordering $a_1\ge a_2\ge\cdots$ and padding by zeros. To see this, at level $j$ let $m_j$ be the number of lengths exceeding $j$. The last $m_j$ coordinates at level $j$ have an invertible evaluation matrix on the active points, since it is a Vandermonde matrix on distinct nonzero reductions times unit factors. Eliminate these coordinates in terms of lower-index ones. Terms from earlier $t$ levels can first be reduced by the earlier solved equations. Their surviving indices are at most $d-m_j$ since the earlier active sets were larger. Thus each solved equation has the stated single highest index, also for varying marked sections over $A$. The dimension of the original affine system is bounded above by that of these highest parts and the unchanged cubic rows. This follows by taking the associated graded ideal for the positive weights, or by substituting each variable by the corresponding power of an ordinary variable and using ordinary highest parts.

Write the imposed orders as $b_i=a_{d+1-i}$, so $b_1\le\cdots\le b_d$. We now only have homogeneous order restrictions. In particular specialization of the incoming jet to its constant term and the convex path degenerations of [the fixed-endpoint proof](../FixedEndpoint/README.md) preserve the additional restrictions.

### Cost of the orders

If the tangent rank at the incoming centre is at least two, use the ordinary path. In the count of [Stable cubic trees, §3](../StableCubicTrees/README.md), a vertex of order $r_i\ge b_i$ costs $nr_i$ and loses at most $9r_i$ in shortened rows. All Smith losses are paid as there. This gives at least the claimed bound even before the refinements below.

For lower tangent rank use the initial degree-two block of [the fixed-endpoint proof, §§1–2](../FixedEndpoint/README.md). Work with its linear restriction in which the first two vectors are in a smooth cubic section of dimension $D=n-4$ plus one transverse direction. The first two rows solve those transverse coordinates as zero. To count with the order restrictions one may first allow the transverse coordinates unrestricted and impose the orders only on the $D$-dimensional projections. This is the same subspace after solving the rows. All linear restrictions give lower bounds on codimension in the original homogeneous comparison, with the order equations retained.

Now $x_1,x_2$ have orders $r_1,r_2$ in the smooth section. Their four binary cubic rows lose at most $6r_1+6r_2$ upon extracting the orders. If $d>2$ the outward edge loses at most another $3r_2$ from $x_2$. The argument with the larger second Smith order in the cited proof applies unchanged. Indeed after fixing the primitive lift at $x_2$, the three equations on the primitive lift at $x_1$ have just the shortened lengths, so the step estimate for arbitrary lengths applies. All order strata include free unused lift variables, whose dimensions are removed as in that proof. The prefix credit at $x_2$ still covers both the incoming and outgoing Smith charges. If $d=2$ the outward charge and order loss are simply absent.

Consequently beyond the $3dN$ cubic cost we retain at least the following coefficients times $r_i$:
$$
 \begin{array}{c|c}
 d=2 & n-10,\ n-10\\
 d\ge3 & n-10,\ n-13,\ \underbrace{n-9,\ldots,n-9}_{d-3},\ n-6 .
 \end{array}
$$
The last coefficient reflects a vertex with just one incident edge. All coefficients are positive, so replace $r_i$ by $b_i$. In the second row the sum is at least $(n-10)\sum b_i$, since the deficit $3b_2$ is covered by $4b_d$. This proves cost at least $3dN+(n-10)H$ for fixed actual prefixes. Their possible choices have dimension at most $2H$, giving (1).

## 2. The mixed system after the prefixes are imposed

Use [the outgoing-line estimate and notation, §3](../GeneralTrees/README.md). We show cost at least
$$
 3mN+(n-11)H
 \tag{2}
$$
for a group of $m\ge2$ lines on a partial smoothing. Retain its degeneration, its order cost $R_0$ on the parameters, and its prefix comparison. In particular the incoming point is fixed. The initial system on directions of dimension $d_0=n-2$ or $n-3$ has cubic rows and mixed polar rows, with a separate square in each polar row in the rank-one case. There is a smooth section of dimension $d=n-2$ or $n-4$ respectively, as in that proof. Fix the actual transverse prefixes of lengths $a_i$, leaving the square variables unrestricted. The codimension loss from discarding all other restrictions was already accounted for by allowing up to $2a_i$ choices of the $i$-th prefix.

Write $A_i,B_i$ for the trace multipliers of the cubic and mixed rows, $b_i=N-\operatorname{ord} B_i$ and $b=\sum b_i$. Orders are capped at $N$. Let $s$ now denote the geometric rank of the cubic tensor **after** the transverse prefixes have been fixed. The translation variables are $t^{a_i}u_i$ with free lifts. We have
$$
 b\le3s/d+R_0+3H .
 \tag{3}
$$
Indeed repeat the mixed restriction to disjoint colours $I,J$ of equal size. In the first two slots the two factors $t^{a_i}$ change the unrestricted $i$-th diagonal rank to $d(b_i-2a_i)_+$. On the third slot the column indexed by $j$ has the factor $t^{a_j}$, losing at most $d a_j$ in addition to the determinant loss already present. Thus in the notation of the general tree proof,
$$
 \frac{s}{d}\ge
 \sum_{i\in I}(b_i-2a_i)-
 \sum_{j\in J}(\operatorname{ord}\tau_j+a_j)
 -\sum_e\frac{\Delta_e^2-\Delta_e}{2}\operatorname{ord}\sigma_e .
$$
The same alternating colouring, omitting one leaf uniformly if necessary, gives probability $\theta=\lfloor m/2\rfloor/m\ge1/3$ for each colour, with mean edge coefficient at most $\theta$. This proves (3).

For fixed $B_i$ the dimension of the locus of $A_i$ with rank at most $s$ is at most $s/d+3H$. In the comparison at infinity its diagonal tensor has rank at least
$$
 d\sum_i(N-\operatorname{ord}A_i-3a_i)_+
$$
by the three translation factors. The remaining argument with projective closure is identical to that of [Arbitrary core, §3](../ArbitraryCore/README.md). The choice of actual prefixes changes only the lower-degree terms of the polynomial in translation variables.

Apply the character sum argument over finite-field specializations as in the general tree proof. With tangent rank zero the aggregate exponent at fixed rank and orders is at most
$$
 b+s/d+3H-s/4
 \le R_0+6H+(4/d-1/4)s
 \le R_0+6H ,
$$
since $d=n-2\ge16$. For tangent rank one, retain the independent square variables. The sum over these variables gains $b/2$ by the perfect trace pairing. Indeed the scalar square with multiplier $B_i$ has rank $b_i$, and the variables enter nowhere else. Thus the exponent is at most
$$
 b/2+s/d+3H-s/4
 \le R_0/2+9H/2+(5/(2d)-1/4)s
 \le R_0+6H
$$
since $d=n-4\ge14$. These upper bounds suffice for the dimension comparison even without strict saving in the coefficient of $s$. In particular the zero functional is harmless.

The parameter cost absorbs $R_0$. The transverse prefixes supply net cost at least $(d_0-2)H$ before this Fourier estimate. Subtracting $6H$ leaves at least $(n-11)H$, as asserted in (2).

## 3. Applying the tree argument

For a single line counted individually, the estimate with gain $(n-8)a$ after the incoming charge is unchanged. Combining (1) and (2), all components have gain at least $(n-12)$ per unit of selected prefix beyond the indicated incoming errors. By [the low-rank lemma](../GeneralTrees/LowTangents.md) at most $4d$ positions on a positive component of degree $d$ can have positive second Smith order. Selecting the $d$ largest orders as in [the tree argument, §4](../GeneralTrees/README.md) covers all outstanding line losses at cost at most four times the sum of selected lengths. Thus the total cost on the partial smoothing slice is at least
$$
 (3e+1)N+(n-16)H_{\rm tot}.
$$
For $n\ge18$ the last term contributes at least two whenever some bad attachment occurs. Otherwise no group needs to move, so at least two nodes give the required gain by retaining their divisors. The zero- and one-node estimates are unchanged. The contact, adjunction and terminality arguments of §5 of the general tree proof now apply.
