# Compressing arithmetic circuits on transporter matrices

Over $k=\mathbb F_3$ let $A,B$ be feasible based diagrams of linear and bilinear arrows and vector pins. We want a product of determinant signs on their comparisons. Rigid comparisons are a special case. The construction below replaces a bound on polynomial degree by a rank bound measured anew at each gate. It allows products of two previously computed values and auxiliary calculations that need not feed into the output.

**Theorem.** Fix a polynomial arithmetic circuit on forward and inverse comparison entries, with binary gates. Suppose its output on genuine comparisons is the desired sign. Fix $D\ge3$. There is a deterministic construction of an enlarged comparison with a uniquely forced extension of each original witness, in which every gate is a single matrix coefficient. If $w$ is the largest rank in the construction below, total cost is
$$
(N+s+w)^{O(D)},
$$
where $N$ is the original size and $s$ the circuit size. A specified rank cap can be enforced with the same cost up to the first failure. The rank at a gate is minimal for realizing that coefficient on the current linear category. It can decrease after further extensions.

If the final rank is $O(\log(N+s))$, the attainable signs are recoverable by polynomially many ordinary tensor decisions for polynomial intermediate ranks and fixed $D$. If the final coefficient is proved constant by the extended moment equations, no additional decisions are needed. The construction simulates bounded-degree polynomial calculus certificates for circuit values, yet can also prove the direct one-entry sign on the rigid sparse parity family with constant degree and rank one, despite the near-linear degree obstruction in the original variables.

## Moment spaces

For each ordered pair $P,Q$ of the current two objects, use the degree-$D$ polynomial calculus closure of the arrow, pin, inverse and entry field equations in both directions. Thus close their linear span under multiplication by variables whenever the operand has degree below $D$, allowing all degree drops. Let $F_i(P,Q)$ be the image of degree at most $i$ in the truncated quotient. Put $L(P,Q)=F_1(P,Q)^*$. Retain the constant coordinate, so a trivial line acts by that coordinate. For inverse entries use dual vertices with the pairing into a fixed line, giving inverse transpose as a forward action.

Composition substitutes matrix products in forward order and reverse products on inverses. It sends
$$
F_i(P,R)\longrightarrow F_i(Q,R)\otimes F_i(P,Q).
$$
Indeed inverse and arrow errors telescope, and field errors split by additivity of cubing and $(ab)^3-ab=(a^3-a)b^3+a(b^3-b)$. A derived relation of degree $j$ already zero after substitution vanishes in the two degree-$j$ spaces by injection into the degree-$D$ ones. Hence the next allowed multiplication preserves vanishing. Dualizing at $i=1$ gives an associative linear category with identities by genuine evaluations. Each named vertex is a representation. Adding arrows and vertices restricts new moments to old moments, preserving composition and identities.

## Minimal realization at one gate

Start with any named vertex $V$, a vector $v\in V_A$ and a covector $\ell\in V_B^*$. They give a coefficient $f(t)=\ell V(t)v$ on $L(A,B)$. They are external choices, never imposed as fixed pins. For $P=A,B$ form the bilinear matrix
$$
H_P(y,x)=f(yx),\qquad y\in L(P,B),\quad x\in L(A,P).
$$
Define
$$
U_P=V(L(A,P))v,\qquad
K_P=\{u\in U_P: \ell V(y)u=0\text{ for every }y\in L(P,B)\}.
$$
Here the first expression denotes the image of a linear map. Composition carries $U$ to $U$ and $K$ to $K$ across all corners. Thus $C_P=U_P/K_P$ is a representation of dimension $\operatorname{rank}H_P$. The two dimensions agree since a true comparison is invertible. The image of $v$ and the covector induced by $\ell$ realize $f$ on $C$, by using the two identity morphisms. Conversely every representation realizing $f$ factors each bilinear matrix through its corresponding vertex space, proving minimality.

Adjoin $U$ by inclusion into $V$ and $C$ by the quotient arrow from $U$. These force unique actions for genuine comparisons, and the old and new coefficient expressions agree by **linear** consequences of the enlarged arrow equations. In detail, apply the inclusion equation to the coordinates of $v$ in $U_A$ and then evaluate by $\ell$. Its restriction to $U_B$ factors through the quotient, so the quotient equation gives the compressed coefficient. A zero rank allows replacing the coefficient by zero, since its vanishing on all first moments already certifies the linear relation. No rank assertion requires knowing a true comparison.

## Propagation and readout

