# All-even sets: symmetric sets with one point moved, and transfer to finite fields

## Section 1. Definitions

Let $K$ be a field and $k \ge 1$. For a finite set $S \subset K^k$ and $u \in K^k$ put
$$m_S(u) = |\{\langle s, u\rangle : s \in S\}|, \qquad \langle s,u\rangle = \textstyle\sum_i s_iu_i .$$
$S$ is *all-even* if it is nonempty and $m_S(u)$ is even for every $u \ne 0$. Over $\mathbb{R}$, $m_S(u)$ is the number of level sets of the linear function $s \mapsto \langle s, u\rangle$ that meet $S$. Kalmanovich and Nivasch [KN1] study all-even sets in $\mathbb{R}^2$ and $\mathbb{R}^3$ and record the question, due to J. B. Seoane-Sepúlveda and communicated by F. Santos, whether a finite all-even set exists in $\mathbb{R}^3$; it is stated as open in [KN1] and [KN2]. All-even sets exist in $\mathbb{R}^2$ [KN1].

Translating $S$ does not change any $m_S(u)$, since all values $\langle s, u\rangle$ shift by the same constant.

**Proposition 1.1 (dimension).** If $S \subset \mathbb{R}^k$ is all-even and $\pi : \mathbb{R}^k \to \mathbb{R}^3$ is a surjective linear map, then $\pi(S)$ is all-even. Hence, if an all-even set exists in some $\mathbb{R}^k$ with $k \ge 3$, then one exists in $\mathbb{R}^3$.

*Proof.* $\langle \pi(s), u\rangle = \langle s, \pi^{\mathsf T}u\rangle$, so $m_{\pi(S)}(u) = m_S(\pi^{\mathsf T}u)$ (both sides count a set of values), and $\pi^{\mathsf T}u \ne 0$ for $u \ne 0$ because $\pi$ is onto. ∎

(This is the remark in [KN1, Section 1].)

Two easy observations show what an all-even set cannot look like.

**Proposition 1.2.** Let $k \ge 2$. (a) No centrally symmetric finite nonempty set in $\mathbb{R}^k$ is all-even. (b) No set of the form $S = A \times \{0, 1\}$ with $A \subset \mathbb{R}^{k-1}$ finite and nonempty is all-even.

*Proof.* (a) Translate so that $S = -S$. The nonzero values of $\langle s, u\rangle$ come in pairs $\pm c$, so $m_S(u)$ is odd exactly when $0$ is a value. If $0 \in S$, every $m_S(u)$ is odd. Otherwise pick $s \in S$ and $u \ne 0$ orthogonal to $s$ (possible as $k \ge 2$); then $0$ is a value and $m_S(u)$ is odd.
(b) If $|A| = 1$, then $u = (v, 0)$ with $v \ne 0$ gives $m_S(u) = 1$. Otherwise choose $v \ne 0$ such that $X = \{\langle a, v\rangle : a \in A\}$ has at least two elements, and let $t = \max X - \min X > 0$, $u = (v, t)$. The values are $X \cup (X + t)$, so $m_S(u) = 2|X| - |X \cap (X + t)|$. An element $y \in X \cap (X+t)$ satisfies $y - t \ge \min X$, so $y = \max X$; hence $|X \cap (X+t)| = 1$ and $m_S(u)$ is odd. ∎

(For $k = 1$ every finite set of even size is all-even, which is why $k \ge 2$ is assumed.)

## Section 2. A symmetric set with one point moved is never all-even

**Theorem 2.1.** Let $k \ge 3$. Let $T \subset \mathbb{R}^k$ be finite with $T = -T$ and $0 \notin T$, let $q \in T$ and $p \in \mathbb{R}^k \setminus T$, and put $S = (T \setminus \{q\}) \cup \{p\}$. Then $S$ is not all-even.

*Proof.* For $u \in \mathbb{R}^k$ let $[u \in Y]$ be $1$ or $0$ according as $u \in Y$ or not. Put
$$\mathcal{C} = \bigcup_{t \in T} t^{\perp}, \qquad \mathcal{D} = \bigcup_{r \in T \setminus\{q\}} (q - r)^{\perp}, \qquad \mathcal{E} = \bigcup_{r \in T\setminus\{q\}} (p - r)^{\perp}.$$

