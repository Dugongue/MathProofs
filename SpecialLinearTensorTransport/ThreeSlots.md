# A single relation of degree $q+2$ at high analytic rank

Fix $k=\mathbb F_q$ with $q>2$. Put $m=q-1$. For $q=2$ general and special linear comparisons already coincide. We sharpen the degree bound in [A single homogeneous relation](SingleRelation.md) by using the [finite-symmetry cube construction](../FiniteSymmetryTensorTransport/Finite.md).

**Theorem.** For any character $\chi$ of the three original determinants with values in $k^\times$, a deterministic polynomial-time construction gives two bilinear maps
$$
 U\times S^{q+1}U \longrightarrow S^{q+2}U/kF,\qquad
 (u,v)\longmapsto uv\bmod kF
$$
with the following properties.

* The attainable first determinants between the maps are exactly the $\chi$-values on the original comparisons. Whenever one is attainable as a first determinant, it is attainable simultaneously in all three modes.
* The formula for $F$ uses only monomials $x_i^q x_j x_l$ with all three indices distinct. There is no geometric linear factor. Every nonzero geometric contraction in the first mode is injective. The analytic rank is at least $\dim U-\log_q 2$.
* Only scalar infinitesimal symmetries occur, including over the algebraic closure. Every pair adjoint algebra is scalar. The three-tensors are concise and belong to the geometric special-linear nullcone.

Hence a polynomial-time Turing reduction of special-linear TI to TI on this family would give one on unrestricted inputs over the same fixed field. The argument does not give the unrestricted reduction. It concerns rational determinant sets and makes no assertion identifying every geometric component with one of the original symmetries.

## 1. A weighted cube

Write $T\in X\otimes Y\otimes Z$ for the natural-action version of a finite-symmetry cube of side $N$. Use the duals of the label and column spaces as $X,Y$ respectively, and the row space as $Z$. In the cube construction prescribe the determinant rows $\chi^{-1},1,1$ in bilinear coordinates. Then the exact comparisons in natural coordinates have determinant triples $(\chi,1,1)$ with precisely the original range of $\chi$. Take positive input dimensions, since a zero dimension is immediate. The cube has $m\mid N$, $N\ge 2$, is concise and has only scalar infinitesimal symmetries. In particular, moving any linear operator between any two slots forces both operators scalar, by taking an infinitesimal variation with opposite signs in those slots.

We use two additional properties of the cubes. They hold with a small modification detailed below.

1. Over the algebraic closure the maximum matrix rank on contracting $X$ exceeds the maximum on contracting $Y$.
2. There are integer weights on each of $X,Y,Z$ summing to zero separately, such that every nonzero coefficient of $T$ has strictly positive weight sum even when **any one** of the three weights is multiplied by $q$.

For clarity we specify the modification using the vertices and arrows in Sections 2–6 of the cube construction. Put $L=2q+1$. Reserve one further tall source with column and row dimensions $(t,(L+1)t)$, and one further wide target with dimensions $((L+1)t,t)$. Give each a fresh set of $L+1$ coordinate tags. The tall diagonal stacks the tag multiples of $I_t$ vertically. The wide diagonal concatenates them horizontally. For the arrow between these two vertices use three constant matrices $I_t,J_t,J_t^{\mathsf T}$, where $J_t$ is a single nilpotent shift. Use also a single nonzero constant column on the arrow from $s_0$ to this wide target. Choose the three forms jointly independent modulo the endpoint tags, and the column form independent modulo its endpoints, just as for the other constant arrows.

Count these tags when choosing the scalar dimension $r$ and its spare coordinates, taking $r\ge 2(L+1)+4$. For the dummy lines order all rectangular first tags, all square tags, all rectangular second tags, and then the successive further tags alternating between the two added rectangles. Thus consecutive tags never belong to the same rectangle. This keeps all dummy lines disjoint from real tag spaces even in characteristic two. Count the real vertex dimensions **excluding** the two new vertices when choosing the parity, the dummy sizes $D_j\in[D,2D]$, and the adjustment modulo $m$. Increase the lower bound on $D$ to include $20(L+2)r$. Let $M$ be the common square total including all dummies and excluding the added pair, with $m\mid M$. Take $t=M$. Then $N=(L+3)M$ is divisible by $m$. There is ample room for the padding injections since $M\le 6rD$ and $(L+3)M\le D^2$. The real dimensions before the pair, $r$, and the sum of the dimensions of all variable spaces are each less than $D$ by the original size choice.

