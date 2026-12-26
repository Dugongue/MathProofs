# Rank-only deterministic simultaneous repair at the exact mixed threshold

Let $A$ be a symmetric bilinear form on a direct sum of explicitly based spaces at $n$ sites over any field. An explanation is a symmetric ideal $L$ of rank at most $r\ge1$ whose nonzero row combinations have site support at least $\Delta$, together with a trusted set $H$ missing at most $p$ sites. On $H\times H$ the observation has at most $a$ erroneous blocks per row site. Entries outside this square are unrestricted. Take $1\le\Delta\le n$.

**Theorem 1.** If
$$
 \Delta>\max\{3p,\ 2p+2(r+1)a\},
$$
a deterministic algorithm in $f(r)N^{O(1)}$ operations in explicit input length $N$ returns a single symmetric form of the true rank agreeing with **every** explanation on its entire trusted square. The parameter factor is independent of both error budgets, field size and local dimensions.

This attains the universal feasibility threshold of [Mixed Corruption Threshold](../MixedCorruptionThreshold/MixedThreshold35.md). We do not require the output outside all trusted squares to be canonical. For $\Delta>3p+2a$ in addition, the output can be made permutation-equivariant and natural under independent local basis changes.

The previous [rank-only repair theorem](../RankOnlyMixedRepair/RankOnly40.md) required slack at the triple-overlap threshold. We remove it using two ideas. The first is a family of small samples that works on average even after an **unknown** deletion of sites. The second is to align candidates by requiring a transition on a sufficiently large set relative to the domain of the other candidate. A triple overlap need only determine a transformation uniquely. It never needs to supply a basis to the search.

## 1. Sampling the maximum mass of a proper flat

A list of $m$ subspaces of a $j$-dimensional space is given conceptually, with $1\le j\le r$. For a subspace $F$, write $g_F(i)=1$ if the $i$th space lies in $F$, and $0$ otherwise. Let $\mu$ be the maximum mean of $g_F$ over proper $F$. We allow zero subspaces.

**Lemma 2.** For $0<\epsilon\le1$, there is a deterministic collection of equal-sized samples, with repetitions, depending only on $m,r,\epsilon$, with the following properties after padding to $M\le C m$ by zero subspaces for an absolute constant $C$.

- There is one sample per padded site. Sample size $b$ depends only on $r,\epsilon$. Every padded site occurs exactly $b$ times in the collection.
- The average of the sample maxima of the mean of $g_F$ over proper $F$ is at most $\mu+\epsilon$, where $\mu$ uses the padded list.
- Construction takes $f(r,1/\epsilon)m^{O(1)}$ time.

In particular the same family works for every choice of which sites are replaced by zeros. The maxima can use different subspaces in different samples.

### Constant degree graphs

We include a construction. Fix a sufficiently large power of two $d$. On the binary group of order $d^4$ take a graph of $d$ translations whose averaging operator has norm at most $1/16$ on centered functions. For existence choose independent shifts. For each nonconstant binary character the sum of its values on the shifts has probability at most $2\exp(-d/512)$ of exceeding $d/16$ in absolute value, by the exponential moment bound $\cosh t\le\exp(t^2/2)$. Use the union bound and the orthogonal character basis. One may fix the first working list by finite enumeration independent of all input. Translations have inverse ports given by the same shift indices.

Starting with one vertex and $d^2$ loops build regular undirected multigraphs of degree $d^2$, increasing vertex count by $d^4$ each time. Give each edge a local port at each endpoint, with reversal an involution on vertex-port pairs. In the two-step graph the ports are ordered pairs of old ports and reversal uses the two reverse ports in reverse order. For the new graph the vertices are pairs of an old vertex and a two-step port. Move on the port by a translation of the fixed graph, apply the two-step reversal, then translate the resulting port again. Choosing both translations gives $d^2$ moves, reversed by interchanging the choices.

If the old averaging operator has centered norm at most $1/4$, the new one does too. Indeed write the port averaging operator as $E+R$ with $E$ averaging exactly over the ports of each vertex and $\|R\|\le1/16$. Let $U$ be the reversal permutation. On centered functions $EUE$ has norm at most $(1/4)^2$ since it applies the old two-step walk to vertex averages. The remaining three terms in $(E+R)U(E+R)$ have total norm at most $2/16+1/256$. This proves the assertion by induction in the uniform Euclidean norm. Use the least graph size $M\ge m$, so $C=d^4$ works. Let $P$ denote its averaging operator.

