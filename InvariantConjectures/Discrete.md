# Infinitely many coprime square-free decimations

A ternary word is square-free if it contains no nonempty consecutive factor $uu$. Its decimation of modulus $p$ is $w_{\langle p\rangle}=w_0w_pw_{2p}\cdots$.

**Theorem.** For every integer $p_0\ge3$, there are infinitely many increasing, pairwise coprime moduli $p_0,p_1,\ldots$ and one infinite ternary square-free word $w$ such that every $w_{\langle p_i\rangle}$ is square-free. In fact, for each $p_0\ge3$ there is an explicit integer $L_0$ such that the construction works for every sequence satisfying

$$
p_j\ge2000L_0\prod_{1\le i<j}p_i\qquad(j\ge1).
$$

This sufficient condition does not require coprimality. The word is computable from a computable sequence.

This answers the existence and smallest nontrivial starting modulus questions around Delépine, Ochem, and Rosenfeld's Question 32. Harju excluded $p_0=2$, so the smallest possible starting value among integers at least $2$ is $3$. The construction gives positive coprime tuples of every finite length, as considered in Question 31. It provides a sufficient regime for Question 32. The classification of all sequences and the geometric ratio bound in Question 33 remain open here. [Delépine, Ochem, and Rosenfeld, *Pairs of square-free arithmetic progressions in infinite words*, Questions 31–33](https://arxiv.org/pdf/2605.29853)

## 1. A common block system for the decimations

Use $\Sigma=\mathbb Z/3\mathbb Z$. A circular transducer of block length $L$ specifies a word $H(a,b)\in\Sigma^L$ for each pair of distinct letters $a,b$, with

$$
H(a+c,b+c)=H(a,b)+c
$$

for every $c$, adding letterwise. Its output on an infinite square-free input $t$ concatenates $H(t_j,t_{j+1})$ over $j\ge0$. A circular uniform morphism is the case in which the block ignores the second letter. We say a block system is square-free if it sends every infinite square-free input to an infinite square-free output.

For $p\mid L$ and $0\le\alpha<p$, define $D_{p,\alpha}H$ by retaining positions $\alpha,\alpha+p,\ldots,\alpha+(L/p-1)p$ in each block. This circular transducer gives the corresponding decimation of the output of $H$, starting at position $\alpha$.

Keep one circular block system $H$ of length $L\ge23$, a fixed offset $\alpha$, and all retained moduli $p$ dividing $L$ with $p>\alpha$. Require that $H$ and all $D_{p,\alpha}H$ be square-free. When $g$ is a circular square-free morphism of length $q$, the composition $H\circ g$ is a circular square-free transducer of length $Lq$. Its block on $a,b$ comes from applying $H$ to the pairs in $g(a)$, using the first letter of $g(b)$ for the final pair. Every pair used is distinct, since any prescribed unequal $a,b$ starts an infinite square-free word by alphabet symmetry and $g(a)g(b)$ is square-free. The old views satisfy

$$
D_{p,\alpha}(H\circ g)=(D_{p,\alpha}H)\circ g
$$

because each old $H$-block has length divisible by $p$. Their square-freeness follows. We choose $g$ to ensure the new modulus-$q$ view also preserves square-freeness.

## 2. Inserting a new modulus

For every $m\ge23$ there exists a circular $m$-uniform square-free morphism on $\Sigma$, by Currie's theorem as recorded in Delépine–Ochem–Rosenfeld's Proposition 18. Their Lemma 2 gives circular maps $h_d$ of lengths $d=23,24,25,26$ which send an infinite square-free input $z$ to a square-free concatenation even if each source letter $z_j$ uses a separately chosen $h_{d_j}$. All four images $h_d(0)$ begin with $01$, and

$$
h_{26}(0)=01210212021020121021201210
$$

