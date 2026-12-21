# Eventual periodicity of real degree for modular sums at primitive-root primes

**Status:** self-contained informal universal theorem; no Lean kernel certificate. Let p be an odd prime for which 2 is a primitive root modulo p, and put r=p-1. For n>=1, define S_{p,n}(x,y)=[x+y=0 (mod p)] on two separate n-bit words, and let d_p(n)=2n-deg_R(S_{p,n}). Put D_p=max{d_p(j):1<=j<=r}. Then

    0<=d_p(n)<=D_p<=2r-1             for every n>=1,
    d_p(n+r)=d_p(n)                   for n>=r(D_p+1).

Thus the exact real-degree deficit is bounded and eventually r-periodic for each such prime. A finite exact base calculation of degrees for 1<=n<=r(D_p+1)+r-1 determines every length. This theorem makes no uniform polynomial-time claim as p varies.

## Signed group-ring coefficient

In Z[z]/(z^p-1), a real monomial coefficient on support T is (-1)^|T| times the identity-residue coefficient of

    P_T=product_{selected x_i}(1-z^(2^i))
        product_{selected y_i}(1-z^(2^i)).

Set J=sum_{a in Z/pZ}z^a. Since 2 is primitive, any r consecutive bit weights are all nonzero residues once each. Their signed product is

    A=product_{a=1}^{p-1}(1-z^a)=p-J.

At z=1 both sides vanish. At any nontrivial p-th root ζ, the product is the cyclotomic value p and J(ζ)=0. Evaluation at all p-th roots is injective on the rational group ring. For every nonempty signed product P, JP=0 because J(1-z^a)=0. Thus AP=pP, and multiplying by a complete block in both words gives A^2P=p^2P.

## Bounded deficit and eventual equality

The predicate is nonconstant for every n: (0,0) has output one and (1,0) output zero. Its real degree is at least one, so d_p(j)<=2j-1<=2r-1 for 1<=j<=r. Appending r fully selected bits in each word to any nonzero coefficient multiplies it by p^2 and raises the support degree by 2r. Hence d_p(n+r)<=d_p(n), and reducing to the base range gives d_p(n)<=D_p for all n.

For n>=r(D_p+1), a degree-maximizing support at length n+r omits at most D_p of its 2(n+r) variables. Each word has at least D_p+2 disjoint consecutive r-blocks, so one complete block can be erased from each word. Write Q for the remaining nonempty product. The original signed product is A^2Q=p^2Q; nonzero identity coefficient therefore remains nonzero after erasure. Reindex later bit positions down by r, preserving weights modulo p. The resulting support has degree 2n-d_p(n+r), so d_p(n)<=d_p(n+r). This gives the stated period.

The explicit tables for p=5,11,13,19,29 have D_p=1 and a stronger exact period from n=1 because their base top and codimension-one coefficients propagate directly. The universal theorem here does not assume those finite patterns for other primes.