### Heavy subspaces of bounded dimension

Take $\delta=\epsilon/(4r)$ and $\rho=\delta/(16r)$. For $l=0,\dots,j-1$ put $\tau_l=\mu+2(l+1)\delta$, with $\tau_{-1}=\mu$. We show that after a bounded number of walk steps, at all subsequent lengths $t$, the fraction of vertices $x$ with
$$
 P^t g_F(x)>\tau_l
$$
for some subspace of dimension at most $l$ is at most $(l+1)\rho$. This implies the lemma since $2r\delta+r\rho<\epsilon$.

For $l=0$ there is only one subspace, so this follows from the centered norm bound and the second moment inequality. Suppose the assertion holds for $l-1$. At any sufficiently large walk length $t$, call a vertex $y$ exceptional if it violates the preceding assertion's threshold for dimension $l-1$. The fraction of exceptional vertices is at most $l\rho$. At each nonexceptional $y$, list the $l$-dimensional spaces $F$ with
$$
 P^t g_F(y)>\tau_{l-1}+\delta.
$$
There are at most $B=\delta^{-l}$ such spaces. In $l$ independent draws from the endpoint distribution at $y$, the probability of drawing subspaces inside a specified such $F$ and spanning it is at least $\delta^l$. While the span is proper in $F$ its mass is at most $\tau_{l-1}$, so the next draw has probability at least $\delta$ to enlarge it inside $F$. Once full, a draw inside still has probability at least $\delta$. The spanning events are disjoint.

For a fixed $F$ the proportion of vertices listing it is at most $16^{-t}/\delta^2$ by the centered norm bound. On exceptional vertices use empty lists. There are only finitely many listed names, regardless of the field.

Here is a quantitative detail to handle the exceptional vertices. Choose a walk length $u$ so large that the fraction of starting vertices whose $u$-step probability of landing in the exceptional set exceeds its density by $\delta/4$ is at most $\rho/3$, by the same norm bound. Here $l\rho\le\delta/16$.

At each $x$ witnessing a violation at length $t+u$, select one witnessing $F$ of dimension $l$ by extending the subspace if needed. At least $\delta$ of its $u$-step probability must land at a vertex where $P^t g_F>\tau_{l-1}+\delta$, since the value at $x$ exceeds this cutoff by $\delta$ and all values are at most one. Except for the $\rho/3$ fraction just bounded, at least $\delta/2$ must land at vertices listing this $F$.

Let $X_F$ be the vertices choosing name $F$ and $Y_F$ those listing it. Write $\nu$ for uniform measure. The total probability of a chosen name being listed at the other end of a stationary $u$-step walk is at most
$$
 \sum_F \nu(X_F)\nu(Y_F)
   +4^{-u}\sum_F\sqrt{\nu(X_F)\nu(Y_F)}
 \le 16^{-t}/\delta^2 +4^{-u}\sqrt B.
$$
This is the centered norm inequality followed by Cauchy-Schwarz, using disjoint choices and list size at most $B$. Choose $u$ larger if necessary and then $t$ large enough that the right side is below $\rho\delta/4$. These choices depend only on $r,\epsilon$, and the inductive threshold. The fraction of violating vertices is then at most $\rho/3+\rho/2$, proving the induction for all sufficiently large lengths.

Use all endpoint walks of such a length from each starting vertex as its sample. The size $b$ is the degree raised to this fixed length. Regularity and symmetry give the exact multiplicity at every endpoint. This proves Lemma 2.

## 2. Candidate generation and basis tests

We use Sections 1 and 2 of [Rank-Only Mixed Repair](../RankOnlyMixedRepair/RankOnly40.md). The precise tools are as follows.

