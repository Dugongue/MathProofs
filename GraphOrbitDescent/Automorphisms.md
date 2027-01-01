# Large primes acting on chief factors

Let $F(H)$ denote the Fitting subgroup of a finite group $H$. A $q$-element means an element of prime power order at the prime $q$, allowing the identity. All logarithms here have base two.

**Theorem 1.** Suppose $t\ge5$, $H\in\widehat\Gamma_t$ and $b\ge\log |H|$. For every prime
$$
                            q>4(t+b)^2
$$
each $q$-element of $\operatorname{Aut}(H)$ acts trivially on $H/F(H)$. In particular the result applies to a section $H$ of an arbitrary subgroup of a product of copies of $S_t$, with $b$ charged only for the section.

Recall that $\widehat\Gamma_t$ requires **all** composition factors to embed in $S_t$. This class is closed under sections, extensions and finite products as in [String](String.md). Its members have no prime divisors greater than $t$. The proof uses the small faithful permutation actions of automorphism groups of nonabelian simple groups, and otherwise only elementary arguments. We first isolate the linear step.

## 1. A nilpotent linear group

**Lemma 2.** Let $R\le\operatorname{GL}_d(k)$ be a finite nilpotent group over an algebraically closed field $k$ whose characteristic does not divide $|R|$. Suppose $g$ normalizes $R$, is a $q$-element of $\operatorname{GL}_d(k)$, and $q\nmid |R|$, $q>d^2$. Then $g$ centralizes $R$.

**Proof.** We use the following observation repeatedly. If a $q$-element acts on a finite group $J$ of order prime to $q$, fixes a normal subgroup $N$ pointwise and induces the identity on $J/N$, then it fixes $J$ pointwise. Indeed for $x\in J$ we have $x^g=xu$ with $u\in N$. Iteration gives $x^{g^j}=xu^j$. Taking $j$ equal to the order of $g$ proves $u=1$.

We argue by induction on $d$, with the zero-dimensional case immediate. Suppose first that $R$ has a characteristic abelian subgroup acting by more than scalars. Its simultaneous eigenspaces give a direct decomposition into at least two nonzero summands. The whole normalizer of $R$ permutes these summands, and $g$ fixes each since their number is at most $d<q$. Let $R_0$ be the kernel of this permutation action of $R$. On each summand the induced image of $R_0$ is nilpotent and normalized by the restriction of $g$. Induction gives centralization there. Hence $g$ fixes $R_0$ pointwise by conjugation. It also acts trivially on $R/R_0$ since it fixes all summands. The observation gives the conclusion.

In the remaining case $Z(R)$ is scalar and $R$ has class at most two. Indeed for class $c\ge3$ the lower central term $\gamma_{c-1}(R)$ would be characteristic, noncentral and abelian. For the last assertion, commutation with any of its elements takes values in the center and defines a homomorphism on $R$, hence kills the derived group which contains that term.

As in [Affine, Lemma 3](Affine.md), the matrices representing distinct cosets of $Z(R)$ in $R$ are linearly independent. Conjugation by $R$ multiplies each by a scalar character, and equal characters would make their ratio central. Simultaneous eigenvectors for distinct characters are independent, as one sees by applying a separating operator to a shortest nontrivial relation and subtracting a scalar multiple of that relation. Thus $[R:Z(R)]\le d^2$. It follows that $g$ acts trivially on $R/Z(R)$ and it centralizes the scalar center. The observation again gives the conclusion. $\square$

## 2. Proof of Theorem 1

Fix $t,b,q$ and induct on $|H|$, the trivial group being immediate. Write $\alpha$ for the given automorphism. The multiset of chief factors with their conjugation actions by $H$, up to $H$-equivariant group isomorphism, is independent of a chief series. This is the Jordan–Hölder theorem with operators, applied with the conjugation operators of $H$. Equivalently the isomorphisms in the usual common refinement proof respect conjugation, since the subgroups in both series are normal in $H$.

There are at most $\log|H|\le b$ factors. Transport by $\alpha$ acts on their isomorphism classes, sending $M/N$ to $M^\alpha/N^\alpha$ with its $H$-action. This is well defined since $\alpha$ transports an intertwiner to an intertwiner, twisting both actions by the same automorphism. The multiset is invariant and $q>b$, so each class is fixed.

