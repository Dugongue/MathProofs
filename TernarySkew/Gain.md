# A uniform physical gain from mirrored projections

Let $b>1$ satisfy $b^3-b=2/9$, and put $\lambda=1+b$, $\eta=\lambda/3$. Every triple of ternary POVMs in finite dimension has generalized visibility at least
$$
 \boxed{\eta+10^{-15}}. \tag{1}
$$
Equivalently, for the three trace minima in [the completion formula](../TernaryCompletion/Completion.md),
$$
 t+q\ \ge\ (\eta+10^{-15})(p+q).
$$
In particular this holds at $q=p/2$. This strengthens the physical conclusion of the [earlier uniform estimate](../PhysicalTernary/Dual.md). We make no assertion about the degree of a polynomial certificate. The quantitative gain is small and does not reach the [phase benchmark](../TernaryPhaseOptimum/Root.md).

The proof works directly on a square root of the dual bound. Left multiplication by an outcome projection acts approximately as right multiplication by a contraction. This lets us apply a short algebraic obstruction to ideal three-fold overlaps without a long sequence of trace substitutions. The ideal obstruction is due to [Designolle and Farkas](https://arxiv.org/abs/2609.20728v1). We use the [symbolic parent](../TernaryMeasurementGap/Parent.md) and its [marginal estimates](Marginal.md).

## 1. Estimates on the dual matrix

It suffices to work with projective measurements by simultaneous dilation and compression of a parent. Use [visibility duality](../PhysicalTernary/Symmetry.md) with normalization
$$
 Y_P\ge0,\quad Z\ge Y_P+Y_Q+Y_R,\quad
 \sum_P\operatorname{Tr}(P Y_P)=1.
$$
Here the sum runs over all nine labeled outcomes, and the inequalities over selections of one outcome per setting. The infimum of $\operatorname{Tr}Z$ is visibility, by rescaling the reciprocal dual. Suppose
$$
 \operatorname{Tr}Z=\eta+e^2,\qquad 0\le e\le\sqrt{10^{-15}}.
$$
The symbolic parent ensures the cost is at least $\eta$. Put $v=\sqrt Z$, $Y_P=vD_Pv$, where $D_P$ is obtained by inversion on the support and extended by zero. Then $D_P\ge0$ and $D_P+D_Q+D_R\le I$. We use the Hilbert-Schmidt norm $\|\cdot\|_2$. Operator norms have no subscript.

Use a direct sum over all permutations of settings and independent permutations of outcomes within settings, putting the relabeled tests and $Z$ on the summands divided by the number of permutations. This preserves feasibility and normalization. Every estimate summed or averaged below over equivalent choices therefore has equal terms for those choices. In particular $\|R v\|_2^2=(\operatorname{Tr}Z)/3>1/5$ for each projection $R$.

Use $a,c,j$ from [the marginal estimate](Marginal.md), so $c=1/3$, $a=b^2-c$, $j<159/100$. Put
$$
 F_P=P(aI+b(Q+R)+QR+RQ),\qquad C=a+2bc+2c^2,
 \quad K=I-D_P-D_Q-D_R .
$$
For every selection we have
$$
 \begin{aligned}
 \|(I-P)vD_P\|_2&\le 6e/5,\\
 \|F_P vK\|_2,\ \|(F_P-CP)vD_P\|_2&\le 5e/2,\\
 \|(QRQ-cQ)vD_P\|_2&\le 7e . \tag{2}
 \end{aligned}
$$

Indeed for the symbolic parent with effects $G_{PQR}$ and marginals $M_P$ the exact deficit is
$$
 e^2=\sum_{P,Q,R}\operatorname{Tr}(G_{PQR}\,vKv)
       +\sum_P\operatorname{Tr}((M_P-\eta P)Y_P).
$$
The first sum uses each of the 27 selections once. The marginal contains $\kappa(I-P)$ with $\kappa>89/1000$, and, separately in the same positive decomposition, the averaged Gram form on $F_P-CP$ and the two directed defects divided by $9j$. The parent has the corresponding forms on $F_P$ and the directed defects divided by $81j$. With $d=-1/(2\lambda)$ and $\ell=c/\lambda$ the common form is
$$
 \|f\|_2^2+2d\operatorname{Re}\langle f,d_1+d_2\rangle
       +\ell(\|d_1\|_2^2+\|d_2\|_2^2).
$$
It dominates $(1-2d^2/\ell)\|f\|_2^2$ and separately $(\ell-2d^2)(\|d_1\|_2^2+\|d_2\|_2^2)$ by completing squares. The two coefficients exceed $1/4$ and $1/25$ respectively by $2193/2000<b<1097/1000$. In particular there is a slightly stronger first bound $1-2d^2/\ell> 7/25$. The parent has 81 equally weighted distinguished terms and the marginals have nine terms with internal averages. Thus the first-amplitude squared norms are at most $25j e^2/7$, and each directed squared norm is at most $25j e^2$. These estimates initially have $\sqrt K,\sqrt{D_P}$ as right factors. Since both are contractions we may use $K,D_P$ instead. The leakage estimate follows from $9\kappa>25/36$. This proves (2).

## 2. Right multiplication

Let $T_x$ be the sum of $D_P$ over setting $x$, and write $x,y,z$ for three distinct settings. For $P$ in $x$,
$$
 \|P v-vD_P-\tfrac b2 P v(T_y+T_z)\|_2\le5e .
$$
To see this, average $F_P v$ over $Q,R$ after inserting $I=K+D_P+D_Q+D_R$ on the right. Divide by $C>9/5$. The $K$ term costs at most $5e/(2C)$ and the $D_P$ term is $P vD_P$, replaceable by $vD_P$ at cost $6e/5$. For the $D_Q$ term average over $R$ first to get $P[(a+bc)I+(b+2c)Q]vD_Q$. Replacing $QvD_Q$ by $vD_Q$ costs at most $6e/5$ after division, since $b+2c<C$. Use $b C=2c(a+bc+b+2c)$ and treat $D_R$ identically. These errors sum to less than $5e$.

Summing over $P$ in $x$ gives
$$
 vT_x+\tfrac b2 v(T_y+T_z)=v+E_x,\qquad \|E_x\|_2\le15e.
$$
Inverting the three scalar equations gives
$$
 vT_x-v/\lambda=\frac{E_x-(b/(2\lambda))\sum_i E_i}{1-b/2}.
$$
Taking the absolute row sums here and for the sum of the other two equations gives
$$
 \|vT_x-v/\lambda\|_2\le43e,\qquad
 \|v(T_y+T_z)-2v/\lambda\|_2\le50e,
$$
since the multipliers of $15e$ are $(1+b/(2\lambda))/(1-b/2)$ and $(2-b/\lambda)/(1-b/2)$. Consequently
$$
 \|P v-\lambda v D_P\|_2\le70e. \tag{3}
$$
Here we used $\lambda(5+25b)<70$. Clip the spectrum of $\lambda D_P$ to $[0,1]$ to obtain a positive contraction $\widehat P$. The error in (3) cannot increase, by using the eigenbases of $P$ and $\lambda D_P$ on the two sides. Therefore every word $W$ of length $m$ in projections satisfies $\|Wv-v\widehat W\|_2\le70me$ with the corresponding product of contractions in the same order.

It follows for all distinct settings that
$$
 \begin{aligned}
 \|(QPQ-cQ)v\|_2&\le110e,\\
 \|(R(PQ+QP)R-2c^2R)v\|_2&\le800e. \tag{4}
 \end{aligned}
$$
For the first use $vT_z$ for the third setting, (2) and $\|QPQ-cQ\|\le2/3$, giving $\lambda(21+43\cdot 2/3)e$. For the second apply $F_R-CR$ to $Rv$ and use (3), (2) and $\|F_R-CR\|\le7$. The cost is at most $(490+5\lambda/2)e$. Subtract $b$ times the two pair defects $RPR-cR,RQR-cR$ to obtain the second estimate. When a defect of norm at most $L$ from (4) is followed by a word of length $m$ before $v$, add at most $70Lme$ to its bound by right multiplication.

## 3. Nine contractions in one corner

Fix $R$ and write $P_i,Q_s$ for the other two settings. Use the maps
$$
 T_{ij,s}=9RP_i Q_s P_j R \quad (0\le i,j,s\le2).
$$
For fixed $s$ suppress that index. Adjoints exchange $i,j$. We have
$$
 \begin{aligned}
 \|(T_{ii}-R)v\|_2&\le1800e,\\
 \|(T_{ij}T_{jk}-T_{ik})v\|_2&\le26000e,\\
 \|(T_{ij}+T_{ji})v\|_2&\le17000e\qquad(i\ne j).
 \end{aligned} \tag{5}
$$
Indeed the first replacement is $P_i Q_s P_i\to cP_i$ followed by $RP_iR\to cR$, costing at most $[9(110+70\cdot2/3)+3\cdot110]e$. In the product use $P_j R P_j\to cP_j$ then $Q_s P_j Q_s\to cQ_s$, with suffix lengths three and two. The cost is at most
$$
 [81(110+3\cdot70\cdot2/3)+27(110+2\cdot70\cdot2/3)]e .
$$
For the last inequality sum the two off-diagonal symmetrizations incident to $i$. Their sum is $9R(P_i Q_s+Q_s P_i)R-2T_{ii}$, with bound $(9\cdot800+2\cdot1800)e$ by (4). Add two such sums and subtract the third, then divide by two.

For $i\ne j$ replace $T_{ij}$ by $U_{ij}$ obtained by clipping singular values to one, retaining the adjoint pairing. These contractions belong to the $R$ corner. As $\|(T_{ij}^*T_{ij}-R)v\|_2\le28000e$ by (5), singular value calculus gives
$$
 \|(U_{ij}-T_{ij})v\|_2,\quad
 \|(U_{ij}^*U_{ij}-R)v\|_2\ \le28000e . \tag{6}
$$
Indeed both scalar errors are at most $|s^2-1|$ for singular value $s\ge0$ on that corner.

Every $U_{ij}$ admits a contraction on the right with error at most $4500e$. Indeed the raw $T_{ij}$ and its adjoint have corresponding right maps (replace the five projections by their hats) with error at most $9\cdot5\cdot70e$ each. Put the two maps and their adjoints in self-adjoint off-diagonal two-by-two block form and use $\operatorname{diag}(v,v)$ between these block operators. Clipping the two self-adjoint spectra to $[-1,1]$ does not increase the Hilbert-Schmidt error, by the two eigenbases and the scalar Lipschitz inequality. This clips singular values on each side. Taking one off-diagonal block gives the bound since $\sqrt2\cdot3150<4500$.

For distinct $i,j,k$ the relation $U_{ij}U_{jk}=U_{ik}$ has error at most $240000e$ on $v$. Indeed $\|T_{ij}\|\le9/2$ by replacing $Q_s$ by $Q_s-I/2$ between distinct projections. Expand the product difference as
$$
 (U_{ij}-T_{ij})U_{jk}+T_{ij}(U_{jk}-T_{jk}).
$$
Using the right contraction for $U_{jk}$, the cost including (5) and clipping the result is at most
$$
 [28000+(11/2)4500+(9/2)28000+26000+28000]e .
$$

## 4. A short contradiction

Set $A_s=U_{01,s}, B_s=U_{12,s}, C_s=U_{02,s}$. Use $R$ as the identity in the corner. In this section one unit of cost is $400000e$ in Hilbert-Schmidt norm after application to $v$. The following relations and their adjoints each cost at most one unit (two for the final reverse product), including any surrounding words of contractions from this list with at most six letters on the right:
$$
 \begin{gathered}
 A_s^*=-A_s,\qquad A_s^2=-R,\qquad
 \sum_s A_s=0,\qquad\text{and likewise for }B,C,\\
 A_s B_s=C_s,\qquad B_s A_s=-C_s .
 \end{gathered} \tag{7}
$$
Here are the error details. Skewness costs at most $(17000+56000)e$, the square at most $(73000+28000)e$ by left multiplication and (6), and the sum at most $84000e$ by $\sum_s T_{ij,s}=0$ for $i\ne j$. The forward product and its adjoint have already been bounded. We charge **two units** for $B_s A_s=-C_s$ and its adjoint. Indeed take the adjoint-form product $B_s^* A_s^*=C_s^*$ and replace each of the three adjoints by its negative. For each of the primary relations, adding a right suffix of length at most six costs at most $3\cdot6\cdot4500e$ by its operator norm bound and right contractions. Thus the primary relations cost at most one unit each. For the reverse product with such a suffix the cost is at most $[240000+3\cdot73000+2\cdot4500+2\cdot6\cdot4500]e$, below two units, by first making the replacements on $v$ and then appending the suffix.

Put $A=A_0$, $B=B_0$, $X=A_1-A_2$, $Y=B_1-B_2$. In the cost accounting multiplication by $X,Y$ or a two-letter sum of the form $B_1+B_2$ costs a factor two by expansion. Adjoints of derived relations have the same cost by taking adjoints of the derivations, using the adjoint versions of (7). We give the entire count:
$$
 \begin{array}{c|c}
 \text{relation}&\text{cost}\\ \hline
 X^2=-3R,\quad Y^2=-3R&8\ \text{each}\\
 YB+BY=0&8\\
 XY=-3AB&10\\
 XB+AY=-2(C_1-C_2)&8
 \end{array}
$$
Indeed $Y^2=2(B_1^2+B_2^2)-(B_1+B_2)^2$ costs $4+3+1$, and likewise for $X$. Replacing $B$ by $-(B_1+B_2)$ in the anticommutator costs four and leaves twice a difference of squares. For $XY$ expand as $2(A_1B_1+A_2B_2)-(A_1+A_2)(B_1+B_2)$, replace the first products, sum $C_1+C_2=-C_0$, and use the two sums and the product at index zero, costing $4+2+3+1$. The final row uses the two sums at cost four, then the two surviving products with factor two.

Right multiplication of $XY=-3AB$ by $Y$ gives $X=ABY$ at cost $(20+16)/3=12$. Hence
$$
 XB=AY\quad\text{at cost }12+8+2=22,\qquad
 BX=AY\quad\text{at cost }12+6+2=20 .
$$
The first uses $YB=-BY$, the second $BA=-AB$ at cost three before multiplying by $Y$. Both then use $B^2=-R$.

By the final row of the table and skewness of $C_1,C_2$, the sum of $XB+AY$ with its adjoint vanishes at cost $8+8+4=20$. Replacing $AY$ by $XB$ on both sides of this symmetrization and dividing by two gives $XB+(XB)^*=0$ at cost 32. Replacing $B^*X^*$ by $BX$ costs four. Thus $XB+BX=0$ at cost 36, whereas $XB-BX=0$ at cost 42. We obtain $XB=0$ at cost 39. Multiply on the right by $B$ and use $B^2=-R$ to get $X=0$ at cost 41. Multiplying on the left by $X$ and using $X^2=-3R$ gives $R=0$ at cost $(82+8)/3=30$. All substitutions here take place in products of at most six letters, so the suffix allowance in (7) suffices.

We conclude
$$
 \|Rv\|_2\le 30\cdot400000e\le 12000000\sqrt{10^{-15}}<1/\sqrt5 ,
$$
contradicting Section 1. This proves (1). $\square$
