# Matrix factors in the adjoint algebra

## 1. The test

For a concise bilinear tensor $T\colon X\times Y\to Z$ over $k=\mathbb F_q$ use the adjoint algebra

$$
 A=\{(a,b)\in\operatorname{End}(X)\times\operatorname{End}(Y)^{\rm op}
                        \mid T(ax,y)=T(x,by)\}.
$$

The two input actions of $A$ are faithful by conciseness. Write them as a left action on $X$ and a right action on $Y$. Let $J$ be the radical and write

$$
                   A/J=\prod_i M_{d_i}(E_i)
$$

with $E_i/k$ finite fields. On the grades of $J^j X$ and $YJ^j$, write $x_{ij},y_{ij}$ for the multiplicities of the natural left and right simple modules at factor $i$. Consider the following tests.

1. All $x_{ij},y_{ij}$ are at most one.
2. Label each factor by $d_i,[E_i:k]$ and the two ordered sequences of multiplicities. Refine these colors on the directed graph of factors with edge label from $i$ to $l$ given by the sequence
$$
             \big(\dim_k \bar e_i (J^a/J^{a+1})\bar e_l\big)_{a\ge1},
$$
where $\bar e_i$ is the corresponding central idempotent of $A/J$. At each step adjoin the multiset of neighboring colors with both directed labels and sort signatures. At stability require the product of factorials of the color class sizes to be at most $(2+N)^c$ for a fixed positive integer $c$, where $N$ is the input length.

**Theorem 1.** On the resulting recognizable family the exact number of rational comparisons, including zero, is in total $\mathsf{FUP}$ with zero on test failure. All three changes of basis are free apart from any simultaneous equations on products of powers of the determinants. Thus ordinary and special-linear comparison lie in $\mathsf{UP}\cap\mathsf{coUP}$. At polynomially bounded characteristic the computation is deterministic polynomial time. One may allow any choice of the two input slots of a three-tensor, dualizing as necessary. The matrix sizes $d_i$, radical lengths, field degrees and number of factors are unrestricted apart from the tests.

This extends [Two filtrations, Theorem 2](Weights.md) from field factors to matrix factors. Simply choosing one primitive idempotent at each factor would miss comparisons moving these idempotents. Simply multiplying by the number of choices can also fail with determinant conditions. We keep track of all basis changes moving the matrix units.

## 2. Recovering the data

