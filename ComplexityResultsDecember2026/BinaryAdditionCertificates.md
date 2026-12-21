# Exact zero-certificate complexity of modular binary addition

**Status:** Complete all-n proof. Let ADD_n(x,y,z)=[x+y≡z modulo 2^n] on three n-bit integers. Its zero-certificate complexity is

    C_0(ADD_1)=3, and C_0(ADD_n)=5 for every n>=2.           (1)

A zero-certificate fixes input bits so that every completion remains outside ADD_n.

## Upper bound from local carry consistency

In column i, define the forced incoming and outgoing carries from its three bits by

    p_i=x_i xor y_i xor z_i,
    q_i=majority(x_i,y_i,1-z_i).

For each of the eight possible bit triples, x_i+y_i+p_i=z_i+2q_i. Consequently the full input satisfies ADD_n if and only if p_0=0 and q_i=p_{i+1} for every i<n-1. Indeed these equalities join the local carry equations into a carry chain with zero initial carry; the final carry is discarded modulo 2^n. Conversely the unique binary carries of a valid addition satisfy them.

If an input is outside ADD_n, one of these local equalities fails. The value of p_i is certified by fixing its three bits. The value of q_i, a three-bit majority, is certified by fixing two bits with the same value among x_i,y_i,1-z_i. Thus a failed initial condition has a certificate of size at most three, and a failed adjacent condition q_i!=p_{i+1} has a certificate fixing at most 2+3=5 bits. Therefore C_0(ADD_n)<=5 for n>=2. At n=1, the relation is the parity equation x_0 xor y_0 xor z_0=0, so every false input needs all three bits fixed and C_0=3.

## Five-bit lower bound

For n>=2 use the false input (x,y,z)=(1,1,0). The following six inputs satisfy ADD_n. The right column gives exactly which bits differ from (1,1,0):

| satisfying input | changed positions |
|---|---|
| (0,0,0) | {x_0,y_0} |
| (1,0,1) | {y_0,z_0} |
| (0,1,1) | {x_0,z_0} |
| (1,1,2) | {z_1} |
| (2^n-1,1,0) | {x_1,...,x_{n-1}} |
| (1,2^n-1,0) | {y_1,...,y_{n-1}} |

The last two satisfy the relation because 2^n-1+1≡0 modulo 2^n. Every zero-certificate for the false input must fix at least one bit in each changed-position set, otherwise that satisfying input remains a completion. The first three sets form a triangle on {x_0,y_0,z_0} and require at least two fixed bits. The final three sets are mutually disjoint and disjoint from those low bits, requiring at least one more bit each. Thus every zero-certificate has size at least five. Combined with the upper bound this proves (1).

## Verification and scope

An independent exhaustive certificate search for n=1,2,3,4 returned 3,5,5,5. The proof applies to every n and does not rely on that enumeration. This is query-certificate complexity, not a claim about time complexity of arithmetic addition. No literature-priority claim is made.
