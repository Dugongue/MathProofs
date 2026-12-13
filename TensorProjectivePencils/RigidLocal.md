# Large indistinguishable rank classes on rigid cubes

Fix $k=\mathbb F_q$. We use the notation of [Local tests and intrinsic points on random three-tensors](LocalAnchors.md). A local score at $x\ne0$ averages a bounded real function of
$$
                  A(x), A(y_1),\ldots,A(y_t)
$$
over uniformly random ordered labels $y_i$ independent modulo $kx$. The function takes values in $[-1,1]$ and is invariant under simultaneous invertible left and right matrix changes. The first mode is distinguished.

**Theorem.** There is a constant $\gamma_q>0$ and an infinite sequence of dimensions $n$ with the following property. For any predetermined family of $q^{o(n)}$ local scores with $t\le\gamma_q\sqrt n$, for all sufficiently large dimensions in the sequence there exist cubes whose only automorphisms are scalar triples of product one, satisfying both statements below.

* Every nonempty first-mode rank class contains at least $q^{\gamma_q\sqrt n}$ projective points.
* For any two nonzero labels of the same rank, every score in the family differs by at most $q^{-\gamma_q\sqrt n}$ between them.

In particular these scores and rank alone cannot isolate a nonempty smaller set by a rule stable under independent changes of this magnitude to the score values. This restriction concerns robustness, a fixed family of tests and averages over extensions in one mode. Exact arithmetic on smaller differences, tests depending on the input, and other access to the tensor remain open.

## A sieve for small coranks

Write $D_n=(q^n-1)/(q-1)$. For a point of positive corank $c$, a witness line is a nonzero map $B:Z\to Y$ up to scalar satisfying
$$
            A(x) B=B A(x)=0,\qquad
            \operatorname{tr}(B A(y))=0\quad(y\in X).
$$
Let $J$ count the points of corank $1\le c\le L$ with at least one witness line. Before testing the other slices, the number of possible witness lines for corank $c$ is $a_c=(q^{c^2}-1)/(q-1)$. With $\rho_c$ the uniform matrix corank probability, put
$$
       R=\sum_{c=1}^L\rho_c a_c,\qquad
       \mu=D_n q^{-(n-1)} R .
$$
By the corank formula of the linked paper $R=\Theta_q(L)$ and $\mu=\Theta_q(L)$ for $1\le L\le n/2$.

**Lemma.** For $1\le m,L\le n/2$ and $mL\le n/2$, the falling factorial moment satisfies
$$
             \mathbb E (J)_m=\mu^m+O_q(q^{-n+O_q((m+L)^2)}).
             \tag{1}
$$

**Proof.** Take $j\le m$ independent points and condition on their first slices $M_i$ having specified coranks $c_i\in[1,L]$. The matrices are independent uniform of those ranks. Independently for each choose one of its $a_{c_i}$ potential witness lines uniformly. Write $B_i$ for representatives and let $s=\dim\langle B_i\rangle$. Completing the labels to a basis, the remaining $n-j$ matrices meet all witness constraints with probability $q^{-s(n-j)}$. The first $j$ matrices themselves must also satisfy the cross conditions
$$
                  \operatorname{tr}(B_i M_l)=0\qquad(i\ne l).
$$

Use $q^{-j(n-1)}$ as a benchmark for the combined probability. We first bound two bad cases relative to this benchmark.

* The $B_i$ are independent draws as random variables, and any given projective line has probability $O_q(q^{-2n+1})$ for one draw. Indeed each rank $a\ge1$ is uniform on $\Theta_q(q^{2na-a^2})$ lines conditional on that rank. At any step the probability of falling in the span of earlier lines is at most $O_q(q^{j-2n+1})$. Thus $s=j-u$ for $u\ge1$ has probability at most $\binom ju(O_q(q^{j-2n+1}))^u$. Even omitting all cross conditions and paying only $q^{-(j-u)(n-j)}$ on the remaining labels, these cases give relative contribution at most $q^{-n+O_q(j^2)}$.
* Put $K_i=\ker M_i$ and $H_i=(\operatorname{im}M_i)^\perp$ in the dual of $Z$. Require that the $K_i$ form a direct sum and that the $H_i$ do likewise. The chance of failure is at most $q^{-n+O_q(jL)}$ by exposing the independent uniform subspaces successively and testing their nonzero vectors for membership in the preceding span. When $s=j$ ignoring all cross conditions costs a relative factor $q^{j(j-1)}$. The contribution of such failures is therefore at most $q^{-n+O_q((m+L)^2)}$ times the benchmark.

