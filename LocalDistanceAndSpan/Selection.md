# What it costs to choose a proof after seeing the input

Measure the information revealed about the input by a choice of circuit, together with its size and the probability that a proof survives. This gives an exact fractional covering formula. Two choices of survival rule measure unrestricted and monotone circuit size, respectively, to within a polynomial factor.

## A variational formula

Let $X$ be a finite nonempty set. Each option $c$ has cost $w_c\ge1$ and a payoff $0\le\rho_c(x)\le1$. Assume finitely many options for now and a positive payoff available at every $x$. Put
$$
\tau=\min_{\lambda\ge0}\left\{\sum_c w_c\lambda_c\ \middle|\ 
\sum_c\lambda_c\rho_c(x)\ge1\ \text{ for all }x\right\}.
$$
Take natural logarithms and assign infinite loss to a zero payoff. For a prior $\mu$ on $X$ let $Z$ denote the random input, and choose $C$ by any conditional law given $Z$.

**Theorem 5.** One has
$$
\log\tau=\max_\mu\min_{C\mid Z}
\left[I(Z;C)+\mathbb E\log\frac{w_C}{\rho_C(Z)}\right].
$$

**Proof.** Write $p_x$ for the conditional law of the choice and $q$ for its marginal. Then $I(Z;C)=\sum_x\mu(x)D_{\rm KL}(p_x\Vert q)$. The log-sum inequality gives
$$
D_{\rm KL}(p_x\Vert q)+\sum_c p_x(c)\log\frac{w_c}{\rho_c(x)}
\ \ge\ -\log\left(\sum_c q(c)\rho_c(x)/w_c\right).
$$
Use an optimal dual solution $y_x\ge0$ of total mass $\tau$ satisfying $\sum_x y_x\rho_c(x)\le w_c$. For $\mu=y/\tau$ the expected argument of the negative logarithm is at most $1/\tau$, proving the lower bound by Jensen's inequality.

Conversely take an optimal cover and use the reference law $q_0(c)=w_c\lambda_c/\tau$. Choose $p_x(c)$ proportional to $q_0(c)\rho_c(x)/w_c$. The normalizer is at least $1/\tau$. With $q_0$ in place of $q$ the log-sum bound becomes equality for this choice. Averaging gives at most $\log\tau$, and replacing the reference by the true marginal subtracts $D_{\rm KL}(q\Vert q_0)$. This proves the upper bound for every prior. $\square$

If a group acts transitively on $X$ and permutes the options preserving costs and payoffs under simultaneous action, averaging the dual makes it uniform. Thus for uniform $Z$,
$$
\tau^{-1}=\max_c\frac{\mathbb E\,\rho_c(Z)}{w_c}.
$$

## Two circuit meanings

Let $f$ be a nonconstant monotone Boolean function on $n$ bits. Use sound binary AND/OR circuits with constants and arbitrary literals, meaning that they accept only yes words. Let $w_c$ be one plus the number of gates. An accepting proof unfolds both inputs at an AND and one true input at an OR. For either binary payoff below there are finitely many profiles, and only a cheapest circuit per profile is needed. Indeed replacing a choice by its cheapest representative preserves the payoff, lowers cost and cannot increase mutual information.

1. Take $X$ to be all yes words. Pay one for acceptance. Let $s$ be minimum unrestricted circuit size for $f$ in this basis.
2. Take $X$ to be the minimal yes words under the bitwise order. Pay one if some accepting proof uses no negative literals. Let $s$ be minimum monotone circuit size for $f$.

In either case,
$$
\frac{s+1}{1+\log|X|}\le \tau\le s+1.
$$
The upper bound uses one exact circuit. For the lower bound, in case 2 first replace negative leaves by zero. The resulting monotone circuit is sound by monotonicity in the separate literal values and accepts exactly where a positive proof exists. Covering all minimal yes words then suffices. In case 1 the cover must include all yes words because the accepting sets need not be upward closed.

For either case a fractional cover rounds to an integral one. If $u$ inputs remain uncovered, summing the covering inequalities on them gives some option of cost at most $\tau/u$ per newly covered input. Greedily buying such options costs at most $\tau\sum_{j=1}^{|X|}1/j$, by charging each batch to the corresponding descending harmonic terms. Taking the OR costs at most the sum of the chosen weights minus one. This proves the bounds.

## Partial survival on cliques

For clique detection on $v$ vertices take $X$ to be the isolated $k$-cliques, identified with their vertex sets $K$. Sample a uniform $(m-h)$-set $W$ outside $K$ for $4\le h\le k$, $h<m$, $m-h\le v-k$. Let $\rho_c(K)$ be the probability that some accepting proof uses no negated edge inside $K\cup W$. The proof can depend on $W$. The profiles again form a finite set. Denote by $M(m,h)$ minimum monotone size for $h$-clique on $m$ vertices.

Then for uniform $K$ and **every** randomized selection of sound circuits,
$$
I(K;C)+\mathbb E\log(w_C/\rho_C(K))
\ge \log M(m,h)-\log(2+\log\binom mh).
$$
Indeed fix disjoint sets $U,B$ of sizes $k-h,m$. Substitute positive literals according to the join of a fixed clique $U$ with a variable graph on $B$, leaving other vertices isolated. Set every negative literal inside $U\cup B$ to zero and all other negative literals to one. The resulting monotone circuit is sound for $h$-clique since the substituted negative values are bounded above by the true negations. On an isolated $h$-clique $H\subseteq B$ it accepts if a proof survives for $K=U\cup H$, $W=B\setminus H$, since all positive edges used in the original proof are still present.

If this circuit accepts a fraction $\alpha>0$ of isolated $h$-cliques, the OR of $\lceil(1+\log\binom mh)/\alpha\rceil$ random vertex permutations misses fewer than one on average. Some such OR computes the entire monotone predicate. Thus $\alpha\le w_c(2+\log\binom mh)/M(m,h)$, also true for zero. Uniform choices of the disjoint sets and then $H$ give the required uniform pair by symmetry. Apply the transitive formula. This proves the assertion and includes the case of a single fixed circuit.

At $h=k,m=v$ survival is exactly the second binary payoff. At intermediate sizes the inequality pays for choosing a different presentation for different cliques. It imposes no upper bound on the loss of survival for a small unrestricted circuit.
