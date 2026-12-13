# When a nonempty identity forces a fixed free group

## 1. A semigroup construction

Write $S^+(D)$ for the set of nonempty products of letters from $D$ in a group. Suppose a finite tuple $A$ together with $y$ freely generates a group $H$. Put

$$
D=A\cup\{y^{-1}a^{-1}y:a\in A\}\cup\{y^{-1}\}.
$$

In this formula $A$ also denotes its set of entries. We will vary one extra element $x$ of the ambient group.

* If $x=u y u^{-1}$ with $u$ a word in $A$ without inverses, possibly empty, then $S^+(D\cup\{x\})=H$.
* If $\langle H,x\rangle$ admits a homomorphism to $\mathbb Z$ killing $H$ and sending $x$ to $1$, then $1\notin S^+(D\cup\{x\})$.

For the first assertion, the identity

$$
x\,u\,(y^{-1}u^{-1}y)\,y^{-1}=1
$$

is a nonempty product of the indicated generators. Indeed the parenthesized part uses the conjugated inverse letters in reverse order. The product preceding the last letter gives $y$ in the semigroup. Conjugating the inverse letters back now gives every $a^{-1}$. Thus the semigroup contains $H$ and all its generators belong to $H$.

For the second assertion, any product equal to $1$ must omit $x$. In $H$, the exponent sum in $y$ then forces it to omit the separate generator $y^{-1}$ as well. The letters left are $A$ and $y^{-1}A^{-1}y$. In the free product $\langle A\rangle *\langle y\rangle$, successive nonempty blocks of one type or the other give a nontrivial reduced product. Within a block there is no cancellation of the $A$-letters since they have the same sign. This proves the assertion.

## 2. Arithmetic input

Take any computably enumerable set $E\subseteq\mathbb N$. Use a fixed deterministic counter machine accepting precisely $E$ from initial registers $(j,0,\ldots,0)$ and clearing all registers before entering a final state with no outgoing instruction. Here one can use any finite number of registers with increment and zero-test with conditional decrement. These instructions simulate tape stacks by multiplication and division with remainder by a fixed base, using scratch registers. An initial unary input is obtained by repeated decrement of the first register.

