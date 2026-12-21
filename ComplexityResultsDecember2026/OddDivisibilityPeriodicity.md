# Eventual periodicity of binary divisibility degree

**Status:** Universal theorem with a short proof; exact modulus-21 instance has a finite exact certificate. Let m>=3 be odd and f_{m,n} be the n-bit Boolean predicate [m divides x]. Write r=ord_m(2), and let E be the maximum length of a run of 1s in the repeating binary expansion of 1/m. Set d_m(n)=n-deg_{F_2}(f_{m,n}).

**Theorem.** For every n>=rE,

    d_m(n+r)=d_m(n).                                             (1)

Also, if ell_m(n) is the length of the run of 1s ending at digit n of 1/m, then d_m(n)<=ell_m(n). Consequently the proposed formula deg_{F_2}(f_{m,n})=n-ell_m(n) holds for every n if and only if it holds for the finite set 1<=n<=rE. Formula (1) gives an exact finite procedure for the degree at any n: compute one base period and reduce n modulo r after the threshold. It does not assert that the proposed formula holds for every odd m; it fails for m=11 at n=7.

## Proof

Let S be a set of bit positions. Its algebraic-normal-form coefficient is the parity of multiples of m supported on S. In R=F_2[z]/(z^m-1), this is

    c_m(S)=[z^0] product_{i in S}(1+z^{2^i}).                   (2)

Because 2^r=1 mod m, any full block of r consecutive positions has the same product B: its exponent weights are a cyclic permutation of 2^0,...,2^(r-1) modulo m. Write 2^r=qm+1 and J=sum_{a=0}^{m-1}z^a. Among 0,...,2^r-1, residue zero occurs q+1 times and every other residue q times, hence B=1+(q mod 2)J. Every nonempty product P of factors (1+z^a) has coefficient sum zero; therefore JP=0 and BP=P. A complete period can be appended to, or erased from, the selected support without changing (2), provided another selected bit remains.

The coefficient on all k positions at length k is (floor(2^k/m)+1) mod 2. It is one precisely when the kth digit of 1/m is zero. Taking k=n-ell_m(n) and restricting later variables to zero shows deg(f_{m,n})>=k, hence d_m(n)<=ell_m(n)<=E. The binary expansion is purely periodic because m is odd; r is a period, so ell_m(n+r)=ell_m(n).

For n>=rE, take a nonzero coefficient at length n missing d_m(n) positions. Append a complete r-bit block. Its coefficient remains nonzero by BP=P, so d_m(n+r)<=d_m(n). Conversely, take a nonzero coefficient at length n+r missing j=d_m(n+r)<=E positions. Among the first E+1 complete periods, one has no omitted position. Erase it; another selected bit remains since n-j>0. This gives a nonzero coefficient at length n missing j positions, so d_m(n)<=d_m(n+r). Equality proves (1).

For the finite criterion, if a putative coefficient above degree n-ell_m(n) occurs at n>rE, it omits fewer than ell_m(n)<=E positions. At least E complete periods occur, so one is untouched and can be erased. Repeating reaches n<=rE, where the assumed finite check rules it out. The reverse direction is immediate.

## Exact instance: modulus 21

Here r=6, 1/21=0.(000011)_2, E=2, and ell_21(n) is 1 for n mod 6=5, 2 for n mod 6=0, and 0 otherwise. The companion exact certificate [exact certificate](Divisibility21Certificate.md) checks (2) for every omitted set of size below ell_21(n) at 1<=n<=12. All 22 coefficients vanish. The theorem therefore proves, for every n>=1,

    deg_{F_2}(DIV_21,n)=n-ell_21(n).

Equivalently the degree is n on residues 1,2,3,4 modulo 6; n-1 on residue 5; and n-2 on residue 0.

## Verification and scope

The finite certificate uses integer bit masks to represent parity vectors in the 21-dimensional group algebra; each factor in (2) XORs a cyclically rotated copy of the vector. Its 22 checks are exhaustive for the finite criterion, not samples. The universal periodicity proof is independent of the computation. A limited search found no earlier exact modulus-21 formula or this period bound; no priority claim is made.
