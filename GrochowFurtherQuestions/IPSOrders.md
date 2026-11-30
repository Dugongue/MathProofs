# IPS degree–size tradeoffs and incomparable minimal proof degrees

We use the Grochow–Pitassi Ideal Proof System. A certificate for the unsatisfiability of $F=(F_1,\ldots,F_m)$ is a polynomial $C(x,y)$ with $C(x,0)=0$ and $C(x,F(x))=1$. Size counts gates or wires of a bounded-fanin arithmetic circuit, and degree means total degree of the certificate before substituting the axioms. A Hilbert-like certificate is linear in the $y$ variables. The results below are informal proofs. [Grochow and Pitassi, definitions and open questions](https://www.cs.toronto.edu/~toni/Papers/jacm-gp.pdf#page=40)

## 1. An explicit degree–size separation for Open Question 7.2

Over every field there are explicit systems of linear and quadratic equations with $\Theta(N)$ input variables and axioms having the following two properties.

- The minimum size of certificates of degree at most $N$ is $\Theta(N)$. A degree-one certificate attains that size bound.
- There is an $O(\log N)$-size Hilbert-like certificate of degree $\Theta(N^2)$.

The circuit-size separation is $\Omega(N/\log N)$ even though the lower bound allows arbitrary IPS certificates. This answers the existence of a nontrivial separation asked in Q7.2. The thresholds here are chosen for this construction. The question also highlights other degree regimes. [Grochow–Pitassi, Open Question 7.2](https://www.cs.toronto.edu/~toni/Papers/jacm-gp.pdf#page=40)

Take the disjoint union of two inconsistent systems. The first has $N$ variables and the $N+1$ equations
$$
x_1=0,\quad x_{i+1}-x_i=0\ (1\le i<N),\quad 1-x_N=0.
$$
Their sum is one, giving a degree-one Hilbert-like certificate of size $O(N)$. Deleting any individual equation leaves a solution, using all ones, all zeros, or a change from zero to one immediately after the missing equality.

The second system has variables $a_0,\ldots,a_L,b$, where $L=\lceil 2\log_2N\rceil$ and $M=2^L$. Its equations are
$$
A=a_L=0,\qquad
B_i=a_{i+1}-a_i^2=0\ (0\le i<L),\qquad
V=1-a_0b=0.
$$
This is inconsistent because $A=B_i=0$ forces $a_0=0$. The squaring chain is a standard device for producing large Nullstellensatz degrees. The Laurent substitution below tests the degree of general IPS certificates, and the first system supplies a distinct cheap-degree alternative. [Kollár, effective Nullstellensatz background](https://doi.org/10.1090/S0894-0347-1988-0944576-7)

Every IPS certificate for the second system has degree at least $M+1$. Indeed, specialize all actual inputs to Laurent polynomials in $T$, with $a_i=T^{2^i}$ and $b=T^{-1}$. All actual axiom values are zero except $A=T^M$. Every monomial surviving substitution has at least one factor $y_A$, because $C(x,0)=0$. If the total degree is at most $M$, that factor contributes $T^M$ and at most $M-1$ other factors can contribute a negative power, each equal to $T^{-1}$. Every surviving Laurent monomial has strictly positive exponent. Thus the value after substitution cannot equal one. The argument holds over every field.

Suppose a certificate for the disjoint union of degree at most $N$ ignores a placeholder from the first system. Specialize the first-system inputs to a point satisfying every equation except that omitted one, and set all its formal placeholders to zero. The two certificate identities now give a certificate for the second system, of degree at most $N<M+1$. The original circuit must therefore depend on all $N+1$ first-system placeholders. A bounded-fanin circuit with that many distinct essential input variables has $\Omega(N)$ gates and wires, by the fan-in bound on its connected output subgraph.

For the short high-degree certificate write $U_i=a_i b^{2^i}$ and set
$$
R_0=y_V,\qquad
R_{i+1}=(1+U_i)R_i-b^{2^{i+1}}y_{B_i},\qquad
H=R_L+b^M y_A.
$$
On the axiom image, $R_0=1-U_0$. If $R_i=1-U_i$, then
$$
(1+U_i)R_i-b^{2^{i+1}}B_i
=1-U_i^2-(U_{i+1}-U_i^2)=1-U_{i+1}.
$$
Thus $H$ evaluates to one. It is linear in the placeholders and evaluates to zero at zero placeholders. Repeated squaring supplies every needed power of $b$ in $O(L)$ operations, and the recurrence has $O(L)$ more operations. The degrees in its expansion are at most $M+L$: the coefficient multiplying $y_V$ has degree at most $\sum_{i=0}^{L-1}(2^i+1)=M-1+L$, and the remaining terms meet the same bound after accounting for their placeholders. Its degree is at least $M+1$ by the lower bound just proved. Since $N^2\le M<2N^2$, this proves the claimed degree and size.

### A fixed-width Boolean version

For each fixed $0<\alpha<1$ there is also a fixed-width unsatisfiable CNF family over $\mathbb F_3$ on $\Theta(N)$ variables with minimum size $\Theta(N)$ at degree at most $cN^\alpha$, for a constant $c>0$, and size $O(N^\alpha)$ at a larger degree of order $N^\alpha$. Use all Boolean axioms and the following two disjoint branches.

The first branch on $N$ variables has unit clauses forcing $x_1=1$ and $x_N=0$, and both implications between each neighboring pair. The two clause-falsity polynomials for a neighboring pair differ by $x_i-x_{i+1}$. The two unit-falsity polynomials and these differences telescope to one, giving a degree-one certificate of size $O(N)$. For any omitted forward implication $x_i\Rightarrow x_{i+1}$, a true prefix and false suffix satisfy every other clause, including all reverse implications.

The second branch is an odd-charge Tseitin contradiction on a bounded-degree expander with $m=\Theta(N^\alpha)$ edges. We take an expander family for the usual linear Polynomial Calculus degree lower bound (and may select $N$ along the corresponding sequence of sizes). The Boolean clause encoding and Boolean axioms have degrees bounded by an absolute $\Delta$. A general IPS certificate of degree $d$ expands as a sum of monomials each containing one or more placeholder factors. Keep one placeholder in each monomial and substitute all the others. This gives a Nullstellensatz certificate of product degree at most $\Delta d$, which yields a Polynomial Calculus proof of that degree by writing the coefficient monomials separately. The published Tseitin lower bound thus forces IPS degree at least a constant multiple of $m$. The same omission argument in the first branch gives the size lower bound $\Omega(N)$ below that cutoff. [Buss, Grigoriev, Impagliazzo and Pitassi, Tseitin degree lower bounds and Boolean translation](https://mathweb.ucsd.edu/~sbuss/ResearchWeb/lineargaps/journalfinal.pdf)

For the short proof, let $Y_v$ be the sum of the clause placeholders at vertex $v$, $b_e$ the Boolean placeholders, and $\sigma_v$ the charge. On the image of the axiom map, multilinear interpolation on the Boolean cube gives
$$
1-2Y_v=(-1)^{\sigma_v}\prod_{e\ni v}(1-2x_e),
\qquad (1-2x_e)^2=1+4b_e.
$$
Consequently
$$
G=\frac12\left(\prod_v(1-2Y_v)+\prod_e(1+4b_e)\right)
$$
vanishes formally on the actual axiom outputs, and $G(0)=1$. Thus $1-G$ is an ordinary IPS certificate of size $O(m)$ and degree $\Theta(m)$. This gives the Boolean separation, at a low-degree cutoff sublinear in the total variable count. [Geometric IPS Tseitin construction](https://github.com/Dugongue/MathProofs/blob/main/GrochowQuestionProofs/TseitinDegree.md)

## 2. Continuum many minimal degrees in a genuine IPS coset

In characteristic zero there are families of algebraic systems whose IPS certificate cosets have continuum many pairwise incomparable minimal degrees for p-projections. Among polynomially bounded certificates their full set of minimal degrees for circuit-oracle reductions is exactly the set of binary sequences modulo eventual equality. The system families have only four axioms, linearly many variables, and polynomial degree. Their coefficients come from a nonuniform diagonal construction. These are answers to the incomparable-minima clause of General Question 7.4 for nontrivial certificate cosets, strengthening the earlier ideal examples. The p-projection result gives existence of continuum many minima. The classification of all minima here is for circuit reductions. [Grochow–Pitassi, General Question 7.4](https://www.cs.toronto.edu/~toni/Papers/jacm-gp.pdf#page=41)

### Multilinear rows excluding recovery from a proper projection

We first construct two $n$-variable multilinear families $g_{1,n},g_{2,n}$ over the integers. Every linear and quadratic coefficient is nonzero. In addition to exact-pair independence, we require exclusion of polynomial-size recovery of either row from any one proper coordinate projection of that same row. A coordinate projection substitutes a scalar or a variable for each input, and is proper here if fewer than $n$ distinct variables occur in its substitution list.

For clarity, exact-pair independence means that obtaining $g_{i,n}$ by circuits of polynomial size using any collection of other rows of polynomially bounded indices is impossible at all sufficiently large $n$. The one proper projection, in the stronger exclusion, may also be available as an oracle. Construct the coefficients by the following algebraic-dimension argument. Fix a large $n$, take a circuit description bound $s_n=2^{\lfloor\sqrt n\rfloor}$, and restrict oracle indices to at most $s_n$. There are only finitely many symbols and wiring descriptions under these bounds once field constants are replaced by scalar slots. For one proper projection pattern, the projected row can be specified using at most $3\cdot 2^{n-2}$ free coefficient slots. Indeed, fixing an argument leaves at most $2^{n-1}$ positions. If only variables are used and there is a collision, the monomial count is at most $\prod_j(k_j+1)$, where $k_j$ are the multiplicities of the distinct new variables. Any collision contributes $k_j+1\le(3/4)2^{k_j}$ for $k_j\ge2$. Overapproximate the projection by an arbitrary polynomial in these coefficient slots, independent of the target row.

Fix the values of already chosen other rows and treat future other rows as parameters. The $2^n$ output multilinear coefficients of the indicated oracle circuit are polynomial functions of at most $O(s_n^2)+3\cdot 2^{n-2}<2^n$ free scalar slots, over the function field of the future row coefficients. They obey a nonzero algebraic relation over that function field. Clearing denominators gives a nonzero polynomial relation over $\mathbb Q$ involving the formal target and future rows, which vanishes on the resulting circuit coefficient vectors by a polynomial identity. For the exclusion without a projected oracle the same argument uses just $O(s_n^2)$ free slots.

Process the two row blocks at increasing $n$. On reaching a row, activate the finitely many relations that target it, while retaining all still-active earlier relations as nonzero polynomials in the remaining coordinates. To choose a new integer block, each active relation imposes the nonvanishing of one of its nonzero coefficient polynomials when expanded in coordinates of later blocks. The product of these nonzero polynomials and the desired linear and quadratic coefficient coordinates is nonzero. The integer grid is Zariski dense over $\mathbb Q$, so one integer choice preserves every required relation and every nonzero coefficient. Each active relation has finitely many coordinates and eventually specializes to a nonzero rational scalar. The circuit exclusions therefore hold over every characteristic-zero field, with arbitrary constants allowed. This uses the same online principle as the previously published ideal construction, with the additional coefficient bound for proper projections. [Earlier graph-row construction](https://github.com/Dugongue/MathProofs/blob/main/GrochowQuestionProofs/IdealDegrees.md)

### The certificate coset and the circuit-order classification

For each $n$, use two disjoint variable blocks $(a_j,X_j)$, $j=1,2$, each with axioms
$$
A_j=a_j,\qquad V_j=1-a_j g_{j,n}(X_j).
$$
The two block certificates are
$$
H_{j,n}=y_{V_j}+y_{A_j}g_{j,n}(X_j).
$$
A circuit with an oracle for the row computes $H_{j,n}$. The reverse circuit just sets $y_{V_j}=0$ and $y_{A_j}=1$.

For any polynomial-degree IPS certificate $C_n$, put $y_{A_j}=a_j$, keep the two $V_j$ placeholders $v_j$ free, and subtract one. The result is nonzero, since at $a_j=v_j=0$ its value is minus one. Substituting both $v_j=1-a_jg_{j,n}(X_j)$ kills it. Consider the first of those substitutions to kill the current nonzero polynomial. The corresponding graph equation divides the surviving polynomial. Fix the other block and fix the selected $a_j$ at a nonzero constant, preserving a nonzero polynomial in $(X_j,v_j)$. Such specializations exist over the infinite field. If a previous block was substituted on its graph, its final fixed values are just constants in the original oracle calls.

The elementary graph-factor extraction now gives a polynomial-size circuit for $g_{j,n}$ using the original certificate as oracle. Explicitly, for a nonzero polynomial with a graph factor of multiplicity $m$, differentiate $m-1$ times in its graph variable, using interpolation, to leave a simple root. At a constant point where the root derivative is nonzero, expand the root along the affine line from that point to $X_j$. The new coefficient at each order is determined by the constant nonzero derivative times that coefficient plus the substituted lower-order residual, which is obtainable by univariate interpolation in the line parameter. Polynomial degree bounds throughout give polynomially many oracle gates, and setting the line parameter to one recovers the graph function. The nonzero scalar $a_j$ then gives $g_{j,n}$. [Graph-factor extraction with degree bounds](https://github.com/Dugongue/MathProofs/blob/main/Grochow66Fallout/Independence.md)

For a binary selector sequence $s\colon\mathbb N\to\{1,2\}$, write $H_s=(H_{s(n),n})_n$. Every polynomially bounded certificate family is above a selector family in the circuit order by the recovery at each index. If $H_s\le_c H_t$, then exact-pair independence forces $s(n)=t(n)$ for all sufficiently large $n$: at every index of disagreement, all queried rows omit the exact target $(s(n),n)$, including when several oracle indices are allowed. Conversely eventual equality is enough for equivalence. If any certificate lies below $H_t$, the selector it dominates must thus be eventually $t$, proving that $H_t$ is minimal. Every minimal degree equals some selector since every certificate family dominates one. The quotient of binary sequences by eventual equality has cardinality continuum.

### Minimality for p-projections

Fix any family $C\le_p H_t$. At every sufficiently large index $n$, the graph-factor argument recovers one of the two rows at index $n$ from $C_n$. Since $C_n$ is a projection of a selected $H_{t(m),m}$, exact-pair independence forces $m=n$ and the recovered row to be $g_{t(n),n}$. The stronger exclusion now forces the $n$ arguments of that row to be sent to distinct variables. A proper projection of the row together with the substitutions for the two outer placeholders would otherwise compute $C_n$ and then recover the row with polynomial-size overhead.

Write the projected expression as $u+v\, g_{j,n}(Z)$, where $j=t(n)$, each of $u,v$ is a variable or a scalar, and $Z$ consists of $n$ distinct input or placeholder variables. At $y=0$, at least $n-4\ge2$ of the row arguments remain distinct ordinary variables. The polynomial in the remaining arguments has degree at least two because all its quadratic coefficients are nonzero. If $v$ were a nonzero scalar or an ordinary variable, the resulting expression could not vanish at $y=0$, since $u$ is at most linear. If $v$ were zero, $u$ alone could not be a certificate: evaluating at zero placeholders forces $u$ to be zero or a placeholder, and every axiom is nonconstant. Thus $v$ is a placeholder. The zero-placeholder identity forces $u$ to be zero or a placeholder. If $u$ is zero or the same placeholder as $v$, the certificate evaluates to a multiple of one nonunit axiom and cannot evaluate to one. So $u,v$ are distinct placeholders.

The two placeholders must belong to the same block, since any two axioms in distinct blocks have a simultaneous zero over the algebraic closure. Within a block $k$, the order must be $u=y_{V_k},v=y_{A_k}$. With the opposite order, on $1-a_k g_{k,n}(X_k)=0$ the supposed certificate equals $a_k$, which is not always one on that locus because $g_{k,n}$ is nonconstant. For the required order, the IPS identity gives
$$
g_{j,n}(Z(x,F(x)))=g_{k,n}(X_k)
$$
by cancellation of the polynomial $a_k$. Set both $a$ variables to zero. Every actual placeholder is then the scalar zero or one. The right side depends on every one of its $n$ variables, so the $n$ slots of $Z$ must be precisely the original $X_k$ variables in some order. The displayed identity then implies $k=j$ by exact-pair independence. Hence $C_n$ is a variable renaming of $H_{j,n}$, and the inverse renaming is itself a projection.

This proves p-minimality for every $H_t$. Two distinct eventual selector classes remain incomparable under p-projections since they are incomparable under circuit reductions. In particular the same four-axiom systems give continuum many incomparable minima in a nontrivial coset under either reduction.

## 3. Exactly which targets admit rational IPS certificates

Grochow and Pitassi ask informally after Example A.7 for a characterization of when a rational IPS certificate exists. The exact answer is the intersection of the isolated primary components of the axiom ideal. This works over any coefficient field and gives a direct criterion for completeness on each individual axiom ideal. A closely related denominator rule gives a sound and complete version for radical membership, formalizing the proposed change to the denominator condition. [Grochow–Pitassi, Definition A.2 and Example A.7](https://www.cs.toronto.edu/~toni/Papers/jacm-gp.pdf#page=48)

Let $R=K[x_1,\ldots,x_n]$, $I=(F_1,\ldots,F_m)$ be a proper ideal, and $\mathcal P$ its finite set of minimal primes. An isolated primary component refers here to the component with one of these minimal primes as its radical. Put
$$
Q_{\mathfrak p}=IR_{\mathfrak p}\cap R,\qquad
J=\bigcap_{\mathfrak p\in\mathcal P}Q_{\mathfrak p}.
$$
In a primary decomposition, localization at $\mathfrak p$ removes every other component. Since a $\mathfrak p$-primary ideal contracts back to itself from this localization, this formula identifies the isolated components independently of the decomposition.

A RIPS derivation of $G$ has reduced rational certificate $P(x,y)/D(x,y)$ with numerator zero at zero placeholders, value $G$ on the axiom outputs, and $D(x,F(x))$ outside all minimal primes. At the axiom outputs, $P(x,F(x))=G(x)D(x,F(x))$ belongs to $I$ because the numerator is zero at zero placeholders. The denominator is a unit in each $R_{\mathfrak p}$, so $G\in Q_{\mathfrak p}$ for each $\mathfrak p$.

Conversely, let $G\in J$. For every $\mathfrak p$, the colon ideal $(I:G)$ contains some element outside $\mathfrak p$, by the criterion for membership in $IR_{\mathfrak p}$. Finite prime avoidance gives $s\in(I:G)$ outside the union of all these primes. Write $sG=\sum_i H_iF_i$. Then
$$
\frac{\sum_i y_iH_i}{s}
$$
is a rational certificate. If it is reduced by cancellation, its denominator still avoids the minimal primes because it divides $s$. The result also shows that RIPS derives every member of $\sqrt I$ exactly when $IR_{\mathfrak p}=\mathfrak pR_{\mathfrak p}$ for each $\mathfrak p$. Indeed, these equalities give $J=\bigcap_{\mathfrak p}\mathfrak p=\sqrt I$. Conversely localize $J=\sqrt I$ at one minimal prime and observe that all other isolated primary components become the unit ideal. In geometric terminology the condition is that the axiom scheme is generically reduced. The case $I=R$ uses a polynomial IPS certificate.

For the radical-complete variant, permit $D$ precisely when $D(x,F(x))\notin IR_{\mathfrak p}$ for every minimal prime $\mathfrak p$. In each generic Artinian local algebra this requires a nonzero denominator residue. It permits a nonunit residue. The rational identity still lives in the ambient fraction field, as in RIPS. Soundness follows because if $G\notin\mathfrak p$, then $G$ is a unit in $R_{\mathfrak p}$, and $G D(x,F(x))\in IR_{\mathfrak p}$ would force $D(x,F(x))\in IR_{\mathfrak p}$.

For completeness set $S=R\setminus\bigcup_{\mathfrak p\in\mathcal P}\mathfrak p$. The localization $S^{-1}(R/I)$ is Noetherian and zero-dimensional: the only primes of $R$ containing $I$ and disjoint from $S$ are its minimal primes, by prime avoidance and minimality. Thus it is Artinian and decomposes as the product of the generic Artinian local algebras $R_{\mathfrak p}/IR_{\mathfrak p}$. If $G\in\sqrt I$, its image in every factor is nilpotent. Choose in each factor a nonzero element annihilated by $G$. One can take the last nonzero power of $G$, including power zero if $G$ is zero in that factor. The resulting tuple is represented by $D/s$ in $S^{-1}(R/I)$. Its product with $G$ is zero there. Clearing $s$ and then multiplying $D$ by an additional element of $S$ gives $DG\in I$ while preserving the nonzero residue in every factor. Express $DG$ by the axioms and use $D$ as the certificate denominator. Cancellation again preserves nonzero residue, because a factor with zero residue would make the product zero in that factor. This proves radical completeness for the variant.

## 4. Using multiplicative closure to realize joins of proof degrees

Over any infinite field, the circuit-oracle degrees of polynomially bounded IPS certificate families are closed under finite joins in the ambient family-oracle order. The same assertion holds in a multiplicatively closed ideal coset of polynomially bounded arity, including one whose ambient arity is bounded independently of the index, provided at least one variable is available. This is a constructive use of the multiplication property in Open Question 7.5. It uses the order where a reduction may query more than one permitted index of the same oracle family. The existing saturation theorem applies to ordinary growing-arity IPS cosets in this order. The join construction below needs neither growing arity nor a polynomial-size representative. [Grochow–Pitassi, Open Question 7.5](https://www.cs.toronto.edu/~toni/Papers/jacm-gp.pdf#page=41) · [Previous saturation result and its model](https://github.com/Dugongue/MathProofs/blob/main/IdealCosetSaturation/PROOF.md)

Let $C_n,D_n$ be two certificates for the same input system at index $n$. There is a realization in that very certificate coset of the join of their degrees. Choose an existing coordinate $t$ and an integer $k_n>\deg C_n$. Use the certificate
$$
E_n=C_n+t^{k_n}C_n(1-C_n)D_n.
$$
At zero placeholders, $C_n=0$. On the axiom outputs, $C_n=1$. Thus the extra term vanishes at both substitutions and $E_n$ is a certificate. More generally in a multiplicatively closed coset $c+I$ one has $C_n^2-C_n\in I$, so the expression belongs to the same coset. The new degrees and arities are polynomially bounded. Use a nonconstant first factor at each index where at least one of $C_n,D_n$ is nonconstant. If both are scalars at an index in the general coset case, use either one and hardwire both values in the reductions.

Coefficient interpolation in $t$ extracts every homogeneous slot of $E_n$ with respect to that variable. The entire part of $t$-degree less than $k_n$ is exactly $C_n$. The remaining part, shifted down by $k_n$, is $C_n(1-C_n)D_n$. These operations require polynomially many scalar evaluations because the degree is polynomially bounded and the field is infinite.

Write $W=C_n(1-C_n)$ and $P=WD_n$ for the recovered factors. The first factor is nonzero since $C_n$ is nonconstant. Choose a constant tuple $a$ with $W(a)\ne0$. On the formal line $a+u(x-a)$ use interpolation to obtain the coefficient lists in $u$ of $W$ and $P$ up to the required polynomial degree. To divide the latter by the former to order $r=\deg D_n$, write the truncated inverse coefficients of the denominator as
$$
s_0=W(a)^{-1},\qquad
s_j=-s_0\sum_{i=1}^j w_i s_{j-i},
$$
where $w_i$ are the line coefficients of $W$. Multiply the inverse list by the numerator list modulo $u^{r+1}$. The result equals the entire polynomial $D_n(a+u(x-a))$, since its $u$-degree is at most $r$. Evaluate at $u=1$ to recover $D_n$. The only inverse used is an allowed field constant. All degree bounds imply polynomial overhead.

For the actual order claim, the packed polynomial $C_n(X)+zD_n(Y)$, with fresh $z$ and independent copies of the ambient inputs, is an upper bound for both degrees by specialization and subtraction. Any family above both $C,D$ computes it by using the two reductions, potentially querying different permissible indices in one circuit. Therefore the packed family represents their least upper bound in the family-oracle order. It computes $E_n$ by extracting its two parts and evaluating both on the original coordinates. Conversely $E_n$ computes the packed polynomial using the preceding recovery. Its degree is the join, realized by a certificate in the original ring. Repeating the two-input argument gives each fixed finite join. This does not assert join closure for the original single-index order, where a common upper oracle may require different indices for the two reductions.
