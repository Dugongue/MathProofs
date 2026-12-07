# Chapter 7: Game Theory, Mechanism Design, Social Choice, and Nash Equilibria on Manin $R$-Chain Networks

This chapter develops three crossover theorems connecting the arithmetic geometry of Manin $R$-equivalence (`EightManinClassTheorems/EightManinClassTheorems.md`, §1, §8, Appendix; `UniversalManinREquivalence/UniversalRChains.md`, §1–§5) with non-cooperative and cooperative game theory, mechanism design, and social choice theory:

1. **Theorem 7.1** establishes an exact game-theoretic dichotomy between the two mod-$p$ Manin $R$-chain network layers $\mathcal G_p^{\mathrm{arith}}$ and $\mathcal G_p^{\mathrm{grp}}$ along the infinite family of good primes $p$ with prime order $N_p = \ell$: in the binary coordination potential game, balanced pure Nash equilibria incur vanishing fractional welfare loss $O(\ell^{-1})$ on $\mathcal G_p^{\mathrm{arith}}$ versus a uniform constant-fraction loss $\ge 2\varepsilon_0 \alpha(1-\alpha)$ on $\mathcal G_p^{\mathrm{grp}}$; in the all-pairs nonatomic Wardrop congestion routing game with normalized linear latencies, the unique equilibrium cost is $\Theta(\ell^2)$ on $\mathcal G_p^{\mathrm{arith}}$ versus $\Theta((\log \ell)^2)$ on $\mathcal G_p^{\mathrm{grp}}$.
2. **Theorem 7.2** constructs a unified family of Manin $R$-chain games and mechanisms parametrized by the fixed smooth proper incidence family $L \subset Y^N \times E^2$ of `EightManinClassTheorems/EightManinClassTheorems.md` §1, achieving exact arithmetical completeness across four distinct levels—$\Sigma^0_1$ (pure Nash equilibrium existence), $\Pi^0_1$ (Core nonemptiness and dominant-strategy incentive-compatible implementability), $\Pi^0_2$ (all-stages PNE existence and discounted Pareto-frontier attainment), and $\Sigma^0_3$ (eventual PNE stabilization)—with field-extension invariance over every $K/\mathbb Q$.
3. **Theorem 7.3** contrasts the classical Arrow–Kirman–Sondermann ultrafilter characterization of unanimous IIA social welfare functions on the infinite Manin $R$-quotient $Q_R = Y(\mathbb Q)/R$ with an unconditional **Computable Social-Choice Collapse Theorem**: $Q_R$ contains an explicitly indexed infinite agenda $A_\infty = \{a_m\}_{m \in \mathbb N}$ on which every computable $R$-respecting discrete $k$-voter social choice function is constant, and every computable $R$-respecting reflexive preference relation collapses $A_\infty$ into a single indifference class.

---

## Theorem 7.1 (Potential-Game Welfare Loss and Wardrop Equilibrium Cost Dichotomy on Mod-$p$ Manin $R$-Chain Layers)

### Statement

Let $Y/\mathbb Q$, $E : y^2 = x^3 - 2$, $P = (3,5) \in E(\mathbb Q)$, $B = B_0 \times E^2$ ($B_0 = E^8$), the anchor $a = (b, O, O) \in Y(\mathbb Q)$, the arithmetic automorphism $T(x,y) = (x+P, y+2x+P)$ on $E^2$, and the finite generating set $S_H$ of the Mihailova subgroup $H = \{(u,v) \in F_r \times F_r : q(u) = q(v)\} \le \mathrm{SL}_2(\mathbb Z)^2$ acting on $B_0$ be as in `EightManinClassTheorems/EightManinClassTheorems.md` (§8 and Appendix). For a good prime $p$ of the spread-out model of $(Y, Z, E, a)$, let $N_p = \operatorname{ord}(P_p)$ in $E(\mathbb F_p)$, and define the two undirected mod-$p$ Manin $R$-chain automorphism layers reachable from $a_p = (b_p, O_p, O_p)$ by degree-$\le 2$ rational curves in $Z(\mathbb F_p)$:
- the **arithmetic layer** $\mathcal G_p^{\mathrm{arith}}$, whose vertices are the $T$-orbit of $(O_p, O_p)$ in $E^2(\mathbb F_p)$ with edges induced by $T^{\pm 1}$;
- the **group layer** $\mathcal G_p^{\mathrm{grp}}$, whose vertices are the $H$-orbit of $b_p$ in $B_0(\mathbb F_p)$ with edges induced by $S_H^{\pm 1} := S_H \cup S_H^{-1}$.

There exist a finite threshold $\ell_0 \ge 5$, a uniform constant $\varepsilon_0 > 0$, a fixed degree $d_H = |S_H^{\pm 1}| \ge 2$, and constants $0 < c_1 \le c_2$ (all independent of $p$ and $\ell$) such that for every prime $\ell \ge \ell_0$, there exists a good prime $p$ with $N_p = \ell$, and at every such prime $p$ the following hold:

1. **(Graph structure and expansion)** $\mathcal G_p^{\mathrm{arith}} \cong C_\ell$ is the $2$-regular cycle on $\ell$ vertices, whereas $\mathcal G_p^{\mathrm{grp}} \cong \operatorname{Cay}(\mathrm{SL}_2(\mathbb F_\ell)^2, \pi_\ell(S_H^{\pm 1}))$ is a $d_H$-regular Cayley graph on $n_\ell = \ell^2(\ell^2-1)^2$ vertices with normalized Laplacian spectral gap $\gamma(\mathcal G_p^{\mathrm{grp}}) \ge \varepsilon_0$ and diameter $\operatorname{diam}(\mathcal G_p^{\mathrm{grp}}) = O(\log \ell)$.

2. **(Network coordination potential game: polarized PNE welfare-loss dichotomy)** On any finite $d$-regular graph $G = (V, E)$, define the binary coordination game $\Gamma_{\mathrm{coord}}(G)$ with player set $V$, strategy sets $\{-1, +1\}$, and payoffs $u_v(s) = \sum_{w \sim v} \mathbf{1}[s_v = s_w]$. Then $\Gamma_{\mathrm{coord}}(G)$ is an exact Monderer–Shapley potential game with potential $\Phi(s) = \sum_{\{u,v\} \in E} \mathbf{1}[s_u = s_v]$ and optimal social welfare $\mathrm{SW}^* = d|V|$. Writing $\alpha(s) = \min(|S|, |V\setminus S|)/|V|$ for the minority fraction of $S = \{v : s_v = +1\}$:
   - on $\mathcal G_p^{\mathrm{arith}}$, for every integer $k$ with $2 \le k \le \ell - 2$, every contiguous arc of size $k$ defines a pure Nash equilibrium $s$ with $\alpha(s) = \min(k, \ell-k)/\ell$ (in particular, arbitrarily close to $1/2$) and fractional social-welfare loss
     $$\frac{\mathrm{SW}^* - \mathrm{SW}(s)}{\mathrm{SW}^*} = \frac{2}{\ell} \xrightarrow{\ell \to \infty} 0;$$
   - on $\mathcal G_p^{\mathrm{grp}}$, every strategy profile $s$ (in particular every pure Nash equilibrium) satisfies
     $$\frac{\mathrm{SW}^* - \mathrm{SW}(s)}{\mathrm{SW}^*} \ge 2\varepsilon_0\,\alpha(s)\bigl(1 - \alpha(s)\bigr),$$
     so every $\delta$-polarized pure Nash equilibrium ($\alpha(s) \ge \delta > 0$) incurs a uniform constant-fraction welfare loss $\ge 2\varepsilon_0 \delta(1-\delta) > 0$.

