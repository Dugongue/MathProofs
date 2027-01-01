# Sharp vanishing order does not determine local equations of three-slice secants

The closing discussion of [*Equal Border Ranks, Different Schemes*](https://hexagonmath.org/abs/2612.07014v1) asks whether the sharp order $2h+1$ gives generators of the ordinary ideal near a general point of $B_a$. The answer in general is **no**. For every gap $h\ge1$ there are ordinary secants where the first nonzero degree misses both initial equations and nonzero classes of minimal local generators.

We combine the projected simple tensors from the order argument in that paper with the invertible-slice commutator chart of [*Three Slices Suffice for Scheme Universality in Tensor Border Rank*](https://hexagonmath.org/abs/2612.07007v1). The additional condition comes from the lower blocks of a commuting extension. All arguments are over $\mathbb C$.

## Statement

Write $B_j$ for the reduced affine cone of tensors of border rank at most $j$ in $\mathbb C^3\otimes\mathbb C^n\otimes\mathbb C^n$. Take $a=n$, $q=n+h$ and $d=2h+1$. At a general point $T$ of $B_n$, let $\mathfrak m$ be the maximal ideal of the ambient local ring and $I$ the local ideal of $B_q$. Let $\operatorname{in}_{\mathfrak m} I$ be the homogeneous ideal of lowest-degree terms in the associated graded ring.

**Theorem.** For every $h\ge1$ the following hold.

1. If $n\ge5h+1$, the order of $I$ is exactly $d$, but $\operatorname{in}_{\mathfrak m} I$ requires generators of degree strictly greater than $d$. In fact the common zero locus of its degree-$d$ part strictly contains the tangent cone.
2. If $n\ge7h+1$, the natural map
   $$
   I/\mathfrak m I\longrightarrow \mathfrak m^d/\mathfrak m^{d+1}
   $$
   has nonzero kernel. A nonzero class in the kernel has a representative of order between $2h+2$ and $5h+1$. One may choose it to be a weight vector for a one-parameter subgroup fixing $T$.

The second conclusion says that the first nonzero terms lose information even on the vector space of minimal local generators. In particular, one cannot generate the local ideal by lifting a basis of the degree-$d$ equations, one lift per basis element. The qualification matters. If one merely asks that each member of some generating list have order $d$, this is always possible by adding an order-$d$ generator to higher-order ones. That operation leaves the missing classes undetected by the leading terms.

## 1. Normal coordinates and first equations

The general point in question can be taken to be

$$
T=(I_n,B_0,C_0),\qquad
B_0=\operatorname{diag}(\lambda_i),\qquad
C_0=\operatorname{diag}(\mu_i),
$$

where the $\lambda_i$ are distinct and every three of the $a_i=(1,\lambda_i,\mu_i)$ are linearly independent. Indeed in a general sum of $n$ products the two lists of matrix-factor vectors are bases. Change these bases and absorb the nonzero first coordinates into the terms. The displayed conditions are nonempty open conditions on the parameters. The image of this open set under addition contains a dense open subset of the irreducible cone.

Regard an ambient displacement $H$ as a matrix of three-vectors $H_{ij}$. The differential of addition at the given $n$ products has image $L$ consisting of arbitrary diagonal entries and independent entries in $\langle a_i,a_j\rangle$ at $i\ne j$. This follows by varying the first factors for the diagonal and the two matrix factors separately for each off-diagonal position. Coordinates on the quotient by $L$ are

$$
z_{ij}=\det(a_i,a_j,H_{ij})\qquad(i\ne j).
$$

The cone $D$ of projected simple tensors has parametrization

$$
z_{ij}=u_i v_j\,\ell_{ij}(c),\qquad
\ell_{ij}(c)=\det(a_i,a_j,c).
$$

Let $F$ be the first homogeneous term at $T$ of a local equation. It vanishes on the sum of $L$ and $h$ arbitrary simple tensors. Indeed, realize any member of $L$ as the velocity of a curve of sums of $n$ products, and add $t$ times the chosen $h$ products. The leading coefficient gives the assertion. Local denominators are units and cause no change. In particular, restrict $F$ to the complementary space of displacements $(0,0,E)$ with $E$ hollow, meaning zero on the diagonal. The quotient coordinates there are $(\lambda_j-\lambda_i)E_{ij}$. This restriction vanishes on sums of $h$ elements of $D$, since the difference between any lift of a projected sum and its complementary representative lies in $L$.

### No quadrics and a restriction on cubics

The cone $D$ spans its ambient space by using coordinate vectors for $u,v$. There is no nonzero homogeneous quadratic equation on $D$. Group the terms of a prospective relation by their multisets of row and column labels, which are distinguished by the monomials in $u,v$. Each group consists of one matching or two matchings on two rows and two columns. If both matchings are available, the rows and columns are disjoint since diagonal entries are excluded. The two products of linear forms in $c$ are nonproportional by unique factorization, since distinct unordered pairs of labels give distinct lines $\ell_{ij}=0$ in the projective plane.

We need a stronger fact in the next degree.

**Lemma.** In any cubic equation on $D$, every monomial with a repeated row has zero coefficient.

**Proof.** Group again by row and column multisets. For a single row there is only one monomial. For rows $i,i,j$ with $i\ne j$, let $m_l$ be the multiplicity of column $l$. A monomial is specified by the column $k$ assigned to row $j$. If column $i$ occurs, it must go to $j$, so there is at most one possibility. Otherwise let $U$ be the set of available choices for $k$, namely the columns occurring other than $j$. The associated products of linear forms are

$$
\ell_{jk}\prod_l\ell_{il}^{m_l-\mathbf1_{l=k}}\qquad (k\in U),
$$

with the product over occurring columns. Cancel the common factor $\prod_l\ell_{il}^{m_l-\mathbf1_{l\in U}}$. The remaining products are

$$
\ell_{jk}\prod_{l\in U\setminus\{k\}}\ell_{il}.
$$

On the line $\ell_{ik}=0$, all products except the one indexed by $k$ vanish identically. That product is nonzero on a dense open subset of the line by the distinctness of the lines involved. This proves independence, including repeated column labels. $\square$

### Polarization for arbitrary gap

Suppose a homogeneous polynomial $G$ of degree $e$ vanishes on sums of $h$ members of $D$. In its symmetric polarization, any pattern of $h$ or fewer groups of repeated arguments from $D$ vanishes. This follows by taking the corresponding coefficient in $G(\sum t_i z_i)$ with $z_i\in D$. A group of size two can be freed to two arbitrary arguments by the absence of quadratic equations and polarization. A singleton can be freed by spanning. These operations work one group at a time with previously freed arguments fixed arbitrarily.

For $e\le2h$ this proves $G=0$ by using pairs and possibly a singleton. It also proves that no nonzero first homogeneous term $F$ of a local equation can have degree at most $2h$. Indeed, expand $F$ in the coordinates on $L$ using the chosen complement. Each coefficient in the remaining variables vanishes on sums of $h$ members of $D$ by the velocity argument, and has degree at most $2h$.

For $e=2h+1$, take one triple and $h-1$ pairs. After freeing all pairs, the three remaining arguments on the diagonal give a cubic equation on $D$. The lemma implies that the polarization is zero whenever three coordinate arguments include two with the same row, regardless of the other $2h-2$ arguments. Consequently every degree-$d$ equation vanishes on any hollow coordinate subspace supported on at most $2h$ rows. Every degree-$d$ monomial on such a space repeats a row. Applying this to the complementary restriction above gives

$$
(\operatorname{in}_{\mathfrak m}I)_d
\text{ vanishes on all }(0,0,E)
\text{ with }E\text{ hollow and supported on at most }2h\text{ rows}. \tag{1}
$$

## 2. Equations from a commuting extension

For triples with invertible first slice normalize by left multiplication to $(I_n,B,C)$ and put $K=BC-CB$. On $B_{n+h}$ in this chart we claim that

$$
\operatorname{rank} K\le 2h,\qquad
\operatorname{rank}\begin{pmatrix}K\\KB\\KC\end{pmatrix}\le5h. \tag{2}
$$

For a general sum of $n+h$ products we can absorb the nonzero first coordinates into the matrix factors and write

$$
I_n=UV,\qquad B=U\Lambda V,\qquad C=U\Gamma V,
$$

with $U$ of size $n\times(n+h)$, $V$ of size $(n+h)\times n$ and $\Lambda,\Gamma$ diagonal. Complete the columns of $V$ to an invertible matrix $S$ using a basis of $\ker U$. The first $n$ rows of $S^{-1}$ are $U$. Hence $S^{-1}\Lambda S$ and $S^{-1}\Gamma S$ are commuting extensions with blocks

$$
\begin{pmatrix}B&X\\Y&L_1\end{pmatrix},\qquad
\begin{pmatrix}C&Z\\W&L_2\end{pmatrix}.
$$

The upper left and lower left blocks of their commutation law give

$$
K=ZY-XW,\qquad WB-YC=L_1W-L_2Y.
$$

Thus the rows of $K$ lie in the span of the rows of $Y,W$. The rows of the entire stack in (2) lie in the span of the rows of $Y,W,YB,YC,WC$, as $WB$ is redundant. Each of these five matrices has $h$ rows. Both rank bounds are closed on the invertible chart and hence pass to the border-rank cone by density. No extension is presumed to exist for a limiting tensor.

The first bound already proves sharpness of the order. At $T$, $K=0$. In the direction $(0,0,E)$ we have $K=t[B_0,E]$. Choose $[B_0,E]$ supported on a cycle of length $2h+1$ with nonzero entries. This is possible because every off-diagonal multiplier $\lambda_i-\lambda_j$ is nonzero. The corresponding minor of size $2h+1$ has order exactly $d$, proving the assertion together with the lower bound in Section 1.

## 3. An initial equation missed in the first degree

Assume $n\ge5h+1$. Let $S_0=\{1,\ldots,2h\}$. Assign pairwise disjoint column sets $J_i$ to the rows $i\in S_0$, taking $h+1$ sets of size three and $h-1$ sets of size two, with $i\notin J_i$. Their total size is $5h+1$. To see that the assignment exists, place each of the first $2h$ labels in the next row's set cyclically, then fill the remaining positions with distinct unused labels.

Choose a hollow matrix $K_1$ with row $i$ supported exactly on $J_i$ for $i\in S_0$, and the other rows zero. Set $E_{ij}=(K_1)_{ij}/(\lambda_i-\lambda_j)$ off the diagonal and $E_{ii}=0$. Then $K_1=[B_0,E]$. Along the displacement $(0,0,E)$ the stack in (2) has expansion

$$
t\begin{pmatrix}K_1\\K_1B_0\\K_1C_0\end{pmatrix}
+t^2\begin{pmatrix}0\\0\\K_1E\end{pmatrix}.
$$

For each $i$ the three rows of the linear coefficient corresponding to $i$ span the whole coordinate space on $J_i$. This follows from the independence of the columns $(1,\lambda_j,\mu_j)^{\mathsf T}$ for any at most three distinct indices, and the nonzero diagonal rescaling by the entries of row $i$. The supports are disjoint, so the linear coefficient has rank $5h+1$.

Take a minor of that size nonzero on the linear coefficient. The corresponding minor of the stack is a local equation by (2), of order at least $5h+1$ because all its entries vanish at $T$. Its first term has exactly that degree and is nonzero on the indicated displacement. By (1) the displacement kills every degree-$d$ initial equation. Thus it is outside the tangent cone but inside the common zero locus of the degree-$d$ equations. This proves part 1.

## 4. A lost class of minimal local generators

Now assume $n\ge7h+1$. All the $J_i$ can be taken outside $S_0$. Let $L_0$ be the space of displacements $(0,0,E)$ with entries supported on $S_0\times S_0^c$. The preceding minor restricts nontrivially to $T+L_0$, with order $5h+1$. It can be made a polynomial equation of $B_q$ by clearing powers of the determinant of the first slice. That determinant is one throughout $T+L_0$, and the cleared polynomial vanishes everywhere on $B_q$ by irreducibility and density of the invertible chart.

Among polynomial equations with nonzero restriction to $T+L_0$, let $e$ be the smallest order of such a restriction at $T$. The order bound and (1) imply

$$
2h+2\le e\le5h+1.
$$

Simultaneously conjugate the three slices by the diagonal matrix with entries $s$ on $S_0$ and one elsewhere, for $s\in\mathbb C^\times$. This action fixes $T$, preserves $B_q$ and scales $L_0$ by $s$. Choose a polynomial equation attaining $e$ and take the coefficient of $s^e$ in its evaluation on the conjugated variable triple. Each Laurent coefficient is again an equation, since the full Laurent polynomial vanishes for every $s$ on $B_q$. Denote the chosen coefficient by $f$.

On $T+L_0$ the restriction of $f$ is exactly the nonzero degree-$e$ part of the chosen restriction. Every centered ambient coordinate has weight $-1$, $0$ or $1$ for this action, so an ambient polynomial of weight $e$ has order at least $e$ at $T$. It follows that $f$ has ambient order exactly $e$.

Every local equation restricts to order at least $e$ or zero, since localizing only introduces denominators nonvanishing at $T$. Therefore every member of $\mathfrak m I$ restricts to order at least $e+1$ or zero. We conclude that $f\notin\mathfrak m I$, but $f\in\mathfrak m^{d+1}$. This proves part 2 and gives the stated failure for every gap $h$.