Fix a factor $E=M/N$, let $\rho:H\to\operatorname{Aut}(E)$ be the conjugation action, and put $J=\rho(H)$. Use left conjugation in this notation. Choose an $H$-equivariant isomorphism from the transported factor back to $E$ and compose it with the map from $E$ induced by $\alpha$. The result $u\in\operatorname{Aut}(E)$ satisfies
$$
                       u\rho(x)u^{-1}=\rho(\alpha(x))
                              \qquad(x\in H).
$$
In particular the kernel of $\rho$ is invariant and $\alpha$ induces a $q$-element on $J$. The order of $u$ may have other prime divisors. Raise $u$ to the prime-to-$q$ part of its order to obtain a $q$-element $g$. It suffices to show that $g$ centralizes $J$, since the power used is coprime to the order of the induced automorphism.

If $E$ is nonabelian it is $T^r$ for a nonabelian simple composition factor $T$ and $r\le b$. The automorphism $g$ fixes each direct factor as $q>r$. For $T$ embedding in $S_t$, $\operatorname{Aut}(T)$ acts faithfully on at most $3t\log t$ letters by [Ye, Chapter 2, last lemma](https://hexagonmath.org/pdf/2701.00751v1), also in the [author's text](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf). Thus $q>3t\log t$ forces the action on each simple factor to be trivial.

If $E$ is elementary abelian of order $p^d$, then $d\le b$ and $J$ is a faithful irreducible linear group on $E$. It is a quotient of strictly smaller order than $H$, because the nontrivial subgroup $M$ centralizes $M/N$. Hence the induced $q$-element on $J$ centralizes $J/F(J)$ by induction. On the other hand $F(J)$ has order prime to $p$. A normal $p$-subgroup of $J$ has a nonzero fixed vector on $E$ by orbit counting. Its fixed space is invariant under $J$, so by irreducibility and faithfulness that subgroup is trivial. The Sylow $p$-subgroup of the nilpotent characteristic group $F(J)$ is such a normal subgroup. Now apply Lemma 2 to $F(J)$ after extending scalars to an algebraic closure. We have $q>d^2$, and $q$ does not divide $|J|$ since $J\in\widehat\Gamma_t$. Thus $g$ centralizes $F(J)$. The opening observation of Lemma 2 applied to $J$ finishes this case.

We have proved that $x^{-1}\alpha(x)$ centralizes each chief factor. The intersection $C$ of their centralizers in $H$ is nilpotent and normal. Indeed intersect a chief series with $C$. Commuting with $C$ carries each resulting term into its predecessor. Thus $C\le F(H)$, proving the theorem. $\square$

## 3. Consequence for an acting group

Suppose $P\trianglelefteq L$ with $P\in\widehat\Gamma_t$, $L/P\in\mathcal C_h(t)$, and $\log|P/F(P)|\le b$. Put $w=\lceil4(t+b)^2\rceil$. Then
$$
                          L\in\mathcal C_{h+3}(w).
$$
Indeed set $H=P/F(P)$ and take $D/P$ normal solvable of Fitting height at most $h$ in $L/P$, with remaining quotient in $\widehat\Gamma_t$. Let $J$ be the kernel of the action of $D$ on $H/F(H)$. This kernel is normal in $L$. Every prime dividing $|D/J|$ is at most $w$ by Theorem 1, since the action factors through $\operatorname{Aut}(H)$ and a prime divisor of the image occurs in the image of a Sylow subgroup. All its nonabelian composition factors come from $P$ since $D/P$ is solvable. Thus $D/J\in\widehat\Gamma_w$, as is $L/J$ by extension closure.

The intersection $J\cap P$ maps into the center of $H/F(H)$. The kernel of the map from $P$ to this section has two nilpotent layers, namely $F(P)$ and $F(H)$ on the successive quotients. Hence $J\cap P$ has Fitting height at most three. The quotient $J/(J\cap P)$ embeds in $D/P$, proving the assertion. If $\log|P|$ itself is at most $b$, one can apply the argument directly with $H=P$ to obtain height $h+2$.