These changes preserve the cube comparison proof. A new diagonal loses rank only in codimension $L+1$, so the dummy hyperplane defects remain unique. The coefficient images span the row space of each diagonal, and the common column kernel is zero. Distinct tag spaces still have zero intersection. The same block equations therefore kill the same off-diagonal blocks as before. Comparing coefficients on a new diagonal repeats the shorter action $L+1$ times on the longer side. The three constant matrices force the two shorter actions to agree and commute with the shift and its transpose. These generate all matrix units since they generate a corner projection and move its row and column. Hence the shorter actions are scalar, fixed to the common scalar by the attached column. This works over dual numbers as well. After scalar normalization the new blocks contribute determinant one, and the enlarged padding is fixed by the same two injection tests. This verifies that no new comparison or infinitesimal freedom was introduced.

For the first extra property, a generic label has rank at least $2M$ from the two added diagonals alone. For a fixed column vector the image as the label varies is spanned by contributions from $r$ scalar variables, the old variable spaces, and the two padding arrows. Each padding arrow lands in a dummy target of dimension at most $2D+1$. This gives rank less than $6D+3$, whereas $2M\ge 4rD$.

For the second property let $a,b$ be the total source column and source row dimensions, and put $e=b-a$. Then $a\le2M$, $N-b\le2M$, and $e\ge LM$. Use weight zero on $X$, weights $N-a,-a$ on the source and target parts of $Y$, and weights $b-N,b$ on the source and target parts of $Z$. The sums on each space vanish. For diagonal coefficients the ordinary weight sum is $e$ and for arrow coefficients it is $N+e$. Repeating one weight $q$ times decreases the sum by at most $2(q-1)M<e$. This proves the two properties.

## 2. A polarized tensor and a distinguished summand

Set $U=X\oplus Y\oplus Z$ and choose $c\in k^\times$ different from one. Write $T=\sum_{ijl} t_{ijl} x_i\otimes y_j\otimes z_l$ on the chosen bases. Form
$$
 F_T=\sum_{ijl}t_{ijl}
 \left(x_i^q y_j z_l+x_i y_j^q z_l+c x_i y_j z_l^q\right).
$$
The map $U\otimes S^2 U\to S^{q+2}U$ sending each $u_i\otimes v$ to $u_i^q v$ for basis vectors $u_i$ is injective by base-$q$ digits, using $q>2$. Substitution by a matrix $f$ acts on this presentation by $f^{[q]}\otimes S^2 f$, where brackets mean entrywise powers. The rule holds for rectangular maps too. Polarize the quadratic factor by $uv\mapsto u\otimes v+v\otimes u$. This step need not be injective in characteristic two. Only its forward implication is used.

Let $S$ be the sum of all six permutations of $T$ in $U^{\otimes 3}$. They have disjoint block supports. Polarizing the presentation of $F_T$ gives
$$
 D=(A\otimes I\otimes I)S,\qquad A=\operatorname{diag}(I_X,I_Y,cI_Z).
$$

**No geometric linear factor.** If $F_T$ is divisible by a nonzero $\ell\in U$ over the algebraic closure, projection $\pi$ modulo $\ell$ gives $(\pi^{[q]}\otimes\pi\otimes\pi)D=0$. Say the $X$ component of $\ell$ is nonzero, with other choices identical. The map $\pi$ is injective on $Y\oplus Z$. Contracting the first slot against functionals supported on $X$ in $(1\otimes\pi\otimes\pi)D$ thus gives a space of dimension $N$ by concision of $T$. Projection at the first slot has a one-dimensional kernel, so cannot kill this tensor. This contradiction proves the claim.

**Scalar pair adjoints of $S$.** Suppose $(B\otimes I\otimes I)S=(I\otimes C\otimes I)S$. A component with first and third block equal and second different can occur only on the left. It receives exactly one contribution from an off-diagonal block of $B$ acting on one permutation of $T$. Concision forces that block to vanish. Varying these indices kills every off-diagonal block. Exchanging the first two slots gives the same conclusion for $C$. On distinct triples the pair-adjoint property of $T$ forces the two relevant diagonal blocks scalar and equal. Each first block is compared to both other second blocks. Hence $B=C$ is scalar.

