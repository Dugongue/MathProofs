# Removing the parity conditions by a cubic partial trace

Let $k=\mathbb F_q$ be any fixed finite field. Consider tensors in $X\otimes Z\otimes Y$ with independent general linear changes $(g,h,f)$, where
$$
         \dim X=n,\qquad \dim Z=a,\qquad \dim Y=a(n\pm1)/2 .
 \tag{1}
$$
Assume integrality and $a\ge8n^6$.

**Theorem.** There is a deterministic, always correct algorithm which returns witnesses and exact counts for every prescribed joint determinant triple. It uses **no TI oracle**. For independent uniform source entries its expected running time is polynomial in the dense input length, uniformly in the target. The target and arbitrary basis changes on both inputs may depend on the source.

This removes the parity and characteristic conditions in [Derivative](Derivative.md) and lowers the sufficient bound on $a$. It gives average polynomial time on (1) for the special-linear question in [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). For context on average-case general linear comparison see [Li, Li, Qiao, Tao and Wang, Section 1.3](https://arxiv.org/pdf/2604.00591#page=8). The problem for independent entries of a large equal-sided cube remains outside the theorem.

The main argument is a result about a random linear operator $R$ on the matrix algebra. It gives a way to use a nonlinear statistic of the random data without having to compute a conditional distribution given that statistic. With high probability **every nonscalar matrix**, even one chosen after revealing all entries of $R$, generates the entire algebra under sums, products and application of $R$. We then produce a nonscalar matrix by taking the partial trace of $R^3$. This contracts three copies of the same tensor. To control the dependence we separate three sets of entries by differencing. Compare the distinction between shared indices and independent copies in [OpenAI, *Arithmetic tensor geometry*, §1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf).

## 1. The operator and its distribution

Put $V=\operatorname{End}(X)$ and $D=n^2$. Let $\Gamma^2 X$ be the subspace of symmetric tensors in $X\otimes X$, including in characteristic two. For $W: \bigwedge^2 X\to X\otimes X$ let $R=R_W:V\to V$ be defined by
$$
       \operatorname{tr}(R(A)B)
           =\langle W,(x\otimes y\mapsto Ax\wedge By)\rangle .
 \tag{2}
$$
The pairing is the trace of the composition. We use the linear space
$$
   \mathcal W=\{W: \operatorname{im}W\subseteq\Gamma^2 X,\ R_W(I)=0\}.
$$
For Sections 2–4 take $W$ uniform in **any fixed affine translate** of $\mathcal W$ in the ambient space of all maps. Under $W\mapsto(g\otimes g)W(\bigwedge^2g)^{-1}$, the corresponding $R$ transforms by conjugation by the operator $A\mapsto gAg^{-1}$.

Here are two facts about the rows of $R$ used in the proof.

1. Suppose $A_0=I,A_1,\ldots,A_l$ are such that every nonzero coefficient combination has matrix rank greater than $2(l+1)$. The list $R(A_1),\ldots,R(A_l)$ is uniform on an affine subspace of $V^l$ of codimension at most $(l+1)^2$. Given the preceding rows, the last is uniform on an affine subspace of codimension at most $l+1$ in $V$.
2. For any fixed nonscalar $A$, the image $R(A)$ is uniform on an affine subspace of codimension at most $2n$.

For the first fact apply the row lemma of [Derivative, Section 3](Derivative.md). Before translation these are the rows of a uniform alternating form on $V$ with identity row zero. The conditional constraints on a new row are its pairings with the preceding arguments including $I$ and itself. For the second fact, every dependence modulo the identity row requires some $C$ with
$$
                       Ax\wedge Bx=x\wedge Cx .
$$
Thus $Bx\in\langle x,Ax\rangle$ whenever $x,Ax$ are independent. The equality holds formally since homogeneous quadratics are detected on basis vectors and pair sums. One can use a basis of such $x$ over the algebraic closure by nonscalarity, giving at most $2n$ dimensions for $B$. A translate only changes the fixed terms in these linear equations.

## 2. A nonscalar seed in arbitrary characteristic

Use the natural identification $V=X\otimes X^*$. Let $U$ be the partial trace of $R^3$ over $X^*$. This is an endomorphism of $X$ which transforms by conjugation by $g$.

**Lemma.** For uniform $W$ as in Section 1,
$$
                         \Pr(U\text{ scalar})\le q^{-\Omega(n^2)} .
 \tag{3}
$$

For the proof write $W^{ij}_{kl}$ for the coefficient of $e_i\otimes e_j$ in $W(e_k\wedge e_l)$. Formula (2) gives $R_{(i,j),(k,l)}=W^{li}_{kj}$ in the matrix unit basis. Hence
$$
               U_{ik}=\sum_{j,a,b,c,d}
                      W^{bi}_{aj}\, W^{da}_{cb}\, W^{jc}_{kd}.
 \tag{4}
$$
Choose disjoint sets $I,K,A,B,C,D'$ of coordinate indices, each of size $s=\lfloor n/7\rfloor$, and a further index $j_0$. We estimate the Fourier coefficients of the $I,K$ rectangle of (4).

Fix any nonzero linear functional of this rectangle and let $P(W)$ denote its value. Choose $i_0\in I$, $k_0\in K$ with coefficient $\lambda\ne0$. Take three independent uniform increments $W_1,W_2,W_3$ supported in the following positions, with symmetry in the upper two indices and alternation in the lower two. In each row of the table the indicated entries are free and independent. All entries outside the required symmetries vanish.

| Increment | Free entries | Index ranges |
| --- | --- | --- |
| $W_1$ | $W_1^{b i_0}{}_{a j_0}$ | $a\in A,\ b\in B$ |
| $W_2$ | $W_2^{d a}{}_{c b}$ | $a\in A,\ b\in B,\ c\in C,\ d\in D'$ |
| $W_3$ | $W_3^{j_0 c}{}_{k_0 d}$ | $c\in C,\ d\in D'$ |

They lie in $\mathcal W$ since each support uses disjoint upper and lower sets. Apply one finite difference in each of these three directions. Each surviving term uses each increment once. Only the order $W_1,W_2,W_3$ is possible, because only the first supplies the external upper index in $I$ and only the last supplies the external lower index in $K$. The internal labels in (4) are then forced into the indicated ranges by the disjointness. The mixed difference is therefore
$$
                         \lambda\, u^t M z ,
$$
with $u,z$ independent uniform vectors of size $s^2$ and $M$ an independent uniform square matrix of that size, from the three rows of the table. In particular there is no factor of $3!$.

For a nontrivial additive character $\psi$ of $k$, three applications of Cauchy–Schwarz give
$$
       |\mathbb E_W\psi(P(W))|^8
                    \le\mathbb E_{u,M,z}\psi(\lambda u^t M z)
                    \le 2q^{-s^2}.
$$
For one application, average first on cosets of the chosen increment subspace and bound the square of the mean by the mean squared absolute value, which introduces one uniform difference. Repeat while retaining the previous increments. For the final inequality average over $M$, giving zero unless $u=0$ or $z=0$. Fourier inversion now bounds the probability of an all-zero rectangle by $q^{-s^2}+(2q^{-s^2})^{1/8}$. This proves (3).

## 3. Large matrix corners

For an idempotent $P$ of rank $m$, write $PVP$ for its full matrix corner. We use two estimates.

**Independent matrices generate a large corner.** With probability at least $1-q^{-4n^2}$ for sufficiently large $n$, the unital algebra generated by 64 independent uniform matrices in $V$ contains $PVP$ for some idempotent of rank $m>3n/4$.

Indeed the probability of a common invariant subspace of dimension $j$ is at most
$$
                  C_q q^{-63j(n-j)},\qquad
                  C_q=\prod_{i\ge1}(1-q^{-i})^{-1},
$$
by counting the subspaces. Excluding $n/8\le j\le7n/8$ leaves a simple factor of dimension $m>3n/4$ in any composition series. Write it as $L/K$ for invariant spaces $K<L$.

Except with the required small probability the image on this factor is the full matrix algebra. Otherwise the commutant of its irreducible action is larger than scalars by the density theorem, or by the independent-vector argument in [Higher, Section 5](Higher.md). A nonscalar commuting operator has no rational eigenvalue, as a nonzero eigenspace would be invariant. Its largest geometric eigenspace has dimension at most $m/2$ by Frobenius. Its commutant then has dimension at most $m^2/2$, by the Jordan block estimate of [Derivative, Section 5](Derivative.md). For fixed $K,L$, conditional on their invariance, the induced matrices are independent uniform on the quotient. Summing over at most $q^{2n^2}$ flags and $q^{m^2}$ possible nonscalar operators is absorbed by $q^{-32m^2}$. These estimates together give the stated bound.

We detail why a full quotient gives an actual corner here. In the generated algebra $\mathcal A$ the ideal killing $K$ maps onto $\operatorname{End}(L/K)$. Otherwise it maps to zero by simplicity, so the action on $K$ alone would have dimension at least $m^2$, impossible since $\dim K<m$. The ideal mapping everything into $L$ likewise maps onto $\operatorname{End}(L/K)$ by using the action on $X/L$. Their product contains an element $B$ killing $K$, mapping $X$ into $L$ and inducing the identity on $L/K$. Then $B^3=B^2$, and $P=B^2$ is an idempotent of rank $m$ since its image projects isomorphically to $L/K$. The induced action gives $P\mathcal A P=PVP$.

**An invariant algebra with a large corner is full.** Except with probability $q^{-\Omega(n^3)}$ for $R$ from Section 1, every unital algebra containing $PVP$ for some $m>3n/4$ and closed under application of $R$ equals $V$.

To prove it, fix $P$ and a proper nonzero subspace $L\le X$. Write $S=\operatorname{im}P$, $l=\dim L$. If every matrix in $R(PVP)$ preserves $L$, then
$$
             b_W(A,u\otimes v)=0\quad
            (A\in PVP,\ u\in L,\ v\in L^\perp)
 \tag{5}
$$
where $u\otimes v$ denotes $x\mapsto v(x)u$, and $b_W$ denotes the pairing (2). We show these equations have rank $\Omega(n^3)$ even on the allowed variations of $W$.

Before imposing the identity row on symmetric outputs, the rank is the dimension of the span of the vector-valued quadratic forms
$$
                      v(x)\lambda(x)\,(z\wedge u),
 \tag{6}
$$
where $z\in S,\ \lambda\in(\ker P)^\perp$. This follows by using $A=z\otimes\lambda$ and evaluating on a pure square in the upper slots. Pure squares span and the quadratic coefficients are detected even in characteristic two.

For $l\le n/2$ fix one nonzero $u\in L$ and restrict $x$ to $S$. There are $m$ independent restricted $\lambda$ and at least $m-l>n/4$ independent restricted $v$. The scalar products span dimension at least $\binom{m-l+1}2$ by taking both factors in a common subspace of dimension at least $m-l$. Independently the wedge factor has dimension at least $m-1$. For $l>n/2$ fix one nonzero $v\in L^\perp$ and use all $x$. Multiplication by $v$ is injective on the $m$-space of $\lambda$ as formal polynomials. The wedge factor contains $\bigwedge^2(S\cap L)$ of dimension $\Omega(n^2)$. In both cases the ranks multiply. Imposing the identity row costs at most $n^2$ dimensions, proving the claim for the affine distribution too.

Sum the resulting $q^{-\Omega(n^3)}$ probability over all $P,L$, at most $q^{2n^2}$ choices. Thus $R(PVP)$ has no proper nonzero common invariant subspace. An algebra as in the assertion is irreducible and contains a rank-one map $u\otimes v$. Left and right multiplication by the algebra spans all rank-one maps since the orbit spans of $u$ and of $v$ under the dual action are full by irreducibility. Hence it is the full algebra.

## 4. Every nonscalar matrix generates under the random operator

**Theorem.** With probability $1-q^{-\Omega(n^2)}$ for $R$ from Section 1, a unital $k$-subalgebra of $V$ stable under $R$ is either contained in $kI$ or equal to $V$.

Call $A$ good in this proof when
$$
         \operatorname{rank} f(A)>130
                   \quad(0\ne f\in k[t],\ \deg f\le64).
 \tag{7}
$$
There are at most $q^{n^2-\Omega(n^2)}$ matrices failing (7). Indeed a failure forces some eigenvalue of degree at most 64 to have geometric eigenspace dimension at least $(n-130)/64$ by Jordan form. For a fixed minimal polynomial of degree $b$ let $j=\lfloor(n-130)/64\rfloor$. Such a matrix intertwines the action of that root on $(\mathbb F_{q^b})^j$ by some injective $k$-linear map into $X$. There are at most $q^{nbj}$ choices of that map and for a uniform matrix each costs $q^{-nbj}$, while a successful matrix admits at least $|\mathrm{GL}_j(\mathbb F_{q^b})|$ choices. Sum over the bounded list of polynomials. This is the power estimate of [Derivative, Section 4](Derivative.md) with different constants.

By Section 3 we may exclude the rare event of a proper stable algebra containing a large corner. We now give three steps, with uniform bounds so that they apply to algebras selected after observing $R$.

**Step 1.** For each fixed good $A$, apply the row law to $I,A,\ldots,A^{64}$. The tuple
$$
                   R(A),\ldots,R(A^{64})
$$
has probabilities at most $q^{65^2}$ times the independent uniform law. Consequently, except with probability at most $q^{n^2+65^2-4n^2}$, every good $A$ yields a tuple generating a large corner. Thus a proper stable algebra cannot contain a good matrix.

**Step 2.** For each fixed nonzero matrix $A$ of rank at most 130, the law of $R(A)$ is bounded by $q^{2n}$ times uniform by Section 1, for sufficiently large $n$. There are at most $q^{260n}$ such matrices by factorization. Except with probability $q^{-\Omega(n^2)}$ every one of them is sent to a good matrix. Thus a proper stable algebra contains no nonzero matrix of rank at most 130.

**Step 3.** It remains to exclude a nonscalar matrix in a proper stable algebra even when *all* its elements fail (7) and all its nonzero elements have rank greater than 130. Fix a nonscalar failing matrix $A$ and expose the sequence
$$
                  A_0=A,\qquad A_{j+1}=R(A_j)
                    \qquad (0\le j<64).
$$
Stop before an exposure if $I,A_0,\ldots,A_j$ have a nonzero coefficient combination of rank at most 130, including rank zero. Otherwise the next answer is conditionally uniform on an affine subspace of codimension at most $j+2$ by the row law. This conditional statement is valid for adaptive arguments. After the previous values have been fixed, the transcript specifies exactly the row equations at the corresponding fixed matrices. The stop condition is a function of that transcript.

The probability that any completed exposure before a stop gives a new vector in the span of the preceding arguments, including $I$, is at most $64q^{-n^2+130}$ for each initial $A$. Summing over the $q^{n^2-\Omega(n^2)}$ possible failing matrices absorbs this cost. In a proper stable algebra remaining after the first two steps, a nonzero combination of **positive** rank at most 130 cannot occur either. Therefore every such initial $A$ in a remaining algebra would give all 64 answers. The subprobability of any event on these 64 answers with no early stop is at most $q^{65^2}$ times its independent uniform probability, by multiplying the conditional bounds. Section 3 and a union bound over initial choices show that all surviving sequences generate a large corner except with exponentially small probability in $n^2$. This is the desired contradiction.

In particular on the joint success event of (3) and this theorem, the unital algebra generated from the single partial trace $U$ by linear combinations, multiplication and application of $R$ is $V$. Its construction is deterministic polynomial time. Start with $I,U$ and add independent images and products of current basis elements until stable. The dimension bound is $n^2$. The argument does not require a distributional assertion about $R$ conditional on $U$.

## 5. Input tensors, matching and expected cost

We first use the minus sign in (1). Write $m=a(n-1)/2$, $E=X$, $F=\bigwedge^2 X$, $d=n$, $e=\binom n2$. For the exterior tuple $M_x u=x\wedge u$ and variable tuple $B:X\to\operatorname{Hom}(E,F)$ put
$$
         L_B=\sum_i B_{e_i}\otimes T_i,\qquad
         L=L_M:E\otimes Y^*\longrightarrow F\otimes Z ,
$$
where $T=\sum_i e_i\otimes T_i$ and $T_i:Y^*\to Z$. Let $t$ denote the corank of $L$. Use the uncorrected tensor of [Derivative, Section 2](Derivative.md),
$$
        W(B)=\operatorname{tr}(L^{-1}L_B)\quad(t=0),
          \qquad
        W(B)=sL_Br\quad(t>0)
 \tag{8}
$$
with arbitrary nonzero right and left kernel vectors $r,s$ in the latter case. Transporting these marks makes (8) equivariant for the transformation of Section 1. There is no need to center the affine space in any characteristic.

We record the quantitative inputs from [JointLaw, Sections 3–4](JointLaw.md) and [Derivative, Section 2](Derivative.md). For uniform entries the following two estimates apply.

* Except on a source event of probability $q^{-\Omega(a)}$, expectations of nonnegative functions of $W$ in the inverse branch, including the indicator of that branch, are bounded above by uniform expectations on a fixed affine translate of $\mathcal W$. In the singular branch, outside an event of the same probability, the expectation of the **sum** of such a function over all ordered nonzero kernel pairs is at most $q$ times its uniform expectation on $\mathcal W$.
* Every fixed moment of $q^t$ is bounded, and $\Pr(t>2n)\le O_q(q^{-4n^2})$.

To check the size assumption here, the inverse-branch proof must absorb a union bound of exponent $nde+(2de)^2$ against $-a/2+2d^2$. This still leaves $-\Omega(a)$ for $a\ge8n^6$ since $e=n(n-1)/2$. The singular-branch estimate uses only $q^{\max(d^2,e^2)}$ subspaces and a gap of at least $a/2$ in the exponent. The moment and tail proof in [OrbitSeed, Section 4](OrbitSeed.md) uses slope denominator at most two, so the total variation error is $q^{-\Omega(a/n^2)}$. These checks allow the smaller bound on $a$.

**Matching.** Reject different coranks. For $t>2n$ enumerate all first-mode maps $g$ directly. Otherwise form (8) on the source. On the target try all possible images of the two marked vectors if present, at cost at most $q^{2t}$ guesses. Test whether the algebra of Section 4 on the source is full. When full, repeat the recorded construction of a basis from $I,U$ in the target using exactly the same expressions in $I,U'$ and $R'$. For each source basis matrix $A$ and its corresponding result $A'$ impose
$$
                                g A=A'g .
$$
For any genuine comparison these equations hold with the correct marks. If an invertible solution exists, all solutions form a line since the source matrices span $V$. Thus only lines with invertible generators need be considered, and we try every nonzero scalar multiple.

**Auxiliary procedure when the algebra is smaller.** Use [Derivative, Sections 5–6](Derivative.md). To recall the cost, let $P_i$ be the first 16 coordinate projections onto individual lines and take the ordered tuple
$$
                     (P_i,R(P_i):1\le i\le16).
$$
Try all images of the rank-one matrices, at most $q^{32n}$ choices by rank factorization, using $R'$ to form the corresponding second entries. Obtain one invertible tuple intertwiner if possible by the finite-algebra module test, then enumerate all using the source commutant. If its dimension is $z$ this costs $q^z\operatorname{poly}(N)$ per guess, even for arbitrary targets. The test uses the regular module criterion before enumerating any intertwiners, so a large space of singular cross maps causes no extra cost.

For uniform $W$ on either translate, the expectation of $q^{4z}$ is $q^{O(n)}$ even with a maximum over all source bases. Indeed the matrices commuting with the projections are block diagonal, with 16 scalars and a complementary block. On that block the 16 corners of $R(P_i)$ are uniform up to codimension at most 16, by the calculation in [Derivative, Section 5](Derivative.md). The fourth moment of commutant size for 16 independent square matrices is bounded by counting simultaneous commuting witnesses there. Summing over at most $q^{32n}$ choices of the projections absorbs any change of basis selected after the sample.

**Finishing and counting.** In every branch deduplicate the candidates for $g$. For each, write the target in the basis $ge_i$ on the first mode. Solve $hT_i=T'_i f^{-t}$ as an ordered matrix tuple problem, giving witnesses and exact counts by the two remaining determinants. This is the polynomial-time ordered calculation of [Extraction, Section 2](Extraction.md) using the endomorphism algebra, its radical and field-norm determinants on its simple factors. It does not require that the other two maps be unique. Summing over distinct $g$ is exhaustive since each genuine comparison has matching marks in the search and each candidate is checked against the original entries. All these operations are deterministic over fixed $k$. For bounded $n$ use enumeration of $g$ alone.

**Expectation.** The exhaustive first-mode branch costs at most $q^{n^2}\operatorname{poly}(N)$ multiplied by the corank tail probability. Exceptional derivative events of probability $q^{-\Omega(a)}$ contribute negligibly even at cost $q^{n^2+O(n)}\operatorname{poly}(N)$. On the full algebra branch the only nonpolynomial factor is $q^{2t}$, with bounded expectation. On the remaining branch with $t\le2n$ the cost is at most
$$
                     q^{36n} q^z\operatorname{poly}(N).
$$
Outside the derivative exceptions this branch has probability $q^{-\Omega(n^2)}$ by (3), Section 4 and the expectation bounds for (8). The fourth moment estimate for the commutant transfers by the same bounds. Cauchy–Schwarz gives negligible expected contribution. All exceptions are handled by actual algorithms, so no decline or unverified acceptance is needed. The sum over kernel pairs and maximum over projections make the estimates uniform under the permitted basis choices.

For the plus sign in (1), take the annihilator of the image of $Y^*\to X\otimes Z$ as in [Derivative, Section 7](Derivative.md). If the map fails injectivity on the source, use exhaustive $g$ enumeration, at probability cost at most $q^{-a(n-1)/2}$. Otherwise require injectivity at the target and use any bases of the annihilators to obtain the minus format. The source annihilator is a uniform subspace conditional on injectivity, equivalently the span of independent uniform columns conditioned on full rank, at bounded conditioning cost. Invert-transpose the first-mode candidates from this search and run the final ordered comparison on the original inputs. This proves the theorem for both signs.
