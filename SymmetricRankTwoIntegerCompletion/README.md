# Symmetric rank-two integer completion with free diagonal entries

**Theorem A.** Deciding whether a partial symmetric integer matrix has a positive semidefinite integer completion of rank at most two is NP-complete. An arbitrary subset of the diagonal may be specified.

**Theorem B.** Without the positivity requirement, the same NP-completeness statement holds when the graph of specified entries is connected after vertices with no specified nonzero entry are discarded.

**Theorem C.** For every fixed nonsingular symmetric integral binary form $B$, the problem of prescribing values

$$
x_i^{\mathsf T} B x_j=c_{ij},\qquad x_i\in\mathbb Z^2,
$$

on one family of vectors, allowing loops, is NP-complete. No hypothesis on the signature or unimodularity is needed. There is a uniform decision algorithm with $B$ in the input. For definite forms the upper bound is uniformly NP.

The two key steps are a bound on the discriminant needed for positive semidefinite completion and a simultaneous change of vectors respecting symmetry. A large discriminant forces a forest after proportional vectors are identified. For bounded discriminant, a decrease of a quadratic energy controls all entries in a connected nonbipartite component. We use the determinant and residue bounds of Lemma 2 and Proposition 4 in the preceding note *Rank-two completion over every imaginary quadratic order*, only for the integer ring.

## 1. Integral forms and the doubled graph

The input gives a simple undirected graph, with loops allowed, and a signed integer on each edge. Conflicting values for transposed positions are rejected. Remove every vertex without a nonzero prescription, setting its vector or row and column to zero. Include zero edges between retained vertices. Write $n$ for the number retained and $D\ge1$ for an upper bound on all prescribed absolute values. The empty case is immediate.

Every symmetric integer matrix $M$ of rank $r$ has a presentation $X^{\mathsf T}B X$ with integral $X$ and symmetric nonsingular integral $B$ of size $r$. Indeed take the rows of $X$ to be a basis of the intersection of the rational row space with the integer lattice. This saturated sublattice is a direct summand, so $X$ has an integral right inverse $Y$. Now $M Y X=M$, and symmetry gives the formula with $B=Y^{\mathsf T}M Y$. Positivity of $M$ makes $B$ positive definite. Rank one can be embedded in dimension two by appending a zero coordinate to all vectors and an orthogonal coordinate of norm one to $B$.

Fix a representation in dimension two. Use the notation

$$
L=|\det B|,\qquad \sigma=\operatorname{sgn}(\det B),\qquad
J=\begin{pmatrix}0&-1\\1&0\end{pmatrix},\qquad
T=JB,\qquad R=T/\sqrt L .
$$

Write $[x,y]$ for a determinant with columns $x,y$. We have

$$
[x,Ty]=x^{\mathsf T}By,\qquad R^2=-\sigma I,\qquad \det R=\sigma .
$$

The doubled graph has two copies of each vertex carrying $x_i$ and $Rx_i$, respectively. Each edge $ij$ gives edges between $x_i,Rx_j$ and $x_j,Rx_i$, with just one for a loop. Absolute edge determinants are at most $D/\sqrt L$. Nonzero determinants within one side have absolute value at least one, and across sides at least $1/\sqrt L$. For a chosen doubled vector $b$ take any real $a$ with $[a,b]=1$. Define the finite slope by

$$
v=[v,b]\,(a+s_v b)\qquad ([v,b]\ne0).
$$

For an edge with both slopes finite,

$$
|s_v-s_w|=\frac{|[v,w]|}{|[v,b][w,b]|}\le D,
\tag{1}
$$

because one of $v,w$ is on the same side as $b$. The same estimates hold on replacing the integer vectors by their primitive representatives since all prescribed values are then divided by signed nonzero integers.

## 2. Large discriminant forces a forest

Suppose $L>2nD^3$. Write each $x_i=h_i u$ with $u$ the chosen primitive integer representative of its undirected rational line. Every $|h_i|\le D$ by an incident nonzero edge. For every active primitive direction $u$, put $g(u)=\gcd((Bu)_1,(Bu)_2)>0$. Again $g(u)\le D$. The primitive direction orthogonal to $u$ for $B$ is represented by $Tu/g(u)$, and

$$
g(Tu/g(u))=L/g(u)
$$

because $BJB=(\det B)J$ and $Ju$ is primitive. This exceeds $D$, so no two active directions are orthogonal, including a direction paired with itself. There are no zero edges. Distinct directions of one side of the doubled graph remain distinct from all directions of the other side.

