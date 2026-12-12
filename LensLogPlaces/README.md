# How many primes can hide different framed tensor observations?

Two $n$-state systems may have different word observations over the reals while giving identical observations at every prime in a prescribed set of size $(2n-1)d$. Here $d$ bounds the polynomial degree of each transition in logarithms of rational primes. We prove that this is the **exact maximum**. A separate bound treats actual isomorphism at places where some states become invisible.

**Status.** Conditional written proof. We use [OpenAI, *The conjectures of Leopoldt and Gross–Kuz’min*, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-conjectures-of-Leopoldt-and-Gross-Kuzmin-December-11-2026/paper.pdf) for the $p$-adic assertions. Identifying the generic answer with the real one uses [OpenAI, *Schanuel’s conjecture*, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Schanuels-conjecture-December-11-2026/paper.pdf). The algebraic results for coordinate hyperplanes are unconditional.

## The coordinate a prime forgets

Fix a finite set $S$ of rational primes. Work in $R=\mathbb Q[X_\ell:\ell\in S]$ with fraction field $F$. At a prime $p$ substitute $X_\ell=\log_p\ell$ with $\log_p p=0$. The logarithms for $\ell\ne p$ are rationally linearly independent. Clear denominators and multiply a putative relation by $2(p-1)$. Each $\ell^{2(p-1)}$ lies in the domain where the logarithm is inverted by the exponential, including for $p=2$. Exponentiation and unique factorization force every coefficient to vanish. By the first cited assertion the remaining logarithms are algebraically independent over $\mathbb Q$. Hence the kernel of evaluation is $(X_p)$ for $p\in S$ and zero for $p\notin S$. In particular any chosen prime outside a known support gives an injective evaluation. The sharp bound below is for arbitrary prescribed places, possibly all in the support.

At the real place substitute $X_\ell=\log\ell$. Unique factorization gives rational linear independence of these real logarithms. Their exponentials are rational, so the second cited assertion gives algebraic independence and the evaluation is injective.

## Separation of the entire word series

A system consists of slices $(I,B_a)$ of a tensor with labelled first mode, with a matrix $B_a$ for every letter $a$ in a finite alphabet, together with a rational initial column $v$ and a rational output row $u$. The entries of $B_a$ lie in $R$ and have total degree at most $d$. For a word $w=a_1\cdots a_j$ put

$$
 B_w=B_{a_j}\cdots B_{a_1},\qquad B_\emptyset=I,\qquad f(w)=uB_wv.
$$

Let two systems have positive dimensions $n_1,n_2$. Their generic answer is equality of all $f(w)$ in $F$. Their local answer uses all $f(w)$ over $\mathbb Q_p$ after evaluation.

**Theorem 1.** Generic equality implies equality at every prime. If the generic series differ, then at most $(n_1+n_2-1)d$ primes give equality. More precisely, for $L=n_1+n_2-1$ the exceptional primes are exactly those $p\in S$ for which $X_p$ divides **every** difference polynomial of word length at most $L$.

