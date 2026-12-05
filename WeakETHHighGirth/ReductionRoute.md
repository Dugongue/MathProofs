# Exact counting for cubic Boolean systems using parity restrictions

Weak ETH concerns deterministic worst-case decision for unrestricted 3-SAT. This result gives a deterministic exact counter for a class of explicitly represented cubic Boolean systems. The class has a polynomial-time recognition rule in the single-parity case and includes examples where branching on parity saves exponentially over converting the supplied representation to quadratics by coordinate assignments.

## A sufficient algorithmic condition

Write each input equation as $p_i(x)=0$, where $p_i$ is a multilinear polynomial of degree at most three over $\mathbb F_2$. Polynomial operations use the Boolean relations $x_j^2=x_j$. Let $H : \mathbb F_2^n\to\mathbb F_2^r$ be a supplied rank $r$ linear map. For each value $b$, write its solution set as $x=Rb+Ty$, where $HR$ is the identity and the columns of $T$ form a basis for $\ker H$. Assume each $p_i(Rb+Ty)$ after Boolean reduction has degree at most two in $y$. Let $q_b$ be the rank of the matrix whose $i$-th row records the degree-two coefficients of that polynomial.

**Theorem.** The total number of common zeros can be found in deterministic time
$$
\mathrm{poly}(L)\sum_{b\in\mathbb F_2^r}2^{q_b}
$$
and polynomial space. Here $L$ includes the explicitly represented variables, equations and the matrix of $H$. In particular, $r+\max_b q_b=O(n^{1-\varepsilon})$ suffices for a deterministic fixed-power saving on these inputs.

**Proof.** Fix $b$ and expand the substituted polynomials. Row reduction over their quadratic coefficient columns expresses the system by $q_b$ pivot equations and an affine subsystem. These operations are invertible operations on the equations. Solve the affine subsystem by Gaussian elimination, then substitute its affine parametrization into the pivot equations. If the affine system is inconsistent, the coset contributes zero. Otherwise the substitution is a bijection between the new Boolean parameters and solutions of the affine subsystem. The remaining equations $f_1(z)=\cdots=f_q(z)=0$ have degree at most two and $q\leq q_b$.

