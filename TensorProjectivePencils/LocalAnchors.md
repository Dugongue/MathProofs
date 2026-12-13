# Local tests and intrinsic points on random three-tensors

Fix $k=\mathbb F_q$ and let $X,Y,Z$ have dimension $n$. A cube is a linear map $A:X\to\operatorname{Hom}(Y,Z)$. We allow independent changes of basis on the three spaces. In this note a random cube has all coefficients uniform and independent. A point is a line $kx$ with $x\ne0$.

For $M=A(x)$ of corank $c>0$, set
$$
        P_M(N)=\big(\ker M \xrightarrow{N} Z
                           \longrightarrow Z/\operatorname{im}M\big),
        \qquad L_x=P_M(A(X)).
$$
Call $kx$ exceptional if $L_x$ is proper in the $c^2$-dimensional space of maps. Its witnesses are the nonzero maps
$$
        B: Z/\operatorname{im}M\longrightarrow\ker M
       \quad\text{with}\quad \operatorname{tr}(B P_M(A(y)))=0
                              \quad (y\in X)
$$
taken up to scaling. Equivalently the corresponding map $Z\to Y$ kills $\operatorname{im}M$, lands in $\ker M$ and annihilates every slice under the trace pairing. For invertible $M$ call a point exceptional when $\operatorname{tr}(M^{-1} A(y))=0$ for all $y$. All these properties and witness ranks are intrinsic. They are computable in polynomial time for a given point.

**Theorem 1.** Write $C_j=\prod_{i=1}^j(1-q^{-i})$, $C_0=1$ and $C_\infty=\lim_j C_j$. As $n\to\infty$, the number of exceptional points divided by $\sqrt n$ converges in probability to
$$
                        \frac{q}{(q-1)^2 C_\infty}.
$$
In fact there is an intrinsic rule selecting a single point with probability tending to one. Put
$$
          r=\left\lfloor\sqrt{(3/8)\log_q n}\right\rfloor,
          \qquad h=\left\lfloor\frac{\sqrt n}{\log_q n}\right\rfloor .
$$
For large $n$ keep the points with $r<c\le h$ having exactly one projective witness and with that witness of rank $c-r$. With probability tending to one there are $n^{1/8+o(1)}$ such points, all of different coranks. Select the one of least corank, leaving the rule undefined in the absence of a unique minimum.

The local qualification test does not give a fast way to locate a qualifying point or certify global minimality. The phenomenon holds in particular on random inputs with only scalar automorphisms, as shown below.

**Theorem 2.** Consider any predetermined list of $q^{o(n)}$ real tests $f(M,N_1,\ldots,N_t)$ bounded in absolute value by one, with $t=o(n)$ uniformly. Each test is invariant under simultaneous left and right changes of basis of the matrices. Define its local score at $x$ by averaging
$$
                   f(A(x),A(y_1),\ldots,A(y_t))
$$
over uniformly random ordered labels $y_i$ independent modulo $kx$. With probability $1-q^{-\Omega(n)}$, simultaneously for every nonzero $x$ and every test, the score differs by at most $q^{-n/6}$ from the following quantity. With $M=A(x)$, draw $N_i$ independently and uniformly subject to
$$
                 P_M(N_i)\in P_M(A(X)),
$$
and take the expected test value. Here for invertible $M$ use $P_M(N)=\operatorname{tr}(M^{-1}N)$.

Consequently at nonexceptional points the predicted score depends only on corank. The theorem allows completely arbitrary bounded tests of the specified type. It concerns averages with finite accuracy, and leaves exact exponentially small differences and tests chosen after seeing the tensor unrestricted.

## Counting witnesses

Let $D_n=(q^n-1)/(q-1)$ be the number of points. The probability of corank $c$ for a uniform square matrix is
$$
                  \rho_c=q^{-c^2}\frac{C_n^2}{C_c^2 C_{n-c}} .
$$
This follows by counting full-rank factorizations of a rank-$(n-c)$ matrix and dividing by $|\mathrm{GL}_{n-c}(k)|$. Conditional on the slice $M$, complete $x$ to a basis. The remaining slices are independent uniform matrices. Since $P_M(M)=0$ for $c>0$, each witness line survives these remaining slices with probability $q^{-(n-1)}$.

For each $1\le c\le\lfloor\sqrt n\rfloor$ take either all possible witness lines, or just those of some prescribed rank, or none. Write $a_c$ for their number before imposing the other slices. For the resulting number $W$ of surviving point-witness pairs,
$$
            \mu_c=D_n\rho_c a_c q^{-(n-1)},\qquad
            \mathbb E W=\mu=\sum_c\mu_c.
$$
Every $\mu_c$ is $O_q(1)$ because $a_c\le(q^{c^2}-1)/(q-1)$. For all lines the sum equals $q\sqrt n/((q-1)^2 C_\infty)+O_q(1)$, by $C_j=C_\infty(1+O_q(q^{-j}))$.

