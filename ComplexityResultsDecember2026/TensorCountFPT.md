# Fixed-parameter counting of minimal tensor decompositions over a fixed finite field

**Status:** Informal, for review. This is a direct exhaustive parameterized algorithm; the decision version has stronger algorithms in prior work, and no novelty claim is made.

Fix $q$ and consider a three-mode tensor $T\in A\otimes B\otimes C$ over $\mathbb F_q$, with input tensor table and parameter $r$. Count ordered parameterized *minimal* rank-$r$ decompositions, returning zero unless $\operatorname{rank}(T)=r$.

**Theorem.** One can decide whether $\operatorname{rank}(T)\le r$ and, when equality holds, count every ordered parameterized rank-$r$ decomposition in deterministic $q^{O(r^2)}\operatorname{poly}(|T|)$ time. Thus the counting problem is fixed-parameter tractable in $r$ over each fixed finite field.

**Proof.** Compute the images $A_0,B_0,C_0$ of the three flattenings. If any dimension exceeds $r$, then rank$(T)>r$. Otherwise all dimensions are at most $r$. Choose linear projections from $A,B,C$ onto these image spaces that act as the identity on the images. Any decomposition of $T$ with at most $r$ terms projects to a decomposition in $A_0\otimes B_0\otimes C_0$ with no more terms, so deciding rank at most $r$ requires only the compressed tensor. Enumerate all triples of nonzero vectors in these at-most-$r$-dimensional spaces, at most $q^{3r}$ triples, and all ordered lists of length at most $r$. Testing their tensor sums decides the rank bound in $q^{O(r^2)}$ time. Repeating for smaller lengths establishes whether the actual rank equals $r$.

For counting, every factor vector in *any minimal* rank-$r$ decomposition of $T$ lies in its corresponding flattening image. Indeed, the $r$ rank-one products of the other two factors must be linearly independent: a linear dependence would let us eliminate one term and contradict minimality. Dual functionals isolating these independent products show that their coefficient vectors are precisely in the flattening image. Thus the compressed enumeration lists every ambient minimal decomposition exactly once, even if $A,B,C$ are larger than $r$. Count those ordered length-$r$ lists whose sum is $T$.

There are at most $q^{3r^2}$ lists, and each sum test is polynomial in the compressed tensor size. The count has $O(r^2\log q)$ bits. This proves the stated bound. ∎

**Prior-work context.** [Bhargava and Shringi, *Faster & Deterministic FPT Algorithm for Worst-Case Tensor Decomposition*](https://drops.dagstuhl.de/storage/00lipics/lipics-vol334-icalp2025/LIPIcs.ICALP.2025.28/LIPIcs.ICALP.2025.28.pdf) provide stronger decision/decomposition algorithms with wider field scope. The result here records the exact counting and ambient-support observation for the elementary fixed-field parameterization. It does not yield a polynomial algorithm when $r$ grows or $q$ is part of the parameter-free input.
