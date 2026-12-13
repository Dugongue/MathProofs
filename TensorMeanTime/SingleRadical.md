# One kernel line and a small family of vectors in the third mode

**Research proof for review.** Let $k=\mathbb F_q$ and let $A,B,C,D$ be distinguished spaces of dimensions $a,b,c,d$, all between $n$ and $\Lambda n$ for fixed $\Lambda$, with
$$
                      ab=cd-1,\qquad c<d.
$$
Use the $ab$ by $cd$ flattening $F$ of a tensor in $A\otimes B\otimes C\otimes D$. Thus $F:C^*\otimes D^*\to A\otimes B$. This note concerns the **full row rank** event. Fix a nonzero $R\in C^*\otimes D^*$ spanning $\ker F$, and write $h=\operatorname{rank}R$ as a $c$ by $d$ matrix. Choose a nonzero $y\in D$ with $R y=0$. Define the map
$$
          x\longmapsto D_x\in A^*\otimes B^*,\qquad
                  F^{\mathsf T}D_x=x\otimes y\quad(x\in C).
$$
Existence and uniqueness follow since the image of $F^{\mathsf T}$ is the hyperplane annihilated by $R$. Here $D_x$ denotes a matrix, distinct from the name of the fourth space.

**Lemma.** Given $F,R,y$ there is an intrinsic family of nonzero vectors in $C$. This means that when $F,R,y$ are transported, the entire family transports by the change on $C$. The procedure can declare failure. Set $t=d-c$.

* For a uniform full-row-rank $F$, failure on **any** choices of $R,y$ or any presentation has probability $q^{-\Omega_\Lambda(n^{3/2})}$.
* The maximum size of the family over choices and presentations, taking size zero on failure, has $p$-norm at most $q^{O_\Lambda(t+p)}$ for every fixed integer $p\ge1$. In particular for bounded $t$ its mean and any fixed moment are polynomial in $q$. The bound still holds for the **sum** of the sizes over the possible nonzero $R,y$ with a changed absolute constant in the exponent.
* The tests take polynomial bit time in $n,\log q$. The size on success is computable before enumeration. Each vector is generated with polynomial delay and polynomial working space. A target with incompatible test data or family size can be rejected for the prescribed marking comparison.

The key is a linear image which is distributed with bounded density relative to a uniform traceless matrix pencil. All probability estimates below admit a factor bounded independently of $q$.

## 1. The matrix pencil

Write $F_{iu,xv}$ for the coordinates of the flattening, and $D_{ju,x}$ for the $(j,u)$ entry of $D_{e_x}$ in a basis $(e_x)$ of $C$. Form the matrices
$$
     (M_z)_{ij}=\sum_{u,x,v} F_{iu,xv}\,D_{ju,x}\,R_{zv}.
     \tag{1}
$$
Extend $z\mapsto M_z$ linearly from coordinate indices to vectors of $C$. Under the four independent changes on the tensor, transport $R$ by the contragredient changes in modes three and four and $y$ by the fourth change. The comparison of two $D_x$ then uses the contragredient changes in the first two modes. Contraction of the $B,C,D$ indices in (1) shows that the argument of $M$ is carried by the third change and the matrix by conjugation by the first. The map kills $U=\ker R^{\mathsf T}\le C$ and so defines a pencil on $\bar C=C/U$. Also
$$
             \operatorname{tr} M_z=\sum_{x,v} y_v R_{zv}=0,
$$
by the defining equations for $D_{e_x}$.

Fix the kernel line and fix $R,y$. Choose bases with $R$ a rank-$h$ leading identity rectangle and $y$ the last coordinate vector of $D$. This is possible since $y$ lies in the kernel of $R$ and $d>c$. These choices are for analysis only. In these bases $U$ is the span of the last $c-h$ coordinate vectors and we write
$$
       M_z=\sum_{x=1}^c F_{xz}D_{e_x}^{\mathsf T},
            \qquad 1\le z\le h,
$$
where $F_{xz}$ is the $a$ by $b$ block with third and fourth indices $x,z$.

### The conditional input law

