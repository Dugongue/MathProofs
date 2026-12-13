# From one binary matching parity to exact ordinary cube comparison

**Research note.** The fixed-field subexponential bound for unmarked cubes is still open here. This note reduces that goal, over the binary field, to a scalar evaluation task. The oracle queries preserve the full uniform input distribution exactly. No rank conditioning, promises about the target, or supplied marks are required.

Let $A$ be an $n$ by $n$ by $n$ binary array and write $A_i$ for its first-mode matrix slices. Put
$$
           D(A)=\sum_{\sigma,\pi\in S_n}\prod_{i=1}^n
                          A_{i,\sigma(i),\pi(i)}\pmod 2.
$$
This is the parity of the number of perfect matchings in a tripartite three-uniform hypergraph. The three modes are distinguished and transformed independently. All expectations use a uniform array. We give two conditional results.

**Theorem 1.** Suppose a deterministic algorithm computes $D$ on every input with mean time $M(n)$ under the **raw** uniform distribution. There is a deterministic algorithm with $O(n^5)$ bits of advice per dimension that lists every isomorphism on every pair of binary cubes, with
$$
        \mathbb E_A\max_{A'\simeq A,B}T(A',B)
          \le \operatorname{poly}(n) M(n)+2^{O(\sqrt n)}.
$$
In particular $M(n)=2^{o(n)}$ suffices for exact subexponential mean time with polynomial advice. Neither preparation of the advice nor construction of a fast parity algorithm is included. The advice depends on the oracle algorithm, and the same advice works on all inputs of its dimension.

**Theorem 2.** Write $W(A)$ for the maximum time to compute $D$ over presentations of $A$. For every $p\ge1$ the uniform version without advice has the following bound on isomorphic pairs
$$
         \mathbb E_A\max_{A'\simeq A,B\simeq A}T(A',B)
         \le \operatorname{poly}(n)\,2^{O(n/p)}\|W\|_p+2^{O(\sqrt n)}.
$$
The algorithm does not need $p$. A subexponential norm at any order tending to infinity suffices on that distribution. A worst-case subexponential scalar routine yields the uniform all-target conclusion.

## 1. Earlier ingredients and exactness

We spell out the dependencies on the earlier notes. A point in the first label space is a nonzero vector $x\in\mathbb F_2^n$, specifying the contraction $A(x)=\sum x_i A_i$. For each isomorphism the points transform by its induced invertible map on labels.

1. The trace construction of *A characteristic-two operator from the quadratic trace pairing*, §§5–6, gives a covariant
$$
             v(A)=\sum_{x\in\mathbb F_2^n} x\,\det A(x)
             \quad\text{with}\quad
             \Pr(v(A)=0)=O(2^{-n}).
$$
The covariance also follows directly by variable substitution since each invertible binary matrix has determinant one. The probability estimate in that note uses *Full flattening ranks of the characteristic-two determinant gradient*. We use both binary fibers of $D$.
2. *A canonical section at a scalar trace radical*, together with its pointed-record dependencies, gives an equivariant list test at each mark. Simultaneously at all nonzero marks and in every presentation, the source has a complete pointed record except on an event of probability $2^{-n+O(\sqrt n)}$. The time per point, including testing, matching records and local rescans for duplicate removal, is $2^{O(\sqrt n)}$ with polynomial working space. The lists may fail on exceptional inputs. A successful source occurrence must appear in transported form at its image under every isomorphism, and matching occurrences recover all realizing maps. The target is arbitrary.
3. Use [the total cube algorithm](../TensorMeanTime/Cubes.md) at $s=\lfloor n/2\rfloor$ as the final fallback. Its maximum time over presentations and targets has second-moment norm at most $2^{n/2+O(\sqrt n)}$. Cauchy–Schwarz therefore bounds its mean contribution on the union of the preceding exceptions by $2^{O(\sqrt n)}$.

All dependencies are informal research results. There is no appeal to a worst-case complexity classification of $D$.

## 2. Uniform-preserving reduction to a single scalar