contains all six ordered pairs of distinct letters as consecutive entries. This persists under adding a constant to all letters. [Delépine, Ochem, and Rosenfeld, Lemma 2 and Proposition 18](https://arxiv.org/pdf/2605.29853)

Let $q\ge2000L$. Take a circular $L$-uniform square-free morphism $K$ and recolor its output by a cyclic shift so that $K(0)_0=H(0,1)_\alpha$. For $0\le i<L$, write

$$
\alpha+iq=Lt_i+r_i,\qquad 0\le r_i<L.
$$

These are the $L$ positions of the new decimation in each composite block. For $i\ge1$, choose $a_i\in\Sigma$ so that $H(a_i,a_i+1)_{r_i}=K(0)_i$, which is possible by circularity. If $g(0)$ contains the ordered pair $(a_i,a_i+1)$ starting at $t_i$, then position $\alpha+iq$ of the composite block on input $0$ gives $K(0)_i$. These samples use pairs internal to $g(0)$, since $t_i+1<q$ follows from $i\le L-1$, $\alpha<L$, and $q\ge2000L$. For $i=0$, $t_0=0$, so it suffices that $g(0)$ begins with $01$.

Put $m=\lfloor2q/49\rfloor$ and $\lambda=q/m$, so $m\ge23$ and $24.5\le\lambda\le25$. Take a circular $m$-uniform square-free morphism $U$ whose image of $0$ starts with $0$, using a cyclic recoloring if needed. Apply $h_{d_j}$ to $U(0)_j$, with $d_j\in\{23,24,25,26\}$ to be chosen. Doing the same at the same relative positions of each $U(a)$ defines a circular morphism $g$. On any infinite square-free input, $g$ is $U$ followed by the concatenation in Lemma 2 with the chosen length schedule repeated every $m$ source letters. Thus $g$ is square-free for every such schedule.

Dedicate source block $j_i=\lfloor mt_i/q\rfloor$ to prescription $i$, giving it length $26$. For $i\ge1$, let $e_i$ be the start of an occurrence of the prescribed pair inside $h_{26}(U(0)_{j_i})$, where $0\le e_i\le24$. We require this block to start at $s_i=t_i-e_i$. For $i=0$, $j_0=s_0=e_0=0$, using the $01$ prefix of $h_{26}(0)$. Add a sentinel $j_L=m,s_L=q$. The rounding bound $0\le t_i-\lambda j_i<\lambda$ gives $|s_i-\lambda j_i|\le25$, also true at the sentinel.

Every gap $d=j_{i+1}-j_i$ is greater than $m/L-3$. In fact $-1<t_i-iq/L<1$ and the next floor gives $-2<j_i-im/L<1$, also true at the sentinel. Since $m/L\ge4000/49-1/L$, every gap has at least $60$ blocks. Its prescribed output length $s_{i+1}-s_i$ differs from $\lambda d$ by at most $50$. In that gap the first block has length $26$, and the remaining $d-1$ can use any lengths from $23$ to $26$. Their integer total lengths fill $[23d+3,26d]$, which contains $[\lambda d-50,\lambda d+50]$ for $24.5\le\lambda\le25$ and $d\ge60$. Choose the lengths independently within each gap to realize all the prescribed starts and total $q$.

This constructs a $q$-uniform circular square-free $g$ starting with $g(0)_0g(0)_1=01$ and realizes $D_{q,\alpha}(H\circ g)=K$. All sampled pairs are internal to the relevant $g$-block, so the next source letter is immaterial. The block $K(0)$ determines the other two by circularity. The identity in Section 1 proves that the invariant survives adding modulus $q$.

## 3. Seeds and the common infinite word

For $p_0\in\{13,17,18,19\}\cup\mathbb Z_{\ge23}$, use a circular $p_0$-uniform morphism from Currie's theorem. Its modulus-$p_0$ view at offset $0$ is a cyclic relabeling of the input. For the other integers $p_0\ge3$ except $6$, use the circular morphism in Table 2 of Delépine–Ochem–Rosenfeld and its displayed offset $0\le\alpha<p_0$. They verify that the full morphism and that decimation preserve square-freeness. For $p_0=6$, use their transducer $R$ from Proposition 22. Its block on $a,b$ has length six and starts with $a$. It is circular and preserves square-freeness, and its modulus-six offset-zero view is the input itself. Lengthen any seed of length less than $23$ by composing on the input side with a circular square-free morphism of length $23$. This preserves the original view by the identity in Section 1 and yields the stated seed length $L_0$. For $p_0=3$, the table gives $L_0=54,\alpha=1$. [Delépine, Ochem, and Rosenfeld, Proposition 18, Table 2 and Proposition 22](https://arxiv.org/pdf/2605.29853)

Iterate Section 2 with $q=p_j$. Writing $H_j=H_{j-1}\circ g_j$, the word $H_{j-1}(0,1)$ is a prefix of $H_j(0,1)$ since $g_j(0)$ begins with $01$. Every $H_j(0,1)$ is the prefix of a square-free output, by evaluating $H_j$ on any infinite square-free word starting with $01$. The nested blocks have unbounded length. Their limit $W$ is square-free because each finite factor lies inside one of the blocks. Let $w$ be $W$ with its first $\alpha$ letters deleted. Every finite prefix of $w_{\langle p_i\rangle}$, for any retained $p_i$, is eventually a prefix of the square-free output of $D_{p_i,\alpha}H_j$ on the same square-free input. Hence $w_{\langle p_i\rangle}$ is square-free.

All the finite choices can be made by search. A desired uniform circular morphism from Currie's theorem can be found by listing codewords and testing the resulting morphism on square-free words of length three, using Crochemore's uniform criterion. The length choices within each gap are finite integer sums. These operations compute each prefix of the common limit from finitely many given moduli. Successive primes larger than the displayed growth bound give a pairwise coprime sequence even when $p_0$ is composite. [Delépine, Ochem, and Rosenfeld, Theorem 21](https://arxiv.org/pdf/2605.29853)

Verification is by informal proof with the cited square-free morphism and transducer theorems.
