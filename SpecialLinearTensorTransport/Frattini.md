# Counting comparisons of quadratic spaces, Frattini groups and three-tensors

Let $k=\mathbb F_q$ be fixed. In characteristic two write
$$
 F:X\times V\longrightarrow k,\qquad (x,v)\longmapsto F_x(v)
$$
for a linear family of homogeneous quadratic forms. Its polar tensor is
$$
 T(x,v,w)=F_x(v+w)-F_x(v)-F_x(w).
$$
A comparison satisfies $F'_{f x}(g v)=F_x(v)$ with both maps invertible. Put $n=\dim V$, $m=\dim X$, and $r=\dim\{T(x,-,-):x\in X\}$. The forms may be dependent. Write $s$ for the ordinary slice rank of $T$ with its three modes considered separately.

**Quadratic space theorem.** There is a deterministic algorithm counting the comparisons and returning a witness for each attainable pair of $k$-determinants, with separate counts, in time
$$
 q^{O(\min\{s^2,r^2,n\sqrt r\})}\operatorname{poly}(N),
 \tag{1}
$$
where $N$ is the dense input length. Prescribing the maps of the two quotients by $A\subseteq X,W\subseteq V$ with $T(A,W,W)=0$ gives a polynomial-time problem, with no dimension restriction. With ordinary three-tensor isomorphism (TI) decision queries the bound for the unrestricted comparison becomes $q^{O(s)}\operatorname{poly}(N)$.

**Group consequence.** For a finite $2$-group $G$ of Frattini class at most two take
$$
 n=\log_2|G/\Phi(G)|,\quad m=\log_2|\Phi(G)|,\quad r=\log_2|[G,G]|.
$$
Use $s$ for the slice rank of its commutator tensor. After polynomial-time preprocessing of the group tables, (1) with $q=2$ suffices to count isomorphisms and construct one if possible. There is an additional bound $2^{h^2}\operatorname{poly}(n+m)$ after preprocessing for $h=n(n+1)/2-m$. Thus $s=O(\sqrt{\log|G|})$ gives a polynomial bound in the group order even with unbounded $r$.

**Unrestricted three-tensors.** Over every fixed finite field, write $a\le b\le c$ for the three dimensions after quotienting contraction kernels. For arbitrary dense pairs, all determinant triples, witnesses and counts have a deterministic algorithm taking
$$
 q^{O(\min\{s^2,a^2,\sqrt{abc}\})}\operatorname{poly}(N)
 \tag{2}
$$
with $s$ now the tensor's slice rank. In particular this treats special-linear TI without an oracle. It is exponential in general and does not settle [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5).

