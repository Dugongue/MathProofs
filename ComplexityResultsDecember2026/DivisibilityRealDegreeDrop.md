# Unbounded real-degree deficits for binary divisibility

**Status:** Complete two-parameter theorem. For b>=1 and t>=2 set n=bt and m=(2^{bt}-1)/(2^b-1)=sum_{j=0}^{t-1}2^{bj}. For the n-bit predicate DIV_{m,n}(x)=[m divides x],

    deg_R(DIV_{m,n}) = n if t is even, and n-b if t is odd;
    deg_{F_2}(DIV_{m,n}) = n-b for every t>=2.                 (1)

The deterministic decision-tree depth is n. Hence odd t>=3 gives an arbitrarily large gap b between decision-tree depth and real degree. The smallest gap-two case is b=2,t=3, m=21,n=6.

## Proof

The identity 2^n=(2^b-1)m+1 shows that the multiples of m below 2^n are exactly qm for q=0,...,2^b-1. Because m=sum_j 2^{bj}, the integer qm=sum_j q·2^{bj} consists of t identical b-bit blocks equal to q. The blocks do not overlap, so no carries occur. Thus DIV_{m,n}=1 precisely when all t blocks are identical.

At each position a within a block, the t corresponding bits must agree. These b conditions use disjoint variable sets, so

    DIV_{m,n}=product_{a=0}^{b-1} EQ_t(x_a,x_{a+b},...,x_{a+(t-1)b}).

Over R or F_2, the multilinear polynomial of equality on t bits is

    EQ_t(y_1,...,y_t)=product_i(1-y_i)+product_i y_i.

Over R its top coefficient is (-1)^t+1. For even t this is 2, giving degree t. For odd t it cancels, but each coefficient on t-1 variables is (-1)^{t-1}=1, giving degree t-1. Over F_2 the top coefficient always cancels, while every coefficient on t-1 variables is one, giving degree t-1. Degree adds under multiplication of nonzero polynomials on disjoint variables, proving (1).

The modulus m is odd and greater than one. At x=0, flipping any input bit gives a power of two, which is not divisible by m. Hence s_1=n and therefore D=n. For odd t the real-degree deficit is exactly b.

## Examples and scope

For b=1,t=3, m=7,n=3 and real degree two. For b=2,t=3, m=21,n=6 and real degree four. For b=3,t=3, m=73,n=9 and real degree six. The modulus varies with b and t; this does not assert an unbounded deficit for one fixed modulus. No literature-priority claim is made.