On the direct-sum event the $B_i$ are linearly independent. Expose the $K_i,H_i$ and witness lines. The $M_l$ are now independent uniform isomorphisms from their quotients to their images. The $j-1$ cross functionals at $M_l$ remain independent on this square matrix space. Indeed $B_i$ lies in $K_i\otimes H_i$. The projections modulo $K_l$ and $H_l$ are injective on the respective sums over $i\ne l$.

For a uniform invertible matrix of side $v$, a nontrivial additive character of any nonzero linear form has expectation of magnitude at most $1/D_v$. Expose all columns except one with nonzero coefficient. Averaging over the complement of their span gives zero unless that coefficient annihilates the span, an event of probability $1/D_v$. Orthogonality therefore gives cross probability at $M_l$ equal to
$$
           q^{-(j-1)}\big(1+O_q(q^{j-n+L})\big).
$$
Multiplying over $l$ and using the remaining labels gives the benchmark times $1+O_q(q^{-n+O_q((m+L)^2)})$.

Thus far, multiplying by $\prod_i a_{c_i}$ would count tuples of witnesses. To count just the points, the excess is bounded by counting witness tuples with an additional distinct witness at one of the points. In the bad cases at most $j q^{L^2}$ choices for this extra line leave the relative error within the asserted order. In the direct-sum case the extra line is outside the span of the $B_i$, since its image lies in one $K_l$. It then imposes another independent equation on each of the $n-j$ remaining labels. This costs a factor $q^{-(n-j)}$ for each choice, sufficient even ignoring cross conditions. The probability that all $j$ independent points are counted, after summing over their coranks, is therefore
$$
       R^j q^{-j(n-1)}\big(1+O_q(q^{-n+O_q((m+L)^2)})\big).
       \tag{2}
$$

Now take $j<m$ independent points together with a further distinct point in their span, with matrix $M'=\sum_i u_i M_i$ and at least two nonzero $u_i$. The probability of counting all of these points is at most
$$
                       R^j q^{-j(n-1)} q^{-n+O_q((m+L)^2)}.
                       \tag{3}
$$
To see this use the same first $j$ witness draws. The bad cases already meet the bound. At the extra point, if its corank qualifies there are at most $q^{L^2}$ possible witness lines. Any outside the span of the first $j$ costs the same additional factor $q^{-(n-j)}$ on the remaining labels.

On the direct-sum event a witness in their span forces $M'$ to vanish on $\operatorname{im} B_i$ for some $i$. Indeed the row spaces of the $B_i$ lie in the independent spaces $H_i$, so the image of a linear combination contains the image of each active summand. Take a nonzero vector $v$ chosen from $\operatorname{im}B_i$ using $B_i$ alone. For $l\ne i$ with $u_l\ne0$, expose the other matrix-witness pairs. The condition $M'v=0$ prescribes $M_l v$. A uniform matrix of corank $c_l$ sends this fixed vector to any prescribed value with probability at most $O_q(q^{-n+L})$, by its kernel probability and uniformity over nonzero images. Here we dropped all direct-sum and cross conditions when bounding this probability. Union over $i$ and pay $q^{-j(n-j)}$ on the remaining labels for the original direct-sum case. This proves (3).

Among $m$-tuples the independent choices number $D_n^m(1+O_q(q^{m-n}))$. For tuples of span dimension $j<m$ an upper bound is $\binom mj D_n^j q^{j(m-j)}$ by first choosing a basis. Apply (2) to the former and (3) to the latter, ignoring the other dependent points. Since $\mu^j\le q^{O_q((m+L)^2)}$, summation proves (1). $\square$

