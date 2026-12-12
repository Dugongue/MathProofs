# The empirical trace-hull law of a random tensor and polynomial-cost pointed records

## 1. Statement

Write $k=\mathbb F_q$, $V=M_n(k)$, $N=n^2$, and let $A\colon k^n\to V$ be a uniform linear map. There are $M=(q^n-1)/(q-1)$ projective directions. At a direction $[x]$ with invertible slice, take
$$
 S_x=A(x)^{-1}A(k^n),\qquad H_x=S_x\cap S_x^\perp
$$
using $\langle U,V'\rangle=\operatorname{tr}(UV')$. We study the empirical distribution over the directions of a **single** random tensor. Give singular directions the symbol $\bot$ and invertible directions the value $\dim H_x$.

Put
$$
 \gamma_q=\prod_{i\ge1}(1-q^{-i}),\qquad
 \alpha_q=\prod_{i\ge1,\ i\ {\rm odd}}(1-q^{-i}).
$$
Define $\mu_q(\bot)=1-\gamma_q$ and, for $j\ge0$,
$$
 \mu_q(j)=\frac{\gamma_q\alpha_q}{\prod_{i=1}^j(1-q^{-i})}
 \begin{cases}
 q^{-j(j+1)/2}&q\text{ odd},\\
 q^{-j(j-1)/2}&q\text{ even and }j\text{ even},\\
 0&q\text{ even and }j\text{ odd}.
 \end{cases}
$$

**Theorem 1.** For every $0<\delta<1$, the probability that the empirical distribution has total variation distance greater than $\delta$ from $\mu_q$ is at most
$$
 O\big((n+1)^2\delta^{-2}q^{-n+O(1)}\big).
$$
Furthermore the fraction having a successful **single-pair** pointed record as defined in §4 differs from $\gamma_q\alpha_q$ by at most $\delta$, with the same exceptional probability. In particular a positive absolute fraction of the directions work except on $q^{-n+O(1)}$ of the tensors. The constants are uniform in $q$.

**Theorem 2.** The single-pair record is deterministic and costs $\operatorname{poly}(n,\log q)$ per direction. On a fraction at least $1-q^{-n+O(1)}$ of source tensors, against every target, randomized ordinary and special-linear isomorphism testing takes
$$
 O\big(\sqrt M\operatorname{poly}(n,\log q)\big)
$$
time at constant error, with no false positives. Ordinary witnesses are recovered in the same bound. For special-linear witnesses one can also use expected polynomial-time root extraction upon a match. On that same source class a single ordinary comparison determines the entire transporter up to the two free scalars.