**Recovering $Z$.** If $S^{q+2}f$ takes $F_T$ to $\lambda F_{T'}$, polarization gives
$$
 (A^{-1}f^{[q]}A\otimes f\otimes f)S=\lambda S'.
$$
Swapping the first two slots and cancelling $f$ in every slot shows that $f^{-1}A^{-1}f^{[q]}A$ moves between the first two slots of $S$. It is scalar by the preceding argument. For $f$ over $k$ we get $f^{-1}Af$ proportional to $A$. The eigenvalue of multiplicity $2N$ must stay one, so $f$ preserves both $W=X\oplus Y$ and $Z$, and $f^{\otimes3}S=\lambda S'$.

For a self comparison over dual numbers with $f=I+\epsilon B$ and $\epsilon^2=0$, we have $f^{[q]}=I$. The same argument forces $B$ scalar. This reasoning works over any extension field by scalar extension of the linear pair-adjoint equations.

## 3. Recovering the determinant without prescribing $X,Y$

For a rational comparison as above put $h=f|_W$ and $r=\lambda^{-1}f|_Z$. Project to $W\otimes W\otimes Z$. Write $T_X=T$ and $T_Y=T^{\rm op}$, where the superscript exchanges the first two slots. Then
$$
 (h\otimes h\otimes r)(T_X+T_Y)=T'_X+T'_Y.
$$
For $i\in\{X,Y\}$ let $\bar i$ denote the other summand. Each $T_i$ belongs to $i\otimes\bar i\otimes Z$. Moving the second $h$ to the right and taking the component indexed by $(a,\bar i)$ gives
$$
 (h_{ai}\otimes I\otimes r)T_i
 =
 (I\otimes (h^{-1})_{\bar i\bar a}\otimes I)T'_a .
$$
The inverse comparison gives a corresponding equation in the opposite direction. Composing them yields
$$
 ((h^{-1})_{ia} h_{ai}\otimes I\otimes I)T_i
 =
 (I\otimes (h^{-1})_{\bar i\bar a}h_{\bar a\bar i}\otimes I)T_i .
$$
Both products are the same scalar times identity. If $a\ne i$ and the scalar is nonzero, the factors are invertible since all blocks have size $N$. The first equation would then compare $T_i$ to the opposite orientation in the target. This contradicts the strict order of the two maximum contraction ranks proved in Section 1.

It follows from $h^{-1}h=I$ that $(h^{-1})_{ii}=h_{ii}^{-1}$ for both indices. The diagonal equation therefore gives the genuine comparison
$$
 (h_{XX}\otimes h_{YY}\otimes r)T=T'.
$$
Also $\det h=\det h_{XX}\det h_{YY}$. Indeed, the inverse of the Schur complement of $h_{XX}$ is the $YY$ block of $h^{-1}$, which is $h_{YY}^{-1}$. Since $m\mid N$, we obtain $\det f=\det h_{XX}\det h_{YY}\det r$. This is exactly one of the desired $\chi$-values.

Conversely an exact rational cube comparison gives a block diagonal $f$ sending $F_T$ to $F_{T'}$ with multiplier one by the displayed polynomial formula. This implication is direct even in characteristic two.

## 4. The resulting multiplication tensors

Take $d=q+2$. By the [reconstruction lemma](Subsystem.md), a comparison of the displayed bilinear maps is precisely
$$
 (f,\ u S^{d-1} f,\ u\,\overline{S^d f}),\qquad u\ne0,
$$
where $f$ matches the two relation lines. Indeed multiplication on $U\otimes kF_T$ into $S^{d+1} U$ is injective since the polynomial algebra is a domain. The assertion also holds for dual numbers. Thus the scalar infinitesimal result of Section 2 gives scalar variations in all modes. The usual two scalar symmetries of a bilinear map account for both degrees of freedom. Moving a pair adjoint between two slots would give a corresponding infinitesimal symmetry, proving the stated pair-adjoint condition.

If some original comparison has $\chi=1$, use the exact block diagonal lift of Section 3 and take $u=1$. Then $f$ has determinant one, as do all its symmetric powers since elementary additions act unipotently. For each relation choose a full basis of the symmetric power beginning with that relation and having determinant one in the standard ordered monomial coordinates. This is achieved by rescaling the last completion vector. Give the quotient the remaining basis vectors modulo the line. The quotient then retains determinant one by the unit multiplier on the relation. The converse follows from the first determinant alone.

The absence of geometric linear factors implies injectivity for every nonzero first argument. Products span the output, proving concision as well. With $n=\dim U$ and $b=\dim S^{d-1} U\ge n$, the probability of a zero product modulo the relation is
$$
 q^{-n}+(1-q^{-n})q^{-b}\le 2q^{-n}.
$$
Taking the negative base-$q$ logarithm gives the analytic rank bound.

For instability, combine the weights of Section 1 on $U$. Their sum is zero, and every term of $F_T$ has positive weight. Use the induced monomial weights on $S^{d-1}U$ and $S^d U$. Both sums are zero by symmetry. Eliminate a monomial of minimum occurring weight $w>0$ in $F_T$ and on the other output monomials add $w/\dim(S^d U/kF_T)$ to every weight. All three sums are now zero. Each product has output weight strictly exceeding the sum of its input weights, since even after eliminating the pivot no weight decreases. Clear denominators. The resulting special-linear one-parameter subgroup drives the tensor to zero.

The dense size is polynomial for fixed $q$. Finally test all $m^3$ characters as in [the coset argument](SingleRelation.md). A nonempty determinant coset misses identity precisely when some character trivial on its direction subgroup misses one on the whole coset. This follows from cyclic factor separation in the quotient of $(k^\times)^3$. The empty case fails every test. This proves the Turing implication.
