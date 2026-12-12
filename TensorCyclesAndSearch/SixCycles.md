# A uniform positive fraction of random cubes has a recoverable rational six-cycle

## 1. Result

Let $k=\mathbb F_q$ and let $A$ be a uniform trilinear form on three copies $X,Y,Z$ of $k^n$. An isomorphism to $B$ is an invertible triple $(f,g,h)$ with $A(x,y,z)=B(fx,gy,hz)$.

**Theorem.** There are absolute constants $q_0,n_0,c>0$ such that whenever $q\ge q_0$ and $n\ge n_0$, a deterministic test accepts at least a fraction $c$ of the sources. For every accepted source and every target, all isomorphisms can be listed in
$$
                       2^{O(n)}q^{O(1)}
$$
bit operations, including the test. The constants in these exponents are absolute. No auxiliary markings or isomorphism oracle are supplied.

In particular for **every** sequence $q=q(n)\to\infty$ the bound is $q^{o(n)}$, even for arbitrarily slow growth. This gives a growing-field analogue of the three-tensor conclusion in [Li, Li, Qiao, Tao and Wang, Problem 1.5](https://arxiv.org/pdf/2604.00591#page=14). For sufficiently large fixed $q$ it also beats the square-root exponent on a positive fraction, since the base of the exponential in $n$ is absolute. It leaves the fixed-field subexponential question open. The result is a recognizable-source guarantee, without a mean cost bound for the rejected inputs.

We use [the simple-root enumeration and recovery procedure, §§1–2 and 5](NextSelection.md). The issue here is the probability that a suitable **rational** point exists. A degree bound on the bad locus over an algebraic closure would not suffice when $q$ grows slowly. We count marked cycles over the given field, including a check that a positive fraction of the incidences are simple and allow basis recovery.

## 2. A fixed cycle

Take ordered independent pairs of projective points in each of the three modes and fix representatives. The six successive vertices are
$$
             x_1,y_1,z_1,x_2,y_2,z_2
$$
with the last joined back to the first. An edge requires contraction on both vertices to be identically zero on the remaining mode. Each edge kills a coordinate line in adapted bases. Adjacent lines meet in one entry and there are no other intersections. Thus the probability of all edges is $q^{-6n+6}$.

Call a cycle good for counting if it has the following properties.

* Its two allowed inner entries $a=A(x_1,y_2,z_1)$ and $b=A(x_2,y_1,z_2)$ are nonzero. Every marked slice has rank $n-1$.
* Its Jacobian in the six projective points has trivial kernel.
* Some scalings of the six representatives pass the rational basis test of §4.

We claim that conditional on the edges the probability of all three properties is $1-O(1/q)$, uniformly in $n\ge4$. The inner entries are independent and uniform. Assume they are nonzero. In each mode choose as complement of the marked plane the common kernel of the two functionals obtained from the nonadjacent pairs of marked points in the other two modes. For instance in $X$ take the common kernel of $A(-,y_2,z_1)$ and $A(-,y_1,z_2)$. The restrictions to the inner plane are independent by $a,b$. These changes of bases, made by adding inner combinations to the old external vectors, kill every entry with exactly one external index.

Put $r=n-2$. The six matrices of entries having one specified marked index and two external indices are now **independent uniform** $r$ by $r$ matrices. The entirely external tensor is independent uniform as well. Indeed after the original inner and one-external entries are fixed, the six blocks are changed by translations using only the entries fixed so far. After these blocks are fixed the last tensor is again changed by a translation. In the new bases each marked slice is a direct sum of a rank-one inner matrix and its external block. The probability that any of the six blocks is singular is $O(1/q)$ by the standard column count.

## 3. Simplicity with high conditional probability

Index the vertices cyclically by $i$ modulo six and write $V_i$ for the external space of vertex $i$, so $V_{i+3}=V_i$. Let $R_i$ denote the bilinear form in the other two external modes at vertex $i$, ordered on $V_{i-1}\times V_{i+1}$. These are the six independent matrices of §2.

The components of a tangent vector within the marked planes must vanish. For each vertex take the edge to its successor and test its derivative at its predecessor. The variation of the successor contributes zero by the edge to the predecessor. For the varying vertex only its other inner direction contributes, with nonzero coefficient $a$ or $b$. Write the remaining external variations as $t_i\in V_i$. The differentiated equations on the external part of edge $(i,i+1)$ read
$$
             R_i(-,t_{i+1})+R_{i+1}(t_i,-)=0
                          \quad\text{in }V_{i-1}^* .
             \tag{1}
$$
When the $R_i$ are invertible a nonzero solution has every $t_i$ nonzero, by propagation. We estimate the probability of existence of a solution with all $t_i\ne0$ under the original uniform law on the $R_i$, without conditioning on their invertibility.

For fixed such $t_i$ the system (1) is linear in the six matrices. In its left kernel let $s_i\in V_{i-1}$ test the $i$-th equation. The coefficient of $R_i$ must vanish, giving
$$
                 s_i\otimes t_{i+1}+t_{i-1}\otimes s_{i-1}=0 .
$$
Given one $s_{i-1}$ the next $s_i$ is uniquely forced if it exists. A nonzero solution has all $s_i\ne0$ and $s_i$ proportional both to $t_{i-1}$ and to $t_{i+2}$. Thus the left kernel has dimension at most one, and can be nonzero only if the variations at each opposite pair are proportional. This proof works in characteristic two as well.

Count variation tuples up to one simultaneous scalar. The ordinary tuples number at most $q^{6r}/(q-1)$ and cost $6r$ independent conditions outside the exceptional case. The exceptional ones number at most $q^{3r}(q-1)^3/(q-1)$ by choosing three vectors and the three proportionalities, and cost at least $6r-1$. The sum of the two probability bounds is at most
$$
                          \frac1{q-1}+q^{-3r+3}.
$$
This proves the required simplicity estimate over the ground field, which also guarantees geometric simplicity by equality of matrix ranks under extension.

## 4. Recovering a basis from the cycle

For a lower bound on success try the representatives already fixed. Put
$$
    D=A(x_1+x_2,-,-),\quad E=A(-,y_1+y_2,-),\quad F=A(-,-,z_1+z_2),
$$
as maps $Y\to Z^*,X\to Z^*,X\to Y^*$, respectively. Their inner two-square blocks are invertible and their external blocks are sums of two independent uniform matrices. With probability $1-O(1/q)$ they are all invertible. Write $M_1=A(x_1,-,-)$ and put
$$
                T=D^{-1}M_1,\qquad v=D^{-1}A(J,-),
                \qquad J=F^{-1}\in X\otimes Y .
$$
Multiplication of $v$ by $a$ has no effect on the basis test. All assertions below refer to these fixed representatives and the adapted complements.

Conditional on the six external matrices with $D,E,F$ invertible, the external part of $v$ is uniform on $V_2$. Indeed the external block of $F^{-1}$ is invertible. Contracting the entirely external tensor with it gives independent uniform entries in the external $Z^*$ coordinates, and the action of $D^{-1}$ there is invertible. This conditional law is constant. Moreover, conditional just on invertible $D,E,F$, the external operator induced by $T$ is a uniform matrix. The first external slice at $x_1$ is independent of its sum with the slice at $x_2$, and the other two sums use independent matrices.

For a uniform $r$-square operator and independent uniform vector, the probability the vector is cyclic is $\prod_{j=1}^r(1-q^{-j})$. Expose the vector and then the successive images of earlier independent vectors. At each step the next image is uniform until a dependence. Applied here this proves that
$$
                y_1,\ y_2,\ v,\ Tv,\ \ldots,\ T^{r-1}v
$$
is a basis with conditional probability $1-O(1/q)$. In using the last two estimates we have not imposed simplicity or the separate invertibility of every marked external block. A union bound combines all failures. Thus the claim of §2 follows. The algorithm tries all scalings, so the successful count is intrinsic.

## 5. The second moment

Let $N$ count ordered good cycles and put $P=(q^n-1)/(q-1)$. We have
$$
             (1-O(1/q))[P(P-1)]^3 q^{-6n+6}
              \le\mathbb EN\le [P(P-1)]^3 q^{-6n+6}.
$$
In particular $\mathbb EN=1+O(1/q)$ with absolute constants. To estimate $\mathbb EN^2$, first consider two cycles sharing a projective point. Each marked slice on a good cycle has rank $n-1$, so the next line is unique. Hence such a cycle determines the other up to the two cyclic choices of starting $X$ vertex. These pairs contribute $2\mathbb EN$.

If the four points in each mode are independent, the forced coordinate lines for the two cycles have no cross-intersections. The contribution is at most $P^{12}q^{-12n+12}=1+O(1/q)$.

Finally assume no point is shared but some list of four is dependent. In the three modes let $s_X,s_Y,s_Z$ be the dimensions spanned by the four points, and let $e=\sum_i(4-s_i)\ge1$. There are at most $q^{(12-e)n+O(1)}$ choices by taking a spanning sublist in each mode first.

For each orientation $XY,YZ,ZX$, consider the span of its four edge tensors. In a single cycle the two edges span a plane with just two rank-one lines, because their factors are independently paired. A common nonzero element between the two planes for that orientation must have rank two, since rank one would give a shared point. In particular the intersection has dimension at most one, and if it is nonzero the two planes of vertices in **each** incident mode must be identical, being the supports of the common element. Write $l$ for the number of orientations with such an intersection. If $l>0$ then $e\ge4$ while $l\le3$. In all cases $e-l\ge1$.

Test the $XY$ edge tensors against a complement of the span of the four $Z$ vertices, and cyclically for the other two orientations. These tests on $A$ involve disjoint coordinate blocks, since exactly one index is outside the corresponding span. They therefore impose at least $(12-l)(n-4)$ independent equations. After summing over the finitely many dimensions and intersection patterns this last case contributes $q^{-n+O(1)}$.

It follows by Cauchy–Schwarz that
$$
        \Pr[N>0]\ge\frac{(\mathbb EN)^2}{\mathbb EN^2}
                        \ge \frac13-O(1/q)-q^{-n+O(1)} .
$$
No independence between successful recovery and simple roots was assumed. The rational algorithm of [§5 of the six-cycle construction](NextSelection.md) tests for the requisite simple cycles and tries all relevant scalings. Every good cycle supplies an accepted record. This concludes the proof. $\square$

## 6. Interpretation

The asymptotic convention in [Li et al., §2.1](https://arxiv.org/pdf/2604.00591#page=14) fixes the field. The result here gives a growing-field analogue. For fixed $q$ a bound $C^n q^b$ is only $q^{(\log_q C)n+b}$. The proof gives no small practical value of $C$, and no claim for concrete key sizes. The geometric and rational acceptance tests can be run together, retaining the better of their two density estimates.