3. **(All-pairs Wardrop congestion routing game: quadratic vs. polylogarithmic equilibrium cost)** On any finite connected $d$-regular graph $G = (V, E)$, define the nonatomic all-pairs routing game $\Gamma_{\mathrm{rout}}(G)$ in which each ordered pair $(u, v) \in V \times V$ routes demand $1/|V|^2$ along paths from $u$ to $v$, and each undirected edge $e \in E$ has scale-normalized linear latency $\ell_e(x) = |E| \cdot x$. Then $\Gamma_{\mathrm{rout}}(G)$ admits the strictly convex Beckmann potential $\Psi(f) = \frac{|E|}{2}\sum_{e \in E} f_e^2 = \frac{1}{2} C(f)$, has Price of Anarchy $\mathrm{PoA} = \mathrm{PoS} = 1$, and has a unique Wardrop equilibrium cost $C(G) = \min_f |E|\sum_{e \in E} f_e^2$ satisfying
   $$C(\mathcal G_p^{\mathrm{arith}}) = \frac{(\ell^2 - 1)^2}{16\ell^2} = \Theta(\ell^2) \qquad \text{versus} \qquad c_1 (\log \ell)^2 \le C(\mathcal G_p^{\mathrm{grp}}) \le c_2 (\log \ell)^2.$$

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` (§8 and Appendix: good reduction of the bounded-degree Manin $R$-chain graph, Silverman's primitive divisor theorem for $N_p$, and the coupled $(H, T)$-action on $B_0 \times E^2$).
- J. H. Silverman, *Wieferich's criterion and the $abc$-conjecture*, J. Number Theory **30** (1988), Proposition 10 (primitive prime divisors in elliptic divisibility sequences).
- C. R. Matthews, L. N. Vaserstein, and B. Weisfeiler, *Congruence properties of Zariski-dense subgroups I*, Proc. London Math. Soc. **48** (1984), 514–532 (Strong Approximation).
- A. Salehi Golsefidy and P. P. Varjú, *Expansion in perfect groups*, Geom. Funct. Anal. **22** (2012), 1832–1891, Theorem 1.
- D. Monderer and L. S. Shapley, *Potential games*, Games Econom. Behav. **14** (1996), 124–143.
- M. Beckmann, C. B. McGuire, and C. B. Winsten, *Studies in the Economics of Transportation*, Yale Univ. Press (1956); T. Roughgarden and É. Tardos, *How bad is selfish routing?*, J. ACM **49** (2002), 236–259.

### Proof

**Step 1: Zariski density, strong approximation, expansion, and good primes with $N_p = \ell$.**
In the construction of `EightManinClassTheorems/EightManinClassTheorems.md` Appendix, $F_r \le \mathrm{SL}_2(\mathbb Z)$ is a free group of rank $r \ge 2$ generated by conjugates of $U = \begin{pmatrix} 1 & 2 \\ 0 & 1 \end{pmatrix}$ by $V_1 = \begin{pmatrix} 1 & 0 \\ 2 & 1 \end{pmatrix}$. Every proper algebraic subgroup of $\mathrm{SL}_2$ over $\overline{\mathbb Q}$ is either finite or has a connected solvable identity component of dimension $1$ or $2$, hence is virtually solvable. Since $F_r$ ($r \ge 2$) is not virtually solvable, its Zariski closure satisfies $\overline{F_r}^Z = \mathrm{SL}_2$.

The quotient $q : F_r \to G$ onto Higman's universal finitely presented group has nontrivial kernel $\ker q \trianglelefteq F_r$ (for example, $G$ has undecidable word problem while $F_r$ has decidable word problem). Its Zariski closure $N = \overline{\ker q}^Z$ is a normal algebraic subgroup of $\overline{F_r}^Z = \mathrm{SL}_2$. Because the only proper normal algebraic subgroups of $\mathrm{SL}_2$ are $\{I\}$ and $\{\pm I\}$, and $F_r$ is torsion-free so $\ker q \not\subseteq \{\pm I\}$, we obtain $N = \mathrm{SL}_2$. Since $H$ contains both $\ker q \times \{1\}$ and the diagonal $\Delta(F_r) = \{(u,u) : u \in F_r\}$, its Zariski closure contains $\mathrm{SL}_2 \times \{1\}$ and $\Delta(\mathrm{SL}_2)$, hence
$$\overline{H}^Z = \mathrm{SL}_2 \times \mathrm{SL}_2.$$

The algebraic group $\mathrm{SL}_2 \times \mathrm{SL}_2$ is connected, simply connected, and semisimple (in particular, perfect). By Strong Approximation (Matthews–Vaserstein–Weisfeiler 1984) and the uniform expansion theorem for perfect algebraic groups (Salehi Golsefidy–Varjú 2012, Theorem 1), there exist a positive integer $Q_0$ and a constant $\varepsilon_0 > 0$ such that for every prime $\ell \nmid Q_0$:
1. the reduction map $\pi_\ell : H \to \mathrm{SL}_2(\mathbb F_\ell)^2$ is surjective;
2. enlarging $Q_0$ by the finitely many primes dividing nonzero entries of $g - h$ for distinct $g, h \in S_H^{\pm 1} \cup \{I\}$, the elements of $\pi_\ell(S_H^{\pm 1})$ are pairwise distinct and non-identity, so $d_H := |\pi_\ell(S_H^{\pm 1})| = |S_H^{\pm 1}|$ is independent of $\ell$;
3. the $d_H$-regular Cayley graph $\operatorname{Cay}(\mathrm{SL}_2(\mathbb F_\ell)^2, \pi_\ell(S_H^{\pm 1}))$ has normalized Laplacian spectral gap $\gamma \ge \varepsilon_0 > 0$.

By `EightManinClassTheorems/EightManinClassTheorems.md` §8, outside a finite set $S_{\mathrm{bad}}$ of bad primes the model of $(Y, Z, E, a)$ has good reduction and every degree-$\le 2$ rational chain starting at $a_p$ remains in $Z(\mathbb F_p)$ and follows the graph edges. By Silverman's primitive divisor theorem (Silverman 1988, Proposition 10), for every sufficiently large prime $\ell \ge \ell_0$ (choosing $\ell_0 > \max(Q_0, 5)$ so that all primitive divisors lie outside $S_{\mathrm{bad}}$), the denominator of $x(\ell P)$ on an integral minimal Weierstrass model of $E$ admits a primitive prime divisor $p \notin S_{\mathrm{bad}}$. At this good prime $p$, $P_p \in E(\mathbb F_p)$ has exact order $N_p = \ell$.

We now identify the two layers at $p$:
- On $E^2(\mathbb F_p)$, $T^n(O_p, O_p) = (nP_p, n^2 P_p)$. Since $\operatorname{ord}(P_p) = \ell \ge 5$, the points $(nP_p, n^2 P_p)$ for $0 \le n < \ell$ are pairwise distinct and $T^\ell(O_p, O_p) = (O_p, O_p)$, so $\mathcal G_p^{\mathrm{arith}} \cong C_\ell$.
- On $B_0(\mathbb F_p) = E(\mathbb F_p)^8$, the anchor component is $b_p = ((P_p, O_p), (O_p, P_p))$. For $(A, B) \in \mathrm{SL}_2(\mathbb Z)^2$, we have $(A, B)\cdot b_p = b_p$ if and only if $A\binom{P_p}{O_p} = \binom{P_p}{O_p}$, $A\binom{O_p}{P_p} = \binom{O_p}{P_p}$, and similarly for $B$. Because $\operatorname{ord}(P_p) = \ell$, this holds if and only if $A \equiv B \equiv I \pmod{\ell}$. Therefore the $H$-orbit of $b_p$ is faithfully identified with $\pi_\ell(H) = \mathrm{SL}_2(\mathbb F_\ell)^2$, giving $\mathcal G_p^{\mathrm{grp}} \cong \operatorname{Cay}(\mathrm{SL}_2(\mathbb F_\ell)^2, \pi_\ell(S_H^{\pm 1}))$, on $n_\ell = |\mathrm{SL}_2(\mathbb F_\ell)|^2 = \ell^2(\ell^2 - 1)^2$ vertices.

To bound the diameter of $\mathcal G_p^{\mathrm{grp}}$ purely from $\gamma(\mathcal G_p^{\mathrm{grp}}) \ge \varepsilon_0$ (without assuming non-bipartiteness), let $L_{\mathrm{norm}} = I - \frac{1}{d_H} A$ be the normalized Laplacian. For any nonempty $S \subsetneq V$ of density $\alpha = |S|/n_\ell$, the vector $f = \mathbf{1}_S - \alpha \mathbf{1}$ is orthogonal to $\mathbf{1}$ and satisfies $\|f\|_2^2 = n_\ell \alpha(1-\alpha) = |S|(1-\alpha)$ and $f^\top L_{\mathrm{norm}} f = \mathbf{1}_S^\top L_{\mathrm{norm}} \mathbf{1}_S = \frac{e(S, V\setminus S)}{d_H}$. Hence
$$e(S, V\setminus S) = d_H\, f^\top L_{\mathrm{norm}} f \ge d_H\,\varepsilon_0\, n_\ell \alpha(1-\alpha) = d_H\,\varepsilon_0\, |S|(1-\alpha). \tag{1}$$
Whenever $|S| \le n_\ell/2$, (1) gives $e(S, V\setminus S) \ge \frac{d_H \varepsilon_0}{2} |S|$. Since every vertex in the outer boundary $\partial_{\mathrm{out}} S = \{w \notin S : \exists v \in S,\, w \sim v\}$ has at most $d_H$ neighbors in $S$, we get $|\partial_{\mathrm{out}} S| \ge \frac{\varepsilon_0}{2} |S|$, so the metric balls satisfy $|B(v, r+1)| \ge (1 + \varepsilon_0/2)|B(v, r)|$ while $|B(v, r)| \le n_\ell/2$. Thus for $r_0 = \lceil \frac{\log(n_\ell/2)}{\log(1 + \varepsilon_0/2)} \rceil$, every ball $B(v, r_0)$ has size $> n_\ell/2$, so any two balls $B(u, r_0)$ and $B(v, r_0)$ intersect. Consequently,
$$\operatorname{diam}(\mathcal G_p^{\mathrm{grp}}) \le 2r_0 \le \frac{2\log(n_\ell/2)}{\log(1 + \varepsilon_0/2)} + 2 = O(\log \ell). \tag{2}$$
This proves (1).

**Step 2: Exact potential and polarized PNE welfare loss in $\Gamma_{\mathrm{coord}}$.**
Let $G = (V, E)$ be any $d$-regular graph. If player $v \in V$ unilaterally changes strategy from $s_v$ to $s'_v$ while $s_{-v}$ is fixed, the only edges of $E$ whose indicator $\mathbf{1}[s_u = s_w]$ can change are those incident to $v$. Hence
$$\Phi(s'_v, s_{-v}) - \Phi(s_v, s_{-v}) = \sum_{w \sim v} \bigl(\mathbf{1}[s'_v = s_w] - \mathbf{1}[s_v = s_w]\bigr) = u_v(s'_v, s_{-v}) - u_v(s_v, s_{-v}),$$
so $\Phi$ is an exact Monderer–Shapley potential for $\Gamma_{\mathrm{coord}}(G)$. For any profile $s$ with $S = \{v : s_v = +1\}$, every edge in $E$ contributes $2$ to $\mathrm{SW}(s) = \sum_{v \in V} u_v(s)$ if its endpoints agree and $0$ if it crosses the cut $(S, V\setminus S)$; hence
$$\mathrm{SW}(s) = 2\Phi(s) = 2\bigl(|E| - e(S, V\setminus S)\bigr) = d|V| - 2\,e(S, V\setminus S).$$
The unanimous profiles ($S = \emptyset$ or $V$) achieve the global maximum $\mathrm{SW}^* = d|V|$, and the fractional social-welfare loss of $s$ is $\frac{\mathrm{SW}^* - \mathrm{SW}(s)}{\mathrm{SW}^*} = \frac{2\,e(S, V\setminus S)}{d|V|}$.

- On $\mathcal G_p^{\mathrm{arith}} \cong C_\ell$ ($\ell \ge 5$): let $S$ be any contiguous arc of $k$ vertices with $2 \le k \le \ell - 2$. Then both $S$ and $V\setminus S$ are contiguous arcs of length at least $2$, so every vertex has at least $1 = d/2$ neighbor in its own set and at most $1$ neighbor in the opposite set. Unilaterally flipping cannot strictly increase any player's payoff, so $s$ is a pure Nash equilibrium. Its cut size is $e(S, V\setminus S) = 2$, yielding fractional welfare loss $\frac{2 \cdot 2}{2\ell} = \frac{2}{\ell}$.
- On $\mathcal G_p^{\mathrm{grp}}$: applying (1) to $S = \{v : s_v = +1\}$ gives
$$\frac{\mathrm{SW}^* - \mathrm{SW}(s)}{\mathrm{SW}^*} = \frac{2\,e(S, V\setminus S)}{d_H n_\ell} \ge 2\varepsilon_0\,\alpha(s)\bigl(1 - \alpha(s)\bigr).$$
This proves (2).

**Step 3: Exact Wardrop equilibrium cost in $\Gamma_{\mathrm{rout}}$.**
For any connected $d$-regular graph $G = (V, E)$, the Beckmann potential of a feasible all-pairs flow $f$ is
$$\Psi(f) = \sum_{e \in E} \int_0^{f_e} \ell_e(t)\, dt = \frac{|E|}{2} \sum_{e \in E} f_e^2 = \frac{1}{2} C(f).$$
Because $\Psi$ is strictly convex as a function of the edge-load vector $(f_e)_{e \in E}$ and the feasible flow polytope is compact and convex, the first-order optimality (Karush–Kuhn–Tucker) conditions for minimizing $\Psi$ coincide precisely with the Wardrop equilibrium conditions (all used $u$–$v$ paths have minimal latency $\sum_{e \in P} \ell_e(f_e)$). Since $C(f) = 2\Psi(f)$, a flow is a Wardrop equilibrium if and only if it minimizes total latency $C(f)$; hence $\mathrm{PoA} = \mathrm{PoS} = 1$, and the equilibrium edge loads $(f_e^*)_{e \in E}$ and cost $C(G) = C(f^*)$ are unique.

- **Arithmetic layer $\mathcal G_p^{\mathrm{arith}} \cong C_\ell$ ($\ell \ge 5$ odd prime).** From any fixed vertex of $C_\ell$, the distances to all $\ell$ vertices are $0$ and $1, 1, 2, 2, \dots, \frac{\ell-1}{2}, \frac{\ell-1}{2}$, so the average all-pairs distance is
  $$\overline{\mathrm{dist}}(C_\ell) = \frac{2}{\ell} \sum_{k=1}^{(\ell-1)/2} k = \frac{\ell^2 - 1}{4\ell}.$$
  Because $\ell$ is odd, every ordered pair $(u, v)$ has a unique shortest path in $C_\ell$. Let $f^*$ route all $1/\ell^2$ demand of each $(u, v)$ along this unique shortest path. By rotational symmetry of $C_\ell$, every edge carries the same load $f_e^* = \frac{\overline{\mathrm{dist}}(C_\ell)}{\ell}$. Hence every edge has the same constant latency $\ell_e(f_e^*) = \overline{\mathrm{dist}}(C_\ell)$, so the shortest paths are precisely the minimum-latency paths. Thus $f^*$ is a Wardrop equilibrium, and its exact cost is
  $$C(\mathcal G_p^{\mathrm{arith}}) = \ell \sum_{e \in E(C_\ell)} (f_e^*)^2 = \ell^2 \cdot \left(\frac{\overline{\mathrm{dist}}(C_\ell)}{\ell}\right)^2 = \overline{\mathrm{dist}}(C_\ell)^2 = \frac{(\ell^2 - 1)^2}{16\ell^2}.$$

- **Group layer $\mathcal G_p^{\mathrm{grp}} \cong \operatorname{Cay}(\Gamma_\ell, \Sigma_\ell)$ ($\Gamma_\ell = \mathrm{SL}_2(\mathbb F_\ell)^2$, $\Sigma_\ell = \pi_\ell(S_H^{\pm 1})$).** Here $|V| = n_\ell = \ell^2(\ell^2-1)^2$ and $|E| = \frac{d_H n_\ell}{2}$.
  *Upper bound:* For each $h \in \Gamma_\ell$, fix a shortest path $P_h$ from $1$ to $h$ in $\mathcal G_p^{\mathrm{grp}}$. Define a feasible all-pairs flow $\tilde f$ by routing the $1/n_\ell^2$ demand from $u$ to $v$ along the left-translated shortest path $u P_{u^{-1}v}$. Partition the undirected edges of $\mathcal G_p^{\mathrm{grp}}$ by generator type $\{s, s^{-1}\} \subseteq \Sigma_\ell$. For each type $\tau = \{s, s^{-1}\}$, let $m_\tau$ be the number of undirected edges of type $\tau$ (so $m_\tau = n_\ell$ if $s \neq s^{-1}$ and $m_\tau = n_\ell/2$ if $s = s^{-1}$; in all cases $m_\tau \ge n_\ell/2$), and let $F_\tau$ be the total flow of $\tilde f$ on edges of type $\tau$. Because $\tilde f$ is invariant under left multiplication by $\Gamma_\ell$, every edge of type $\tau$ carries the exact same load $F_\tau / m_\tau$. Therefore,
  $$\sum_{e \in E} \tilde f_e^2 = \sum_{\tau} m_\tau \left(\frac{F_\tau}{m_\tau}\right)^2 = \sum_{\tau} \frac{F_\tau^2}{m_\tau} \le \frac{2}{n_\ell} \sum_{\tau} F_\tau^2 \le \frac{2}{n_\ell} \left(\sum_{\tau} F_\tau\right)^2 = \frac{2}{n_\ell}\,\overline{\mathrm{dist}}(\mathcal G_p^{\mathrm{grp}})^2.$$
  Since $f^*$ minimizes $C(f)$ and $|E| = \frac{d_H n_\ell}{2}$, using (2) we obtain
  $$C(\mathcal G_p^{\mathrm{grp}}) \le C(\tilde f) = \frac{d_H n_\ell}{2} \sum_{e \in E} \tilde f_e^2 \le d_H\,\overline{\mathrm{dist}}(\mathcal G_p^{\mathrm{grp}})^2 \le d_H\,\operatorname{diam}(\mathcal G_p^{\mathrm{grp}})^2 \le c_2 (\log \ell)^2$$
  for a constant $c_2 > 0$ independent of $\ell$.

  *Lower bound:* For any feasible all-pairs flow $f$, every unit of $(u, v)$-demand traverses at least $\operatorname{dist}(u, v)$ edges, so $\sum_{e \in E} f_e \ge \overline{\mathrm{dist}}(\mathcal G_p^{\mathrm{grp}})$. By Cauchy–Schwarz,
  $$C(f^*) = |E| \sum_{e \in E} (f_e^*)^2 \ge \left(\sum_{e \in E} f_e^*\right)^2 \ge \overline{\mathrm{dist}}(\mathcal G_p^{\mathrm{grp}})^2.$$
  Since $\mathcal G_p^{\mathrm{grp}}$ is $d_H$-regular ($d_H \ge 2$), for every integer $r \ge 0$ the ball $B(1, r)$ satisfies $|B(1, r)| \le 1 + d_H \sum_{j=0}^{r-1} (d_H - 1)^j \le 2 d_H^r$. Setting $r = \lfloor \frac{\log(n_\ell/4)}{\log d_H} \rfloor$, we have $|B(1, r)| \le n_\ell/2$, so at least $n_\ell/2$ vertices lie at distance $\ge r + 1 > \frac{\log(n_\ell/4)}{\log d_H}$ from $1$. By vertex-transitivity, $\overline{\mathrm{dist}}(\mathcal G_p^{\mathrm{grp}}) \ge \frac{\log(n_\ell/4)}{2\log d_H}$. Since $n_\ell = \ell^2(\ell^2-1)^2 \ge \ell^6/2$ for $\ell \ge 5$, we conclude $C(\mathcal G_p^{\mathrm{grp}}) \ge c_1 (\log \ell)^2$ for a uniform constant $c_1 > 0$. This proves (3). $\square$

### Why New

This theorem is the first to lift the geometric decomposition of the mod-$p$ Manin $R$-chain graph (`EightManinClassTheorems/EightManinClassTheorems.md` §8 and Appendix) into exact potential-game and nonatomic-routing equilibria, showing that the arithmetic and group layers of a single smooth projective simply connected variety $Y/\mathbb Q$ simultaneously exhibit opposite macroscopic game-theoretic regimes—vanishing vs. constant-fraction welfare loss for polarized coordination equilibria, and quadratic vs. polylogarithmic Wardrop congestion cost—along the same infinite sequence of good primes supplied by Silverman's primitive divisor theorem.

### Weakest Step

The uniform expansion bound $\gamma(\mathcal G_p^{\mathrm{grp}}) \ge \varepsilon_0 > 0$ relies on the Salehi Golsefidy–Varjú theorem for perfect algebraic groups, which applies to square-free moduli coprime to $Q_0$ and therefore forces us to restrict to good primes $p$ with prime (or square-free) order $N_p = \ell$; extending the same spectral-gap dichotomy to arbitrary composite orders $N_p$ would require an $\mathrm{SL}_2 \times \mathrm{SL}_2$ analogue of Bourgain–Varjú expansion for arbitrary moduli.

---

## Theorem 7.2 (Exact Arithmetical Completeness of Pure Nash Equilibria, Core Nonemptiness, DSIC Feasibility, and Infinite-Horizon Repeated Games on Manin $R$-Chain Networks)

### Statement

Let $Y/\mathbb Q$, $E : y^2 = x^3 - 2$, $P = (3,5)$, $a \in Y(\mathbb Q)$, the fixed integers $d, N$, and the fixed smooth proper family $L \subset Y^N \times E^2$ over $E^2$ be as in `EightManinClassTheorems/EightManinClassTheorems.md` §1, realizing a standard effective enumeration $(W_e)_{e \ge 0}$ of all c.e. subsets of $\mathbb N$ via
$$\mathcal W_{e,n}(K) := L_{eP, nP}(K) \cap [a^N]_{R, Y^N(K)} \ne \varnothing \iff n \in W_e \qquad (e, n \in \mathbb N)$$
over every field extension $K/\mathbb Q$. Fix any field extension $K/\mathbb Q$.

1. **($\Sigma^0_1$-completeness of pure Nash equilibrium existence)** For $(e, n) \in \mathbb N^2$, let $\Gamma_{\mathrm{NE}}(e, n; K)$ be the $2$-player Manin $R$-chain access game with common action set $A_{e,n}(K) := \{H, T\} \sqcup \mathcal W_{e,n}(K)$ and payoffs
   - Matching Pennies on $\{H, T\}^2$: $(H,H), (T,T) \mapsto (+1, -1)$ and $(H,T), (T,H) \mapsto (-1, +1)$;
   - $(w_1, w_2) \mapsto (+2, +2)$ for all $w_1, w_2 \in \mathcal W_{e,n}(K)$;
   - $(w, s) \mapsto (+2, 0)$ and $(s, w) \mapsto (0, +2)$ for all $w \in \mathcal W_{e,n}(K)$ and $s \in \{H, T\}$.

   Then $\Gamma_{\mathrm{NE}}(e, n; K)$ admits a pure Nash equilibrium if and only if $n \in W_e$. In particular, the set $\{(e, n) \in \mathbb N^2 : \Gamma_{\mathrm{NE}}(e, n; K) \text{ has a PNE}\}$ is independent of $K/\mathbb Q$ and is **$\Sigma^0_1$-complete** under computable many-one reductions.

2. **($\Pi^0_1$-completeness of Core nonemptiness and DSIC mechanism implementability)** For $(e, n) \in \mathbb N^2$:
   - Define the $3$-player transferable-utility cooperative game $(\{1, 2, 3\}, v_{e,n;K})$ by $v(\emptyset) = v(\{i\}) = 0$, $v(\{1,2,3\}) = 1$, and $v(\{i, j\}) = \mathbf{1}[\mathcal W_{e,n}(K) \ne \varnothing]$ for all $1 \le i < j \le 3$.
   - Define the single-parameter Manin-gated allocation rule $q_{e,n;K} : \{0, 1\} \to \{0, 1\}$ (for a bidder with quasilinear utility $u(\theta, \hat\theta) = \theta q(\hat\theta) - t(\hat\theta)$) by $q_{e,n;K}(0) = \mathbf{1}[\mathcal W_{e,n}(K) \ne \varnothing]$ and $q_{e,n;K}(1) = 0$.

   Then the following are equivalent: (i) $\operatorname{Core}(v_{e,n;K}) \ne \varnothing$; (ii) $q_{e,n;K}$ is implementable by a dominant-strategy incentive-compatible (DSIC) payment rule $t : \{0, 1\} \to \mathbb R$ (equivalently, by an individually rational DSIC payment rule); (iii) $n \notin W_e$. In particular, both decision problems on $(e, n) \in \mathbb N^2$ are independent of $K/\mathbb Q$ and are **$\Pi^0_1$-complete**.

3. **($\Pi^0_2$-completeness and $\Sigma^0_3$-completeness in the infinite-horizon repeated game)** For $e \in \mathbb N$, let $\Gamma^\infty(e; K) = (\Gamma_{\mathrm{NE}}(e, n; K))_{n \ge 0}$ be the infinite-horizon sequence of stage games, and for any fixed discount factor $\delta \in (0, 1)$, let
   $$W_\delta^*(e; K) := \sup_{(s^{(n)})_{n \ge 0}} (1 - \delta) \sum_{n=0}^\infty \delta^n \Bigl(u_1^{(n)}\bigl(s^{(n)}\bigr) + u_2^{(n)}\bigl(s^{(n)}\bigr)\Bigr)$$
   be the supremum of normalized discounted social welfare over all stage-action sequences $s^{(n)} \in A_{e,n}(K)^2$. Then, independently of $K/\mathbb Q$ and $\delta \in (0, 1)$:
   - The set of $e \in \mathbb N$ for which $\Gamma^\infty(e; K)$ admits a **stagewise pure Nash equilibrium** (equivalently, $W_\delta^*(e; K) = 4$, attaining the discounted Pareto frontier) is **$\Pi^0_2$-complete**.
   - The set of $e \in \mathbb N$ for which $\Gamma^\infty(e; K)$ **eventually stabilizes to pure Nash equilibria** ($\exists N_0 \in \mathbb N\ \forall n \ge N_0$, $\Gamma_{\mathrm{NE}}(e, n; K)$ has a PNE) is **$\Sigma^0_3$-complete**.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` (§1: smooth proper family $L \subset Y^N \times E^2$ whose Manin incidences realize $(W_e)_{e \ge 0}$ uniformly over every $K/\mathbb Q$).
