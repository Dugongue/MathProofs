# Pointed tensor recovery by traces against a lifted matrix

**Research draft.** Fix $k=\mathbb F_q$ and let $S$ be a uniform normalized pencil through $I$ as in [the inverse trace lift](../TensorTraceHulls/Lift.md), with $V=M_n(k)$, $H=S\cap S^\perp$, $h=\dim H$, $E=\langle AB+BA,A^2:A\in H,B\in S\rangle$ and $J=E\cap E^\perp$. Write $C_0+E$ for the lifted inverse contraction coset. Consider all matrices
$$
                 C\in (J\setminus\{0\})\ \cup\
                          ((C_0+E)\cap E^\perp).
$$
Define
$$
           \Phi_C:H\longrightarrow k^n,\qquad
                 A\longmapsto(\operatorname{tr}(C^i A))_{0\le i<n}.
$$

**Theorem.** For every fixed $B>0$ there is a constant $K=K(B,q)$ such that, except with probability at most $q^{-Bn}$ for large $n$, whenever $K\le h\le2\sqrt n$ and $I\notin H$, every indicated $C$ satisfies
$$
                              \dim\ker\Phi_C\le K/2 .
$$
In this range a complete pointed conjugacy record and recovery data can be constructed in time $q^{\dim J}\operatorname{poly}_{q,B}(n)$ and polynomial working space outside the same exceptional probability. The algorithm certifies success by checking generation. It remains correct against every target on acceptance, including on exceptional sources. The estimate is for a fixed point conditional on its invertible slice. For $B>1$ it can be summed over all projective marks at cost at most $q^n$. The bound does not assert that $\dim J$ is logarithmic at all marks.

## 1. Two counting facts

Below constants in $O(n)$ losses are independent of $B$ and $K$. We first give a tail that pays any such loss. Let $C,A_1,\ldots,A_h$ be independent uniform matrices, with $h\le2\sqrt n$. For every constant $L$ there is an integer $s=s(L)$ so that with probability at most $q^{-Ln}$ the map
$$
              u\mapsto(\operatorname{tr}(C^i A(u)))_{0\le i<n},
                 \qquad A(u)=\sum_a u_a A_a ,
                 \quad u\in k^h
              \tag{2}
$$
has kernel dimension at least $s$.

Indeed for any prescribed $C$ with minimal polynomial degree $d$, the columns of (2) are independently uniform in a fixed $d$-space by nondegeneracy of the trace pairing. If $d\ge\alpha n$, counting $s$-spaces gives probability at most $4q^{s(h-s)-\alpha ns}$. To bound the probability of smaller degree use rational canonical form. Each similarity class has invariant factor degrees $d_i$ with $\sum_i d_i=n$ and $d_i\le d$. There are at most $2^n q^n$ possible lists of monic polynomials, by compositions of $n$. With the invariant factors ordered by divisibility, the endomorphism algebra of this module has dimension
$$
                  \sum_{i,j}\min(d_i,d_j)\ \ge\ n^2/d.
$$
Indeed a module map between two cyclic summands is determined by the image of a generator annihilated by the source polynomial, which gives precisely the smaller degree here.

At least a fraction $q^{-n}$ of this algebra consists of units. The determinant on a linear parametrization has total degree $n$ and a nonzero evaluation at the identity. Reduce each individual exponent using $x^q=x$ to get a nonzero reduced polynomial of degree at most $n$. A nonzero reduced polynomial of total degree $b$ is nonzero on a fraction at least $q^{-b}$ of the points. Induct on variables using the highest coefficient in the last variable, of degree at most $b-j$ for last degree $j$, and a conditional fraction at least $1/q$ for $j>0$. This proves the unit fraction. Each similarity class has cardinality at most $q^{n^2-n^2/d+n}$ by orbit-stabilizer. Taking $\alpha$ sufficiently small and then $s$ sufficiently large proves the tail in (2).

