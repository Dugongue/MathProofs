# A global sign formula of polynomial degree at every stabilizer order

Work over $k=\mathbb F_3$. A based diagram $x$ consists of named vector spaces, pins, linear maps and bilinear maps. The group $G=\prod_i\mathrm{GL}_{n_i}$ changes their bases independently. Write $\Gamma=G(k)$ and $H=\operatorname{Aut}_k(x)\le\Gamma$. Record an additional matrix $B_i$ at each vertex, initially identity, with action
$$
B_i\longmapsto g_i^{[3]} B_i g_i^{-1}
$$
where the superscript cubes each entry. This is the Frobenius marking, realized by the ternary linear cube arrow into the third symmetric power. We use the induced representation on this power. The marking preserves all rational comparisons. Write $\tilde x=(x,I)$.

Put $a=\sum_i n_i^2$, $b=\sum_i n_i$ and let $c_j$ count the scalar entries of the tables of arity $j$, including $j=0$ for pins. Set
$$
D=2c_0+3c_1+4c_2 .
$$
For each vector error $e$ in comparing the tables, let $o(e)$ denote its output vertex. There is one such error per pin, per input basis vector for a linear arrow, and per input basis pair for a bilinear arrow.

**Theorem.** Let $f$ be a polynomial of degree $d$ on matrix tuples for which $f(gh)=f(g)$ for $g\in G(\bar k)$ and $h\in H$. There exists a polynomial $P_f$ over $k$ in the marked data of degree at most $D+\lfloor d/2\rfloor$ with
$$
P_f(g\tilde x)=f(g)\,Q(g^{[3]}g^{-1}),\qquad
Q(B)=\prod_e\det B_{o(e)} .
$$
There is no condition on the three-part of $|H|$. The denominator is explicit, independent of $f$, and nowhere zero on the entire marked orbit.

In particular take any product $\chi$ of designated determinants fixed on comparisons, meaning $\chi(H)=1$. Then the polynomial $P_\chi(w,I)$ agrees with the desired sign at **every** ternary target in the orbit. At ternary targets off the orbit the construction below gives zero. For a rigid source one can take every single entry of $g$ with degree bound $D$ and the same denominator. More generally one obtains polynomial representatives of all right-$H$-invariant polynomial observations. After Frobenius marking it is the rational group $H$ that matters, regardless of the original geometric stabilizer.

The theorem improves the degree and nonvanishing conclusions of *A polynomial-degree separating equation for every fixed ternary sign after Frobenius marking*. The construction uses a transfer from a finite matrix group. The expanded number of terms can be exponential. The uniform construction below places the transfer inside a single coefficient with extra variables. We distinguish existence of a low-degree polynomial from efficient evaluation throughout.

## Summation in the moving frame

Use variable matrices $U_i$ and impose on each column $u$ of $U_i$
$$
u^{[3]}=B_i u.
$$
Replace cubes by the corresponding linear combinations of column entries. These monic reductions with relatively prime leading monomials give a unique reduced form with individual exponents at most two. Let
$$
\mathcal L_B(A)=(-1)^a\left[\prod_j U_j^2\right]\operatorname{rem}_B A,\qquad
C(B)=\prod_i(\det B_i)^{n_i},
$$
where the product in the coefficient runs through all scalar entries. At $B=g^{[3]}g^{-1}$ this is the sum of $A$ over all solutions divided by $C(B)$. Indeed each column solution set is $g_i k^{n_i}$. The polynomial
$$
\Delta_B(v)=\det(B-\operatorname{diag}(v_1^2,\ldots,v_n^2))
$$
on a column satisfying the equation is $\det B$ at zero and zero otherwise, since a nonzero $v$ is a kernel vector. Apply it to the differences from a specified solution, taking the product over columns. These $3^a$ polynomials give interpolation on the grid, with common leading coefficient $(-1)^a$ and value $C(B)$ at the selected point.

