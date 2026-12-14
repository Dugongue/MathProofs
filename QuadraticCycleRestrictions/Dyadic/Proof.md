# A dyadic obstruction to long rational cycles of quadratic polynomials

**Theorem.** Let $f(t)=t^2+c$ with $c\in\mathbb Q$. If a rational point has exact period at least four, the reduced denominator of $c$ is divisible by **64**. Equivalently, every rational periodic point has period at most three whenever $v_2(c)>-6$, with $v_2(0)=+\infty$.

This puts no restriction on the odd part of the denominator or on the length being tested. It leaves the case $v_2(c)\le -6$ open in this argument. The proof uses the Hilbert product formula on a pair of functions of three consecutive points and a finite calculation with seven binary symbols.

[Eliahou and Fares, Proposition 2.1 and Theorem 2.12](https://arxiv.org/pdf/1903.08865) show that a cycle of length at least three forces the reduced denominator to be $D^2$ with $4\mid D$, and each cycle point to have reduced denominator $D$. Their polynomial has constant term $-c$ in their notation. We exclude **exactly** the remaining case $v_2(D)=2$ for periods greater than three. The restriction to those periods matters. The polynomial with $c=-29/16$ cycles through $-1/4,-7/4,5/4$ in that order.

## 1. A Hilbert symbol on consecutive triples

Take a rational cycle of length $n\ge 3$. For any consecutive triple $a,b,d$ put

$$
T=1+b-a=\frac{a+d}{a+b},\qquad B=b+d.
$$

Here $d-b=(b-a)(b+a)$, which proves the ratio formula. No two distinct points on the cycle are negatives of one another since the map acts bijectively. Hence $T$ and $B$ are nonzero.

**Lemma.** At every place $v$ of $\mathbb Q$,

$$
(T,-B)_v=1.
$$

We use the standard quadratic Hilbert symbol. We recall that two units have symbol one at an odd prime and $(u,-u)_v=1$. At a real place a negative symbol requires both entries negative. See the [Hilbert symbol formulas](https://math.mit.edu/classes/18.782/2023sp/LectureNotes10.pdf) and [Hilbert reciprocity](https://math.mit.edu/classes/18.782/2023sp/LectureNotes10.pdf#page=4).

At the real place suppose $T<0$ and $B>0$. Since $B=T(a+b+1)-1$, we have $a+b<-1$. Also $b-a<-1$, so $d-b>0$. As $d+b>0$ too, we have $d>0$ and $f(d)-d=(d-b)(d+b)>0$. Strict increase of $f$ on the nonnegative reals now contradicts periodicity.

At an odd prime $p\nmid D$ all pair sums are units. Indeed for any distinct cycle indices $i,j$ the products of $x_{i+k}+x_{j+k}$ over $0\le k<n$ telescope to one by the difference-of-squares identity, and every factor is integral. Thus $T,-B$ are units.

Fix an odd $p\mid D$. Write $u\sim v$ when $u/v\in 1+p\mathbb Z_p$, so the two rational numbers have the same square class locally. Every cycle point is equivalent to $b$ or $-b$, since the squares of their reduced numerators of denominator $D$ are congruent modulo $p$ by the recurrence. Put $\tau=2b$, of negative valuation.

If $d\sim b$ then $B\sim\tau$. When $a\sim b$ the ratio formula gives $T\sim1$. When $a\sim-b$ we have $T\sim\tau$. Both cases give the lemma.

Suppose now $d\sim-b$. Starting at $d$, let $r$ count the successive transitions during which both points are equivalent to $-b$, stopping at the first transition back to a point equivalent to $b$. This transition exists by periodicity. Initially $d-b\sim-\tau$. The difference across the transition back is equivalent to $\tau$. It equals $d-b$ multiplied first by $B$ and then by $r$ sums equivalent to $-\tau$. Consequently

$$
-B\sim(-\tau)^{-r}.
$$

If $r=0$ we are done. Otherwise $f(d)\sim-b$. For $a\sim-b$ we again have $T\sim\tau$. For $a\sim b$ use

$$
a+d=\frac{b-f(d)}{a-d}\sim1,\qquad T\sim\tau^{-1}.
$$

In both cases $-B$ is locally a power of $-T$ modulo squares, so the symbol is one. This completes the check at every odd prime. The product formula forces the symbol at 2 to be one as well.

## 2. An exact calculation at 2

Suppose $v_2(D)=2$. Set $u_i=4x_i$ and $\kappa=16c$. The $u_i$ are odd 2-adic units satisfying

$$
4u_{i+1}=u_i^2+\kappa,\qquad \kappa\equiv3\pmod8.
$$

Write a zero for $u_i\equiv1\bmod4$ and a one for $u_i\equiv3\bmod4$. This cyclic word has full period $n$. Indeed if two rotations agreed forever then the corresponding sums $x_i+x_j$ would have valuation $-1$ on every simultaneous shift. The valuation of their nonzero difference would decrease by one at each step, contradicting periodicity.

For each starting index use the lemma with the corresponding triple. Removing square denominators gives the necessary test

$$
(4+u_1-u_0,-u_1-u_2)_2=1.
$$

Enumerate the 128 possible $\kappa\bmod 1024$ congruent to 3 modulo 8 and the 256 odd $u_0\bmod512$. Recover $u_i\bmod 2^{9-i}$ for $1\le i\le6$ by the recurrence. Squaring two odd integers congruent modulo $2^j$ preserves congruence modulo $2^{j+1}$, so division by four loses at most one bit per step. Thus all seven symbols and both Hilbert entries modulo 128 are known.

If either entry is divisible by 32, retain the window without testing. Otherwise write the entries $2^e u,2^f v$ with odd units $u,v$. Their residues determine $e,f$ and both units modulo 8. Retain the window precisely when

$$
\frac{u-1}2\frac{v-1}2+e\frac{v^2-1}8+f\frac{u^2-1}8\equiv0\pmod2.
$$

There are 76 distinct surviving seven-symbol windows. Repeatedly discard every window without both a predecessor and a successor in the current set, using overlaps of six symbols. The counts are $76,26,12,10$ and then constant. The remaining graph is the disjoint union of these directed cycles, returning to the first entry of each row.

~~~text
0000000
1111111
0101010 1010101
0010010 0100100 1001001
0110110 1101101 1011011
~~~

[Check.py](Check.py) reproduces the enumeration and verifies the successor rule in standard Python 3. Run with assertions enabled using `python -B Check.py`. No search over rational parameters, truncation of the possible period or external software package is needed.

Every window on a periodic word must survive each deletion, since its actual two neighbors also survive. Every remaining vertex has a unique successor. Thus the word has period at most three, and the full-period observation gives $n\le3$. This proves the theorem.