Collapse equal primitive directions in the original graph, retaining loops and merging repeated edges. For every resulting pair $u,v$, its label $b_{uv}=u^{\mathsf T}Bv$ is the original label divided by $h_i h_j$, independent of the chosen occurrence. Its absolute value is between one and $D$. Double this quotient graph as in Section 1. Its vertices correspond to pairwise distinct projective directions.

The doubled quotient has no cycle. Otherwise choose a first-side vertex $u$ on a simple cycle. Its two neighbors $v,w$ are on the other side. Viewed from $b=u$ their slope difference is at least $L/D^2$ because $|[v,w]|\ge1$ and $|[u,v]|,|[u,w]|\le D/\sqrt L$. The rest of the cycle is a path avoiding $u$, along which all slopes are finite, of length at most $2n$. This contradicts (1).

Consequently the ordinary edges of the original quotient form a forest with at most one loop per component. Indeed a cycle of ordinary edges lifts to a cycle in the double after one or two turns. Two distinct loops in one tree yield a cycle by following the path between them on both sheets. When $B$ is positive definite there is at most one looped direction in the entire quotient. For distinct looped directions $u,v$ the Gram determinant would give

$$
L\le L[u,v]^2=b_{uu}b_{vv}-(u^{\mathsf T}Bv)^2\le D^2,
$$

a contradiction.

**Replacing the form.** Assume there is at most one looped direction. This holds for positive definite $B$ and also whenever the original active graph is connected. Let $\beta$ be the absolute value of its label, taking $\beta=1$ if there is none. Choose a sign $\eta$ to match the label, taking $+1$ when absent. Let $P$ be the product of the absolute values of all ordinary edge labels, with empty product one. Set

$$
B'=\eta\begin{pmatrix}\beta&1\\1&2P\end{pmatrix}.
$$

This has determinant $2\beta P-1>0$, coprime to every ordinary edge label. Its entries have polynomial bit length. It is positive definite when the original form is positive definite.

