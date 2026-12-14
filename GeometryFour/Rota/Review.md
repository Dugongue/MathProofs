# Internal review of the hyperplane-excess argument

The proof and checker reviewed here have SHA-256 digests

    49b7c17a7bd4e3b8479af74c1b2648151c581c69622edc222c6f2e513c6e73f3  Proof.md
    34e2b87ae192957d7a3605475699232d9d4a53a0d35be0019aee7d10457997d2  Check.py

The argument passes this review for the stated strict bound, including the shrinking gap below one quarter. The conclusion for arbitrary input bases remains open here.

1. **Joint budget.** For fixed future occurrence and column, take the last nonempty dangerous set before stopping or placement of that occurrence. Prior dangerous edges were avoided in this column. At each earlier row the closed elements could never be placed in this column, and they remain in its closure. These two charges at different rows concern different labelled occurrences. At their common row they are disjoint by legality. Thus each closed-row count plus the entire dangerous count fits into the nullity of the last proper flat. This gives one common lower bound on the denominators for that column even if the last dangerous row creates a blockage.
2. **One swap.** At most two factors enter and two leave. The upper bound on the inserted product follows from the bound on each increment by ε. For the reciprocal of the removed product use its lower bound by one plus the sum of removed increments. The mixed term in multiplying the resulting bounds is nonpositive. The expected removal contribution is at least the expression T in the proof. A dangerous edge that is replaced by another is counted in both contributions, as required.
3. **Direction of induction.** For the candidate matching after a step, the multiplier K(N)/K(s) is the next multiplier K(N)/K(s+1) times the discount 1−cU(s). The averaged discounted potential therefore cannot exceed the potential with the next index at the old matching. Minimizing at decreasing indices gives (2). All choices use rational comparisons. Repeating the update accumulates polynomial bit length by the stated product bounds.
4. **Failure threshold.** Every blockage absent at the initial prefix can be counted at most once since span is monotone. For empty lists of prohibitions, the loss term in the shrinking-gap calculation is bounded using $nb/h\le n/2-20nx$ and the factor $1+12\varepsilon$. The logarithmic gain is at least $\varepsilon(7.5nx-1)$, exceeding the $2\log n$ threshold for large n. The endpoint itself is not obtained.
5. **Scope.** The proof only uses the closure of the individual destination and its own independent prefix. A contracted matroid can have loops, so the per-occurrence initial blockage bound remains essential in the separate-matroid formulation.

The exact checker returned 7,296 order-three and 411 larger sample inequalities. These tests cover local transitions. They neither prove the asymptotic statement nor certify priority.
