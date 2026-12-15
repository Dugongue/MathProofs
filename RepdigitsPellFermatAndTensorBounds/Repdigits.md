# Three simultaneous repdigits and a weighted abc bound

Write $P_m(x)=1+x+\cdots+x^{m-1}$. A representation of $N$ is an equality $N=aP_m(x)$ with integer base $x\ge2$, digit $1\le a<x$ and length $m\ge3$. Call two digits compatible if their ratio is a $q$th power in the positive rationals for some integer $q\ge2$. The exponent may depend on the pair. All square digits are mutually compatible.

## 1. The exact triple

**Theorem 1.** Assume the positive Nagell–Ljunggren classification in [OpenAI, *Beal’s conjecture and primes of order three*, Corollary 8.2](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Beals-conjecture-and-primes-of-order-three-December-14-2026/paper.pdf). Among distinct bases that are powers of one integer, a number has at most three representations with pairwise compatible digits. The triples are exactly

$$
N=cP_{10t}(3)=4cP_{5t}(9)=121cP_{2t}(243),
\qquad t\ge2,\quad c\in\{1,2\}.
$$

If the digits must be squares, only $c=1$ survives. For this square case the classical square classification of Ljunggren suffices. The number of triples up to $T\ge1$, counted without ordering, is

$$
\sum_{c=1,2}\max\{0,\lfloor \log_3(1+2T/c)/10\rfloor-1\}.
$$

Different pairs $(c,t)$ give different integers by uniqueness of the base-three expansion.

**Period argument.** Write two bases as $z^i,z^j$, $i<j$, and the digits as $a,b$. Reading base-$z$ digits from the units end gives repetitions of the length-$i$ and length-$j$ blocks for $a,b$, padded on the high side with zeroes. The significant length $L$ of $N$ exceeds twice each block length because each block repeats at least three times and has a nonzero digit. Consequently the two infinite periodic words agree through the first $i+j$ symbols.

The first infinite word is invariant under shift by $j$ since this holds at the first $i$ positions and the word has period $i$. It therefore agrees everywhere with the second word. It has period $g=\gcd(i,j)$ by taking residues modulo $i$ and iterating the shift by $j$. Both padded lengths are multiples of $g$. If they differed, the extra positions would include a full period, contrary to their all being zero. Thus $im=jn$ and

$$
\frac{a}{z^i-1}=\frac{b}{z^j-1}.
$$

**The ratio graph.** Put $w=z^g$, $u=i/g$, $v=j/g$. The reduced fraction $a/b$ is $P_u(w)/P_v(w)$ by the Euclidean algorithm on the exponents. Compatibility requires both coprime entries to be $q$th powers. We use the following precise input for lengths at least three. The only tuples $(w,v,P_v(w),q)$ are $(3,5,121,2)$, $(7,4,400,2)$ and $(18,3,343,3)$.

* If $v\ge3$, each possible $w$ is not a proper power, so $g=1$. For $u=1$ all three choices work. For $u\ge3$ the list allows no second length at that base. For $u=2$ only $w=3,v=5$ works, since $P_2(3)=4$, $\gcd(2,4)>1$ and $19$ is not a cube.
* If $v=2$, then $u=1$ and $z^g+1$ is a proper power. This gives $i=1,j=2$ when $g=1$ and $z+1$ is a proper power. For $g>1$ Mihăilescu’s theorem on consecutive powers gives $z=2,g=3$. This step also follows from Theorem 9.1 of the cited paper.

Thus the complete list of possible edges $(i,j)$ is

| Condition on $z$ | Edge | Reduced digit ratio |
|---|---|---|
| $z+1$ a proper power | $(1,2)$ | $1/(z+1)$ |
| $z=2$ | $(3,6)$ | $1/9$ |
| $z=18$ | $(1,3)$ | $1/343$ |
| $z=7$ | $(1,4)$ | $1/400$ |
| $z=3$ | $(1,5)$ | $1/121$ |
| $z=3$ | $(2,5)$ | $4/121$ |

Every row occurs by taking the two reduced digits and a sufficiently large common multiple of the block lengths. The only triangle is $\{1,2,5\}$ at $z=3$. There is no clique of size four. The smallest digit is then $c<3$, and the common padded length is a multiple of ten. The formulas and the converse follow by summing geometric series. For square digits one uses just the two square rows of the length-at-least-three classification and the square case of the consecutive-powers theorem.

