# A sharp joint bound for norm obstructions in prime-power degree

Let $K/k$ be any finite separable extension of global fields of degree $p^r$, with $p$ prime. Write $T$ for its norm-one torus, $C$ for the everywhere-local norms in $k^\times$ modulo global norms, and $A$ for $\prod_v T(k_v)$ modulo the closure of $T(k)$ in the product topology. Then
$$
\boxed{|A|\,|C|\le p^{\binom r2}.}
$$
No normality assumption on $K/k$ is needed. Over $\mathbb Q$ every split of this upper bound occurs. For $0\le s\le\binom r2$ one can obtain $|A|=p^s$ and $|C|=p^{\binom r2-s}$.

In particular the [determinant-one pencil maximum](PencilClasses.md) for $d=p^r\ge5$ extends to **all** irreducible determinant forms with trivial geometric projective root stabilizer. The argument there identifying the local orbit count with $|C|$ uses only the regular field representation, irreducibility and projective rigidity. At equality $A$ vanishes, so the norm-one centralizer has weak approximation.

The bounds on group orders are independent of the December manuscripts. The size estimate for realizing fields below uses [OpenAI, The extended Riemann hypothesis for Dedekind zeta functions, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf). This is an informal argument with no independent certification or priority claim.

## Reduction to a transitive prime-power group