Given the kernel line, $F^{\mathsf T}$ is a uniform isomorphism from $(A\otimes B)^*$ onto the fixed hyperplane. Thus the matrices $Y_x=D_{e_x}$ are a uniform ordered independent $c$-tuple of $a$ by $b$ matrices. Given these, first relax the requirement of full rank. The affine equations are
$$
       \langle Y_i,F_{xv}\rangle=\delta_{ix}\delta_{vd},
            \qquad
       \sum_{x=1}^h F_{xx}=0 ,
       \tag{2}
$$
using the entrywise pairing. These are precisely $F^{\mathsf T}Y_i=e_i\otimes y$ and $FR=0$. Returning to full rank costs a factor at most four in probabilities. Indeed we have prescribed the images of $c$ independent vectors under a linear map into an $ab$-space of the same dimension as its domain. The induced map on the complementary quotients is a uniform square matrix, invertible with probability at least $\prod_{i\ge1}(1-q^{-i})>1/4$. This last bound also follows by taking the product through $i=3$ at $q=2$ and bounding the remaining product by $1-\sum_{i\ge4}2^{-i}$.

Under (2), every off-diagonal block $F_{xz}$ with $z\le h$ and $x\ne z$ is independent uniform in
$$
               W=\langle Y_1,\ldots,Y_c\rangle^\perp
$$
and independent of the diagonal blocks. The latter satisfy the indicated sum. For each $z\le h$, the linear map
$$
           (X_x)_{x\ne z}\longmapsto
                     \sum_{x\ne z} X_x Y_x^{\mathsf T}
                    \qquad(X_x\in W)
$$
has traceless image. By duality its image is the entire traceless space precisely if
$$
        H Y_x\in\langle Y_1,\ldots,Y_c\rangle
                 \quad\text{for every }x\ne z
           \quad\Longrightarrow\quad H\text{ is scalar}.
           \tag{3}
$$
Indeed pairing the sum entrywise against $H$ gives the pairings of $X_x$ against $H Y_x$. Thus if (3) holds for each $z$, even conditional on the diagonal blocks, the $M_z$ in the relaxed model are independent uniform traceless matrices. Each diagonal contribution is traceless by (2).

### High probability of surjectivity

We show (3) fails with probability $q^{-\Omega_\Lambda(n^2)}$. Before conditioning on linear independence take the $Y_i$ unrestricted uniform, at a final loss of at most four. Fix $z$ and arrange the other $c-1$ indices in order. A failure supplies a nonscalar $a$ by $a$ matrix $H$, a $(c-1)$ by $(c-1)$ matrix $P$, and a row $\lambda$ of length $c-1$ such that in each of the $b$ independent column positions one has
$$
                          H X=XP+w\lambda ,
$$
with $X$ the $a$ by $(c-1)$ array of the other columns and $w$ the column of $Y_z$.

For a matrix $L$ of size $s$, put $\rho(L)=s-\max_\theta\dim\ker(L-\theta I)$ over an algebraic closure. At most $q^{1+2si}$ matrices have defect $\rho(L)\le i$. When $i<s/2$ the large eigenspace is unique, so its eigenvalue belongs to $k$ by Frobenius, and one counts rank factorizations of the difference from a scalar. For $i\ge s/2$ the trivial count suffices. Triangularize $P$ over an extension and solve for columns of $X$ successively to see that $X\mapsto HX-XP$ has rank at least $(c-1)\rho(H)$. Transposing yields the other bound $a\rho(P)$. The rank over the ground field is unchanged on extension.

Putting $j=\max(\rho(H),\rho(P))\ge1$, summing over choices therefore gives at most
$$
        4h\sum_{j=1}^{\max(a,c)}
             q^{2+2(a+c-1)j+c-1-b\min(a,c-1)j}
          =q^{-\Omega_\Lambda(n^2)}.
$$
This proves the distribution claim. We do not need to test (3) or choose canonical coordinates. For any event defined on the induced pencil in a fixed basis of $\bar C$, its probability given $R,y$ in the full-rank model is bounded by four times its probability for independent uniform traceless matrices plus $q^{-\Omega_\Lambda(n^2)}$. In using this bound the kernel line is fixed before the tensor draw conditional on that line.

## 2. Extracting a mark from a traceless pencil

