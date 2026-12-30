# Exponential size of equivariant linear pencils

Let $A_1,A_2,A_3$ be complex vector spaces of dimension $n\ge 2$, and put
$$
G=\prod_{i=1}^3\mathrm{SL}(A_i),\qquad
V=A_1\otimes A_2\otimes A_3.
$$

**Theorem 1.** Suppose $U,W$ are finite-dimensional algebraic $G$-modules of common dimension $M>0$. If $F\colon V\to\mathrm{Hom}(U,W)$ is equivariant and linear and $F(T)$ is invertible for some $T$, then
$$
M\ \ge\ 2^{\lfloor n/(6\cdot256\cdot64^2)\rfloor}.
$$
The modules may have arbitrary multiplicities.

The proof selects a constituent of maximum degree in a mixed tensor realization. Each map out of this constituent must contract at least two covariant indices against $T$. We first show that in low degree these pair contractions have a common kernel in every prescribed symmetry type. The main point is to control each partition separately.

## 1. A common kernel with prescribed symmetries

Write $\delta=1/(256\cdot64^2)$. Fix an integer $0\le D\le\delta n$ and set $N=n-D$. Let $L_1,L_2,L_3$ have dimension $N$. For each $i<j$ let
$$
R_{ij}\ \subseteq\ L_i^*\otimes L_j^*,\qquad \dim R_{ij}\le n.
$$
For nonnegative integers $m_i$, write $K(m_1,m_2,m_3)$ for the subspace of $\bigotimes_i L_i^{\otimes m_i}$ killed by every contraction of an $i$-slot and a $j$-slot against any element of $R_{ij}$. Slots of the same color $i$ may be permuted, so $K$ is a module for $\prod_i\mathfrak S_{m_i}$.

**Lemma 1.** For partitions $\lambda_i$ with $\sum_i|\lambda_i|\le D$, the representation $\boxtimes_i[\lambda_i]$ occurs in $K(|\lambda_1|,|\lambda_2|,|\lambda_3|)$, where $[\lambda]$ is the Specht module. Empty partitions are allowed.

We use two facts about these kernels.

* The set of occurring triples of diagrams is closed under taking subdiagrams. Indeed, restrict a nonzero isotypic component to the symmetric groups on the retained slots. By the branching rule any prescribed triple of subdiagrams occurs upon this restriction. Choose a nonzero vector of that type and apply a functional on the discarded slots giving a nonzero result. All contractions on retained slots still vanish.
* The dual of $K(m_1,m_2,m_3)$ is the quotient of $\bigotimes_i (L_i^*)^{\otimes m_i}$ by the sum of the spaces obtained by inserting $R_{ij}$ in any eligible pair of slots, with arbitrary tensors in the remaining slots. This follows by taking annihilators.

### A graded algebra that detects diagrams

Introduce finitely many groups of variables indexed by $g$. Each has a color $i(g)$, an auxiliary space $B_g$ of dimension $h_g$, and a choice of symmetric or exterior algebra. The free algebra $\mathcal A$ is the tensor product of the algebras
$$
\mathcal A_g=\mathrm{Sym}(L_{i(g)}^*\otimes B_g)
\quad\text{or}\quad
\mathcal A_g=\bigwedge(L_{i(g)}^*\otimes B_g).
$$
Use the usual sign on interchanging two exterior generators. For each pair of groups $g,f$ of distinct colors $i<j$ impose the quadratic relations given by the image of
$$
R_{ij}\otimes B_g\otimes B_f
$$
under rearrangement and multiplication. Let $\mathcal Q$ be the resulting quotient, with the natural action of $\prod_g\mathrm{GL}(B_g)$.

Suppose a tuple of auxiliary Schur modules $\boxtimes_g\mathbb S_{\xi_g} B_g$ occurs in $\mathcal Q$. Define $\eta_g=\xi_g$ for a symmetric group of variables and $\eta_g=\xi_g^{\mathsf t}$ for an exterior group, where $\mathsf t$ denotes diagram transposition. **There is an occurring triple of kernel diagrams in which diagram $i$ contains every $\eta_g$ of color $i$.**