## 2. Moving weights and arbitrary bases

We adapt the gcd cancellation and completion of the square from *Abc implies that Goormaghtigh's equation has only finitely many solutions, lengths three and four included*, and the common-power parameterization from *Weighted Goormaghtigh equations with both lengths variable*. The argument here includes all the estimates used from those methods.

Assume $C\le K\,\mathrm{rad}(ABC)^\eta$ for coprime positive $A+B=C$, with $K\ge1$ and $1\le\eta<19/18$. Here $\mathrm{rad}$ multiplies the distinct prime factors. Set

$$
\delta=\min\{(19-18\eta)/12,(12-11\eta)/10\}>0,\qquad
U(H)=[4K(42H^3)^\eta]^{1/\delta}.
$$

**Theorem 2.** Let $N=aP_m(x)=bP_n(y)$ with positive integer weights at most $H$, bases at least two and $m\ge n\ge3$. No coprimality or digit restrictions are required. If $m\ge6$, or if $m\ge5$ and $n\ge4$, then either $N\le U(H)$ or $x^m=y^n$ and $a/(x-1)=b/(y-1)$.

**Proof.** For $n\ge4$, take the difference

$$
a(y-1)x^m-b(x-1)y^n=D=a(y-1)-b(x-1).
$$

If $D=0$ we are done. Otherwise divide by the common gcd $h$ of the two terms. The larger original term is at least $Nxy/4$ since $ax^m=N(x-1)+a$. The radical after division is at most $ab x^2y^2 |D|/h$, using the entire reduced difference as a bound for its radical. Hence $h^{1-\eta}\le1$ and $|D|\le H\max(x,y)$ give

$$
N\le4K H^{3\eta}(xy)^{2\eta-1}\max(x,y)^\eta
 \le4K H^{3\eta}N^{(2\eta-1)/4+(3\eta-1)/3}.
$$

We used $x\le N^{1/4},y\le N^{1/3}$. The remaining exponent is $(19-18\eta)/12$.

For $n=3$ use

$$
b(x-1)(2y+1)^2+[3b(x-1)+4a]=4ax^m.
$$

Writing $h$ for the gcd again, the radical after division is at most
$2ab x(x-1)(2y+1)[3b(x-1)+4a]/h\le42 H^3 x^3 y/h$.
The right side before division is at least $Nx$. Thus

$$
N\le K(42H^3)^\eta x^{3\eta-1}y^\eta
\le K(42H^3)^\eta N^{(3\eta-1)/5+\eta/2},
$$

which gives the other exponent. This proves the bound.

## 3. Consequences

**A large representation determines the others.** Under the two inputs above, if $N>U(H)$ has a family of pairwise compatible repdigits with digits at most $H$ and at least one length at least six, the family has size at most three. At size three it is exactly Theorem 1. Indeed comparison with a longest representation forces all the terminal powers $x^m$ to agree. Prime factorization expresses every base as a power of a common integer, by dividing the valuation vector of the terminal power by the gcd of its entries. Consequently four compatible representations including a length of at least six force

$$
H\ge (N^\delta/(4K\,42^\eta))^{1/(3\eta)}.
$$

For any fixed digit cap $H\ge242$, the number of **integers** up to $T$ admitting such a triple with one length at least six is $\log_3(T)/5+O_{H,K,\eta}(1)$. The two infinite families supply the main term and the height cutoff bounds all other integers. For square digits and $H\ge121$ the coefficient is $1/10$.

**Coprime power weights.** Suppose $a,b>1$ are coprime proper powers, with possibly different exponents. Above the cutoff in Theorem 2 the only possibilities, up to swapping sides, are

$$
4P_{5t}(9)=121P_{2t}(243).
$$

Indeed in the common-power parameterization both reduced entries must exceed one. The length-at-least-three list still rules out two distinct lengths at least three. With smaller length two the only coprime indices giving two powers are $2,5$ at base three. The restriction on $m,n$ is as in Theorem 2. This conclusion uses neither the digit inequalities nor a common exponent.

**A finite test with variable lengths.** For fixed distinct coprime proper-power weights greater than one, existence with both lengths at least six is decidable given effective $K,\eta$ as above. Accept the exceptional pair directly. Otherwise enumerate bases at most $U(H)$ and lengths at most $1+\log_2 U(H)$, rounding upper bounds up. With fixed effective rational abc parameters the exceptional-pair test and binary certificates for all remaining solutions give an NP upper bound on the promised inputs, since their common value has $O(1+\log H)$ bits. No feasible numerical size for the abc constant is asserted.

