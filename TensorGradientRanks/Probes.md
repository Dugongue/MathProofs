# How many determinant probes recover the binary mixed discriminant?

**Research draft.** Let $T$ be a binary tensor of side $n\ge2$, with slice pencil $A_T(x)=\sum_i x_i T_i$. Put
$$
        f_T(x)=\det A_T(x),\qquad D(T)=[x_1\cdots x_n] f_T(x).
$$
This is the invariant used in [intrinsic endomorphisms](../TensorIntrinsicSubspaces/Intrinsic.md). We give two lower bounds on attempts to speed up this step. The first allows adaptive probes, randomness and arbitrary postprocessing. The second allows arbitrary extension fields and simultaneous derivatives in a fixed linear formula. Neither gives a time lower bound for algorithms with unrestricted access to the tensor entries.

An order-$d$ jet at $x$ consists of all coefficients through degree $d$ in $z$ of $f_T(x+z)$, using formal expansion in characteristic two. We take $0\le d<n$. Put
$$
        B(N,h)=\sum_{i=0}^{\min(h,N)}\binom Ni .
$$

## 1. Adaptive binary probes

**Theorem 1.** Any algorithm computing $D$ with error at most $1/3$ on every input from order-$d$ jets at binary points requires at least
$$
                  \frac{2^n-1}{3 B(n,d)}
$$
expected probes on the zero pencil. For exact deterministic value queries the optimal worst-case number is $2^n-1$.

Use the diagonal pencils
$$
              A_L(x)=\operatorname{diag}(Lx),\qquad
              L\in\mathrm{GL}_n(\mathbb F_2).
$$
Here $D=\det L=1$, because determinant signs disappear. A jet at $x$ vanishes if more than $d$ coordinates of $Lx$ vanish, by the product formula. For uniform $L$ and fixed nonzero $x$, the chance of a nonzero jet is therefore at most $B(n,d)/(2^n-1)$. At zero the jet always vanishes.

Run on the zero pencil with the algorithm's own coins and couple to a uniform diagonal pencil with the same coins. Until a nonzero jet appears the transcripts agree. A union bound along the zero transcript, followed by averaging, gives at most the claimed single-probe probability times the expected zero-input cost as the probability of different outputs. The required difference is at least $1/3$. For exact answers it is one. When $d=0$ the matching upper bound follows by summing the values at the nonzero binary points. Every monomial missing a variable cancels and the only degree-$n$ monomial involving all variables is $x_1\cdots x_n$.

## 2. Formal restrictions and limited access to entries

The hidden diagonal argument persists with some direct linear measurements of the tensor. A restriction probe specifies a binary subspace of dimension at most $b$, where $1\le b\le n$. It receives every coefficient through degree $d$ in $z$ of
$$
                      f_T(Vy+z)
$$
as **formal polynomials** in $y$, where $V$ is a basis matrix for the subspace. This includes jets at extension-field points whose binary coordinate span has dimension at most $b$. Expand the point in a binary basis of the span of its coordinates and use the binary coefficient vectors as the columns of $V$.

**Theorem 2.** Allow at most $t$ additional binary linear measurements of the entire tensor, including arbitrary individual bits. Let $s$ be a worst-case bound on the number of restriction probes. Both kinds of probes can be adaptive. For error at most $1/3$ on every input,
$$
 \frac13\ \le\ C\,2^t\left(2^{-n}+s\,\Pr[\operatorname{Bin}(n-1,2^{-b})\le d]\right)
 \tag{1}
$$
with an absolute constant $C$. For $b=1$ and $t,d=o(n)$ this requires $2^{n-o(n)}$ probes. For fixed $b$ and $t,d=o(n)$ it requires $(1-2^{-b})^{-n+o(n)}$. In particular fixed extension degree retains an exponential obstruction in this model.

For the yes distribution use $A_L$ as above. For the no distribution take an independent uniform odd-weight binary vector $w$, choose the first $j$ with $w_j=1$, and use the diagonal pencil with matrix
$$
                      L'=(I+e_j w^{\mathsf T})L.
$$
It has rank $n-1$ and agrees with $L$ outside row $j$. Thus $D=0$.

First compare the transcripts when all restriction answers are replaced by zero. Every linear bit of a diagonal input is a linear form on its matrix. For every nonzero coefficient matrix the bias, meaning the absolute mean of the corresponding sign, is at most $1/(2^n-1)$ on $L$. Indeed expose all rows except one with nonzero coefficient. Its uniform choices form the nontrivial coset of the exposed hyperplane. The character averages to zero unless that coefficient is the unique nonzero normal of the hyperplane, an event of probability $1/(2^n-1)$. For $L'$ condition on $w$. The pulled-back coefficient matrix is zero only when all columns of the original coefficient matrix lie in $\langle w\rangle$, of probability at most $2^{1-n}$. Thus each nontrivial character has bias $O(2^{-n})$ on either law.

For fixed coins each bit transcript defines an affine linear system. Its probability under either law differs from that for a uniform unrestricted binary matrix by $O(2^{-n})$. Indeed expand the indicator as the normalized sum of signed characters of the independent equations, with inconsistent systems handled separately. At most $2^t$ leaves occur, so replacing one diagonal law by the other changes the output probability by $O(2^{t-n})$ with the restriction answers forced to zero.