Over any field, use the direct sum of the two systems, with paired seed and difference row. The span through depth zero has dimension one unless both seeds vanish, in which case all tests agree. Equal spans at two consecutive depths imply invariance under every letter. The span therefore stabilizes by depth $L$. Testing the difference row on this span is equivalent to testing all words. This is the standard [weighted automata equivalence argument](https://arxiv.org/abs/2009.01217).

A differing word of length at most $L$ gives a nonzero polynomial of degree at most $Ld$. All exceptional prime variables divide it, so their number is at most $Ld$. Applying the same finite cutoff after specialization gives the exact divisibility criterion. Conversely identical polynomials stay identical under every substitution.

This proof yields an exact symbolic algorithm. Retain an independent set of reachable paired columns, extending each by every transition. A failure provides a single word whose polynomial supplies at most $Ld$ candidates, found by testing coordinate divisibility. At each candidate, set its variable to zero and repeat the span search over the fraction field in the remaining variables. This computes the entire exceptional set without approximating any logarithms. The procedure makes no polynomial bit complexity claim for the multivariate arithmetic.

## A sharp example with one transition

Let both dimensions be $n$ and let $d\ge1$. Prescribe any set of $(2n-1)d$ primes in $S$. Partition them into $2n-1$ blocks of size $d$, and use the product of the variables in each block as one edge weight. On the chain of states $1,\ldots,n$ put a separate weight on each directed edge $i\to i+1$ and $i+1\to i$. Use the last weight for a loop at $n$. The first system has this loop and the second omits it. Use the weighted adjacency matrix acting on columns, with seed $e_1$ and output $e_1^{\mathsf T}$ in both systems.

The difference of observations of length $j$ counts, with weights, walks from $1$ back to $1$ that use the loop. Every such walk traverses each directed chain edge at least once. The shortest one has length $2n-1$, is unique, and contributes the product of all assigned variables. Consequently the exceptional set is exactly the prescribed set. This works for $n=1$ with just the loop.

Both systems are generically reachable and observable. The first $n$ successive seed columns form a triangular matrix with nonzero diagonal products of the forward weights. The row computation uses the backward weights. At a place killing an edge, reachability or observability can fail. Equality of observations there need not give an isomorphism of the full systems.

**Erroneous reports.** Suppose only yes/no reports of series equality at distinct prescribed primes are available, with up to $r$ reports reversed. For dimensions at most $n$, exactly $(2n-1)d+2r+1$ reports suffice in the worst case over supports. Decide for equality if at most $r$ reports say different. A genuinely differing pair has at most $(2n-1)d$ true agreements. For the lower bound, on a list shorter by one use the chain to force agreement on the first $(2n-1)d$ primes. Its report string differs from the all-equal string in only $2r$ places, so the two radius-$r$ error balls meet. Shorter lists cannot do better. For $d=0$ use two unequal constant series instead.

## Recovering a marked isomorphism

For equal dimensions $n$, a marked isomorphism is an invertible $T$ satisfying

$$
 T B_a=B'_aT,\qquad Tv=v',\qquad u'T=u.
$$

This is exactly the two-sided framed slice problem because the identity slice forces the two changes of basis to agree. When each system is reachable and observable over the field in question, agreement of all observations is equivalent to such an isomorphism. Indeed the span of reachable pairs projects onto each system. A pair $(0,y)$ in that span has $u'B'_wy=0$ for all $w$ by invariance and agreement, forcing $y=0$ by observability. The other projection is injective as well. The span is the graph of the desired intertwiner.

Thus for generically reachable and observable systems the sharp word-report bound decides generic marked isomorphism, and under the complex hypothesis also real marked isomorphism. The reports needed in that statement are observations, even at a prime of lost rank. To treat local **isomorphism reports** directly one can remove both span hypotheses.

**Theorem 2.** Form a homogeneous matrix of equations $A$ in $n^2+1$ unknowns $(T,t)$ by taking

$$
 T B_a-B'_aT=0,\qquad Tv-tv'=0,\qquad u'T-tu=0.
$$

Write $h$ for its generic rank. If the systems are generically nonisomorphic, at most $hd$ primes make them isomorphic. If they are generically isomorphic, at most $(n+1)hd$ primes make them nonisomorphic. All exceptions are computable by polynomial arithmetic.

**Proof.** Over any infinite field the test is whether the polynomial $P(T,t)=t\det T$ is nonzero somewhere on the kernel. Normalize by $t$ to recover a marked isomorphism. A nonzero polynomial on a linear space over an infinite field has a nonvanishing point, so extending that field does not change the test.

Choose a nonzero rank-$h$ minor $\Delta$ of $A$, of degree at most $hd$, using $1$ when $h=0$. For each free coordinate set it to $\Delta$, set all other free coordinates to zero and solve the pivot equations by Cramer’s rule. The resulting columns $z_i$ have polynomial entries of degree at most $hd$. They satisfy the full equations identically since they do so generically. They span the specialized kernel wherever $\Delta$ survives, since all larger minors vanish identically.

In the negative case $P(\sum_i y_i z_i)$ vanishes identically as a polynomial in the free parameters $y_i$. A positive specialization must therefore kill $\Delta$, giving the first bound. In the positive case take any nonzero coefficient in that parameter polynomial. Its degree in the prime variables is at most $(n+1)hd$. Where it survives, the specialized columns still give a nonvanishing value somewhere, even if the rank has dropped. This proves the second bound. Testing the indicated variable divisors and resolving the kernel after setting each such variable to zero finds the exceptional primes exactly. The same argument applies over the reals under the stated injectivity hypothesis.