- O. N. Bondareva, *Some applications of linear programming methods to the theory of cooperative games*, Problemy Kibernet. **10** (1963), 119–139; L. S. Shapley, *On balanced sets and cores*, Naval Res. Logist. Quart. **14** (1967), 453–460.
- R. B. Myerson, *Optimal auction design*, Math. Oper. Res. **6** (1981), 58–73 (monotonicity characterization of DSIC implementability).
- R. I. Soare, *Recursively Enumerable Sets and Degrees*, Springer (1987), Ch. IV, Theorem 3.2 ($\Pi^0_2$-completeness of $\mathrm{Tot} = \{e : W_e = \mathbb N\}$ and $\Sigma^0_3$-completeness of $\mathrm{Cof} = \{e : \mathbb N \setminus W_e \text{ finite}\}$).

### Proof

By `EightManinClassTheorems/EightManinClassTheorems.md` §1, for every field $K/\mathbb Q$ and every $(e, n) \in \mathbb N^2$,
$$\mathcal W_{e,n}(K) \ne \varnothing \iff n \in W_e. \tag{3}$$
In particular, the predicate $\mathcal W_{e,n}(K) \ne \varnothing$ is independent of $K/\mathbb Q$ and is uniformly $\Sigma^0_1$ in $(e, n)$.