## 4. How much weight can hide the small valuations?

Call an integer 3-full if every prime divisor occurs with exponent at least three. For squarefree $n>1$ whose prime factors are all at least 13, form a directed graph on those factors. Draw $r\to s$ if $r\mid s-1$. Let $b(n)$ be the least number of disjoint directed paths covering the vertices, allowing isolated vertices. It equals the number of vertices minus the maximum matching size between left and right copies using these arrows. Indeed matched edges have indegree and outdegree at most one and increase strictly, so form paths. Conversely a path cover gives such a matching.

**Theorem 3.** Assume Theorem 8.1 of the same OpenAI paper. For every integer $x\ge2$, at least $b(n)$ distinct primes occur to order one or two in $P_n(x)$. If $aP_n(x)$ is 3-full then $a$ is divisible by at least $b(n)$ distinct primes. In fact $a$ is at least the product of the $b(n)$ smallest prime factors of $n$.

**Proof.** For each prime $r\mid n$ choose a prime $q_r$ occurring to order one or two in $P_r(x)$, possible since $r\ge13$. These witnesses are distinct by the repunit gcd identity. Either $q_r=r$ (if $x\equiv1\bmod q_r$), or the multiplicative order of $x$ modulo $q_r$ is $r$, giving $r\mid q_r-1$. In either case $q_r\ge r$. The other factor in

$$
P_n(x)=P_r(x)P_{n/r}(x^r)
$$

is congruent to $n/r$ modulo $q_r$. A witness can therefore be lost only when $q_r$ is a different prime factor of $n$, using squarefreeness. Each loss gives an arrow $r\to q_r$. Since the witnesses are distinct these arrows form a matching between the two copies. The surviving witnesses prove the first claim and must all divide a correcting weight, giving the rest.

For example if the prime factors lie in $[M,2M)$ with $M\ge13$, there are no arrows because any larger prime congruent to one modulo an odd prime $r$ is at least $2r+1$. In this case a correcting weight must be at least $n$. In particular no repdigit with such a length and base $x\le n$ is 3-full.

## 5. Repunit gcds in generalized Fermat equations

The lifting condition from [the simultaneous Fermat problem](Beal.md) gives a restriction even when there is only one row and no assumption of primitivity.

**Theorem 4.** Let $X+Y=Z$ in positive integers, where each term is supplied as a power of exponent at least two. If their gcd $G$ is a repunit $P_n(x)$ with $n\ge3$ and $x\ge2$, then exactly one of the following alternatives holds, assuming Theorem 8.1 and Corollary 8.2 of the Beal paper.

* At least two supplied exponents are two. Then $G=121$ or $400$, with $(x,n)=(3,5)$ or $(7,4)$ respectively.
* At most one supplied exponent is two. Then $G$ is 3-full and $3\le n\le11$.

In particular no repunit of length at least twelve occurs as such a gcd, even for imprimitive equations with variable signatures. Both square values occur, for example by taking $(X,Y,Z)=G(9,16,25)$ with all exponents two.

**Proof.** The smallest valuation at any prime occurs at least twice in an additive triple, since a unique term of smallest valuation cannot cancel. Thus at each prime dividing $G$, its valuation in $G$ is divisible by two of the three supplied exponents. With two square columns, every such valuation is even. The square classification applies. Otherwise every valuation is at least three, and the prime of order one or two supplied by Theorem 8.1 at lengths at least twelve is impossible.

**A quantitative version.** If $G=aP_n(x)$ with squarefree $n$ as in Theorem 3 and at most one square column, then $a$ is at least the product of the $b(n)$ smallest primes in $n$. In the narrow interval case of Section 4 this gives $a\ge n$. With at least two square columns, $G$ must be a square, so a fixed digit $a$ forces the squarefree part of $P_n(x)$ to equal that of $a$ by parity of valuations.

**A restriction for arrays.** If the powered terms themselves are common to every row and $G$ is a repunit of length at least three with a prime of order two, then a single pair of columns has exponent two in every row. Indeed the two terms attaining valuation two are the same integers in all rows, and each corresponding exponent must divide two. In the square case above both $121$ and $400$ have such a prime.