## Transfer with no division by the group order

Define the single monomial
$$
M(U)=\prod_i\prod_{r\ne s} (U_i)_{rs}^2.
$$
Then for every $g\in G(\bar k)$,
$$
\sum_{\gamma\in\Gamma} M(g\gamma)
   =(-1)^a\prod_i(\det B_i)^{n_i-1}. \tag{1}
$$
Indeed multiply $M$ by $\prod_i\det(U_i)^2$. The product has total unknown degree exactly $2a$. Any cube replacement strictly lowers this degree. The coefficient of the top monomial before reduction is one, since the determinant factors must use just the diagonal entries in both copies. On the grid, singular tuples vanish and each remaining determinant square equals $\det B_i$. The interpolation formula proves (1). The degree $2(a-b)$ of $M$ is minimal for a polynomial in the unknowns with nonzero sum over the full finite group at $g=1$, since smaller degree gives zero after inserting the determinant squares and extracting the top coefficient.

Choose one representative $r$ for each coset $Hr$ in $\Gamma$ and put
$$
W_H(U)=(-1)^a\sum_{Hr\in H\backslash\Gamma} M(Ur).
$$
It follows at once that
$$
\sum_{h\in H} W_H(gh)=\prod_i(\det B_i)^{n_i-1}. \tag{2}
$$
Only the sum on the left needs to be canonical. The weight need not be invariant, and different choices can give different polynomials. One can alternatively use a Sylow three-subgroup $S$ in the transfer, and divide the weight by $[H:S]$ in $k$. Indeed sum (2) for $S$ over the pieces $hS$ of $H$. The right side is unchanged on replacing $g$ by $gh$.

## The coefficient formula

At target tables $w$ form all vector comparison errors $v_e$. For example, for a bilinear arrow with output vertex $l$ and basis inputs $u,v$ take $w_e(U_i u,U_j v)-U_l x_e(u,v)$. Define
$$
F=\prod_i\det(U_i)^2\prod_e\Delta_{B_{o(e)}}(v_e),\qquad
P_f=\mathcal L_B(F W_H f).
$$
On the moving grid with $w=gx$ the errors are solutions of the corresponding column equations, since each $U_i$ is $g_i$ times a ternary matrix. Consequently $F$ is supported on $gH$ and has common value $Q(B)\prod_i\det B_i$ there. Equations (1) and (2) now give exactly
$$
P_f(g\tilde x)
=\frac{Q(B)\prod_i\det B_i}{C(B)}\ f(g)\prod_i (\det B_i)^{n_i-1}
=Q(B) f(g).
$$
At an arbitrary ternary target with $B=I$, the same indicators exclude all terms if there is no comparison.

Give matrix unknowns weight one half and data variables weight one. Each cube replacement preserves weight. The comparison errors in arities zero, one and two have weights at most $1,3/2,2$ respectively, so $F$ has weight at most $b+D$. The transfer weight costs $a-b$, and $f$ costs at most $d/2$. Taking the top coefficient removes weight $a$, proving the bound. In particular the degree of the numerator **does not grow with the order of the stabilizer**. The cost of forming the weight and that of extracting the coefficient are separate questions.

## A short weight with nonzero trace at the base point

Without a transversal there is also a uniform construction of a smaller weight if nonvanishing at the source suffices. Use the fixed coordinate order inside each vertex. Write $B^+$ for the subgroup of $\Gamma$ of upper triangular matrices, and $U^+$ for its unitriangular part. Put $S=H\cap U^+$, with $|S|=3^r$. It need not be Sylow. We give a polynomial-size weight of degree $2(e+r)$ where $e=\sum_i\binom{n_i}{2}$. Note $e+r\le 2e=a-b$.

