# Eventual F₂-degree periodicity for odd-modulus residue predicates

**Status:** Complete universal theorem. Let m>=3 be odd, r=ord_m(2), and R a nonempty proper subset of Z/mZ. On n-bit integers let f_{R,n}(x)=[x mod m belongs to R], and put d_R(n)=n-deg_{F_2}(f_{R,n}). Then

    0<=d_R(n)<=2r-2                for n>=r,                 (1)
    d_R(n+r)=d_R(n)                for n>=r(2r-2).          (2)

Thus every nontrivial fixed residue-set predicate has an eventually periodic F₂-degree deficit with an explicit period and preperiod. A finite table determines its degree at any length. This theorem does not classify decision-tree evasiveness.

## Proof

For nonempty bit-position support S, its algebraic-normal-form coefficient is the parity of supported integers with residue in R. In A=F_2[z]/(z^m-1), put P_S=product_{i in S}(1+z^{2^i}); then c_R(S)=sum_{a in R}[z^a]P_S.

The weights 2^i mod m have period r. Write 2^r=qm+1 and J=sum_{a=0}^{m-1}z^a. A complete r-bit block has product B=1+(q mod 2)J: among 0,...,2^r-1 residue zero occurs q+1 times and the other residues q times. Any consecutive r-bit block has this same product because its weights are a cyclic permutation of the period. Every nonempty P_S has coefficient sum zero, so JP_S=0 and BP_S=P_S. Appending or erasing a complete period therefore preserves c_R(S). If a middle block is erased, shift later positions down r; their weights remain unchanged modulo m.

For n>=r, the n-bit integers include every residue, since 2^r>=m. Since R is nonempty and proper, f_{R,n} is nonconstant and has a positive-degree coefficient. Write n=qr+t, 0<=t<r, q>=1, and set n_0=r+t. Choose a positive-degree nonzero coefficient at length n_0 and append q-1 complete periods. It survives, giving deg(f_{R,n})>=1+(q-1)r. Therefore d_R(n)<=n_0-1<=2r-2, proving (1).

Set H=2r-2 and take n>=rH. Appending a complete period to a highest-degree nonzero coefficient at length n gives d_R(n+r)<=d_R(n). Conversely a highest-degree coefficient at length n+r omits j=d_R(n+r)<=H positions. Among its first H+1 complete periods, one is untouched. Erase it and shift subsequent positions down r. Another selected bit remains because n-j>=rH-H>0. The coefficient is nonzero at length n with the same j omitted positions, so d_R(n)<=j. This proves (2).

For each class modulo r, exact finite evaluation at one length in [rH,rH+r-1] gives all later degrees by (2); earlier lengths form a finite set.

## Scope

For R={0}, the maximum binary 1-run of 1/m gives a sharper threshold. The finite table here may be large when m varies. No literature-priority claim is made.