### A positive mass with no small-corank witness

Take $L=\lfloor\alpha\sqrt n\rfloor$ for a sufficiently small positive constant $\alpha$ depending only on $q$. Let $m$ be the first odd integer at least $10(\mu+1)$. Then $m=O_q(L)$. By taking $\alpha$ small enough, $mL\le n/2$ and the error in (1) for all orders through $m$ is at most $q^{-n/2}$. The odd Bonferroni truncation gives
$$
       \Pr[J=0]\ \ge\ \sum_{j=0}^m(-1)^j\frac{\mathbb E(J)_j}{j!}
                 \ \ge\ e^{-\mu}
                   -\frac{\mu^{m+1}}{(m+1)!}-O(q^{-n/2}).
$$
The factorial term is at most $(e/10)^{m+1}$, so for large $n$ the lower bound is at least $e^{-\mu}/2$. We take $\alpha$ small enough that this is at least $q^{-\sqrt n/4}$.

## Choosing the dimensions

Take $n=k_0^2+k_0+O(1)$ with $k_0$ a growing positive integer, choosing the bounded adjustment so the field characteristic does not divide $n$. Invertible labels then cannot be exceptional in the sense of the linked paper. The following conditions hold simultaneously except with probability $q^{-k_0+O_q(1)}$.

1. All coranks are at most $k_0$, since the expected count of larger ones is $O_q(q^{n-(k_0+1)^2})$.
2. Every corank from zero through $k_0$ occurs at least $q^{k_0/2}$ times on projective points. Indeed these counts have means $D_n\rho_c=\Theta_q(q^{n-c^2})$ and variance at most the mean by pairwise independence of distinct points. Sum the Chebyshev bounds using $\sum_{c\le k_0}q^{c^2-n}=O_q(q^{k_0^2-n})$.
3. Every positive-corank point has at most one witness line. For $c\le k_0$ the expected number of pairs of distinct witnesses at the same point is bounded by $\sum_c D_n\rho_c a_c^2 q^{-2(n-1)}=O_q(q^{k_0^2-n})$. Larger coranks are already covered by the first condition.

Impose also scalar rigidity and the simultaneous conclusions of Theorem 2 of the linked paper for the specified tests. Their failure probabilities are exponentially small in $n$. Thus there are cubes satisfying all these conditions and $J=0$, since the total failure probability is smaller than the lower bound for $\Pr[J=0]$.

## Why the surviving witnesses are hard to see locally

For such a cube all the conditional predictions of the local score theorem use independent uniform matrices, except at coranks $c>L$ where the compressed image has codimension one. At such a point let $B$ denote the unique projective witness in the dual of the compression space. The prediction there is the average under $t$ independent matrices subject to vanishing against $B$ in their compressed $c$-by-$c$ blocks.

By invariance of the test and the independent basis changes on the kernel and cokernel preserving the first matrix, the same prediction results on replacing $B$ by any member of its left-right orbit $\mathcal O$ of witness lines. Hence one may first mix uniformly over $\mathcal O$. The likelihood ratio of the mixture relative to independent uniform matrices is
$$
        \Lambda=\frac{q^t}{|\mathcal O|}\sum_{B'\in\mathcal O}
                   \mathbf 1[\text{all compressed blocks vanish against }B'].
$$
It has mean one and variance $(q^t-1)/|\mathcal O|$, since two distinct lines impose independent equations. Every nonzero rank orbit has at least $\Omega_q(q^{2c-1})$ lines by the matrix count above. Thus the prediction differs from the unrestricted expectation by at most $O_q(q^{t/2-c})$ by Cauchy–Schwarz.

The unrestricted expectation depends only on corank. Take $\gamma_q=\alpha/4$ with $\alpha<1$. For $t\le\gamma_q\sqrt n$, the last estimate and the $q^{-n/6}$ score error from the linked theorem give differences at most $q^{-\gamma_q\sqrt n}$ within each rank class for all large $n$. Together with the class sizes this proves the theorem. $\square$
