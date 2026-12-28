# Boolean decisions on diagonal sections of sparse tensor rank loci

We give two transfers. The first realizes any polynomially witnessed downward-closed Boolean family as a section of a geometric rank locus. Only a superdiagonal varies. Every tensor in the section is concise, each matrix slice has at most three nonzero entries in distinct rows and columns, and the ranks take at most two consecutive values. The second transfer compiles partial Boolean interpolations of a functional circuit into an exact formal circuit. The parameter is the dimension of a space of polynomials derived from the **output alone**. It allows arbitrary depth, formal degree and cancellations.

The two transfers give examples with polynomial-time rank tests but hard canonical equations, and an obstruction to lifting polynomial-time decisions to arithmetic circuits even when correctness is required on just one Hamming layer. The compiler and geometric constructions are independent of any circuit lower bound. Quantitative superpolynomial consequences use an external arithmetic result specified in Section 4. Section 5 strengthens the first construction to preserve the number of accepting witnesses exactly as a count of coordinate covers. These results leave P versus NP open.

## 1. A rank jump on a single superdiagonal

Let $D\subseteq 2^{[m]}$ be downward closed. Suppose membership is given by
$$
 S\in D\quad\Longleftrightarrow\quad
 \exists w\quad V(1_S,w)=1
$$
for a Boolean verification circuit of size $s$, including the length of its witness and input. For $z\in F^m$ write $\operatorname{supp} z=\{i:z_i\ne0\}$.

**Theorem 1.** There are a three-tensor $T_0$ with entries in $\{0,1\}$ and an integer $k$, constructible in polynomial time from $V$, such that, over every field and at all parameters,
$$
 T(z)=T_0+\sum_{i=1}^m z_i\, e_i\otimes f_i\otimes g_i,\qquad
 \operatorname{GR}(T(z))=\operatorname{SR}(T(z))=\operatorname{PR}(T(z))
 = k+[\,\operatorname{supp}z\notin D\,].
$$
The three ordered bases have lengths $O(s+m+1)$. The displayed variable positions of $T_0$ are zero. The tensors $T(z)$ are concise in all three factors. Every two indices determine at most one position of the potential support, and each index occurs at most three times.

Here geometric rank is the codimension over an algebraic closure of the zero locus of the bilinear map obtained by leaving the last index free. Slice rank is the minimum number of summands factoring across one mode against the other two. Partition rank agrees with it in order three. Conciseness means each flattening has full row rank with the single index as row index.

### Encoding a verifier with optional disjoint edges

Use a guess of a superset $A\supseteq\operatorname{supp}z$, represented by bits $a_i$. Downward closure makes acceptance equivalent to $V(1_A,w)=1$ for some such guess and witness. Use a bounded fan-in Boolean circuit over AND and NOT. Encode all of its gates by clauses asserting their complete truth tables, using the usual width-three encoding for AND and width two for NOT. Include one final unit clause requiring the output to be true. The gate clauses alone are satisfiable for every choice of input and witness bits.

Form a graph with one even cycle of length $2d_v$ per variable $v$ of the formula. Choose $d_v\ge2$ large enough for all occurrences and one spare position, for example the number of occurrences plus two. A largest independent set on a cycle is one of the two parity classes, interpreted as the two values of the variable. For each clause put a clique on its literal occurrences. Link each occurrence vertex to a distinct cycle vertex of the parity class making the literal false. No occurrence vertex is linked to any other cycle. For each $i$ add a separate marker $q_i$ and reserve an unused position $p_i$ of the $a_i$ cycle chosen when $a_i=0$. The edge $p_iq_i$ is present precisely for $z_i\ne0$. These optional edges are disjoint. All degrees are at most three.

Let $H$ be the sum of half the cycle lengths, the number of clauses and the number of markers. Every independent set has size at most $H$. Equality forces consistent variable choices, all clauses satisfied, and all markers present, hence $a_i=1$ for every $z_i\ne0$. Conversely a successful assignment achieves equality. Taking every $a_i=1$ and evaluating the gates always gives size at least $H-1$, since one can omit just the output clause. The minimum vertex cover number therefore has the desired unit jump.