### Second moments

At the same point, distinct witness lines impose independent linear equations on each remaining slice. The expected count of ordered pairs of distinct surviving witnesses at a common point is at most
$$
              \sum_c\mu_c a_c q^{-(n-1)}
                  =O_q\left(\sum_{c\le\sqrt n}q^{c^2-n}\right)=O_q(1).
              \tag{1}
$$

At two different points take their representatives as the first two basis vectors. For coranks $c,c'$ with $a_c a_{c'}>0$, independently choose the first two slices with these coranks and then choose uniformly among the respective allowed witness lines. In the following estimates view the witnesses $B,B'$ as maps on the ambient spaces.

First, the chance that $B,B'$ are proportional is at most $O_q(q^{-2n+1})$. Conditional on rank $s\ge1$, each is uniform on the projective lines of rank $s$ by the two change-of-basis groups. Their count is $\Theta_q(q^{2ns-s^2})$ by full-rank factorization. Thus the proportional case, even paying only one equation on each of the remaining $n-2$ slices, contributes at most $q^{-n+O_q(1)}$ relative to the benchmark $q^{-2(n-1)}$.

Second, the probability that each witness annihilates the other slice is
$$
                         q^{-2}+O_q(q^{-n+O(\sqrt n)}).
                         \tag{2}
$$
Indeed first expose the kernels and images of the two matrices and the two witness lines. Each remaining slice is a uniform isomorphism between the corresponding quotient and image, independently. The functional given by $B'$ on the first such matrix is nonzero unless $B'(\operatorname{im}M)\subseteq\ker M$. For fixed nonzero $B'$ the chance that the random image is in $\ker B'$ is $O_q(q^{-n+c})$, by testing containment in one hyperplane. Otherwise any selected nonzero vector in $B'(\operatorname{im}M)$ lands in the independent random kernel with probability $O_q(q^{-n+c})$. The same estimate applies at the other end.

For a nonzero linear functional on square matrices of side $s$, its value on a uniform invertible matrix is zero with probability $1/q+O_q(q^{-s})$. To see this, choose a column with nonzero coefficient and expose the others. The last column ranges over the complement of their span. The desired fraction is exactly $1/q$ unless the coefficient vanishes on that span, which has probability $1/D_s$. This proves (2).

For nonproportional witnesses the last $n-2$ slices contribute exactly $q^{-2(n-2)}$. Summing over points and multiplying by the corank probabilities and line counts, the contribution of distinct points to $\mathbb E[W(W-1)]$ is therefore
$$
                       (1+O_q(q^{-n+O(\sqrt n)}))\mu^2 .
                       \tag{3}
$$
The estimate is uniform over all the indicated choices of ranks. Equations (1) and (3) give $\operatorname{Var} W\le\mu+O_q(1)$.

For all lines the expected difference between witness count and exceptional point count up to corank $\lfloor\sqrt n\rfloor$ is $O_q(1)$ by (1). Points of larger corank have expected count $O_q(1)$ by $D_n\sum_{c>\sqrt n}\rho_c$. Invertible exceptions require $\operatorname{char} k\mid n$ by testing $y=x$, and have expected count at most $D_n q^{-(n-1)}$. This proves the first limit.

For the thin selection in Theorem 1, full-rank factorization gives
$$
           a_c=\Theta_q(q^{c^2-r^2})\quad(r<c\le h).
$$
Hence $\mu=\Theta_q((h-r)q^{-r^2})=n^{1/8+o(1)}$. The variance bound gives concentration. Applying (1) to **all** ranks in this smaller corank range shows that with high probability no point there has two witness lines. Applying (3) separately to each selected corank, the expected number of collisions at distinct points of the same corank is at most
$$
                       O_q(hq^{-2r^2})=n^{-1/4+o(1)}.
$$
This proves the intrinsic selection claim. $\square$

## Local score classification

Condition on $A(x)=M$. It suffices to consider $c\le 2\sqrt n$ since a union bound over points gives exponentially small failure probability. On independent uniform matrix arguments define
$$
    H(N_1,\ldots,N_t)= f(M,N_1,\ldots,N_t)
             -\mathbb E[f(M,N_1,\ldots,N_t)\mid (P_M(N_i))_{i=1}^t].
$$
It is enough to bound the score for $H$. Indeed the conditional-mean term evaluated at independent uniform labels has exactly the predicted expectation of Theorem 2. Conditioning those labels to be independent modulo $kx$ changes this by at most $O_q(q^{t-n})$.

### Fourier coefficients

Use normalized Fourier coefficients on matrix tuples, pairing a frequency $B:Z\to Y$ with a matrix $N$ by a fixed nontrivial additive character applied to $\operatorname{tr}(BN)$. The coefficients of $H$ vanish on tuples supported entirely on the dual image of $P_M$, by the conditional centering. All other coefficients have absolute value at most
$$
                            O_q(q^{-(n-c)/2}).
                            \tag{4}
