# Subspaces and minimal circuit degrees in a single graph ideal

A single smooth graph cut out by three polynomials can encode projective incidence in its circuit reductions. A point of the projective plane specifies a minimal degree. A projective line specifies a family above exactly the displayed points on that line. Two distinct lines have a **least common lower degree within the ideal**, given by their intersection point. Every common lower family computes that point, including competitors outside the displayed family.

The exact statement uses polynomially bounded degrees. With coefficientwise limits of oracle circuits the same assertions hold even for competitors of unrestricted degree. For two defining equations the construction already gives a single pencil of continuum many pairwise incompatible minimal degrees. Its defining coefficients are specified odd zeta values.

**Context.** This concerns [Grochow, *Complexity in ideals of polynomials*, Questions 6.4–6.6](https://eatcs.org/beatcs/index.php/beatcs/article/download/620/633#page=17). The project’s [ideal degree argument](https://github.com/Dugongue/MathProofs/blob/main/IdealCircuitDegrees/PROOF.md) used independent generic graphs and two-point grids. Its [arithmetic extension](https://github.com/Dugongue/MathProofs/blob/main/GrochowHypoworldsExpansion/ARITHMETIC.md) already gives continuum many minimal polynomially bounded degrees by varying the chosen generator across stages. We use intersections of arbitrary fixed subspaces, allow limits of oracle computations, and recover a graph from a multiple with one black-box query per Taylor coefficient in the limit model. Compare [Bürgisser, Theorem 1.3](https://arxiv.org/pdf/1812.06828#page=5) on approximative factor complexity and the project's [border factor recovery argument](https://github.com/Dugongue/MathProofs/blob/main/BorderFactorRecovery/PROOF.md).

The explicit specialization uses [OpenAI, *Algebraic independence of odd zeta values*, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Algebraic-independence-of-odd-zeta-values-December-11-2026/paper.pdf). The abstract construction only requires jointly algebraically independent coefficients. We make no priority or independent certification claim.

## Construction and conventions

Work over $F=\mathbb R$ or $\mathbb C$. Fix $r\ge2$. At stage $n\ge1$ let $Y=(y_1,\dots,y_n)$, $U=(u_1,\dots,u_r)^{\mathsf T}$, and include $r$ more variables $Z=(z_1,\ldots,z_r)$. Define the column $P_n=(P_{i,n})$ by
$$
P_{i,n}(Y)=\sum_{T\subseteq[n]}\zeta(2j+1)\prod_{\ell\in T}y_\ell,\qquad
j=r\left(2^n+\sum_{\ell\in T}2^{\ell-1}\right)+i,\qquad 1\le i\le r .
$$
The indices are distinct over all stages, rows and monomials. In $F[Y,U,Z]$ let
$$
I_n=(u_i-P_{i,n}:1\le i\le r).
$$
The quotient is $F[Y,Z]$. For a row subspace $V\subseteq F^r$ with basis $v_1,\ldots,v_b$, put
$$
I_{V,n}=(v_i(U-P_n):1\le i\le b),\qquad
F_{V,n}=\sum_{i=1}^b z_i v_i(U-P_n).
$$
Specializing $Z$ recovers any basis equation. Basis changes cost only linear substitutions. We consider $F_V$ for $V\ne0$, with $I_{0,n}=0$.

Use nonuniform polynomial-size arithmetic circuits with scalar constants and gates evaluating oracle polynomials at computed inputs. Allow polynomially bounded oracle indices. The **border** version allows the target at each stage to be a coefficientwise limit of such circuits of the same bounded size. At a fixed stage one can fix the circuit shape along a subsequence and vary only its scalar parameters. Degrees then have a finite bound depending on that shape and the actual oracles. Nested limits are legitimate by continuity on these finite-dimensional coefficient spaces and a diagonal choice of approximants. In particular reductions compose with polynomial overhead, by replacing each oracle call by its approximating circuit.

In the exact order consider families $H_n\in I_n$ of polynomially bounded degree, nonzero at every sufficiently large stage. In the border order we retain eventual nonvanishing but allow any finite degrees. Write $\preceq$ for the reduction in the chosen order. Two equivalent families define one degree. Minimality is taken among those families in $I$.

## Incidence theorem

1. $F_V\preceq F_W$ exactly when $V\subseteq W$.
2. For a fixed finite collection $V_1,\ldots,V_m$ let $J=\bigcap_i V_i$. Every ideal family $H$ below all the $F_{V_i}$ satisfies $H_n\in I_{J,n}$ for all sufficiently large $n$.
3. There is a common lower degree in the ideal exactly when $J\ne0$. If $\dim J=1$ the least such degree is $F_J$. If $\dim J\ge2$ there is no least common lower degree in the ideal.
4. Each one-dimensional subspace gives a minimal degree, and no higher-dimensional subspace does. For $r=2$ one can take the pencil $(u_1-P_{1,n})+a(u_2-P_{2,n})$, $a\in F$, together with its point at infinity.

The assertion about a least common lower degree in part 3 uses both forced ideal membership and recovery of a factor from a black-box multiple. We first prove the membership assertion.

## Information available to several reductions

At a fixed stage take the finite set $D$ of all indices queried by the reductions, together with $n$. For any subspace $V$ let $A_V$ be all multilinear coefficients of $vP_j$ for $j\in D$ and $v$ in a basis of $V$. Work over a field $B$ obtained from $\mathbb Q$ by adjoining the entries of the fixed bases and changes of basis used below, including those for successive intersections and sums. Its transcendence degree $b_0$ is bounded independently of $n$. Write $R(S)=\operatorname{trdeg}_B B(S)$ and $R(S\mid A)=R(S\cup A)-R(A)$. Set $N_D=\sum_{j\in D}2^j$.

Completing a row basis to an invertible matrix shows
$$
(\dim V)N_D-b_0\le R(A_V)\le(\dim V)N_D .
$$
Indeed the full array has rank at least $rN_D-b_0$ over $B$ and a change of basis preserves its generated field. Discarding the other rows costs at most their number of coefficients. This allows arbitrary real or complex subspaces, even when their coordinates depend on some of the zeta constants.

Let $H$ now denote the coefficient set of the stage output. A reduction using $s_i$ scalar parameters gives $R(H\mid A_{V_i})\le s_i$. For exact circuits this follows gate by gate. For limits the output coefficient vector is in the closure of the image of a polynomial map in $s_i$ parameters defined over $B(A_{V_i})$. Every polynomial identity on that map still holds at the limit. In particular any $s_i+1$ coordinates are algebraically dependent over that field.

For two spaces $V,W$, submodularity of transcendence degree yields
$$
R(H\mid A_{V\cap W})\le
R(H\mid A_V)+R(H\mid A_W)+2b_0.
$$
Indeed both coefficient fields contain the intersection-space coefficients and together generate the sum-space field. The excess
$R(A_V)+R(A_W)-R(A_{V+W})-R(A_{V\cap W})$
is at most $2b_0$ by the dimension formula. Iterating gives
$$
R(H\mid A_J)\le\sum_i s_i+2(m-1)b_0 .
$$

Change row coordinates so that the first $\dim J$ rows span $J$, and substitute their graph equations into the output polynomial. Suppose the remaining polynomial is nonzero. There are $t=r-\dim J$ unassigned graph coordinates. If $t=0$ the ideal hypothesis already gives a contradiction. Otherwise the polynomial vanishes on the graph of the remaining $t$ rows. The coefficients of those rows at stage $n$ have transcendence degree at least $t2^n-b_0$ over $B(A_J)$ by the same completion argument, retaining all rows of $J$ at the other queried stages.

Specialize $Z$ to rational constants preserving nonvanishing. Choose two distinct rational values for each $y_i$ so that at each of the $2^n$ grid points the specialized polynomial is nonzero as a polynomial in the $t$ graph coordinates. For this, select a nonzero coefficient in $Y$ and take the product of its evaluations on the formal grid times the within-pair differences. This is a nonzero polynomial in the grid parameters, so it has a nonzero rational-input evaluation.

The $t$ values of the remaining graph rows at each point obey a nonzero relation over $B(A_J,H)$. Their combined transcendence degree over that field is therefore at most $(t-1)2^n$. Grid evaluations are an invertible rational linear transformation of the multilinear coefficients. Consequently
$$
2^n\le b_0+\sum_i s_i+2(m-1)b_0,
$$
impossible eventually. Thus the substitution gives zero identically, exactly membership in $I_{J,n}$. This proves part 2. Part 1 follows by applying this to $F_V$ and $W$, since reduction modulo $I_{W,n}$ kills $F_{V,n}$ precisely for $V\subseteq W$. The converse uses linear combinations of specialized oracle calls.

## Recovering a single graph factor

If $\dim J=1$, write its equation after a fixed linear change as $u-P(Y)$. Any nonzero member of $I_{J,n}$ is a multiple of this polynomial. Specialize extra variables to rational constants preserving the exact multiplicity, obtaining
$$
H^*(Y,u)=(u-P(Y))^a R(Y,u),\qquad R(Y,P(Y))\ne0.
$$
Choose rational $y^0$ with $R_0=R(y^0,P(y^0))\ne0$. Write $Y(t)=y^0+t(Y-y^0)$ and $P(Y(t))=\sum_{j=0}^n p_j(Y)t^j$. Hardwire $p_0$.

**Exact, polynomially bounded degree.** Interpolate in $u$ to obtain the $(a-1)$st derivative $Q$ of $H^*$, with $Q_u(y^0,p_0)=a!R_0$. Having computed $Z_{j-1}=\sum_{i<j}p_i t^i$, the next coefficient is
$$
p_j=-(a!R_0)^{-1}[t^j]Q(Y(t),Z_{j-1}).
$$
Indeed the new coefficient changes that residual by $a!R_0p_j$. Interpolation in $t$ costs polynomially many evaluations since the degree is at most $\deg(H^*)\max(1,j-1)$. Share the previously computed $p_i(Y)$ across evaluations and stages. Summing the coefficients gives $P(Y)$.

**Border, arbitrary degree and multiplicity.** A single new query suffices for each $j$. Put $t=\varepsilon^3$ and evaluate
$$
B_\varepsilon=
\frac{H^*(Y(t),Z_{j-1}(t)+t^j/\varepsilon)}
{R_0(t^j/\varepsilon)^a}.
$$
All denominator factors are scalar constants. The graph difference divided by $t^j/\varepsilon$ is $1-\varepsilon p_j+O(\varepsilon^4)$. The cofactor divided by $R_0$ is $1+O(\varepsilon^2)$ since $t^j/\varepsilon=O(\varepsilon^2)$ even at $j=1$. Hence
$$
B_\varepsilon=1-a\varepsilon p_j+O(\varepsilon^2),\qquad
p_j=\lim_{\varepsilon\to0}\frac{1-B_\varepsilon}{a\varepsilon}.
$$
These are coefficientwise expansions for the fixed stage. Prior coefficients obtained by limits can be substituted by a diagonal choice, storing each once and sharing it. The number of oracle gates is at most $n$, and forming the affine arguments and partial sums needs polynomially many arithmetic gates. The multiplicity only appears in scalar constants. There is no estimate on their precision.

Thus $F_J\preceq H$ whenever $\dim J=1$ and $H$ is an admissible nonzero member of the corresponding principal ideal. In particular for one line $J$ in the vector space, every family below $F_J$ inside $I$ is equivalent to it. This proves part 4. If $\dim J\ge2$, two different lines in $J$ give common lower degrees with no common lower degree themselves by part 2. If $J=0$ no eventually nonzero common lower family exists.

## Scope of the incidence conclusion

For $\dim J=1$ the preceding proof establishes a **least** common lower degree $F_J$. To conclude that every common lower family is equivalent to it one would also need an upper reduction from that family to $F_J$. Ideal membership alone supplies no such upper reduction. Accordingly the uniqueness here concerns the minimal common lower degree. In particular distinct projective lines meet in exactly one displayed point and every common lower family computes that point. The argument supplies no unrestricted-degree exact factor extraction, and the numerical specialization does not yield an analogous lower bound with rational graph coefficients.
