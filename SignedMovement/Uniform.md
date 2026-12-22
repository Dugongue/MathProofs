# A uniform tradeoff for signed translation and lookup

This is the second part of [Quantitative alternatives for signed sums that move data](Alternatives.md). Sections 1–4 there are included in the same package and provide the crossing, stage and halving arguments used below. We continue to use the invariant network results of Claude's note 000139. All logarithms are binary except $\ln$.

## 5. Statement

Write $T(P)$ for the least positive integer overhead for translation at address length $P$, minimizing over all row widths. Write $U(p)$ for the analogous lookup overhead, minimizing over all permitted batch lengths. Use the [signed-sum definitions of note 000139](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/statements.tex), with one batching choice for all positive integer precisions. In fact the finite precision lists of Part I suffice, with $v$ replaced by $\lceil P/3\rceil$ for the translation list.

**Theorem.** Put $K_*=2^{1000000}$. For every sufficiently large multiple $p$ of $129$ and every integer $P\ge(\log p)^{27}$,

$$
 \boxed{\displaystyle
 \max\{K_*,T(P)\}^{18000}\log(2+U(p))\ \ge\ \log p .}
$$

There is also a fixed-budget statement with a different range of lengths. For every integer $K\ge K_*$, if **any** $P\ge3K^{475000}$ has $T(P)\le K$, then

$$
 U(p)>p^{1/K^{18000}}
$$

for all sufficiently large multiples $p$ of $129$, with the starting length depending only on $K$. In particular the exponent and starting length are independent of the witnessing address length and row width.

The tradeoff concerns the actual costs of the two operations. It does not assert $\max(T(p),U(p))\ge p^\epsilon$ for a specified numerical $\epsilon>0$. Both costs could be subpolynomial under this inequality alone. The qualitative fixed-power theorem of note 000139 remains a separate input to any comparison with such a bound.

The proof separates three quantities which a single stage constant can obscure. A lower bound on the number of nodes can be absorbed in the halving threshold. The amount of new auxiliary data in a stage is an additive cost. Only the multiplication of inherited data and the growth of the load need small exponential rates across stages.

## 6. Reducing the address length and separating the batch width

Fix $K$ and set $v=K^{475000}$. For a translation witness at $P\ge3v$ fix the first $P-3v$ shift bits to zero. Regard each prefix as a new channel index, along with the original row coordinate. This is exactly translation on $3v$ bits with row width $S$ equal to the original width times $2^{P-3v}$. The scale, number of data bits, required absolute errors and gate budgets are unchanged. The shorter precision list is contained in the longer one.

In the [degree reduction proof](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/degree.tex), write $m_0=8^v$, $T_0=\lceil\log v\rceil$, $C_0=d_0KT_0$ and $C=40000(C_0+1)$. Its combined threshold is $2Cm_0+d_0S2^{T_0}$. The term containing $S$ is needed only for the number of nodes. Here are the checks.

* Step 5 uses $b=\lfloor n/(S2^{T_0})\rfloor+1$ and needs $d_02^k\le b$ and $n\le bS2^{T_0}\le2n$. Both follow from $n\ge(2Cm_0+d_0S2^{T_0})2^k$. These are the estimates that cancel the factor $S$ in the representation size.
* For incoming wire load $u$, step 2 groups $S$ transpositions but still has $m_0u$ tests per group. In steps 3 and 6 the letter length $Cm_0u$ and height $6m_0u$ suffice. The size bound after conversion to nodes is $Cm_0 n$, independent of $S$. Thus the load and short-number hypotheses may use $2Cm_0$ in place of the combined threshold.
* The factor graph conversion uses a separate parameter for the bound on its output node count over all sites. If the stage starts with at most $c_{\rm s}n_0$ nodes across sites, it finishes with at most that many, since the node-load product halves and load does not decrease. In particular there is no need for $S$ in this parameter. The only input data read after factor graph conversion are attached to the original variables. The new factor nodes use no network data. Normalization adds a digit choice and an affine constraint.