To see this, set $m_g=|\xi_g|$ and $m_i^{\rm tot}=\sum_{g\,\mid\,i(g)=i}m_g$. In this multidegree, form
$$
K(m_1^{\rm tot},m_2^{\rm tot},m_3^{\rm tot})^*
\otimes\bigotimes_g B_g^{\otimes m_g}.
$$
Take coinvariants for $\prod_g\mathfrak S_{m_g}$ acting simultaneously on the corresponding slots of the two factors, with a sign twist for exterior groups. This gives the stated component of $\mathcal Q$. Indeed, the free tensor construction gives $\mathcal A$ after taking these coinvariants, and the inserted relations describing $K^*$ map onto precisely the degree component of the quadratic ideal. By Schur-Weyl duality, self-duality of Specht modules and the sign rule for transposition, some triple in $K$ restricts to a representation containing $\boxtimes_g[\eta_g]$. Restricting to one group at a time gives the containment by branching.

### An estimate for one free group

Give a group of auxiliary dimension $h$ weight $t$ per generator, where $0<t\le1/4$. Its weighted dimension, the sum of its graded dimensions times $t^{\rm degree}$, is
$$
Z_{N,h}(t)=(1-t)^{-Nh}
\quad\text{or}\quad
Z_{N,h}(t)=(1+t)^{Nh}
$$
in the symmetric and exterior cases, respectively. Put $d_s(\xi)=\dim\mathbb S_\xi\mathbb C^s$, taking this as zero if there are too many rows. By the Cauchy and dual Cauchy formulas the contribution of auxiliary type $\xi$ is
$$
d_h(\xi)d_N(\xi^\circ)t^{|\xi|},
$$
where $\xi^\circ$ is $\xi$ in the symmetric case and $\xi^{\mathsf t}$ in the exterior case.

For integers $1\le a\le b$ take
$$
h=64a,\qquad t=64b/N,
$$
assuming $t\le1/4$. We bound the contribution $Z_{\rm miss}$ of types whose diagram $\xi$ misses the rectangle of $a$ rows and $b$ columns. Split $\xi$ into its first $a$ rows $\alpha$ and its remaining rows $\beta$. Then $|\beta|\le hb$ since $\xi$ has at most $h$ rows and $\xi_a<b$. The Littlewood-Richardson coefficient $c_{\alpha,\beta}^{\xi}$ is one since $\xi/\alpha$ is a translate of $\beta$. Simultaneous transposition preserves this coefficient. Thus
$$
d_h(\xi)\le d_h(\alpha)d_h(\beta),\qquad
d_N(\xi^\circ)\le d_N(\alpha^\circ)d_N(\beta^\circ).
$$
Weyl's dimension formula gives
$$
\frac{d_h(\alpha)}{d_a(\alpha)}
=\prod_{i=1}^a\prod_{j=a+1}^h
\left(1+\frac{\alpha_i}{j-i}\right)
\le\prod_{i=1}^a\binom{\alpha_i+h}{h}
\le 2^{|\alpha|+ah}.
$$
Summing independently over $\alpha$ and $\beta$ and using
$t^{|\beta|}\le16^{hb}(t/16)^{|\beta|}$ gives
$$
Z_{\rm miss}\le 2^{ah} Z_{N,a}(2t)\,16^{hb}Z_{N,h}(t/16).
$$
Here and below $\log$ denotes the natural logarithm. For $0\le u\le1/2$, both choices satisfy $\log Z_{N,h}(u)\le 2Nhu$. Since $a\le b$,
$$
\log Z_{\rm miss}
\le \left(\frac{5+\log 16}{64}+\frac18\right)Nht
<\frac14 Nht.
$$
For the full group $\log Z_{N,h}(t)\ge (4/5)Nht$, using $\log(1+t)\ge t/(1+t)$.

### Imposing the relations

Cover each nonempty $\lambda_i$ by rectangles anchored at its upper left corner. Use the row and column counts
$$
(1,\lambda_{i,1}),\qquad
(2^j,\lambda_{i,\,2^{j-1}+1})\quad(j\ge1)
$$
whenever the indicated row exists. These rectangles cover all rows. Their total area is at most $4|\lambda_i|$. The first two rectangles together cost at most three times the first row length. For $j\ge2$ the area is at most four times the total length of rows $2^{j-2}+1$ through $2^{j-1}$.

