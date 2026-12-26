# Deterministic pivot search with adversarial exceptions

We give a deterministic way to find an independent spanning pivot sequence when span tests can behave arbitrarily on an exceptional set. The underlying vector configuration is hidden. A test at one good basis of a flat can give different answers on the exceptional points from a test at another good basis of the very same flat.

Applied to principal matrix repair, this removes both the restriction on projective diversity and the extra rank factor in the deterministic site budget. The field can be infinite.

## 1. Hidden spanning problem

Let $[n]$ index an unknown good set $G$ and its complement $B$. Good indices represent vectors $v_i$ in a vector space over any field. Their span has dimension $k\le r$, where $r\ge1$ is supplied. Suppose for each proper subspace $H$ of this span
$$
 F_H=\{i\in G:v_i\notin H\},\qquad |F_H|\ge 32|B|.
$$
In particular $F_H$ is nonempty.

There is a test on an ordered prefix of at most $r$ indices returning a set of indices. Whenever the prefix is good and independent with span $H$, the returned set $Z$ satisfies
$$
 F_H\subseteq Z\subseteq F_H\cup B.
$$
Here $F_H$ is empty for the full span. For other prefixes the answers are arbitrary. There is no need to recognize good indices or compare hidden subspaces.

**Theorem 1.** In $(r+2)^{O(r^2)} n^{O(1)}$ elementary operations and that many tests, a deterministic algorithm lists prefixes including at least one all-good basis. The algorithm only uses the tests, $n$ and $r$. Consequently a reliable acceptance procedure which accepts every good basis can be used to find an accepted answer within the same bound times the cost of the procedures.

The key is to use the same collection of orders at many stages. For a fixed hidden span, many orders provide a good extension uniformly over every possible prefix representing that span. A small neighborhood of these orders provides several independent extensions at once, to a larger span shared by many neighborhoods. This second feature permits reusing the same seed throughout the search.

## 2. Orders and a graph on their seeds

Take $m=\lceil\log_2(8n)\rceil$. Embed the indices distinctly into binary vectors of length $m$. A seed consists of $3m-1$ bits. Use $2m-1$ bits for the diagonals of a binary Toeplitz matrix $T$ of order $m$ and the other $m$ bits for a vector $c$. Order the indices by the binary integers $Tx+c$, breaking ties by index.

Under a uniform seed these integers are uniform and pairwise independent. Indeed $Tz$ is uniform for each nonzero binary vector $z$. If $j$ is its first nonzero index, the successive row outputs have fresh independent diagonal bits at offsets $i-j$ when entries are indexed by row minus column. The independent translation gives the assertion for each pair.

For fixed proper $H$ call a seed successful if the first index of $F_H\cup B$ in its order lies in $F_H$. This first index is then the answer obtained by taking the first index of **any** allowed $Z$ at that span. More than half the seeds are successful. To see this, use the first $\lceil4\cdot2^m/|F_H|\rceil$ possible integer values as a bin. The expected good count from $F_H$ in it lies between $4$ and $5$, and its variance is at most its mean. Thus the probability of no such index is at most $1/4$. The expected count from $B$ is at most $5/32$. The union bound gives the claim.

On the binary seed space $\Omega$ of size $M=2^{3m-1}$ construct an undirected regular multigraph whose normalized adjacency $P$ has norm at most $1/4$ on mean-zero functions. Its degree is $O(\log(2n))$. We give details to avoid a randomness assumption in the construction.

Take $d=128\log_2 M$ shifts in the binary group and connect each point by these translations. First regard shifts as independent and uniform. For each nonconstant binary character $\chi(x)=(-1)^{u\cdot x}$ and both signs form the potential terms
$$
 (5/4)^{\pm\sum_{j=1}^d \chi(t_j)}
$$
for shifts $t_j$. Their total expectation is $2(M-1)(41/40)^d<(5/4)^{d/4}$, since $(41/40)^4/(5/4)<9/10$ and $(9/10)^{32}<1/4$. Choose each shift to minimize the conditional expectation, enumerating the $M$ options with rational arithmetic. This is polynomial in $n$. Every resulting absolute character sum is less than $d/4$. The characters are an orthogonal basis by cancellation and translation multiplies each by its value on the shift, proving the norm bound.

Write $B_t(x)$ for the ball of radius $t$ about seed $x$. We shall use two consequences.

1. For any partition into classes of proportions $p_C$, a stationary random directed edge has endpoints of different classes with probability at least
$$
 (1-1/4)\left(1-\sum_C p_C^2\right).
$$
Indeed decompose each indicator into its mean and centered part in the normalized inner product, and bound its correlation with its one-step translate by $p_C^2+(p_C-p_C^2)/4$.
2. If $S$ has proportion at least $1/2$, the fraction of $x$ for which $B_t(x)$ misses $S$ is at most $16^{-t}$. On such points $P^t1_S$ vanishes, and its mean square deviation from the mean $\mu$ is at most $16^{-t}\mu(1-\mu)$. Divide by $\mu^2$.

## 3. A common span appears

Fix any proper $H$. Give each successful seed $y$ the vector $w_y$ of its first index from $F_H\cup B$, and each other seed the zero vector. For analysis define
$$
 W_l(x)=H+\operatorname{span}\{w_y:y\in B_l(x)\}.
$$
Every $W_l$ takes the value $H$ on less than half the points.

**Lemma 2.** For some $0\le l\le 8r$ there is a strict enlargement $H'$ of $H$ with $W_l(x)=H'$ for at least half the seeds.

If no value has proportion at least half, apply the first graph bound to the classes of $W_l$. Different subspaces occur across a random edge with probability at least $3/8$. In at least one orientation of every differing edge the second subspace is not contained in the first. In that orientation $W_{l+1}$ at the first endpoint has strictly larger dimension than $W_l$ there, since it contains both subspaces. Thus the mean dimension increases by at least $3/16$ in one step. It cannot do so for $8r$ steps as it never exceeds $r$. This proves the lemma.