We will also use a matrix defect estimate. For $X$ let $a(X)$ be the codimension of its largest geometric eigenspace. The number with $a(X)\le u$ is at most $q^{1+2nu}$, since for $u<n/2$ the eigenvalue is rational and the difference from that scalar factors through dimension $u$. For $u\ge n/2$ the estimate is trivial. The linear operator
$$
                   Y\longmapsto XY+YX-\lambda Y
$$
has rank at least $n a(X)$ for every $\lambda$. Triangularize the right multiplication factor over an algebraic closure and solve in successive columns, with at most $n-a(X)$ free entries per column.

## 2. Orthogonality and the corrected contraction

Set $N=n^2$. The initial list of $I$ and $n-1$ uniform draws is independent except with probability at most $q^{n-N}$. Fix a candidate coefficient space for the hull disjoint from $kI$ and adapt a basis to it as in [the product estimate, §4](../TensorTraceHulls/Product.md). Its $h$ generators are $A_1,\ldots,A_h$, and the remaining $l=n-1-h$ draws are $Y_1,\ldots,Y_l$. Before imposing any conditions these are all independent uniform matrices. At most $4q^{h(n-h)}$ coefficient spaces need be tried. Write $\{X,Y\}=XY+YX$ and use $H=\langle A_i\rangle$ in each candidate.

Any $C$ under consideration is orthogonal to $E$. Thus together with the hull conditions we require
$$
              Y_i\in U^\perp,\qquad
                 U=H+\{C,H\}\quad(1\le i\le l).
                 \tag{3}
$$
The expression for any element of $E$ takes the form
$$
               Z_0+\sum_{i=1}^l\{A(w_i),Y_i\},\qquad
                w_i\in k^h ,
                \tag{4}
$$
with $Z_0$ in the span of the single letters and the symmetric quadratic words, including squares, in $A_a$. This uses at most $q^{hl+O(h^2)}$ possible coefficient arrays.

First consider $C\in(C_0+E)\cap E^\perp$. For each choice (4) condition on the $A_a$, fix a numerical invertible Gram matrix $G$ on $I,Y_1,\ldots,Y_l$ and specify $C$. In this choice, $C$ is a fixed quadratic contraction of the $Y_i$ with symmetric coefficient matrix of rank at least $l-1$, plus fixed affine terms. Use [the joint Gram and contraction estimate, §2](../TensorSearchAndDeterminants/AverageRecovery.md). With $u=\dim U$ and $g(l)=\binom l2+\mathbf1_{\operatorname{char} k\ne2}l$ the probability of the specified $C,G$ together with (3) is bounded by
$$
                          2q^{-ul-g(l)-N+1}.
$$
Indeed drop the trace entries against $I$, keeping the $g(l)$ independent quadratic coordinates of $G$ and the $ul$ linear forms in (3). The extension to $l=n-O(\sqrt n)$ is detailed in [the inverse lift, §4](../TensorTraceHulls/Lift.md). Increasing the linear frequency cost to $q^{ul}=q^{O(n^{3/2})}$ still leaves its $q^{-\Omega(n^2)}$ error negligible. The at most $q$ exceptional scalar frequencies are bounded independently of this cost by summing linear frequencies first.

Sum over $G$ at cost at most $q^{g(l)+l}$. To sum over $C$ use the factor $q^{-N}$ to take expectation over uniform $C$ independent of the $A_a$. Under this auxiliary law $u<2h$ has probability $q^{-\Omega(n^2)}$. Indeed a uniform $C$ has $a(C)\ge n/4$ outside such an exception. For any $v\ne0$ and any $w$ the equation $\{C,A(v)\}=A(w)$ then costs at least $n^2/4$ conditions by §1 after changing the coefficient basis to start with $v$. Dependence of the $A_a$ themselves is also negligible. Sum over at most $q^{2h}$ choices of $v,w$. This exception can pay the whole $q^{O(hn)}$ coefficient loss. Otherwise $u=2h$ and
$$
               h(n-h)+hl+O(h^2)+l-ul=O(n).
