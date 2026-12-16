# Local solutions, small factors and projected matrix products

Consider a fixed list of independent linear forms on $m\times m$ matrices. Apply them to $XY$ with $X$ of size $m\times k$ and $Y$ of size $k\times m$. We study ordinary three-way rank, charging one term for each product of two linear forms in the inputs with a vector of output coefficients.

For $k=1$, even **retaining all but $O(m)$ of the $m^2$ output dimensions** permits the two decision problems below. The same list at $k=m$ preserves the exponent of matrix multiplication over every field. We also give a separate computability criterion for graph capacity using the integral construction in the [main proof](README.md). These are written proofs.

## 1. Two decision problems at the flattening bound

There is a polynomial-time construction with $r$ independent binary output forms. All but one are rank-one matrices with at most 16 ones. The exception has rank two and three ones. The tensor has rank $r$ or $r+1$ over each field.

* **Rational points.** Deciding $R_{\mathbb Q}=r$ is polynomial-time equivalent to Hilbert's tenth problem over $\mathbb Q$. Hardness persists with optimal length $r$ over $\mathbb R$, every $\mathbb Z_p$ and every $\mathbb Z/N$ for $N>1$. The normalized rank-one matrices in the slice space form a geometrically integral affine variety over $\mathbb Q$. Every rational point belongs to its singular locus, yet the variety has smooth points over every completion.
* **Small integral factors.** It is NP-complete to decide whether a length-$r$ integral decomposition exists with every factor coordinate in $\{-1,0,1\}$. In the reduction, NO instances require $r+1$ terms even over the complex numbers. Thus a polynomial-time algorithm separating ternary YES instances from complex NO instances would give $\mathrm P=\mathrm{NP}$. The converse holds by testing ternary certificates under this promise.