Starting at zero, repeatedly apply the lemma until reaching the full span. This gives a fixed chain
$$
 0=H_0\subsetneq H_1\subsetneq\cdots\subsetneq H_t,\qquad t\le r.
$$
For each step fix the corresponding set of at least half the seeds and the radius at most $8r$. By the second graph bound, some single root $x$ has its radius-$r$ ball meeting every one of those sets, since $r16^{-r}<1$. For each step from $H_i$ to $H_{i+1}$, all vectors needed to extend a basis can therefore be chosen from successful orders within $B_{9r}(x)$, using success relative to $H_i$. In detail, choose a center in the intersection, then take a basis modulo $H_i$ from its witnessing ball. All nonzero contributions there are precisely from successful seeds.

### Algorithm

Try each root, each length up to $r$ and each composition of that length into positive segment lengths. Include the empty prefix. For each pivot position try each seed in $B_{9r}(x)$. At the beginning of a segment, test the prefix obtained from the preceding segments and **freeze that answer for the whole segment**. For each position in this segment take the first index of the frozen answer under the assigned order. Discard a nonempty segment on an empty answer.

In the chain just constructed use the successive dimension increments as lengths and the chosen basis seeds in each segment. Inductively the prefix tested has exactly the intended span, so each order retrieves the specified good index regardless of the behavior on $B$. The final prefix is a good basis. No actual knowledge of the chain is used.

There are polynomially many roots, at most $2^{r+1}$ length and composition choices, and at most $(d+1)^{9r^2}$ assignments per choice. Absorbing the logarithmic powers of $n$ into the parameter factor and a polynomial proves Theorem 1.

## 4. Deterministic principal repair at the global error scale

Let a symmetric observation $A$ on $n$ sites admit a symmetric ideal $L$ of rank at most $r$, with every nonzero row combination supported on at least $\Delta$ positions, $1\le\Delta\le n$. At most $p$ sites can have arbitrary incident corruptions, and at most $m_0$ further ordered entries can be wrong. Put
$$
 s=r+1,\qquad h=\lfloor\Delta/(128s)\rfloor,\qquad
 \beta=p+\lfloor m_0/(h+1)\rfloor .
$$

**Theorem 3.** If $\beta\le\Delta/128$, a deterministic algorithm returns a permutation-equivariant symmetric matrix of the true rank. For each admissible explanation it agrees with the ideal on a principal square missing at most $p+3m_0/\Delta$ sites. Its cost is $(r+2)^{O(r^2)}n^{O(1)}$ field and elementary operations with the usual rational linear programming cost for the fractional certificate. The field is arbitrary. In particular the site allowance may be of order $\Delta$ at the same time as the global allowance is of order $\Delta^2/(r+1)$.

We use the following results with their stated parameters.

- [Global Error Threshold, Sections 2–4](../GlobalErrorThreshold/GlobalSpread30.md) gives a deterministic fit at tolerance $u$ from at most $r$ predictors, exact whenever each nonzero coefficient vector gives a prediction of weight greater than $2u$. On other inputs only verified fits are returned. Its candidate procedure accepts a prefix of independent light rows spanning the ideal. This uses the weighted support test of Section 2 there and the fractional covering test in Section 4.
- [Principal Agreement Cores, Sections 2–3](../PrincipalAgreementCores/AgreementCore31.md) converts **any** passing candidate to the same equivariant answer with the stated deletion and rank guarantees. These fit, certification and output procedures take $(r+2)^{O(r)} n^{O(1)}$ operations. The randomized part of the earlier bound was the search for a passing prefix.

For clarity fix any explanation. Let $G$ consist of sites outside the exceptional set with at most $h$ further errors. Its complement has size at most $\beta$. Give good sites their ideal row vectors. They span the full row space, since otherwise a functional killing their span but nonzero on that space gives a nonzero column combination of support at most $\beta$, contradicting symmetry and the support promise. For a proper subspace $H$ the same argument gives at least $\Delta-\beta$ good rows outside it, enough for Theorem 1.

Given a prefix, fit each observed row to its observed pivot rows at tolerance $u=p+sh\le\Delta/64$. Return the indices failing this test. At a good independent prefix the nonzero prediction weights are at least $\Delta-u$. An ideal dependence for a good site is observed with at most $u$ errors, counting the common exceptional set just once. Conversely any returned fit for a good site must express the true relation, since its failure in the ideal would have weight at most $2u$. Thus the test has precisely the property of Theorem 1, even if the bad indices behave differently at every prefix.

Apply the deterministic list construction. For each listed prefix use the cited candidate procedure. Explicitly, assemble the fit coefficients into a matrix $C$ with pivot identity rows and zero on failure, fit the observed pivot columns against $C$ with tolerance $u+\beta$ to give a symmetric matrix $D$, and test $CDC^{\mathsf T}$. Skip failed or nonsymmetric fits. For a good basis prefix the coefficients on $G$ are true, so $C$ has minimum nonzero prediction weight at least $\Delta-\beta$ in positive rank. The pivot column fits recover the ideal pivot square, and the product is exact on $G\times G$ by symmetry. Its spread suffices and the fractional cover can charge all sites outside $G$ individually, leaving at most $h$ errors per row on $G$. The zero prefix works in rank zero. Hence a passing candidate is found. The cited agreement-core conclusion finishes the proof. $\square$

The order construction, the graph and its ball search are independent of matrix entries. They only require the good part of a test answer to depend on the hidden span, with a fixed pool of possible bad indices. This is why the search does not need a finite field or a bound on the number of projective directions.