Attach to each $q_i$ a path $q_i-r_i-s_i$ with two new vertices. Each attachment adds exactly one to the cover number, by the edge $r_i s_i$ and the option of taking $r_i$. This keeps every old vertex incident with a fixed edge. Color $p_i$ in class $X$ and $q_i$ in class $Y$, and assign every remaining old vertex any of the three classes $X,Y,Z$. Replace **each fixed edge** by a length-three path, coloring the two fresh vertices so the path is properly colored. This is possible for any endpoint colors. Each replacement adds one to the cover number. Indeed a cover of the original edge extends with one internal vertex, and if neither endpoint was selected in a path cover, both internal vertices are required and one may be traded for an endpoint when returning to the old graph. Thus the final graph $G(z)$ is properly three-colored, of maximum degree at most three, with
$$
 \tau(G(z))=k_0+[\,\operatorname{supp}z\notin D\,].
$$
All additive offsets defining $k_0$ are known directly from the construction.

### Graph tensors and keeping all slices present

We recall the graph-tensor argument of [Ganz, *Graph Tensors and the Complexity of Geometric, Partition and Analytic Rank*](https://hexagonmath.org/2612.04195v3). For every edge introduce a separate basis element in the missing class. Add a single simple tensor on the two endpoints and that element, in class order. Give fixed edges weight one and optional edges weight $z_i$, retaining the unused coordinate when its weight vanishes. A cover produces a slice decomposition by assigning each edge to one selected endpoint.

For completeness, the geometric rank is exactly $\tau(G(z))$. In the bilinear zero locus, stratify the original $X,Y$ variables by the sets $I,J$ of nonzero coordinates. Each active $XY$ edge gives its own product equation. Thus feasible strata have no active edge between $I$ and $J$. For an original $Z$ vertex the equation is linear in the private edge coordinates, with a nonzero coefficient exactly when it has an active neighbor in $I\cup J$. Different $Z$ vertices use disjoint private coordinates. Each feasible stratum has codimension
$$
 |X\setminus I|+|Y\setminus J|+|N_Z(I\cup J)|,
$$
where the sets in this display count original vertices only. The first two sets together with the indicated neighbors form a cover, and minimizing gives the minimum cover by taking the complements of the $X,Y$ portions of any optimal cover. Extra unused coordinates are free. For any three-tensor, geometric rank is at most slice rank. A decomposition with $a,b,c$ slices along the respective modes gives $a+b$ linear equations on the two input groups and then at most $c$ additional bilinear equations to force vanishing. The codimension bound follows from the height theorem since the common zero locus contains the origin.

The private $Z$ coordinate $g_i$ of $p_iq_i$ would be absent when $z_i=0$. For each $i$ add fresh coordinates $u_i$ in $X$, $v_i,v_i'$ in $Y$, $g_i'$ in $Z$, and the two fixed terms
$$
 u_i\otimes v_i\otimes g_i+u_i\otimes v_i'\otimes g_i'.
$$
The slice upper bound increases by at most $m$. For the lower bound, project away all $v_i$ but keep $v_i'$. This gives a direct sum of the original graph tensor with $m$ scalar products on independent coordinates. Its bilinear zero locus is a product, so the codimensions add. For this projection one only restricts the $Y$ input to a linear subspace. The codimension of the intersection there cannot exceed the original codimension, by intersecting a largest-dimensional component through the origin with linear equations. The component contains the origin since the equations are homogeneous and all components are cones. Equivalently here, the projected bilinear equations are those on the $v_i=0$ section of a cone. This proves the rank assertions with $k=k_0+m$.

Every index now occurs even when all optional edges are absent. Every pair of indices still occurs at most once because the original graph is simple and the added coordinates are fresh. This proves conciseness by disjoint supports of the rows in each flattening. Checking the degrees gives the stated slice bound. Reorder the coordinates to place $p_i,q_i,g_i$ first in their respective bases. This proves Theorem 1.

One can also see the lower bound without projection. On a stratum with fixed original $X,Y$ supports the new equations at $g_i,g_i'$ are $u_i v_i=-z_i p_iq_i$ and $u_i v_i'=0$. An uncovered optional edge now costs two equations instead of one. Its extra cost of one above baseline suffices to add one endpoint to the putative cover. This agrees with the projection argument.

### Consequences for decision and equations

A positive witness for a downward-closed family may use all the information in a polynomial-time verifier. For example, on $m=n^2$ arc positions, choose $D$ to consist of those forbidden arc sets whose complements contain a directed Hamiltonian cycle. This transfers the NP-complete decision problem using one variable position per forbidden arc.

For a general Boolean predicate use two positions $(i,0),(i,1)$ for each bit. Set $D$ to consist of supports extendible to the graph of an accepting bit assignment, meaning a subset of $\{(i,b_i):1\le i\le m\}$ for some accepted $b$. This is downward closed and inherits polynomial verification. Evaluating the parameters at $(1-b_i,b_i)$ gives the predicate. This version uses two positions per bit.

The reduced geometric ideal of the $k$-rank section of Theorem 1 in its parameter space is the Stanley–Reisner ideal
$$
 I_D=(z^S:S\notin D),\qquad z^S=\prod_{i\in S}z_i.
$$
Indeed the section is the union of the coordinate spaces indexed by faces. A polynomial vanishes on each such space over the algebraic closure precisely if each monomial is supported on a nonface. The statement concerns the reduced locus, with no assumption on scheme multiplicities or polynomial functions on finite sets.

**Corollary 1.1.** There is a single polynomial-time constructible sequence of the sections in Theorem 1 on which the common low-rank test at binary parameters is NP-complete and membership of a squarefree monomial in the reduced geometric parameter ideal is coNP-complete. Either of these two decision problems is in P if and only if P equals NP.

Take the forbidden-arc family just described, with $n$ as the size parameter and $n^2$ freely specified binary entries. Its low-rank test is exactly directed Hamiltonicity on the complemented input. The monomial $z^S$ lies in the reduced ideal precisely for the opposite answer. This uses the classical NP-completeness of directed Hamiltonicity [Karp, *Reducibility Among Combinatorial Problems*](https://doi.org/10.1007/978-1-4684-2001-2_9). The ambient array, threshold and position list are fixed for each $n$. No testing of an arbitrary supplied section is involved.

## 2. A hard canonical polynomial in a tractable section

Let $f$ be any polynomial-time Boolean predicate on $N$ bits. On $2N$ coordinates $(i,b)$ put a support in $D_f$ if either

* at least one pair contains neither coordinate, or
* every pair contains exactly one coordinate and the encoded word fails $f$.

This is a polynomial-time downward-closed family. All supports of size less than $N$ are faces. At size exactly $N$ the nonfaces are the words passing $f$. Thus the degree-$N$ component of $I_{D_f}$ has the canonical monomial basis of accepted words, and their sum is
$$
 W_f(Z)=\sum_{b:f(b)=1}\prod_{i=1}^N Z_{i,b_i}.
$$
These conclusions also hold for a predicate with no accepting words, with zero component and empty sum. The rank test in Theorem 1 on this family takes polynomial time given the parameters and their zero tests.

Choose $f$ to check whether the arc set **is** one directed Hamiltonian cycle. Testing in-degree and out-degree one and traversing the successor permutation suffices. The least nonzero degree of the reduced ideal is $N=n^2$, its dimension there is $(n-1)!$, and
$$
 W_f(1,X)=\operatorname{HC}_n(X)
$$
by setting all zero coordinates to one and the remaining coordinates to arc variables. Thus the sum of the first monomial generators projects to the formal Hamiltonian-cycle polynomial. This is a statement about a specified aggregate. It does not require any one generator, or every set of defining equations, to be difficult.

One can replace the cycle test by any predicate on instance bits and witness bits. On substituting the indicators of a fixed instance in its pairs and one on both positions of every witness pair, the sum returns its witness count in the coefficient field. The geometric construction and the recording of individual witnesses work in every characteristic, even if the count specializes to zero.

## 3. Partial interpolation and the Boolean ideal

Here is a sufficient condition for efficiently producing such an aggregate from a circuit agreeing with the predicate. The circuit need only be correct on a single Hamming layer for the degree-specific version.

Let $C(X)$ be the formal output of a division-free arithmetic circuit of size $s$ on $N$ variables over a field $F$. Include input nodes in the size. Define
$$
 E_i C=(1-X_i) C|_{X_i=0}+X_i C|_{X_i=1},\qquad
 E_S=\prod_{i\in S} E_i,\qquad
 R(C)=\dim_F\operatorname{span}\{E_SC:S\subseteq[N]\}.
$$
Each $E_i$ is reduction modulo $X_i^2-X_i$ with remainder degree at most one in $X_i$. The operators commute and are idempotent. Only the final polynomial is measured. In particular arbitrary high-degree terms at intermediate gates which cancel at the output do not contribute.

**Theorem 2.** Write $R=\max(1,R(C))$ and $\alpha=\log_2 3$. The unique multilinear extension of the Boolean values of $C$ has a formal circuit of size $O((s+1)R^\alpha)$ over $F$. This estimate is nonuniform.

**Proof.** For $a\in\{0,1\}^N$ define
$$
 C_a=\left(\prod_{i:a_i=1}E_i\right)
     \left(\prod_{i:a_i=0}(1-E_i)\right) C .
$$
The nonzero $C_a$ are linearly independent by orthogonal idempotency. They lie in the partial interpolation span, and each $E_S C$ is their sum over indices having ones throughout $S$. Thus for $C\ne0$ there are exactly $R$ such indices, forming a set $A$. We need isolate $C_{\mathbf1}$, which is zero if the all-ones word is absent.

There is a downward-closed family $\mathcal B$ of $R$ subsets such that the squarefree monomials indexed by $\mathcal B$ form a basis of functions on $A$. Indeed scan squarefree monomials in increasing graded lexicographic order and retain those linearly independent of their predecessors on $A$. All functions are spanned since point indicators are multilinear. If a monomial indexed by $S$ was discarded, multiply its relation by the monomial on $T\setminus S$ for any $T\supseteq S$. Reducing squares to first powers yields a relation with only earlier terms than $T$ on the right. Overlaps lower degree, and disjoint multiplication preserves the equal-degree order. This proves downward closure.

Expand the indicator of $\mathbf1$ on $A$ in this basis. Applying the expansion to the operators in place of their eigenvalues gives $C_{\mathbf1}$ as a linear combination of $E_S C$ for $S\in\mathcal B$. Each such polynomial costs $O((s+1)2^{|S|})$ by recursive two-point interpolation. The total satisfies
$$
 \sum_{S\in\mathcal B}2^{|S|}\le |\mathcal B|^\alpha.
$$
Split the family at one coordinate into the two downsets of sizes $a\ge b$ for absence and presence, deleting that coordinate. Induction uses $a^\alpha+2b^\alpha\le(a+b)^\alpha$ because $(1+t)^\alpha-t^\alpha\ge 2$ at $t=a/b\ge1$. The case $b=0$ is immediate. This proves the theorem.

**Corollary 3.** If $\mathcal R$ is the collection of sets of variables repeated with exponent at least two in individual monomials of $C$, then
$$
 R(C)\le\left|\bigcup_{S\in\mathcal R}2^S\right|.
$$
Indeed $1-E_i$ kills a monomial having exponent zero or one at $i$. Thus the zero set of every occurring joint eigenvalue word must lie in this downward closure. The conclusion allows arbitrarily large exponents.

### Local recodings of the quotient

The result is robust to choosing different lifts of the Boolean algebra. Take polynomials $h_i$ over the algebraic closure with $h_i(0)=0$, $h_i(1)=1$ and $h_i'$ not identically zero. In characteristic zero the derivative condition is automatic. Replace $X_i$ in the two interpolation weights, and only there, by $h_i(X_i)$. Write $R_h$ for the resulting dimension, increased to one if zero. Then the ordinary multilinear extension has circuit size
$$
 O\big((s+N+1)(N+1)^2 R_h^\alpha\big)
$$
over the algebraic closure, **independent of the degrees or circuit sizes of the $h_i$**.

Indeed these operators are again commuting idempotents. The desired atom is now $M(h_1,\ldots,h_N)$ for the ordinary multilinear extension $M$. The same small basis expresses it by partial interpolations. Choose $u_i$ with $h_i'(u_i)\ne0$ and put $v_i=h_i(u_i)$. There are truncated series $a_i(t)$ with constant term $u_i$ and
$$
 h_i(a_i(t))=v_i+t\pmod {t^{N+1}} .
$$
Coefficient lifting uses the nonzero derivative as the coefficient of each new unknown. Use their coefficients as circuit constants. Substitute $a_i(t(X_i-v_i))$ in each unprocessed variable. For interpolated variables the branching weights after substitution are just $v_i+t(X_i-v_i)$ and its complement modulo $t^{N+1}$. We therefore obtain $M(v+t(X-v))$ through order $N$ with quadratic overhead per gate by truncated convolution. The input series can be supplied within the displayed budget by generating powers of $X_i-v_i$. The polynomial on the output side has degree at most $N$ in $t$, so adding the resulting coefficients gives $M(X)$. Evaluation at one occurs only after truncation and reconstruction of this degree-bounded polynomial. No inverse series for an inseparable map was used.

### From one Hamming layer

For $0\le j\le N$, the exact degree-$j$ enumerator of Boolean values is
$$
 \sum_{|S|=j} C(1_S) X^S
 =
 [t^j]\left(
 \prod_{i=1}^N (1+tX_i)
 M\left(\frac{tX_1}{1+tX_1},\ldots,\frac{tX_N}{1+tX_N}\right)
 \right).
$$
Expanding the interpolation formula gives the identity. Truncation through order $j$ removes all divisions and costs $O((j+1)^2)$ per gate, including the input fractions by geometric series. This procedure does not need any prescribed behavior on other layers. It also permits a sum of circuits with different choices of local lifts, by adding their ordinary extensions before extracting the layer. For the full two-coordinate enumerator in Section 2 use the same substitution with denominators $Z_{i,0}+Z_{i,1}$ and numerator $Z_{i,1}$, multiplying by the product of denominators. A division-free implementation expands at $Z_{i,0}=1,\ Z_{i,1}=0$ through total degree $N$ along the line toward $Z$, then sums coefficients as above.

## 4. Quantitative consequences and scope

**Arithmetic input.** We use the formal exact-circuit lower bound in OpenAI, [*Circuit lower bounds for Hamiltonian cycle and the permanent*](https://github.com/openai/math/tree/main/preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026), 24 November 2026, Theorem 1.1. We use precisely the assertion that for some $c>0$, over a fixed field and for sufficiently large $n$,
$$
 L(\operatorname{HC}_n)\ \ge\ \exp\!\left(c\frac{(\log n)^2}{(\log\log n)^2}\right).
$$
Here $L$ counts arithmetic circuit size with arbitrary field constants. For recodings apply the statement to the algebraic closure. All rate conclusions below are consequences of that preprint, whose proof is not independently verified here. Equivalently one may replace the displayed lower bound throughout by any formal lower bound for $\operatorname{HC}_n$.

Let $N=n^2$. Let circuits $C_\ell$ of sizes $s_\ell$ on arc bits be such that on weight-$n$ inputs their outputs sum to the bit for directed Hamiltonicity. Each $C_\ell$ may have its own separable local lifts. For all sufficiently large $n$, for some $c'>0$,
$$
 \sum_\ell (s_\ell+N+1) R_{h^{(\ell)}}(C_\ell)^\alpha
 \ \ge\ \exp\!\left(c'\frac{(\log n)^2}{(\log\log n)^2}\right).
$$
Indeed an $n$-arc input is Hamiltonian exactly when it is a single spanning directed cycle. The last formula of Section 3 for layer $n$ gives $\operatorname{HC}_n$, with only a common polynomial overhead, absorbed by decreasing $c$.

For a single ordinary lift and polynomial circuit size, the logarithm of the interpolation dimension is therefore $\Omega((\log n)^2/(\log\log n)^2)$. By Corollary 3 some output monomial repeats $\Omega(\log n/(\log\log n)^2)$ distinct variables, since with maximum repeat count $b$ the dimension is at most $\sum_{i\le b}\binom Ni$. The span assertion can be much stronger than the repeat count. For example $\prod_i X_i + (\prod_i(X_i^2-X_i))$ has at most two joint components but repeats every variable in one monomial.

Apply this to a functional circuit testing any of the three rank thresholds in Theorem 1 on the forbidden-arc section. Give it parameters $z_i=1-X_i$, with $X_i$ the available arcs. The substitutions preserve ordinary interpolation dimension for the parameter circuit by conjugation. Specializing other tensor entries to constants can only decrease the ordinary interpolation dimension relative to the full tensor-input circuit. Indeed specialization commutes with all interpolations on remaining coordinates. Thus the same lower bound applies **inside the sparse concise family**, requiring correctness only for exactly $n$ available arcs.

There is also a consequence for proof complexity. Let $B(X)$ be the ordinary arithmetic translation of a polynomial-size Boolean circuit testing that the selected set is exactly one spanning cycle, using AND and NOT. Over every field consider the inconsistent equations
$$
 g=1-tB(X)=0,\qquad t^2=0,\qquad X_i^2-X_i=0 .
$$
The variable $t$ is an ordinary polynomial indeterminate. The system has a short Ideal Proof System certificate
$$
 (1+tB)y+B^2w,
$$
where $y,w$ stand for $g,t^2$. In particular its size is polynomial and it is linear in the placeholders. For any IPS certificate $P(X,t,y,w,Z)$ in the sense of [Grochow and Pitassi](https://arxiv.org/abs/1404.3820), put
$$
 Q(X,t)=\left.\frac{P(X,t,y,0,0)}{y}\right|_{y=g},
 \qquad A(X)=[t]Q(X,t).
$$
The division is formal since $P(X,t,0,0,0)=0$. It costs constant overhead per gate to carry the divided difference in $y$ together with the original and the zero specialization. For a product use $(UV-U_0V_0)/y=((U-U_0)/y)V+U_0((V-V_0)/y)$. Truncation modulo $t^2$ adds constant overhead as well. On Boolean $X$ the IPS identity gives $gQ=1\bmod t^2$, hence $A(X)=B(X)$. The same tradeoff holds with $s=O(\operatorname{size}(P)+\operatorname{size}(B)+1)$ and interpolation dimension measured on $A$. This separates short certificates from certificates with small **extracted** interpolation dimension. The nilpotent parameter permits the argument even over the two-element field. There is no unrestricted IPS size lower bound.

### Why this does not decide P versus NP

The exact-cycle test used in the proof is in P. It already has the same obstruction as Hamiltonicity under the interpolation compiler. Thus no general assertion that every polynomial-time Boolean decision admits a polynomial-size arithmetic representative of polynomial interpolation dimension can hold under the formal lower bound. The phenomenon persists in an ideal of an easy rank section by Section 2. Any route through this compiler would need a new reason forcing low dimension in the particular hypothetical algorithm under study. The integer cancellation in a signed count also gives no automatic control of this dimension. It specifies the values of a sum on inputs and may use exponentially many summands.

For related distinctions between formal and functional lower bounds see [Forbes, Kumar and Saptharishi](https://arxiv.org/abs/1605.04207), [Hrubeš on hardness of multilinearization](https://eccc.weizmann.ac.il/report/2015/067/), and the [functional lower-bound approach to algebraic proofs](https://doi.org/10.4086/toc.2021.v017a010). The graph-tensor equality in Section 1 is prior work. Our use of two consecutive ranks, the optional superdiagonal with preserved conciseness, the coordinate ideals and the partial interpolation dimension are presented as research arguments for further review, with no priority claim.

## 5. A version preserving the number of witnesses

The preceding construction can be strengthened to preserve counts, using the idea of an exact witness transfer through graph thresholds. A **coordinate cover** is a set of individual basis indices, tagged by mode, meeting every nonzero entry of the tensor. Count subsets of indices, with no order and no choice of how to assign a multiply covered position. This is a discrete object. Arbitrary slice decompositions are outside the count.

**Theorem 4.** Given a fan-in-two Boolean circuit on witness bits $w$ with outputs $V(w),P_1(w),\ldots,P_m(w)$, put
$$
 N(z)=\#\{w:V(w)=1,\ P_i(w)=1\text{ whenever }z_i\ne0\}.
$$
There is a construction with all the sparsity, concision and dimension bounds of Theorem 1, in terms of total circuit size including inputs and output positions, such that
$$
 \operatorname{GR}(T(z))=\operatorname{SR}(T(z))=\operatorname{PR}(T(z))
 =\tau_{\rm coord}(T(z))=k+[N(z)=0],
 \qquad
 \#\{\text{coordinate covers of size }k\}=N(z).
$$
The latter is an integer equality in every characteristic. In particular it gives a bijection on the lower rank level. There is no assumption on what happens to the count at size $k+1$.

**Proof.** Add one bit $g$ and compute $g\wedge V(w)$ and $e_i=g\wedge\neg P_i(w)$ by deterministic gates. We will demand the former output be true with one final singleton clause. The optional edge for $i$ will forbid $e_i=1$ when present. Taking $g=0$ will always allow everything except the last demand.

Use Boolean variables, constraints asking for exactly one true literal among at most three, and binary exclusions forbidding a specified pair of simultaneous values. These suffice to encode every gate with unique extension. For a binary gate introduce four indicator bits $b_{00},b_{01},b_{10},b_{11}$ for its input pattern. Require exactly one using the two triples
$$
 (b_{00},b_{01},t),\qquad (b_{10},b_{11},\neg t)
$$
with a fresh bit $t$. For each pattern use exclusions to make its indicator imply both corresponding input values and the specified output value. Exactly one indicator and one value of $t$ are then possible for given inputs. Unary gates use a pair of indicators and constants can use singleton requirements. The last output singleton is separate from the gate constraints. All constraints have total size linear in the circuit description.

Make an even cycle for each variable, whose two parity classes represent its two possible values in a maximum independent set. Give every external incidence its own vertex of the requisite parity. A binary exclusion is a single edge between positions for the forbidden values. For every exactly-one constraint include all pairwise exclusions between its true literals. Also include a clique on the literal occurrences and link each occurrence to a cycle vertex for the value making that literal false. Thus, for a consistent assignment satisfying the exclusions, there is **at most one** selectable occurrence in the clique. Exactly one is selectable when the clause holds. For each $i$ include a marker $q_i$ joined by the optional edge to a cycle vertex $p_i$ for $e_i=1$. Join $q_i$ also to a fresh center with two additional private leaves.

All vertices have degree at most three. No subdivision of the external edges is needed. Color each clause clique with distinct colors from $X,Y,Z$, each marker $Y$, its center $X$ and its two leaves $Y$. Color the optional cycle positions $X$. For other external edges choose distinct endpoint colors, respecting any already colored clique endpoint. This is possible independently since every cycle incidence has its own port. Around each variable cycle put the designated positions in any order with successive gaps of four or five edges according to whether the prescribed parities agree or differ, including the closing gap. The length is even and every gap can be properly three-colored between its endpoints. For one designated position use a four-cycle and for none also use a four-cycle. The graph is simple, properly three-colored, and linear in size. All cycle choices, including those in unused positions, are forced once a parity is specified. Every vertex has a fixed incident edge.

Let $H$ be the sum of all half cycle lengths, one per clause clique including the output singleton, and three per marker star. Each star attains three uniquely by taking all its leaves including the marker. This sum is an upper bound on independence number. Equality enforces each assigned value, exclusion, clause and enabled predicate as intended, with $g=1$. Conversely each counted witness extends uniquely to an independent set of size $H$, by deterministic evaluation and the unique selectable occurrence per satisfied clause. There is always a set of size at least $H-1$ by setting $g=0$ and omitting the output singleton. Hence with $v$ graph vertices and $k_0=v-H$ the graph has cover number $k_0+[N(z)=0]$, and exactly $N(z)$ vertex covers of size $k_0$.

We need one more property for counting. In **every** vertex cover of size $k_0$, each chosen vertex has at least two neighbors outside the cover. For a cycle vertex these are its two cycle neighbors. For a chosen clique vertex these are the unique true occurrence in the clique and the cycle position making this chosen literal false. For a star center take the two private leaves. This exhausts the chosen vertices. The singleton clause vertex is outside the cover.

Use the private edge coordinates of Section 1. In the graph tensor alone a coordinate cover can select a private coordinate instead of an endpoint. Replacing each such choice by one of the two endpoints gives a graph cover of no greater size. At size $k_0$ there can be no such private choice. Otherwise choose replacements arbitrarily. The resulting graph cover must still have size $k_0$, so no replacement duplicated any other selection. A replacement endpoint could then have only the replaced edge leading outside the cover, since all other edges were covered by other selections. This contradicts the two-neighbor property.

Finally add the two fixed terms per marker of Section 1. The second terms on $(u_i,v_i',g_i')$ require $m$ disjoint new choices, none useful for the original graph tensor. At size $k=k_0+m$ the remaining choices must therefore form a size-$k_0$ graph cover, and none is a private coordinate. In particular none is $g_i$. Meeting also the first term on $(u_i,v_i,g_i)$ forces the unique new choice $u_i$ for every $i$. Conversely these choices suffice. The rank and concision proof of Section 1 applies unchanged. The resulting coordinate covers of size $k$ are thus in bijection with the counted witnesses. $\square$

### Complexity consequences

For a polynomial-time verification relation on an instance $x$ and witness $y$, take $w=(x',y)$ and the two predicates $[x'_i=0],[x'_i=1]$ per instance position. On the one-per-pair parameters encoding $x$, only $x'=x$ contributes. In particular there is a single polynomial-time constructible sequence of sparse sections on which counting size-$k$ coordinate covers is #P-complete under parsimonious reductions. Use a universal circuit satisfiability verifier with normalized encoding, guessing exactly its input assignment and forcing any extra witness padding to zero. A clocked nondeterministic polynomial-time computation has a polynomial-size deterministic check of a proposed choice string with unique padding, so it reduces to this count without extra multiplicity. Membership in #P follows by guessing an index subset in its fixed bit encoding. Allowing the parameters to range over all binary vectors retains membership. The same construction with a deterministic decision circuit and no $y$ gives a unique size-$k$ cover on every accepting encoded input.

There is a signed-counting consequence for a **single** section containing many related tests. Let $V$ test membership in a set $W$ of binary vectors. Supply the predicates $[w_i=0],[w_i=1]$ for each bit. Every support, including partial or contradictory settings, then cuts $W$ by a coordinate subcube or gives the empty set. If $W$ differs from at most $s$ parallel affine flats by at most $t$ points, the same holds for every cut, since intersection with a nonempty affine flat of direction $K$ turns the original flats of direction $H$ into empty sets or parallel flats of direction $H\cap K$. The error bound cannot increase. For polynomial $s,t$ the [signed recovery theorem](counting.md) supplies exact signed bits of the count, the low-rank decision and an accepting witness, hence also a size-$k$ coordinate cover when one exists. The complementary bit decides squarefree monomial membership in the reduced parameter ideal by Section 1. This needs a promised structure on the witnesses. The one-unit rank gap by itself conveys no such promise.

The distinction is important for finite feasibility reductions. Keeping only the yes/no threshold can hide arbitrary witness multiplicities. Keeping them bijectively transfers the counting problem exactly, while efficient signed recovery still depends on the geometry of the original witness set.
