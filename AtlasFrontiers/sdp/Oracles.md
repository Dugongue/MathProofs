# Adaptive exact optimization reduces to one graph

## 1. Model and conclusion

Consider polynomial-size acyclic real computations built from binary rational constants and input bits. Allow arithmetic, comparisons, Boolean operations, conditional selection, and the following call on explicit real symmetric data from earlier gates:
$$
 \sup\{c^t x:A_0+\textstyle\sum_i x_i A_i\succeq0\}.
$$
Return an empty flag, an unbounded-above flag, or the exact finite value. In the last case also return an attainment flag and, when attained, the unique least Euclidean norm optimizer. One may ask for the least-norm feasible point by taking zero objective. Default unused fields and division by zero to zero. Sizes count all scalar ports and dimensions. Earlier computed reals may be used in coefficients multiplying later optimization variables. The computation returns a bit.

**Theorem.** There is a deterministic polynomial-time many-one reduction of this acceptance problem to a single rational SDFP instance. Hence by [the graph theorem](Proof.md) it reduces to a single comparison with three for the Lovász number. In particular
$$
 \mathsf{P}^{\rm SDFP}=\{L:L\le_m^p{\rm SDFP}\}.
$$
Here the oracle class on the left uses ordinary Boolean machines and polynomially many adaptive rational queries. Polynomially bounded control and addressed memory can be unrolled with selectors. There are no arbitrary nonrational constants, integer-part or bit-extraction operations.

The converse is immediate since the model can ask one feasibility question. The equivalence concerns decision. Outputting a rational or algebraic expansion in polynomial bit length is a different matter.

## 2. Exposing a forced value for multiplication

A local description with earlier registers fixed has the form
$$
 M(z)=M_0+\sum_i z_iM_i\succeq0 .
$$
Suppose feasible points exist and one specified coordinate $z_j$ has a unique value $a$. Auxiliary coordinates can be nonunique and unbounded. We produce one small reusable matrix
$$
 P_a=\begin{pmatrix}1&a\\a&a^2\end{pmatrix}.
$$
Choose feasible $z$ and introduce $w,T$ satisfying
$$
 \begin{pmatrix} M(z)&N\\N&T I\end{pmatrix}\succeq0,\qquad
 N=z_j M_0+\sum_i w_i M_i.
$$
Such a block exists for some $T$ exactly when the columns of $N$ belong to the image of $M(z)$, by restriction to its support and the Schur complement. Thus $M(z)\pm\epsilon N$ are both PSD for sufficiently small $\epsilon>0$. In particular $(z+\epsilon w)/(1+\epsilon a)$ is feasible. Constancy of its $j$th coordinate forces $w_j=a^2$. Conversely $w=az$ works. Use $z_j,w_j$ to write $P_a$ with affine entries. This holds for any feasible $z$.

An arbitrary scalar $v$ can now be multiplied by $a$ using
$$
 \begin{pmatrix}P_a & (v,u)^t\\(v,u)&T'\end{pmatrix}\succeq0.
$$
The range condition forces $u=av$ and permits every $v$ with a suitable $T'$. No bound on $v$ is necessary. This block costs constant size per use.

For a later gate build its local affine pencil with earlier registers regarded as coefficients. Apply the first construction symbolically at that level, then use the stored matrices of earlier registers for every coefficient-times-variable entry, using only the second construction. Never apply the first construction to the entire accumulated system. This prevents doubling all preceding constraints at each step. Matrices for all unique output coordinates of a gate may share the same feasible point with separate auxiliaries per output.

## 3. Certificates of emptiness and finite bounds