Allocate one group $g$ of the same color for each rectangle. If its height is at most its width, use symmetric variables, and otherwise use exterior variables. Let $a_g$ be the smaller side and $b_g$ the larger. Choose
$$
h_g=64a_g,\qquad t_g=64b_g/N.
$$
Thus the requirement $\xi_g\supseteq (b_g^{a_g})$ ensures that $\eta_g$ contains the original rectangle. We have
$$
\sum_g h_gt_g \le 4\cdot64^2D/N\le1/63,\qquad t_g\le1/4.
$$

For any multigraded space here let $Z$ denote its dimension weighted by $\prod_g t_g^{m_g}$ in multidegree $(m_g)_g$, summed over all multidegrees. All sums converge by the free algebra bound. Write $\mathcal Q_{-g}$ for the quotient formed without group $g$. The map
$$
\mathcal Q_{-g}\otimes\mathcal A_g\twoheadrightarrow \mathcal Q
$$
imposes just the relations incident to $g$. If the other endpoint is $f$, there are at most $n h_g h_f$ such generators of weight $t_gt_f$. Lift a homogeneous basis of $\mathcal Q$ back to the domain. Products of these lifts with monomials in the new relations span the domain by induction on total degree. Indeed, after subtracting a linear combination of lifts, every remaining element is a sum of new relations times elements of smaller degree. The relations commute up to signs, so ordered monomials suffice. Counting unrestricted nonnegative powers gives an upper bound even when a relation has odd degree in exterior variables. Consequently
$$
Z(\mathcal Q)\ \ge\
Z(\mathcal Q_{-g})Z_{N,h_g}(t_g)
\prod_{f\,\mid\,i(f)\ne i(g)}(1-t_gt_f)^{n h_g h_f}.
$$
The logarithm of the product is at least
$$
-2n h_g t_g \sum_f h_f t_f \ \ge\ -\frac1{25}N h_g t_g.
$$

The same surjection is $\mathrm{GL}(B_g)$-equivariant. By complete reducibility in each multidegree the part of $\mathcal Q$ missing the required rectangle for $g$ has weighted dimension at most $Z(\mathcal Q_{-g})Z_{\rm miss}$. Dividing by the preceding lower bound gives a fraction at most
$$
\exp(-N h_g t_g/2)=\exp(-2048a_g b_g).
$$
At index $j\ge0$ there are at most three rectangles and each has area at least $2^j$. Hence the sum of all missing fractions is bounded by $3\sum_{j\ge0}\exp(-2048\cdot2^j)<1$. Some auxiliary type therefore meets every rectangle requirement. The containment and downward closure established above give Lemma 1. When all diagrams are empty the scalar tensor already proves it.

## 2. Degree and contraction of irreducible modules

For a simple $\mathrm{SL}_n$-module with Dynkin labels $m_1,\ldots,m_{n-1}$ define its degree to be
$$
d=\sum_{j=1}^{n-1}m_j\min(j,n-j).
$$
For a simple $G$-module sum these degrees over the three factors.

When $d\le\delta n$ in a single factor, write the highest weight as
$$
(\alpha_1,\ldots,\alpha_p,0,\ldots,0,-\beta_q,\ldots,-\beta_1).
$$
Here $\alpha$ has $m_j$ columns of height $j$ for $j\le n/2$, and $\beta$ has $m_j$ columns of height $n-j$ for $j>n/2$. Thus $|\alpha|+|\beta|=d$. Denote the module by $[\alpha,\beta]_A$ for the defining space $A$. For $n\ge6/\delta$, the degrees considered here satisfy $d+1<n/2$. By Pieri's rule, in
$$
A\otimes[\alpha,\beta]_A
$$
every constituent occurs once and comes from adding one box to $\alpha$ or removing one box from $\beta$. Indeed, one can shift the displayed weight by a constant to apply the polynomial Pieri rule and then undo that determinant twist. Increasing a permissible entry by one gives exactly these two possibilities. The degrees change by $+1$ and $-1$, respectively.

We give details of the removal map to specify which tensor contractions it uses. Inside
$$
\mathbb S_\alpha A\otimes\mathbb S_\beta A^*
$$
take the Cartan component generated by the product of highest weight vectors. This realizes $[\alpha,\beta]_A$. For a splitting $A=P\oplus Q$ with $\dim P\ge p$ and $\dim Q\ge q$, it contains
$$
\mathbb S_\alpha P\otimes\mathbb S_\beta Q^*,
$$
where $Q^*$ annihilates $P$. In fact, with the basis of $P$ before that of $Q$, the product of highest weight vectors lies there, and its $\mathrm{GL}(P)\times\mathrm{GL}(Q)$-span is the whole displayed space.

