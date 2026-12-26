# Prescribed hypersurfaces and mixed degrees

Let $R$ be a polynomial ring in $n\ge3$ variables over an infinite field. Consider a finite list of positive degrees of minimum $d$, with at least $C_{n-1}$ occurrences of $d$, where $C_{n-1}$ is the [refined sufficient count](StrongRefined.md). The other degrees and their multiplicities are arbitrary.

**Theorem.** Fix any finite list of nonzero homogeneous polynomials before choosing the generators. For a general tuple of generators of the indicated degrees, let $A$ be the quotient by their ideal. For every prescribed polynomial $G$ of degree $a$ and every $T$, multiplication
$$
G: A_{T-a}\longrightarrow A_T
$$
has maximal rank. In particular $\dim(A/GA)_T=\max(0,\dim A_T-\dim A_{T-a})$. The polynomials are tested separately on the same quotient. No smoothness, irreducibility or separability hypothesis is needed.

## Powers of one variable

It suffices first to take $G=x^a$ for a fixed variable $x$. Constants are immediate. For $a>T$ the source is zero. For $T<d$ the assertion is polynomial-ring injectivity. By the [all-degree theorem](AllDegrees.md) for the minimum-degree generators alone, the target vanishes from $2d-1$ on, since $C_{n-1}\ge2^{n-1}$.

Take $d\le T<2d-1$ and $1\le a\le T$. Write $B=R/(x^a)$, $V=\dim B_T$, and $U_i=\dim B_{T-d_i}$ for each active degree $d_i\le T$. Let $U=\dim B_{T-d}$ and $C=C_{n-1}$. We show that the tuple map from the sum of the active spaces $B_{T-d_i}$ to $B_T$ has maximal rank.

If the ambient quotient by the general minimum-degree forms already vanishes at $T$, surjectivity follows at once. Otherwise the notation $e=T-d$, $h=2d-T$ satisfies $h\ge H(e)$ by the vanishing argument of [the refined proof](StrongRefined.md). Thus $2d_i-T\ge H(T-d_i)$ for all active indices by monotonicity.

Work over the algebraic closure. Stratify the nonzero functionals on $B_T$ simultaneously by all filtered pairing ranks of [the layer argument](Strong.md) for all active degrees. Write $k_i$ for the rank of the pairing on $B_{T-d_i}\times B_{d_i}$. Each is positive by monomial factorization. The refined layer estimate applied separately to each index bounds the affine dimension of the stratum by

$$
D=\min_i L_i k_i,\qquad L_i=\max(C,V/U_i).
$$

If $V/U\le C$, all minimum-degree terms have $L_i=C$. Their total rank is at least $D$ by the count assumption. If $V/U>C$, every $L_i=V/U_i$ and hence $\sum_i k_i\ge D\sum_i U_i/V$, with $D\le V$.

Let $P$ be the dimension of the parameter space of tuples. The incidence with projective annihilators on the stratum has dimension at most $P-1+D-\sum_i k_i$, by the independent linear conditions on each generator. When $\sum_i U_i\ge V$ the bound is at most $P-1$ in either case, proving general surjectivity. When $\sum_i U_i<V$ only the second case can occur since at least $C$ summands have dimension $U$. The bound is then at most $P-1+V-\sum_i U_i$. The fiber dimension theorem bounds the general projective annihilator dimension by $V-\sum_i U_i-1$, proving injectivity.

Surjectivity gives $(A/x^a A)_T=0$. In the injective case any identity $x^a g=\sum_i f_i g_i$ of degree $T$ forces each $g_i$ divisible by $x^a$, so $g$ belongs to the ideal. This proves the assertion for powers.

## A fixed homogeneous polynomial

Choose coordinates and scale so that $G(1,0,\ldots,0)=1$, possible by infinitude of the field. Write $G_t=G(x,t x_2,\ldots,t x_n)$, so $G_0=x^a$. Restrict the tuple space first to the nonempty open where all relevant dimensions of $A$ are constant and the vanishing bound holds. This open can be chosen invariant under changes of variables by using the generic ranks of the ideal maps. Maximal rank on the quotient is open there in the tuple and $t$, by adjoining the columns of multiplication by $G_t$ to those of the degree $T$ ideal map. There are only finitely many degrees to test. At $t=0$ all conditions hold for some tuple, hence for that tuple also at some nonzero $t$. An invertible change of variables gives a witness for $G$ itself. Intersect the resulting nonempty opens for all the prescribed polynomials. These rank conditions are defined over the ground field and admit rational tuples by infinitude. $\square$