For either law, a specified restriction has zero jet if more than $d$ of the $n-1$ unchanged rows vanish on its subspace. On the yes side omit any one fixed row. On the no side condition on $w$. Before conditioning $L$ on invertibility these vanishing events are independent and each has probability at least $2^{-b}$. Invertibility has probability bounded below by $\prod_{i\ge1}(1-2^{-i})>0$. Thus a nonzero answer costs at most a constant times the binomial tail in (1). Union over all probes at all possible leaves of the forced-zero decision tree for fixed coins. Until such an answer occurs the actual run agrees with this tree. Comparing the two output probabilities proves (1). The asymptotic estimates use $B(n,d)=2^{o(n)}$ for $d=o(n)$, by the binomial bound. 

## 3. Fixed linear formulas over arbitrary extensions

**Theorem 3.** Suppose a fixed linear combination of the order-$d$ jets at $s$ fixed points over any field extension of $\mathbb F_2$ returns $D(T)$ for every binary tensor. With $h=\lfloor d/2\rfloor$ one has
$$
 s\ \ge\
 \max\left\{
     \frac{2^{n-2}}{\binom{n-1+h}{h}},
     \frac{\binom n{\lfloor n/2\rfloor}}{2B(n,h)}
 \right\}.
 \tag{2}
$$
For $d=0$ the first bound improves to $s\ge2^{n-1}$. In particular $d=o(n)$ requires $2^{n-o(n)}$ points even over the algebraic closure.

It suffices to work over the algebraic closure. Every monomial of degree $n$ is a diagonal binary pencil determinant, by taking its variable factors as diagonal entries with repetitions allowed. By linearity the formula therefore extracts the squarefree coefficient on the whole space of homogeneous polynomials of degree $n$.

### A matrix bound

Use the bilinear form taking $u,v$ to the specified coefficient of $uv$, restricting to squarefree monomials of degrees $\lfloor n/2\rfloor$ and $\lceil n/2\rceil$ respectively. Its matrix is a permutation matrix pairing complementary sets. At one evaluation point, expand each input in translated variables. Products of two parts of degrees both above $h$ contribute zero. The terms using the low part of the first input have rank at most $B(n,h)$ because translations of squarefree monomials remain squarefree. The remaining terms use the low part of the second input, giving the same rank bound. Rank subadditivity gives the second term in (2).

### A homogeneous ideal bound

Discard zero evaluation points and rescale the others so that a common linear form $\ell$ takes the value one on them. Such a form exists over the infinite field. Perform computations on the affine chart $\ell=1$. For a homogeneous degree-$n$ input $f$, each prescribed jet contribution is a linear functional $\lambda_i$ on the truncated Taylor ring $R_i$ in $n-1$ chart coordinates at the corresponding point, truncating after total degree $d$. Indeed
$$
                    f(x+z)=\ell(x+z)^n f((x+z)/\ell(x+z))
$$
whenever $\ell(x)\ne0$, and the formal substitution uses only these chart coefficients through degree $d$.

Define the ideal $J_i=\{u\in R_i\mid \lambda_i(uv)=0\ \text{for all }v\in R_i\}$. The dimension $r_i$ of $R_i/J_i$ is the rank of the multiplication pairing. Splitting into low and high parts as above gives
$$
                     r_i\le 2\binom{n-1+h}{h}.
$$
For $d=0$ one has $r_i\le1$.

In the homogeneous polynomial ring $S$ on $n$ variables let $I$ consist degree by degree of forms whose chart restriction maps to zero in every $R_i/J_i$. This is a homogeneous ideal. Each graded piece of $S/I$ has dimension at most $\sum_i r_i$. Moreover
$$
                         I\subseteq (x_1^2,\ldots,x_n^2).
$$
Indeed a form of degree $a\le n$ in $I$ has zero extracted coefficient after multiplication by every form of degree $n-a$, by the assumed formula. Testing complementary squarefree monomials forces every squarefree coefficient of the form to vanish. Higher degrees satisfy the inclusion automatically.

Multiplication by $Q=\ell^2$ is injective on $S/I$ since $Q$ is one on the chart. In characteristic two $Q$ lies in the ideal of the squares. Consequently $S/(I,Q)$ maps onto $S/(x_1^2,\ldots,x_n^2)$, of total dimension $2^n$. Write $c_a=\dim(S/I)_a$, zero for negative $a$. Summing graded dimensions through $n$ gives
$$
          2^n\le\sum_{a=0}^n(c_a-c_{a-2})=c_n+c_{n-1}
                    \le 2\sum_i r_i.
$$
This proves the first term in (2) and its value-only improvement. $\square$

The adaptive and fixed-formula statements use different hypotheses. The first two proofs use special diagonal pencils and worst-case correctness. The last proof restricts the form of the computation. Reading an explicit diagonal pencil directly reveals $L$ and gives $D$ by ordinary elimination. No conclusion here excludes a faster intrinsic construction on typical explicit tensors.