Root each tree at its loop if present and otherwise at any vertex. Represent every root by $e_1$. Its image under $B'$ is primitive. Given a parent vector $z$ with $B'z$ primitive, extend the row $(B'z)^{\mathsf T}$ to a unimodular matrix. Applying the inverse to $(b_{uv},1)^{\mathsf T}$ yields a primitive child $w$ with $z^{\mathsf T}B'w=b_{uv}$. Any prime dividing both coordinates of $B'w$ would divide $b_{uv}$ and also $\det B'$ by the adjugate identity and primitivity of $w$. Hence $B'w$ is primitive and recursion continues. Finally restore the multiples $h_i$. Only the existence of this representation is needed here.

We have shown that in Theorems A and B any positive instance has a realization with $\log(2L)$ polynomial in input length. For Theorem B the replacement may be negative definite, which is allowed.

## 3. Paired shears at bounded discriminant

The following argument applies to every nonsingular symmetric $B$. It bounds **pairings** uniformly in $\log L$, even when actual coordinates may be large.

Set $G=I+R^{\mathsf T}R$. This is positive definite and $R$ is a $G$-isometry since $R^2=-\sigma I$. Choose a solution minimizing $\sum_i\|x_i\|_G^2$. A minimum exists by discreteness and positive definiteness. At each doubled vector $b$ choose $a$ in the slope definition to be $G$-orthogonal to $b$, with $[a,b]=1$.

**Claim.** Every finite slope at every such $b$ satisfies

$$
|s_v|\le H=3L+2nD.
$$

Suppose some slope exceeds $H$. Order all slopes greater than $3L$, prepending $3L$. There are at most $2n$ of these slopes, so some gap exceeds $D$. Let $U$ consist of all doubled **indices** with finite slopes on the upper side of that gap. By (1) any edge leaving $U$ has its other endpoint parallel to $b$.

For every $v$ in $U$, its opposite copy, projectively $Rv$, lies outside $U$ and is not parallel to $b$. Here are the details. If $b$ is not parallel to $Rb$, then $|[b,Rb]|\ge 1/\sqrt L$ by integrality, whether $b$ is in the first or second copy. In the metric $G$ use the distance between real lines given by the sine of their acute angle. It satisfies the triangle inequality, for example as the operator norm of the difference of their orthogonal projections. In this metric

$$
\operatorname{dist}(b,Rb)\ge
\frac{\sqrt{\det G}}{\sqrt L\,\|b\|_G^2},
\qquad
\operatorname{dist}(b,v)
=\frac{\sqrt{\det G}\,|[v,b]|}{\|b\|_G\|v\|_G}
\le\frac{\sqrt{\det G}}{|s_v|\|b\|_G^2}.
$$

If $Rv$ lay in $U$ or were parallel to $b$, the triangle inequality via $Rv$ and the isometry of $R$ would give an upper bound $2\sqrt{\det G}/(3L\|b\|_G^2)$ on the first distance, impossible. If $b$ is parallel to $Rb$, then $R$ is a reflection with $b$ an eigenline. The $G$-orthogonal choice of $a$ gives $s_{Rv}=-s_v$, which proves the assertion in this case too.

Apply the shear

$$
S v=v-L[v,b]b
$$

on $U$, and the conjugate $RSR^{-1}$ on the opposite copies of $U$. Leave all other vectors alone. This respects the relation of the two copies since $R^2$ is scalar. Both shears are integral on the first copy. Indeed $b$ is integral or an integral vector divided by $\sqrt L$, and the same holds for $Rb$. The conjugate has formula $v\mapsto v-\sigma L[v,Rb]Rb$.

Each shear has determinant one. Edges entirely within either moved set keep their determinants, and an edge leaving $U$ ends at an untouched vector parallel to $b$, whose determinant with the moved vector is unchanged. The same holds in the opposite set by conjugation. Thus the new integer vectors still solve the original equations. But the slopes in $U$ have decreased by $L$, reducing their absolute values and hence their $G$-lengths by orthogonality. Their opposite copies have the same improvement. This contradicts minimality. The lower tail works with $-s_v$ and the inverse shear. The claim follows.

For doubled vectors $x,b,z$, if neither $x$ nor $z$ is parallel to $b$, the claim gives

$$
|[x,z]|\le 2H |[x,b]|\,|[b,z]|.
$$

If $x=t b$ then $|t|\le D$ by choosing a nonzero prescribed edge from $x$, since all nonzero doubled determinants are at least $1/\sqrt L$ and all edge determinants are at most $D/\sqrt L$. The path induction in Lemma 2 of the companion proof now bounds every determinant within a connected component of the double by $(2HD^2)^{2n+1}$. Explicitly, taking a step $b,z$ on a path from $x$ multiplies the previous bound by at most $2HD$ unless $x$ is parallel to $b$, in which case $D^2$ suffices.

The double of a connected nonbipartite component is connected, because an odd closed walk switches the sheets. Thus all $x_i^{\mathsf T}Bx_j=\sqrt L[x_i,Rx_j]$ within this component have bit length $O(n\log(2nDL))$.

## 4. Bounding witnesses

**Bipartite components.** Orient all edges from the left side to the right. On the left use the vectors $x_i$ and on the right $Tx_j$. The equations are ordinary determinant prescriptions. Apply Proposition 4 of the companion proof with modulus $L$. The new right vectors still lie in $T\mathbb Z^2$ because $L\mathbb Z^2\subseteq T\mathbb Z^2$. Applying $T^{-1}$ recovers a realization with coordinate bit length polynomial in $n,\log(2D)$ and the bit length of $B$. This also works for forms supplied as input.

**Theorem A.** The form of bounded discriminant obtained in Section 2 can be taken with polynomial-bit entries. In a positive definite binary lattice, choose a shortest nonzero vector, necessarily primitive, and extend it to a basis. Add a multiple of the first vector to the second so the matrix $\left(\begin{smallmatrix}a&b\\ b&c\end{smallmatrix}\right)$ has $|b|\le a/2$ and $a\le c$. Then $L=ac-b^2\ge3a^2/4$ and $c=(L+b^2)/a$, giving the assertion. The unimodular change does not affect existence of a realization.

For each nonbipartite component Section 3 bounds all diagonal values. The least eigenvalue of $B$ is at least $L/\operatorname{tr}(B)$, so its vectors have polynomial-bit coordinates. Use the bipartite argument for the other components. All components use the same form, so the full completed matrix has polynomial-bit entries. Equivalently a certificate consists of the form and the integer vectors, and positivity of the binary form is easy to check.

**Theorem B.** For a connected nonbipartite graph the bound of Section 3 on all pairings, together with Section 2, gives a polynomial-bit certificate in the form of the completed matrix itself. Check the entries, symmetry and all minors of order three. For a bipartite graph apply Proposition 4 of the companion proof to the off-diagonal block, using the integer factorization of a rectangular matrix of rank at most two. If this block is $UV^{\mathsf T}$, stack $U,V$ vertically and take its Gram matrix. This gives a positive semidefinite integer completion with polynomial-bit entries.

**Theorem C.** For definite $B$, use the eigenvalue argument above after changing sign if necessary. It remains to bound witnesses in nonbipartite components for a fixed indefinite form. Write $L=-\det B>0$, so $T^2=LI$ and $T^{\mathsf T}B+BT=0$.

If $L$ is a square the two eigenlines of $T$ have an integral basis over the rationals, in the sense that we can choose two linearly independent integral eigenvectors $u,v$. Both lines are isotropic for $B$, and $a=u^{\mathsf T}Bv\ne0$. Write each $x_i=p_i u+q_i v$, where denominators divide $|[u,v]|$. The products $p_i q_j$ are bounded by a constant depending only on $B,u,v$ times the maximum of the absolute Gram entries and absolute determinants. Indeed the sum with $q_i p_j$ equals $x_i^{\mathsf T}Bx_j/a$, and the difference is $[x_i,x_j]/[u,v]$. These are bounded by Section 3. Both coordinate families contain a nonzero element since there is a nonzero prescribed edge. Their denominators give a fixed lower bound on each nonzero coordinate, hence the desired upper bounds on every coordinate.

If $L$ is nonsquare choose real eigenvectors $u,v$ in the same way for the eigenvalues $\sqrt L,-\sqrt L$. The product bounds still hold. Take positive integers $r,s$ solving $r^2-Ls^2=1$ by Pell's theorem. The integral matrix $rI+sT$ has determinant one, preserves $B$, and acts in these coordinates by multiplication by $\lambda=r+s\sqrt L$ and $\lambda^{-1}$. Thus a common integral power on the component can arrange

$$
1\le \max_i |p_i|<\lambda .
$$

The product bounds then bound every $q_j$, giving polynomial bit length for fixed $B$. All constants are effective for variable $B$ by finding a Pell solution and computing with quadratic algebraic numbers. In particular, if $F=\sqrt L(2HD^2)^{2n+1}$ then one may take $F(1/|a|+1/|[u,v]|)$ as the product bound. This gives a uniform finite search, without asserting a polynomial bound in the varying indefinite form. All components can be handled independently because $B$ is fixed throughout the realization.

## 5. Hardness

For any fixed nonsingular integral binary form $B$, choose a prime $p$ not dividing $\det B$. Lift the $p+1$ projective directions over $\mathbb F_p$ to $u_i=(i,1)^{\mathsf T}$ for $0\le i<p$ and $u_\infty=(1,0)^{\mathsf T}$. Let $d$ be the product of $\det B$ and the determinants of all unordered pairs of distinct lifts, with any consistent choice of order. Thus $p\nmid d$.

Reduce proper $(p+1)$-coloring of connected graphs. This is NP-complete since the number of colors is at least three and disconnected components can be joined by a tree of edges, permuting colors independently to satisfy those edges. Use one right vector $y_i$ per vertex. Give it a private left vector $z_i$ with $z_i^{\mathsf T}B y_i=d$. For an oriented edge $i\to j$ introduce one left vector $t$ with

$$
t^{\mathsf T}B y_i=0,\qquad t^{\mathsf T}B y_j=d.
$$

Modulo $p$, all the right vectors are nonzero and adjacent ones have distinct directions. Conversely choose the lifts of a coloring as the $y_i$. The two equations for $t$ have a coefficient determinant dividing $d$, so Cramer's rule gives integral $t$. For a private vector use the same construction with any distinct auxiliary direction for the zero equation. This gives hardness in Theorem C on connected bipartite graphs.

Use $B=I$ and $p=2$ for Theorems A and B. Any constructed realization gives a positive semidefinite rank-at-most-two completion by taking the ordinary Gram matrix. Conversely the left-right block of any integer completion of rank at most two factors over the integers through dimension two by a basis of its column module, recovering a realization of the bipartite instance. This proves the claimed hardness even when the entire diagonal is blank and all prescribed values are zero or one, choosing the sign of $d$ positive. $\square$

## Remaining case

For general symmetric completion without positivity, disconnected components need a common binary form. In the large-discriminant argument distinct components can contribute different loop labels. The proof does not settle arbitrary disconnected instances in this case.

*Verification status.* Written mathematical proof, without formal verification.
