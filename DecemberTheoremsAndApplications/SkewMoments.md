# Recovering integral skew orbits from two moments of local counts

At rank five a system can have solutions modulo every integer and no integral solution. Yet **the first and third moments of the local orbit counts determine the exact integral count through rank five**. At rank six there are two systems with isomorphic normalized solution schemes over every $\mathbb Z_p$ and over $\mathbb R$, with respectively two and zero integral orbits. In arbitrary rank, mixed second moments decide whether two systems have the same permutation character. A finite list of test systems can thus identify a global count whenever it is constant on the surviving character class.

The explicit prime ranges below use [OpenAI, *The extended Riemann hypothesis for Dedekind zeta functions*, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf). The other implications, including the obstruction at six, are independent of that manuscript. This is a mathematical deduction relative to its stated theorem, with no independent certification or priority claim.

## Input and finite rule

Consider [Fedor Manin's Q-SKEW equations, Lemma 7.1](https://arxiv.org/pdf/2007.10632#page=17), with the extra equation $p_{12}=1$, where $p_{ij}=\det(v_i,v_j)$ for two-entry columns. The equations are affine linear in the determinants. The unique simultaneous $\mathrm{SL}_2$ transformation sending the first two columns to the standard basis normalizes each orbit over every commutative ring. Assume the normalized coordinate algebra $A$ is free of finite positive rank $d$ over $\mathbb Z$, with reduced rational fiber. Write $D_A$ for its absolute trace discriminant.

The data at a prime $p$ are
$$
a_p=\frac{\#\{\text{solutions over }\mathbb F_p\}}{p(p^2-1)}
=\#\operatorname{Hom}(A,\mathbb F_p).
$$
All ring maps are unital. The integral orbit count is $N(A)=\#\operatorname{Hom}(A,\mathbb Z)$. Let $\Omega_A$ be the $d$ embeddings of $A_{\mathbb Q}$ into $\overline{\mathbb Q}$ and $\chi_A$ the number of fixed points of a Galois element. Then $N(A)$ counts points fixed by the whole group, since rational images of integral elements lie in $\mathbb Z$. For $p\nmid D_A$, $a_p=\chi_A(\mathrm{Frob}_p)$ by unramified factorization. Indeed the index in the maximal order has square dividing $D_A$, and all the constituent fields are unramified there.

Choose an integer $\Delta\ge D_A$, put $L=\lceil\log_2(2\Delta)\rceil$, and allow up to $E$ arbitrary erroneous or missing prime entries. Fill missing values with zero and clip each reported count to $[0,d]$, obtaining $b_p$. No list of bad primes is required. For positive $h$ define
$$
X_h(d)=\left[8\left(hd^{h-1}L+(23+E)d^h\right)\right]^2.
$$

For $d\le5$, add $5-d$ to each $b_p$, corresponding to adjoining that many separate rational points by direct product with copies of $\mathbb Z$. Take $x=X_3(5)$ and compute
$$
m_j=\operatorname{round}\left(\frac{2}{x^2}\sum_{p\le x}
(x-p)\log p\, (b_p+5-d)^j\right),\qquad j=1,3.
$$
Use the table and **subtract $5-d$ from the last column**.

| $m_1$ | $m_3$ | Integral orbits after adjoining the points |
|---:|:---|---:|
| 1 | any | 0 |
| 2 | 21, 24, 28 | 0 |
| 2 | 15, 16, 23, 32 | 1 |
| 3 | 45, 63 | 1 |
| 3 | 37, 47 | 2 |
| 4 | 76 | 3 |
| 5 | 125 | 5 |

For example, the sign pair plus natural triple for $S_3$ has fixed counts $5,1,2$ on classes of sizes $1,3,2$. It gives $(2,24)$ and zero integral orbits. A fixed point plus the natural $A_4$ action gives the very same set of local fixed counts, yet gives $(2,16)$ and one integral orbit. Even the first two moments together can fail. A fixed point plus the symmetries of a square gives $(m_1,m_2,m_3)=(2,6,23)$, while the $S_3$ example gives $(2,6,24)$.

## Why the finite average rounds exactly

The limiting orbit interpretation for zero-dimensional sets is [Akbary and Wong, Theorem 1.7](https://www-math.nsysu.edu.tw/~pjwong/stuff/moments.pdf#page=5). Here we need an integer from a prescribed finite range. The same proof of the following estimate handles mixed products.

Take $h$ algebras $A_i$ as above, possibly repeated, each of rank at most $d$ and discriminant at most $\Delta$. Let $b_{i,p}$ be the clipped counts, with at most $E$ erroneous primes in the union. Let $G$ be the Galois group of a common splitting field. For every $x\ge X_h(d)$,
$$
\left|\frac{2}{x^2}\sum_{p\le x}(x-p)\log p\prod_i b_{i,p}
-\frac1{|G|}\sum_{\sigma\in G}\prod_i\chi_{A_i}(\sigma)\right|\le\frac14 .
$$
The second term is an integer by the orbit counting lemma applied to $\prod_i\Omega_{A_i}$. Thus numerical evaluation to absolute error less than $1/4$ suffices.

To prove the estimate put $C=\bigotimes_i A_i$ and $n=\operatorname{rank}C\le d^h$. The trace matrix is the Kronecker product of the individual matrices. Hence
$$
\log D_C=\sum_i(n/\operatorname{rank} A_i)\log D_{A_i}
\le R:=h d^{h-1} L .
$$
Write $C_{\mathbb Q}=\prod_{\nu=1}^r K_\nu$. The number $r$ of field factors is exactly the orbit count above, and $\sum_\nu\log|\operatorname{disc}K_\nu|\le R$ by passage to the maximal order.

For $x\ge100$, [Grenié and Molteni, *Explicit smoothed prime ideals theorems under GRH*, Theorem 1.1](https://arxiv.org/pdf/1312.4465#page=3) gives
$$
\left|\sum_{N\mathfrak p^j\le x,\ j\ge1}
(x-N\mathfrak p^j)\log N\mathfrak p-\frac{x^2}{2}\right|
\le x^{3/2}(\log|\operatorname{disc}K|+8[K: \mathbb Q])
$$
for each number field $K$. Indeed in their first inequality drop the negative terms, use $\log x/\sqrt x\le1$, $1/\sqrt x\le0.1$ and $x^{-3/2}\le0.001$. The coefficient on the log discriminant is at most $0.5375+0.10155+0.001$, and $5.3879+1+0.83419+0.004<8$. Their separate rational-field bound is smaller. Summing over $\nu$ costs at most $x^{3/2}(R+8n)$.

At any rational prime power $p^a$, the combined coefficient before smoothing is at most $n\log p$. Each prime ideal of residue degree $f\mid a$ contributes $f\log p$, and the sum of the residue degrees is at most $n$. Discarding $a\ge2$ therefore costs at most $nx\pi(\sqrt x)\log x\le14n x^{3/2}$. For the elementary last bound write $\theta(y)=\sum_{p\le y}\log p$. The primes in $(m,2m]$ divide $\binom{2m}{m}\le4^m$, so summing dyadically to the next power of two gives $\theta(y)\le4y\log2\le3y$. Thus $\pi(y)\log y\le\sqrt y\log y+2\theta(y)\le7y$ for $y\ge2$.

The coefficient at $p$ is the desired product times $\log p$ outside $D_C$ and the erroneous entries. Both multipliers are between zero and $n$ when each count is clipped to its own rank. Replacing the remaining terms costs at most $nx(R+E\log x)$. Since $R,\log x\le\sqrt x$, division by $x^2/2$ now gives error at most
$$
\frac{2}{\sqrt x}\big(R+(23+E)d^h\big)\le\frac14 .
$$
Adjoining rational points preserves the discriminant, so this proves the rounding step in the table as well.

## Checking the table

For five points $m_1$ is the number of orbits. One, four or five orbits force the stated numbers of singletons. With three orbits the partition is $3+1+1$ or $2+2+1$. A transitive triple has image $C_3$ or $S_3$, giving cubic means 47 or 37 after adding two fixed points. Two pairs have diagonal or independent swaps, giving 63 or 45 after adding one fixed point.

With two orbits the partition is $2+3$ or $1+4$. On $2+3$ the image is either $C_2$ times the transitive triple group, or the graph of the sign on $S_3$. Indeed the kernel of projection to the triple either supplies an independent swap or is trivial. The two product cases give 28 and 21, and the graph gives 24. On $1+4$ the transitive image on four points has order $4,8,12$ or $24$ by orbit-stabilizer and divisibility. In order four it is regular, in order eight a Sylow subgroup acting as the symmetries of a square, and in order twelve the unique index-two subgroup $A_4$ since transpositions are conjugate and generate $S_4$. The last possibility is $S_4$. Their cubic means including the singleton are $32,23,16,15$, respectively. This exhausts the table.

## What remains computable in arbitrary rank

1. **Exact distribution.** Compute the unmixed moments through $d-1$ at $x=X_{d-1}(d)$ for $d\ge2$, and set $m_0=1$. A permutation cannot fix exactly $d-1$ points. Its possible counts therefore lie in the $d$-element set $S=\{0,\ldots,d\}\setminus\{d-1\}$. Solving $m_j=\sum_{u\in S}\rho_u u^j$ gives the exact rational frequencies by Vandermonde inversion. These are the prime densities by Chebotarev. The case $d=1$ has count one everywhere at good primes.
2. **A sufficient condition for a global count.** Put $t=m_1$ and $q=m_2-t^2$ using $x=X_2(d)$. Every ordered pair of orbits contributes at least one orbit to the Cartesian square. A nonsingleton orbit paired with itself contributes at least two, from equal and distinct pairs. Thus $N(A)\ge\max(0,t-q)$. If $q=1$ exactly one orbit is nonsingleton, so $N(A)=t-1$ in any rank. If $q=0$ all points are fixed.
3. **Comparison with a prescribed list.** For each candidate $B$ compute the rounded mixed moments $m_{AA},m_{AB},m_{BB}$ at $x=X_2(d)$ using common upper bounds for the ranks, discriminants and error unions. Then
$$
m_{AA}-2m_{AB}+m_{BB}
=\frac1{|G|}\sum_{\sigma\in G}(\chi_A(\sigma)-\chi_B(\sigma))^2 .
$$
Zero is equivalent to equality of permutation characters on a common Galois group, also called Gassmann equivalence. It determines agreement at every jointly good prime, even of the cycle type, by using the fixed counts of powers and Möbius inversion. If the unknown system is promised to belong to the list, retain exactly the zero-distance candidates. A common integral count among those candidates answers the question. If they differ, extra information may be needed. This comparison uses a prime cutoff polynomial in $d$, $L$ and $E$ and does not require constructing the splitting field.

## A sharp failure even over every finite ring

[Lin, Shinder and Zimmermann, Proposition 2.5 and Example 2.7(1)](https://content.algebraicgeometry.nl/2023-6/2023-6-024.pdf#page=7) establish the small-set rigidity and give the six-point Klein-four relation. To make this obstruction persist at **ramified** primes too, use the classical biquadratic field $K=\mathbb Q(\sqrt{13},\sqrt{17})$ appearing in [Browning and Newton, §1](https://arxiv.org/pdf/1411.7775#page=1). Take
$$
A=\mathcal O_K\times\mathbb Z\times\mathbb Z,\qquad
B=\mathcal O_{\mathbb Q(\sqrt{13})}\times
\mathcal O_{\mathbb Q(\sqrt{17})}\times
\mathcal O_{\mathbb Q(\sqrt{221})}.
$$
They have $N(A)=2$ and $N(B)=0$. Every decomposition subgroup is cyclic. Away from 13 and 17 the extension is unramified, including at 2 since both quadratic discriminants are odd. At 13 the number 17 is a square locally since $17\equiv2^2\bmod13$, and at 17 the number 13 is a square since $13\equiv8^2\bmod17$. The real place splits completely.

At a split prime both rational local algebras are $\mathbb Q_p^6$. Otherwise the decomposition group has order two. With $F/\mathbb Q_p$ the resulting quadratic completion, $K$ gives two copies of $F$, one quadratic subfield splits and the other two give $F$. Thus both algebras are $\mathbb Q_p^2\times F^2$. Taking integral closures gives isomorphic $\mathbb Z_p$-orders at every prime. In particular both absolute discriminants equal $13\cdot17\cdot221=48841$. Reduction and the Chinese remainder theorem give isomorphisms modulo every positive integer, hence identical orbit counts over every finite commutative ring by factoring through its characteristic.

Finally these orders really do occur as normalized skew systems. For either order choose an integral basis $e_0=1,e_1,\ldots,e_{d-1}$, possible since $1$ is primitive by integrality. Write $e_i e_j=\sum_k c_{ijk}e_k$. Add pairs of columns $U_i,V_i$ for $1\le i<d$, and impose
$$
p_{1,U_i}=p_{2,V_i}=p_{2,U_i}+p_{1,V_i}=0,\qquad
p_{U_i,V_j}=c_{ij0}+\sum_{k=1}^{d-1}c_{ijk}p_{1,V_k}.
$$
After normalization these are $U_i=(t_i,0)^\mathsf T$, $V_i=(0,t_i)^\mathsf T$ and precisely the multiplication-table equations for $e_i\mapsto t_i$. Hence each system represents its stated order over every base ring. The two systems have the same number of columns, rank and discriminant. Appending identical copies of $\mathbb Z$ preserves the gap of two integral orbits at every higher rank. The obstruction concerns recovery from local data alone. The global multiplication tables themselves distinguish the orders.