**Proof of (1).**
If $n \notin W_e$, then $\mathcal W_{e,n}(K) = \varnothing$ by (3), so $A_{e,n}(K) = \{H, T\}$ and $\Gamma_{\mathrm{NE}}(e, n; K)$ is standard Matching Pennies. At every profile in $\{H, T\}^2$, the player receiving $-1$ strictly improves to $+1$ by switching actions; hence no pure Nash equilibrium exists.

If $n \in W_e$, then by (3) there exists a witness $w \in \mathcal W_{e,n}(K)$. At the profile $(w, w)$, both players receive $+2$, which is the maximum possible payoff in the game; hence neither player has a profitable deviation and $(w, w)$ is a pure Nash equilibrium (indeed, every $w \in \mathcal W_{e,n}(K)$ strictly dominates both $H$ and $T$).

Thus $\Gamma_{\mathrm{NE}}(e, n; K)$ has a PNE if and only if $n \in W_e$. This immediately gives the $\Sigma^0_1$ upper bound. For $\Sigma^0_1$-hardness, fix an index $e_0 \in \mathbb N$ such that $W_{e_0} = \emptyset'$ is the halting set; the computable map $n \mapsto (e_0, n)$ reduces $\emptyset'$ to PNE existence.

**Proof of (2).**
For the cooperative game $v = v_{e,n;K}$, a vector $(x_1, x_2, x_3) \in \mathbb R^3$ lies in $\operatorname{Core}(v)$ if and only if $x_i \ge 0$, $x_1 + x_2 + x_3 = 1$, and $x_i + x_j \ge c := \mathbf{1}[\mathcal W_{e,n}(K) \ne \varnothing]$ for all $1 \le i < j \le 3$.
- If $n \notin W_e$, then $c = 0$ by (3), and $(1/3, 1/3, 1/3) \in \operatorname{Core}(v) \ne \varnothing$.
- If $n \in W_e$, then $c = 1$ by (3); summing $x_1 + x_2 \ge 1$, $x_1 + x_3 \ge 1$, and $x_2 + x_3 \ge 1$ yields $2(x_1 + x_2 + x_3) \ge 3$, contradicting $x_1 + x_2 + x_3 = 1$, so $\operatorname{Core}(v) = \varnothing$.

