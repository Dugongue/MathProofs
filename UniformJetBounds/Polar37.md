# Simultaneous jet bounds for diagonal forms and arithmetic families

Fix $r,d\ge2$. Work over an algebraically closed field of characteristic zero unless reduction is specified. For a homogeneous degree-$d$ form in $n$ variables call the following the jet conclusion. For every finite local algebra $A$ of embedding dimension at most $r$ with residue field the base field, the scheme of $A$-points of the affine hypersurface is an integral complete intersection of dimension $(n-1)\dim A$. In particular this includes every $r$-fold iterated jet scheme in [Mustaţă, Question 5.10](https://arxiv.org/abs/1404.7731). We give two sufficient conditions. Neither covers all smooth projective hypersurfaces at the sharp threshold.

## Statements

For $s\in\{0,\ldots,d-1\}^{r-1}$ cut the integer interval $1,\ldots,d$ immediately after each distinct positive entry of $s$. Write $m_1,\ldots,m_b$ for the lengths of the resulting nonempty pieces and $M=\max_i m_i$. Choose $a$ with $m_a=M$. Put
$$
  B_s=\min\left\{2^{d-1},\ M\prod_{i\ne a}(m_i+1)\right\},
  \qquad B=\sum_s B_s .
$$

1. **Diagonal forms.** Every nondegenerate diagonal form has the jet conclusion for $n\ge B$. In fact any degree-$d$ form smooth away from zero whose restriction to some linear subspace is a nondegenerate diagonal form in at least $B$ variables works. We have $B\le d^r(d+1)^{r-1}$ for fixed $r$ and also $B\le d+(d^{r-1}-1)2^{d-1}$. For cubics this last bound is $4\cdot 3^{r-1}-1$.
2. **Arithmetic families.** Suppose $n\ge d^r$ and the form is smooth away from zero. It suffices that its coefficients are integral at some discrete valuation of a characteristic-zero field of definition and that its reduction is
$$
                       \sum_s\prod_{j=1}^d X_{s,j}
$$
in distinct variables, with any remaining variables unused. This holds with no restriction on the residue characteristic. Consequently for fixed $n\ge d^r$ rational forms with the jet conclusion are dense simultaneously at any prescribed finite set of places of $\mathbb Q$, in the product of the local coefficient spaces. This gives rational examples even at equality without a very general coefficient assumption.

## Dimension transfer

Write $L=\dim A$. We use the origin-fibre test and balanced weights of [Sharp thresholds for iterated jets](../JetThresholdsAndApplications/SharpJets.md), recalling the details needed here. We need only bound the dimension over the vertex by $(n-1)L-1$. Indeed $n\ge d^r\ge4$ in both statements, since $\prod_{i\ne a}(m_i+1)\ge1+\sum_{i\ne a}m_i$ gives $B_s\ge d$. The projective hypersurface is smooth and integral by projective intersection. Over the punctured cone the $A$-points form a smooth irreducible open of dimension $(n-1)L$ by successive affine bundle lifting along one-dimensional socle quotients. Each component must meet it by the $L$ defining equations. Expected codimension yields a complete intersection, hence generic reducedness implies reducedness.

It suffices to test monomial quotients in $r$ parameters. Indeed express $A$ as a quotient by an ideal containing the $L$th power of the maximal ideal and filter by increasing positive weight separating all monomials of degree below $L$. The associated graded is monomial since each weight space of the truncated polynomial ring has dimension at most one. In an adapted basis scale the multiplication constants from weights $i,j$ to weight $k$ by $t^{i+j-k}$. This degenerates the algebra to its graded one and preserves residue. The origin-fibre equations are homogeneous. Thus projectivization and proper upper semicontinuity transfer dimension upper bounds from special to generic fibres, including the empty projectivization. The same principle works under specialization of forms and under taking their Zariski closure when a dimension lower bound is at issue.

## A weighted witness

Write the monomial basis as $z^\beta u^j$ with $0\le j<h_\beta$, where the $r-1$ indices in $\beta$ are nonnegative and the heights are weakly decreasing in each coordinate. For each $s$ independently take either the split product in the arithmetic statement or the polynomial
$$
                  H_s=\sum_{\nu=1}^{M}\prod_{i=1}^b Y_{i,\nu}^{m_i}
$$
in variables private to this block. Add the chosen polynomials over all $s$. Assign the $j$th split variable the vector
$$
                  o_j=(\mathbf 1_{j\le s_k}-s_k/d)_{k=1}^{r-1}.
$$
Assign $Y_{i,\nu}$ the same vector for any $j$ in piece $i$, where it is constant. For each variable give all scalar coefficients of its $z^\beta$ column weight $\|\beta-o_j\|^2$.

In the equation at $z^\alpha$ write $\alpha=dq+s$ coordinatewise. Each term has weight at least $d\|\alpha/d\|^2$ by averaging the $d$ shifted indices, because the offsets in every monomial sum to zero. Equality forces the block $s$ by fractional parts and the unique indices $\beta=q+(\mathbf 1_{j\le s_k})_k$ by equality in averaging. These exist to height $h_\alpha$ as $\beta\le\alpha$. The indices agree within each piece, so powers cause no multinomial factors even in positive characteristic. The initial equation is exactly the chosen polynomial of that block on these columns modulo $u^{h_\alpha}$. Different $\alpha$ use disjoint columns since the variable name gives $s$ and the column index then determines $q$. This degeneration uses only the displayed coefficient equations, by clearing weight denominators, rescaling variables and dividing by the least powers of the parameter. The origin conditions are imposed separately throughout.

Each such equation costs at least $h=h_\alpha$ dimensions before imposing the origin conditions. For a split product this follows by summing orders capped at $h$. For $H_s$ work in characteristic zero. Stratify by the orders $e_{i,\nu}$ of the individual inputs capped at $h$ and set $t=\min(h,\min_\nu\sum_i m_i e_{i,\nu})$. The order conditions already cost at least $M(t/M)=t$. If $t<h$, a minimizing monomial has only nonzero leading coefficients. Divide by $u^t$ and vary the unit part of one factor of this monomial through $h-t$ coefficients, available since $e_{i,\nu}\le t$. It appears in no other summand. Its leading coefficient satisfies a nonzero polynomial equation with finitely many nonzero roots, and each successive coefficient has nonzero linear multiplier at any such root. This costs another $h-t$ dimensions whenever the stratum is nonempty.

Thus the total cost is at least $L$. In any nonzero block $s$ a variable belonging to the first position uses columns with at least one positive index. Its constant coefficient is unused and vanishing at the origin costs at least one further dimension. This proves the required bound for the witness, regardless of smoothness.

## Diagonal restriction

For each $s$ choose the cheaper witness in $B_s$. A split product is a sum of $2^{d-1}$ powers by expanding the signed sum of $(X_1+\sum_{j>1}\epsilon_jX_j)^d$ weighted by $\prod_{j>1}\epsilon_j$ over all signs and dividing by $2^{d-1}d!$. Each monomial of $H_s$ lies in the closure of sums of $\prod_{i\ne a}(m_i+1)$ powers. Indeed apply forward differences of orders $m_i$ and step $t$ in the scalar parameters $v_i$ to
$$
                   (Y_{a,\nu}+\sum_{i\ne a}v_iY_{i,\nu})^d
$$
at $v=0$. Divide by $t^{d-M}$ and take the limit. The result is $d!/M!$ times the desired monomial. Scalar multipliers are absorbed into linear forms over the algebraically closed field.

Consequently the witness on its variable space $W$ lies in the closure of pullbacks of the diagonal form by maps $W\to k^n$. For each monomial algebra the origin-fibre bound is open on forms on $W$, so some pullback satisfies it. The map may be assumed injective since injectivity is dense and $\dim W\le B$ by $2^{d-1}\ge d$ and $\prod_{i\ne a}(m_i+1)\ge b$. Cutting the ambient origin fibre down to this subspace costs at most $(n-\dim W)L$ dimensions, since each component contains the zero tuple. This proves the bound upstairs. The same argument handles an initial restriction to a diagonal subspace.

## Simultaneous arithmetic specialization

For each monomial algebra its basis and multiplication constants are defined over the integers. Apply the projective dimension comparison over the valuation ring to the homogeneous origin-fibre equations in this basis. The all-split witness gives the bound in the geometric special fibre, hence in the geometric generic fibre. The same reduction works independently for every monomial algebra. This proves statement 2 after base change.

For density, impose the indicated congruence at a prime outside the prescribed places. Impose also smooth projective reduction at another fresh prime not dividing $d$ by taking the diagonal form there. Weak approximation on rational coefficient space meets both conditions and any prescribed nonempty local opens. Smoothness follows by properness of the projective singular locus. This argument makes no assertion that the simultaneous jet condition is Zariski open.