Character orthogonality gives their number of common zeros as
$$
2^{-q}\sum_{u\in\mathbb F_2^q}\sum_z (-1)^{\sum_j u_j f_j(z)} .
$$
Each inner sum takes polynomial time. If its quadratic phase contains a term $vw$, group it as $vw+vA(t)+wB(t)+C(t)$, where $A,B$ are affine in the remaining variables $t$. Sum first over $w$. The result is zero unless $v=B(t)$, in which case it is $2(-1)^{C(t)+A(t)B(t)}$. The new phase remains quadratic and there are two fewer variables. When the phase is affine, the sum is zero for a nonconstant phase. A constant phase contributes its sign times the number of assignments. All phase sums and their signed running totals fit in polynomially many bits. Sum the coset counts. [Luo and Cheng on counting finite-field quadratic systems by character sums](https://doi.org/10.3934/math.2025619) [Björklund, Kaski and Williams on low-degree Boolean equation systems](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ICALP.2019.26)

The degree condition is a polynomial-time check. The degree-three coefficients in $y$ are independent of $b$, since any term contributed by $Rb$ leaves at most two factors depending on $y$. The quadratic coefficient rows have the form $Q_i^0+\sum_jb_jQ_i^j$. Stack the rows $(Q_i^0,Q_i^1,\ldots,Q_i^r)$ to form a joint matrix. Its rank $q_*$ bounds every $q_b$, since evaluation at $b$ is a linear map on the row space. Evaluating the quadratic coefficients at zero and each coordinate vector in the $b$ space suffices to build the joint matrix. This gives a polynomial-time certificate of the bound $2^{r+q_*}\mathrm{poly}(L)$ before branching.

## A polynomial-time way to find one parity

Represent the cubic part of $p_i$ as $\omega_i\in\bigwedge^3(\mathbb F_2^n)^*$, sending $x_a x_b x_c$ for distinct coordinates to $x_a\wedge x_b\wedge x_c$. A linear substitution acts on this degree-three part by the exterior cube. The coefficients of products of three distinct new variables are determinants of the corresponding submatrices in characteristic two. Repeated coordinates reduce to smaller degree in the Boolean quotient.

A nonzero linear form $\ell$ removes the cubic parts on its two cosets precisely when $\ell\wedge\omega_i=0$ for every $i$. Extend $\ell$ to a basis of the dual space. Wedge with $\ell$ sends any three-fold basis product avoiding $\ell$ to a distinct four-fold basis product and kills every product containing it. Thus the wedge vanishes exactly when $\omega_i=\ell\wedge\beta_i$. This is exactly the condition that its restriction to $\ker\ell$ is zero. The equations $\ell\wedge\omega_i=0$ are linear in the $n$ unknown coefficients of $\ell$, so Gaussian elimination finds a nonzero solution if one exists.

For a concrete family, the homogeneous elementary cubic over all $n$ variables satisfies
$$
\sum_{i<j<k}x_ix_jx_k
=\Big(\sum_i x_i\Big)\Big(\sum_{i<j}x_ix_j\Big)
\quad\text{in the Boolean quotient}.
$$
Each cubic occurs three times on expansion, and each quadratic from a repeated variable occurs twice. Either target value of this cubic equation can therefore be counted in polynomial time by splitting on one parity and using at most one quadratic equation per branch. Any partial assignment leaving three original variables free still leaves every cubic monomial on the free variables in the polynomial. Turning this displayed equation quadratic by coordinate assignments requires fixing at least $n-2$ variables. This is a comparison of these two reduction procedures. The elementary symmetric cubic also has direct counting methods.

Finite checks compared the quadratic contraction with direct summation for all 2,048 quadratic phases on four variables, compared the wedge test with substitution on both cosets for all 240 pairs of four-variable cubic forms and nonzero parity tests, and verified the displayed elementary-cubic identity at all Hamming weights for $3\leq n\leq 12$. The proofs above apply without a finite-size restriction.

## Where the method can enter a Weak ETH refutation

For a direct clause-by-clause encoding of 3-CNF, every nontrivial clause on a distinct triple $S$ gives a product of three affine literals with cubic part $\bigwedge_{j\in S}x_j$. If a space of parity tests removes this term, the coordinate restrictions to its kernel are dependent on $S$. Equivalently the row space of the tests contains a nonzero vector supported in $S$. A reduced row-echelon basis of any test space has pivot columns meeting the support of every nonzero vector in that space. Its pivot columns therefore hit every three-variable clause. Conversely pinning coordinates in a hitting set eliminates all original cubic parts. For decision in this direct representation, the smallest number of global linear tests thus equals the size of an ordinary strong 2-SAT backdoor obtained by hitting all three-variable clauses. The sufficient counting algorithm can be applied after a change of representation or when a formula comes to us as a cubic system with a shared non-coordinate factor. [Strong-backdoor framework](https://ijcai.org/proceedings/2003/167)

A simpler target than generic 3-CNF is the mixed-width, occurrence-three class. Let $S$ be the total number of literal occurrences on an instance with width at most three. Replace each occurrence of a variable by its own copy and put the copies around a directed implication cycle. Use the original variable directly when it has only one occurrence. The cycle enforces equality, and each copy occurs in at most one old clause and two new binary clauses. The new size is $O(S)$. Each satisfying assignment to the appearing original variables has exactly one extension, so the reduction also preserves its count. Isolated original variables contribute a separately computed power of two if the counting problem includes them. Quantitative disjoint sparsification in Lemma 2.2 gives $2^{O(n^{1-\delta})}$ leaves with $O(n^{1+C_3\delta})$ clauses for fixed $\delta>0$. If the resulting occurrence-three class has a deterministic $2^{O(N^{1-\varepsilon})}\mathrm{poly}(L)$ algorithm for any fixed $\varepsilon>0$, choose $\delta$ so $(1+C_3\delta)(1-\varepsilon)<1$. Applying the copy reduction and that algorithm at each leaf would refute the corresponding decision or counting Weak ETH. [Quantitative sparsification and power-index equivalence](https://arxiv.org/pdf/2611.02650) [Tovey’s published reduction](https://doi.org/10.1016/0166-218X(84)90081-7)

One exact intermediate task is to find transformations within this mixed-width class that retain solutions and expose a common divisor of the cubic polynomial parts, then measure the joint quadratic rank $q_*$ on both resulting cosets. A worst-case bound of $2^{O(N^{1-\varepsilon})}$ for compression and counting would suffice. The restricted-class algorithm has been proved above, and the required worst-case transformation remains open.
