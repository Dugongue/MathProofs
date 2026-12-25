# The isomorphism algorithm and its density

Results here are labelled A1.1, A1.2, and so on. References P… are to [The singular-cut projection](SingularCutProjection.md), and references M… are to [Joint mixing of the two anchors](JointAnchorMixing.md). The notation is that of the projection file.

## A1. Reconstruction from the anchors

Fix $T$, a kernel pair $(\ell,r)$ of profile $(\rho,\sigma)$ and factorisations. Fix also $T'$, a kernel pair $(\ell',r')$ of $T'$ with the same profile and factorisations. Let $k_1=k_2=n-\rho$ and $k_3=k_4=n-\sigma$.

For parameters $\lambda_L,\lambda_R\in k^\times$, $u\in\mathrm{GL}_\rho$ and $v\in\mathrm{GL}_\sigma$, put $\lambda=\lambda_L\lambda_R$. Consider the following four affine linear systems, in unknowns $g_i\in M_n(k)$, with $t$ ranging over $\{2,3\}$:
$$\text{(S1)}\quad Q_1'g_1=\lambda_LuQ_1,\qquad g_1\zeta_1^{(t)}=(\lambda_R\lambda^{t-1})^{-1}\zeta_1'^{(t)}u;$$
$$\text{(S2)}\quad Q_2'g_2=u^{-\mathsf T}Q_2,\qquad g_2\zeta_2^{(t)}=\lambda^{-t}\zeta_2'^{(t)}u^{-\mathsf T};$$
$$\text{(S3)}\quad Q_3'g_3=\lambda_RvQ_3,\qquad g_3\zeta_3^{(t)}=(\lambda_L\lambda^{t-1})^{-1}\zeta_3'^{(t)}v;$$
$$\text{(S4)}\quad Q_4'g_4=v^{-\mathsf T}Q_4,\qquad g_4\zeta_4^{(t)}=\lambda^{-t}\zeta_4'^{(t)}v^{-\mathsf T}.$$