- A deterministic list procedure for a matrix of predictors with at most $r$ columns, rows grouped in sites, finds every whole-site linear fit for which on some set of correct sites every nonzero coefficient vector gives a prediction of weight at least $v>0$ and at most $2v$ sites are outside that set. It suffices to test the resulting list at the required tolerance. The procedure guesses spanning correct sites by the hidden span theorem and solves for all target columns simultaneously.
- Under $\Delta>2p+2sa$ with $s=r+1$, that procedure and hidden span search generate a list of symmetric matrices $T$ of rank at most $r$. For each explanation of rank $k$ the list includes some $T$ of rank $k$ agreeing with $L$ on $H\times H$. Briefly, the test for a row to belong to the span of at most $r$ observed pivots uses tolerance $p+sa$. On trusted independent pivots a true relation at a trusted site has correct positions retaining support at least $\Delta-p-sa>p+sa$, and a false relation cannot pass by $\Delta>2p+2sa$. Thus good rows outside the pivot span are detected, with at least $\Delta-p$ such sites before full rank. This suffices for the site version of hidden span search. At a good spanning prefix the coefficient rows on $H$ are true. Fitting the observed pivot columns to these coefficients at tolerance $p+a$ retrieves the true principal pivot matrix and gives the stated candidate. Neither step uses the triple-overlap slack.

Both tools cost $f(r)N^{O(1)}$. The zero candidate can be accepted if at least $n-p$ row sites of $A$ have weight at most $p+a$. In their intersection with $H$ the ideal rows then have weight at most $2p+2a$, so vanish, forcing rank zero since these sites miss at most $2p$. The zero case necessarily passes this test.

For a positive-rank candidate write $T=PJP^{\mathsf T}$ with $P$ of full column rank $j$ and $J$ symmetric nonsingular. A basis $B$ is a set of at most $j$ sites whose $P$ rows span. Choose any $j$ independent scalar rows there, denoted by $R$. Thus $P_R$ is invertible.

Fit each observed scalar row against the observed rows $R$ at tolerance $p+sa$, forming coefficients $C^B$, using zero on failure with a separate failure flag. Include a site in $D_B$ if all its fits succeeded and its returned coefficients equal $P_i P_R^{-1}$. Require $|D_B|\ge n-p$. Additionally fit the observed scalar columns $R$ against $C^B$ at tolerance $p+a$, and require success with coefficient matrix equal to $T[R,R]$. In both steps use verified list fits, making an arbitrary single choice on ambiguity. Call such a basis valid.

Fix an explanation. For any candidate of rank $k$ agreeing on $H\times H$, every basis inside $H$ is valid with $H\subseteq D_B$. Indeed on $H$ the pivot rows form an ideal basis and the preceding fit guarantees give exactly the correct coefficients and pairing.

Conversely suppose $j\le k$ and $B\subseteq H$ is valid. For $i\in D_B\cap H$ the returned expressions hold on the full ideal rows, since failure would give a nonzero ideal combination of weight at most $2p+2sa$. These sites span the true rank since they miss at most $2p$. Hence $j=k$ and the ideal pivot rows are independent. Thus $C^B$ is correct everywhere on $H$ and the principal column test supplies the true pairing. In a factorization $L=QKQ^{\mathsf T}$ use the frame giving $Q_R=P_R$. It follows that $K=J$ by the principal test, and $P_i=Q_i$ on $D_B\cap H$.

All valid bases inside $H$ induce the very same frame. For two such bases the intersection of their $D_B$ sets with $H$ misses at most $3p$ sites. On it the ideal coordinates span and both frames agree with $P$, so the transition is the identity.

## 3. Which sites carry certified coordinates?

Take a pool by extracting and removing a basis of the remaining $P$ row span for $\Delta$ rounds, stopping if zero, with at most $j$ sites taken per round even after a drop in rank. Thus the pool size $m$ is at most $r\Delta$. If a nonzero prediction has support at least $\Delta-p$ **inside $H$**, its support inside the pool intersected with $H$ is at least $\Delta-p$. Indeed the functional either exhausts all its support or sees at least $\Delta$ different sites in the pool, of which at most $p$ lie outside $H$.

Apply Lemma 2 on the pool with $\epsilon=1/(8Cr)$. Use a sample's actual positions, including repetitions, but never take dummy sites in bases. For each site $i$ and each sample find the fewest positions whose removal kills every valid basis $B$ in that sample satisfying $i\in D_B$. A basis is present if each of its sites has at least one remaining copy. All tests use the original full input. Sum these costs over samples, dividing by $b$. Let $W_T$ consist of the sites where this normalized cost exceeds $p$. Keep the candidate if $|W_T|\ge n-p$.