$$

To check this, put $s=n-c$ and choose coordinates with $M=\operatorname{diag}(I_s,0)$. The stabilizer of $M$ preserves the level-set partition of $P_M$, so $H$ is invariant and its Fourier coefficients are constant along stabilizer orbits. The dual action is
$$
             B\longmapsto Q B R^{-1},\qquad
             R=\begin{pmatrix}D&U\\ 0&C\end{pmatrix},
             \quad Q=\begin{pmatrix}D&0\\ V&E\end{pmatrix}
$$
with arbitrary invertible diagonal blocks and arbitrary off-diagonal blocks. The dual image in positive corank consists of the bottom-right blocks. In corank zero it is the scalar matrices.

Any frequency outside this image has orbit size at least $q^s-q$ for large $s$. A nonscalar upper-left block has this many conjugates by fixing a vector independent of its image and varying the image off the fixed line. For positive corank a nonzero scalar upper-left block gives at least $q^s$ choices by varying $V$. With zero upper-left block and a nonzero off-diagonal block, varying $D$ gives at least $q^s-1$ choices from one nonzero column or row. A tuple outside the vanishing set has such a component. Parseval and $|H|\le2$ prove (4).

### Four sets of labels

The conditional fourth moment of the score for $H$ is the average of products of four values on independently chosen label tuples, sharing $A$. The probability that the full $4t$ labels have rank deficiency at least $j$ modulo $kx$, for $j=1,2$, is at most
$$
                      O_q(q^{-j(n-1-4t)}).
$$
Indeed before conditioning on independence in each tuple, union bound over $j$ independent relations on the columns. The conditioning costs a bounded factor. Full rank gives independent matrix tuples and mean zero. Deficiency at least two costs at most sixteen times its probability.

In deficiency one write the unique relation up to scaling as
$$
                  \sum_{i=1}^4\sum_{j=1}^t a_{ij} y_{ij}=b x .
$$
If any row $a_i$ is zero, that matrix tuple is independent of all the others and contributes zero in expectation. Otherwise the matrices are uniform subject to the corresponding relation with right side $bM$, by extending independent labels to a basis. Character orthogonality on this one matrix equation bounds the absolute product expectation by
$$
           \sum_{B}\prod_{i=1}^4 \big|\widehat H(a_{i1}B,\ldots,a_{it}B)\big|.
$$
There is no normalization loss since the probability of the equation for independent matrices equals the reciprocal of the number of characters. Use (4) on two factors and Cauchy–Schwarz with Parseval on the rest, noting that $B\mapsto a_i B$ is injective. This gives $O_q(q^{-(n-c)})$.

Combining the cases bounds the conditional fourth moment by $q^{-2n+o(n)}$. A union bound with threshold $q^{-n/6}/2$ over fewer than $q^n$ labels and $q^{o(n)}$ tests costs $q^{-n/3+o(n)}$. Together with the conditional-mean estimate this proves Theorem 2. $\square$

### Seeing the thin selection with a short test

The qualification property of Theorem 1 can itself be predicted with constant gap using $t=2h^2=o(n)$ labels. For a permitted corank take the span of the $P_M(N_i)$ and apply the same codimension-one and witness-rank conditions to it. With independent uniform labels the span equals $L_x$ except with probability at most $q^{h^2-t}$, by a union bound over nonzero functionals on $L_x$. Conditioning on independence modulo the point adds at most $O_q(q^{t-n})$. This works on every input. Given a point, testing all basis labels directly is deterministic and exact.

## Scalar automorphisms

For completeness the probability of any nonscalar automorphism is $q^{-\Omega(n^2)}$. Write the action on the tensor product as three invertible factors, using dual actions where appropriate. For a factor $g$ let $d(g)$ be $n$ minus its largest geometric eigenspace dimension over an algebraic closure. The fixed space for the tensor product has dimension at most $(n-d(g))n^2$. Indeed triangularize the product of the other two factors. In the fixed-vector equations each successive vector in the first factor then has at most $n-d(g)$ degrees of freedom given earlier vectors. Extending scalars does not change the rank of these equations.

If any $d(g)\ge4$, a union bound over at most $q^{3n^2}$ triples costs at most $q^{-n^2}$. If all $d(g)\le3$, for large $n$ each largest eigenspace is unique and its eigenvalue lies in $k$ by Frobenius. The factor is scalar plus a matrix of rank at most three, giving at most $q^{6n+1}$ choices by factorization. If any factor is nonscalar, the triple fixes a uniform tensor with probability at most $q^{-n^2}$. This proves the claim. On a nonzero cube the scalar automorphisms are exactly triples of scalars of product one. Thus the intrinsic point rule and local score conclusions hold jointly with this rigidity.