**Lemma A1.1.**
1. Suppose $T'=g\cdot T$, and $(\ell',r')$ and the factorisations are related to $(\ell,r)$ as in Proposition P1.3, with parameters $\lambda_L,\lambda_R,u,v$. Then $g_i$ solves (S$i$) for each $i$. Also $u$ lies in
$$\mathcal S_1(\lambda):=\{h\in M_\rho:hE^{(t)}=\lambda^{-t}E'^{(t)}h,\ t=2,3\},$$
and $v$ lies in the analogous space $\mathcal S_3(\lambda)$ built from $\tilde E^{(t)}$ and $\tilde E'^{(t)}$.
2. The solution set of (S$i$) is empty or a coset of $\{h:\operatorname{im}h\subseteq A_i',\ W_i\subseteq\ker h\}$, where $W_i=\operatorname{im}\zeta_i^{(2)}+\operatorname{im}\zeta_i^{(3)}$.
   - If $(E^{(2)},E^{(3)})$ is rigid (Definition M5.3), the cosets for $i=1,2$ have at most $q^{k_1^2}$ elements.
   - If $(\tilde E^{(2)},\tilde E^{(3)})$ is rigid, the cosets for $i=3,4$ have at most $q^{k_3^2}$ elements.
3. If $(E^{(2)},E^{(3)})$ is rigid and $\mathcal S_1(\lambda)$ contains an invertible element $h_0$, then $\mathcal S_1(\lambda)=kh_0$. The same holds in modes $3,4$.

*Proof.* (1) This is Proposition P1.3 combined with Proposition P3.2, after solving those identities for $g_i$.

(2) The homogeneous system says that $Q_i'h=0$, that is, $\operatorname{im}h\subseteq\ker Q_i'=A_i'$, and that $h$ kills each $\operatorname{im}\zeta_i^{(t)}$. The solution space has dimension $(n-\dim W_i)\dim A_i'$.

By Lemma P3.1 we have $Q_1W_1=\operatorname{im}E^{(2)}+\operatorname{im}E^{(3)}$, and
$$Q_2W_2=\operatorname{im}E^{(2)\mathsf T}+\operatorname{im}E^{(3)\mathsf T}=\bigl(\ker E^{(2)}\cap\ker E^{(3)}\bigr)^\perp.$$
Under rigidity both equal $k^\rho$, so $\dim W_i\ge\rho$ and the dimension is at most $(n-\rho)^2$. Modes $3$ and $4$ are symmetric.

(3) If $h\in\mathcal S_1(\lambda)$, then $h_0^{-1}h$ commutes with $E^{(2)}$ and $E^{(3)}$, hence is a scalar. ∎

---

## A2. The class and the algorithm

Fix the cutoff $a=a(n,q)=\lceil\sqrt{2\log_qn}\,\rceil$, so that $q^{-a^2}\le n^{-2}$.

**Definition A2.1.** Let $\mathcal R=\mathcal R_{n,q}$ be the set of $T\in\mathcal V$ such that $1\le c(T)\le a$ and $T$ has a kernel pair $(\ell,r)$ with the following properties:
1. its profile satisfies $\rho,\sigma\ge n-a$;
2. both $(E^{(2)},E^{(3)})$ and $(\tilde E^{(2)},\tilde E^{(3)})$ are rigid.

Such a pair is called **good**.

Goodness depends only on the lines $k\ell$ and $kr$, and not on the factorisations. Indeed, a gauge change conjugates the anchors, and rescaling $\ell$ or $r$ multiplies $E^{(t)}$ by a nonzero scalar depending on $t$; rigidity is unaffected by either. By Propositions P1.3 and P3.2, the class $\mathcal R$ is invariant under $G$.

Membership is decidable in time polynomial in $n$ and $q$. There are at most $q^{2a}$ pairs of kernel lines, and each test consists of rank computations together with the solution of one linear system for the common centraliser.

**Algorithm.** The input is $T\in\mathcal R$ and an arbitrary $T'\in\mathcal V$.
1. If $c(T')\ne c(T)$, output *not isomorphic*.
2. Find a good pair $(\ell,r)$ of $T$. Fix factorisations, and compute $Z$, the anchors and the lifts $\zeta_i^{(t)}$ for $t=2,3$.
3. For each pair of kernel lines of $T'$ of the same profile, choose representatives $(\ell',r')$ and factorisations, and compute the same data. Then, for each $(\lambda_L,\lambda_R)\in(k^\times)^2$:
   1. Compute the linear spaces $\mathcal S_1(\lambda)$ and $\mathcal S_3(\lambda)$. Continue only if each is one-dimensional and spanned by an invertible matrix, say $h_0$ and $h_0'$ respectively.
   2. For each $c,c'\in k^\times$, put $u=ch_0$ and $v=c'h_0'$. Solve (S1)–(S4). Enumerate every tuple $(g_1,\dots,g_4)$ in the product of the solution sets. Output each tuple of invertible matrices with $g\cdot T=T'$.
4. If nothing has been output, output *not isomorphic*.

**Theorem A2.2 (correctness).** Let $T\in\mathcal R$ and let $T'$ be arbitrary.
- Every tuple output by the algorithm is a transporter from $T$ to $T'$.
- Every transporter $g$ with $g\cdot T=T'$ is output.

In particular, the algorithm decides isomorphism and computes the full transporter set.

*Proof.* The first claim holds because of the final test in step 3.2.

Let $g\cdot T=T'$. The image of the good pair is a kernel line pair of $T'$ with the same profile (Proposition P1.3), so it is visited in step 3. The chosen representatives and factorisations are related to $(\ell,r)$ by some parameters $\lambda_L,\lambda_R,u,v$ as in (1.2). By Lemma A1.1(1), $u\in\mathcal S_1(\lambda)$ is invertible. Rigidity and Lemma A1.1(3) then give $\mathcal S_1(\lambda)=kh_0$, so $u=ch_0$ for some $c$ that the algorithm visits; likewise for $v$. By Lemma A1.1(1), each $g_i$ solves (S$i$). So $g$ is among the enumerated tuples, and it passes the test. ∎

**Theorem A2.3 (complexity).** On inputs $T\in\mathcal R$, the algorithm uses at most
$$q^{4a^2+2a}(q-1)^4\cdot O(n^6)$$
field operations, in addition to a polynomial amount of preprocessing. This is polynomial in $n$ and $q$. For fixed $q$ it is $n^{14+o(1)}$.

*Proof.* There are at most $q^{2a}$ line pairs and $(q-1)^4$ choices of scalars. For each choice, Lemma A1.1(2) bounds the number of tuples by $q^{2k_1^2+2k_3^2}\le q^{4a^2}$. Solving each linear system and testing $g\cdot T=T'$ cost $O(n^6)$ operations.

Write $\Lambda=\log_qn$. Then $q^{a^2}\le q^{(\sqrt{2\Lambda}+1)^2}=n^2q^{2\sqrt{2\Lambda}+1}$. Moreover
$$q^{\sqrt{2\Lambda}}=\exp\sqrt{2\ln q\,\ln n}\le\exp\bigl(\tfrac12\ln q+\ln n\bigr),$$
by the inequality of arithmetic and geometric means. Hence $q^{4a^2+2a}\le\mathrm{poly}(n,q)$. For fixed $q$ the factor $q^{\sqrt{2\Lambda}}$ is $n^{o(1)}$. ∎

**Corollary A2.4.** For $T\in\mathcal R$, the stabiliser $\operatorname{Stab}_G(T)$ has at most $q^{4a^2+2a}(q-1)^4$ elements, and it is computed by the algorithm with $T'=T$.

*Proof.* Theorem A2.2 with $T'=T$. Every element of the stabiliser is among the enumerated tuples, and their number is the bound used in Theorem A2.3. ∎

---

## A3. Density

**Theorem A3.1.** There are absolute constants $n_0$ and $C$ such that for every prime power $q$ and every $n\ge n_0$,
$$\Pr_{T\ \mathrm{uniform}}[T\in\mathcal R_{n,q}]\ \ge\ 1-c_{n^2}(q)-C\,n^{-2}.$$
Here $c_{n^2}(q)=\Pr[F_T\text{ invertible}]$. Since $c_{n^2}(q)\le1-q^{-1}$, the density is at least $q^{-1}-Cn^{-2}$. As $n\to\infty$ it tends to at least $1-\varphi(q)$, where $\varphi(q)=\prod_{i\ge1}(1-q^{-i})$.

*Proof.* Let $N=n^2$. The complement of $\mathcal R$ is contained in the union of three events.
- $\{c(T)=0\}$, of probability $c_N(q)$.
- $\{c(T)\ge a+1\}$, of probability less than $7q^{-(a+1)^2}\le7n^{-2}$ by Lemma P2.5.
- $\{1\le c\le a\text{ and every kernel line pair is bad}\}$, where *bad* means that the profile condition or one of the rigidity conditions fails.

For the third event, use Lemma P2.4. First consider the line pairs whose profile violates $\rho,\sigma\ge n-a$. Here $L$ or $R$ has corank at least $a+1$. By Lemma P2.5 with $m=n$, there are at most $7q^{N-(a+1)^2}/(q-1)$ such lines $\ell$, and similarly for $r$. So these pairs contribute at most
$$2\cdot\frac{7q^{N-(a+1)^2}}{q-1}\cdot\frac{q^N}{q-1}\cdot q^{1-2N}=\frac{14\,q}{(q-1)^2}\,q^{-(a+1)^2}\le28\,n^{-2}.$$
Here each pair of lines satisfies $\Pr[T\in\mathcal K_{\ell,r}]=q^{1-2N}$ by Lemma P2.2.

For a line pair with $\rho,\sigma\ge n-a$, Theorem P2.3 shows that the conditional law of $Z$ given $T\in\mathcal K_{\ell,r}$ is uniform on $\mathfrak z(\rho,\sigma)$. For $n\ge n_0$ we have $n-a\ge\rho_0$ and $n-a\ge3n/4$, so Corollary M5.4 applies in both orientations. It gives
$$\Pr[\text{not rigid}\mid\mathcal K_{\ell,r}]\le2\bigl(q^{-(n-a)^2/9}+\gamma(q)\,q^{2-(n-a)}+2q^{1-(n-a)}\bigr).$$
Here $\gamma(q)\le\gamma(2)$, and $a=O(\sqrt{\log n})$, so this is at most $n^{-2}$ for $n\ge n_0$. The prefactor $q/(q-1)^2$ of Lemma P2.4 is at most $2$. ∎

**Remark A3.2.** The tensors with invertible balanced flattening (density $c_{n^2}(q)$) are not covered. Their natural anchors lie in the same space $\mathfrak z(n,n)$, but their law is not uniform; see [Anchors of the invertible cut](InvertibleCutAnchors.md).