$$
Consequently the probability that such a corrected contraction exists with kernel in (2) of dimension at least $s$ is at most $q^{O(n)-Ln}+q^{-\Omega(n^2)}$ by §1. All probability estimates discarded unnecessary conditions on the prescribed hull.

## 3. Orthogonality for elements of the second radical

For $0\ne C\in J$ itself use (4) for $C$. We first prove $u\ge2h-1$ for all these choices except with probability $q^{-\Omega(n^2)}$. Every relation
$$
                           \{C,A(v)\}=A(w),\quad v\ne0
$$
is a polynomial identity test of degree at most three on the original uniform $A_a,Y_i$. By [the short-word corner bound, §1](../TensorTraceHulls/Product.md), a nonzero formal polynomial vanishes with probability at most $q^{-\Omega(n^2)}$. Summation over coefficient spaces, (4) and $v,w$ costs only $q^{O(hn)}$.

It suffices therefore to consider formal identities for a nonzero expression (4). Take a change of letters with $A(v)$ as the first letter $x$. If a homogeneous word combination $P$ of positive degree satisfies $xP=-Px$, every word of $P$ must start with $x$ by comparing the words in $Px$. Factor out $x$ on the left and repeat. Thus $P$ is a multiple of a power of $x$, possible here only in characteristic two. Applying this to the highest part of (4) shows that only one projective $v$ can give a relation. Indeed nonzero powers of two independent letters cannot be proportional. Since the $A_a$ are independent on the event being bounded, the claimed dimension follows.

Let $r$ be the rank of the array $(w_i)$ in (4). For $r<18$, the number of choices of (4) is at most $q^{18(h+l)+O(h^2)}$. After a basis change of the $Y_i$, the matrix $C$ uses only the first $r$ of them. Expose these and the $A_a$, then impose (3) on the remaining $l-r$ independent uniform matrices. Including the coefficient spaces, this costs at most
$$
               4 q^{h(n-h)+18(h+l)+O(h^2)-(2h-1)(l-r)}
                     =q^{-hn+O(n)} .
$$
This bound will suffice for $h\ge K$ by taking $K$ large.

## 4. A second moment for the image codimension

Fix (4) with $r\ge18$, and use basis changes among the $Y_i$ and the $A_a$ so that the variable part is $\sum_{i=1}^r\{A_i,Y_i\}$. These changes preserve the unrestricted laws and the kernel dimension in (2). For any specified $C$ and $A_1,\ldots,A_h$ form the space
$$
         \mathcal R=\{X\in V: \{X,A_i\}\in U,\ 1\le i\le r\}.
$$
For every fixed $C$, over unconditioned uniform $A_a$ we claim
$$
                         \mathbb E |\mathcal R|^2\le q^{O(n)} .
                         \tag{5}
$$

For $X$ put $d_C(X)=\min_{\beta\in k}a(X-\beta C)$. At most $q^{2+2nd}$ matrices have $d_C(X)\le d$ by §1. For $X\in\mathcal R$ there are two linear maps $\lambda,\mu:k^r\to k^h$ such that
$$
             \{X,A(v)\}=A(\lambda v)+\{C,A(\mu v)\}
                         \quad(v\in k^r),
$$
identifying $k^r$ with the first $r$ coordinates. Fix the two maps. Choose $v$ successively outside the span already exposed in $k^h$, exposing the values of $A$ on $v,\lambda v,\mu v$ at each step. This is possible at least $\lceil r/3\rceil$ times because each step exposes at most three dimensions. In a basis extending the earlier span first by $v$ and then as needed by other vectors, condition on the new draws except $A(v)$. Its equation has linear part
$$
                    Y\longmapsto\{X-\beta C,Y\}-\alpha Y
$$
where $\alpha,\beta$ are the $v$-coordinates of $\lambda v,\mu v$. This costs at least $n d_C(X)$ independent equations by §1. Multiplying and summing over the two maps bounds the probability of membership by $q^{2hr-\lceil r/3\rceil n d_C(X)}$.

