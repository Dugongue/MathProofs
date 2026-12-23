# Two quadratic spaces and two special 2-groups

We use the [permutation predictor theorem from Claude's paper](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/statements.tex) with its full Boolean and quantum model, including advice. The following is an informal deduction. It uses actual word-valued coefficients of a sparse quadratic form. Neither the permutation action on bit vectors nor a trace evaluation has to be computed by the reduction.

## Theorem

For infinitely many $w$ and every power of two $t$, put $s=t2^w$, $L=sw$ and $K=\mathbb F_{2^w}$. Consider the quadratic forms

$$
Q(x,y)=\sum_i A_i x_i^2+\sum_j x_{a_j}y_j+\sum_j B_j y_j^2,
$$

where $a$ is an inverse permutation within each of $t$ consecutive blocks of length $2^w$. The block is implicit. The two coefficient lists use fixed trace-dual coordinate bases, one per list. The input has $3L$ bits. Choose all permutations and coefficients independently and uniformly. For some absolute $\delta>0$, even circuits with $Lw^{3\delta}$ gates have absolute correlation less than $2^{-s/w}$ with each of the following binary classifications, encoding the two outcomes by zero and one.

* Isometry to the split quadratic space over $K$.
* Existence of a totally singular $K$-subspace of dimension $s$.
* Abstract isomorphism to the split member of the class-two group family below, given by the same field coefficients.
* Which of two possible numbers of solutions to $g^2=1$ that group has.

The bound even holds with absolute values taken inside the average over permutations. There is no assumption that group isomorphisms respect the field or the coordinates.

## Proof by counting zeros

Write $q=|K|$, and $\psi(z)=(-1)^{\operatorname{Tr}_{K/\mathbb F_2}z}$. The trace polynomial is nonzero of degree below $q$, so the trace is onto and the trace pairing is nondegenerate. For $c\ne0$ and one matched plane,

$$
\sum_{x,y\in K}\psi(c(Ax^2+xy+By^2))=q\psi(AB).
$$

Indeed $\operatorname{Tr}(cAx^2)=\operatorname{Tr}(\sqrt{cA}\,x)$, so the sum over $x$ vanishes except at $y=\sqrt{cA}/c$, leaving the displayed value. Multiplication and additive character orthogonality give

$$
|\{Q=0\}|=q^{2s-1}+(q-1)q^{s-1}(-1)^b,\qquad
b=\operatorname{Tr}\sum_j A_{a_j}B_j.
$$

These counts classify the forms. The polar form is nonsingular because the mixed terms are a matching. In dimension at least four even the smaller count exceeds one. A nonzero singular vector $e$ has a partner $f$ of polar pairing one, and replacing $f$ by $f+Q(f)e$ makes it singular. Split off this hyperbolic plane orthogonally and repeat. The character sum at $c=1$ is multiplied by $q$ for each plane split off, preserving the sign. A remaining anisotropic plane has a basis with first vector of value one by square scaling and second vector of pairing one. It has polynomial $x^2+xy+By^2$. The map $z\mapsto z^2+z$ has kernel of size two and trace-zero image, so anisotropy is equivalent to trace one of $B$, and changing the second vector by a multiple of the first connects any two such coefficients. The sign is negative exactly in this case. This proves the classification. A totally singular half-dimensional subspace forces splitting, since at each step its intersection with the partner's polar orthogonal has dimension one less and lies in the remaining complement. The converse is immediate in hyperbolic coordinates.

## Forgetting the field

Use $V=K^{2s}$ and the bilinear function

$$
F((x,y),(x',y'))=\sum_i A_i x_ix'_i+\sum_j x_{a_j}y'_j+\sum_j B_j y_jy'_j.
$$

On $V\times K$ take $(v,z)(v',z')=(v+v',z+z'+F(v,v'))$. Bilinearity gives associativity, the zero element is the identity, and squaring gives $(0,Q(v))$. Commutation is governed by the polar form. Thus the center is exactly $0\times K$ and every central value is a commutator by nonsingularity. The quotient is elementary abelian. The Frattini subgroup equals the center since every maximal subgroup of a finite 2-group has index two and the hyperplanes of the quotient separate its points. These are special groups of exponent four.

An isometry $U$ between forms makes $F(v,w)+F'(Uv,Uw)$ alternating bilinear. In a basis, sum its strictly upper triangular coefficients times the corresponding quadratic monomials to obtain a function $h$ with that polar form. Then $(v,z)\mapsto(Uv,z+h(v))$ is an isomorphism by the multiplication law. Conversely the number of square roots of the identity is $q|\{Q=0\}|$, which distinguishes the two signs under arbitrary abstract isomorphisms.

## The circuit transfer

Write $A_i$ in a basis of $K$ and $B_j$ in the dual basis. If the bit lists are $Y,Z$, the classification bit is exactly $\langle\pi Y,Z\rangle$ with $a_j=\pi^{-1}(j)$. This uses direct input wires. For each sufficiently large $p$ the source gives powers of two $p^\delta\le d\le w\le p$ such that for all power-of-two $t$ the mean absolute conditional correlation is below $2^{-s/d}$ at size $d^3 L$. Use the within-block address padded by zeros as its label. Since $w^\delta\le d\le w$, this proves the theorem.

For $t=1$ even a list of all $3s$ monomial slots with explicit variable indices, retaining zero coefficients, has length $O(L)$. Each index is fixed or copied. For the group the assertion uses the displayed bilinear presentation, not a Cayley table. The two bases are fixed conventions at each width. Converting an arbitrary preassigned common basis into these conventions is not charged or presumed free.


One can even use a common self-dual basis. The binary trace pairing is nonalternating since the trace of a square equals the trace. Split off orthogonal unit vectors until the remainder is alternating, then split that remainder into hyperbolic planes. A unit vector $e$ orthogonal to a hyperbolic pair $u,v$ can absorb it, since $e+u,e+v,e+u+v$ form an orthonormal triple. Iteration proves the assertion.