Assume $h\ge c/2$. Let $M_1,\ldots,M_h$ be independent uniform traceless matrices of size $a$. Form $G(z,z')=\operatorname{tr}(M_z M_{z'})$. If its nullity $u$ is positive, take all nonzero vectors in its radical as candidates in $\bar C$. Otherwise put
$$
          K=\sum_{i,j=1}^h (G^{-1})_{ij}M_iM_j,
          \qquad \beta_s(z)=\operatorname{tr}(K^s M_z)
                  \quad (1\le s\le l=\lfloor\sqrt n\rfloor).
$$
If a first nonzero $\beta_s$ exists, take the unique $\bar x$ with $G(\bar x,-)=\beta_s$. If none exists declare failure. Lift each candidate to **all** its preimages in $C$, each of which is nonzero. In either successful branch this gives at most $q^{c-h+u}$ vectors. The construction is independent of all coordinate choices because the inverse Gram contraction cancels the basis change of the pencil. On changing $R$ or $y$ by a scalar the pencil is scaled, $K$ remains unchanged, and the marked vector in the regular branch scales by the reciprocal scalar. We require literal equivariance for transported markings as in §1.

### A probability bound for the quadratic data

Write $g=h(h+1)/2$ in odd characteristic and $g=h(h-1)/2$ otherwise. In characteristic two the Gram diagonal vanishes since $\operatorname{tr}(M_i^2)=\operatorname{tr}(M_i)^2$. Fix any nonsingular symmetric matrix $E$ of size $h$ independently of the pencil. Put $K_E=\sum E_{ij}M_iM_j$. For prescribed free upper Gram entries and $b_0\le 2\Lambda n^{3/2}$ further independent linear tests on the traceless matrices we have
$$
 \begin{aligned}
   \Pr(\text{Gram and linear data})&\le 2q^{-g-b_0},\\
   \Pr(\text{Gram, linear data and prescribed }K_E)&
                     \le 2 q^{1-g-b_0-a^2}.
 \end{aligned}
 \tag{4}
$$
Independence here refers to the linear functionals on ordered traceless matrices. There is no assumption of independence of the quadratic tests.

Use a nontrivial additive character in Fourier inversion. First allow unrestricted matrices in computing the rank of the polar form of a quadratic phase. The free Gram frequencies polarize to a symmetric matrix $\Gamma$, alternating in characteristic two, each such matrix occurring once. The matrix prescription has phase $\operatorname{tr}(P K_E)$ for an arbitrary matrix $P$. Identifying matrix spaces by the trace pairing, the polar operator is
$$
                      \Gamma\otimes I+E\otimes T_P,
               \qquad T_P(X)=PX+XP .
$$
This follows by taking cross terms and using cyclicity of trace. The identity here acts on the space of matrices.

Put $i=\rho(P)$. Every geometric eigenspace of $T_P$ has dimension at most $a(a-i)$ by the column argument of §1. Multiply by $E^{-1}$ on the first factor and triangularize $E^{-1}\Gamma$ to obtain polar rank at least $hai$. If $i\ge a/2$, this is of order $n^3$. Otherwise let $\theta$ be the rational eigenvalue with eigenspace dimension $a-i$. On the span of outer products of right and left eigenvectors, of dimension $(a-i)^2$, $T_P$ acts by $2\theta$. Hence polar rank is also at least $(a-i)^2j$ for $j=\operatorname{rank}(\Gamma+2\theta E)$. The maximum is at least $c_\Lambda n^2(i+j)$ for a positive constant $c_\Lambda$. Restriction to traceless matrices loses at most $2h$ in rank.

A quadratic phase of polar rank $v$, even with added linear terms, has absolute bias at most $q^{-v/2}$. Squaring the bias and averaging over the difference of two arguments gives this bound since the difference must lie in the polar radical. For $i\ge a/2$ the sum over all frequencies is negligible by the cubic rank bound against $q^{g+b_0+a^2}$ terms. For smaller $i$, at most $q^{1+2ai+2hj}$ pairs of quadratic frequencies have the given $i,j$ by rank factorization. The sum of absolute biases over $i+j>0$ even with $q^{b_0}$ linear frequencies is $q^{-\Omega_\Lambda(n^2)}$. For the remaining at most $q$ quadratic frequencies, sum linear frequencies first. This inserts $q^{b_0}$ times the indicator of the linear tests, of mean one. Dividing by the total number of frequencies proves the second line of (4). Omitting the $K_E$ test sets $P=0$ and leaves a single exceptional frequency, proving the first line.

