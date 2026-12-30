# The orbit test

Let $s=n+1$, let $q$ bound the number of tentative answer bits, and put

$$
t=q+10s,\qquad d=\lceil\log_2(4s)\rceil,\qquad k=64s .
$$

Take a colored graph $X$ on $m$ vertices. The palette has fixed names. Write $G=\operatorname{Aut}(X)$ and $\mathcal O$ for all its labeled copies under $S_m$. The domain to be sampled is

$$
D_X=\{0,1\}^d\times\mathcal O^t.
$$

The extra bits cover even the one-element orbit case. Given a verified subgroup $H\le G$ define

$$
M_H=2^d(m!/|H|)^t,\qquad b_H=\left\lfloor\log_2\frac{M_H}{4s}\right\rfloor.
$$

These integers have polynomial bit complexity. Use an injective padded encoding of each domain item and a single random $k$-wise independent hash into sufficiently long bit strings. A hit requires the first $b_H$ bits to vanish. The prefix length is the only dependence of the test on $H$.

## Proper subgroups

For any proper subgroup, $M_H\ge 2^t|D_X|$ by orbit-stabilizer. Thus the expected number of hits is less than $8s\,2^{-t}$. All proper-subgroup hit events for this fixed graph are nested by prefix length. If any proper subgroup exists, take the smallest prefix length among them. Even the probability of a hit for **some** proper subgroup is therefore less than $8s\,2^{-t}$. This argument does not enumerate subgroups and needs only uniform one-point hash values.

## Full group

Now $M_G=|D_X|$. The hit count $C$ has mean $\mu\in[4s,8s)$. For $j\le k$ its binomial moments satisfy

$$
\mathbb E\binom Cj=\binom{|D_X|}j2^{-jb_G}\le\mu^j/j!.
$$

In particular $\Pr(C\ge k)\le(e/8)^k$. For zero hits use the even Bonferroni upper bound through order $k$. The truncated sum agrees with that for independent hashing. Its excess over the independent zero probability is at most the order $k+1$ term for **independent** hashing by the odd Bonferroni bound. Thus

$$
\Pr(C=0)\le e^{-4s}+(e/8)^{k+1}.
$$

No independence of order $k+1$ was used.

## One shared string

Choose a common bit length $L$ a power of two large enough for every domain encoding and output prefix, using the polynomial size bound of the computation. Include length information in the encoding. Evaluate a uniform polynomial of degree less than $k$ at the encoded point over $\mathbb F_{2^L}$. The coefficients use $kL$ bits. Vandermonde interpolation gives the stated independence for distinct points.

For explicit uniform arithmetic start with $\mathbb F_2$ and a trace-one element $c=1$. At each doubling adjoin $u$ satisfying $u^2+u=c$. The image of $v\mapsto v^2+v$ is the absolute trace-zero hyperplane by dimension and trace invariance. Hence this is a field. The relative trace of $u$ is one, so $cu$ has absolute trace one for the next step. Arithmetic by recursive quadratic multiplication takes polynomial time in $L$. The same coefficients may be used for all graphs and candidate transcripts. Only union bounds are used between these tests.