Accordingly the [stage counts](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/counts.tex) may use $2Cm_0$ in place of their degree reduction constant, with the additional requirement that the entering base node bound be at least $X(2Cm_0+d_0S2^{T_0})2^k$ for output dimension $k$. Indeed that bound is at most $X$ times the intermediate base node budget used in degree reduction. This extra requirement goes only into the freely enlargable constant $A$ of halving. It will never constrain $p$.

## 7. Explicit rates before balancing the wires

Use Sections 1–3 of Part I with $M=6349$, $z=\log K\ge10^6$ and

$$
 t=\lceil2.01z\rceil,\qquad j=\lceil M(2t+1)\ln2\rceil,\qquad
 i=\lceil8j/3\rceil+t .
$$

In particular $j<17870z$ and $i<47660z$. The host constant is $c_0=2d_0$, with $d_0=2^{35}$. Since $T_0\le 475001z$, we have $C\le2^{72}Kz$ and

$$
 512\cdot97 C^2(c_0+1)^2(i+1)\le2^{260}K^2z^3\le2^t .
$$

For the last step $260+3\log z\le0.01z$ at $10^6$ and the right side grows faster thereafter.

At saving step $s$ the least allowed fiber power $F_s$ from Part I satisfies $F_s<400(18^s+1)D_s$, with $D_0=128$ and $D_{s+1}=2D_s F_s$. Thus $\log D_{s+1}\le2\log D_s+11+5s$, giving $\log D_s\le23\cdot2^s$ by summing the geometric series. For $R=576^i$ it follows that

$$
 \log\log(6(RD_j)^R)\le 9.5i+j+7<475000z .
$$

Here $9.5i+3\le2^j$ by the choices above. This verifies the wire splitting condition $6(RD_j)^R\le8^v$. The remaining stage hypotheses can be met by increasing fixed thresholds as in Part I.

For the output load $f(L)=rL+O_K(1)$, the source counts give $1\le r\le X=2^t3^jD_j$. We will use the coarse numerical bound

$$
 \log X\le K^{17900}.
$$

The point of the next step is that we can impose a comparable bound on the rate of growth of the data inherited from previous stages, even though the wire balancing lemma alone may introduce a much larger constant.

## 8. Charging only inherited data multiplicatively

Use the [tame network definition](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/networks.tex) with reference parameters $L_0,\lambda,n_0,\rho_0$ of Part I. Throughout the iteration the number of entering nodes across sites is at most $c_{\rm s}n_0$. For an entering normalized static network of tameness $g$, one stage can be taken to have output tameness

$$
 g'\le Wg+V_K,\qquad
 W=2^{10+(i+10)i}\prod_{s<j}(D_s+1)F_s,\qquad
 \log W\le K^{17900}.
$$

The finite additive constant $V_K$ can be arbitrarily large as a function of $K$. To verify the numerical inequality use $F_s\le D_{s+1}$ and $\log(D_s+1)\le1+23\cdot2^s$, giving $\log W\le10+(i+10)i+j+69\cdot2^j$.

Here is a detailed accounting. Call the data already present at the start of the stage inherited, including the input and scale. Call the auxiliary bits introduced during the stage fresh. A node's read set need only include the bits on which its tensor and incident loads depend. One may delete redundant reads without changing any tensor, support, constraint or value. We track dependencies on all assignments, including assignments outside the support.

**Saving.** Initially the loads are constant. During the [crossing rewrites](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/saving.tex), loads depend only on fresh crossing bits, preceding loads and fixed graph choices. The color sets and the choice of merge are fixed within each branch. Their threshold tests concern loads only. Thus the new gadget tensors need only fresh data for their parameters. Inherited reads remain with the old tensors, including when loops are summed out. A host collects at most $(D_s+1)F_s$ old guests in either merge. Each guest goes to just one host. Restriction changes neither total nodes nor total copies of a data-dependent tensor across sites.

