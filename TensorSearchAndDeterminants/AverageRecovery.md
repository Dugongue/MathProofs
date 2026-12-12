# Almost every invertible slice admits a complete pointed tensor record

**Research draft.** Let $k=\mathbb F_q$, $V=M_n(k)$ and $N=n^2$. We use $\langle X,Y\rangle=\operatorname{tr}(XY)$. The form is nondegenerate in every characteristic.

**Theorem.** There is a deterministic test on matrix spaces through $I$ which either declines or produces a complete conjugacy record and data to recover a conjugator. On
$$
              S=\langle I,A_1,\ldots,A_{n-1}\rangle
$$
with independent uniform $A_i\in V$, the decline probability is at most $q^{-n+O(\sqrt n)}$. Time on every input is $q^{O(\sqrt n)}\operatorname{poly}(n,\log q)$. The constants are absolute. The test and record are invariant under conjugation. Correctness of a produced record holds against every target.

Consequently take any fixed projective slice direction in a uniform $n\times n\times n$ tensor. **Conditional on invertibility of that slice**, the same failure bound holds for recovering a complete record for the pointed tensor. No distributional hypothesis on the target or on the choice of an isomorphism is needed.

This is a step toward [Li, Li, Qiao, Tao and Wang, Problem 1.5](https://arxiv.org/pdf/2604.00591#page=14). The [earlier pointed method](../AverageSpecialLinearTensorIso/Covariants.md) required a particular sort of nonzero trace hull. Here the zero-hull case has its own intrinsic pair from a quadratic contraction and trace projection. A Fourier estimate makes the error exponentially small in the side dimension. The theorem by itself does not find a matched pair of unmarked slices in subexponential time.

## 1. The record

Reject a dimension mismatch with $n$ by declining. Put $H=S\cap S^\perp$ and $t=\lceil2\sqrt n\rceil$. Decline if $\dim H>t$. In what follows $A_0=I$ and the $A_i$ form any basis with this first member. Put $G_{ij}=\langle A_i,A_j\rangle$.

* For $H=0$, put
$$
              C=\sum_{i,j=0}^{n-1}(G^{-1})_{ij} A_i A_j .
$$
Use as $X$ the unique member of $S$ with $X-C\in S^\perp$. This contraction is independent of the basis by the inverse Gram transformation law.
* For $1\le\dim H\le t$, take every $C\in H$ independent of $I$. For each polynomial $f$ of degree at most $t+2$, put $D=f(C)$ and use every $X\in S$ satisfying $X-D\in S^\perp$. These equations are linear for fixed $D$, and the solution set is empty or a coset of $H$.

Keep pairs generating $V$ as a unital algebra. If there are none, decline. For each pair construct an ordered basis of words by starting with $I$ and processing retained words in queue order, right multiplying by $C,X$ in order and retaining exactly the linearly independent outputs. Record the two right multiplication matrices and the reduced echelon coordinates of $S$ in this basis. Minimize lexicographically with a fixed field encoding and store the corresponding basis separately.

All choices defining the family are intrinsic. Equal records give a linear bijection between the matrix algebras taking the identity to the identity and intertwining both right multiplications. Applying it to words shows it is an algebra isomorphism carrying one space onto the other. For the images $F_{ij}$ of the matrix units, take a nonzero $v\in\operatorname{im}F_{11}$. The vectors $F_{i1}v$ are a basis, by applying $F_{1j}$, and the matrix of those columns implements the isomorphism by conjugation. Thus the record is complete. The stated time follows directly from the caps.

## 2. A joint estimate for a Gram matrix and a quadratic contraction

Write $\epsilon=1$ in odd characteristic and $0$ in characteristic two. For $s=n-O(1)$ take $s$ independent uniform matrices $Y_i$. Impose any values on the following data, with $b\le3n$ linear conditions in item 1.

1. For each $i$, any independent linear functionals of $Y_i$. Write $b$ for the sum of their numbers and assume $b=O(n)$.
2. All off-diagonal $\operatorname{tr}(Y_i Y_j)$, $i<j$, and in odd characteristic also the diagonal. The number of these conditions is $g(s)=\binom s2+\epsilon s$.
3. Optionally, one matrix
$$
            Z=\sum_{i,j=1}^s L_{ij}Y_iY_j+\text{affine linear terms}
$$
for a fixed symmetric matrix $L$ of rank at least $s-2$.

With the third item, the point probability is at most
$$
                q^{-b-g(s)-N+1}(1+q^{-\Omega(n^2)}).
$$
Without the third item the corresponding bound is $q^{-b-g(s)}(1+q^{-\Omega(n^2)})$.

**Proof.** Expand the constraints using a fixed nontrivial additive character. For any quadratic phase of polar rank $r$ its normalized sum has absolute value at most $q^{-r/2}$ by differencing. Under the trace identification the polar matrix of a Fourier combination of items 2 and 3 is
$$
            \Gamma\otimes I_V+ L\otimes T_D,\qquad
            T_D(Y)=DY+YD .
$$
Here $D$ is arbitrary, and $\Gamma$ ranges injectively over symmetric matrices in odd characteristic and symmetric matrices with zero diagonal in characteristic two. In particular, no division by two in characteristic two occurs.

Let $a$ be the defect of a largest geometric eigenspace of $D$, meaning its largest dimension is $n-a$. Each eigenspace of $T_D$ has dimension at most $n(n-a)$. Triangularize the right multiplication factor over the algebraic closure, then solve column by column, with kernel dimension at most $n-a$ at each step. Restricting the polar matrix to a nonsingular row and column minor of $L$, multiplying on the left by the inverse of that minor and triangularizing the transformed $\Gamma$ minor gives
$$
                     r\ge(s-2)na .
$$
These ranks can be taken over the algebraic closure. For $a\ge n/2$ this beats the sum over all $q^{N+s^2}$ possible $D,\Gamma$ by a cubic exponent.

If $a<n/2$, the eigenvalue $\lambda$ with the largest eigenspace is rational since Frobenius cannot produce another such eigenspace. There are at most $q^{1+2na}$ choices of $D$ by factoring $D-\lambda I$ through dimension $a$. Put $u=\operatorname{rank}(\Gamma+2\lambda L)$. On the tensor product of the left and right $\lambda$-eigenspaces, $T_D$ acts by $2\lambda$, giving $r\ge(n-a)^2u$. There are at most $q^{2su}$ choices of $\Gamma$ for this $u$. Using half the sum of the two rank lower bounds shows that
$$
      \sum_{a+u>0,\ a<n/2}q^{1+2na+2su-\big((s-2)na+(n-a)^2u\big)/4}
                      \le q^{-\Omega(n^2)} .
$$
The omitted $a=u=0$ terms number at most $q$. Without item 3 take $D=0$ and only one omitted term.

For each fixed pair of quadratic coefficients the sum of the Fourier terms over all item 1 coefficients has absolute value at most one. Indeed treat these coefficients as frequencies of the joint linear data. Summing the characters first imposes the prescribed linear data with multiplier $q^b$, exactly canceled by their probability $q^{-b}$. For nonexceptional terms a second bound is $q^b q^{-r/2}$. We use the estimate with $b=O(n)$ throughout, so the exponentially small error survives. More precisely, the displayed point bounds hold for **$b=O(n)$**, which suffices below. Dividing by the number of joint frequencies proves the estimates in this range. $\square$

## 3. Two elementary estimates

For independent uniform matrices $C,X\in V$,
$$
          \Pr[k[C,X]\ne V]\le q^{-n+O(\log_q n+1)} ,
$$
where $k[C,X]$ denotes the possibly noncommutative unital algebra. Indeed the probability of a common invariant proper nonzero $k$-space is at most
$$
             4\sum_{j=1}^{n-1}q^{-j(n-j)}
$$
by counting subspaces, using the usual Gaussian product and $\prod_{i\ge1}(1-2^{-i})>1/4$. On the irreducible locus a proper algebra has a nonscalar commutant by density. For a short verification, if the commutant is scalar, a submodule of a direct sum of copies of the simple natural module which is proper lies in the kernel of a nonzero map to the natural module, by semisimplicity of that direct sum. Apply this to the cyclic submodule generated by a tuple of basis vectors. A nonzero map would give a nontrivial scalar linear relation among those vectors. Thus the algebra realizes arbitrary images of a basis.

A nonscalar commuting matrix generates a field of degree $j\ge2$ because its algebra lies in the division ring of module endomorphisms. Necessarily $j\mid n$. All such fields of degree $j$ are conjugate by choosing bases over the field, and their number is at most $4q^{N-N/j}$ by the centralizer $\mathrm{GL}_{n/j}(q^j)$. A fixed field commutes with the pair with probability $q^{-2(N-N/j)}$. Summing proves the estimate.

For a uniform $C$ the probability that its minimal polynomial has degree at most $t+2$ is at most $q^{-n+t+O(1)}$ for sufficiently large $n$. Follow the images of any fixed nonzero vector under successive powers. As long as the orbit vectors are independent, the next image is uniform by exposing the map only on the preceding vectors. A first dependence at step $j$ costs at most $q^{j-n}$. Sum through $t+2$.

## 4. Zero hull

The probability of linear dependence of the original list is at most $q^{n-N}$. For its Gram matrix the number of freely specified entries is at most
$$
                  m_0=n-1+g(n-1).
$$
Indeed $G_{00}=n$ in $k$, and in characteristic two, $\operatorname{tr}(Y^2)=(\operatorname{tr}Y)^2$, so the first row determines the diagonal.

We bound the event of failure with invertible Gram matrix. For each possible numerical invertible $G$ impose its entries, treating its inverse as a constant in the formula for $C$. First dispose of scalar $C$. For fixed $G$ and a specified $C$ the point bound in §2 is at most $2q^{-m_0-N+1}$. The remaining principal block of $G^{-1}$ after dropping row and column zero has rank at least $n-2$. Summing over $G$ and $q$ scalars gives a negligible contribution.

Suppose next that $C$ is nonscalar but $X=\alpha I$. The projection equations require $\operatorname{tr}(C A_i)=\alpha\operatorname{tr}(A_i)$ for every $i$. For fixed $G,C,\alpha$ these supply $n-1$ additional independent linear data in §2, since $I,C$ are independent. Summing over all choices gives at most $2q^{-n+3}$.

In the remaining case fix a coefficient vector $b$ independent of the first basis vector with $X=\sum b_i A_i$. Change the coefficient basis to put $I,X$ first, extending arbitrarily by a rule depending only on $b$. The last $n-1$ draws are again independent uniform matrices, possibly translated by constants. The inverse Gram contraction uses the same formula in the new basis. For each $b$, sum over the at most $q^{m_0}$ possible new Gram matrices, and over the numerical matrix $C$. Expose the uniform $X$ first. Let $s=n-2$ and denote the remaining draws by $Y_i$.

When $I,X,C$ are independent, fixing $G,C$ and requiring the projection equations imposes the linear data from $I,X,C$ on every $Y_i$. Indeed $\langle C,Y_i\rangle=\langle X,Y_i\rangle$ and the latter is already specified. The rank of the remaining block of $G^{-1}$ is at least $n-4=s-2$. The conditional probability is at most
$$
                 2q^{-3s-g(s)-N+1}.
$$
Restrictions involving only $I,X,C$ may be dropped for this upper bound. Since $3s+g(s)=m_0+n-3-\epsilon$, the sum over $q^n$ choices of $b$, all Gram matrices, and all **nongenerating** pairs $C,X$ with weight $q^{-N}$ for $X$ is at most
$$
                 2q^{4+\epsilon}\Pr_{C,X\ {\rm uniform}}[k[C,X]\ne V].
$$
For dependent triples with $I,X$ independent, $C$ ranges over at most $q^2$ choices per $X$. Discard its linear tests and use $2s$ instead of $3s$ in the last bound. The total is at most $q^{-N+O(n)}$. This finishes the zero-hull estimate.

## 5. Nonzero hull

If $I\in H$, the first row must vanish, of probability at most $q^{-(n-1)}$. Otherwise a radical subspace of dimension at least $t$ gives a $t$-space of coefficient vectors disjoint from the first coordinate line. For each such space, put its basis immediately after $I$. The Gram conditions include $t$ trace equations, $\binom t2$ pairwise equations, and $t(n-1-t)$ pairings with the remaining draws. In odd characteristic all other diagonal and off-diagonal values in §2 can be summed out. The same applies in even characteristic without the diagonal. Thus a union bound over at most $4q^{t(n-t)}$ subspaces gives at most $8q^{-\binom t2}$.

It remains to treat $1\le\dim H\le t$ with $I\notin H$. Union bound over at most $q^n$ coefficient vectors for a nonzero member $C$ of the hull, putting that member second after $I$. Again $C$ is uniform, followed by $n-2$ independent draws $Y_i$. Given $C\ne0$, membership in the hull requires all $Y_i\in C^\perp$, costing $q^{-(n-2)}$. Dropping the two tests on $I,C$ gives an upper bound. Thus after the union bound the cost of this conditioning is a factor at most $q^2$, and we can discard matrices of minimal polynomial degree at most $t+2$ using §3.

For every remaining $C$, the powers through $C^{t+2}$ including $I$ are independent. Their span intersects $H^\perp$ in dimension at least three. There is therefore a $D=f(C)$ independent of $I,C$ and orthogonal to $H$. It has a projection solution $X$ since the image of the trace pairing on $S$ equals the annihilator of $H$ in $S^*$. We estimate the risk of a bad solution by a union bound over all $q^{t+3}$ polynomials, retaining only independence of $I,C,D$. This allows the choice of $D$ to depend arbitrarily on the sampled space.

For fixed $C,D$, work with the independent uniform draws in $C^\perp$ just described. A solution $X\in\langle I,C\rangle$ has probability at most $q^2 q^{-(n-2)}$ by the pairing conditions with the draws, since $D-X$ does not belong to $kC$. For any other coefficient vector of $X$, change the remaining basis to put $X$ third. In doing this calculation we may restrict to $C$ satisfying the two retained-vector conditions $\langle C,I\rangle=\langle C,C\rangle=0$, which hold on the event being bounded. Then $X$ is uniform in $C^\perp$, and the last $n-3$ variables are independent uniform in that same space. If $X-D\in kC$ the probability is at most $q^{2-N}$ for this coefficient vector. Otherwise the projection tests against the last $n-3$ draws cost exactly $q^{-(n-3)}$. The probability of nongeneration for uniform $X\in C^\perp$ is at most $q$ times that for uniform $X\in V$ at this $C$.

Summing over at most $q^n$ vectors and averaging over the original unrestricted uniform $C$ now gives the pair bound of §3 with factor at most $q^4$, plus the exceptional terms above. Including the $q^2$ conditioning factor and polynomial choices still gives $q^{-n+O(\sqrt n)}$. The projection solutions actually tried by the algorithm number at most $q^t$ per polynomial. This proves the theorem.

## 6. Pointed recovery with determinants

Write a tensor as a pencil $A:k^n\to V$. At an invertible projective direction $[x]$ take $S_x=A(x)^{-1}A(k^n)$. This is independent of the representative. Conditional on any specified invertible value at $x$, extending $x$ to a fixed basis and normalizing gives exactly the distribution of the theorem.

For two injective pencils use the convention $P A(w)=B(h w)Q$. If $h x$ is proportional to $y$, division by the anchor equation shows that $Q$ conjugates the two normalized spaces. Conversely a conjugator $Q$ from the first to the second gives $P=B(y)Q A(x)^{-1}$, and the equation determines $h$ by linear algebra since it induces a bijection of the slice spaces. This gives an exact pointed witness whenever the records agree. A noninjective pencil cannot match an accepted pencil.

For specified determinants, keep **every** generating ordered pair and word basis, including ties. The entire list, viewed as a set, is conjugation equivariant. In particular a given transporter sends each such basis exactly to one on the other side. For a fixed matching of bases the induced algebra isomorphism is unique, so the conjugator $Q$ is unique up to scalar by the commutant of the full matrix algebra. All triples for this basis matching therefore have the form
$$
                 (abP,bQ,ah),\qquad a,b\in k^\times,
$$
where the third entry is the pencil label map. This accounts for both the projective anchor choice and the nonunique implementer of conjugation. Enumerating these scalars and matching basis pairs recovers every possible determinant triple. In particular the list size remains $q^{O(\sqrt n)}$.

One can also attach determinant data to the lists before comparing them. For each ordinary word record, pick any one occurrence among the two lists as reference. Compute one triple from the reference to each occurrence using the preceding construction. Label the occurrence by the coset of its determinant triple modulo
$$
                    \{((ab)^n,b^n,a^n):a,b\in k^\times\}.
$$
This coset is independent of all witness choices, and equal cosets for two occurrences are equivalent to a determinant-one transport matching the bases. Indeed compose one reference map with the inverse of the other and adjust by the displayed scalars. A change of reference merely translates all cosets together. Thus even in a pooled list over many projective directions one can process a whole equal-record class with one recovery per occurrence and sorting, without testing all pairs. No stabilizer assumption is needed.

## 7. Simultaneous coverage

For any preassigned set of $L$ projective directions, except on a set of source tensors of probability at most
$$
                         Lq^{-n+O(\sqrt n)},
$$
**every invertible direction on the list** has a record. No independence of the list entries is used. In particular this holds simultaneously on any fixed subspace of dimension $n/2+o(n)$ with failure at most $q^{-n/2+o(n)}$. On a full pencil the expected number of missed invertible directions is at most $q^{O(\sqrt n)}$. The number of invertible directions itself is concentrated since any two distinct projective directions give independent slices. Its expectation is at least one quarter of the total. By the variance bound and Markov's inequality, a constant fraction of all directions have records except with probability $q^{-n+O(\sqrt n)}$.

This gives an oracle-free randomized comparison in $q^{n/2+O(\sqrt n)}$ time on that source class against every target. Sample a sufficiently large constant times the square root of the number of projective directions on each side and sort the accepted records with the appropriate determinant labels. On an isomorphic pair a fixed transporter of the required type identifies the sets of directions. With probability tending to one the source sample contains a constant fraction of its length in distinct accepted directions, by binomial variance and the bounded expected number of repeated pairs. The chance of missing all their images on the target side is then at most the exponential of a negative constant times the square of the sampling multiplier. This gives any desired constant success probability. There are no false positives since a match gives a witness.