**Lemma.** The entire vector $v(A)$ can be computed using $O(n^4)$ calls to $D$, each on an array obtained by a fixed invertible linear operation on the $n^3$ entries. Moreover the conjugates of all these operations by the three-mode group number at most $2^{O(n)}$.

Write $f(x)=\det A(x)$ as a formal polynomial, of degree $n$. In $\sum_x x_c f(x)$ a monomial survives exactly if every variable except possibly $x_c$ occurs in it. Thus
$$
 v_c=D(A)+\sum_{j\ne c}
    [x_j^2\prod_{i\ne j,c}x_i]f.
$$
The squarefree coefficient is $D$ by the determinant expansion. Denote the repeated-slice coefficient by $b_{jc}$. Let $P_i$ be projection onto row $i$ by left multiplication. The repeated slice must be used at two distinct rows, so
$$
          b_{jc}=\sum_{1\le i<l\le n}
                 D(P_i A_j,P_l A_j,A_{\ne j,c}),
                 \tag{1}
$$
where the two designated entries occupy the $j,c$ positions. For each unordered pair of rows the split into those two separate matrices counts each determinant term once. A direct use of (1) would query a singularly distributed pencil.

For $i<l$ take an invertible $S$ with $S+P_i$ invertible as well. The row swap of $i,l$ works since both two-by-two blocks have determinant one. Set $Q=P_l$. Then the summand in (1) is exactly
$$
       \sum_{U\in\{S,S+P_i\}}\sum_{\epsilon=0}^1
             D(U A_j,A_c+\epsilon Q A_j,A_{\ne j,c}).
             \tag{2}
$$
This follows by multilinearity, with both changes made using the **original** $A_j$. Every query is triangular on the two slices with invertible diagonal, hence preserves uniformity. At $n=1$ the original $D$ alone suffices.

Each operation has the form identity plus
$$
       E_{jj}\otimes(U-I)\otimes I+
                    E_{cj}\otimes\epsilon Q\otimes I
$$
in array coordinates. Conjugation by independent basis changes preserves this description as a sum of two tensor products with bounded-rank first and second matrices. The possibilities for each of these bounded-rank matrices number $2^{O(n)}$ by rank factorization. This proves both claims. In particular the reduction need not pay for all $2^{\Theta(n^2)}$ possible basis changes when using a bound on $W$.

## 3. The uniform algorithm

Compute $v$ completely on both inputs. If the source value is zero use the fallback. Otherwise a vanishing target value rules out a transporter. For nonzero marks, if the source list fails use the fallback. On success use pointed comparison and remove duplicates. Every transporter maps the source vector exactly to the target vector. This explains the procedure provided that the cost of evaluating $v$ on the target can be controlled.

To obtain an all-target time bound one must guard against arbitrary slow targets. For the moment assume the parity routine has a known worst-case bound $L(n)$. Then simply charging that bound per call gives a uniform total comparison of mean at most $\operatorname{poly}(n)L(n)+2^{O(\sqrt n)}$. For a mere moment bound, the following certification issue arises. The source calls are bounded in norm by
$$
      \operatorname{poly}(n)\,2^{O(n/p)}\|W\|_p
$$
by the lemma, using the maximum over the $2^{O(n)}$ conjugate operations and the sum of their $p$th moments. This estimate accounts for isomorphic presentations of the target. A fast source and a slow **nonisomorphic** target could make the naive algorithm arbitrarily expensive. A timeout on a single presentation by itself cannot certify rejection.

This proves Theorem 2 with its stated target restriction. The all-target result in Theorem 1 avoids this problem entirely.

## 4. Nonuniform orbit sampling for all targets

Denote the full runtime to compute $v(A)$ by $L(A)$. Use (2) and allow a direct exhaustive summation of the defining expression for $v$ as a second method. Run alternately until one finishes, so that the worst time is at most $2^{O(n)}$ and
$$
                 \mathbb E_A L(A)\le\operatorname{poly}(n) M(n)
$$
by uniform preservation. Equivalently, give the first method a known budget of $2^n$ times a polynomial and switch thereafter. Both answers are exact.