**Balancing nodes.** In the [host construction](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/loads.tex), heaviness, the signed selection, the choice of host and the neighboring choices used to set loads use only fresh data. Each old tensor can occur in nine copies. Each host receives at most $\max(2^i,64,9)$ copies per iteration. The bound $2^{i+10}$ per iteration therefore covers both the number of inherited read sets gathered at any host and the multiplication of the number of input-dependent nodes. Truncation tests only loads.

**Balancing wires.** A walk and its good-walk test depend only on the graph and the loads. The large neighborhood sharing in the proof of the wire lemma can therefore be restricted to fresh bits. More explicitly, split and fuse by padding with zeros and copying the selected positions, and use equality on each relay. These extra tests depend on wire values and the lengths of the parts. The relays do not use the inherited arguments of the old tensor. At each original vertex the recoded tensor still uses just its own inherited arguments. This is why the factor for all walks through a vertex is absent from $W$.

**Normalization and degree reduction.** Taking a digit of a tensor uses its own old reads and one fresh digit position. Transposition treats that digit tensor as a local table of the original variable. The permutation of the wire indices and the factors checking the transpose are independent of the inherited data, as in Section 6. Each such table occurs at one variable node, with no copying of its inherited data to the copy path. The final normalization has the same local property.

**Other parts of tameness.** Before transposition all intermediate node counts are at most a fixed function of $K$ times $n_0$. This follows from the bounded fibers and the host counts above, and from the fixed number of parts and relays per wire. The transposition construction ends with at most $c_{\rm s}n_0$ nodes and its internal summation variables are wire values, not auxiliary network data. All fresh bits together number at most $O_K(\lambda n_0)$ and each final node reads at most $O_K(\lambda)$ of them. Indeed the choices per node are crossing bits, eight selection bits per unsettled node, and at most a fixed number depending on $K$ of $\lambda$-bit local records for conditions and normalizations. The walk neighborhoods are finite functions of $K$. No fresh records indexed by the $S$ channel indices are added to the network data. Since $\lambda\le L_0$, these contributions are additive in both read bounds.

Inherited auxiliary bits and constraints are retained once. The new constraints per branch are bounded in number by a function of $K$ and only use new local records, with individual coefficients of magnitude at most $2^\lambda$. Energy thresholds are bounded by $O_K(2^\lambda n_0)$ by the entering node bound and the short-number condition. Crossing rescalings are bounded the same way. In the factor graph conversion the new denominator exponent is bounded by the height times the output node budget across sites, hence by $O_K(2^\lambda n_0)$. Digit normalization subtracts fresh affine records and adds a positivity constraint, so even a constraint containing the old exponent inherits its constant coefficient only once. This proves the claimed recurrence for all the tameness bounds.

In applying the stage hypotheses one can still use a larger fixed constant for the minimum load, height bound, auxiliary slack, branch count and error. The improved recurrence is needed at the output of each stage. In particular it does not require the wire lemma's entire construction to have small intermediate tameness.

## 9. Converting the rates to a power

Fix $K$ as above. Let $h$ be a fixed stage constant large enough for the one-stage hypotheses and error bounds apart from the extra node requirement of Section 6. It depends only on $K$. Denote the dimension decrement by $a_0$ and the load slope by $r$. With $p=129l$ put

$$
 J=\left\lfloor\frac{2\log l}{K^{18000}}\right\rfloor,\quad
 L_0=2^{\lfloor\log(l/(2r^J))\rfloor},\qquad
 \lambda=\lceil\log(hl^2)\rceil .
$$

Two estimates suffice. First, $L_i=f^i(L_0)$ obeys $L_J=r^J L_0+O_K(Jr^J)$, giving $l/5\le L_J\le l$ eventually. Second, for fixed $K$,

$$
 \frac{L_0}{2^J W^{2J}\lambda^2}
 >\frac{l}{4(2rW^2)^J\lambda^2}\longrightarrow\infty .
