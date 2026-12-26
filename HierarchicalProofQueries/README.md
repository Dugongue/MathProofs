# Adaptive proof queries with shared prefixes at several scales

**Theorem.** At every fixed positive depth, the verifier class below is exactly AM. The class permits polynomially many adaptive probes of a single exponentially large answer table. An exponential set of prefixes can each contain exponentially many questions. A prefix shared by many queries is charged once in the distributional hypothesis, however often the verifier switches back to that prefix.

This is a restricted-model collapse. It extends the independent-question setting of [Aaronson, Impagliazzo and Moshkovitz](https://arxiv.org/abs/1401.6848) in the direction of hierarchical dependence. The proof combines nested exchangeability, a second moment over rooted subtrees, and secret-sample approximate counting. All three arguments are given below.

## Model

Fix an input of length $n$. Lengths, time, circuit sizes and all polynomial budgets are bounded uniformly by polynomials in $n$. The verifier has a fixed polynomial-time constructible rooted tree of constant depth $H$, with $k$ nonroot vertices and all leaves at depth $H$. It uses $p$ independent fair bits. Starting with the empty root, it labels each nonroot vertex by a string, in any adaptive parent-before-child order. A vertex address is the sequence of labels on its path from the root. At each leaf it reads the value of a common fixed function $f$ at that address. Later choices can use all previous answers. Accepting runs must give distinct labels to siblings. An optional polynomial-time test specifies legal answers at each address, with at least one legal answer everywhere. Functions must be legal, with no complexity bound.

A reference circuit takes a prefix $a$ and $s$ fresh fair bits to sample a child label with distribution $\nu_a$. For a labeling $q$, write $a_v(q)$ for the address of the parent of $v$. A set $S$ of nonroot vertices is closed if it contains every nonroot ancestor of each of its elements. Put
$$
 \rho_S(z)=\prod_{v\in S}\nu_{a_v(z)}(z_v).
$$
This is a probability distribution, without requiring distinct sibling labels. For a measure $\mu$ on labelings let $\mu_S$ denote projection.

* On yes inputs there are a fixed legal function, a reference circuit and a submeasure $\mu$ of the accepting labeling distribution (over all tapes, without renormalizing) of mass at least $1/2$, such that for every nonempty closed $S$
$$
 \sum_z \mu_S(z)^2/\rho_S(z) \le D^{|S|}
 \tag{1}
$$
for a polynomial bound $D\ge1$. Positive mass over zero is forbidden and $0/0=0$.
* On no inputs every fixed legal function has acceptance at most $1/3$.

The reference circuit can depend on the honest strategy. No distributional promise is needed on no instances. The inclusion of AM follows by using a single chain with deterministic internal labels and the public challenge as the leaf label, taking the actual law for the reference. The issue is the converse.

## A random tree score

Let $R=\lceil 2^{25}kD\rceil$. At each sampled occurrence of a prefix independently generate $R$ children for each possible child slot of the verifier tree there, each with law $\nu_a$. Occurrences with identical strings are still generated separately. A choice $j$ of one column in $[R]$ at each of the $k$ vertices determines an embedded labeling $q(j)$. Let $\rho$ denote the full reference law. Given answers attached to the sampled leaves, define
$$
 Z=2^{-p}R^{-k}\sum_{r,j}
 \frac{\mathbf1[\text{on tape }r\text{ the verifier follows }q(j)
 \text{ with its attached answers and accepts}]}{\rho(q(j))}.
 \tag{2}
$$
Only positive denominators occur. A proposed embedding fixes labels by vertex even when the order of visiting vertices is adaptive.

For a fixed legal $f$ used on all the sampled leaves, write $\lambda_f$ for its accepting labeling subdistribution. Then $Z=R^{-k}\sum_j\lambda_f(q(j))/\rho(q(j))$. Its mean is at most the true acceptance, as unsupported mass drops out. For completeness replace $\lambda_f$ by the witnessing $\mu$, getting $Z_0\le Z$ of mean $w=\|\mu\|_1$.

Two independent uniform embeddings share precisely the vertices where the column choices match along the entire path from the root. Their shared set $S$ is closed, and the probability of any specified exact shared set is at most $R^{-|S|}$. Conditional on the column choices, the two labelings are independent reference draws given their common labels on $S$, which have law $\rho_S$. Indeed after any divergence even equal strings use distinct random seeds. Thus the contribution to the conditional second moment is $\sum_z\mu_S(z)^2/\rho_S(z)$, including $w^2$ for the empty set. It follows that
$$
 \operatorname{Var} Z_0\le (1+D/R)^k-1 \le 2^{-24}.
$$
Use $d=256$ independent trees and let $P$ be the product of their scores, $\gamma=(5/12)^d$. Honest answers give $P\ge\gamma$ except with probability at most $144d\,2^{-24}<1/100$ by Chebyshev and a union bound.

## Hiding the embeddings

We first record an elementary finite sampling fact. For $m$ iid objects $X_i$, let a strategy seeing their sorted multiset give each object an annotation $Y_i$ from an allowed nonempty set depending only on that object, using the same annotation on ties. Suppose the pairs $Z_i=(X_i,Y_i)$ take at most $b$ bits each. For $\ell$ marked positions in hidden order, their pairs are within total variation $\delta$ of the following law for polynomial $m$ in $b,\ell,1/\delta$.

Draw a latent variable $W$. Independently of it draw $\ell$ fresh iid objects. For each object independently draw an allowed annotation according to a kernel depending only on $W$ and that object. Independent annotations on ties are intentional here.

To prove this, put $W_h=(Z_1,\ldots,Z_h)$ and $a_h=H(Z_{h+1}\mid W_h)$ in bits. By exchangeability and conditioning $a_h$ decreases. For $m\ge L+\ell$ there is $h<L$ with $a_h-a_{h+\ell-1}\le(\ell-1)b/L$ by summing the differences. Conditional on $W=W_h$, the expected relative entropy of the next $\ell$ pairs from their conditional product is at most $\ell(\ell-1)b/L$ by the chain rule. Replacing each conditional object marginal by the original one while keeping its conditional annotation kernel adds exactly $\ell I(W;X_{h+1})$ in expectation. Use any allowed kernel on null inputs. Independence before conditioning and conditional exchangeability give
$$
 (m-h)I(W;X_{h+1})\le I(W;X_{h+1},\ldots,X_m)\le Lb.
$$
Take $L\ge 2\ell^2 b/\delta^2$ and $m\ge L+\ell+2\ell Lb/\delta^2$. Pinsker's inequality, forgetting $W$, and exchangeability give the assertion.

Arthur now generates a larger tree of pools. At each prefix the objects are single sampled child labels together with their entire recursively generated, sorted, **unanswered** descendant pools. Show Merlin only this recursively sorted tree, with multiplicities, using canonical encodings. An annotation consists of all the answers below an object, respecting local legality and identical annotations on ties at every sibling pool. At the last level the annotation is just a legal answer. Reject violations. Honest fixed functions respect all ties. For soundness an invalid response can be replaced in the analysis by any valid one since the protocol would reject.

In the hidden original order retain $dkR$ objects at the root and $kR$ in every retained lower pool. The root positions are divided among the $d$ trials and the child slots, with $R$ per slot per trial. At lower pools use $R$ per child slot and ignore extras. We can retain the unused positions too for the analysis. Hidden orders are never shown until annotations have been committed. The number of retained pools is at most $B=(dkR+1)^{H+1}$. Take $\delta=1/(100B)$ and choose pool sizes from the sampling fact **bottom up**. At each level $b$ includes the whole lower pool tree and all its annotations. As $H$ is constant, the resulting sizes and total communication remain polynomial.

Here is the exact description after rounding, up to total variation $1/100$ on the retained annotated trees.

1. At a pool draw a latent variable, possibly depending on its prefix and all ancestral latent variables.
2. Independently generate its retained child labels with law $\nu_a$. Below each occurrence independently recurse given its label and the current latent history. At a leaf draw the answer from a kernel of its address and ancestral latent variables.

Indeed apply the sampling fact first at the root. Conditional on its latent variable, each retained object is independently drawn in its original law and annotated from a kernel of that object. Conditional also on its label, the rest of that object is precisely a fresh sorted pool, and the kernel is a strategy annotating that pool. It has no access to the hidden ordering inside the object. Even on ties, conditional on sorted objects, their hidden internal arrangements have the original conditional laws independently, since annotations were functions only of sorted data and private randomness. Thus the same argument applies recursively inside each object. Replacing conditional laws one pool at a time costs at most $B\delta$ by the triangle inequality. All distributions are finite and can be chosen identically for identical prefixes and latent histories, with no dependence on marked slot numbers.

## Soundness despite repeated addresses across embeddings

Condition on the root latent variable in the rounded experiment. The $d$ trials are independent. For **one** fixed embedding in one trial and a prescribed labeling with distinct siblings, its probability of that labeling is $\rho(q)$. Given the labeling, its answers have exactly the law of evaluations of a random legal function sampled independently of the labeling, as follows.

Starting from the fixed root latent variable, sample one latent variable at every possible internal address from its kernel along that address. Use independent randomness at different addresses conditional on their ancestors. Finally sample one legal answer at each leaf address in the same way. This gives a distribution on whole tables. In the embedding no addressed vertex occurs twice because siblings are distinct. The kernels therefore reproduce exactly the required conditional joint law. Conditioning on labels has not biased any ancestral latent variables since label laws depend only on prefixes. The table distribution is the same for every embedding and every prescribed labeling. Labelings with repeated siblings score zero.

Consequently the conditional expected score in (2) is bounded by the average true acceptance for this table distribution. To see this directly, sum first over prescribed labelings, cancel $\rho(q)$, and then sum over tapes. Each fixed table and tape has just one actual adaptive path. On no instances the bound is $1/3$. This argument needs no joint global table coupling across different embeddings. By independence of trials given the root latent variable,
$$
 \Pr[P\ge 2^{-36}\gamma]\le 2^{36}(4/5)^d<1/100
$$
in the rounded experiment. In the actual protocol it is at most $2/100$. Only a bounded event was transferred, never an unbounded score.

## Implementing the comparison

Merlin first supplies the reference sampler. After obtaining the annotations Arthur reveals the retained ordered trees, keeping all seed bits secret. For each retained nonroot occurrence $u$ put $t_u$ equal to the number of seeds producing its label from its parent prefix. Let $T=\prod_u t_u$. Conditional on the public history, Arthur holds a uniform member of this product of seed sets. In fact given all ordered labels even in discarded pools the seeds are independent uniform members of their respective fibers, as each generating constraint now fixes just its own seed set. The retained fiber law depends only on the retained labels and prefixes, so forgetting discarded data preserves it.

Let $N$ count one tape and one embedding per trial passing the checks in (2), together with one compatible seed per retained occurrence **outside** the chosen embeddings. This set has polynomial-time membership with canonical encodings. Each choice multiplies the count by $T$ divided by the product of fiber sizes on the embeddings. Therefore
$$
 P=\frac{2^{skd}N}{2^{pd}R^{kd}T}.
$$
No probability evaluation is required. The following are the lower-set and secret-member upper-set methods of Goldwasser and Sipser and [Aiello and Håstad](https://johanhastad.se/szkin2rounds.pdf).

Merlin claims positive integers $N',T'$ within the polynomial bit bounds giving a ratio at least $\gamma$. Use two independent uniform binary affine hashes on the respective encodings, sending the challenges together.

* Hash the seed tuple to the smallest power-of-two range of size at least $256T'$. Give the hash and image and demand the original tuple. For $T'=T$ collision failure is at most $1/256$. For $T>2^{18}T'$ success is at most $1/512$ by counting images.
* Adjoin $2^{18}$ dummy choices to each counted member and hash to the largest power-of-two range of size at most $2^{18}N'/256$. Demand a member hitting zero. With $N'=N$ the expected hit count is at least $256$ and its variance at most its mean by pairwise independence, so failure is at most $1/256$. For $N<2^{-18}N'$ the mean is at most $1/512$.

The lower challenge is independent of the secret tuple, and existence of a lower hit is required regardless of the upper response. If $P<2^{-36}\gamma$ at least one bad inequality holds for every qualifying claim. Combining the bounds gives completeness above $2/3$ and soundness below $1/3$. The private-coin conversion of Goldwasser and Sipser, *Private Coins versus Public Coins in Interactive Proof Systems* (STOC 1986), followed by the [Babai–Moran constant-round collapse](https://doi.org/10.1016/0022-0000(88)90028-1), puts the language in AM.

## Consequences and scope

**Weak randomized search reductions.** Suppose an adaptive polynomial-time randomized procedure gives the correct decision with probability at least $2/3$ for every fixed choice function of a total polynomially balanced polynomial-time checkable relation. Suppose its queries have the tree format with distinct siblings on all runs, and on each input some fixed choice function has a correct-tape submeasure of mass $1/2$ satisfying (1) for some reference circuit. Then the language is in $\mathrm{AM}\cap\mathrm{coAM}$. Apply the theorem with each output bit as the acceptance condition. The procedure need only be correct against functions fixed before seeing its tape. This addresses a special case of the reduction setting in [Mahmoody and Xiao](https://eccc.weizmann.ac.il/report/2009/139/revision/2/download/). It leaves unrestricted weak reductions open.

**A family outside flat projection bounds.** For $n\ge 2$ use a full $n$-ary tree of fixed depth $H\ge2$. Each label has its sibling index and an $n$-bit payload. Independently at each internal vertex draw $n-1$ independent uniform payloads and take their bitwise exclusive-or for the last. The verifier may use any polynomial-time acceptance test. Take a reference child sampler with each index having probability at least $1/(2n)$ and uniform payload. Every proper subset of siblings has independent uniform payloads and the full sibling list costs an extra density factor $2^n$. Thus each closed projection has pointwise density at most $(4n)^{|S|}$ relative to its reference, which implies (1) even after restricting to accepting tapes.

In contrast, flatten the leaves into ordinary questions. Two sibling leaves share a uniform $n$-bit first payload. For any submeasure of mass $w\ge1/2$, project the pair onto those two payloads. Its diagonal masses $m_i$ are at most $2^{-n}$. Under any product reference the projected law is a product $p\otimes q$. If the collision sum is finite, Hölder gives
$$
 \sum_i m_i^{2/3}
 \le \left(\sum_i m_i^2/(p_i q_i)\right)^{1/3}
     \left(\sum_i p_i\right)^{1/3}\left(\sum_i q_i\right)^{1/3}.
$$
The left side is at least $2^{n/3}w$. The pair collision sum is therefore at least $2^n w^3$ even after projection, and before projection it is at least as large by Cauchy–Schwarz. The distinction concerns the very same query distribution, without claiming a language separation or a priority result.