These are written arguments. For context, [Grochow, Ivanyos, Qiao and Sun](https://arxiv.org/html/2610.00874v1) obtain $2^{O((n+m)^{3/2})}$ decision bounds for binary quadratic space isometry and the corresponding Frattini groups. Their Theorem 2.7 states a restricted tensor reduction building on Sun and [Ivanyos, Mendoza, Qiao, Sun and Zhang](https://doi.org/10.1137/24M1719839). Here we use a disjoint partition by contraction values and a direct polynomial algorithm for the restricted quadratic comparisons. The balanced $3/2$ exponent is already familiar. We give parameter bounds and exact counts independently of the [Qiao–Zhang group isomorphism manuscript](https://github.com/sigact-stoc/stoc2027/releases/download/papers-2/1723.pdf) and its [applications by Zhang, Wang and Zhuang](https://arxiv.org/abs/2611.18084). We make no claim to a better worst-case table-model group exponent than the polynomial one proposed there.

## 1. Prescribed quotient maps for quadratic families

Identify $X/A$ and $V/W$ with the corresponding target quotients by the prescribed maps. Choose splittings $X=A\oplus U$ and $V=W\oplus L$ on each side and fix bases of the common $U,L$. Assume both polar vanishings and corresponding dimensions, rejecting mismatches. Use the ground field $\mathbb F_2$ for the linear category in this section, including for larger $k$. Take a basis of the binary dual of $k$ to read out all scalar components of a $k$-valued expression. Shears and diagonal maps of the original spaces will still be $k$-linear.

The data of $F$ split as follows, with $u$ and $l$ ranging over basis vectors of $U,L$, and $l,l'$ distinct and in fixed order where both occur.

| Part | Entries |
| --- | --- |
| Leading | $R(a,w)=F_a(w)$, $P_l(a,w)=T(a,w,l)$, $B_u(w,w')=T(u,w,w')$ |
| Middle | $F_a(l)$, $T(a,l,l')$, $T(u,w,l)$, $F_u(w)$ |
| Top | $F_u$ restricted to $L$ |

Here $a\in A$, $w,w'\in W$. This determines the original polynomial by polarization and homogeneity. The first entry $R$ is binary bilinear since the polar form of $F_a$ vanishes on $W$. In the middle row only the last entry is quadratic in the displayed variable $w$. Its polar is already specified.

Form the linear category of the leading data as in [Quadratic, Section 3](Quadratic.md). Use primal spaces $A,W$, their binary duals, paired arrows for every component of every leading bilinear form and its transpose, and independent scalar augmentation. On each primal include multiplication by a generator of $k$ over $\mathbb F_2$, with its transpose on the dual. Thus primal maps commute with the field action. A morphism $d$ has primal maps $a_d,w_d$ and independent dual maps. The adjoint exchanges the two kinds and transposes. For every displayed leading form $H$ and any such morphism, in the appropriate two spaces we have
$$
 H'(d v,v')=H(v,d^*v')
 \tag{3}
$$
using the corresponding primal maps. Unitary isomorphisms of augmentation one give exactly the diagonal comparisons of leading terms.

### 1.1. Accounting for the shears

Use shears $u\mapsto u+p_u$, $l\mapsto l+t_l$ with $p_u\in A,t_l\in W$, extended $k$-linearly. They fix the leading row. In order along the middle row their changes are
$$
\begin{aligned}
 &P_l(a,t_l)+R(a,t_l),\\
 &P_l(a,t_{l'})+P_{l'}(a,t_l),\\
 &B_u(w,t_l)+P_l(p_u,w),\\
 &R(p_u,w).
\end{aligned}
\tag{4}
$$
For example the potential mixed contribution $T(p_u,w,t_l)$ is zero. These changes are linear over $\mathbb F_2$ in the shears.

Let $C$ be a direct sum with one binary dual copy of $A$ or $W$ per entry and scalar component of the middle row, using the variable in that entry. Thus (4) gives a linear map $\Phi$ from the shear space to $C$. Let $E\subseteq C^*$ be the annihilator of $\operatorname{im}\Phi$. A primal morphism acts componentwise on $C^*$ by the indicated copies of $a_d,w_d$. It maps $E$ into $E'$ since evaluating (4) for a target shear on the image of a source vector equals evaluating (4) on that vector for the shear pulled back by $d^*$, by (3). Hence $E$ is an identity-preserving linear representation compatible with composition.

Define a binary quadratic form $Q$ on $E$ by adding the corresponding middle entries evaluated on their separate arguments, taking each indicated scalar component. Use the square of a binary linear functional to represent its value as a homogeneous quadratic. The polar pairing is precisely the sum of the components of $B_u$ on the slots for $F_u(w)$. Equation (3) therefore gives the polar compatibility for **all** morphisms needed in [Quadratic, Section 2.1](Quadratic.md).

For a diagonal unitary isomorphism $d$, the difference of the two middle rows pulled back to the source is binary linear in every slot since the quadratic polars agree. Thus it is a vector of $C$. It can be cancelled by precomposing with a shear exactly when it vanishes on $E$, equivalently when
$$
                    Q'(E(d)v)=Q(v)\quad(v\in E).
$$
Use the triangular block construction of [Quadratic, Section 2.1](Quadratic.md) to impose this equation. Its unitary isomorphisms project to the desired diagonal maps with a constant fiber $2^{j(j+1)/2}$ for $j=\dim_{\mathbb F_2}E$. A mismatch of $j$ excludes comparisons. Solve for shears by (4) for each projected witness, with $2^{\dim_{\mathbb F_2}\ker\Phi}$ choices. This solves the problem modulo top terms by [Even, Sections 1–4](Even.md), including its refinement and both lifting tests.

### 1.2. Exact counts, top terms and extension-field determinants

Divide the unitary group order by the triangular fiber and multiply by the shear fiber to obtain the order of the source group $G_0$ modulo the top row. Take the projections of the lifted residual list and radical generators from [Even, Section 5](Even.md), solve for shears and include a binary basis of the shear kernel. Any elementary abelian two-group image of the diagonal group pulls back to such an image on the triangular unitary group. Thus this procedure detects the full additive image on $G_0$, by first quotienting the image by the shear contribution.

We detail one extension to the residual list when $k$ is larger than the binary field. The determinants on $A,W$ are computed over $k$. They are trivial on every two-group and so factor through the exact residual image $L_0$ of [Even, Section 3](Even.md). Filter each primal module by the binary radical powers. These layers are $k$-spaces since the field action commutes with the algebra. On the layers the whole semisimple algebra acts by $k$-linear maps. Consequently these determinant characters extend to the whole product of the general linear groups of its simple matrix factors. Each such character factors through the determinant over that matrix factor's center, since elementary additions have order two and generate the special linear group by elimination.

For exchanged factors include the diagonal units with their required partners from [Residue, Sections 1–2](Residue.md), now using primes dividing $q-1$. On a Hermitian factor the determinant lies in the norm-one group of its center over the fixed subfield. In an orthonormal basis include one diagonal scaling generating each $\ell$-primary part of this norm-one group for $\ell\mid q-1$. Obtain it by extracting roots of degree $\ell$ up to the valuation of the norm-one group order, using cyclicity. All these elements have odd order, hence belong to $L_0$ even with the second additive constraint in [Orthogonal](Orthogonal.md). Symplectic and quadratic isometries have determinant one in characteristic two. This proves that the augmented list detects the joint $k$-determinant image.

Top forms are fixed pointwise by the triangular maps inducing the prescribed identity on the quotients. Therefore top displacement on $G_0$ is an additive homomorphism. Apply [Constructive, Section 4](Constructive.md) to cancel the displacement of a cross comparison by binary linear algebra. The powers $g^{1-q}$ and $g^q$ isolate additive and determinant images, respectively. The order divided by the two image sizes gives the count at each attainable determinant pair, with basis and quotient determinants restored. This proves the prescribed quotient result. Even when the extension degree varies, the calculation without determinants uses only polynomially many binary coordinates and polynomial time by [Quadratic, Section 1](Quadratic.md).

## 2. Short words and the slice-rank bound

Use [OneRound](OneRound.md) on $T$ in three independent modes. For a vanishing triple $(A,W_1,W_2)$ replace the two variable spaces by $W=W_1\cap W_2$ in Section 1. The union of their covector lists prescribes the map of $V/W$ uniquely if consistent. Test consistency and equal relation spaces by elimination. All individual covector matches then follow from the quotient maps.

Use one successful source word and enumerate target images as in [SingleInstance, Section 2](SingleInstance.md), with Section 1 here as the final solver. Any comparison determines a unique target word. Thus the tasks are disjoint even if some covectors in the two copies coincide. This gives $q^{s^2+O(s)}\operatorname{poly}(N)$, with the zero polar tensor handled directly using $A=X,W=V$. The same argument with [Constructive](Constructive.md) and [Even](Even.md) applies to independent three-tensors.

For the TI-query variant of the quadratic algorithm, a prescribed partial list of covector matches can be tested by ordinary TI. Choose matrix representatives $M_x$ of $F_x$ linear in $x$. Use the bilinear forms
$$
               M_x+D,\qquad (x,D)\in X\oplus\operatorname{Alt}(V)
$$
and a single common change on the two variable inputs. Mark the projection to $X$ and include the requested covectors on $X,V$. A quadratic comparison lifts because $g^t M'_{fx}g-M_x$ is alternating and the alternating space is preserved by congruence. The induced map on the enlarged label is invertible, with alternating block given by inverse congruence. Conversely passage to diagonal evaluations gives exactly the required quadratic comparison. Bundle the maps and marks by [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4). The stabilizer chain of [Constructive, Section 5](Constructive.md) on the short lists now gives counts and witnesses using $q^{O(s)}\operatorname{poly}(N)$ work and ordinary TI queries, counting the original comparisons at the terminal task.

## 3. A disjoint partition for larger ranks

For a trilinear form $T:X\times Y\times Z\to k$ let $a$ be the dimension of the image of $X$ in the matrix space on $Y,Z$. We give a partition by prescribed quotient maps. The quadratic application uses this construction on the polar tensor, allowing the ordinary label kernel to remain in $X$ throughout.

### 3.1. A rectangle of probes

Suppose $a>0$. Take integers $d\ge h\ge1$ with $dh\ge a+2$. There exist $d$ vectors $y_i$ and $h$ vectors $z_j$ such that, putting
$$
         A=\bigcap_{i,j}\ker T(-,y_i,z_j),
$$
every matrix $T(x,-,-)$ for $x\in A$ has rank less than $2d$. Indeed take uniform independent probes. For a fixed matrix of rank $t\ge2d$, first apply the $d$ row probes. Their images are independent uniform random elements of a $t$-dimensional space, allowing linear dependencies. If the $d$-by-$t$ matrix of these rows has rank $d-u$, the probability of vanishing against all column probes is $q^{-(d-u)h}$. For $u\ge1$ the probability that the left kernel has dimension at least $u$ is at most
$$
 {d\brack u}_q q^{-ut}\ \le\ 4q^{-u(t-d+u)}
$$
by a union bound over $u$-spaces and the Gaussian binomial formula. The factor four follows from $\prod_{j\ge1}(1-2^{-j})>1/4$ by taking the first three factors and bounding the remaining product below by $1-\sum_{j\ge4}2^{-j}$. The total probability is bounded by
$$
 q^{-dh}\left(1+4\sum_{u\ge1}q^{-u^2}\right)<4q^{-dh}.
$$
There are fewer than $q^a$ nonzero matrices. Thus some rectangle succeeds. Find one deterministically by enumeration, checking ranks over the image space of size $q^a$.

Fix that source rectangle. Enumerate the target rectangles of the same sizes, recording only the **ordered array of covectors** $T'(-,y'_i,z'_j)$, removing identical arrays. Keep arrays with the same linear relations as the source and the same residual rank bound. The array determines exactly the required quotient match of $X/A$ by inverse transpose. We impose no match of the probe vectors. Every true comparison transports the array to an enumerated array, even when the two variable modes are tied. Each comparison determines just one such array.

### 3.2. Compressing the remaining matrices

For any linear space of matrices of maximum rank $t$, there are subspaces of the two argument spaces of codimension at most $2t$ each on which the space vanishes jointly. Choose a maximum-rank member $M$ and restrict both arguments to its respective kernels. For any member $B$ let $u$ be its rank on those kernels. In bases with $M=\operatorname{diag}(I_t,0)$ in rectangular notation, take the first $t$ rows and columns together with a nonsingular $u$-minor of the remaining block of $B$. The corresponding determinant of $B+z M$ has degree exactly $t$ by its leading coefficient. At each $z\in k$ it vanishes to order at least $u$ because its rank is at most $t$, by expansion in columns about that value. Hence $qu\le t$. Repetition costs at most $t+t/q+\cdots\le2t$ in codimension on each side.

Apply this to the restriction on $A\times Y\times Z$. We obtain $Y_0,Z_0$ of total codimension at most $8d$ with $T(A,Y_0,Z_0)=0$. Enlarge $Y_0,Z_0$ separately to maximality with $A$ fixed. By [Heavy, Section 2](Heavy.md) the annihilators of $Y_0,Z_0$ have bases among the frequent contraction lists for the restricted tensor with bound $8d$. Indeed the values $T(A,-,Z_0)$ span $Y_0^\perp$ by maximality and the frequent values on this rectangle still span, and likewise for $Z_0$. This uses no enlargement of $A$.

Find one such source word by exhaustive search and enumerate all possible target images from the paired lists. Use a common threshold for the two restricted tensors within each array task. A successful source word need only give vanishing, so it can be found by a direct test. The cost per array is $q^{O(d^2)}\operatorname{poly}(N)$. Check vanishing on the target and solve the resulting prescribed quotient problem. In the tied case take the intersection as in Section 2. Disjointness holds first by array and then by images of the fixed source word for that array. Sum counts and retain witnesses separately for each determinant choice.

### 3.3. Bounds

For the quadratic case take $a=r$, $d=h=\lceil\sqrt{r+2}\rceil$. Then $r\le n^2$ and all work including enumeration costs $q^{O(n\sqrt r)}\operatorname{poly}(N)$. Alternatively match the quotient by the full polar kernel in $X$ in at most $q^{r^2}$ ways and take $W=V$. This proves (1), running the bounds in parallel if needed.

For independent modes first pass to concise quotients. A quotient comparison lifts independently on a kernel of dimension $j$ by an arbitrary invertible map there and an arbitrary shear from the quotient into the kernel. This contributes $|\mathrm{GL}_j(k)|q^{j\dim(\text{quotient})}$ choices, distributed equally over determinants for $j>0$. Include these factors and basis adjustments. Handle the zero tensor by the same rule. Otherwise choose the smallest mode for $X$ and order the others as $b\le c$. Concision gives $c\le ab$. Take
$$
 d=\left\lceil\sqrt{(a+2)c/b}\right\rceil,\qquad
 h=\left\lceil\sqrt{(a+2)b/c}\right\rceil .
$$
Then $bd+ch=O(\sqrt{abc})$, $a=O(\sqrt{abc})$ and $d^2=O(ac/b)=O(\sqrt{abc})$ since $ac\le b^3$. Alternatively enumerate the whole smallest map at cost $q^{a^2}$ and use zero as its vanishing subspace. This proves (2).

## 4. Frattini groups

Put $P=\Phi(G)=G^2[G,G]$, central elementary abelian under the hypothesis. With $V=G/P$ define $Q:V\to P$ by squaring lifts. It is well defined, with polarization the commutator by the class-two multiplication identity. Its coordinate functions are homogeneous binary quadratics by expansion in an ordered basis of $V$. Take $X=P^*$ and $F_x(v)=x(Q(v))$. The image of $Q$ spans $P$ since commutators are sums of squares in these coordinates. Thus the family is independent. Its polar rank in the label mode is $r=\dim [G,G]$. These data are computed directly from the group table by subgroup generation and binary basis selection.

For clarity, a comparison gives $g:V\to V'$ and the inverse dual of its label map gives $h:P\to P'$ with $Q'(gv)=hQ(v)$. Conversely every such pair lifts to exactly $2^{mn}$ group isomorphisms. Choose arbitrary representatives of the images of an ordered basis of $V$. Every element has unique normal form as the ordered product of basis lifts with binary exponents times a central element of $P$. Multiply normal forms by swapping adjacent factors using commutators and replacing repeated factors by squares. Both corrections are respected by the chosen images, so the induced bijection of normal forms is a homomorphism. Distinct choices give distinct maps. This gives witnesses and the count multiplier and agrees with the comparison in [Grochow et al., Section 3](https://arxiv.org/html/2610.00874v1#S3).

Finally the annihilator of the quadratic space in the dual of the homogeneous quadratic polynomials has dimension $h=n(n+1)/2-m$. The dual identifies with symmetric tensors inside $V\otimes V$, by dualizing the quotient of $V^*\otimes V^*$ by the alternating relations. Thus it is a family of symmetric bilinear forms on $V^*$. Enumerate its label maps in at most $2^{h^2}$ ways and use [Quadratic, Section 3](Quadratic.md) on the resulting ordered bilinear forms. By double annihilators the resulting changes on $V^*$ correspond exactly to the desired changes on $V$, with the label map of the original independent family uniquely determined. This proves the additional bound.