These are consequences and refinements of the [pointed recovery construction](../TensorSearchAndDeterminants/AverageRecovery.md). Compared to using all invertible directions, the single-pair rule declines on more directions, but eliminates the subexponential per-direction cost. The proof uses a two-direction Gram estimate, since a one-direction probability alone does not imply an empirical law. The square-root algorithm still has an exponent linear in $n$ in [Li, Li, Qiao, Tao and Wang, Problem 1.5](https://arxiv.org/pdf/2604.00591#page=14).

## 2. The joint Gram estimate

Fix distinct projective directions represented by $x,y$, and condition on both slices being invertible. In a basis beginning with $x,y$, multiply all matrices by $A(x)^{-1}$ on the left. The resulting list is
$$
 I,\ D,\ Y_1,\ldots,Y_s,\qquad s=n-2,
$$
where $D$ is uniform invertible and the $Y_i$ are independent uniform matrices, independent of $D$. For the second direction the list is $I,D^{-1},D^{-1}Y_1,\ldots,D^{-1}Y_s$ after switching the first two positions. We compare the two Gram matrices in these respective bases. Linear dependence of the original list can be set aside at cost $O(q^{n-N})$ conditional on the two invertibilities, by a union bound before conditioning and the positive absolute probability of the conditioning.

Except with probability $O(q^{-n+O(1)})$, both of the following properties hold.

1. $I,D,D^{-1},D^{-2}$ are independent. Otherwise the minimal polynomial has degree at most three. For an unrestricted uniform matrix, follow a fixed nonzero vector through successive powers. While the exposed vectors are independent the next image is uniform. A first dependence by step three costs at most $\sum_{i=1}^3 q^{i-n}$. Conditioning on invertibility costs at most four.
2. The largest geometric eigenspace of $D$ has dimension at most $3n/4$. A larger eigenspace forces its eigenvalue to be rational by Frobenius. The difference from a scalar matrix then has rank at most $n/4$, and factoring through this dimension bounds the number of such matrices by $q^{1+N/2}$.

**Claim.** Given any such $D$, the remaining free Gram entries in the two lists have jointly uniform probabilities up to a relative error $q^{-\Omega(n^2)}$. The free entries are all entries meeting the last $s$ coordinates in the upper triangles, omitting diagonals in characteristic two. In that characteristic $\operatorname{tr}(Z^2)=(\operatorname{tr}Z)^2$, so the first row determines the diagonal.

**Proof.** For each $Y_i$ the four linear conditions use the trace functionals with matrices $I,D,D^{-1},D^{-2}$, independent by the first property. Expand the point probability by additive characters. The polar form of the quadratic part in trace coordinates has matrix
$$
 \Gamma\otimes I_V+\Delta\otimes T,\qquad
 T(Y)=D^{-1}YD^{-1},
$$
with independent symmetric coefficient matrices $\Gamma,\Delta$ (zero diagonal in characteristic two). Indeed $\operatorname{tr}(D^{-1}Y_iD^{-1}Y_j)$ is symmetric in $i,j$. Diagonal quadratic coefficients are doubled only in odd characteristic and all coefficient parametrizations are injective.

Every eigenspace of $T$ has dimension at most $3N/4$. Triangularize the right multiplication factor over the algebraic closure, then solve the column equations one at a time. Each new column has at most $3n/4$ free dimensions by the second property, since all diagonal multipliers are nonzero. The same argument applies to $T^{-1}$.

If $r=\max(\operatorname{rank}\Gamma,\operatorname{rank}\Delta)>0$, the polar rank is at least $rN/4$. Indeed if $\Delta$ has rank $r$, restrict to row and column positions giving an invertible minor of this size. Multiply by its inverse on the left and triangularize the resulting $\Gamma$ block by similarity. Each diagonal block of the full operator is $T$ plus a scalar, of rank at least $N/4$. A block triangular matrix has rank at least the sum of its diagonal block ranks, by taking suitable minors. If $\Gamma$ has larger rank multiply by the inverse of $T$ in the matrix component and exchange roles.

The normalized character sum of any quadratic phase of polar rank $R$ is bounded by $q^{-R/2}$ by squaring its modulus and averaging differences over shifts. This holds also in characteristic two, since only shifts in the polar radical can survive. There are at most $q^{4sr}$ pairs of coefficient matrices of ranks at most $r$ by rectangular factorizations. The sum of the nonzero quadratic contributions relative to uniformity is bounded by
$$
 q^{4s}\sum_{r=1}^s q^{4sr-rN/8}=q^{-\Omega(n^2)}.
$$
Pure linear terms contribute exactly the uniform main term by independence. This proves the claim. $\square$

## 3. Completion and the empirical law

A uniform symmetric matrix of size $d$ in odd characteristic is nonsingular with probability
$$
 s_d=\prod_{1\le i\le d,\ i\ \mathrm{odd}}(1-q^{-i}).
$$
For a uniform alternating matrix in even size $d$ the probability is the same product. For the symmetric case expose the top left entry. If nonzero, Schur complementation leaves a uniform symmetric matrix of size $d-1$. If zero but the rest of its row is nonzero, put the row into coordinate form by a basis change and split off the first two coordinates, leaving a uniform matrix of size $d-2$. Thus the recurrence is
$$
 s_d=(1-q^{-1})s_{d-1}+q^{-1}(1-q^{1-d})s_{d-2}
$$
with $s_0=1,s_1=1-q^{-1}$, giving the stated product. The alternating case uses only the second split, with probability $1-q^{1-d}$.

To count nullity $j$ choose the kernel and a nonsingular form on the quotient. Writing $\sigma=1$ for symmetric and $-1$ for alternating, this yields
$$
 q^{-j(j+\sigma)/2}
 \frac{\prod_{i=0}^{j-1}(1-q^{i-d})}{\prod_{i=1}^j(1-q^{-i})}\,s_{d-j}
$$
for allowed $j\le d$ (only even $j$ in the alternating case of even size). This follows by expanding the Gaussian binomial coefficient counting the kernel choices. These finite laws differ from the corresponding conditional limit $\mu_q(j)/\gamma_q$ by total variation $O(q^{-d+O(1)})$. Indeed the numerator product and the nonsingularity probability differ from their limiting values by $O(q^{j-d})$. Sum after multiplying by $4q^{-j(j+\sigma)/2}$ and include the smaller omitted tail. This proves normalization as well. See also [Fulman and Goldstein on finite-field rank distributions](https://arxiv.org/abs/1211.0504).

In the joint estimate each upper-left two-square block is fixed. The following observation shows why that conditioning causes little loss. In a uniform symmetric or alternating completion of a fixed principal block of size at most two, put the block into a nonsingular part and a radical of dimension $u$. Eliminate the nonsingular part. The $u$ rows into the free coordinates are uniform, and the remaining square block is still uniform by translation. With failure probability at most $q^{-n+O(1)}$ those rows have full rank. By changing basis on the free coordinates make them $[I_u\ 0]$ and split off the radical and its partners. The untouched square block gives exactly the nullity and is uniform. Indeed the eliminated block has shape
$$
 \begin{pmatrix}0&I_u\\ \pm I_u&B\end{pmatrix}
$$
whose inverse has zero lower right block, so the last Schur correction vanishes. The final dimension is $n-O(1)$.

For even characteristic write $G$ for a Gram matrix, $e$ its first coordinate vector and $u=Ge$. Then $G+uu^t$ is alternating. For even $n$, $e^tu=0$ and $G+uu^t=G(I+eu^t)$ has the same nullity as $G$. Its upper-left two-square block is fixed, and its remaining upper off-diagonal entries are uniform because the first row remains unchanged and the rest undergo a translation given that row. For odd $n$, $G_{11}=1$ and the Schur complement of that entry is alternating of even size $n-1$. Conditional on the first row its upper off-diagonal entries are freely uniform, again by translation. Thus in both cases the conditional limit law is the even-size alternating one. In odd characteristic the symmetric completion argument already applies directly.

It follows that, conditional on both slices invertible, the joint nullity law differs in total variation from two independent copies of the conditional limit by $O(q^{-n+O(1)})$. For a single invertible direction the same marginal estimate follows by applying the one-list argument with only the identity fixed. In detail the linear data are now just $n-1$ traces and the quadratic polar rank is $N\operatorname{rank}\Gamma$, so the Fourier proof is unchanged. The first principal block has size one. The probability of invertibility is $\prod_{i=1}^n(1-q^{-i})=\gamma_q+O(q^{-n})$. Since distinct directions give independent raw slices, the split cases with just one invertible slice follow by subtracting the joint invertible probabilities from their marginals. This proves pairwise approximation by $\mu_q\otimes\mu_q$ including the symbol $\bot$.

For each of the $n+2$ empirical bins the mean error is $O(q^{-n+O(1)})$ and its variance is at most $M^{-1}+O(q^{-n+O(1)})$ by the pair estimate. Cauchy–Schwarz and Markov applied to the squared total variation, including the deterministic tail for $j>n$, prove the first assertion.

## 4. The single pair

For injective $A$ at an invertible direction with $H_x=0$ choose a basis $A_0=I,A_1,\ldots,A_{n-1}$ of $S_x$, write $G$ for its Gram matrix and set
$$
 C=\sum_{ij}(G^{-1})_{ij}A_iA_j,\qquad
 X\in S_x,\qquad C-X\in S_x^\perp.
$$
The inverse Gram formula is basis independent and the projection $X$ is unique. Require $C,X$ to generate $V$ as a unital associative algebra. All other directions are declined.

Here is a proof that the single-direction probability of invertibility and zero hull but failure of this test is $q^{-n+O(1)}$. We give the estimate explicitly because a loss in the exponent per direction would change the empirical exceptional set.

Conditional on the anchor, the other $n-1$ matrices are independent uniform. For $s=n-1$ or $n-2$ uniform matrices $Y_i$ we use the following point bound. Specify $b\le3n$ independent linear data, $g(s)=\binom{s}{2}+\epsilon s$ Gram data on the $Y_i$ ($\epsilon=1$ for odd characteristic, zero otherwise), and one matrix
$$
 Z=\sum_{ij}L_{ij}Y_iY_j+\text{affine linear terms}
$$
with fixed symmetric $L$ of rank at least $s-2$. The probability is at most $2q^{-b-g(s)-N+1}$ for large $n$. To see this, the polar operator in the proof of §2 becomes $\Gamma\otimes I_V+L\otimes T_D$, with $D$ now any matrix Fourier frequency and $T_D(Y)=DY+YD$. If the largest geometric eigenspace of $D$ has dimension $n-a$, solving successively by columns as before bounds every eigenspace of $T_D$ by $n(n-a)$. Therefore the polar rank is at least $(s-2)na$. For $a\ge n/2$ this beats even $q^{N+s^2+b}$ frequencies.

Otherwise the eigenvalue $\lambda$ giving that large eigenspace is rational. There are at most $q^{1+2na}$ choices of $D$. On the outer products of right and left $\lambda$-eigenvectors $T_D$ acts by $2\lambda$. Thus there is also a rank lower bound $(n-a)^2u$ for $u=\operatorname{rank}(\Gamma+2\lambda L)$, with at most $q^{2su}$ choices of $\Gamma$ for each $u$. The two bounds averaged give total nonexceptional contribution at most
$$
 \sum_{a<n/2,\ a+u>0}
 q^{b+1+2na+2su-((s-2)na+(n-a)^2u)/4}
 =q^{-\Omega(n^2)}.
$$
For each of at most $q$ exceptional pairs $a=u=0$, summing the linear frequencies first imposes the linear data with factor $q^b$, exactly compensated by their probability. This proves the bound including characteristic two.

There are at most $q^{m_0}$ possible Gram matrices with $m_0=n-1+g(n-1)$. For fixed invertible $G$ the remaining principal block of $G^{-1}$ after deleting $i$ rows and matching columns has rank at least $n-2i$. With $i=1$ the point bound shows scalar $C$ has total probability at most $2q^{2-N}$. For nonscalar $C$ and scalar $X=\lambda I$ the projection requires $n-1$ further independent linear equations using $C$. Summing over $G,C,\lambda$ gives at most $2q^{-n+3}$.

For each of at most $q^n$ coefficient lists for a nonscalar $X$, change the list basis keeping $I$ first and putting $X$ second. Then $X$ and the remaining $s=n-2$ matrices are still freely uniform. Given $X$, fix the new $G$ and $C$. If $I,X,C$ are independent, the remaining matrices must satisfy $3s$ linear data from pairing against them, since the projection fixes the third set in terms of the second. Together with the Gram and contraction data this costs at most $2q^{-3s-g(s)-N+1}$. Since $3s+g(s)=m_0+n-3-\epsilon$, the total weight for nongenerating pairs is at most $2q^{4+\epsilon}$ times their probability under independent uniform $C,X$. Dependent triples cost $q^{-N+O(n)}$ since only $q^2$ choices of $C$ remain per $X$ and the bound loses just $s$ linear tests.

Finally two uniform matrices preserve a common nontrivial proper subspace with probability at most $4\sum_{j=1}^{n-1}q^{-j(n-j)}=O(q^{1-n})$. If irreducible and nongenerating, the commutant contains a nonscalar by the density theorem. Indeed otherwise the module generated by the tuple of basis vectors in a direct sum of $n$ copies would equal the entire sum, since a proper submodule is killed by a nonzero module map to the simple natural module, contradicting independence. A nonscalar in the division commutant generates a field of degree $j\ge2$ dividing $n$. Such fields are conjugate, numbering at most $4q^{N-N/j}$ by the invertible centralizer. A fixed one commutes with the pair with probability $q^{-2(N-N/j)}$. Summing proves the needed estimate. The expected fraction lost from bin zero is therefore $q^{-n+O(1)}$. Markov's inequality and §3 give Theorem 1.

## 5. Rigid sources and recovery

We include a short estimate for the stabilizer modulo scalars. Let a triple of invertible matrices act in three natural modes, with duals absorbed by inverse transposes as necessary. If $a$ is the maximum defect of their largest geometric eigenspaces, the dimension of the fixed space on tensors is at most $(n-a)n^2$. Triangularize both other factors and solve the fixed-point equations block by block. The chance of fixing a uniform tensor is thus at most $q^{-an^2}$. For $a\ge n/2$ sum over all $q^{3n^2}$ possible triples. For $0<a<n/2$ sum over at most $q^{3+6na}$ possible triples for that $a$, by factoring differences from rational scalars. The total is $q^{-\Omega(n^2)}$. Scalar triples with wrong product fix only the zero tensor. Thus except with this probability the only symmetries are the scalar triples of product one.

The record of an accepted point uses an ordered basis of words in $C,X$, starting at $I$ and processing retained words in queue order by right multiplication by $C$ and then $X$. Retain exactly independent words, obtaining a basis since the final span is stable under both right multiplications. Record their two matrices in this basis and the reduced row echelon coordinates of $S_x$ in it. Keep the actual basis separately. This takes polynomial time in $n,\log q$ in standard finite-field coordinates.

For two pencils we use $P A(w)=B(hw)Q$. If $h$ sends $[x]$ to $[y]$, then $Q$ conjugates $S_x$ to $S_y$ by the anchor equation, and carries the ordered pairs and word bases exactly. Conversely equal records give an algebra isomorphism by matching word bases. Indeed the resulting linear map sends the identity to the identity and intertwines right multiplication by the generators, hence by all words. It carries the recorded spaces onto each other. For the images $F_{ij}$ of the matrix units choose a nonzero $v$ in the image of $F_{11}$. The columns $F_{i1}v$ form an invertible matrix $Q$ by the matrix-unit identities and implement that algebra isomorphism. Set $P=B(y)Q A(x)^{-1}$ and recover $h$ by linear algebra. Injectivity and equality of slice images after transformation guarantee a unique invertible label map. A noninjective input is declined.

For a source with the scalar stabilizer just proved, any one such triple gives the full transporter
$$
                 (abP,\ bQ,\ ah),\qquad a,b\in k^\times .
$$
For a special-linear comparison one tests
$$
 \det P=(\det Q)(\det h),\qquad
 (\det Q)^{-1},(\det h)^{-1}\in (k^\times)^n .
$$
Indeed take $b^n=(\det Q)^{-1}$ and $a^n=(\det h)^{-1}$. Membership uses powering by $(q-1)/\gcd(n,q-1)$ by cyclicity. For witnesses one may factor the corresponding degree-$n$ polynomials by standard [finite-field factorization](https://www.cambridge.org/core/books/abs/modern-computer-algebra/factoring-polynomials-over-finite-fields/388296C7F968BA3486E357464AD106E3) in Las Vegas expected polynomial time. On any input, even outside the source promise, acceptance by these tests gives a genuine comparison.

Finally select independently on each side $\lceil C_0\sqrt M\rceil$ projective directions with replacement for a large absolute constant $C_0$. Use the canonical point encoding whose first nonzero coordinate is one. Uniform samples may be implemented by rejection from binary integers up to the next power of two, using a polynomial cap on retries and returning failure upon hitting a cap. This contributes arbitrarily small error. Sort the accepted records and recover from the first match. On the promised source a fixed positive fraction of points is accepted, since $\gamma_q,\alpha_q>1/4$. With probability tending to one the source sample contains $\Omega(C_0\sqrt M)$ distinct accepted directions by the binomial variance and the bounded expected number of repeated pairs. Under any fixed isomorphism their images are accepted on the other side. Missing all those images has probability at most $\exp(-\Omega(C_0^2))$. This proves Theorem 2. Small bounded cases can be absorbed in the error constants.

In particular the success guarantee concerns every target for each good source, with fresh random samples for each comparison. It does not assert that the same random lists work against all changes of basis. Averaging over changes of basis gives expected intersection size $|L_1||L_2|/M$ for two fixed lists $L_1,L_2$. Thus an algorithm relying only on hitting a prescribed matched point by independent fixed lists still faces a square-root scale.