For $\beta'$ obtained by removing a box, contract the incoming $A$ against a negative slot in $\mathbb S_\beta A^*\subseteq (A^*)^{\otimes|\beta|}$, project the residual slots to $\mathbb S_{\beta'} A^*$, and project the product to the target Cartan component. This realizes the removal arrow for a suitable choice of slot and Schur projections. To verify nonvanishing, work on the displayed space with the incoming vector in $Q$. Branching of $[\beta]$ to the remaining slots contains $[\beta']$. In the tensor-power realization, some slot and projection detect that branch, since the permutations of any chosen Specht vector span $[\beta]$. The resulting nonzero tensor with a singled-out $Q^*$ slot has a nonzero contraction with some vector of $Q$. The output lies in $\mathbb S_\alpha P\otimes\mathbb S_{\beta'} Q^*$ and hence already in the target Cartan component. Equivalently one can choose the initial Specht vector in the desired branch and then use uniqueness of the intertwiner. All these arrows are linear combinations of slot contractions followed by projections.

## 3. Proof of Theorem 1

Put $r=\lfloor\delta n/6\rfloor$. If $r=0$ the assertion follows from $M>0$. Assume $r\ge1$ and suppose $M<2^r$.

First, every constituent of either module has degree at most $\delta n$. Otherwise, splitting the three sets of Dynkin labels into the halves $j\le n/2$ and $j>n/2$ gives one half with total column size at least $r$, after dualizing its factor if needed. Weyl's dimension formula is increasing in every Dynkin label, so we may retain just a selection of these columns. A single column of height $s\in[r,n/2]$ gives dimension $\binom ns\ge 2^r$. If all columns are shorter, take columns until the total size $k$ first reaches $r$. Then $r\le k<2r\le n/2$. The corresponding Schur module has dimension at least $\binom nk\ge2^r$, since each set of $k$ distinct entries from $\{1,\ldots,n\}$ fills a semistandard tableau by placing them in order along successive rows. Both cases contradict the dimension assumption.

Let $D$ be the maximum degree among constituents of $U$ and $W$. We may assume some constituent attaining it lies in $U$. If necessary replace the pencil by its transpose from $W^*$ to $U^*$, which preserves equivariance, invertibility and the degrees. Choose one copy
$$
E=\boxtimes_{i=1}^3[\alpha_i,\beta_i]_{A_i}\ \subseteq\ U
$$
of degree $D$. Every simple target of a nonzero block from $E$ is reached by one Pieri step in each factor. The degree cannot increase, so at least two steps must remove boxes from the negative diagrams. This also covers the possibility that there are no such blocks.

Fix an arbitrary tensor $T\in V$. Split $A_i=P_i\oplus Q_i$ with $\dim P_i=D$ and $\dim Q_i=N=n-D$, and put $L_i=Q_i^*\subseteq A_i^*$. For $i<j$ and remaining index $k$, define $R_{ij}$ to be the space of bilinear forms on $L_i\times L_j$ given by
$$
(x,y)\longmapsto (x\otimes y\otimes z)(T),\qquad z\in A_k^*,
$$
with factors placed in their original order. Its dimension is at most $n$. Since $\sum_i |\beta_i|\le D$, Lemma 1 shows that the common contraction kernel in the negative slots has type $\boxtimes_i[\beta_i]$. By Schur-Weyl duality it contains a nonzero vector in the chosen realization of $\bigotimes_i\mathbb S_{\beta_i} L_i$. Indeed, the kernel is invariant under slot permutations and hence contains the whole Specht factor of any of its nonzero multiplicity vectors.

Tensor that vector with nonzero vectors in $\mathbb S_{\alpha_i} P_i$. Section 2 places the resulting nonzero vector $u$ in $E$. In any nonzero block out of $E$, the two removal maps contract two negative slots against $T$. The intermediate tensor is zero even with the third leg of $T$ left free, by the definition of $R_{ij}$ and the common kernel. All remaining projections and the third Pieri map therefore give zero. Multiplicities of a target merely supply further scalar multiples of the same intertwiner. Thus $F(T)u=0$.

Since this holds for every $T$, it contradicts the assumed invertible value and proves the theorem.