For a pair of possible members retain only the test for the one of larger defect $d_C$. The number of pairs with both defects at most $d$ is at most $q^{4+4nd}$. Therefore
$$
             \mathbb E|\mathcal R|^2
                  \le q^{4+2hr}
                         \sum_{d=0}^n q^{(4-\lceil r/3\rceil)nd},
$$
which proves (5) since $r\le h\le2\sqrt n$.

## 5. Summing the radical choices

For fixed $C,A_a$ the probability of (3) is $q^{-ul}$. Given (3) the variable part of (4) is the image of independent uniform draws from $U^\perp$ under a linear map. Its image has annihilator $\mathcal R$ in the trace pairing, by cyclicity of trace. Consequently the additional probability of the specified $C$ in (4) is at most $q^{-N}|\mathcal R|$. This calculation fixes $C$ before sampling the $Y_i$.

As in §2, absorb $q^{-N}$ by averaging over a uniform auxiliary $C$. Use $u\ge2h-1$ from §3, discarding the exceptional event once before summing, and note that
$$
                  h(n-h)+hl+O(h^2)-(2h-1)l=O(n).
$$
The remaining average under independent uniform $C,A_a$ is at most
$$
         \mathbb E\big[|\mathcal R|\,
                       \mathbf 1_{\dim\ker(2)\ge s}\big]
                  \le q^{O(n)-Ln/2}
$$
by Cauchy–Schwarz, (5) and §1, with the indicator referring to the map in (2). Thus the total bad probability for the large-rank case has this same form up to a further $q^{O(n)}$ factor. Choose $L$ large enough in terms of $B$, then $K$ at least $2s$ and large enough to handle §3. All losses absorb the sum over $h$ and leave any fixed desired additional linear margin in the exponent. This proves the kernel assertion.

## 6. From partial separation to a complete record

Take a fixed integer $p>B+4$, increasing $K$ to at least $2p$. With failure at most $q^{-(p-1)n+O_p(1)}$, every independent ordered $p$-tuple in $H$ is a generating tuple of the full matrix algebra on the indicated hull stratum. Indeed fix its coefficient vectors independent modulo $I$, at cost at most $q^{pn}$. After a basis change the $p$ corresponding draws are unrestricted independent uniform matrices. For independent values, membership in the radical requires every remaining draw to be orthogonal to all $p$, of cost $q^{-p(n-1-p)}$. These tests pay for the coefficient choices up to a constant. For $p$ independent uniform matrices the common proper nonzero subspace bound is $4\sum_{j=1}^{n-1}q^{-(p-1)j(n-j)}$. The irreducible proper algebra case costs at most $4\sum_{e\mid n,\,e\ge2}q^{-(p-1)(n^2-n^2/e)}$ by the [extension-field argument, §3](../TensorSearchAndDeterminants/AverageRecovery.md). The two sums prove the claim.

When $J\ne0$ iterate over its nonzero members. Otherwise use the unique corrected contraction. For each such $C$, require the kernel bound and image dimension at least $p$. Take the first $p$ vectors of the reduced echelon basis of the image of $\Phi_C$ and try all simultaneous lifts in $H$. There are at most $q^{pK/2}$ tuples, a constant. Every such tuple is independent. Check generation directly and use the [word-basis record, §§1 and 6](../TensorSearchAndDeterminants/AverageRecovery.md) with all $p$ right multiplication matrices. Include the coordinates of $C$ and the ordered tuple in the word basis as part of the record. Each transporter sends a fixed source occurrence to just one such target matrix and ordered tuple, so scanning these choices once avoids repetitions. Retain the least successful record and its realizing basis, declining if there is none. The choices and their record values are invariant under simultaneous conjugation, since traces, echelon images and the full sets of lifts transport. A match supplies a conjugator by the same matrix-unit argument, and all pointed transporters are recovered by comparing one successful occurrence to all target occurrences with the same record, allowing the two free nonzero scalars. These loops have the stated time and space bounds. This proves the theorem. $\square$