For each input $A$ and budget $b$ equal to a power of two up to the worst bound define
$$
            P_b(A)=\Pr_g[L(gA)\le b],
$$
where $g$ is uniform in the product of the three general linear groups. This quantity is constant on the entire orbit. There exists one list of $O(n^3)$ group elements, independent of $A,b$, for which every empirical fraction $\widehat P_b(A)$ differs from $P_b(A)$ by at most $1/8$. Indeed, independent samples violate a fixed inequality with probability at most $2\exp(-m/32)$ for $m$ samples by the bounded Bernoulli tail inequality. Sum over at most $2^{n^3}O(n)$ choices. The list is the advice, using $O(n^5)$ bits. A finite exhaustive test of advice is possible by enumerating arrays and group elements. Its cost lies outside the theorem.

Try successive powers of two until at least half of the advised source trials finish. At that budget use any completed source vector, transporting back by the known basis change. Test the same list and budget on the target. If none completes, reject. Indeed the source empirical fraction forces $P_b(A)\ge3/8$. An isomorphic target would therefore have empirical fraction at least $1/4$. Otherwise use any completed target vector transported back. Run the exact comparison of §3, including the fallback as required.

For each source let $\mu(A)=\mathbb E_g L(gA)$. All budgets at least $4\mu(A)$ have true completion fraction at least $3/4$ by Markov, so the doubling process stops by $8\mu(A)$, or earlier at the known worst bound. The total time used for the two vector computations and the timeout check is at most $\operatorname{poly}(n)\mu(A)$, simultaneously for all source presentations and arbitrary targets. Averaging $\mu$ gives $\mathbb E L$ by uniform invariance. The pointed comparison and fallback charges in §1 now prove Theorem 1.

**Variant.** The same argument works for a subroutine that can return an explicit failure and is always correct when successful, provided a complete exact method is run under the fallback budget. For example, if the parity routine declines with raw probability $\epsilon$ at cost $M$ in mean, simply complete each declined scalar query by summing determinants over all binary labels. This gives the previous estimate with $M$ replaced by $M+2^n\operatorname{poly}(n)\epsilon$.

A sharper variant allows a larger decline probability. Instead run the entire vector reduction without completing individual declines, marking the trial unsuccessful if it contains one. Its failure probability under a uniform input is at most $O(n^4)\epsilon$. Stop the budgets at the full exponential scale used above. If fewer than half the advised source trials ever succeed by then, use the total cube comparison at once. This event in any presentation implies an orbit failure probability of at least $3/8$, including the probability of timing out. The latter is at most $\operatorname{poly}(n)M/2^n$ in mean. To bound the cost of repeated scans when a large fraction of the orbit fails, cap the entire sampling phase instead at $2^{n/2}$ times a polynomial. For sources with orbit decline probability at most $1/4$ and orbit mean trial cost $\mu(A)$, the process stops by $16\mu(A)$ or pays at most that much before resorting to fallback. The other sources cost at most the cap. The chance of resorting to fallback through this mechanism, including the maximum over presentations, is at most
$$
       \delta=\min(1,\operatorname{poly}(n)(\epsilon+M2^{-n/2})).
$$
For the fallback on this event use the polynomial-overhead estimate of [the unmarked cube proof](../TensorMeanTime/Unmarked.md) with norm order $p=\lfloor c\sqrt n\rfloor$ and maximum storage. Hölder gives mean charge $2^{n/2}\operatorname{poly}(n)\delta^{1-1/p}$. Thus a raw uniform scalar routine of mean $2^{o(n)}$ with *detected* decline probability $2^{-n/2+o(n)}$ also suffices for exact subexponential mean comparison with advice. This variant does not tolerate unflagged wrong scalar answers.

## 5. What remains

The analytic reduction uses only a bit of information per query, with all queries on cubes of the same size and each separately uniform under the raw draw. It gives a conditional route to the desired exponent. The direct binary determinant sum still takes exponential time, and the advice proof neither produces a subexponential scalar routine nor removes the arbitrary-target obstacle for a uniform mean-only oracle. The older restricted determinant-probe lower bounds concern a different access model. No unconditional subexponential comparison claim follows here.