Take the Galois closure with group $G$, acting on the $p^r$ embeddings $X$. Put $J_X=\mathbb Z^X/\mathbb Z$ modulo constant functions. Write $B(G,X)$ for the kernel of restriction of $H^2(G,J_X)$ to all cyclic subgroups. By [Oki, Propositions 2.19, 2.20 and 5.1](https://arxiv.org/pdf/2504.19453#page=17), including the Voskresenskiĭ exact sequence, $|B(G,X)|=|A||C|$. Here $C$ identifies with the Tate–Shafarevich group of $T$ by Hilbert 90. By [Oki, Propositions 3.12–3.13](https://arxiv.org/pdf/2508.10706#page=18), restriction injects this kernel into $B(P,X)$ for a transitive Sylow $p$-subgroup $P$. For more detailed classifications in special degrees see [Oki, Theorems 1.3 and 1.8](https://arxiv.org/pdf/2508.10706) and [Hoshi, Kanai and Yamasaki, Theorem 1.1](https://arxiv.org/pdf/2404.01362).

We prove the bound for any transitive $p$-group action, allowing a kernel. Fix $x_0$ with stabilizer $H$. For $r>0$ choose a maximal subgroup $N$ of $P$ containing $H$, normal of index $p$. Put $Y=Nx_0$. Restriction to $N$ followed by restriction of functions to $Y$ defines
$$
B(P,X)\longrightarrow B(N,Y).
$$
We bound its kernel by $[N:H]=p^{r-1}$. Induction from the one-point action then proves the result.

## Bounding one step

Write $D=\mathbb Q/\mathbb Z$. Rational cohomology vanishes in positive degrees for finite groups, so $H^2(P,J_X)=H^1(P,D^X/D)$ naturally. Use right cocycles with $b^g(x)=b(gx)$. For a cocycle $f$ consider the central extension consisting of pairs $(g,b)$ where $b\bmod D=f(g)$, with product
$$
(g,b)(h,a)=(gh,b^h+a).
$$
The kernel consists of constant functions. There is a distinguished section over $H$ given by requiring $b(x_0)=0$. Changing the cocycle by a coboundary adds $u^g-u$ to the lifts and preserves this section. Cyclic triviality implies that for each $g$ the lift function $b$ has the same value at every fixed point of $g$, since modulo constants it is a coboundary on $\langle g\rangle$.

Now suppose the class maps to zero on $(N,Y)$. There exists $u\in D^Y$ such that for every $n\in N$ the function $u^n-u$ represents the restricted cocycle on $Y$. The unique lifts equal to this function on $Y$ give a homomorphic section $a$ over $N$ extending the distinguished one on $H$.

Fix $\sigma\in P\setminus N$ and a lift $\tau$. Define the character $\chi:N\to D$ by
$$
\tau a(n)\tau^{-1}=\chi(n)\,a(\sigma n\sigma^{-1}),
$$
writing the central factor multiplicatively. It vanishes on $H_0=H\cap\sigma^{-1}H\sigma$. Indeed for $n\in H_0$ the lift function of $a(n)$ vanishes at $x_0$ and therefore also at $\sigma^{-1}x_0$, another fixed point. Conjugating gives a lift vanishing at $x_0$, as does the section on the right.

For $U\le N$ let $U^\perp$ be the characters of $N$ trivial on $U$. Changing the section by $\theta\in H^\perp$ changes $\chi$ by $\theta-\theta\circ\operatorname{Ad}_\sigma$. Thus we obtain a homomorphism of the kernel into
$$
H_0^\perp/(1-\sigma^*)H^\perp ,
\qquad \sigma^*\theta=\theta\circ\operatorname{Ad}_\sigma .
$$
The lift of $\sigma$ is immaterial by centrality. Additivity follows by adding the lift functions for two cocycles.

This map is injective. For a zero image adjust the section so that $\chi=0$. Adjust $\tau$ by a central element to satisfy $\tau^p=a(\sigma^p)$, possible since $D$ is divisible. These conjugation and power relations give a section of all of $P$ extending the distinguished section on $H$, by writing elements as $n\sigma^i$ with $0\le i<p$. If $b_g$ are its lift functions, $w(gx_0)=b_g(x_0)$ is well defined by the section on $H$, and $b_g=w^g-w$ by the product rule. Hence the original class is zero.

Finally restriction to $H$ gives $|H_0^\perp|/|H^\perp|\le[H:H_0]$. The $\sigma^*$-invariant characters in $H^\perp$ vanish on $L=\langle H,\sigma^{-1}H\sigma\rangle$, so there are at most $[N:L]$ of them. Since $L$ contains the product of the two subgroups, $[L:H]\ge[H:H_0]$. The order of the displayed quotient is thus at most $[H:H_0][N:L]\le[N:H]$, as required.

## Realizing every split of the bound

Let $G=\mathbb F_p^r$ with basis $e_1,\ldots,e_r$. Choose $s$ distinct unordered basis pairs. We construct a totally real $G$-extension of $\mathbb Q$ whose noncyclic decomposition groups are exactly the selected coordinate planes, with repetitions allowed. For this abelian group [Tate's theorem and the exterior-square calculation, Frei, Loughran and Newton, Theorem 6.1 and Lemma 6.4](https://arxiv.org/pdf/1508.02518#page=34) identify the dual of $C$ with alternating characters vanishing on all these planes. Thus $|C|=p^{\binom r2-s}$. The full cyclic restriction kernel has order $p^{\binom r2}$ because the action is regular, giving $H^2(G,J_G)\simeq H^3(G,\mathbb Z)$ and zero restrictions to cyclic subgroups. Hence $|A|=p^s$.

Use $r$ singleton blocks and $s$ two-prime blocks. Each auxiliary prime $q\equiv1\bmod 2p$ supplies the unique cyclic degree-$p$ field $F_q$ inside $\mathbb Q(\zeta_q)$. To start a new block choose $q$ split completely in
$$
U=\mathbb Q(\zeta_{2p},\,F_l,\,l^{1/p}: l\text{ in earlier blocks}).
$$
For a two-prime block choose its second prime $q'$ split completely in this same $U$ with nonidentity Frobenius in $F_q$. This is possible by Chebotarev since $q$ is unramified in $U$ and totally ramified in $F_q$. Across different blocks each conductor prime splits in every other block's fields, in one direction by the choice of Frobenius and in the other by the $p$th power residue condition.

The compositum of all $F_q$ has independent cyclic coordinates by coprime conductors. Map the singleton generators onto the $r$ basis vectors, and the two generators of each paired block to its selected pair. Take the field of the kernel. At the second prime in a paired block the full plane occurs by inertia in its own factor and nontrivial Frobenius in the first. All other decomposition groups are cyclic or lie in a selected plane. This proves the assertions.

For a quantitative version let $b=r+2s\le r^2$. The fields used for the prime choices have degree at most $p^{2b+2}$. If $L$ is the sum of logs of conductors already chosen, their log discriminants are at most
$$
p^{2b+2}\big((b+2)\log(2p)+2L\big).
$$
Indeed tensor the cyclotomic and cyclic integer rings with the orders defined by $X^p-l$. The log discriminants per rank add, with contributions at most $\log(2p)$, $\log l$ and $\log p+\log l$ respectively. The compositum is a rational field factor so passage to the maximal order gives the bound. Applying [Grenié and Molteni, theorem on p. 2](https://arxiv.org/pdf/1906.01994#page=2) to the required conjugacy class gives each new $\log q=O(b\log(2p)+\log(1+L))$. By induction over at most $b$ primes this is $O(b\log(2p))$, since $L$ is at most $b$ times the previous maximum. Thus the degree-$p^r$ realizing field has conductor with $O(r^4\log(2p))$ bits.
