# One ordinary TI instance at small slice rank

Fix a finite field $k=\mathbb F_q$. Let $N$ be the dense input length. Given two trilinear forms of the same format and a desired simultaneous determinant triple, there is a deterministic construction of **one** ordinary TI instance over $k$ with the same answer in
$$
                 q^{O(s^2)}\operatorname{poly}(N)
$$
time and size, where $s$ is the slice rank of the source. There is no supplied slice decomposition, rank bound or equivalence promise. In particular this is a polynomial-time many-one reduction when $s=O(\sqrt{\log_q N})$. The same conclusion holds for this bound on analytic rank by [Moshkovitz and Zhu, Corollary 1.5](https://arxiv.org/pdf/2603.11038#page=3).

This differs from the adaptive [one-round result](OneRound.md) at logarithmic rank. The argument is informal and leaves [Open Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5) open in general.

## 1. Conditional calculation before any query

Consider the [fixed quotient lemma](Pinned.md) with given vanishing triples and invertible quotient maps. That lemma uses one ordinary feasibility query. For a **decision** on prescribed determinants the query can be delayed until the very end.

Build the ordinary comparison instance with its subspaces and pinned quotient maps but do not query it. Perform the determinant calculation of Sections 2–6 of the lemma under the hypothesis that this instance is feasible. On feasible inputs the required regular right module, invertible reference, compatible factors, and at least one allowed norm tuple all exist. None of the calculations uses a witness from the oracle. On infeasible inputs one may return an arbitrary set. Use guarded operations, returning the empty set on a failed precondition, and polynomial loop bounds as in that calculation. Equivalently take a time cutoff at a polynomial upper bound for the computation on feasible inputs.

If the desired triple is absent, replace the instance by a fixed no instance. Otherwise retain the instance unchanged. A false feasibility hypothesis can never cause a false positive because both permissible outputs in that case are no instances. A true hypothesis gives the exact determinant test. This proves a polynomial many-one reduction for a prescribed quotient task with **arbitrary** dimensions.

## 2. Choosing the disjuncts

For $h=1,2,\ldots$ compute the paired lists of [Heavy, Section 2](Heavy.md), with $\tau=q^{-h}/4$. On the source enumerate length-$h$ words of listed covectors, each tagged by its mode. Require independence within each mode and check that the three common kernels give a vanishing triple. Stop as soon as a word passes. By [OneRound, Sections 1 and 3](OneRound.md) this first happens at $h=s$ because the lists contain bases for the annihilators of a minimum tuple. Handle the zero source separately, by testing whether the target is zero and the desired determinants are possible on the three spaces. A zero-dimensional space contributes only one.

Fix just **one** successful source word. For its successive letters choose candidate images from the respective target lists, requiring independence within each mode. Check vanishing on the three target kernels. For any surviving word pair the prescribed covectors are dual bases on the quotients. Matching them under inverse transpose specifies invertible quotient maps uniquely. Apply Section 1 once per such pair and take the disjunction.

Any genuine prescribed-determinant comparison carries the fixed source word to a word in the target lists, by the common threshold property. This gives a successful disjunct. Conversely a successful disjunct is an actual prescribed-determinant comparison of the original pair. We never combine determinant coordinates from separate tasks.

Each list has at most $8q^h$ members. The source trial count through length $s$ is at most $\sum_{h=1}^s (24q^h)^h$, and the target count at most $(8q^s)^s$. Thus the list of ordinary TI disjuncts takes $q^{s^2+O(s)}\operatorname{poly}(N)$ time to produce.

Use the [balanced disjunction construction, Section 5](Single.md) in bilinear coordinates. At each gate two copies of each input suffice and a constant number of one-dimensional components are added. Hence the final dimensions are polynomial in the total list length and the largest input dimensions. Use a fixed no instance for an empty disjunction. This proves the stated bound. For a promise class with specified rank cutoff stop at the cutoff and output a no instance on failure, making the runtime polynomial even outside the promise.

## 3. An alternative test at logarithmic rank

There is no need to find a minimum tuple if the first lists themselves have sufficiently few possible matches. Use $h$ up to a fixed multiple of $\log_q(N+2)$ and check the vanishing condition directly for the common kernels of the **whole** lists on both sides. Color the listed covectors within each mode initially by whether they are zero. Refine the colors by appending, for each color pair and each scalar pair $a,b\in k$, the count of ordered pairs $u,v$ of those colors in that mode satisfying $au+bv=w$ for the current covector $w$. Assign color names jointly on source and target, and repeat until the partitions on their disjoint union stabilize. This is polynomial and every actual comparison preserves colors.

Within each mode choose a source list basis minimizing the product of the sizes of the corresponding target color classes. A missing target color already disproves isomorphism. Otherwise take independent vectors greedily in order of increasing class size. This minimizes every successive class size in sorted order because the number chosen up to any cutoff is the rank of the vectors seen by that cutoff.

Whenever the product over the three bases is polynomial under a fixed cutoff, enumerate the indicated target images. Use the whole-list kernels and test that the selected images form bases of the target spans. Apply exactly the same quotient tasks and disjunction. Thus this is a further sufficient test, with no bound on the dimensions of the final quotients. For example, singleton colors on spanning subsets require just one quotient task. Failure of this sufficient test gives no general conclusion.