For addition take the direct sum, concatenate the vectors and covectors, and force the action by inclusions. For multiplication take the tensor product and pure vector and covector products, forcing the action by the universal bilinear map. The new raw coefficient equals the sum or product of its predecessors by equations of degree at most two. Recompute moments and compress the raw vertex by the preceding rule. Keep all earlier auxiliary vertices. Inputs use the same compression or the fixed line. Thus every raw vertex has dimension at most the square of twice the maximum of the input dimensions, one and the previous rank bound. Dense tables and truncated linear algebra give the asserted cost. Recompress the designated output after all other gates if desired.

For final rank $r$, try each of the $3^r$ target images of its designated source vector. A vector pin checks feasibility and the final covector reads the value. This works even if several signs occur. Use disjoint ports and identity links, combining linear and bilinear arrows separately. Named projections can be imposed by the action of a coordinate algebra fixed pointwise by a shift and its first vector. The fixed-signature comparison reduces to ordinary TI by [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/pdf/2306.03135). For a coefficient equal to a constant on normalized first moments, evaluate on any functional taking one to one. Feasibility guarantees one exists.

## Simulation of degree certificates

Suppose the original comparison admits a polynomial representative $p_j$ of degree at most $d\ge1$ for each gate, with all input and gate recurrences proved by degree-$D$ polynomial calculus, $D\ge2d$. This includes the single-copy branching program criterion by allowing one extra degree for individual edge products and partial sums before a node resets, and increasing $D$ accordingly. No representatives need be supplied. The rank at every gate is at most the number of monomials of degree at most $d$ in one original comparison of the same format.

Indeed each compressed coefficient equals $p_j$ by degree-$D$ deductions on the enlarged diagram. Use induction, the raw gate equations and the linear compression identities. For a product replace first one linear factor and then the other, multiplying the second difference by a polynomial of degree at most $d$. These are allowed operations on already derived relations of degree at most $d$. The same proof holds at a raw gate just before its compression. Now compose its coefficient relation through either object $P$. Each monomial of $p_j$ expands into a sum of simple tensors with both factors of degree at most $d$ in the original variables. Extend linear functionals from the degree-one spaces to the degree-$D$ spaces by any fixed linear sections of restriction. On evaluating the composed relation the resulting bilinear matrix is exactly $H_P$. It factors through the span of the original degree-$d$ monomials on one side, giving the bound. A final proof $p_{\rm out}=c$ transfers as well.

## Passing the parity obstruction

Consider line diagrams with nonzero multiplication arrows indexed by triples and normalized comparison entries $x_i$. Their equations give $x_i x_j x_l=c_{ijl}$ with known signs, and $x_i^2=1$. The latter follows at degree four from $x_i y_i=1$ and $x_i^3=x_i$ by multiplying the field equation by $y_i$ and reducing. Use fixed degree at least four throughout. If the singleton $e_a$ is in the binary span of the triples, choose a row combination with that sum. We keep the **original** requested coefficient $x_a$ as output.

Adjoin gates for prefix products of the concatenated triples. Include prefix products also for each intermediate word obtained by adjacent swaps sorting the letters, followed by deletion of adjacent equal pairs. The empty prefix is one. The number of gates is polynomial by the quadratic swap bound and linear word length. Every product throughout is a coefficient of a line, so compression costs rank at most one. Write $p_u$ for a prefix coefficient. The gate equations prove $p_{ui}=p_u x_i$ at degree two. Across any adjacent swap one obtains
$$
p_{uij}=p_u x_i x_j=p_{uji}
$$
at degree three, and similarly $p_{uii}=p_u$. Equality propagates along any identical suffix by multiplying the already reduced equality by one letter at a time. Duplicated prefixes in different words can equally be identified this way. Thus the original full word coefficient equals $x_a$. On the other hand, processing one triple at a time shows that each triple boundary coefficient equals the preceding one times the known triple sign, using degree at most four. Hence the extended equations prove $x_a=\prod c_{ijl}$ with no guesses or further oracle calls.

For the full-column-rank sparse triple families in *Normalizing truncated transporter certificates and an exactness barrier*, the original equations require degree $\Omega(n/(\log n)^5)$ for that same direct conclusion. The separation concerns derivations in the original variables versus the permitted extensions. Ordinary line pins already suffice adaptively on this family.

## Scope

The construction never identifies scalar testing for an arbitrary coefficient with a vector pin. An unrestricted final rank would still require a way to evaluate that coefficient, even if all intermediate ranks were polynomial. No polynomial intermediate bound or logarithmic final bound for a determinant circuit on every rigid input is proved. Minimality refers to linear realizations on the current category, which can be much larger than the span of the genuine comparisons.
