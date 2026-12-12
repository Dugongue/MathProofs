# A ring with a coanalytic-complete Diophantine problem

## 1. The rings

For $j\ge0$ let
$$
 \mathcal P_j=\{q:q\text{ is an odd prime and }v_2(q-1)=j+1\}.
$$
These are the primes congruent to $1+2^{j+1}$ modulo $2^{j+2}$, so each class is infinite by Dirichlet's theorem. Give each class the discrete topology and put $X=\prod_{j\ge0}\mathcal P_j$. For $\xi\in X$ set
$$
 A_\xi=\mathbb Z[1/2,1/\xi_0,1/\xi_1,\ldots],\qquad
 R_\xi=A_\xi[Z,W]/(Z^2+W^2+1).
$$
All the $R_\xi$ sit in $B=\mathbb Q[Z,W]/(Z^2+W^2+1)$. Consider
$$
 R_{\rm all}=\prod_{\xi\in X}R_\xi,\qquad
 R_{\rm loc}=\{f:X\to B:f\text{ is locally constant and }f(\xi)\in R_\xi
 \text{ for every }\xi\}.
$$
The operations are pointwise. No computability requirement occurs in either definition.

**Theorem.** These two rings have identical Hilbert tenth problems for finite polynomial systems with integer coefficients. Both problems are $\Pi^1_1$-complete under computable many-one reductions. In fact there is one fixed polynomial $F\in\mathbb Z[E,Y_1,\ldots,Y_m]$ for which the set of $e\in\mathbb N$ such that $F(e,Y)=0$ has a solution is $\Pi^1_1$-complete in either ring. No coordinate functions or other parameters are named.

