# Exact zero-certificate complexity of binary divisibility by seven

**Status:** Complete all-n theorem with a small exact finite-state certificate. Let DIV_{7,n}(x)=[7 divides x] on n binary digits, n>=1, and let C_0 be the maximum, over nondivisible inputs, of the size of a smallest zero-certificate. Define w(n) by

    w(1)=0;
    w(n)=1 for n in {2,3,4};
    w(n)=2 for n in {5,7};
    w(n)=4 for n>=15 with n congruent to 15 modulo 21;
    w(n)=3 in every other case.

Then

    C_0(DIV_{7,n})=n-w(n) for every n>=1.                    (1)

In particular C_0=n-3 for all sufficiently large n except the residue class 15 modulo 21, where it is n-4.

## Exact reduction to a finite state

Fix a nondivisible input x and put u=x mod 7 in {1,...,6}. Flipping bit i changes x modulo 7 by the signed residue g_i=2^i if x_i=0, and g_i=-2^i if x_i=1. A set F of free bits defines a valid zero-certificate subcube exactly when every nonempty T subset F satisfies

    u+sum_{i in T}g_i != 0 modulo 7.                         (2)

Any six nonzero residues of Z/7Z have subset sums covering the whole group. Starting from {0}, adding the choice {0,g} strictly increases any proper subset-sum set, because g generates the prime cyclic group; six additions reach all seven residues. Thus a safe F has at most five bits.

For j=1,...,6 let c_j=min(5, number of positions with g_i=j). Since safe sets have size at most five, the maximum safe size for x depends exactly on (u,c_1,...,c_6). Let h(u,c) be that maximum, computed by enumerating multisets of up to five signed residues bounded by c and testing (2). The minimum certificate size at x is n-h(u,c), so

    C_0(DIV_{7,n})=n-min_{x mod 7 !=0}h(u(x),c(x)).             (3)

The tuple (u,c) has a deterministic finite-state update. Initially it is (0,0,...,0). When adding bit i with w=2^i mod 7, bit zero leaves u unchanged and increments c_w (capped at five); bit one changes u to u+w and increments c_{-w} (capped at five). Since 2 has order three modulo seven, the update rules repeat every three positions. The set S_n of reachable tuples after n bits is therefore determined exactly by this recurrence.

## Finite certificate and unbounded step

The companion [exact certificate](Divisibility7Certificate.md) evaluates the recurrence for n=1,...,69. It enumerates every safe multiset of size at most five for each nonzero u and computes the minimum h over S_n. Exact integer assertions verify the displayed values w(n) at all 69 lengths. It also verifies S_48=S_69, each containing 3,317 tuples. The difference 69-48=21 is divisible by the update period three. Applying the same 21 transitions to equal state sets proves S_{n+21}=S_n for every n>=48. Hence the minima of h repeat every 21 positions thereafter. Since the formula for w(n) is 21-periodic from n=15 onward, the 69 finite checks and this state-set equality prove (1) for every n.

The certificate uses exact integer residues, sets and exhaustive combinations; no random sampling or floating point is involved. Its state equality is a finite computational identity included as a companion source, not an unproved asymptotic assumption.

## Scope

This is an exact fixed-modulus certificate-complexity result. The finite-state method extends in principle to other fixed odd moduli, but neither its cost nor the resulting eventual pattern is claimed uniform in the modulus. No literature-priority claim is made.
