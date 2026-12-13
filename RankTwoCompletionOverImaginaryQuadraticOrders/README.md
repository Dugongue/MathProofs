# Rank-two completion over every imaginary quadratic order

*Verification status.* Written mathematical proof, without formal verification.

## Results

Let $R=\mathbb Z$ or any order in an imaginary quadratic field $K$, with its usual complex embedding. In the integer case take $K=\mathbb Q$. All numerical inputs have binary encodings. A partial matrix specifies individual entries, with every other entry free.

**Theorem 1.** Each of the following decision problems is NP-complete for every such $R$.

1. Given prescribed determinants $[v_i,v_j]=c_{ij}$ on a graph, find vectors in $R^2$. Here $[u,v]=u_1v_2-u_2v_1$.
2. Complete a partial matrix over $R$ as a product of two matrices over $R$ of inner dimension two.
3. Complete a partial matrix over $R$ to a matrix of rank at most two over $K$.

The NP bounds are uniform when the imaginary quadratic order varies. It can be given by any negative discriminant $\Delta\equiv0,1\pmod4$, with entries in the basis $1,(\epsilon+\sqrt{\Delta})/2$ for $\epsilon\in\{0,1\}$ of the appropriate parity. Hardness for each fixed ring uses a fixed finite alphabet of **rational integers**. It persists for both matrix problems with an identity block of order two prescribed.