Here $r$ is the number of outputs. The two reductions have different input families. The first statement concerns a promised domain, with no requirement to recognize local solubility. For background on the general equivalence over integral domains see [Shitov, *How hard is the tensor rank?*](https://arxiv.org/abs/1611.01559).

### Building the output forms

Write the input equations as a circuit using one, addition, subtraction, multiplication, copies and zero tests. Use doubling and repeated squaring for binary data. Give each occurrence of each wire its own copy and tie consecutive copies by equalities. Each copy then occurs in at most three linear terms. This adds only uniquely determined coordinates to the solution scheme. Keep just one gate setting a wire to one.

Use ordinary indices $u,1,\ldots,n$, where $u$ stands for one and the other indices are the resulting variables. Convert the equations to linear forms $B_h$ in ordinary matrix entries by using $M_{ij}$ for products, $M_{uu}$ for one and either $M_{iu}$ or $M_{ui}$ for linear terms. Split the linear uses of each copy between the two orientations with at most two per orientation. Include $M_{iu}-M_{ui}$ for every variable. There are $\ell$ forms, each with at most three distinct entries and coefficients $\pm1$. Each entry occurs in at most three forms.

Adjoin index $0$ and two slack indices $h+,h-$ per form. In side $m=n+2+2\ell$ let $W$ satisfy

$$
M_{0u}=M_{u0}=M_{00},\quad M_{s0}=M_{0s}=0\ \text{for slack }s,\qquad
M_{h+,h+}-M_{h-,h-}=B_h(M).
$$

Take $D=E_{00}+E_{0u}+E_{u0}$ and the following basis of $W_0=W\cap\{M_{00}=0\}$.

1. Take the units $E_{0i},E_{i0}$ for variables $i$ and all matrix units with nonzero indices involving slack, except slack diagonals.
2. For each $h$ take the outer square of $e_{h+}+e_{h-}$.
3. For every ordered ordinary pair $i,j$, let $v_{ij}$ be the sum of $e_{h+}$ for positive occurrences and $e_{h-}$ for negative occurrences of $M_{ij}$ in $B_h$. Take $(e_i+v_{ij})(e_j+v_{ij})^t$.

These products satisfy the equations. Eliminate the ordinary block with group 3, then the equal residual diagonals of each slack pair with group 2, then the remaining entries with group 1. This gives unique coefficients over every commutative ring. Together with $D$ these matrices are the output forms, paired entrywise with $XY$. Their count is $r=m^2-2-5\ell$. Splitting $D$ gives the upper bound $r+1$.

For $k=1$ the slice matrices are exactly these forms. Over a field, a length-$r$ decomposition must give a rank-one basis of $W$, since the $r$ slices must lie in the span of the $r$ products. One such matrix has nonzero $00$ entry. Normalize to $M_{00}=1$. The minors through this entry impose $M_{ij}=M_{i0}M_{0j}$ on every pair. The slack factors vanish, both unit entries are one, the ties identify the two variable lists and the remaining equations give the input system. All steps on this chart have polynomial inverses, including the introduction of intermediate gates. Conversely, a solution over any ring gives a normalized product $M$ which can replace $D$, since $M-D\in W_0$. This gives length $r$. Over a nonzero commutative ring reduction to a residue field gives the same lower bound $r$.

### A rational input with smooth local lifts

Given a polynomial $f(x)$ over the integers, introduce $a,b,v,w$, put $u'=f(x)-av-bw$ and use the single equation

$$
3(u')^3+4v^3+5w^3=0.
$$

By [Selmer's theorem, with proof by Keith Conrad](https://kconrad.math.uconn.edu/blurbs/gradnumthy/selmerexample.pdf), the underlying ternary cubic has only the trivial rational zero and has a nontrivial zero over every completion. Thus the rational points are exactly $f(x)=v=w=0$ with $a,b$ free. All partial derivatives vanish there. Conversely the tensor decision belongs to rational feasibility by writing the decomposition equations and summing their squares.

Over $\mathbb Q_p$ scale a nontrivial zero of the cubic to a primitive integral triple. At least one of $v,w$ is a unit. Otherwise $u'$ is a unit and the valuation of $3(u')^3$ is at most one, while both other terms are divisible by $p^3$. For **any** integral $x$ we can now solve $av+bw=f(x)-u'$ integrally. The same argument works over $\mathbb R$ with a nonzero coefficient. These points are smooth over the respective fields. Indeed, on $v\ne0$ one can replace $a$ by $u'$ in the coordinates, and similarly for $w$ and $b$. The cubic cone is smooth off its vertex. Reducing the integral local witnesses and applying the Chinese remainder theorem gives the congruence assertion.

Over an algebraic closure of $\mathbb Q$, the ternary cubic is irreducible because its projective curve is smooth and any two positive-degree plane curves intersect. On inverting $v$ the displayed polynomial therefore generates a prime ideal by the same change of coordinates. It is not divisible by $v$, as seen by setting $v=b=0$. Unique factorization implies irreducibility before localization. This proves geometric integrality of the normalized chart. The singularity is essential to the rational-point argument.

### The ternary certificate

Reduce Boolean circuit satisfiability using AND and NOT, with $x^2=x$ for inputs, $z=xy$ and $z+x=t$ for gates, where $t$ is the wire set to one. Tie the output to $t$. Over every field the solutions are exactly satisfying Boolean computations.

For a satisfying assignment the normalized product $M$ has binary factors. Expand $M-D$ in the basis above. Group 3 coefficients are zero or one. In each $B_h$ the active positive and negative terms have equal counts. Since there are at most three terms, each count is at most one. Consequently each slack index occurs in at most one active group 3 product. Group 2 coefficients are zero or $-1$. No group 3 product contains both signs of the same slack pair. Thus at each off-diagonal slack position the correction from group 2 and those from group 3 have disjoint support. All remaining unit coefficients are ternary as well. Writing $D=M-\sum_j c_j B'_j$ in terms of the basis $B'_j$ of $W_0$ gives third factors $e_D$ and $e_j-c_j e_D$, all ternary. The certificate has polynomial size and can be checked by direct integer arithmetic.

## 2. What changes for square multiplication

Let $W$ be **any** $r$-dimensional space of output forms in side $m$ over a field $F$. Write $P_W$ for the projected matrix product with inner dimension $m$ and $M_m$ for the full product. For $r>0$, put $\rho=r/m^2$. If $L$ is a positive integer satisfying $m^2(1-\rho)^L<1$, then over an infinite field

$$
R(P_W)\le R(M_m)\le L R(P_W).
$$

Over a finite field the upper bound holds with an extra factor $O(\log^2(2m))$. Thus $r=m^{2-o(1)}$ preserves the exponent, since $L=O(\rho^{-1}\log(2m))$ suffices. For the two constructions above, $L=3$ works for all sufficiently large $m$. Here the exponent is taken in the [tensor rank formulation of matrix multiplication](https://www.cs.columbia.edu/~josh/algebraic-techniques-in-tcs/2021/notes/Lecture9.pdf).

**Proof.** Order the $m^2$ coordinates by weights $mi+j$ for $0\le i,j<m$. Row reduce a basis of $W$ in this order. Multiplying the rows and columns of its matrices by $t^{mi}$ and $t^j$ and dividing each basis vector by the power at its leading position gives polynomial vectors. At $t=0$ these are exactly the coordinate units of a fixed set $S$ of size $r$.

Take $L$ independent random row and column permutations of $S$. The expected number of missed coordinates is $m^2(1-\rho)^L$, so some choice covers every position. Apply these permutations to the polynomial vectors in the corresponding copies and choose one vector per covered coordinate. Their determinant has constant term $\pm1$ and degree at most $m^2(m^2-1)$. Choose a nonzero $t$ where it survives. Each copy now consists of linear combinations of the outputs from one projected product, with input transformations $X\mapsto AX$, $Y\mapsto YB$ implementing the row and column operations on the forms by transposition. The outputs recover the entire product. Projection proves the reverse inequality.

For finite $F$ use an extension of degree $d=O(\log(2m))$ with more than $1+m^2(m^2-1)$ elements. Extend a decomposition over $F$ to that field. On base-field inputs, expand each of the two linear factors in a field basis and project the output back by an $F$-linear map fixing $F$. Each term costs at most $d^2$ base-field terms.

There is also a direct distinction at finite size. For inner dimension $k$, each output slice from a form $A$ has matrix rank $k\,\mathrm{rank}(A)$ by reordering the inputs into $k$ blocks. In a decomposition of length $s$, choose a nonzero output functional annihilating $r-1$ of the coefficient vectors. Its slice is nonzero by independence and costs at most $s-r+1$ terms. Hence $s\ge r+k-1$. For $k>1$ the exact rank-$r$ decision used in Section 1 is always negative. The exponent comparison transfers upper or lower bounds between dense projections and the full square product. It gives no numerical improvement to the exponent here.

## 3. Graph capacity from one bounded entry

For a nonempty graph $G$ on $q$ letters let $A_n$ be the largest size of a code of length $n$. Different words in a code must have distinct nonadjacent symbols in some position. Write $\Theta(G)=\sup_{n\ge1}A_n^{1/n}$. Use the integral construction in the [main proof](README.md) with input a graph code and outputs $(n,M)$ satisfying $n\ge1$ and $1\le M\le A_n$. This is a decidable relation by finite enumeration. Every graph therefore has the lower rank. Score a minimum decomposition by $M^{1/n}$ using its decoded outputs. The supremum is $\Theta(G)$.

**Criterion.** Computing $\Theta$ to arbitrary prescribed accuracy is equivalent to the existence of a total computable integer bound $H(q)$ with the following property. Each $q$-letter graph has a minimum decomposition of score at least

$$
\Theta(G)/2^{\sqrt{\lceil\log_2 q\rceil}}
$$

whose one designated entry in the normalized pivot column, encoding $3n$, is at most $H(q)$. There is no precision input to $H$ and no bound on the other entries.

**Proof.** Given a capacity algorithm, for $q\ge2$ search for a strict improvement on the stated target using increasingly precise estimates and finite codes. This terminates since the loss factor exceeds one. Maximize $3n$ over one success per labeled graph of order $q$. Use $H(1)=3$.

Conversely take the strong power $G^{\boxtimes t}$. Its capacity is $\Theta(G)^t$ by grouping letters, since repeating any code $t$ times reaches a length divisible by $t$ at the same rate. Compute the best code rate for that graph through length $\lfloor H(q^t)/3\rfloor$, then take its $t$-th root $B$. The assumed entry bound gives

$$
B\le\Theta(G)\le B\,2^{\sqrt{\lceil t\log_2 q\rceil}/t}.
$$

The exponent on the right is at most $\sqrt{t\lceil\log_2 q\rceil}/t$. Since $B\le q$, an effective choice of $t$ makes the interval shorter than half the desired error. All ceilings can use integer bit lengths, and interval arithmetic handles the roots. This proves sufficiency even with a loss factor tending to infinity. The criterion does not supply the uniform computable bound.