In the ambient strictly upper triangular positions order entries by increasing distance from the diagonal, breaking ties arbitrarily. Successively require that earlier entries vanish on $S$. At each step the current entry is additive on the remaining subgroup because all cross terms involve shorter distances. Call it a pivot if the image is nonzero. The $r$ pivot values give a bijection $S\to k^r$. Indeed within a fiber of preceding values, right multiplication by the subgroup fixing those positions adds its current entry, again by the shorter-distance observation. Nonpivot values are forced. The same bijection holds on a coset $h S$ inside $H\cap B^+$, since left multiplication by $h$ scales each new entry by a nonzero diagonal entry and adds only known terms.

Therefore
$$
W_*(U)=\prod_{\text{below diagonal}}(1-U_{ij}^2)
           \prod_{\text{pivot positions}} U_{ij}^2
$$
sums on $H$ to $[H\cap B^+:S]\,2^r$, nonzero in $k$. The index is prime to three because it is the order of a diagonal sign group. Indices on entries are taken separately within each vertex.

For completeness these pivots are computable without an oracle. On the vector of tables the group $U^+$ acts unitriangularly, ordering basis letters so that differences raise levels and reversing levels on dual positions, then adding levels on tensor products. Stabilize the source data one level at a time. On the subgroup preserving all preceding levels the next error is additive, since in $pqx-x=p(qx-x)+(px-x)$ the action on the current error layer is trivial. Impose its scalar coordinates successively. Begin with an ordered list of elementary shears, one per upper position in the distance order. It gives unique ordered products with exponents zero, one or two. For each coordinate homomorphism with nonzero image take the last list entry with nonzero value. Correct each earlier entry by right multiplication by a power of that entry to make its value zero, then delete the chosen entry. Leading positions of survivors are unchanged. The ordered products are distinct by those positions and number exactly the kernel order. The final list has leading positions exactly the pivots of $S$.

The polynomials
$$
\mathcal L_B(FW_* f),\qquad \mathcal L_B(FW_*)
$$
therefore give the same ratio $f(g)$ wherever the second is nonzero, with degree bound $D-e+r+\lfloor d/2\rfloor$ for the first and $D-e+r$ for the second. Indeed the weight cost is $e+r$ in place of $a-b$. The denominator is nonzero at $\tilde x$. Over a sufficiently large extension one can use a generic translate of an isomorphic target, with the usual polynomial root bound after clearing the determinants of the translating matrices. In the rigid case one can simply use weight one.

This last construction gives a short expression **inside** the coefficient with no input generators. It gives no general short circuit for the extracted value. The global formula has an explicit denominator and potentially many summands inside the coefficient. Neither construction asserts an unrestricted polynomial-time reduction.

## A uniform global extraction without generators

**Strengthening.** One can specify $P_f$ with the same degree bound by a single coefficient of a polynomial-size circuit, using polynomially many additional ternary summation variables. The input consists of $x$ and a polynomial-size, polynomial-degree circuit for $f$ satisfying the invariance hypothesis. There is no input describing $H$. The denominator remains exactly $Q(B)$ on the whole geometric orbit. Only the **description** of the extraction has been made efficient.

For each complete source flag tuple $T$ let $S_T=H\cap U_T$ where $U_T$ acts trivially on its graded lines. Use one canonical code per flag. By the [flag count](twentyone-modular.md),
$$
c=\sum_T [H:S_T]=|H|/3^{v_3(|H|)}\pmod 3,
\qquad c^2=1.
$$
Use the flag pair test on the self-comparison to write $c$ as a sum over polynomially many ternary variables with a polynomial-time predicate. This step does not evaluate $c$.

Choose a transversal $R_T$ for $S_T\backslash\Gamma$ **by a polynomial-time membership test**. Compute generators of $S_T$ using the unitriangular calculation. For $r\in\Gamma$ require $r^{-1}$ to be the normalized element of $r^{-1}S_T$ by the [column test](twentyone-arithmetic.md). Now use
$$
W(U)=(-1)^a c\sum_T\sum_{r\in R_T} M(Ur).
$$
Indeed for one $T$, summing over $h\in H$ and $r\in R_T$ covers every element of $\Gamma$ exactly $[H:S_T]$ times in the product $hr$. Equation (1) and $c^2=1$ give (2) with $W$ in place of $W_H$.

