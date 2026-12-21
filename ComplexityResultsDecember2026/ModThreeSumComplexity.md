# Complete query-complexity table for any number of words summed modulo three

**Status:** self-contained symbolic theorem for all h,n>=1; no Lean kernel certificate. Let F_{h,n}(x_1,...,x_h)=[x_1+...+x_h=0 (mod 3)] on h separate n-bit words, and put N=hn. For an integer a, let rem_3(a) be its least residue in {0,1,2}. Define

    δ(h,n)=min(rem_3(h ceil(n/2)-1),
               rem_3(h floor(n/2)-1)).

Then

    s_1=bs_1=C_1=D=N,
    s_0=N-δ(h,n),
    bs_0=C_0=N if δ(h,n)=0, and N-1 otherwise,
    deg_R=N-[n odd and h=3 (mod 6)],
    deg_F2=N-[3 divides h(2^n-1)].

The measures are single-bit sensitivity s, block sensitivity bs, certificate complexity C, deterministic decision-tree depth D, and multilinear algebraic degree over the reals or F2.

## One side

At the all-zero input, flipping any one bit changes the residue by 2^i, which is nonzero modulo three. Hence s_1=N, and s_1<=bs_1<=C_1<=D<=N proves the first line.

## Exact zero sensitivity

Fix a zero-input with nonzero residue u. At position i, the common weight in all h words is a_i=2^i=+u or -u modulo three. Let p_i be the number of sensitive bits among the h bits in that position, and put S=sum_i p_i. If a_i=u, the sensitive bits are exactly the 1 bits and their local contribution to the word sum is p_i u. If a_i=-u, the sensitive bits are exactly the 0 bits, so the local contribution is (h-p_i)(-u)=(p_i-h)u.

Let Q count positions with a_i=-u. The total residue is (S-hQ)u, so it equals u exactly when S-hQ=1 modulo three. Any choice p_i in {0,...,h} can be realized by choosing the bits in that position; hence every integer S from 0 to N is realizable subject to this congruence. Write P=n-Q. The deficit N-S is congruent to hP-1 modulo three. For u=1, P=ceil(n/2); for u=2, P=floor(n/2). Taking the smaller least possible deficit gives precisely δ(h,n), proving s_0=N-δ(h,n).

## Zero certificates and block sensitivity

Each free bit has a signed flip that is a unit modulo three. The subset sums of any two units cover all three residues, so a zero-certificate can free at most one bit. At a zero-input its certificate cost is N if all singleton flips are sensitive, and N-1 otherwise. The sensitivity formula therefore gives C_0=N exactly when δ=0, and N-1 otherwise.

If δ=0 or 1, the sensitivity witness already has C_0 disjoint sensitive singleton blocks. If δ=2, that witness has N-2 sensitive singletons and exactly two insensitive bits. At a nonzero residue u, an insensitive flip changes the residue by +u, because the other nonzero change -u would be sensitive. Flipping those two insensitive bits together changes the residue by 2u=-u, so they form one additional sensitive block disjoint from the singletons. Thus bs_0>=N-1=C_0; the general bound bs_0<=C_0 gives equality.

## Degree over F2

In F2[z]/(z^3-1), a support coefficient is [z^0] (1+z)^E, where E is the sum of powers 2^i over all selected coordinates. Put J=1+z+z^2. Expansion gives (1+z)^3=1+J, and J(1+z)^E=0 for E>0. Therefore for positive E the identity coefficient is zero exactly when 3 divides E: exponents 1 and 2 have coefficient one, while exponent 3 has zero. The full support has E=h(2^n-1). If this is not divisible by three, the top coefficient is one. If it is divisible, omit bit zero of the first word; E-1>0 is not divisible, giving a coefficient of degree N-1. This proves the F2 formula.

## Degree over the reals

In Z[z]/(z^3-1), the signed identity-residue coefficient of a support product gives its real monomial coefficient up to the nonzero sign (-1)^|support|. A two-position block in one word has signed product

    A=(1-z)(1-z^2)=3-J.

Every nonempty signed product P has JP=0, so appending a complete two-position block in each of the h words multiplies P by A^h and its identity coefficient by 3^h, while raising support degree by 2h.

At n=2, the full product is A^h=3^(h-1)A, whose identity coefficient is 2*3^(h-1), nonzero. This proves full real degree for every even n.

At n=1, the full signed coefficient is

    W_h=sum_{0<=j<=h, 3 divides j}(-1)^j binom(h,j)
       =((1-ζ)^h+(1-ζ^2)^h)/3,

where ζ is a primitive complex cube root. Since 1-ζ=sqrt(3)*exp(-i*pi/6), W_h vanishes exactly when cos(h*pi/6)=0, equivalently h=3 modulo six. If W_h is nonzero, block appending gives full real degree at every odd n. If W_h=0, the top coefficient remains zero at every odd n. Omitting any one variable at n=1 gives the signed coefficient W_{h-1}, which is nonzero because h-1=2 modulo six. Appending full blocks propagates a nonzero degree-(N-1) coefficient at every odd n. This proves the real-degree line.
