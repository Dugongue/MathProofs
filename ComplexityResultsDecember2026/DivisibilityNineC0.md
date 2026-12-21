# Exact zero-certificate complexity of binary divisibility by nine

**Status:** Complete all-n theorem with an exact finite-state certificate. Let DIV_{9,n}(x)=[9 divides x] on n binary digits and C_0 be maximum zero-certificate complexity. Define w(n) for 1<=n<=65 by the following list in increasing n:

    0,1,2,2,3,4,3,2,3,3,3,4,4,4,4,4,4,4,3,3,3,3,
    4,4,4,3,3,3,3,4,4,4,4,4,3,4,4,4,3,3,3,3,3,3,
    3,4,4,5,3,4,4,4,4,4,3,3,3,3,4,4,4,3,3,3,3.

For n>=66, let r=n mod 54. Set w(n)=5 if r=48; set w(n)=3 if r belongs to

    {1,2,3,4,8,9,10,11,19,20,21,22,26,27,28,29,
     35,39,40,41,42,43,44,45,49};

and set w(n)=4 otherwise. Then, for every n>=1,

    C_0(DIV_{9,n})=n-w(n).                                    (1)

The complexity is therefore eventually linear with a 54-periodic offset.

## Signed-flip states

For a nondivisible input x put u=x mod 9 in {1,...,8}. A free bit i changes x modulo 9 by g_i=2^i if x_i=0 and g_i=-2^i if x_i=1. A free set F stays nondivisible under every completion exactly when

    u+sum_{i in T}g_i !=0 modulo 9 for every nonempty T subset F. (2)

Each g_i is a unit of Z/9Z. The subset sums of any eight units cover Z/9Z: starting at {0}, adding the choice {0,g} strictly enlarges any proper subset-sum set, because translation by a unit g generates the whole cyclic group. Thus a safe F has at most seven elements.

The possible signed residues are U={1,2,4,5,7,8}. For g in U set c_g=min(7, number of positions whose signed flip is g). Since safe sets have at most seven bits, the maximum safe-free-set size h(u,c) is determined exactly by u and the six capped counts. Enumerate all multisets of at most seven elements from U allowed by c and test their nonempty subset sums in (2). The minimum certificate size at x is n-h(u,c), so C_0=n-min h over nondivisible inputs.

The state (u,c) updates exactly when a new bit at position i is added. With a=2^i mod 9, choosing zero leaves u unchanged and increments c_a; choosing one changes u to u+a and increments c_{-a}; all counts are capped at seven. Since 2 has order six modulo nine, the transition rules repeat every six positions. Starting from (0,0,...,0), let S_n be the set of reachable states after n bits.

## Finite certificate and periodic extension

The companion [exact certificate](DivisibilityNineC0Certificate.md) performs this recurrence for n=1,...,120 using exact integer sets and residues. It enumerates all safe signed-residue multisets, computes min h over every S_n, and outputs the 65 small values and 54 eventual values stated above. It also asserts S_66=S_120, each with 8,423 states. Since 120-66=54 is a multiple of the transition period six, equal state sets receive identical subsequent updates. Hence S_{n+54}=S_n for all n>=66, and their minimum h values repeat with period 54. The finite values through n=120 and this identity prove (1) for all n.

The computation is an exhaustive finite certificate, not a random test. Its state space and transitions are specified in the proof and implemented in short companion source. No claim is made that this finite-state computation is a Lean kernel certificate.

## Scope

The same method can be applied to other fixed odd moduli, but the state and residue periods can grow. This result determines zero-certificate complexity at modulus nine; other measures are separate. No literature-priority claim is made.