Use [Ramana's exact dual as explained by Lourenço and Pataki](https://arxiv.org/abs/2205.13596), also [the combinatorial treatment](https://arxiv.org/abs/2510.07271). Here are the details ensuring uniform dependence on coefficients. Write $L(x)=A_0+\sum_i x_i A_i$ of size $d$, using the trace pairing.

Start $U=0$. At each of $d$ steps introduce
$$
 Y=P+V+V^t,\qquad P\succeq0,\qquad
 \begin{pmatrix}U&V\\ V^t&tI\end{pmatrix}\succeq0.
$$
Impose $\langle Y,A_i\rangle=0$ including index zero and replace $U$ by $U+P$. Allow zero steps. At one further step use the same form for $Y$ with terminal conditions below. These are exactly the matrices PSD on compression to $\ker U$. Indeed the columns of $V$ lie in the image of $U$. Conversely use the compressed block extended by zero for $P$, and the remaining off-diagonal block and half the upper block in adapted coordinates for $V$. Every feasible $L(x)$ stays supported on $\ker U$ since zero pairing implies $P L(x)=0$.

For infeasibility require finally $\langle Y,L(x)\rangle=-1$ identically in $x$. For the dual minimizing $\beta$ require instead $\langle Y,L(x)\rangle=\beta-c^tx$ identically. These use coefficient matching and give valid certificates by pairing with feasible points.

For completeness intersect the affine space of matrices $L(x)$ with the linear space supported on $K=\ker U$. Empty intersection gives the terminal infeasibility certificate by linear separation of disjoint affine spaces. If the intersection misses positive definiteness on $K$, separation within the support gives a nonzero PSD functional constant $\gamma\le0$ on the intersection. Extend to the ambient space by vanishing on the linear directions of the original affine space, consistent on the overlap. A negative constant gives the terminal certificate by scaling. At zero use this step with $P$ the nonzero compression extended by zero, strictly shrinking $K$. At zero support the relative positive definite cone is $\{0\}$. Pad by zero steps as needed.

For feasible systems this reaches strict feasibility within the support. At finite supremum Slater duality on the reduced problem supplies a PSD functional on the support and unrestricted multipliers for the equations setting remaining blocks to zero. Their sum gives the terminal identity at $\beta=\sup c^tx$. This also handles zero support by linear programming. Thus the dual attains exactly the finite value even when the primal does not. For nonempty primal the dual is empty exactly at unbounded supremum. All these pencils have polynomial size and coefficients affine in the data.

## 4. Building the gates

For fixed earlier registers suppose exactly one of the systems $M_{i0}+\sum_j z_j M_{ij}\succeq0$ is feasible. Use weights $p_i\ge0$ summing to one and impose
$$
 p_i M_{i0}+\sum_j w_{ij}M_{ij}\succeq0,\qquad
 \begin{pmatrix}p_i&w_{ij}\\w_{ij}&t_{ij}\end{pmatrix}\succeq0 .
$$
An infeasible branch has zero weight by division, so all its $w_{ij}$ vanish. The feasible branch has weight one and admits every original witness. Thus flags and unique outputs, with zero defaults elsewhere, are forced. Feasibility and its certificate of infeasibility in §3 implement a total Boolean decision. Earlier Boolean tests can condition a branch by requiring its known bit equal one there.

For reciprocals use a branch $xy=1$ with earlier denominator $x$ and new reciprocal $y$, and a branch requiring $x=0$ with default zero. A positive test on an earlier $x$ uses $xy=1$, $y\ge0$, versus $x\le0$. Selectors use the disjoint-branch construction.

An optimization call uses a constant number of stages.

1. Test primal and dual feasibility separately. If the primal is empty, report empty. Otherwise if the dual is empty, report unbounded.
2. In the remaining case minimize $\beta$ over the dual of §3. The minimum is finite and attained. Apply §3 once more, reversing signs for minimization. This second dual attains the same value from below. Impose both certificates and equality of the values. Their common scalar is uniquely determined. Non-finite branches use zero default.
3. Test the primal with objective fixed to this scalar, now a previous register. If feasible in the finite branch, minimize $t$ subject to $t\ge0$ there with the added constraint
$$
 \begin{pmatrix}1&x^t\\ x&t I\end{pmatrix}\succeq 0.
$$
This minimizes $\|x\|^2$. The optimum is attained by closedness of the original optimal set in its full variable space and coercivity, and the chosen $x$ is unique by strict convexity. Impose this primal and its §3 dual with equal values, obtaining all forced coordinates simultaneously.

Only constantly many polynomial expansions occur per call. Earlier inputs are coefficients, which §2 implements with constant size per use. For products of two earlier values write $z=a v$ with $v$ a local copy pinned to the other input. This keeps coefficients affine before applying §2. Variable counts, coefficient bit lengths and direct-sum sizes are polynomial by addition over gates. Equating the final bit to one gives the desired instance.

A Boolean oracle machine can construct a query on a tape by ordinary gates. Parse binary entries, dimensions and signs by Boolean operations and rational arithmetic, padding variable sizes with zeros and returning a fixed answer on malformed strings. A known polynomial time bound bounds tape and query sizes and permits uniform unrolling with one conditional call per step. This proves the theorem.

## 5. Further exact operations

This also allows choosing a largest real root of an nonconstant univariate polynomial given by its dense coefficient list, with an empty flag. Normalize to monic $p$ of degree $d$ after testing leading coefficients. In the algebra $\mathbb R[X]/(p)$ use the monomial basis of degrees below $d$ and a linear functional $L$ with $L(1)=1$. Impose PSD of the matrix $L(X^{i+j})$ for $0\le i,j<d$ by polynomial remainders and maximize $L(X)$. Remainders are computed by polynomially many arithmetic gates.

Indeed the radical of $(f,g)\mapsto L(fg)$ is an ideal by associativity. On the nonzero quotient multiplication by $X$ is self-adjoint in the resulting positive definite form and satisfies $p$. Thus $L(X)$ is its Rayleigh quotient on the class of one, bounded by the largest real root. Evaluation at any real root gives a feasible functional, proving the claim even with multiple roots. Repeated division by known linear factors and reapplication gives the real roots in order with multiplicities.

In particular, arbitrary polynomial-size compositions of these operations, branching on exact comparisons, reduce to one graph threshold. For classical arithmetic circuit reductions see [Tarasov and Vyalyi](https://arxiv.org/abs/cs/0512035). This conclusion does not allow arbitrary existential choices as scalar registers. Their uniqueness in §2 was essential.