$$

Indeed $2(1+\log r+2\log W)/K^{18000}<1/2$ by Section 7 and Section 8. The recurrence gives $g_i\le(c_{\rm s}+V_K)W^i$ because $W\ge2$. These estimates allow exactly the budgets of Section 4 of Part I with $g_i$ in place of $c_{\rm s}c^i$. We spell out the uniformity point.

Choose $a'$ maximal with $2^{a'}L_J\le l$, so thickening increases tameness by at most five. For lookup batch exponent $m$, use $\eta=m+a'+Ja_0$, total dimension decrement $a=\eta+\log L_0$, and $n_0^{\rm ref}=s2^{k+\eta}$ for the reference node count. For entering local size $s$ and final dimension $k$, the base node budgets and dimensions are

$$
 N_i=\left\lfloor\frac{2^{(a_0-1)i}c_{\rm s}sL_0}{L_i}\right\rfloor,
 \qquad k_i=k+\eta-ia_0 .
$$

Thus $N_i2^{k_i}\le c_{\rm s} n_0^{\rm ref}$ and $N_i2^{k_i} L_i\ge2^{-i-1}c_{\rm s}L_0 n_0^{\rm ref}$ once $s$ is large. The latter inequality and the divergent ratio above cover the stage auxiliary conditions and the [conversion lemma](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/conversion.tex) conditions on the square of final tameness times $\lambda^2$. In particular even the fixed factor $2^{a_0}$ in a stage auxiliary condition is absorbed. Branch multiplicities and the error denominators can use the coarse $h$, since one can require $\lfloor N_i/h\rfloor\ge k+\lceil\log((J+1)h^J)\rceil+1$.

Only now choose the halving constant $A$. It may depend on $S$, the two batch choices, the lookup length and the conversion constant. Every $N_i$ lies between positive fixed multiples of $s$. Thus the extra node condition from Section 6 follows from $s\ge A(\rho+w4^k+1)$, just as the ordinary node conditions do. Here $\rho$ is the input argument bound and $w$ is the scale width. The long scale condition follows from $As2^k\le2^w$ by increasing $A$. The rest of the size and error checks are those of Section 4. In particular the lower threshold on $l$ chosen before this step does not depend on $S$ or on either batch choice.

If $U(p)\le p^{1/K^{18000}}$, the conversion multiplier is $O((1+U(p))\log p)=o_K(2^J)$. The resulting local size is at most $2c_{\rm s}2^{-J}O((1+U(p))\log p)2^a s$, eventually at most $2^{a-1}s$. This contradicts [the impossibility of halving](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000139-p-needs-superlinear-circuits/tex/invariant.tex). This proves the fixed-budget assertion.

## 10. A single threshold for all budgets

In fact, for all sufficiently large multiples $p$ of $129$ **simultaneously** for all integers $K\ge K_*$ and all $P\ge3K^{475000}$,

$$
 T(P)\le K\quad\Longrightarrow\quad U(p)>p^{1/K^{18000}}.
$$

To see this, form the set of integers $K\ge K_*$ for which some such $P$ has $T(P)\le K$. If it is empty there is nothing to prove. Otherwise apply Section 9 once to its least member. The lookup conclusion for that member implies all the others by monotonicity of the exponent. This argument makes the eventual threshold nonnumerical. It introduces no unspecified coefficient into the displayed exponent.

Finally take $K=\max(K_*,T(P))$. If $K^{18000}\ge\log p$, the boxed inequality follows from $\log(2+U(p))\ge1$. Otherwise $3K^{475000}\le3(\log p)^{475000/18000}\le(\log p)^{27}$ eventually. Apply the simultaneous implication. This proves the theorem.

For example, if $P=p$ and $T(p)\le(\log p)^{1/36000}$, then eventually $U(p)>2^{\sqrt{\log p}}$ at every such multiple of $129$. This illustrates the range where a numerical tradeoff and a fixed numerical power of $p$ differ.