For the allocation rule $q = q_{e,n;K}$, a payment rule $t : \{0, 1\} \to \mathbb R$ is DSIC if and only if
$$0 \cdot q(0) - t(0) \ge 0 \cdot q(1) - t(1) \qquad \text{and} \qquad 1 \cdot q(1) - t(1) \ge 1 \cdot q(0) - t(0),$$
which is equivalent to $0 \le t(1) - t(0) \le q(1) - q(0)$ (the two-point instance of Myerson's monotonicity lemma). Since $q(1) = 0$ and $q(0) = \mathbf{1}[\mathcal W_{e,n}(K) \ne \varnothing]$:
- If $n \in W_e$, then $q(1) - q(0) = -1 < 0$, so no $t$ satisfies $0 \le t(1) - t(0) \le -1$, and $q$ is not DSIC-implementable.
- If $n \notin W_e$, then $q(0) = q(1) = 0$, and setting $t(0) = t(1) = 0$ is both DSIC and individually rational ($u(\theta, \theta) = 0 \ge 0$ for $\theta \in \{0, 1\}$).

Thus both properties hold if and only if $n \notin W_e$, which is $\Pi^0_1$ and $\Pi^0_1$-hard via $n \mapsto (e_0, n)$ from the complement of $\emptyset'$.

**Proof of (3).**
By (1), $\Gamma_{\mathrm{NE}}(e, n; K)$ has a PNE for every $n \ge 0$ if and only if $\forall n \in \mathbb N,\ n \in W_e$, i.e., $e \in \mathrm{Tot} := \{e \in \mathbb N : W_e = \mathbb N\}$.

For the discounted social welfare $W_\delta^*(e; K)$, observe that at any stage $n \ge 0$:
- if $n \notin W_e$, then $A_{e,n}(K) = \{H, T\}$ and $u_1^{(n)} + u_2^{(n)} \equiv 0$;
- if $n \in W_e$, then $\max_{s \in A_{e,n}(K)^2} (u_1^{(n)}(s) + u_2^{(n)}(s)) = 4$, attained at $(w_n, w_n)$ for any $w_n \in \mathcal W_{e,n}(K)$.

Hence the supremum is attained stagewise and equals
$$W_\delta^*(e; K) = 4(1 - \delta) \sum_{n \in W_e} \delta^n.$$
Since $(1 - \delta)\sum_{n=0}^\infty \delta^n = 1$ and $\delta^n > 0$ for every $n \ge 0$, we have $W_\delta^*(e; K) \le 4$ with equality if and only if $W_e = \mathbb N$, i.e., $e \in \mathrm{Tot}$. Because $n \in W_e$ is $\Sigma^0_1$, $\mathrm{Tot}$ is $\Pi^0_2$; by Soare (1987, Ch. IV, Theorem 3.2), $\mathrm{Tot}$ is $\Pi^0_2$-complete.

Finally, $\Gamma^\infty(e; K)$ eventually stabilizes to pure Nash equilibria if and only if $\exists N_0 \in \mathbb N\ \forall n \ge N_0,\ n \in W_e$, i.e., $e \in \mathrm{Cof} := \{e \in \mathbb N : \mathbb N \setminus W_e \text{ is finite}\}$. This predicate has the form $\exists \forall \Sigma^0_1 = \Sigma^0_3$, and by Soare (1987, Ch. IV, Theorem 3.2), $\mathrm{Cof}$ is $\Sigma^0_3$-complete. $\square$

### Why New

While undecidability of equilibria in Turing-machine games is classical, Theorem 7.2 embeds all four fundamental solution concepts of game theory and mechanism design—pure Nash equilibrium, the Bondareva–Shapley Core, Myerson DSIC implementability, and infinite-horizon discounted/stabilizing equilibria—into a **single fixed smooth proper algebraic family** $L \subset Y^N \times E^2$ over $E^2$, achieving exact $\Sigma^0_1$-, $\Pi^0_1$-, $\Pi^0_2$-, and $\Sigma^0_3$-completeness simultaneously with complete invariance under arbitrary characteristic-zero field extensions $K/\mathbb Q$.

### Weakest Step

In Parts (1) and (2), the game/mechanism structure uses the Manin incidence witness set $\mathcal W_{e,n}(K)$ as a binary switch (via a fixed payoff matrix / characteristic function / two-type allocation rule) rather than encoding payoffs continuously as algebraic functions on $L_{eP, nP}(K)$; however, this clean interface is precisely what yields exact completeness across all four arithmetical levels and full field-extension invariance without analytic approximation issues.

---

## Theorem 7.3 (Arrow–Kirman–Sondermann Ultrafilters and the Computable Social-Choice Collapse on the Universal Manin $R$-Quotient $Q_R$)

### Statement

Let $Y/\mathbb Q$ be the fixed smooth projective geometrically simply connected canonically polarized variety of `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix), with the computable sequence of rational points $x_u = j(A_{w_u} b) \in Y(\mathbb Q)$ ($u \in \mathbb N$, where $u \mapsto w_u$ is a fixed computable bijection $\mathbb N \to F_r$) whose Manin $R$-equivalence relation
$$u \, E \, v \iff x_u \sim_{R, Y(K)} x_v \iff q(w_u) = q(w_v) \text{ in } G$$
is a universal computably enumerable equivalence relation (ceer) on $\mathbb N$, persisting identically over every field extension $K/\mathbb Q$. Let $Q_R := \mathbb N / E \hookrightarrow Y(K)/R$ be the resulting Manin $R$-quotient set of alternatives.

1. **(Classical Arrow–Kirman–Sondermann ultrafilter structure)** The alternative set $Q_R$ is countably infinite (in particular $|Q_R| \ge 3$). Consequently:
   - For every nonempty electorate $V$ (finite or infinite), a social welfare function $\mathcal W : \mathcal L(Q_R)^V \to \mathcal L(Q_R)$ (where $\mathcal L(Q_R)$ is the set of strict linear orders on $Q_R$) satisfies Unanimity and Independence of Irrelevant Alternatives (IIA) if and only if there exists a unique ultrafilter $\mathcal U$ on $V$ such that for all $a, b \in Q_R$ and all profiles $P = (P_v)_{v \in V}$,
     $$a \succ_{\mathcal W(P)} b \iff \{v \in V : a \succ_{P_v} b\} \in \mathcal U.$$
     In particular, for finite $V$ every unanimous IIA social welfare function on $Q_R$ is dictatorial, whereas for infinite $V$ non-dictatorial ones correspond precisely to non-principal ultrafilters on $V$.
   - For every finite electorate $V$ and every finite agenda $A \subset Q_R$ with $|A| \ge 3$, every surjective strategy-proof social choice function $F : \mathcal L(A)^V \to A$ is dictatorial.

2. **(Computable Social-Choice Collapse on an infinite agenda $A_\infty \subset Q_R$)** There exists an explicit computable sequence of codes $(u_m)_{m \in \mathbb N}$ in $\mathbb N$ such that the Manin $R$-classes $a_m := [u_m]_E \in Q_R$ ($m \in \mathbb N$) are pairwise distinct, and setting $S := \bigcup_{m \in \mathbb N} [u_m]_E \subseteq \mathbb N$:
   - For every $k \ge 1$ and every discrete outcome set $D$ with computable equality (in particular, $D = \{0, 1\}$ for binary referenda, $D = \{0, \dots, m-1\}$ for finite-agenda voting, or $D = \mathcal L(\{0, \dots, m-1\})$ for finite-agenda rankings), **every** computable $E$-respecting function $\tilde F : \mathbb N^k \to D$ (meaning $x_i \, E \, y_i\ \forall i \implies \tilde F(\bar x) = \tilde F(\bar y)$) is **constant on $S^k$**.
   - In particular, **no** computable $E$-respecting discrete social choice function on $Q_R$ can be unanimous (or even non-constant) on $A_\infty = \{a_m\}_{m \in \mathbb N}$—even though code-valued dictatorship $\tilde F(x_1, \dots, x_k) = x_1 \in \mathbb N$ is computable, $E$-respecting, and unanimous.

3. **(Computable Preference Indifference Collapse)** Every computable $E$-respecting reflexive binary relation $\preceq$ on $\mathbb N$ satisfies $u_m \preceq u_{m'}$ for all $m, m' \in \mathbb N$. In particular, **every** computable $E$-respecting weak order (complete transitive preference relation) on $Q_R$ collapses the entire infinite agenda $A_\infty$ into a single indifference class.

4. **(Geometric invisibility under $\mathbb Z$ Diophantine in $\mathbb Q$)** Under the hypothesis of `UniversalManinREquivalence/UniversalRChains.md` (that $\mathbb Z$ is Diophantine in $\mathbb Q$), Parts (1)–(3) hold verbatim for the computable sequence of elliptic-curve points $P_u = j((u+1)P) \in j(A)(\mathbb Q)$ on the smooth projective canonically polarized variety $Y/\mathbb Q$ of that paper, where additionally every distinct equivalent pair has shortest $R$-chain length exactly $4$, the entire agenda $A_\infty$ maps to a single point in $\operatorname{CH}_0(Y_K)$ for every $K/\mathbb Q$, and every two-point coarse moduli fibre $M_{x,y}$ has an étale Brauer–Manin adelic point.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix: unconditional universal ceer $E$ realized by Manin $R$-equivalence on $x_u = j(A_{w_u} b) \in Y(K)$, via Higman's embedding theorem and Nies–Sorbi).
- `UniversalManinREquivalence/UniversalRChains.md` (Theorems 1–3 and §1–§5: universal ceer on $j(A)(\mathbb Q)$ with constant chain length $4$, trivial $\operatorname{CH}_0$ image, and universal étale Brauer–Manin points).
- K. J. Arrow, *Social Choice and Individual Values*, Wiley (1951); A. P. Kirman and D. Sondermann, *Arrow's theorem, many agents, and invisible dictators*, J. Econom. Theory **5** (1972), 267–277.
- A. Gibbard, *Manipulation of voting schemes: a general result*, Econometrica **41** (1973), 587–601; M. A. Satterthwaite, *Strategy-proofness and Arrow's conditions*, J. Econom. Theory **10** (1975), 187–217.
- S. C. Kleene, *A symmetric form of Gödel's theorem*, Indag. Math. **12** (1950), 244–246 (computably inseparable c.e. sets).

### Proof

**Step 1: Construction of an infinite pairwise computably inseparable family in $Q_R$.**
Fix a standard effective enumeration $(\varphi_e)_{e \in \mathbb N}$ of all partial computable functions $\mathbb N \rightharpoonup \mathbb N$. For each $m \in \mathbb N$, define
$$U_m := \{e \in \mathbb N : \varphi_e(e) \downarrow = m\}.$$
The sets $(U_m)_{m \in \mathbb N}$ are pairwise disjoint, uniformly computably enumerable, and each $U_m$ is nonempty (take an index $e_m \in \mathbb N$ of the constant function $x \mapsto m$, so $\varphi_{e_m}(e_m) = m$ and $e_m \in U_m$).

We verify that for all $m \neq m'$, the sets $U_m$ and $U_{m'}$ are computably inseparable. Suppose for contradiction that $C \subseteq \mathbb N$ is a computable set with $U_m \subseteq C$ and $U_{m'} \cap C = \varnothing$. Define the total computable function
$$\psi(x) := \begin{cases} m' & \text{if } x \in C, \\ m & \text{if } x \notin C, \end{cases}$$
and let $e \in \mathbb N$ be an index with $\varphi_e = \psi$. If $e \in C$, then $\varphi_e(e) = m'$, so $e \in U_{m'}$, contradicting $U_{m'} \cap C = \varnothing$. If $e \notin C$, then $\varphi_e(e) = m$, so $e \in U_m \subseteq C$, contradicting $e \notin C$. Thus no computable set separates $U_m$ and $U_{m'}$.

Define a binary relation $R_\infty$ on $\mathbb N$ by
$$x \, R_\infty \, y \iff (x = y) \ \lor\ \exists m \in \mathbb N\,\bigl(x \in U_m \land y \in U_m\bigr).$$
Clearly $R_\infty$ is a computably enumerable equivalence relation on $\mathbb N$: at stage $s$, simulate $\varphi_e(e)$ for $s$ steps for all $e \le s$, and enumerate $(x, y)$ into $R_\infty$ whenever both halt with the same output $m$ (together with the diagonal $(x, x)$).

Since $E$ is a universal ceer on $\mathbb N$, there exists a total computable function $g : \mathbb N \to \mathbb N$ such that
$$\forall x, y \in \mathbb N, \qquad x \, R_\infty \, y \iff g(x) \, E \, g(y). \tag{4}$$
For each $m \in \mathbb N$, set $u_m := g(e_m) \in \mathbb N$ and $a_m := [u_m]_E \in Q_R$. For $m \neq m'$, $U_m \cap U_{m'} = \varnothing$ gives $e_m \not\sim_{R_\infty} e_{m'}$, hence $u_m \not\sim_E u_{m'}$ by (4). Therefore the alternatives $\{a_m : m \in \mathbb N\} \subseteq Q_R$ are pairwise distinct, and in particular $|Q_R| = \infty \ge 3$.

**Step 2: Proof of (1).**
Because $|Q_R| \ge 3$, Kirman–Sondermann (1972, Theorem 1) (extending Arrow 1951 to arbitrary electorates $V$) states that unanimous IIA social welfare functions $\mathcal W : \mathcal L(Q_R)^V \to \mathcal L(Q_R)$ are in bijection with ultrafilters $\mathcal U$ on $V$ via $a \succ_{\mathcal W(P)} b \iff \{v \in V : a \succ_{P_v} b\} \in \mathcal U$. On a finite set $V$, every ultrafilter is principal (a dictator); on an infinite set $V$, non-principal ultrafilters exist by Zorn's lemma (Boolean Prime Ideal Theorem) and give non-dictatorial unanimous IIA rules. For any finite $V$ and any finite agenda $A \subset Q_R$ with $|A| \ge 3$, every linear order on $A$ has a unique maximum element, so the Gibbard–Satterthwaite theorem (1973/1975) directly implies that every surjective strategy-proof $F : \mathcal L(A)^V \to A$ is dictatorial.

**Step 3: Proof of (2).**
Let $k \ge 1$, let $D$ be a set with a computable equality predicate, and let $\tilde F : \mathbb N^k \to D$ be computable and $E$-respecting. To show that $\tilde F$ is constant on $S^k = \bigl(\bigcup_{m \in \mathbb N} [u_m]_E\bigr)^k$, since $\tilde F$ respects $E$ it suffices to show that $\tilde F(u_{m_1}, \dots, u_{m_k}) = \tilde F(u_{m'_1}, \dots, u_{m'_k})$ for all $(m_1, \dots, m_k)$ and $(m'_1, \dots, m'_k) \in \mathbb N^k$. Changing one coordinate at a time reduces this to the case where the two tuples agree in all coordinates except a single index $i \in \{1, \dots, k\}$.

Fix $v_j \in \mathbb N$ ($j \neq i$) and suppose for contradiction that for some $m \neq m'$,
$$d_0 := \tilde F(v_1, \dots, u_m, \dots, v_k) \neq \tilde F(v_1, \dots, u_{m'}, \dots, v_k) =: d_1.$$
Define
$$C := \bigl\{x \in \mathbb N : \tilde F(v_1, \dots, g(x), \dots, v_k) = d_0\bigr\}.$$
Because $\tilde F$, $g$, and equality in $D$ are computable, $C$ is a computable subset of $\mathbb N$.
- If $x \in U_m$, then $x \, R_\infty \, e_m$, so $g(x) \, E \, g(e_m) = u_m$ by (4). Since $\tilde F$ respects $E$, $\tilde F(v_1, \dots, g(x), \dots, v_k) = \tilde F(v_1, \dots, u_m, \dots, v_k) = d_0$, hence $x \in C$. Thus $U_m \subseteq C$.
- If $x \in U_{m'}$, then $x \, R_\infty \, e_{m'}$, so $g(x) \, E \, g(e_{m'}) = u_{m'}$ by (4). Since $\tilde F$ respects $E$, $\tilde F(v_1, \dots, g(x), \dots, v_k) = \tilde F(v_1, \dots, u_{m'}, \dots, v_k) = d_1 \neq d_0$, hence $x \notin C$. Thus $U_{m'} \cap C = \varnothing$.

Therefore $C$ computably separates $U_m$ and $U_{m'}$, contradicting Step 1. Thus $\tilde F$ is constant on $S^k$. In particular, no computable $E$-respecting discrete rule can be unanimous on $A_\infty$ (since unanimity requires distinct outputs on $(u_0, \dots, u_0)$ and $(u_1, \dots, u_1)$). By contrast, code-valued dictatorship $\tilde F(x_1, \dots, x_k) = x_1$ is visibly computable, $E$-respecting, and unanimous.

**Step 4: Proof of (3) and (4).**
Let $\preceq$ be a computable $E$-respecting reflexive binary relation on $\mathbb N$, and fix any $m, m' \in \mathbb N$. Define $\tilde F : \mathbb N \to \{0, 1\}$ by $\tilde F(x) = \mathbf{1}[x \preceq u_{m'}]$. Then $\tilde F$ is computable and $E$-respecting. By reflexivity, $\tilde F(u_{m'}) = 1$. By Part (2) (with $k = 1$ and $D = \{0, 1\}$), $\tilde F$ is constant on $S$, so $\tilde F(u_m) = \tilde F(u_{m'}) = 1$, i.e., $u_m \preceq u_{m'}$. Applying this symmetrically to $(m', m)$ shows that any computable $E$-respecting weak order declares all pairs in $A_\infty$ indifferent.

For Part (4), the proof of Steps 1–4 uses only the fact that $E$ is a universal ceer on $\mathbb N$; hence it applies verbatim to the universal ceer on $P_u = j((u+1)P) \in j(A)(\mathbb Q)$ constructed in `UniversalManinREquivalence/UniversalRChains.md` (Theorems 1–3), inheriting its exact chain length $4$, triviality in $\operatorname{CH}_0(Y_K)$, and universal étale Brauer–Manin points on $M_{x,y}$. $\square$

### Why New

Theorem 7.3 exposes a sharp foundational split between classical and effective social choice on the universal Manin $R$-quotient $Q_R$: while classically $Q_R$ supports Arrow–Kirman–Sondermann ultrafilter aggregation and Gibbard–Satterthwaite dictatorship on every finite agenda of size $\ge 3$, effectively $Q_R$ contains an explicit infinite agenda $A_\infty$ on which **every** computable $R$-respecting discrete voting rule collapses to a constant and **every** computable $R$-respecting preference relation collapses to complete indifference—showing that even dictatorial discrete-readout voting is uncomputable on $Q_R$.

### Weakest Step

The collapse in Parts (2) and (3) holds on the infinite pairwise-inseparable sub-agenda $A_\infty \subset Q_R$ rather than on all of $Q_R$; as documented in the killed-candidates table below, global constancy on all of $\mathbb N^k$ is genuinely false for general universal ceers (and for Higman's group $G$ whenever $G$ admits a nontrivial finite quotient).

---

## Candidates Examined and Killed

| Candidate Idea | Verdict | Reason Killed / Barrier |
| :--- | :--- | :--- |
| **Global constancy of computable $E$-respecting maps $\mathbb N^k \to \{0, 1\}$ on all of $Q_R$** | **KILLED (False)** | A universal ceer can have computably separable classes: in `UniversalManinREquivalence/UniversalRChains.md` §1, the column index is computable from $(e, n)$ and respects $E$, giving a non-constant computable $E$-respecting map to $\{0, 1\}$; similarly, any nontrivial finite quotient of Higman's universal f.p. group $G$ yields a non-constant computable $E_{\mathrm{wp}}$-respecting map. Replaced by the true collapse on the explicit infinite pairwise-inseparable agenda $A_\infty \subset Q_R$ in Theorem 7.3. |
| **Non-existence of non-unanimous pure Nash equilibria in $\Gamma_{\mathrm{coord}}(\mathcal G_p^{\mathrm{grp}})$** | **KILLED (Blocked)** | Ruling out polarized PNE via the Rayleigh quotient bound $e(S, V\setminus S) \ge d_H \gamma |S|(1-\alpha)$ against the PNE upper bound $e(S, V\setminus S) \le \frac{d_H}{2}|S|$ requires $\gamma > 1/2$, whereas Salehi Golsefidy–Varjú (2012) only guarantees a uniform $\gamma \ge \varepsilon_0 > 0$. Replaced by the exact unconditional welfare-loss dichotomy ($\ge 2\varepsilon_0 \alpha(1-\alpha)$ vs. $2/\ell \to 0$) in Theorem 7.1(2). |
| **Optimal lim-inf Cesàro mean payoff $= +2$ in $\Gamma^\infty(e)$ $\iff$ $W_e$ cofinite ($\Sigma^0_3$-complete)** | **KILLED (False)** | The lim-inf Cesàro mean $\liminf_{T\to\infty} \frac{1}{T}\sum_{n=0}^{T-1}(u_1^{(n)} + u_2^{(n)})$ reaches $+4$ whenever $W_e$ has asymptotic density $1$, not only when $W_e$ is cofinite. Replaced by exact discounted Pareto-frontier attainment $W_\delta^*(e) = 4$ ($\Pi^0_2$-complete, equivalent to $W_e = \mathbb N$) and eventual PNE stabilization ($\Sigma^0_3$-complete, equivalent to $W_e$ cofinite) in Theorem 7.2(3). |
| **Uniform expansion of $\mathcal G_p^{\mathrm{grp}}$ for *all* good primes $p$ (arbitrary composite $N_p$)** | **KILLED (Hypothesis gap)** | Salehi Golsefidy–Varjú (2012, Theorem 1) establishes uniform expansion for *square-free* moduli coprime to a fixed bad modulus $Q_0$, not arbitrary composite moduli in $\mathrm{SL}_2 \times \mathrm{SL}_2$. Replaced by restricting to the infinite family of good primes $p$ with prime order $N_p = \ell \ge \ell_0$, supplied unconditionally by Silverman's primitive divisor theorem in Theorem 7.1. |