For soundness each $i\in W_T$ has a valid witness $B\subseteq H$ with $i\in D_B$. Otherwise removing all copies of the absent sites of $H$ kills all its witnesses, at normalized cost at most $p$. Thus for $j\le k$ any kept candidate has rank $k$ and, by the common frame in Section 2, has the correct pairing and coordinates on $W_T\cap H$.

For completeness take a rank-$k$ candidate exact on $H\times H$. The trusted $P$ design has minimum support at least $\Delta-p$ and this persists in the pool on trusted sites. Apply the lemma conceptually replacing every untrusted local space by zero. The global maximum proportion in a proper flat is at most $1-(\Delta-p)/M$. Hence the sum over samples of the minimum trusted support, divided by $b$, is at least
$$
 \Delta-p-\epsilon M\ \ge\ \Delta-p-\Delta/8\ >p .
$$
In every sample, to kill all witnesses of $i\in H$ one must kill every trusted basis, since all are valid and include $i$ in $D_B$. The cost is therefore at least that sample's minimum trusted support, interpreted as zero if the trusted positions do not span. This proves $H\subseteq W_T$.

Keep just the minimum-rank survivors. Their rank is $k$ and for each explanation at least one survivor has its whole trusted set in its certified domain.

## 4. Comparing domains in one direction at a time

Write the factors of survivors $T,V$ as $(P_T,J_T)$ and $(P_V,J_V)$. For a site $i\in W_T$, require the following test against **every** survivor $V$. Seek a nonsingular $g$ with
$$
 J_T=gJ_Vg^{\mathsf T},\qquad
 |[n]\setminus W_T|+
 |\{x\in W_T\cap W_V:P_T(x)g\ne P_V(x)\}|\le p.
$$
When $i\in W_V$, also require $P_T(i)g=P_V(i)$. Use the whole-site fit list from Section 2 on the common domain with predictor $P_T$ and target $P_V$, retaining one solution passing all checks. If none is listed, the test fails. The budget counts the sites absent from the source domain, while sites absent solely from the target domain have no charge.

For soundness, fix one explanation and align all survivors in its frame for analysis using Section 3. In these coordinates **every passing transformation is the identity**. Indeed the matching sites in $H\cap W_T\cap W_V$ lose at most $p$ from the complement of $H$, at most $p$ from the complement of $W_V$, and at most $p$ more by the displayed test. The remaining ideal rows span by $\Delta>3p$. This is the only uniqueness assertion needed of the search.

For completeness let $T$ be a survivor exact on $H\times H$ with $H\subseteq W_T$. For each $i\in H$ and any $V$, the true transformation matches on $H\cap W_V$, and passes the budget because the source omissions and disagreements are disjoint subsets of the complement of $H$. It also matches $i$ if required. On that correct set every nonzero prediction has weight at least $\Delta-2p>p$. The common domain has at most $p$ other sites. The fit list therefore really does find this transformation. No completeness claim on arbitrary pairs of spurious domains is needed.

Use any survivor as reference. For every site passing all tests from at least one source containing it, transport its coordinates by the returned transformation from that source to the reference. If two passing sources contain the same site, the test from one to the other forces equality there in the common frame. Thus all choices of passing witnesses give the same coordinates in this frame. At the remaining sites put zero. Use the reference pairing to return a symmetric product. For every explanation its entire $H$ is covered by completeness and has correct coordinates by soundness, so its square is exact and the rank is $k$.

All sample subset searches cost only a rank factor per sample, and there are polynomially many further operations and fit calls apart from rank factors. This proves the time bound.

When $\Delta>3p+2a$, feed the coordinates on the covered domain into the equivariant completion of [Rank-Only Mixed Repair, Section 5](../RankOnlyMixedRepair/RankOnly40.md). Its hypothesis is that the domain misses at most $p$ sites and is correct on the intersection with each trusted set in a suitable frame. Both hold here. That argument fits full rows, then prunes label lists to their greatest agreement system, giving the asserted canonical version. $\square$