### Exceptional regular inputs and the radical tail

From the first line of (4) and the Gaussian coefficient bound $\left[{h\atop j}\right]_q\le4q^{j(h-j)}$,
$$
             \Pr(u\ge j)\le8q^{-j(j-1)/2}.
             \tag{5}
$$
Indeed the Gram matrix lies among all symmetric or all alternating matrices. Killing a given $j$-space imposes at least $jh-j(j+1)/2$ independent coordinates there.

A uniform numerical matrix $K_0$ of size $a$ has minimal polynomial of degree at most $l$ with probability $q^{-\Omega_\Lambda(n^{3/2})}$. Expose successive Krylov sequences, beginning each outside the invariant span already determined and stopping it at dependence modulo that span. Small degree forces each sequence to terminate within $l$ applications. During the first $\lfloor a/(2l)\rfloor$ trials, each application on a fresh independent argument has uniform image, with chance of dependence at most $q^{-a/2}$ while preceding sequences met the cap. The probability is at most $(l q^{-a/2})^{\lfloor a/(2l)\rfloor}$.

For each invertible candidate Gram value $G_0$, use $E=G_0^{-1}$ in (4) **before** imposing the value $G=G_0$. Sum over at most $q^g$ such values and $q^{a^2}$ possible $K_0$. The small-degree matrices contribute at most $2q\cdot q^{-\Omega_\Lambda(n^{3/2})}$ by the second line with no additional tests. For every other $K_0$, the powers $I,K_0,\ldots,K_0^l$ are independent. Therefore the $lh$ linear tests $\operatorname{tr}(K_0^s M_i)=0$ for $1\le s\le l$ are independent on the traceless samples, since the trace annihilator of that space consists of scalars. The second line of (4) gives a total at most $2q^{1-lh}$ for failure on the other choices. This proves the small failure probability when $G$ is regular.

## 3. Assembly for arbitrary choices of the kernel markings

Given $F$ of full row rank, declare failure if $h<c/2$. Otherwise use the matrices of §1 and the rule of §2. The kernel line is uniform among all lines in $C^*\otimes D^*$ by invariance under the full linear group on the flattened columns. Counting left kernels of rectangular matrices gives, for $j=c-h$,
$$
              \Pr(j\ge v)\le 8q^{-v(d-c+v)}
                   \qquad(1\le v\le c).
              \tag{6}
$$
This follows by testing $v$-spaces in the left kernel and conditioning a uniform $c$ by $d$ matrix to be nonzero. The rank cutoff costs probability $q^{-\Omega_\Lambda(n^2)}$.

For a fixed kernel line there are fewer than $q^{1+t+j}$ choices of $R,y$. Conditional on the line with $h\ge c/2$, the failure probability for each choice is $q^{-\Omega_\Lambda(n^{3/2})}$ by §§1–2. A union bound over choices preserves this form. The assertion covers arbitrary changes of presentation because these transport the family of markings bijectively.

For a fixed pair with $h\ge c/2$ the $p$-norm of $q^u$ is at most $q^{O_\Lambda(p)}$ for each fixed $p\ge1$. In the independent model sum (5) against $q^{p j'}$ at nullity $j'$ and complete the square. Transfer the estimate by the bounded density in §1, charging the exceptional event there at worst $q^{ph}$, harmless for $n$ sufficiently large depending on $p,\Lambda$. Each candidate has $q^j$ lifts. By the triangle inequality the conditional norm of the sum of family sizes over markings is at most
$$
                      q^{1+t+2j+O_\Lambda(p)}.
$$
Averaging its $p$th power using (6) and completing the square again proves the lemma. The tests, matrix powers and bases for kernels and quotients require only linear algebra in polynomial dimensions. Enumerate radical elements and lifts by their coordinates in affine spaces. This also proves the cost and space assertions.

The lemma supplies a mark for subsequent comparison. It makes no claim on its own about resolving the remaining basis changes. The argument is informal, with no external verification claimed.