*Parity formula.* As in Proposition 1.2(a), $m_T(u) \equiv [u \in \mathcal{C}] \pmod 2$. Removing $q$ lowers the number of values by $1$ exactly when $\langle q, u\rangle$ is not attained on $T \setminus \{q\}$, i.e. when $u \notin \mathcal{D}$. Adding $p$ raises it by $1$ exactly when $\langle p, u \rangle$ is not attained on $T \setminus \{q\}$, i.e. when $u \notin \mathcal{E}$. Hence
$$m_S(u) \equiv [u\in\mathcal{C}] + [u\in\mathcal{D}] + [u\in\mathcal{E}] \pmod 2 .$$

*Directions.* Let $C', D', E'$ be the sets of lines (through $0$) spanned by the vectors $t$ ($t \in T$), $q - r$ and $p - r$ ($r \in T \setminus \{q\}$) respectively; these vectors are nonzero since $0 \notin T$ and $p \notin T$. All three sets are nonempty: $\mathbb{R}q \in C'$; $-q \in T \setminus \{q\}$ (as $q \ne 0$) gives $\mathbb{R}(2q) = \mathbb{R}q \in D'$; and $T \setminus \{q\} \ne \emptyset$ gives an element of $E'$. Let $\Lambda = C' \cup D' \cup E'$, a finite set of lines.

For $\ell \in \Lambda$, the orthogonal complement $\ell^\perp$ is different from $m^\perp$ for every other $m \in \Lambda$, so a generic $u \in \ell^\perp$ lies in no other $m^\perp$. For such $u$ the parity formula says that $m_S(u)$ has the parity of the number of the sets $C', D', E'$ containing $\ell$. If $S$ is all-even, every $\ell \in \Lambda$ therefore lies in exactly two of $C', D', E'$; let $\lambda(\ell)$ denote the one not containing $\ell$.

Suppose $\lambda(\ell) \ne \lambda(m)$ for some $\ell, m \in \Lambda$. Since $k \ge 3$, there is $u \ne 0$ orthogonal to both $\ell$ and $m$. The two sets containing $\ell$ and the two containing $m$ together are all three sets, so each of $\mathcal{C}, \mathcal{D}, \mathcal{E}$ contains $u$, and $m_S(u) \equiv 3$ is odd. Hence $\lambda$ is constant on $\Lambda$, so one of $C', D', E'$ contains no element of $\Lambda$, i.e. is empty. This contradicts the nonemptiness shown above. ∎

## Section 3. Transfer to finite fields

Let $K$ be a field and $S = (s_1, \dots, s_n)$ a sequence of distinct points of $K^3$. Let $E = \{\{i,j\} : 1 \le i < j \le n\}$ and $v_{ij} = s_i - s_j \ne 0$. The *difference matroid* $M_K(S)$ is the linear matroid on $E$ represented by the vectors $v_{ij}$. For a set $F \subseteq E$ let $\Gamma(F)$ be the graph on $\{1, \dots, n\}$ with edge set $F$, and for $x \in K^3 \setminus \{0\}$ let $F_S(x) = \{\{i,j\} : \langle v_{ij}, x\rangle = 0\}$.

**Lemma 3.1.** (i) For every $x \ne 0$, $F_S(x)$ is a flat of $M_K(S)$ of rank at most $2$, and $m_S(x)$ equals the number of connected components of $\Gamma(F_S(x))$.
(ii) If $K$ is infinite, every flat $F$ of $M_K(S)$ of rank at most $2$ equals $F_S(x)$ for some $x \ne 0$.
Consequently, for infinite $K$: $S$ is all-even if and only if $\Gamma(F)$ has an even number of components for every flat $F$ of rank at most $2$; and for any field $K$, if $\Gamma(F)$ has an even number of components for every flat $F$ of $M_K(S)$ of rank at most $2$, then $S$ is all-even.

*Proof.* (i) $F_S(x)$ is the set of elements whose vectors lie in the 2-dimensional subspace $x^{\perp}$, hence a flat of rank at most $2$. The relation $\langle s_i, x\rangle = \langle s_j, x\rangle$ is an equivalence relation with edge set exactly $F_S(x)$, so its classes, whose number is $m_S(x)$, are the components of $\Gamma(F_S(x))$.
(ii) Let $W$ be the span of $\{v_e : e \in F\}$, so $\dim W \le 2$ and $v_e \notin W$ for $e \notin F$ because $F$ is a flat. The form $\langle\cdot,\cdot\rangle$ is nondegenerate, so $W^{\perp} \ne 0$ and $(W^\perp)^\perp = W$. For $e \notin F$ the subspace $\{x \in W^{\perp} : \langle v_e, x\rangle = 0\}$ is proper in $W^\perp$, since otherwise $v_e \in (W^{\perp})^{\perp} = W$. A vector space over an infinite field is not a finite union of proper subspaces, so some $x \in W^{\perp}$ lies in none of them; then $x \ne 0$ and $F_S(x) = F$. The consequences follow from (i) and (ii). ∎