Use states $0,\ldots,M-1$ with start $s_0$ and terminal $s_*$. Encode state $s$ and registers $r_l$ by $n=s+M N$ with $N=\prod_l p_l^{r_l}$ for distinct primes headed by $p_1=2$. As in [I. Kazachkov, *The membership problem for right-angled Artin groups and mapping class groups*](https://arxiv.org/abs/2611.37215), use a finite list of rules

$$
\alpha_i+P_i k\longrightarrow\beta_i+Q_i k
\qquad(k\in\mathbb Z,\ 1\le i\le r).
$$

More explicitly, an increment with prime $p$ sends $s+Mk$ to $s'+Mpk$. A decrement sends $s+Mpk$ to $s'+Mk$, and the zero branch sends $s+M(d+pk)$ to $s''+M(d+pk)$ for each $1\le d<p$. A jump keeps $N$ unchanged. All domains are disjoint, each $P_i,Q_i$ is positive, and $0\le\alpha_i<P_i$. In particular every transition applied to a nonnegative number has $k\ge0$ and nonnegative output.

Write $t=s_*+M$, a sink, and $n_j=s_0+M2^j$. The undirected component of $t$ consists exactly of vertices reaching it by forward steps. For each edge its endpoints either both reach $t$ or neither does, by determinism and the absence of an outgoing step at $t$. Thus $n_j$ lies in that component exactly when $j\in E$.

## 3. Oriented generators for every cycle

Let $s\ge0$. Take the right-angled Artin group $G$ of the cycle

$$
a,b,c_0,\ldots,c_s,d,e
$$

in this order, with consecutive vertices commuting, including $e,a$. Write $P$ for the path group obtained by omitting $e$, and $L=\langle a,d\rangle$. Then $G$ is obtained from $P$ by adjoining $e$ centralizing $L$. Put $x_n=b^n e b^{-n}$ and $y=x_t$.

We use the following precise inputs from Kazachkov, in the sections *Realization by double cosets*, *Membership in $G$*, and *RAAGs defined by longer cycles*. Add auxiliary data $(\alpha_0,P_0,\beta_0,Q_0)=(0,1,0,1)$. Put

$$
\begin{aligned}
g_i&=a^i b^{\alpha_i}c_0^{-\beta_i},&
z_i&=a^i b^{P_i}c_0^{-Q_i}a^{-i},\\
v_{i,l}&=g_i(c_{l-1}c_l^{-1})g_i^{-1}\quad(1\le l\le s),&
w_i&=g_i d^{-i}\quad(i>0).
\end{aligned}
$$

For $0\le i\le r$ take all these $z_i,v_{i,l}$ and the $w_i$ for $i>0$. They freely generate a subgroup $U$ of $P$. Kazachkov's arithmetic realization identifies $Ub^n L=Ub^m L$ with connectivity in the undirected progression graph. His terminal freeness result, after conjugation by $b^t$, gives that this basis together with $y$ freely generates $H=\langle U,y\rangle$, since the source progressions are disjoint and omit $t$. The case $s=0$ is the original pentagon with $c=c_0$, with no $v$ letters.

Orient this basis of $U$ by **inverting just $z_0$ and all $v_{0,l}$**. Call the resulting tuple $A$. For a step $n=\alpha_i+P_i k\to m=\beta_i+Q_i k$ with $n\ge0$, form

$$
u_{n,m}=z_i^k
 \left(\prod_{l=1}^{s}v_{i,l}^{m}\right)
 w_i
 \left(\prod_{l=s}^{1}v_{0,l}^{-m}\right)
 z_0^{-m},
$$

where the second product is in descending order. This is a word in $A$ without inverses. For the first product the middle factors telescope to $g_i c_0^m c_s^{-m}g_i^{-1}$ by adjacent commutations, and the second product equals $c_s^m c_0^{-m}$. Since $z_i^k g_i=a^i b^n c_0^{-m}$ and $z_0=bc_0^{-1}$, we obtain

$$
u_{n,m}=a^i b^n c_s^{-m}d^{-i} c_s^m b^{-m}
       = b^n a^i d^{-i} b^{-m}.
$$

In particular $x_n=u_{n,m} x_m u_{n,m}^{-1}$. If $n\ge0$ is in the component of $t$, concatenation gives $x_n=u y u^{-1}$ for a word $u$ in $A$ without inverses. This is the first case of Section 1.

## 4. A homomorphism for every rejected input

Suppose $Ub^nL\ne Ub^t L$. Let $V$ be the free abelian group with basis $\delta_{pL}$ indexed by left cosets of $L$ in $P$, with $P$ acting by left multiplication. Map $G$ into $V\rtimes P$ by

$$
p\longmapsto(0,p)\quad(p\in P),\qquad e\longmapsto(\delta_L,1).
$$

This respects all defining relations since $L$ fixes its own coset. In particular $x_m$ maps to $(\delta_{b^mL},1)$. The image of $\langle H,x_n\rangle$ lies in $V\rtimes U$. Summing vector coefficients on the orbit $Ub^nL/L$ defines a homomorphism on this latter group, since $U$ permutes that orbit. It kills $U$ and $y$ and sends $x_n$ to $1$. Section 1 now excludes every nonempty identity.

Consequently for all $n\ge0$, the semigroup generated by $D\cup\{x_n\}$ either equals the fixed free group $H$ or excludes $1$. For $n=n_j$ the first alternative holds exactly for $j\in E$.

## 5. The four-strand threshold

For $s=0$, embed the pentagon group into $PB_4$ as follows. Take on the five-punctured sphere the boundaries of thin neighborhoods of consecutive pairs of punctures along an equator. Disjoint pairs give disjoint curves and overlapping pairs yield intersecting curves by the partitions on punctures. Their disjointness graph is a pentagon. By [T. Koberda's embedding theorem](https://arxiv.org/abs/1007.1118), sufficiently large common powers of the Dehn twists give an embedding. Remove a small open disk around one puncture away from all supports. The lifted twists still satisfy the disjointness relations and define pure four-strand braids. Capping returns the embedding, so this lift is injective. All powers and braids in the embedding are fixed independently of the input.

Taking $E$ c.e.-complete proves hardness for both the identity and group problems. Each is c.e. since the word problem is decidable and one can enumerate nonempty products until finding the identity or, respectively, finding inverses for all generators. The same conclusions hold in all larger braid and pure braid groups by adding strands. For at most three strands decidability follows from the rational subset membership result for $B_3$ as explained in [Gray and Nyberg-Brodda, §3](https://arxiv.org/abs/2409.11335), and passage to subgroups.

The input set $E$ can in particular be the solvability set of the fixed affine-parameter system for any nonzero integral bilinear map from [D. Ganz, *Manin's bilinear conjecture and the decidability of map extension*, v2, Theorem D(1)](https://hexagonmath.org/abs/2612.00484v2). The machine enumerates integral tuples in increasing height and tests the equations. Thus solvability for parameter $j$ is equivalent both to the occurrence of a nonempty identity and to generation of the fixed group $H$ by the semigroup at exponent $s_0+M2^j$. Taking the ordinary halting set instead makes the decision thresholds independent of the bilinear theorem.
