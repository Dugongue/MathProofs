# Ordinary AND rank and one-row NAE canonization

## Ordinary rank eight for four AND gates

[Complete proof](FourAndOrdinaryRank.md). Every exact linear projection of a binary quadratic solution set onto four independent AND graphs has ordinary generic polar rank at least eight. The four ordinary AND equations attain eight. The lower bound allows arbitrary auxiliary coordinates and any number of equations.

The proof sharpens the rank-four image cap to \(5\cdot2^m\) on \(m\) AND blocks and uses the structure of primitive low-rank matrix spaces to exclude the remaining dimension-ten case. It also proves a universal rank-six image cap of \(15\cdot2^m\), including for maps whose image is a proper subset of the product. The proof is computer-assisted through an explicit exhaustive finite calculation in three six-variable cases. Five finite Lean components were audited independently. [Lean components](FormalComponents.md)

[Binary specialization theorem](BinaryRankSixPivot.md). A binary alternating pencil with generic rank at least six and all binary members of rank at most four is supported on a fixed six-dimensional covector space. In particular, a hypothetical generic rank-six presentation of four AND graphs must have a binary rank-six member. The full rank-eight theorem above has an independent treatment of this issue over an algebraic closure.

## One-row NAE

[First-bit lower bounds](OneRowFirstBitLowerBounds.md). A single fixed planar read-two family using the one-row perturbation of NAE is polynomial-time canonizable exactly when \(P=NP\). Its bounded-error randomized polynomial-time canonization is equivalent to \(NP\subseteq BPP\). On the same family, a designated representative with a polynomial length bound requires \(p(s+1)=\Omega(L^{1/d})\) on some lengths for \(p\) sequential passes and \(s\) bits of space. Its first bit also requires \(\Omega(L^{1/d})\) randomized or quantum raw-bit queries on those lengths. Here \(d\) is fixed for each representative length bound.

P versus NP and the unrestricted rank bound for more than four gates remain open.