Here is a direct radical procedure in the spirit of [Rónyai's characterization](https://www.sciencedirect.com/science/article/pii/S074771710880017X). Regard $X$ as a faithful $A$-module. For analysis only, let $m_i$ be the total multiplicity of factor $i$ on this module. Each $m_i$ is positive, since a lift of the corresponding nonzero idempotent could not act both nilpotently and faithfully. Equivalently a lift of the factor identity missing on all grades would carry each term strictly down, contradicting its nonzero idempotent image modulo $J$.

Put $p=\operatorname{char}k$. Beginning with $B_0=A$, maintain the subspace $B_s$ of elements vanishing in the factors for which $p^s\nmid m_i$. To pass to $B_{s+1}$, for $x\in B_s$ and $y$ in a basis of $A$ take the coefficient of $t^{p^s}$ in $\det_X(1+txy)$ and its unique $p^s$-th root in $k$. Intersect the kernels of the resulting linear functionals. Indeed the determinant is the product of determinants on composition factors. For $x\in B_s$ the indicated root equals

$$
        \sum_{p^s\mid m_i} (m_i/p^s)
                       \operatorname{Tr}_{E_i/k}\operatorname{tr}(x_i y_i).
$$

Here $x_i,y_i$ are residues and the inner trace is the matrix trace. This follows by writing each surviving power as a $p^s$-th power, then taking the linear coefficient. The matrix trace pairing followed by the field trace is nonsingular. Varying $y$ therefore gives exactly $B_{s+1}$. Only values on basis pairs are required. Once $p^s>\dim_k X$ the subspace is $J$. Use [Slices, Section 2](Slices.md) on $A/J$ to compute the fields, matrix sizes and quotient matrix units. The grades are $A/J$-modules, so all tests now use just linear algebra. All color data are comparison invariants.

Lift a full system of matrix units from $A/J$ to $A$. For completeness, lift all diagonal idempotents successively in the corner complementary to the previously lifted ones. If $x^2-x$ belongs to $J^t$, then for $x'=3x^2-2x^3$ the new error belongs to $J^{2t}$ by the polynomial identity, and $x'-x$ belongs to $J^t$. The last diagonal idempotent is the complement. Within one factor choose lifts $u_a,v_a$ of the units in positions $(a,1),(1,a)$ in the corresponding corners. In the first corner $v_a u_a$ is invertible, being identity modulo the radical. Correct $v_a$ by the inverse on the left. Then $v_a u_a$ is the first idempotent and $u_a v_a$ is the $a$-th since the difference from the latter is an idempotent in the radical. For $a=1$ take the first idempotent twice. The products $u_a v_b$ now give the required matrix units $f^i_{ab}$. This is the usual [lifting of idempotents](https://math.mit.edu/~etingof/representationtheorybook.pdf#page=217) with the connecting maps included.

The refined color test permits listing every possible bijection of factors. Two sides with unequal signatures are rejected. Fix one bijection and align indices throughout. Distinct bijections will count disjoint sets of comparisons because each actual comparison induces a specified map on the simple factors.

## 3. Comparisons respecting chosen matrix units

Set $X_i=f^i_{11}X$, $Y_i=Yf^i_{11}$. Identify each of the $d_i$ copies with these spaces by $x\mapsto f^i_{a1}x$ and $y\mapsto y f^i_{1a}$. In these coordinates $T$ is the sum, over factors and copies, of the restricted maps $T_i$ with the **same output space** $Z$. Indeed moving the first unit to the other argument gives the product $f^l_{1b} f^i_{a1}$, zero unless $i=l$ and $a=b$, and then the first idempotent.

Thus comparison carrying the designated matrix units exactly to their target counterparts is equivalent to comparison on the reduced inputs

$$
             \widehat X=\bigoplus_i X_i,\quad
             \widehat Y=\bigoplus_i Y_i,\quad
             \widehat T(x,y)=\sum_i T_i(x_i,y_i),
$$

preserving each specified summand and with one common map on $Z$. The forward direction follows from intertwining all the units. Conversely on repeating each map $d_i$ times the full equation holds, and this repetition is forced by the units. The reduced outputs still span $Z$.

Filter $X_i$ by $f^i_{11}J^j X$ and $Y_i$ by $YJ^j f^i_{11}$. Each nonzero grade is one-dimensional over $E_i$ by the first test. A comparison of the reduced data extends by repetition to the full tensor, and hence conjugates its adjoint algebra and transports its radical. Since the units match, on each nonzero grade it therefore acts by a field twist and a multiplier. Order the summands and concatenate their flags. Apply [Two filtrations, Sections 2–5](Weights.md), allowing strict triangular shears only within each specified summand. The proof there works verbatim with this smaller group. It is a product of unitriangular groups normalized by the multipliers and twists, and the displacement and stabilizer steps use its actual generators. Allowing independent twists over repeated occurrences does not produce extra maps because the full tensor equation is imposed. Thus we can count these aligned comparisons. In their full input determinants use the $d_i$-th powers of the corresponding reduced determinants. The change to the repeated bases has to be included on both sides. The output map is unchanged.

## 4. Removing the alignment

Work in the target algebra $A'$ with fixed target units $f'$. Every full comparison induces an algebra isomorphism by conjugation on the two inputs. Its transported matrix units, for the fixed factor bijection, are simultaneously conjugate to $f'$ by a member of $(A')^\times$. Modulo the radical this is true because a complete system of matrix units inside a matrix algebra over a field comes from an ordered basis. A unit modulo the radical lifts to a unit. If two systems $a^i_{jl},b^i_{jl}$ now agree modulo the radical, put

$$
                          u=\sum_{i,j} b^i_{j1} a^i_{1j}.
$$

Then $u\equiv1$ modulo the radical and $u a^i_{jl}=b^i_{jl}u$ for all indices, as required.

Each unit $u\in(A')^\times$ acts on the target by $(x,y,z)\mapsto(ux,yu^{-1},z)$, preserving the tensor. It conjugates both components of the adjoint action by $u$. Compose this action with an aligned comparison. All comparisons with the specified factor bijection occur and each occurs exactly

$$
                    |C|,\qquad C=C_{(A')^\times}(f')
$$

times. In fact for a fixed full comparison the choice of $u$ must conjugate $f'$ to its transported system, a coset of $C$, and then the aligned comparison is determined. The multiplicity statement survives determinant restrictions imposed on the **composite**.

To compute $|C|$, let $C_0$ be the linear centralizer of the units in $A'$. Its reduction modulo $J'$ is the product of the scalar centers of the matrix factors. Surjectivity onto that product follows by lifting each scalar to a first corner and summing its transports to the other diagonal corners by the matrix units. Thus

$$
                |C|=q^{\dim(C_0\cap J')}\prod_i (|E_i|-1).
$$

For the unrestricted unit $u$ introduce one extra parameter $\delta_i\in E_i^\times$ per factor for its matrix determinant in the semisimple quotient. Each list occurs

$$
              q^{\dim J'}\prod_i \frac{|\mathrm{GL}_{d_i}(E_i)|}{|E_i|-1}
                                                                    \tag{2}
$$

times, counting lifts across the radical. The corrections to the two input determinants are respectively

$$
        \prod_i N_{E_i/k}(\delta_i)^{\sum_j x_{ij}},
        \qquad
        \prod_i N_{E_i/k}(\delta_i)^{-\sum_j y_{ij}}.
$$

These follow by multiplying on the radical grades and taking norms. In particular their exponents count simple copies, not dimensions of those copies.

Include these variables with the equations $\delta_i^{|E_i|-1}=1$ in the final determinant stage of [Two filtrations, Section 5](Weights.md). They are independent parameters with trivial twist action, and the correction is monomial. At a fixed twist one uses the enlarged system. For varying twists the determinant image still factors through the three corrected determinants over $k$, so the same primary image bound applies. More explicitly, the reduced comparison group before determinant constraints is enlarged by the direct product of these independent multiplicative groups. The characters on the input summands are their individual determinants raised to $d_i$, multiplied over $i$ and by the norm corrections. This is a homomorphism on the enlarged homogeneous group. For comparisons it is translated by the known basis factors. Thus the fixed-twist tests and the abelian quotient argument apply to exactly these parameters.

Multiply the resulting count by (2), divide by $|C|$, and sum over the factor bijections. This proves Theorem 1. All choices of units for the proof of surjectivity are counted algebraically. The only nondeterminism in the algorithm consists of the uniquely verified arithmetic transcripts. $\square$

## 5. Geometrically indecomposable examples

Take $b\ge3$, extensions $E_i/k$, $R_i=E_i[t]/(t^{n_i})$ with $n_i\ge2$, and any positive integers $d_i$. Use $R=\prod_i R_i$, $K=k\cdot (1,\ldots,1)$, and

$$
     X=Y=\bigoplus_i R_i^{d_i},\qquad
     T(x,y)=\left(\sum_{a=1}^{d_i} x_{ia} y_{ia}\right)_i+K
                        \quad\text{in }R/K .
$$

This is concise by testing a single coordinate at a time. Its adjoint algebra is $\prod_i M_{d_i}(R_i)$. Indeed for arguments supported in one factor each, the difference in the adjoint equation before quotienting has support in at most two factors. Membership in $K$ forces zero, so the exact equation in $R$ holds on all pairs by bilinearity. Different factors cannot mix by nondegeneracy. Within each factor test the equation on arguments with just one nonzero coordinate each. The two corresponding coordinate maps $f,g$ must satisfy $f(x)y=xg(y)$, forcing multiplication by the same element of $R_i$. This is the full matrix algebra and the transpose action on the other argument.

Every nonzero grade for an individual factor has simple multiplicity one. Choose the triples $(d_i,[E_i:k],n_i)$ distinct so that the second test is automatic. The centroid is just $k$. Indeed the two input parts of any centroid element give an adjoint commuting with all adjoints, by moving insertions through the output operator and using conciseness. Thus they are scalar multiplications by an element $z\in R$ on the corresponding factors. Existence of the output map then requires $zK\subseteq K$, forcing $z\in k$. The same centroid dimension holds after scalar extension by the linear defining equations. A geometric direct sum would give a nontrivial centroid idempotent, so the tensor is geometrically indecomposable.

The sizes of the matrix factors, field degrees and lengths can grow together. The stabilizer already contains the opposite unit actions from Section 4. The matrix factors thus allow large noncommutative groups in a single indecomposable tensor with three independent changes of basis.
