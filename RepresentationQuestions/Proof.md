# Finite rank tests for module hyperfiniteness and almost isomorphism

We address the conjectures in [Gábor Elek, *Infinite dimensional representations of finite dimensional algebras and amenability*, arXiv version 2](https://arxiv.org/pdf/1512.03959v2). Numbering and definitions here refer to that version. In particular the field $k=\mathbb F_q$ is finite. We separate two uses of amenability in the questions.

* **Conjecture 1 holds.** For a finite-dimensional algebra of amenable representation type, nearly equal dimensions and agreement to sufficient accuracy on finitely many normalized ranks imply isomorphic submodules covering nearly all of both modules. Only one module needs to belong to a prescribed hyperfinite family.
* **Conjecture 2 fails** for the algebraic Følner definition in Section 7 of that paper. We give a representation into a countable-dimensional amenable regular rank algebra whose induced rank is a limit of finite modules but of no hyperfinite sequence of modules.
* **The two assertions of Conjecture 3 cannot both hold.** The proposed embedding characterization fails even allowing the incoming embedding to preserve just the algebra structure. We do not decide which individual implication must fail.

The second and third results exploit direct products. They leave intact questions requiring amenability of every nonzero corner. The first result is about large common submodules. It is distinct from the conjecture relating tame representation type to amenable representation type.

## 1. Packing bounded modules

Let $R$ be a unital finite-dimensional $k$-algebra. Use finite-dimensional left modules and write $|M|$ for $k$-dimension. For nonzero $M$ its rank profile $\theta_M$ records the ranks of all rectangular matrices over $R$ acting on powers of $M$, divided by $|M|$. Give these profiles the topology of pointwise convergence.

Fix $D\ge1$ and let $H_1,\ldots,H_s$ represent the nonzero module types of dimension at most $D$. There are finitely many. Put $d_i=|H_i|$. For each tuple $U=(U_i)$ of **linear subspaces** $U_i\subseteq H_i$, define
$$
 E_U(M)=\sum_i\sum_{f\in\operatorname{Hom}_R(H_i,M)} f(U_i),
 \qquad b_U(M)=\dim E_U(M).
$$
These dimensions divided by $|M|$ are differences of two rank coordinates. Indeed use one independent unknown homomorphism per basis vector of each $U_i$. The values of such a map on a basis of $H_i$ satisfy the homogeneous linear equations of compatibility with a basis of $R$. Write all these equations as $Ax=0$. The sum of the evaluations on the designated vectors is another linear row $Cx$, with image on $\ker A$ exactly $E_U(M)$. Hence
$$
 b_U(M)/|M| = \theta_M\binom A C-\theta_M(A).
 \tag{1}
$$
The empty tuple of basis vectors gives zero. Denote this linear functional of the profile by $\beta_U$.

For multiplicities $m_i\ge0$ integral write $P=\bigoplus H_i^{m_i}$. Define
$$
 \Delta(P,M)=\max_U\left(\sum_i m_i\dim U_i-b_U(M)\right),
 \qquad c_D=\left\lceil\log_q\#\{U\}\right\rceil .
$$
The maximum includes zero by taking all $U_i=0$.

**Packing lemma.** The least possible kernel dimension of an $R$-map $P\to M$ is between $\Delta(P,M)$ and $\Delta(P,M)+c_D$.

The lower bound follows by restricting a map to $\bigoplus U_i^{m_i}$. For the upper bound choose the component maps independently and uniformly in the corresponding Hom spaces. For a fixed vector $x\in P$ let $U_i$ be the span of its $m_i$ entries in $H_i$. Its random image is uniform on $E_U(M)$. Indeed the image of the evaluation map on all choices is the sum of the individual evaluation spaces, which by linearity depends only on these spans. Every fiber has the same cardinality. There are at most $q^{\sum_i m_i\dim U_i}$ vectors giving these spans. Thus
$$
 \mathbb E\,\#\ker f\ \le\
 \sum_U q^{\sum_i m_i\dim U_i-b_U(M)}
 \ \le\ q^{\Delta(P,M)+c_D}.
$$
Some map realizes the asserted bound.

If a kernel has dimension $t$, discard at most $t$ summands of $P$ to get an injection. Choose a summand on which some kernel vector has nonzero projection. Removing it drops the kernel dimension by at least one, so iteration works. For several maps from the same $P$ discard the union of the indicated summands. The cost in dimension is at most $D$ times the sum of their kernel dimensions.

## 2. A finite polytope and rank limits

For a limit $\theta$ of finite-module profiles use the compact polytope
$$
 \mathcal P_D(\theta)=
 \left\{z\in\mathbb R_{\ge0}^s\ \middle|\
 \sum_i z_i\dim U_i\le\beta_U(\theta)\quad\text{for all }U\right\}.
$$
Put $h_D(\theta)=\max\sum_i d_i z_i$ over this polytope. The objective is at most one by taking $U_i=H_i$. If the right sides change by at most $\eta$, any feasible point becomes feasible for the other profile by replacing each $z_i$ with $\max(0,z_i-\eta)$. Each constraint loses at least $\eta$ on its left side or has new left side zero, since its positive coefficients are integers. This gives continuity, with objective loss at most $\eta\sum_i d_i$.

Let $p_D(M)$ be the largest fraction of $M$ covered by a submodule splitting into summands of dimension at most $D$. Then
$$
 0\le h_D(\theta_M)-p_D(M)
 \le \frac{\sum_i d_i+D c_D}{|M|}.
 \tag{2}
$$
Indeed the normalized multiplicities of an embedding are feasible by the lower bound in the lemma. Conversely for a feasible $z$, round $|M|z_i$ down to integers. The resulting defect is zero, so the lemma and discarding give (2). The same argument realizes every point of the polytope to bounded additive error in the unnormalized multiplicities.

A family is hyperfinite if for every $\epsilon>0$ some $D$ gives $p_D(M)\ge1-\epsilon$ throughout the family, ignoring the zero module. A rank limit is hyperfinite if some hyperfinite sequence has that limit. Then
$$
 \theta\text{ is hyperfinite}\quad\Longleftrightarrow\quad
 \sup_D h_D(\theta)=1 .
 \tag{3}
$$
Indeed a hyperfinite sequence gives the right side by continuity and the first inequality in (2). Conversely take any approximating sequence of dimensions tending to infinity. Such a sequence always exists by direct repetition. Choose $D$ with $h_D(\theta)$ sufficiently close to one. Equation (2) and continuity give the required submodules on the tail, and increasing $D$ covers the finite prefix. In fact every approximating sequence is hyperfinite, by the same estimate for all sufficiently large dimensions and then increasing the bound to cover the smaller modules.

Thus the hyperfinite ranks in the closure of the finite-module ranks form a $G_\delta$. Also an algebra has amenable representation type, meaning that all its finite modules form a hyperfinite family, if and only if every point of this closure is hyperfinite. For sufficiency cover the compact closure by the open sets $h_D>1-\epsilon/2$ and take a finite subcover. Apply (2) for the finitely many bounds, taking their maximum and covering small dimensions separately. Compactness here follows also directly from boundedness of each rank coordinate and the product topology.

## 3. Large common submodules

Suppose $M,N$ have nonzero dimensions, $m=\min(|M|,|N|)$, and
$$
 \beta_U(\theta_N)\ge \beta_U(\theta_M)-\eta
 \quad\text{for every }U .
$$
Take normalized multiplicities for a submodule achieving $p_D(M)$, reduce each by $\eta$ with truncation at zero, multiply by $m$ and round down. This produces one $P$ with defect zero for both targets. Applying the lemma twice gives isomorphic submodules of dimension at least
$$
 m\left(p_D(M)-\eta\sum_i d_i\right)-\sum_i d_i-2Dc_D .
 \tag{4}
$$

Let $M$ range over a hyperfinite family, with $N$ arbitrary, and fix $0<\epsilon<1$. Choose $D$ so $p_D(M)\ge1-\epsilon/4$ and take $\eta\sum d_i\le\epsilon/4$. Require $m/\max(|M|,|N|)\ge1-\epsilon/4$. For $m$ sufficiently large the last additive loss in (4) is at most $m\epsilon/4$. This proves the desired coverage of at least $1-\epsilon$ in both targets. Only finitely many rank tests were used by (1).

For bounded $m$ the ratio requirement bounds both sizes. Tightening the ratio tolerance forces equality of dimensions. At equal dimensions the full profiles distinguish nonisomorphic modules. Indeed the dimension of $\operatorname{Hom}_R(H,M)$ is read by a kernel test as in (1) for each finite module $H$. Its cardinality follows since the field is finite. By sorting maps by kernel and inducting on $|H|$, one computes the number of injections from $H$ to $M$ by subtracting the numbers of injections from $H/L$ for all nonzero submodules $L\subseteq H$. Taking $H=M$ proves the claim. Only finitely many types occur at the bounded sizes, so extra finite tests of sufficiently small tolerance suffice.

This proves [Elek's Conjecture 1, p. 5](https://arxiv.org/pdf/1512.03959v2#page=5). Indeed in any compatible metric on the compact profile closure the finitely many continuous tests are uniformly continuous. The testability of all stable parameters for algebras of amenable representation type follows by his Theorem 8 in its stated sense. The argument is specific to a finite field. Over an infinite field take the two-arrow quiver with spaces of dimension one and arrows $1,\lambda$. These modules alone form a hyperfinite family. Every finite list of rank tests is constant for all but finitely many $\lambda$ by the polynomial minor conditions. Distinct parameters give nonisomorphic modules, which already prevents the conclusion for $\epsilon<1/2$.

## 4. An expanding limit

For each $n\ge4$ take eight endomorphisms $T_{1,n},\ldots,T_{8,n}$ of $k^n$ such that
$$
 \dim\sum_i T_{i,n}U\ge 2\dim U
 \quad(0\le\dim U\le n/4).
 \tag{5}
$$
To see existence, fix a $t$-space $U$ and a $2t$-space $V$. For independent uniform maps the probability that all send $U$ into $V$ is $q^{-8t(n-2t)}$. There are at most $q^{3tn}$ pairs by counting lists of generators. For $1\le t\le n/4$ the resulting bound is at most $q^{-tn}$, summing to less than one. Compare the use of dimension expanders for nonhyperfiniteness in [Eckert, *Wild Kronecker quivers and amenability*](https://arxiv.org/abs/2011.02040).

In the product of the matrix algebras take a countable unital subalgebra containing the eight sequences and closed under a choice of inner inverses. To construct it repeatedly adjoin, for each current element $x$, an element $y$ with $xyx=x$, available coordinatewise, and take the union. Choose an increasing subsequence along which all normalized matrix ranks over this subalgebra converge, by countability and diagonalization. Divide out the two-sided ideal of elements of limiting normalized rank zero and call the quotient $S_0$. The limits define a faithful Sylvester matrix rank. Indeed changing representatives changes each block rank by at most the sum of ranks of the changed entries, every entry rank is bounded by the block rank, and the rank axioms pass to limits. Inner inverses survive. Thus $S_0$ is a rank algebra in the sense of Elek, a von Neumann regular algebra with faithful normalized matrix rank.

Write $T_i\in S_0$ for the eight elements. They satisfy the stronger algebraic statement
$$
 \dim\sum_i T_i W\ge 2\dim W
 \quad\text{for every finite-dimensional linear }W\subset S_0 .
 \tag{6}
$$
Lift a basis of $W$ to sequences. Each linear relation on the list of products of the $T_i$ with those basis vectors holds on the lifts up to rank $o(n)$. Restrict the lifted matrices on the right to the common kernel of errors for a basis of these relations, of codimension $o(n)$. The restricted basis lifts remain independent for all sufficiently large indices, since each of their finitely many nonzero linear combinations has positive limiting rank. The dimension of the product span after restriction is at most the left side of (6).

For any subspace of maps to $k^n$ of dimension at most $n/4$, left multiplication by the eight $T_{i,n}$ expands its dimension by at least two. To see this, filter by vanishing on successive initial columns in any domain basis. Each successive quotient identifies with the possible next columns after the earlier ones vanish. The corresponding quotient of the product span contains the sum of the images of these possible columns. Apply (5) to each quotient and add. Applying this to the restricted lifts proves (6).

We use the algebraic amenability definition from [Section 7 of Elek](https://arxiv.org/pdf/1512.03959v2#page=19). It asks for nonzero finite-dimensional subspaces $W_j$ with
$$
 \frac{\dim(W_j+aW_j)}{\dim W_j}\longrightarrow 1
 \quad\text{for each element }a.
$$
By adding the eight excess dimensions, (6) rules out such a sequence for $S_0$.

## 5. An amenable target with a nonhyperfinite rank

Let $A$ be the path algebra of the quiver with eight parallel arrows from the first vertex to the second. On $k^n\oplus k^n$ use the module $X_n$ with arrow maps $T_{i,n}$. This induces a representation of $A$ in $M_2(S_0)$ with the two vertex projections and lower-left arrow entries $T_i$.

Let $B$ be the increasing union of the matrix rings $M_{2^j}(k)$ under diagonal doubling, with normalized rank. It is regular and infinite-dimensional. Put
$$
 R=A\times k,\qquad S=M_2(S_0)\times B .
$$
Use normalized matrix rank on the first factor, dividing the rank on expanded blocks by two, and on the product take the average of the two factor ranks. This is a faithful rank. The matrix ring over a regular ring is regular, as follows by splitting a matrix map onto its finitely generated image in a finite free module. Here regularity also follows directly by adjoining inner inverses for matrices of all finite sizes at each countable stage of the construction of $S_0$, which we may and do require.

The algebra $S$ is countable-dimensional and amenable. The successive finite stages in its second factor alone are eventually invariant under any given left multiplier. One may even require an increasing exhausting sequence. Add the span of the first $j$ elements of an enumeration of the first factor at stage $j$. Its dimension and its image dimension are each at most $j$, negligible relative to $4^j$.

Use the unital map $\rho:R\to S$ from the indicated representation and the scalar inclusion into $B$. Its rank on every matrix over $R$ is the subsequential limit of the ranks from
$$
 Y_n=X_n\oplus k^{2n},
$$
where the second factor of $R$ acts on the last summand. Both components have dimension $2n$. For any fixed $D$ and $n\ge4D$, consider a submodule of $Y_n$ splitting into summands of dimension at most $D$. In each such summand the dimension at the second quiver vertex is at least twice the dimension at the first vertex by (5). Adding, we have dimensions $x,y$ at these vertices with $2x\le y\le n$, and at most $2n$ additional dimensions on the scalar component. Thus
$$
 p_D(Y_n)\le\frac{n/2+n+2n}{4n}=\frac78 .
$$
By (2), $h_D(\theta_\rho)\le7/8$ for every $D$. By (3) no hyperfinite sequence can give $\theta_\rho$. This disproves Conjecture 2. In particular the issue persists for limits of finite-module ranks. It does not require a rank outside that closure.

## 6. Why the embedding equivalence fails

Write $M_k$ for the rank completion of $B$, the continuous regular ring of von Neumann. We use regularity and completeness as in [Elek, Section 1](https://arxiv.org/pdf/1512.03959v2#page=6). We first record the comparison of idempotents needed below.

If idempotents $p,q$ of $M_k$ have $\operatorname{rk}p\le\operatorname{rk}q$, there exist $u\in qM_kp$, $v\in pM_kq$ with $vu=p$. Indeed approximate both idempotents by matrices $p',q'$ in a common finite stage. Choose $x$ at that stage with
$$
 \operatorname{rk}(q'xp')=\min(\operatorname{rk}p',\operatorname{rk}q')
$$
by mapping the image of $p'$ as far as possible into a complement of the kernel of $q'$. It follows by subadditivity and the product bounds that $u_1=qxp$ has rank arbitrarily close to $\operatorname{rk}p$. Take an inner inverse $w$ in the opposite corner by cutting down with $p,q$, and put $v_1=wu_1w$. Then $v_1u_1$ and $u_1v_1$ are subidempotents of $p,q$ of rank $\operatorname{rk}u_1$, and $\operatorname{rk}v_1=\operatorname{rk}u_1$. Here rank is additive on orthogonal idempotents, as follows by identifying the direct sum of their images with the image of their sum using the row and column of idempotents.

Repeat inside the complementary idempotents $p-v_1u_1,\ q-u_1v_1$, removing at least half the remaining source rank each time. Different steps have zero cross products in the two inverse equations. Both series of partial inverses converge since their successive ranks have bounded sum. The limits satisfy $vu=p$ by continuity and faithfulness of rank.

Consider now the amenable countable-dimensional rank algebra
$$
 S'=(S_0\otimes_k B)\times B .
$$
The tensor factor is the increasing union of matrix rings over $S_0$ under diagonal doubling. Use the compatible normalized ranks and again the average on the product. Amenability follows exactly as in Section 5.

Suppose the forward implication of Conjecture 3 holds, so in particular $S'$ embeds as a $k$-algebra into $M_k$. The following argument does not require that this embedding preserves rank. Use its images in the notation below. Let $p$ be the unit of the first factor, of positive rank $r$. At level $j$ the first factor has matrix units from $B$ whose diagonal entries sum to $p$, commute with the copy $a\mapsto a\otimes 1$ of $S_0$, and have equal rank $r/2^j$ by the matrix unit identities. For any such diagonal entry $p_j$ the map $a\mapsto p_j(a\otimes 1)p_j$ is injective.

Choose a finite or countable list of numbers $r/2^j$ summing to one by the binary expansion of $1/r$, allowing repetitions for its integer part. For each term of the list take the corresponding $p_j$, reusing it if necessary. By the comparison just proved move its corner into the residual part of the unit of $M_k$ left over after all previous terms. More explicitly, for term $i$ with idempotent $p_{j(i)}$ choose $u_i,v_i$ as above with
$$
 v_i u_i=p_{j(i)},\qquad q_i=u_i v_i\le 1-\sum_{h<i}q_h .
$$
The order on idempotents here means absorption on both sides. There is always sufficient residual rank. The $q_i$ are pairwise orthogonal with sum one in rank metric. Therefore
$$
 a\longmapsto\sum_i u_i\,p_{j(i)}(a\otimes 1)p_{j(i)}\,v_i
$$
is a unital embedding of $S_0$ into $M_k$. The series converges by the summable corner ranks, products between different corners vanish, and each corner alone detects every nonzero $a$.

Its image is a countable-dimensional regular rank subalgebra with the inherited rank, and it is nonamenable by (6). Thus the converse implication fails if the forward implication holds. More precisely, either the displayed $S'$ does not embed or $M_k$ contains the indicated nonamenable rank subalgebra. This disproves the two-sided assertion without identifying the failing direction.
