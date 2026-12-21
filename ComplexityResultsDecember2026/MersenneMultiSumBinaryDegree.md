# Binary algebraic degree of multiword sums modulo Mersenne divisors

**Status:** self-contained symbolic theorem for all k>=2, h>=1 and n>=1; no Lean kernel certificate. Put m=2^k-1. For h separate n-bit words x_1,...,x_h define

    G_{m,h,n}(x_1,...,x_h)
      =[x_1+...+x_h=0 (mod m)].

Then

    deg_F2(G_{m,h,n})=hn-[m divides h(2^n-1)].

Equivalently, if d=m/gcd(m,h), the degree drops by one exactly when d divides 2^n-1. When d=1 this happens for every n. At the all-zero input every bit is sensitive, since 2^i is a unit modulo odd m. Thus s_1=C_1=D=hn as well.

## Exact ANF coefficient criterion

Work in A=F2[z]/(z^m-1), and set F=1+z. A monomial support S among the hn bits has coefficient

    [z^0] product_{(j,i) in S}(1+z^(2^i))
      =[z^0] F^E, where E=sum_{(j,i) in S}2^i.             (1)

The product expansion counts, modulo two, support subassignments whose word sum is divisible by m.

Set J=sum_{a in Z/mZ}z^a. Since m=2^k-1, expanding F^m enumerates all integers 0,...,m. Residue zero occurs twice and each nonzero residue once. Thus

    F^m=1+J.

For E>0, JF^E=0 because J(1+z)=J+J=0, so F^(E+m)=F^E. Let rho(E) be the representative in {1,...,m} of E modulo m.

For 1<=e<=m, [z^0]F^e is the ANF coefficient indexed by the k-bit mask e for [m divides t]. Among k-bit integers only t=0 and t=m are divisible by m. Its F2 polynomial is

    product_{i=0}^{k-1}(1+t_i) + product_{i=0}^{k-1}t_i.

Every nonempty proper monomial has coefficient one, while the full monomial has coefficient zero. Consequently, for every positive E,

    [z^0]F^E=0 iff m divides E; otherwise it is 1.       (2)

## Degree

For the full support, E_full=h(2^n-1). If m does not divide this integer, (2) makes the top coefficient one and the degree is hn. If m divides it, the top coefficient is zero, so degree is at most hn-1. Omit bit zero of the first word. The new exponent is E_full-1>0 and is not divisible by m. By (2) this codimension-one coefficient is one. Hence the degree is exactly hn-1.

The divisibility reformulation follows by writing m=g d, h=g h' with gcd(d,h')=1. No finite search, genericity assumption, or claim of literature priority enters this proof.