Replace the factor $c$ and both sums by independent witness variables. Each deterministic predicate or matrix reconstruction on these ternary variables can be implemented by bounded-arity gates over $k$, inserting the gate indicators of the modular counting proof with one fresh variable per gate. Invalid encodings receive weight zero. In particular use actual ternary variables for the entries of $r$, constrained by the predicate. Use the top-square coefficient, including its summation sign, on the extra variables with cube relations $z^3=z$. Apply $\mathcal L_B$ on the original variables. These extractions commute, as their monic reductions use disjoint variables. Their product is one coefficient. Extra variables have weight zero for the data degree calculation. The dependence on $U$ before summing is still just the degree $2(a-b)$ of $M(Ur)$ in the transfer factor.

This construction retains the explicit denominator and the degree bound even when a Sylow subgroup cannot be supplied. It replaces the need to specify many coset representatives individually by extra ordinary ternary coefficient variables. For $f=\chi$ fixed on comparisons, or for a freely chosen matrix entry on rigid diagrams, this gives a uniform reduction of the desired value to the resulting extraction.

## An alternative weight with no auxiliary grid for a given three-subgroup

Let $S\le H$ be a given three-subgroup. There is a polynomial-size circuit, using divisions only by powers of marking determinants, for a weight $W_S(U,B)$ with
$$
\sum_{s\in S} W_S(gs,B)=1,\qquad B=g^{[3]}g^{-1}.
$$
We do not bound the formal degree of that circuit by a polynomial. It directly handles geometric frames where ternary equality tests on entries of $g$ are unavailable.

First let $d$ be a nonzero column with $d^{[3]}=B d$. A row $\lambda$ satisfying $\lambda d=1$ is obtained by writing
$$
1-\Delta_B(d)/\det B=\lambda d .
$$
Telescope the changes in the determinant while subtracting the diagonal squares one by one. Each change is divisible by the corresponding $d_i^2$, giving the row by minors and multiplication without division by a coordinate. The left side is one. Put
$$
P=I-d\lambda,\qquad \eta=\lambda^{[3]}B-\lambda,\qquad B'=B(I-d\eta).
$$
Then $\eta d=0$, so $\det B'=\det B$. For any solution $v$ write $t=\lambda v$ and $x=Pv$. We have $t^3-t=\eta v=\eta x$ and therefore
$$
x^{[3]}=B x-Bd(t^3-t)=B'x.
$$
This projects away $d$ while retaining a Frobenius equation with invertible marking. Repeat on the projected columns of an independent list. Pull each new row back through the preceding projections. The resulting row matrix times the original list is upper triangular with diagonal one. Inverting that unitriangular matrix gives a left inverse for the list, with the stated circuit bounds by reuse of subexpressions.

Use bases adapted to $S$, and the successive subgroups $S_{j-1}$ and displacement spaces $D_j$ of the [column test](twentyone-arithmetic.md). For a comparison matrix tuple $U$ at a moving frame, take the above left inverse $L_j$ on the columns $U D_j$ in a fixed basis of $D_j$. Insert the factor
$$
(-1)^{\dim D_j}\prod_{\nu=1}^{\dim D_j} (L_j U v_j)_\nu^2 .
$$
Multiply over $j$ for $W_S$. In each fiber of earlier columns the new column varies over $Uv_j+U D_j$ with ternary parameters, and $L_j$ is constant on this fiber since $D_j$ lies in the earlier span. The new factor sums to one over distinct choices by $\sum_{a\in k}(z+a)^2=-1$. Sum from the last column backwards. This proves the assertion. If $S$ is Sylow the trace over $H$ is the nonzero constant $[H:S]$. The preceding uniform construction also removes the need to supply $S$.
