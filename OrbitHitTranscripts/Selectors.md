# Two different kinds of uniqueness

The surviving transcript can be unique even though its auxiliary witnesses are not.

## A per-input isolation variant

Replace the prefix test by one comparing the hash, read as an integer, to $\lfloor 2^L/M_H\rfloor$. Accept strictly smaller values. Take $L$ sufficiently large that $M_H/2^L\le 2^{-10s}$ everywhere. The proper-subgroup events are still nested, with probability at most $2^{-t}$ per candidate graph. For the full group the mean $\mu$ is between $1-2^{-10s}$ and one.

For a fixed input, the probability of exactly one correct accepting witness and no incorrect ones is at least

$$
(1-2^{-10s})/e - 1/(k-1)! - 2^{q-t}.
$$

Indeed, conditional on one specified hit the other indicators are $(k-1)$-wise independent with unchanged marginals. The odd Bonferroni bound gives the independent probability of no other hit minus at most $1/(k-1)!$. Multiply by the probability of the specified hit and sum over its possible positions. The independent probability of a singleton is $\mu(1-\mu/M_G)^{M_G-1}\ge\mu/e$. Subtract the chance of any improper hit. This is per input. The randomness is external to the witness.

## Why the interval alone does not remove ambiguity

Consider an oracle giving membership in $T\subseteq[D]$, promised empty or of size $a$ or $b$ with $0<a<b\le D$. A verifier with fixed advice, deterministic given its witness, accepts no witness on empty and exactly one on every positive instance. If it uses at most $r$ membership probes per witness, then

$$
r\ge (D-a)/b.
$$

Choose a uniform $a$-set $S$ and enlarge it uniformly to a $b$-set $T$. The unique accepting computation on $S$ survives on $T$ unless one of its negative queries changes. This has survival probability at least $1-r(b-a)/(D-a)$. On survival the computation must be the unique accepting computation on $T$. That computation queried a positive location, since otherwise it would accept on empty. Conditional on $T$, its first positive location is in $S$ with probability $a/b$. Survival requires this inclusion. Comparing the two estimates proves the bound.

This holds even for consecutive sizes. It concerns a membership-only conversion for arbitrary sets. The graph and the hash description carry additional information, so the bound does not separate GI from UP.

## What an exact count would buy

On the good shared strings of the linear bound, if a separate procedure supplied the exact number of surviving witnesses, one could require their entire strictly sorted list. A guessed count without verification would allow shorter lists. Even a verified exact count on good strings would still leave the choice of the shared string. Uniform UP would require eliminating both dependencies or a different argument.
