# Integral tensor rank is not additive for two nonsplit blocks of gap two

**Theorem.** There exist $A,B\in\mathbb Z^{27\times27\times54}$ with third flattening ranks 53 and
$$
R_{\mathbb Z}(A)=R_{\mathbb Z}(B)=55,\qquad
R_{\mathbb Z}(A\oplus B)=109.
$$
Both have rational tensor rank 53. Neither third slice lattice is saturated in its rational span. Thus the direct sum saves exactly one integral product even though the rank of each summand exceeds its flattening bound by only two.

The direct sum uses separate coordinates in all three modes. Integral rank is the least number of matrices $x_j y_j^t$ with integral factors whose **integer span** contains every third slice. The coefficients for the slices are the third factors. A nonzero integral matrix of matrix rank one factors integrally, by taking a primitive vector on the common column line. We use the analogous definition over a field.

For context on the field problem see [Buczyński, Postinghel and Rupniewski](https://arxiv.org/abs/1902.06582) and [Shitov](https://arxiv.org/abs/1712.08660). In this example both rational ranks are at the flattening bound and add over the rationals. The integral lower bound uses different reductions for different candidate decompositions.

## Outline

Each tensor contains 52 specified rank-one slices. On deleting the first two rows and columns they form two lists of 26, each with a single linear relation. These relations lift to nonzero multiples of two matrices in the upper left corner. This allows the two tensors to share one product.

A putative list of 54 products can enlarge the rational slice space by at most one dimension. The projected lists are chosen so that products in this extension are confined to the corner and at most two exceptional indices. All the other specified slices still require individual terms. We then choose a prime depending on the exceptional indices. At this prime the remaining terms must cover both those indices and a two-dimensional matrix space of tensor rank three. This costs one more term than is available.

## 1. Building the two lists of columns

Use zero-based column positions $0,\ldots,25$. Put
$$
(e_1,\ldots,e_{10})=(0,1,6,10,23,26,34,41,53,55),\qquad
D_{ij}=j^{e_i}\quad(1\le j\le16),\qquad U=[I_{10}\mid D].
$$
The 45 positive differences of distinct exponents are distinct, by direct subtraction. Every square minor of $D$ is nonzero over $\mathbb Q$. A nonzero linear combination of $m$ distinct monomials has at most $m-1$ distinct positive zeros. Divide by the lowest power and apply Rolle's theorem and induction. Expanding along identity columns now proves that any ten columns of $U$ are independent.

Color position $j$ by $j\bmod7$. For each tensor separately, assign one distinct prime to each of the 21 unordered pairs of different colors. All 42 primes are different and at least 17. For every prime assigned to a pair require that, after deleting the two colors and **either** the first seven positions **or** any one position, $U$ still has rank ten modulo that prime. We can also require this for all pairs, since at least eleven columns remain and all sufficiently large primes work. The [programs](Construction.md) provide specific primes and check the required ranks.

For the current tensor let $L$ be the product of its 21 primes and $\lambda_j$ the product of the six primes assigned to pairs containing the color of $j$. Each $\lambda_j>1$, and after deleting any three positions the remaining entries still have gcd one. Indeed any assigned prime divides at most eight entries.

Let $w$ be the row of 26 integers with ones at positions $0,\ldots,6$ and zeros elsewhere. Take
$$
K=\ker_{\mathbb Z}(U\operatorname{diag}(\lambda)),\qquad
wK=g\mathbb Z,\qquad g>0.
$$
The kernel has rank 16. Take as rows of $Y$ an integral lattice basis of $K\cap\ker w$ and complete it to a basis of $K$ by a row $z$ with $wz^t=g$. We identify row and column coordinate vectors when taking kernels. Write $u_j,y_j$ for the columns of $U,Y$. Here are the details ensuring these choices and the needed properties.

* At any of the 42 primes the weighted matrix has rank ten even outside the first seven coordinates. On the current side two colors vanish, while at a prime of the other side all multipliers are units. Adjoining $w$ increases the rank to eleven. In particular $g$ exists and is coprime to all 42 primes. Indeed the reduction of $K$ is the full kernel there, since $K$ is saturated and the rank is preserved. The same reasoning applies to the joint kernel after adjoining $w$.
* Any six columns of $Y$ are independent over $\mathbb Q$. A dependence would give a nonzero vector supported on those positions in the row span of $U\operatorname{diag}(\lambda)$ and $w$. Outside the positions and the first seven, at least thirteen columns remain, so the coefficients on the ten rows must vanish. The seven ones in $w$ exclude the remaining possibility.
* At an assigned prime on the current side all columns of $Y$ of the two assigned colors are together independent modulo that prime. A combination of the eleven constraint rows supported on the marked positions vanishes outside those positions and the first seven. The rank test kills the first ten coefficients, and there are unmarked ones in $w$. Also any two columns of $U$ are independent modulo this prime, using the first two powers $1,j$ for two power columns, and the nonzero entries for a power column paired with an identity column.
* At every coordinate the stacked matrix of rows $Y,z$ has a primitive column. Indeed deleting one column of $U\operatorname{diag}(\lambda)$ leaves rank ten modulo every prime. For primes dividing $L$ use the rank test. At all other primes use the identity columns, replacing a missing column by the column at argument one if needed. Thus the projection of the kernel onto this coordinate is surjective modulo every prime, and hence over the integers.

## 2. Rank at most two in the projected space

Put $N_j=u_jy_j^t$. We claim their only rational relation up to scale is $\sum_j\lambda_jN_j=0$, and every matrix of rank at most two in their span is a combination of at most two of them.

Write a combination as $U\operatorname{diag}(\lambda_j t_j)Y^t$. Restoring the row $z$ to $Y$ adds at most one to the matrix rank. The rows of the stacked matrix multiplied on the right by $\operatorname{diag}(\lambda)$ are a basis for the kernel of $U$. We may change this basis to $[-D^t\mid I_{16}]$. Thus if the original combination has rank at most two, the matrix
$$
\big(j^{e_i}(v_j-s_i)\big)_{1\le i\le10,\ 1\le j\le16}
$$
has rank at most three, where $s_i$ are the first ten labels $t$ and $v_j$ the last sixteen.

For disjoint sets $I,J$ of four rows each, choose nonzero row dependences $\alpha,\beta$ respectively on those sets. Eliminate $v_j$ from their two equations, by cross multiplication without division. For all sixteen arguments,
$$
\sum_{i\in I,\ l\in J}\alpha_i\beta_l(s_i-s_l)j^{e_i+e_l}=0.
$$
All sixteen exponents are distinct by the difference property. The monomial bound forces every coefficient to be zero. Thus any two disjoint quadruples of rows share at least one label. Some label occurs at least seven times. Otherwise the multiplicity groups can be split into parts of sizes between four and six, a contradiction. Indeed use a group of size four through six if present, and otherwise accumulate groups of size at most three until first reaching four.

Call this label $s$. At most three column labels differ from $s$, since on four rows labeled $s$ and four contrary columns the displayed matrix would be an invertible minor of $D$ with nonzero column scalings. At most three row labels differ as well. Subtract $s$ from every label using the kernel relation. There are now at most six nonzero coefficients. The corresponding columns of $U$ and of $Y$ are separately independent, so the original matrix has rank equal to the number of these nonzero coefficients. This proves both claims, including uniqueness of the relation by taking rank zero.

## 3. Lifting the relations to the corner

Use row and column spaces each of dimension $2+10+15=27$, with the same coordinate names in both. Write $e,f$ for the first two unit vectors. Embed $u_j$ into the next ten coordinates and $y_j$ into the last fifteen. In the corner put
$$
C=ee^t,\qquad X=ef^t,\qquad Y_0=fe^t,\qquad
\mathcal H=\operatorname{span}_{\mathbb Q}(C,X,Y_0).
$$
Use a side subscript $i\in\{A,B\}$ as needed on all the data above. Define $M_i=L_i g_i$ and $b_i=M_{i'}-2$ where $i'$ is the opposite side. On side $i$ define
$$
P_j(t)=\left(u_j+\frac{Lw_j}{\lambda_j}e\right)
\left(y_j+z_j(f+t e)\right)^t .
$$
Our list of 52 products consists of
$$
P_{1j}=P_j(1),\qquad P_{2j}=P_j(b_i)^t .
$$
Each is primitive as an integer matrix. The first factor has a primitive $u_j$ part. On the other side the entries include $y_j,z_j$, jointly primitive. The kernel equations and the definition of $g$ give
$$
\sum_j\lambda_jP_{1j}=M_i(X+C),\qquad
\sum_j\lambda_jP_{2j}=M_i(Y_0+b_i C). \tag{1}
$$
In fact after the terms containing $u_j$ vanish by the kernel equations, the remaining sum uses $wY^t=0$ and $wz^t=g$.

Let $\pi$ delete the first two rows and columns. The two projected lists are in disjoint rectangles with disjoint rows and columns. Thus ranks add between them. By Section 2 their relation space has dimension two, generated by the two disjoint lists of $\lambda$ coefficients, and any projected matrix of rank at most two in their combined span is generated by at most two projected products in total. It follows that
$$
W=\mathcal H+\operatorname{span}_{\mathbb Q}\{P_{lj}\}
$$
has dimension $50+3=53$. Moreover every element of $W$ of rank at most two is of the form
$$
h+\sum_{t\in T}c_t P_t,\qquad
h\in\mathcal H,\quad |T|\le2,\quad c_t\ne0, \tag{2}
$$
where $t$ now denotes a list index $(l,j)$. Indeed the kernel of $\pi$ on $W$ is precisely $\mathcal H$ by (1). The rank in (2) is $\operatorname{rank}h+|T|$. The projected left and right factors on any such $T$ are separately independent, so after adjoining $e,f$ on both sides the matrix separates into blocks in these bases. In particular the rank-one matrices of $W$ are the individual product lines and the rank-one matrices of the corner.

## 4. The tensors and a shared product

Use the 52 products themselves as slices of side $i$. Add two slices, given by the following rule for $(r,s)=(1,0),(0,1)$. Set
$$
x_{i'}=M_{i'}r,\quad y_{i'}=M_{i'}s,\quad
t=x_{i'}+b_{i'}y_{i'},\quad
x_i=-y_{i'}-t,\quad y_i=-x_{i'}-t .
$$
The extra slice on side $i$ is $x_i X+y_i Y_0+tC$. These formulas use scalar coefficients unrelated to the column vectors in Section 1.

The first extra slice is $M_{i'}(-X-2Y_0+C)$, which together with (1) spans the corner over $\mathbb Q$ because $2+2b_i\ne0$. Thus the rational slice space is $W$ and its dimension 53 is attained as rational tensor rank by a basis among the rank-one generators. At every prime assigned to side $i$, the two projected relations (1) become independent relations on the first 52 **full** slices, since each list has unmarked positions. Consequently the rank modulo that prime is at most $50+2=52$. This proves nonsaturation.

At such a prime, $M_{i'}$ is a unit and $b_{i'}=-2$ modulo the prime. The two extra slices, in coordinates $(X,Y_0,C)$ and divided by the unit $M_{i'}$, become
$$
(-1,-2,1),\qquad(1,2,-2).
$$
They span $C,X+2Y_0$. The only rank-one line in this plane is $C$, by the determinant $-2u^2$ of $vC+u(X+2Y_0)$.

For the direct sum keep all 104 individually embedded products. Write $e_i,f_i$ for the embedded unit vectors of the two sides. Use just five more products,
$$
e_i(f_i+e_{i'})^t,\quad(f_i+e_{i'})e_i^t
\quad(i=A,B),\qquad
(e_A+e_B)(e_A+e_B)^t .
$$
For an extra slice on side $i$, give the four single-side products coefficients $x_A,y_A,x_B,y_B$ respectively and the last coefficient $t$. The two cross entries vanish since $x_A+y_B+t=y_A+x_B+t=0$. The opposite diagonal is $M_{i'}(r(X+C)+s(Y_0+b_{i'}C))$. Subtract it integrally using (1) on that side. This proves the upper bound 109. Separately each tensor costs at most 55 by its 52 products and the three corner units.

## 5. Confining any shorter list

Fix one tensor. Suppose a list of at most 54 integral products represents its slices with integral coefficients. Delete any zero terms. Its rational span contains $W$ and has dimension at most one more. We show that after replacements of no greater cost there is a set $T$ of at most two indices such that each product is either on a line $\mathbb Q P_j$ with $j\notin T$, or in the rectangle
$$
\mathcal R_T=
\langle e,f,\text{left factors at }T\rangle
\otimes
\langle e,f,\text{right factors at }T\rangle .
$$
Indices here range over all 52 positions. If all products are in $W$, take $T$ empty by (2).

Otherwise, for the analysis alone, scale each outside product rationally to have the same nonzero image modulo $W$. Thus differences between normalized outside products are in $W$ and have rank at most two.

If every such difference has rank at most one, the outside products have a common left or a common right direction. Indeed a pair with independent factors on both sides would have difference of rank two. If two have independent left directions, their right directions agree and a third differing on the right could not agree with both on the left. This also covers one outside product. Return to the original integral coefficients. On every slice the sum of the outside contributions belongs to $W$. The lattice generated by these integral sums has a basis of at most the number of outside terms, with every basis element of rank one by the common direction. Use this integral basis instead. We are back in the case of products inside $W$.

If two normalized products have difference of rank two, use (2) on their difference and take the resulting $T$. Both products lie in $\mathcal R_T$ because their left and right spans are exactly the column and row spaces of their difference. Fix one of them, $Q$. For any other normalized outside product $Z$ use (2) on $Z-Q$ with index set $S$. The projected left factors on $S\cup T$ are independent and so are the right factors, since there are at most four indices. Extend them in the original spaces together with $e,f$ to bases, using the full factors. If some index $j$ belongs to $S\setminus T$, then $Z$ has a nonzero isolated diagonal entry there and no other entry in its row or column. Since $Z$ has rank one it would be proportional to $P_j$, contrary to being outside $W$. Hence $S\subseteq T$ and $Z\in\mathcal R_T$. This proves the assertion without using scaled coefficients in the decomposition.

## 6. Counting the required terms

We need the following description of the intersection with the rectangle. If
$$
\sum_{j\notin T} c_j P_j\in\mathcal R_T ,
$$
then on each of the two lists the coefficients outside $T$ are a constant multiple of the corresponding $\lambda_j$. Indeed the projection has rank at most $|T|\le2$. Its sparse representation from Section 2 can only use indices in $T$, by independence of the projected factors on the union of at most four indices. Subtract that representation and use the two projected relations. When the $c_j$ are integers the two constants are integers, by the gcd property after deleting $T$.

Every line $\mathbb Q P_j$ outside $T$ must occur. Otherwise the slice $P_j$ is represented by the rectangle and integral multiples of the other outside products, since all $P_j$ are primitive. Move those multiples to the left in the intersection formula. The coefficient one at the missing position would be an integer multiple of $\lambda_j>1$. This is impossible. Thus at most $|T|+2$ products remain in the rectangle.

Choose a color pair containing all colors of $T$, using any completion if necessary. The same colors are used on both lists. Reduce modulo its assigned prime $p$ on the current side. **Every integral combination of outside products in the rectangle vanishes modulo $p$.** Indeed by the intersection formula it is a sum of integer multiples of the relations (1) restricted to the unaffected positions. Both full relations vanish modulo $p$ and the omitted terms have coefficients divisible by $p$.

Apply this to the expressions for the slices $P_j$ with $j\in T$ and the two additional corner slices. The contribution of outside terms to each is in the rectangle by subtraction, and hence zero modulo $p$. The remaining $|T|+2$ or fewer products over $\mathbb F_p$ must cover all these slices. By Section 1 the left factors at $T$ are independent after projection, and likewise on the right, including when one position is in each list. Thus we can use bases in which the required matrices are the $|T|$ separate diagonal units and the corner plane $C,X+2Y_0$.

This space has dimension $|T|+2$. A covering by at most that many products must be a basis inside the space. A rank-one matrix there must lie in just one diagonal block by additivity of ordinary matrix rank on block diagonal matrices. In the corner the rank-one matrices span only the line of $C$. Thus a rank-one basis is impossible. This contradiction proves the individual lower bound 55.

Finally the [small total excess bound](SmallExcess.md) yields $R_{\mathbb Z}(A\oplus B)\ge53+53+\min(3,2+2)=109$. This matches Section 4 and completes the proof.

## Scope

The example disproves exact additivity for arbitrary nonsplit gap-two pairs. It does not contradict the one-term theorem, the split gap-two theorem, or any assertion concerning rank over a field. In particular the prime used in Section 6 is chosen after the putative shorter list has been confined. No single reduction is asserted to witness rank 55.
