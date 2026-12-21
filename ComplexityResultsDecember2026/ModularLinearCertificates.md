# Eventual periodicity of certificates for modular linear predicates

**Status:** self-contained informal universal theorem; no Lean kernel certificate. Fix an odd integer m>=3, a number h>=1 of n-bit words, coefficients a_1,...,a_h all coprime to m, and a nonempty proper residue set R within Z/mZ. On hn separate bits define

    F_{R,a,n}(x_1,...,x_h)
      =[sum_{j=1}^h a_j x_j (mod m) belongs to R].

Put r=ord_m(2). For each b in {0,1} and every n>=r, there is an exactly computable integer w_b(n), 0<=w_b(n)<=m-2, such that

    C_b(F_{R,a,n})=hn-w_b(n).

Moreover w_b(n+mr)=w_b(n) for every n>=r(3m-5). The theorem is for each fixed m,h,a,R; it does not assert uniform polynomial time as those parameters vary.

A b-certificate at an input fixes some coordinates so that every completion has output b. C_b is the maximum of the minimum certificate cost over b-inputs. Both output classes occur for n>=r: one word alone covers every residue, because 2^r-1 is a positive multiple of m and multiplication by its unit coefficient permutes residues.

## Safe free coordinates

At a complete input let u=sum_j a_j x_j mod m. Freeing coordinate (j,i) permits a signed flip

    g_{j,i}=(1-2x_{j,i})a_j 2^i mod m.

A free set A forms a b-certificate subcube exactly when u plus every subset sum of the g_{j,i} in A belongs to R for b=1, or to its complement for b=0. Each g_{j,i} is an additive generator of Z/mZ. Subset sums of any m-1 such generators cover the whole group: starting from {0}, adjoining a generator strictly enlarges any proper subset-sum set, since a proper subset cannot be invariant under translation by a generator. Because R and its complement are proper, any b-constant subcube has at most M=m-2 free coordinates.

Let U={±a_j2^i mod m:1<=j<=h,0<=i<r}. For each g in U cap its signed-flip count c_g at M. Let H_b(u,c) be the greatest size of an available multiset of at most M signed flips whose subset sums, added to u, all give output b. Enumerating these finite multisets computes H_b exactly. The minimum certificate cost at an input with state (u,c) is hn-H_b(u,c).

## Exact state recurrence

Start S_0={(0,0)}, where the second zero is the all-zero count vector. At position i=n, choose the h bits z_j independently. Advance state (u,c) to

    u'=u+2^i sum_j a_j z_j mod m,
    c'=cap_M(c+sum_j unit_{(1-2z_j)a_j2^i}).

This produces exactly the reachable set S_{n+1}. Therefore, for n>=r,

    w_b(n)=min{H_b(u,c):(u,c) in S_n and [u in R]=b}.

The minimum is nonempty by the residue coverage noted above. This proves the exact certificate formula and the bound on w_b.

## Explicit state-set period

Set Q=3m-5. For n>=rQ, every position class modulo r has at least Q positions in each word. In a fixed word and position class, one bit value occurs at least ceil(Q/2)>=M times. Append mr positions to each word, assigning all m new positions in that class its already frequent value. The corresponding signed-residue count was saturated at M, so c is unchanged. The added contribution to u is m times a sum of class weights and vanishes modulo m. Thus S_n is contained in S_{n+mr}.

Conversely, an assignment of length n+mr has at least Q+m=4m-5 positions per word/class. One bit value occurs at least ceil((4m-5)/2)=M+m times. Remove m positions with that value from each word/class. Its signed count stays at least M, so all caps remain unchanged. The removed contribution to u is a multiple of m. Reassign the remaining bits within each word/class to the positions of that class at length n; those positions have identical weights modulo m. This yields the same state, proving S_{n+mr} is contained in S_n.

Thus S_{n+mr}=S_n for n>=r(3m-5), and the displayed formula gives the asserted period for both w_0 and w_1. The finite state space has at most m(m-1)^{|U|} states, though actual reachable sets may be much smaller. Modular equality takes h=2, coefficients (1,-1), R={0}; ordinary divisibility takes h=1, coefficient 1, R={0}.
