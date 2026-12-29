# Reducing wreath products to homogeneous extensions

For $G\le S_N$ and a unitary irreducible representation $\rho$ of $G$ define
$$
 d_{G,\rho}(A)=\frac{1}{\dim\rho}
   \sum_{g\in G}\operatorname{tr}(\rho(g^{-1}))\prod_i a_{i,g(i)}.
$$
The inverse convention just permutes all character tests by duality. Say that $G$ satisfies dominance if $d_{G,\rho}(A)\le\operatorname{per}A$ for every positive semidefinite Hermitian $A$ and every irreducible $\rho$. These functions are nonnegative by the isotypic projection formula.

Let $K\le S_b$ and $Q\le S_a$, and let $K\wr Q$ act on $a$ blocks of size $b$. For a unitary irreducible representation $\rho$ of $K$, let $\rho^{[a]}$ be the representation of $K\wr S_a$ on $V_\rho^{\otimes a}$ given by the tensor product of the base actions with the block permutation acting by permuting tensor factors. This representation is irreducible because its restriction to $K^a$ is already irreducible.

**Proposition.** Assume ordinary dominance in orders at most $a$. Then $K\wr S_a$ satisfies dominance if and only if it satisfies it for the single extension $\rho^{[a]}$ for each irreducible type $\rho$ of $K$. More generally these extension tests on $K\wr S_a$ suffice for $K\wr Q$ whenever the stabilizer in $Q$ of every coloring of the blocks by irreducible types of $K$ satisfies dominance in its action on the $a$ blocks.