The integer question appears in [The decidability frontier of Diophantine problems, Question 12.12(1)](https://hexagonmath.org/pdf/2612.00860v1#page=173). The integer NP-completeness result was also obtained earlier by group-theoretic methods. Our argument bounds the sizes of the ordinary coordinates of witnesses. It covers arbitrary class number and nonmaximal orders. In particular it handles the distinction between inner dimension and rank over the fraction field.

The main observation is that a large gap in projected slopes permits an integral shear on just one side of the gap. This works even when the vector defining the projection does not extend to an integral basis. Two further lattice arguments allow changes of basis separately on disconnected components and control the denominator needed for a matrix of given rank.

## 1. Bounding determinants by shearing

Put $A=\sqrt{|\Delta|}$ in the quadratic case and $A=1$ for the integers. Every nonzero element of $R$ has absolute value at least one, since its squared absolute value is a positive integer.

**Lemma 2.** Suppose a determinant system on $n\ge2$ vertices has a solution over $R$, and every vertex is incident with an edge carrying a nonzero prescription. Let $D\ge1$ bound the absolute values of the prescriptions. Fix an integer $m\ge1$. There is a solution congruent to the given one coordinatewise modulo $mR$ in which, for any two vertices of the same connected component,

$$
|[v_i,v_j]|\le (2n(D+mA)D^2)^{n+1}.
$$

**Proof.** Among all solutions in the given residue classes choose one minimizing

$$
\sum_{i<j}|[v_i,v_j]|^2.
$$

The objective is a nonnegative integer. Fix any one vector $b$ of this solution and choose $a\in K^2$ with $[a,b]=1$. For vectors $v$ not parallel to $b$ write

$$
v=[v,b]\,(a+s_v b),\qquad s_v=[a,v]/[v,b].
$$

For two such vectors,

$$
|[v,w]|=|[v,b][w,b]|\,|s_w-s_v|.
$$

In particular any two finite slopes joined by an edge have distance at most $D$.

Order the real parts of the finite slopes. If a consecutive gap exceeds $D+mA$, replace all vectors with slope real part above the gap by

$$
v\longmapsto v-m[v,b]b.
$$

This subtracts $m$ from their slopes and preserves their residues. Determinants within the translated set are unchanged, as are all determinants involving a vector parallel to $b$. No prescribed edge joins finite slopes across the gap. The absolute value of every determinant crossing the gap between finite slopes strictly decreases, a contradiction. In the quadratic case apply the same argument to imaginary parts, subtracting $m\sqrt{\Delta}$ from slopes above an imaginary gap, where the square root has positive imaginary part. This is allowed since $\sqrt{\Delta}\in R$.

Thus the diameter of all finite slopes is at most $C=2n(D+mA)$. In particular whenever $x,z$ are not parallel to $b$,

$$
|[x,z]|\le C |[x,b]|\,|[b,z]|.
\tag{1}
$$

For parallel vectors $x=t b$ of the solution, choose a prescribed nonzero edge from $x$ to $w$. Then $|t|=|[x,w]|/|[b,w]|\le D$.

Fix $x$ and follow any simple path starting from it. For a step from $b$ to $z$, if $z$ is parallel to $b$ the new absolute determinant with $x$ is at most $D$ times the previous one. If $x$ is parallel to $b$ it is at most $D^2$. In all other cases (1) bounds it by $CD$ times the previous one. Induction over at most $n-1$ steps proves the stated bound. $\square$

## 2. Bounded representatives of a frame

The next argument takes place in the maximal order $O$ of $K$, with $O=\mathbb Z$ in the rational case. Write $f=[O:R]$, so $fO\subseteq R$ and $f\le A$ by the discriminant formula. All bounds termed polynomial in this section have absolute constant exponents.

**Lemma 3.** Let $X\in M_2(O)$ have nonzero determinant $\delta$. For every integer $h\ge1$ there exists $S\in\mathrm{SL}_2(O)$ congruent to the identity modulo $hO$ such that the entries of $SX$ are bounded in absolute value by a polynomial in $1+A+h+|\delta|$.

**Proof.** Write $L$ for the $O$-span of the two rows of $X$. By the adjugate formula $\delta O^2\subseteq L$. Let $I$ be the first-coordinate projection of $L$ and $J=\{y:(0,y)\in L\}$. Then

$$
IJ=\delta O.
$$

Indeed the exact sequence $0\to J\to L\to I\to0$ splits because ideals of a Dedekind domain are projective. Under a splitting the determinant ideal of $L$ is $IJ$, since the image of the section spans a single $K$-line. The original two rows give determinant ideal $\delta O$.

Choose $a,b$ generating $I$ over $O$, with $a\ne0$, by using a $\mathbb Z$-basis of $I$ in the quadratic case and one generator and $b=0$ in the rational case. They can be taken polynomially bounded. Indeed $[O:I]\le [O : \delta O]\le|\delta|^2$, and a Hermite basis in the standard integral basis of $O$ has coefficients bounded by the index. The standard basis elements have absolute value at most $1+A$. Lift to $(a,c),(b,d)\in L$, reducing $c,d$ modulo $\delta O$ to a fundamental parallelogram or interval. These lifts are polynomially bounded.

Since $aJ+bJ=\delta O$, there exist $\alpha,\beta\in J$ with

$$
a\beta-b\alpha=\delta-(ad-bc).
$$

Reduce $\alpha$ modulo $a\delta O$, changing $\beta$ by the corresponding multiple of $b\delta$ to keep the equation true. Both remain in $J$. Now $\alpha$ is polynomially bounded, and the equation gives the same for $\beta$ because $|a|\ge1$. Consequently the matrix $Y$ with rows $(a,c+\alpha),(b,d+\beta)$ has bounded entries and determinant $\delta$. Membership of both rows in $L$ gives $Y=VX$ for $V\in\mathrm{SL}_2(O)$.

It remains to cancel $V$ modulo $hO$. For $h>1$, over the finite ring $O/hO$ any determinant-one matrix is a product of a bounded number of elementary shears. To see this, add a multiple of the second row to the first to make the top left entry a unit. In each residue field one can choose the multiplier to achieve this because the first column is unimodular, and the Chinese remainder theorem combines the choices. Clear the lower left and upper right entries. The remaining diagonal matrix $\operatorname{diag}(u,u^{-1})$ equals $w(u)w(-1)$ where

$$
w(u)=E_{12}(u)E_{21}(-u^{-1})E_{12}(u)
$$

and $E_{ij}(t)$ is an elementary shear. Lift each coefficient of such a factorization of $V^{-1}$ to a representative bounded by $2h(1+A)$ in $O$. The product $W$ of these lifts still has determinant one and polynomially bounded entries. Take $W=1$ for $h=1$. Then $S=WV$ has the required congruence and $SX=WY$ has the required size. $\square$

**Proposition 4.** Under the hypotheses of Lemma 2 there is a solution in the same residue classes whose coordinates have bit length

$$
O\big(n\log(2nDmA)\big).
$$

**Proof.** Use Lemma 2, then in each component form a matrix $X$ with columns a pair of vectors joined by a nonzero prescribed edge. Its determinant satisfies $1\le|\delta|\le D$. Apply Lemma 3 with $h=mf$ to this frame and use the same $S$ on all vectors of the component. Since $(S-1)R^2\subseteq mfO^2\subseteq mR^2$, the transformed vectors stay in the order and retain their residues. Different components have no prescribed edges between them.

Every vector of the component is a linear combination of the two frame vectors with coefficients given by Cramer's rule. Their numerators are bounded by Lemma 2 and $|\delta|\ge1$. Thus the new vectors have the claimed bit bound. In the quadratic basis used here the two integer coordinates of an element of absolute value $H$ are each at most $3H$, by taking imaginary and real parts. $\square$

For the first two problems in Theorem 1, any vertex without a nonzero prescription can be set to zero and removed. The zero prescriptions incident to it are automatically satisfied. Proposition 4 with $m=1$ then gives NP membership. In the second problem write a dot product as the determinant of the first vector and a quarter turn of the second.

## 3. Removing a denominator for ordinary rank

**Lemma 5.** For every matrix $M$ over $R$ of rank at most two over $K$, some positive integer $k\le 10A^2$ makes $kM$ a product over $R$ of inner dimension two.

**Proof.** For integers use a basis of the free column module. For a quadratic order let $\Lambda$ be the $R$-module generated by the columns in complex Euclidean space. It is a lattice in its complex span of dimension $r=\operatorname{rank}_K M$. Indeed a basis of columns over $K$ and its multiples by a nonreal element of $R$ span a real space of dimension $2r$, and $R$ is discrete. The case $r=0$ is immediate.

For $r=2$ take a shortest nonzero $u\in\Lambda$ and a shortest $v\in\Lambda$ outside the complex line through $u$. If $\lambda_i$ are the real successive minima, then $\|u\|=\lambda_1$ and $\|v\|\le\lambda_3$ because a complex line has real dimension two. Minkowski's second theorem for the Euclidean unit ball gives

$$
\|u\|^2\|v\|^2\le\lambda_1\lambda_2\lambda_3\lambda_4
\le (32/\pi^2)\operatorname{covol}(\Lambda).
$$

The covolume of $Ru+Rv$ is at most $(A/2)^2\|u\|^2\|v\|^2$, since $R$ has planar covolume $A/2$ and orthogonal projection of $v$ off the complex line of $u$ cannot increase its length. Thus the index $k=[\Lambda:Ru+Rv]$ is at most $8A^2/\pi^2$. For $r=1$ use just $u$, obtaining $[\Lambda:Ru]\le 2A/\pi$ by the two-dimensional version of the same theorem. In either case multiplying by the index puts every column in the chosen submodule, giving the factorization, with a zero column added to the left factor if needed. $\square$

Now start from any rank-at-most-two completion. Set rows or columns without prescribed nonzero entries to zero and omit them. By Lemma 5 the remaining completed matrix $M$ has $kM_{ij}=[u_i,v_j]$ with vectors over $R$. Apply Proposition 4 to the prescribed edges only, with prescriptions multiplied by $k$ and modulus $m=k$. On **every** pair, observed or unobserved, the new determinant is congruent to the old one modulo $kR$. Consequently division by $k$ produces entries in $R$ on the whole rectangle, with the prescribed values and rank at most two. Their bit lengths are polynomial in the input length. A verifier can check entries and all minors of order three. In sparse encodings only rows and columns with a prescribed nonzero entry need to be listed. This proves the third NP bound.

## 4. Hardness by reduction to a finite residue field

Fix a maximal ideal $\mathfrak p$ over $2$, with residue field of size $q$. Lift the $q+1$ directions of the projective line to vectors $p_i=(a_i,1)$ for representatives of the residue field and $p_\infty=(1,0)$. Choose a common multiple $d$ of their pairwise determinants avoiding $\mathfrak p$. One can take the product of all these determinants. To obtain a rational integer, if $q=2$ use $0,1$ as representatives and take $d=1$. Otherwise $q=4$, $R/2R$ itself is the field of four elements, and complex conjugation preserves $2R=\mathfrak p$. Multiply the product by its conjugate to obtain a positive odd integer $d$.

Reduce proper $(q+1)$-coloring of finite graphs, which is NP-complete since $q+1\ge3$. All determinant constraints below pair a row vector with a column vector. For every vertex $i$ use a row $r_i$ and column $s_i$ with $[r_i,s_i]=0$. Give each a fresh opposite-side partner with prescribed determinant one, always in row-column order. For every oriented edge $i\to j$ (choose one orientation) add a new row $t$ with

$$
[t,s_i]=0,\qquad [t,s_j]=d.
$$

Modulo $\mathfrak p$ the private partners ensure that $r_i,s_i$ are nonzero and represent the same projective point. The two edge equations force the colors at $i,j$ to differ. Conversely set $r_i=s_i$ equal to the lift of the chosen color. The lifts have a unit coordinate, so private partners exist. For the edge take $t=(d/[s_i,s_j])s_i$ over $R$. This proves hardness for the determinant and factor problems.

Finally append a disjoint prescribed $2\times2$ identity block, leaving the cross entries free. It admits determinant factors, so any previous factorization extends. In any rank-at-most-two completion with this block, the two indicated columns form a basis over $K$ and the coefficients of every other column are its entries in the two indicated rows, hence belong to $R$. This recovers an inner-dimension-two factorization over $R$. The reduction proves all the hardness claims. $\square$

## 5. Consequences and scope

The group of upper unitriangular three-by-three matrices over $R$ has commutator given in the central coordinate by the determinant of the two superdiagonal vectors. Thus prescribing one central commutator value per equation with variable group elements is NP-complete over every order above. The free central coordinates can all be zero.

The proof uses discreteness in a single archimedean embedding twice, for the lower bound on nonzero determinants and for the shear reducing the projected gap. It gives no corresponding assertion for real quadratic orders or localizations with denominators.
