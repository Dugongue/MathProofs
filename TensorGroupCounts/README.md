# Detecting a nontrivial finite group in an implicit list

The [prime-power predicate theorem](PrimeMarks.md) gives a polynomial total inverse-square-root weight for a collection of counting tests. For any nontrivial group within the specified size and prime support bounds, at least one test has its predicted positive count. The procedure does not need to know the order of the group or which test is correct.

A consequence in the exact quantum query model is a square-root search with polynomial overhead for an implicit list containing every group element once, with possible empty slots. The search requires reversible access to the list. It can test the identity and prime-power predicates by matrix operations in the linear and projective settings.

The [order enumeration proof](OrderList.md) explains why including additional predicates is useful. Even cyclic permutation groups give a superpolynomial sum of inverse square roots if each distinct group order must be included on its own.

These are research drafts. The group bounds are mathematical statements about counts. The query application assumes exact search with a known count. It does not give a classical method for certifying an empty search.