In the first assertion ordinary dominance is a stated input, as in the all-orders results of [Sra](https://arxiv.org/abs/2612.21528) and [Kunisky](https://hexagonmath.org/abs/2612.02081). The forward implication is immediate. The converse in the more general statement will imply the converse in the first assertion because a color stabilizer in $S_a$ is a product of symmetric groups on disjoint sets. Their dominance follows by the tensor-product rule for irreducibles and the permanent cut inequality.

## 1. Passing to the subgroup preserving the colors

Fix an irreducible representation of the wreath product. Restrict it to the normal subgroup $K^a$ and choose an isotypic component of type $\bigotimes_i \rho_i$. Its translates span and distinct components are orthogonal, so the representation is induced from this component under its stabilizer $K^a\rtimes Q_c$, where $Q_c$ preserves the coloring $i\mapsto\rho_i$. The component is irreducible under its stabilizer since translates of a proper nonzero invariant subspace would give such a subspace of the full representation. The type extends by permuting equal factors. On identifying the component with the type tensored with its multiplicity space, the action there is this extension tensored with an irreducible representation $\theta$ of $Q_c$. Indeed removing the extension from the action leaves operators commuting with $K^a$, hence acting on the multiplicity space alone, and these operators give a representation of the quotient.

For the induced character the normalized matrix function is the average of the normalized stabilizer function on the simultaneous row and column relabelings corresponding to the cosets. This follows by decomposing its trace over the summands fixed by each element and dividing by the index times the component dimension. It suffices to prove the bound on the stabilizer.

## 2. Retaining every matrix index around a cycle

Write $A$ as the Gram matrix of vectors $v_{i,t}$, with $i$ the block and $t$ the position. Use a common model and orthonormal basis for each color. For blocks $i,j$ of the same color $\rho$ of degree $r$, set
$$
  L_{ij}=\frac1r\sum_{k\in K}\rho(k^{-1})
                    \prod_{t=1}^b a_{(i,t),(j,k(t))}.
$$
Use zero cross operators between different colors. This is a positive semidefinite block kernel. Indeed on the tensor power of the Gram space let $U(k)$ permute slots, sending input slot $t$ to slot $k(t)$. Write $w_i=\bigotimes_t v_{i,t}$ and let $\Pi_\rho$ be the orthogonal projection onto the invariant subspace of $U\otimes\rho$. With different colors placed in orthogonal spaces, define
$$
       X_i e=\sqrt{|K|/r}\,\Pi_\rho(w_i\otimes e).
$$
Averaging over $K$ in $\Pi_\rho$ gives $X_i^*X_j=L_{ij}$ by the change of variable $k\mapsto k^{-1}$.

For each tuple $u$ of basis indices, one per block, set
$$
             B(u)_{ij}=\langle X_i e_{u_i},X_j e_{u_j}\rangle .
$$
The normalized matrix function of the component is exactly
$$
                          \sum_u d_{Q_c,\theta}(B(u)).            \tag{1}
$$
To check this, write an element on points as $(i,t)\mapsto(\sigma(i),k_i(t))$. On the extension space its inverse sends factor $\sigma(i)$ back to factor $i$ by $\rho_i(k_i^{-1})$. Thus the trace of the inverse on that space is
$$
                   \sum_u\prod_i \rho_i(k_i^{-1})_{u_i,u_{\sigma(i)}} .
$$
Divide by $\prod_i\dim\rho_i$, multiply by the point monomial and sum independently over the $k_i$. This leaves exactly $\sum_u\prod_i B(u)_{i,\sigma(i)}$. The remaining factor is $\operatorname{tr}\theta(\sigma^{-1})/\dim\theta$, proving (1). In particular, around a cycle $(i_1,\ldots,i_s)$ the sum over its indices gives
$\operatorname{tr}(L_{i_1i_2}\cdots L_{i_si_1})$, retaining the order of the factors.

By dominance for $Q_c$, (1) is bounded by $\sum_u\operatorname{per} B(u)$. Each $B(u)$ is block diagonal by color. Its permanent factors across the colors, as does the sum over $u$. For a color $\rho$ occurring on $m$ blocks, the corresponding factor is exactly the homogeneous test for $\rho^{[m]}$ on these blocks, by (1) with the outer group $S_m$ and trivial outer character. Dominance for $\rho^{[a]}$ implies this smaller test by adjoining an identity matrix on $a-m$ new blocks. A contributing permutation fixes every new point, so the action on the new tensor factors is the identity and the extra dimensions cancel. The product of the corresponding principal permanents is at most $\operatorname{per} A$ by [Lieb's cut inequality](https://arxiv.org/pdf/2612.21528#page=6). This proves the proposition.

## 3. The scalar Marcus test and a range near the sign character

For the trivial representation of $K=S_b$ the homogeneous extension test is exactly Marcus's inequality
$$
                \operatorname{per}[(\operatorname{per} A_{ij})_{ij}]
                     \le\operatorname{per} A .
$$
For the sign representation it is the same statement with the inner permanents replaced by determinants. The latter left side can be larger. Take two blocks of size two with identity diagonal blocks and cross block
$2^{-1/2}\left(\begin{smallmatrix}1&1\\1&-1\end{smallmatrix}\right)$.
This is the Gram matrix of two orthonormal bases. The two outer permanents are respectively one and two. Thus the scalar Marcus test gives no pointwise upper comparison for the remaining tests.

The following theorem handles the determinant version and many further tests with logarithmic block size. Write $\gamma$ for Euler's constant and
$$
                        c=27e^{-2-2\gamma}>1 .
$$
Suppose $K\le S_b$ contains $H=S_h$ on a fixed set of $h=b-t$ labels fixing the rest, and $\rho$ is an irreducible representation of degree $r$ whose restriction to $H$ contains the sign representation. Assume the local bound $d_{K,\rho}(B)\le\operatorname{per}B$ on all positive semidefinite $B$ of order $b$. Put $J=[K:H]$ and suppose $l=h-2t\ge2$. Define
$$
   \omega=\left[b^{-8t-2th}(2h)^{-6h}\right]^{1/l},\quad
   \beta=\min\left\{\frac{c^h}2,\ \omega\left(\frac{c^h}2\right)^{1-2/l}\right\}.
$$

**Theorem.** For $a\ge2$ the extension test for $\rho^{[a]}$ holds whenever
$$
                \frac{r\beta}{J^2}\ge\frac{\alpha_a(2a-1)}3,\qquad
            \alpha_a=\begin{cases}a-1&a\text{ even},\\ a&a\text{ odd}.\end{cases}       \tag{2}
$$
More strongly, for every $Q\le S_a$, the extension of $\rho^{\otimes a}$ by permutation of tensor factors, tensored with any representation of $Q$ of positive dimension, satisfies dominance on $K\wr Q$. This assertion needs no prior dominance assumption on $Q$.

For $K=S_b$ and $\rho$ indexed by $\lambda\vdash b$, one can take $h$ to be the height of $\lambda$ by the ordinary branching rule. The local bound for large $b$ follows from [the ordinary gap](Characters.md). Since $J\le b^t$, whenever $t=o(b/\log b)$ we have
$$
                  \log(r\beta/J^2)\ge b\log c-o(b).
$$
In particular any fixed $\epsilon>0$ permits all $a$ with $2\log a\le b(\log c-\epsilon)$ for sufficiently large $b$ in this range. For the sign representation itself $t=0$ and the local bound follows directly from Hadamard and the permanent cut inequality. This gives, in particular,
$$
             \operatorname{per}\big[(|\det A_{ij}|)_{ij}\big]
                            \le\operatorname{per}A
$$
under (2) with $r=J=1,t=0$, as will follow from the proof.

## 4. An additive estimate for a cross minor

Let $X,Y$ be matrices of $b$ unit columns in a common Hilbert space. Put $G=[X\ Y]^*[X\ Y]$, $P_X=\operatorname{per}(X^*X)$ and similarly for other lists. For any two sets $I,J'$ of size $h$, use the sublists $X_I,Y_{J'}$ and write
$$
      B=X_I^*Y_{J'},\qquad D=|\det B|^2.
$$
We claim
$$
              \operatorname{per}G-P_XP_Y\ \ge\ \beta D.          \tag{3}
$$
Assume $D>0$, since the zero case is the permanent cut inequality.

### A lower bound on the full permanent

First, $\operatorname{per}G\ge c^h D$. It suffices by the cut inequality to use the selected $2h$ columns $w_i$. Let $\Pi$ project onto the span of $X_I$ and take the Gaussian covariance $C=I_{\rm amb}+2\Pi$. In the Gaussian moment formula change covariance and apply Jensen's inequality, as in [the Gaussian argument](Gaussian.md), Section 3. This gives
$$
 \operatorname{per}G\ \ge\
     e^{-2h\gamma}\det C\,e^{-\operatorname{tr}(C-I_{\rm amb})}
                                    \prod_i w_i^*Cw_i .
$$
Here $\det C=3^h$ and $\operatorname{tr}(C-I_{\rm amb})=2h$. By Hadamard's determinant bound and $C\succeq3\Pi$ the last product is at least
$$
 \det(X_I^*CX_I)\det(Y_{J'}^*CY_{J'})
  \ge 3^{2h}\det(X_I^*X_I)\det(Y_{J'}^*\Pi Y_{J'})=3^{2h}D.
$$
This proves the bound, with $c>1$ since $\gamma<0.58$ and $\log 3>1.08$.

### Entropy of reciprocal linear forms

Let $W$ consist of $h$ independent unit columns $w_i$, in orthonormal coordinates on their span. Write $\ell_i(z)=w_i^*z$, $f_W=\prod_i\ell_i$, and let $K_W$ here denote the Gram matrix of the $h$ polynomials $f_W/\ell_i$ in the complex Gaussian inner product. We prove
$$
        \det K_W\ge (2h)^{-3h}\det(W^*W)\,P_W^{h+1}.            \tag{4}
$$
Give $z\in\mathbb C^h$ density $\pi^{-h}e^{-\|z\|^2}|f_W(z)|^2/P_W$, and set $y_i=1/\ell_i(z)$. Then $\mathbb E yy^*$ is $K_W/P_W$ up to transposition. By radial integration $\mathbb E\|z\|^2=2h$. The real Jacobian of $z\mapsto y$ has absolute determinant $\det(W^*W)\prod_i|\ell_i(z)|^{-4}$. The map is invertible away from the coordinate singularities. Thus the differential entropy of $y$ is
$$
 h\log\pi+2h+\log P_W+\log\det(W^*W)-3\sum_i\mathbb E\log|\ell_i(z)|^2 .
$$
The logarithms are integrable since the singularities lie on complex hyperplanes and the tails are Gaussian times a polynomial. Each logarithmic expectation is at most $\log(2h)$ by Jensen. The entropy is at most $h\log(\pi e)+\log\det(\mathbb E yy^*)$ by nonnegative relative entropy with respect to the centered complex Gaussian of that second moment. This moment is finite by cancellation of the denominator and nonsingular since $y$ has a density. Comparing and dropping a factor $e^h$ proves (4).

### The first exchange

For the full list $X=(x_i)$ put $f_X=\prod_i x_i^*z$, $F_i=f_X/(x_i^*z)$, and define $Z_X$ from degree $b-1$ polynomials to the Gram space by
$$
                   Z_X p=\sum_i x_i\langle F_i,p\rangle ,
$$
where inner products are conjugate linear in the first argument. Define $Z_Y$ similarly. The first nonconstant term in the permanent cut expansion gives
$$
             \operatorname{per}G-P_XP_Y\ge\|Z_X^* Z_Y\|_{\rm HS}^2. \tag{5}
$$
Indeed $Z_X Z_X^*=\sum_{i,j}x_ix_j^*\langle F_i,F_j\rangle$ is $b$ times the one-slot partial trace of the outer product of $\sqrt{b!}\operatorname{Sym}\bigotimes_i x_i$. To see this, split the symmetric tensor along its first slot as $b^{-1/2}\sum_i x_i\otimes g_{X\setminus i}$ with $g$ normalized as in [the ordinary gap proof](Characters.md), Section 3. The polynomials $F_i$ have the conjugate Gram matrix of the $g_{X\setminus i}$. The first exchange is $b^2$ times the trace of the product of the two unnormalized partial traces, giving (5).

Keep only terms $i\in I$ in $Z_X$ and $j\in J'$ in $Z_Y$, retaining the **full** quotient polynomials. Call the resulting maps $Z'_X,Z'_Y$. Their product $(Z'_X)^*Z'_Y$ differs from $Z_X^*Z_Y$ by a matrix of rank at most $2t$, by changing one factor at a time. Let $\mu_1\ge\cdots\ge\mu_h$ be its nonzero squared singular values after division of the product by $\sqrt{P_XP_Y}$. Indeed, writing $F$ and $F'$ for the matrices of the retained polynomials as columns, the product is $F B (F')^*$. Their Gram matrices dominate $K_{X_I}$ and $K_{Y_{J'}}$, respectively, because multiplication by each omitted unit linear form increases squared norm weakly on every linear combination. Thus both have full column rank by (4) and
$$
 \prod_{i=1}^h\mu_i
 =\frac{D\det(F^*F)\det((F')^*F')}{(P_XP_Y)^h}
 \ge\frac{D^2}{(2h)^{6h}}\frac{(P_{X_I}P_{Y_{J'}})^{h+1}}{(P_XP_Y)^h}.
$$
Here $\det(X_I^*X_I)\det(Y_{J'}^*Y_{J'})\ge D$ by exterior Cauchy–Schwarz. Each omitted factor increases squared norm by at most $b$, by the Gaussian monomial factorials. Consequently for $\delta=D/(P_XP_Y)$ the last bound is at least
$$
               (2h)^{-6h} b^{-2th}\delta^2 ,
$$
using $P_{X_I}P_{Y_{J'}}\ge1$ and $P_XP_Y\ge1$.

Each $\mu_i\le b^4$ since $\|Z'_X\|\le b\sqrt{P_X}$ by the triangle inequality, and likewise on $Y$. By the rank perturbation bound, (5) divided by $P_XP_Y$ is at least $\mu_{2t+1}$. Indeed the difference vanishes on a nonzero vector in the span of the top $2t+1$ right singular vectors. Taking the geometric mean of the last $l$ squared singular values gives
$$
                  \frac{\operatorname{per}G-P_XP_Y}{P_XP_Y}
                           \ge \omega\delta^{2/l}.
$$
For $\delta\le2/c^h$ this is at least $\beta\delta$. For $\delta\ge2/c^h$ use the full permanent bound to get $c^h\delta-1\ge c^h\delta/2$. This proves (3).

## 5. Completing the character comparison

Assume unit Gram vectors throughout, by diagonal scaling, with zero vectors immediate. Put $P_i=\operatorname{per} A_{ii}$ and let $P_{ij}$ be the permanent on the union of two distinct blocks. We show
$$
                   P_{ij}-P_iP_j\ge\frac{r\beta}{J^2}\|L_{ij}\|_1^2,     \tag{6}
$$
where $\|\cdot\|_1$ is the trace norm. Choose a unit vector $e$ on a sign line for $H$, and write $e_v=\rho(v)e$. Schur's lemma gives $r\,\mathbb E_{v\in K}|e_v\rangle\langle e_v|=I$. With
$w(k)=\prod_x a_{(i,x),(j,k(x))}$ we get, for any unitary $U$ on the representation space,
$$
 \operatorname{tr}(U L_{ij})
    =\mathbb E_{q\in K}\sum_{k\in K}
                    w(k)\langle e_q,U e_{k^{-1}q}\rangle .
$$
For fixed $q$ group the terms by the coset $k^{-1}q H=vH$, so $k=q g^{-1}v^{-1}$ for $g\in H$. The inner sum on this coset becomes
$$
              \langle e_q,U e_v\rangle
                      \sum_{g\in H}\operatorname{sgn}(g)w(qg^{-1}v^{-1}).
$$
The sum over $g$ factors as an order-$h$ determinant on the moved labels of $H$, with source and destination labels relabeled by $v$ and $q$, times $t$ entries of modulus at most one. By (3) its squared modulus is at most $(P_{ij}-P_iP_j)/\beta$. Finally
$$
        \sum_{vH\in K/H}|\langle e_q,U e_v\rangle|
             \le J\sqrt{\mathbb E_{v\in K}|\langle e_q,U e_v\rangle|^2}
             =J/\sqrt r.
$$
Taking the supremum over $U$ proves (6).

The local hypothesis gives $\operatorname{tr} L_{ii}\le P_i$. Thus the factorization $L_{ij}=X_i^*X_j$ from Section 2 and Hilbert–Schmidt Cauchy–Schwarz show that
$$
          u_{ij}=\|L_{ij}\|_1/\sqrt{P_iP_j}\le1 \quad(i\ne j).
$$
Set $u_{ii}=1$. By the cycle formula in Section 2 the modulus of the contribution from any outer permutation $\sigma$ is at most $(\prod_i P_i)\prod_i u_{i,\sigma(i)}$. Indeed the outer character ratio has modulus at most one and each cyclic trace is bounded by the product of the trace norms of its factors. This part applies to every $Q$, without any use of dominance on $Q$.

Finally, (6) and the cut inequality give
$$
       \frac{\operatorname{per} A}{\prod_i P_i}\ge
         \prod_{ij\in M}\left(1+\frac{r\beta}{J^2}u_{ij}^2\right)
$$
for each matching $M$ of the block indices. Under (2), [the matching lemma and averaging argument](Blocks.md), Section 7, bound the permanent of $(u_{ij})$ by the left side. This proves the theorem. For the sign character the off-diagonal trace norms are precisely $|\det A_{ij}|$, and $\det A_{ii}\le P_i$ on the diagonal. This also proves the absolute determinant version.

The logarithmic range here treats a specified part of the character set. It does not remove the other homogeneous tests in Section 2 or establish unrestricted subgroup dominance.
