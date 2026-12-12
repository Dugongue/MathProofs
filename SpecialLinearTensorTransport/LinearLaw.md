# A linear second dimension in the square exterior comparison algorithm

Fix a finite field $k=\mathbb F_q$. Let the three dimensions be
$$
                 n,\qquad a,\qquad m=a(n\pm1)/2
$$
with $m$ integral. The three changes of basis are independent.

**Theorem.** There is an absolute $C$ such that for $a\ge Cn$ there is a deterministic, always correct algorithm using no oracle that computes witnesses and exact counts of comparisons for every joint determinant triple, in polynomial expected time for independent uniform source entries. The bound is uniform in the target and allows arbitrary basis changes selected after seeing the source.

This resolves the remaining inverse case of [SparseLaw](SparseLaw.md). The algorithm remains [Parity](Parity.md). The new ingredient is a transfer bound for the bias of **any fixed-degree polynomial statistic** of the inverse derivative. The increments in its highest mixed difference can be studied as full, independent uniform tensors in the reference space, up to a one-sided bound with exponentially small additive error. No assertion of a full uniform law for the inverse derivative itself is needed.

For context see [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5), [Li, Li, Qiao, Tao and Wang](https://arxiv.org/abs/2604.00591v2) on average-case isomorphism, and [Kothari, Moitra and Wein](https://arxiv.org/abs/2411.14344v2) on exterior flattenings for decomposition. The shared-index distinction illustrated in [OpenAI, *Arithmetic tensor geometry*, Section 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf) has a concrete counterpart here. The same coefficient map occurs on every diagonal block in (2). Projecting off the other terms replicates its rank and makes a uniform count possible. We use no arithmetic approximation theorem. This result still concerns a rectangular family and leaves independent-entry cubes and unrestricted worst-case TI versus TI_SL open.

## 1. Setup and transfer statement

Use the minus sign and the notation of [SparseLaw, Section 1](SparseLaw.md). Thus $X=k^n$, $Z=k^a$, $F=\bigwedge^2 X$, $e=\dim F$, $\gamma=(n-1)/2$ and $nm=ea$. Put $M_x y=x\wedge y$. One tensor column $u\in X\otimes Z$ contributes the map
$$
         U(u)y=\sum_i M_{e_i} y\otimes u_i,\qquad
                       u=\sum_i e_i\otimes u_i .
$$
For a variation $B:X\otimes X\to F$ write $U_B$ with $B_x y=B(x\otimes y)$ replacing $M_x y$. Write $A=[A_0,U(u)]$ for the square matrix of $m$ tensor columns with the last distinguished, and similarly $A_B=[A_{B,0},U_B(u)]$. For invertible $A$ define
$$
                 W(B)=\operatorname{tr}(A^{-1}A_B).
$$
Its space of reference directions is
$$
 \mathcal W=\mathcal D^\perp,\qquad
 \mathcal D=\{B:B_x=P M_x+M_x Q,\ 
                   P\in\operatorname{End}F,\ Q\in\operatorname{End}X\}.
$$
For a polynomial $p$ on the space of functionals $W$ of degree at most $d\ge1$, write $p_d$ for its $d$-fold additive difference at zero. This is multilinear, possibly zero, in every characteristic. Write $\psi$ for a nontrivial additive character of $k$.

**Transfer lemma.** For fixed $d$ and $E>0$, if $a\ge C_{d,E}n$ and $n$ is sufficiently large, then
$$
 \left|\mathbb E_T\mathbf{1}_{A\ {\rm invertible}}\,\psi(p(W))\right|^{2^d}
       \le
 \mathbb E_{W_1,\ldots,W_d\in\mathcal W}
           \psi(p_d(W_1,\ldots,W_d))+q^{-E n^2}.
 \tag{1}
$$
On the right the samples are independent uniform. The main term is nonnegative by averaging the last argument first. All size constants can be taken independent of $q$.

The proof has two parts. We first control a uniform array of left kernel vectors. We then replace the $d$ column increments by $dn$ right kernel vectors of an enlarged matrix. It is important to use the sign of a **whole character sum** before discarding an injectivity restriction.

## 2. A count for repeated diagonal blocks

Let $D=k^n$ be a multiplicity space with basis $f_j$. Write $\Gamma^2 X$ for the symmetric tensors in $X\otimes X$, spanned by $x\otimes x$ also in characteristic two. Consider maps $N: \Gamma^2 X\otimes D\to F\otimes D$ of the form
$$
 N(x\otimes x\otimes f_j)=
        B(x\otimes x)\otimes f_j
            -\sum_{l=1}^n (x\wedge Q_{lj}x)\otimes f_l .
 \tag{2}
$$
Here $B$ is arbitrary and $Q_{lj}\in\operatorname{End} X$.

**Claim.** A nonzero $N$ has rank at least $(n-1)/2$ for $n\ge8$. There are at most $q^{O(n^2+nr)}$ distinct maps (2) of rank at most $r$.

If $B|_{\Gamma^2 X}$ is of the form $x\otimes x\mapsto x\wedge Q x$, absorb this term into the diagonal blocks. For these arrays alone the rank is the exterior excess of the graph of the block array $(Q_{lj})$, by [Generators, (3)](Generators.md). That graph has multiplicity $2n$. A product graph gives the zero map, so both the gap and count follow from Lemma 1 there. Otherwise [Generators, (7)](Generators.md) gives $x$ over the algebraic closure with $B(x\otimes x)\notin x\wedge X$. Projecting off $x\wedge X$ on these $n$ inputs gives rank $n$. At any fixed $B|_{\Gamma^2 X}$, differences of maps (2) of rank at most $r$ are arrays of the first kind of rank at most $2r$. Thus we need only count the possible restrictions of $B$.

For each subspace $L\le X$, the map
$$
                  \Gamma^2 L \xrightarrow{B} F
                       \longrightarrow \bigwedge^2(X/L)
 \tag{3}
$$
has rank at most $r/n$. Indeed after restriction and projection in (2) one sees $n$ identical copies. Each such projected map therefore has at most $q^{O(nr)}$ possible values by matrix rank factorization.

Use the basis of $\Gamma^2 X$ given by squares and paired sums $e_i\otimes e_j+e_j\otimes e_i$ for $i<j$. For brevity denote the latter by $[i,j]$. First record all entries of $B$ on these basis vectors for which neither output index occurs among the input indices. They cost $q^{O(nr)}$ possibilities together. Indeed take $L$ to be a random coordinate subset with inclusion probability $1/2$ independently. Each such entry is retained in (3) with probability at least $1/16$. For a uniform allowed array, its entropy to base $q$ is bounded by 16 times the average entropy of the retained entries, by the chain rule in a fixed order and conditioning on fewer earlier entries. This proves the count.

Record individually the $O(n^2)$ entries where both output indices occur in the input, or where the input is a square sharing an index with the output. It remains to count
$$
                   c_{ijk}=(e_i^*\wedge e_k^*)B([i,j])
                       \qquad(i,j,k\text{ distinct}).
$$
Fix a path on the $n$ indices. For each edge $(i,l)$ and each pair $j,k$ distinct from one another and both endpoints, record $c_{ijk}-c_{ljk}$. For fixed $j,k$ these differences recover all the entries given one value per component of the path with $j,k$ removed. This uses at most $3n^2$ more scalars.

To count the differences, choose uniformly one of the two matchings given by alternating edges of the path. Keep each of its edges independently with probability $1/2$. Color each unused vertex independently red or blue with equal probability. Take $L$ spanned by the sums $e_i+e_l$ of kept endpoints and the red basis vectors. For any kept edge, red $j$ and blue $k$, read (3) on
$$
       [i,j]+[l,j] \quad\text{against}\quad
                         (e_i^*-e_l^*)\wedge e_k^* .
$$
Both covectors kill $L$. This returns the desired difference up to two already recorded disjoint entries. Each difference is read with probability at least $1/64$, by retaining its edge, omitting any other edges meeting $j,k$, and selecting the colors. Apply the same entropy argument conditional on the previously recorded entries. This gives $q^{O(nr)}$ further choices and proves the claim. All signs work also in characteristic two.

## 3. Regular left arrays and a corner law

Let $S:F\otimes Z\to k^n$ have rows $s_l$, regarded as forms on $F\otimes Z$. For each coordinate of $Z$ they give one element of $(F\otimes D)^*$ by using $s_l$ on the $f_l$ component. Call $S$ regular when the resulting $a$ elements do not simultaneously annihilate the image of any nonzero (2). For uniform $S$ the probability of failure is at most
$$
                    \sum_{r\ge(n-1)/2} q^{O(n^2+nr)-ar}.
 \tag{4}
$$
This is at most $q^{-K n^2}$ for any specified constant $K$ upon taking $a\ge C_K n$.

Define
$$
       L_S=\{z\in X\otimes Z:S U(z)=0\}.
$$
For regular $S$ the map $z\mapsto S U(z)$ is onto the $n$-by-$n$ matrices. A relation would give vectors $v_l$, some nonzero, with $\sum_l s_l((x\wedge v_l)\otimes z')=0$ for all $x\in X,z'\in Z$. This would annihilate (2) with $B=0$ and one block column $Q_{lj}=v_l\lambda$ for any nonzero linear form $\lambda$. At least one such block is nonscalar and gives a nonzero quadratic map, a contradiction. In particular $S$ has rank $n$ and $\dim L_S=na-n^2$.

Now take $n$ columns $c_y\in L_S$ indexed by $1\le y\le n$. Write $H=\sum_{x,y}e_x\otimes e_y\otimes c_{xy}$ where $c_y=\sum_x e_x\otimes c_{xy}$. The equation
$$
                           \sum_y U(c_y)e_y=0
 \tag{5}
$$
requires $H\in\Gamma^2 X\otimes Z$. Let $\mathcal H_S$ denote the space of solutions with all $c_y\in L_S$.

**Corner law.** For regular $S$, equation (5) costs $ae-n$ independent equations on $L_S^n$. For independent uniform $H_1,\ldots,H_n$ in $\mathcal H_S$, the functional
$$
              B\longmapsto\sum_j s_j\big((B\otimes 1)H_j\big)
 \tag{6}
$$
is uniform in $\mathcal W$.

To see the dimension, on $\Gamma^2 X\otimes Z$ each $c_y\in L_S$ gives the scalar equations $s_l(U(c_y)v)=0$ for all $l,v$. Combining over $y$ replaces $v$ by $Q_l e_y$ for arbitrary matrices $Q_l$. A dependence is exactly simultaneous annihilation of (2) with $B=0$ and a single block column of $Q_l$. By regularity this requires each $Q_l$ scalar and these choices do give dependences. Thus
$$
 \dim\mathcal H_S=a\binom{n+1}{2}-n(n^2-1)
                     = n\dim L_S-(ae-n).
$$
For (6), vanishing identically on all choices of $H_j$ says for each $j$ that the functional $s_j((B\otimes 1)H_j)$ on symmetric tensors is a linear combination of those same equations. Writing their coefficients as $Q_{lj}$ gives precisely simultaneous annihilation of (2). Hence $B(x\otimes x)=x\wedge Q_{jj}x$ for all $x$, which gives $B\in\mathcal D$ since the difference factors through the exterior square. Conversely any such $B$ gives zero by symmetry and $c_y\in L_S$. This identifies the annihilator of the image and proves the law.

## 4. Normalization and differencing

On invertibility there is exactly one $S$ satisfying
$$
                         S A_0=0,\qquad S U(u)=I .
 \tag{7}
$$
We can discard nonregular $S$ at cost at most $q^{-K n^2}$ for any fixed $K$ by increasing the linear threshold. Here the array in (7) is selected from the data, so (4) alone requires justification.

If $z\mapsto S U(z)$ is surjective, (7) costs probability $q^{-mn^2}$ for each fixed $S$ by the independence of $m$ columns. Since there are $q^{aen}=q^{mn^2}$ arrays, (4) suffices then. Otherwise let $G\le X\otimes D$ be the nonzero relation space for $S U(z)$, consisting of the lists $(v_l)$ used in Section 3. It has zero core, meaning $X\otimes w\not\subseteq G$ for every nonzero $w\in D$, since the rows of $S$ are independent and exterior products span $F$. The number of arrays with this exact $G$ is at most $q^{a(en-\dim MG)}$ since each of the $a$ samples annihilates $MG=\sum_x(M_x\otimes1)G$. The probability of $S A_0=0$ for each is $q^{-(m-1)(n^2-\dim G)}$. The combined exponent is at most
$$
                  n^2-a\Delta(G),\qquad
                  \Delta(G)=\dim MG-\gamma\dim G.
$$
Apply [Generators, Lemma 1](Generators.md). The gap is at least $(n-1)/2$ and the count at excess $v$ at most $q^{O(n^2+nv)}$. This proves the required bound.

Fix regular $S$ and first columns with $S A_0=0$ and $A_0$ injective. For $u$ uniform subject to $S U(u)=I$, the matrix $A$ is always invertible. Given $z\in L_S$ there is a unique $r:X\to X\otimes k^{m-1}$ satisfying
$$
                             A_0 r+U(z)=0 .
 \tag{8}
$$
The increment in $W$ at $u+z$ is
$$
       H(r,z)(B)=\operatorname{tr}\big(S(A_{B,0}r+U_B(z))\big).
 \tag{9}
$$
Indeed changing $u$ adds $-A_0r$ to the last block of $A$. Inverting this block column operation and taking the trace gives (9), since $S$ is the last block row of $A^{-1}$. Thus $W$ depends affinely on $u$.

Take $d$ differences with independent uniform increments $z_i\in L_S$. By repeated Cauchy–Schwarz the conditional absolute character average to power $2^d$ is at most the average of
$$
                       \psi(p_d(H(r_1,z_1),\ldots,H(r_d,z_d))).
 \tag{10}
$$
Apply convexity to the outer subprobability distribution on $S,A_0$, whose weights include $q^{-n^2}$ for $S U(u)=I$. In this way we bound the $2^d$ power of the absolute average restricted to invertibility with regular $S$.

Now **drop injectivity of $A_0$**. Keep the normalization $q^{-d(na-n^2)}$ for the increments and sum over all pairs $(r_i,z_i)$ solving (8). Each solution automatically has $z_i\in L_S$. For every fixed $S,A_0$ the extra sum when $A_0$ is deficient is nonnegative, since each argument ranges over a vector space and (10) is a character of a multilinear form on these spaces. This gives the upper bound
$$
 q^{-n^2}\sum_{S\ {\rm regular}}
  \mathbb E_{T_0}\left[
       \mathbf{1}_{S A_0=0}\,
       \mathbb E_{z_i\in L_S}
       \sum_{r_i\,:\,(8)}\psi(p_d(H(r_1,z_1),\ldots,H(r_d,z_d)))\right],
 \tag{11}
$$
where $T_0$ denotes the independent first $m-1$ tensor columns. Keeping injectivity inside this average would interfere with the next linear conditioning.

## 5. Full sets of right coordinates

Call the tuple of $r_i$ full if the $dn^2$ coefficient vectors in $k^{m-1}$ of the $r_i e_j\in X\otimes k^{m-1}$ are independent, expanding the $X$ coordinate in its basis. In (11) fix any full tuple. By a change of basis on the first columns, put the vectors at distinct coordinate positions. Conditional on $S A_0=0$, the first columns are independent uniform in $L_S$ and remain so after the change of basis.

For each $(i,j)$, use the $n$ columns indexed by the coefficients of $r_i e_j$ as the $c_y$ of Section 3, adding $z_i$ to $c_j$. Conditional on the $z_i$ these columns are still independent uniform in $L_S$. Equation (8) at $e_j$ becomes exactly (5). This costs $ae-n$ equations separately on each of the $dn$ disjoint sets of columns. Conditional on all equations, for each $i$ the $n$ solutions indexed by $j$ enter (9) by exactly (6). Thus the $d$ increments are independent uniform in $\mathcal W$.

The contribution of the full tuples to (11) is at most the main term of (1). Indeed the number of tuples is at most $q^{dn^2(m-1)}$, canceling the cost $q^{-dn(ae-n)}$. The number of arrays is at most $q^{mn^2}$, canceling $q^{-n^2}$ and the cost $q^{-(m-1)n^2}$ of $S A_0=0$. The reference character average is nonnegative.

## 6. Deficient sets of right coordinates

For these terms we bound absolute values. Use an independent tensor $T_+$ of $m-1+d$ columns, namely the first columns and $d$ independent unrestricted columns $z_i$. Write $A_+$ for its exterior matrix and $w$ for its right nullity. Equation (8) produces $dn$ independent right kernel vectors by appending to $r_i e_j$ the vector $e_j$ at added column $i$ and zeros at the other added columns. Let $\mathcal E$ be existence of such a tuple which is deficient on the first columns.

In (11) replacing the $d$ restricted columns by unrestricted ones with the restriction retained as an indicator costs $q^{dn^2}$. Now $S$ must kill all of $A_+$, giving at most $q^{n(w-(d-1)n)}$ choices by the left nullity. There are at most $q^{dnw}$ choices for the right tuple. Including $q^{-n^2}$, the error is therefore at most
$$
                       \mathbb E_{T_+}\mathbf{1}_{\mathcal E} q^{(d+1)nw}.
 \tag{12}
$$

Here are the details controlling both factors. For $b=2(d+1)$ and $1\le l\le bn$, count ordered independent lists of $l$ right kernel vectors by their stacked image $G\le X\otimes k^l$ from $k^{m-1+d}$ as in [Generators, Section 4](Generators.md). At fixed image the expected count is at most
$$
                   q^{(d-1)\dim G-a\Delta(G)} .
$$
A product image must be full by independence. Summing over proper images by [Generators, Lemma 1](Generators.md) gives at most $q^{-K' n^2}$ for arbitrarily large fixed $K'$ upon increasing $C_{d,E}$, since $\dim G\le bn^2$, the gap is at least $(n-1)/2$ and the count at excess $v$ at most $q^{O(l^2+lv)}$. A full image contributes at most $q^{(d-1)nl}$. In particular at $l=2(d+1)n$ we have
$$
                   \mathbb E q^{lw}\le O_q(1)q^{l^2}.
$$
For $w<l$ this is immediate, and otherwise the independent lists number at least $q^{lw}\prod_{i\ge1}(1-q^{-i})$.

Take $l=dn$ for $\mathcal E$. A proper stacked image is already covered. For full image including the appended coordinates, the probability of the kernel conditions at a fixed tuple is $q^{-a e l}$ since every exterior output is spanned in each copy. There are at most
$$
                      q^{nl(m-1)+nl-(m-1)}
$$
choices of the first columns of the stacked map failing full rank, by testing a nonzero left relation. The appended coordinates are fixed. The resulting exponent is $-(m-1)$ since $ae=nm$. Thus $\Pr(\mathcal E)\le 2q^{-K'n^2}$ for any needed $K'$ with a large enough linear threshold. Cauchy–Schwarz in (12) proves the error bound with arbitrary fixed exponent in $n^2$.

Finally restore the discarded nonregular inputs of Section 4. The change in the $2^d$ power of the absolute average is at most $2^d$ times their probability since both averages have modulus at most one. Taking all error exponents with slack proves (1).

## 7. Application to comparison

For each $W$ define $R$ on $\operatorname{End}X$ by
$$
          \operatorname{tr}(R(H)K)
                 =W(x\otimes y\mapsto Hx\wedge Ky).
$$
Let $U_*$ be the partial trace of $R^3$ over $X^*$ in $X\otimes X^*$. In the inverse branch we claim
$$
          \Pr(A\text{ invertible and }U_*\text{ scalar})
                             \le q^{-\Omega(n^2)} .
$$
Indeed take the rectangle of [Parity, Section 2](Parity.md) with two disjoint index sets each of size $s=\lfloor n/7\rfloor$. For any nonzero linear test $p$ on that rectangle apply (1) with $d=3$ and $E=1$.

The trilinear character average on the right is at most $2q^{-s^2}$. Restrict the three arguments separately to the three supports of [Parity, Section 2](Parity.md). Each restriction can only increase the average, by first averaging the argument being restricted. There the only surviving order gives $\lambda u^t Bz$ with $\lambda\ne0$ and independent uniform vectors $u,z$ and matrix $B$ of dimension $s^2$. Averaging over $B$ proves the bound. Fourier inversion on the rectangle, with the zero coefficient bounded by one, now gives the claim since scalar matrices have zero rectangle.

For completeness the rest of the argument uses [SparseLaw, Sections 2, 4–8](SparseLaw.md). Already for $a\ge Cn$ the conditional inverse laws there match the reference on every list of 128 rows of $R$ outside an event of probability at most $q^{-4n^2}$. Thus outside a further event of probability $q^{-\Omega_q(n^2)}$, whenever the inverse branch occurs, every nonscalar matrix generates the full algebra under linear combinations, multiplication, application of $R$ and adjoining the identity. Apply this simultaneous assertion to $U_*$. The smaller-algebra event is exponentially small in $n^2$ by the claim. The fourth moment estimate for the auxiliary commutant on the good inverse laws is $q^{32n+O_q(1)}$, so the fallback cost factor $q^{36n+z}$ has negligible expected contribution by Hölder as there. The exceptional inputs are affordable at exhaustive cost.

The singular branch already has polynomial expected contribution at the linear threshold. For both branches matching uses a generated matrix basis or the auxiliary projection tuple to list first-mode candidates. After deduplication, ordered tuple comparison on the remaining modes gives witnesses and exact determinant counts on the original inputs, by [Extraction, Section 2](Extraction.md). The plus sign follows by annihilators as in [SparseLaw, Section 1](SparseLaw.md). The new test is conjugation invariant, and the remaining bounds there are uniform under changes of basis and arbitrary target selection. For bounded $n$ enumerate the first map directly. This proves the theorem.