This addresses the coanalytic alternative of [Question 10.5 in David Ganz, *Polynomial equations at the top of the analytical hierarchy*](https://hexagonmath.org/pdf/2612.00734v1#page=129). The [preprint](https://hexagonmath.org/2612.00734v1) describes its text as primarily AI-generated. The universal quantifier in the present construction comes from the product. We make no claim here about the separate hyperarithmetical alternative.

## 2. Integers from the conic

Let $A$ be any subring of $\mathbb Q$ containing $1/2$ and set $R=A[Z,W]/(Z^2+W^2+1)$. As in Pell-equation methods for Hilbert's tenth problem, we read exponents from first-order terms at a unit. The conic will force a nonconstant unit without naming any indeterminate.

Work in $S=R[i]=R[I]/(I^2+1)$ with conjugation fixing $R$ and negating $i$. Equations there are pairs of equations in $R$ because the representation $a+ib$ is unique. We have
$$
 S\simeq A[i][T,T^{-1}],\quad T=Z+iW,\quad \overline T=-T^{-1}.
$$
Indeed the inverse substitution is $Z=(T-T^{-1})/2$, $W=(T+T^{-1})/(2i)$. Thus $S$ is a domain.

Choose a variable $U\in S$ subject to $U\overline U=-1$. The choice $T$ works. Every such $U$ is a Laurent unit, hence $U=cT^m$ with $c\in A[i]^\times$ and $m\in\mathbb Z$, by adding highest and lowest degrees in products. Since $c\overline c>0$ under the usual complex embedding, $m$ is odd and thus nonzero. The ring $D=S/(U-1)$ is free over $A[i]$ with basis $1,T,\ldots,T^{|m|-1}$, since its relation is $T^{|m|}=c'$ for a unit $c'$. In particular $D$ contains $\mathbb Z$ faithfully.

**Lemma.** For this $U$, the possible residues of $H$ in $D$ subject to
$$
 VV'=1,\qquad V-1=(U-1)H,\qquad V,V',H\in S                         \tag{1}
$$
are exactly the integers. Moreover a nonzero integer $n$ is invertible in $D$ if and only if $1/n\in A$.

**Proof.** Write $V=bT^\ell$ and $\ell=mn+r$ with $0\le r<|m|$. In $D$ we have $1=V=bc^{-n}T^r$. The basis forces $r=0$ and $b=c^n$. Thus $V=U^n$. For every integer $n$, the Laurent polynomial $(X^n-1)/(X-1)$ takes value $n$ at $X=1$, by the geometric sum and $X^{-a}-1=-X^{-a}(X^a-1)$. Since $U-1$ is nonzero in the domain $S$, (1) determines $H$ as that Laurent polynomial evaluated at $U$. Conversely every integer gives such a triple.

The basis of $D$ together with its $i$-multiples is an $A$-basis containing $1$. If $nh=1$, the coefficient of $1$ gives $nh_0=1$ in $A$. The converse is immediate. $\square$

## 3. Testing finite lists of inverted primes

For every computably enumerable relation $L\subseteq\mathbb N\times\mathbb N_{>0}$ there is a fixed integer polynomial $P_L$ such that, uniformly for all the rings $R$ in §2 and all $e\in\mathbb N$,
$$
 \exists Y\in R^m\quad P_L(e,Y)=0
 \quad\Longleftrightarrow\quad
 \exists n>0\quad (e,n)\in L\ \text{ and }\ 1/n\in A.                 \tag{2}
$$
Indeed by the [Davis–Putnam–Robinson–Matiyasevich theorem](https://www.scholarpedia.org/article/Matiyasevich_theorem) choose an integer polynomial $Q$ defining $(e,n)\in L$ by $\exists z\in\mathbb Z^k\ Q(e,n,z)=0$. To exclude nonpositive $n$, impose $n=1+\sum_{j=1}^4u_j^2$ as well. Natural witnesses can be replaced by sums of four squares, and the resulting equations combined by sums of squares over $\mathbb Z$.

Use one common $U$ as in §2 and copies of (1) giving entries $H_0,\ldots,H_k$ for $n,z_1,\ldots,z_k$. Impose
$$
 Q(e,H_0,\ldots,H_k)=(U-1)J,\qquad H_0K-1=(U-1)M
$$
with additional variables $J,K,M\in S$. Reduction modulo $U-1$ and the lemma give exactly the right side of (2). Conversely the integers yield witnesses using $U=T$, and the two congruences give the required lifts.

Expand the equations into pairs over $R$. For $f,g\in R$, the equation $f^2+g^2=0$ implies $(f+ig)(f-ig)=0$ in the domain $S$, so $f=g=0$. Combine equations by iterating this binary rule. This detail is important since the sum of three squares $Z^2+W^2+1$ vanishes in $R$. The resulting single polynomial has only integer coefficients, independent of $A$.

## 4. The product and the complexity bound

Each element of $B$ has a unique expression $f(Z)+Wg(Z)$ with $f,g\in\mathbb Q[Z]$ by monic division. It belongs to $R_\xi$ exactly when every odd prime dividing a reduced coefficient denominator is among the selected primes $\xi_j$. Every such prime identifies a unique $j$ by its $2$-adic class. Thus for a fixed tuple of elements of $B$ the set of $\xi$ where it gives a valid solution of a given system is clopen and determined by finitely many coordinates. The equations themselves are checked in $B$ by rational arithmetic.

A solution in either ring gives a solution at every $\xi$. Conversely, if solutions exist in all factors, enumerate the countable tuples of $B$ of the required length and choose the first valid one at each $\xi$. Its locus of selection is clopen, since only finitely many earlier tuples are rejected. This gives a locally constant solution. It proves the asserted equivalence and the $\Pi^1_1$ upper bound, since the criterion is a universal quantifier over prime sequences followed by an arithmetical condition.

For hardness take a uniformly computable family of prefix-closed trees $T_e\subseteq\mathbb N^{<\mathbb N}$ whose well-foundedness set is $\Pi^1_1$-complete by [Kleene's tree theorem](https://plato.stanford.edu/archives/spr2026/entries/recursive-functions/). Let $q_{j,k}$ be the $k$-th prime in $\mathcal P_j$, numbered from zero. This enumeration is effective by trial division. Let $L$ consist of all pairs
$$
 \left(e,\prod_{j<r}q_{j,\sigma_j}\right)
 \qquad\text{for }\sigma\in\mathbb N^r\setminus T_e,\quad r\ge0.
$$
The empty product is one. This relation is computably enumerable. For $\xi$ write $\xi_j=q_{j,\alpha_j}$. By unique factorization and disjointness of the prime classes, the reciprocal of the displayed product lies in $A_\xi$ exactly when $\sigma$ is a prefix of $\alpha$. By (2), $P_L(e,Y)=0$ has a solution in $R_\xi$ exactly when $\alpha$ has a prefix outside $T_e$. Every infinite sequence $\alpha$ occurs. Consequently solvability in either ring is equivalent to the absence of an infinite path through $T_e$. Taking $F=P_L$ proves the theorem. $\square$