**Theorem 3.2.** If an all-even set with $n$ points exists in $\mathbb{R}^3$, then for infinitely many primes $p$ there is an all-even set with $n$ points in $\mathbb{F}_p^3$.

*Proof.* Let $S \subset \mathbb{R}^3$ be all-even with $n$ points and $M = M_{\mathbb{R}}(S)$. The rank of a set of vectors in $K^3$ is the largest $r$ for which some $r \times r$ minor of the matrix of these vectors is nonzero. So "the difference matroid of $(y_1, \dots, y_n)$ equals $M$" is expressed by a finite system of polynomial equations (minors that must vanish) and inequations (minors that must not vanish) with integer coefficients in the $3n$ coordinates. Replacing each inequation $f \ne 0$ by an equation $f z_f = 1$ in a new variable, we get a system of polynomial equations over $\mathbb{Q}$ with a solution in $\mathbb{C}$. By Hilbert's Nullstellensatz over $\overline{\mathbb{Q}}$, a system over $\overline{\mathbb{Q}}$ without solutions in $\overline{\mathbb{Q}}$ generates the unit ideal and so has no solution in $\mathbb{C}$; hence there is a solution with coordinates in a number field $L$. Multiplying all points by a suitable nonzero integer (which does not change the matroid) we get $S' \subset \mathcal{O}_L^3$ with $M_L(S') = M$.

Let $\Delta$ be the finite set of nonzero minors of size $1$, $2$ and $3$ of the vectors $v_{ij}(S')$; each lies in only finitely many prime ideals of $\mathcal{O}_L$. The prime ideals of $\mathcal{O}_L$ of residue degree $1$ are infinite in number and lie over infinitely many distinct rational primes (they have Dirichlet density $1$, a standard consequence of the Chebotarev density theorem; see e.g. [Ne, Chapter VII, Section 13]). Choose such a prime $\mathfrak{p}$ with $\mathcal{O}_L/\mathfrak{p} \cong \mathbb{F}_p$ containing no element of $\Delta$, and let $\bar S$ be the reduction of $S'$ modulo $\mathfrak{p}$. Minors commute with reduction: vanishing minors stay zero and the minors in $\Delta$ stay nonzero. Hence the points of $\bar S$ are distinct (each $v_{ij}$ has a nonzero coordinate in $\Delta$), and $M_{\mathbb{F}_p}(\bar S) = M$.

By Lemma 3.1 over $\mathbb{R}$, every flat of $M$ of rank at most $2$ has an even number of components. By the last statement of Lemma 3.1 over $\mathbb{F}_p$, $\bar S$ is all-even. Different choices of $\mathfrak{p}$ give infinitely many primes $p$. ∎

The same proof works in every dimension $k$ in place of $3$, and starting from an all-even set in $\mathbb{C}^3$ (for the bilinear form $\sum s_iu_i$) in place of $\mathbb{R}^3$, since only Lemma 3.1 for an infinite field was used.

**Remark 3.3.** By Theorem 3.2, if for every $n$ only finitely many primes $p$ admit an all-even $n$-point set in $\mathbb{F}_p^3$ (for instance, if no all-even set exists in $\mathbb{F}_p^3$ for all sufficiently large $p$), then no finite all-even set exists in $\mathbb{R}^3$. Characteristic $2$ behaves differently: in $\mathbb{F}_2^3$ the set $\{0, e_1, e_2, e_3\}$ is all-even, because for $x \ne 0$ the values $\{0, x_1, x_2, x_3\}$ are exactly $\{0, 1\}$.

## References

* [KN1] D. Kalmanovich, G. Nivasch, *All-even sets in $\mathbb{R}^2$ and $\mathbb{R}^3$*, arXiv:2610.38864.
* [KN2] D. Kalmanovich, G. Nivasch, *Line-all-even sets in all dimensions*, arXiv:2612.11566.
* [Ne] J. Neukirch, *Algebraic Number Theory*, Grundlehren der mathematischen Wissenschaften 322, Springer, 1999.
