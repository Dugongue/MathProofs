# A continuous singular derivative invisible to the fractional Laplacian

**Catalogue 459 has a negative answer.** In every dimension there is a continuous compactly supported $u\in BV(\mathbb R^d)$ with $|D^su|(\mathbb R^d)=2$ for which

$$
\lim_{\alpha\uparrow1}(1-\alpha)\|(-\Delta)^{\alpha/2}u\|_1=0.
$$

Other examples with the same singular mass realize every limit in $[0,4/\pi]$, and one example has that entire interval as its set of subsequential limits. The construction addresses the fractional Laplacian part of [Ponce and Spector, Open Problem 1.3](https://arxiv.org/pdf/1603.08663#page=3). Their result for special functions of bounded variation excludes the singular continuous derivative used here.

## 1. The example

Choose binary digits independently. At square positions $1,4,9,16,\ldots$ always write zero. Elsewhere toss a fair coin. Let $\mu$ be the law of the real number in $[0,1]$ so obtained, and put

$$
u(x)=\mu((-\infty,x])-\mu((-\infty,x-2]).
$$

The infinitely many fair digits preclude atoms. The infinitely many prescribed digits give a Lebesgue null set carrying the entire law, since the first $k$ prescriptions leave Lebesgue measure $2^{-k}$. Thus $u$ is continuous, supported in $[0,3]$, and $Du=\mu-\tau_2\mu$ is purely singular of variation two. Here $\tau_2$ translates right by two. These assertions hold for any schedule with infinitely many digits of each kind.

The following formula explains why the square positions disappear. Write $a_j=1$ for a prescribed zero in digit $j$ and $a_j=0$ for a fair digit. Assume the set of changes $\{j:a_j\ne a_{j+1}\}$ has natural density zero. With $\varepsilon=1-\alpha$ and $r=2^{-\varepsilon}$, we claim

$$
\varepsilon\|(-\Delta)^{\alpha/2}u\|_1
=\frac4\pi(1-r)\sum_{j\ge1}a_j r^{j-1}+o(1).
\tag{1}
$$

For the squares the weighted average tends to zero. Indeed any bounded sequence with Cesàro limit $b$ has the same Abel limit, by writing the average as $(1-r)^2\sum_{k\ge1}r^{k-1}\sum_{j\le k}a_j$ and using $\sum_{j\le k}a_j=bk+o(k)$.

## 2. Proof on the line

Write $U(\nu)=\mathbf1_{[0,2)}*\nu$, so $u=U(\mu)$ almost everywhere, and let $D_hv(x)=2v(x)-v(x+h)-v(x-h)$. Use the normalization

$$
(-\Delta)^{\alpha/2}v
=c_{1,\alpha}\int_0^\infty D_hv\,\frac{dh}{h^{1+\alpha}},
\qquad c_{1,\alpha}
=\frac{2^{\alpha-1}\alpha\Gamma((1+\alpha)/2)}
{\sqrt\pi\,\Gamma(1-\alpha/2)}\longrightarrow\frac1\pi .
$$

All these integrals converge in $L^1$ by $\|D_hu\|_1\le \min(4h,8)$. In particular $h>1$ contributes $O(\varepsilon)$ after rescaling. We estimate the remaining integral before multiplication by $\varepsilon c_{1,\alpha}$, taking $1/2\le\alpha<1$.

Divide the digit positions into maximal constant blocks $m+1,\ldots,n$ and associate the interval $t\le h\le s$ to each block, where $s=2^{-m}$ and $t=2^{-n}$. Both types occur infinitely often, so all blocks are finite. For each block replace the law after digit $n$ by any convenient continuation. Two numbers with the same first $n$ digits differ by at most $t$. Under this coupling, the corresponding translates of $\mathbf1_{[0,2)}$ differ by at most $2t$ in $L^1$. The cost of the replacement in the block integral is therefore at most

$$
8t\int_t^s h^{-1-\alpha}\,dh\le16t^\varepsilon .
\tag{2}
$$

**Fair block.** Continue with fair digits forever. The law becomes a mixture of uniform laws on intervals of length $s$ starting at each possible prefix of length $m$. Its density has variation at most $2/s$. Hence the derivative of the new function $v$ has a density with variation at most $4/s$. Integrating the $L^1$ difference of two translates of that density distance $h$ apart gives $\|D_hv\|_1\le4h^2/s$. This block contributes at most $4s^\varepsilon$ in norm, apart from (2).

**Prescribed block.** Continue with zeros forever. The new law is atomic on the prefixes $z$ of length $m$, with masses $p_z$. Distinct prefixes are at least $s$ apart. The step function $v$ has jumps of sizes $p_z,-p_z$ at $z,z+2$, respectively. First discard the part $h>s/4$ in this block. By $\|D_hv\|_1\le4h$ its cost is at most $4(\log4)s^\varepsilon$. Denote the remaining range by $J=[t,s/4]$, understood as empty if reversed.

For $h\in J$ each jump contributes two intervals of length $h$ on opposite sides of the jump, with opposite signs and magnitude equal to the absolute jump. All such neighborhoods are disjoint up to endpoints. The sign at a fixed $x$ cannot change with $h$ while the contribution is nonzero. Thus

$$
\left\|\int_J D_hv\,\frac{dh}{h^{1+\alpha}}\right\|_1
=4\int_J h^{-\alpha}\,dh.
$$

Now erase the part at distance at most $2t$ from each jump. The lost norm is at most $8t\int_t^\infty h^{-1-\alpha}dh\le16t^\varepsilon$, using the sum two of the absolute jump sizes. Call the retained function $H_{m,n}$. Its norm equals

$$
4\int_t^s h^{-\alpha}\,dh + O(s^\varepsilon).
\tag{3}
$$

**Why different prescribed blocks cannot cancel.** The retained function lives between distances $2t$ and $s/4$ from its own jump centers. Every prefix of a later block extends an earlier prefix $z$ with zeros through position $n$, so is within $t$ of $z$. Its own outer radius is at most $t/4$. Thus all later contributions lie inside the erased neighborhoods, including those translated by two. These neighborhoods miss the retained parts around other centers of the earlier block whenever the retained function is nonzero, because then $2t<s/4$ and the centers are at least $s$ apart. The retained functions therefore have disjoint supports up to null sets.

Summing (2), (3) and the fair-block bound, the error in the rescaled norm is at most a constant times

$$
\varepsilon+\varepsilon\sum_{m\text{ a block start offset}}2^{-m\varepsilon}=o(1).
$$

Indeed these offsets are zero and the change positions, so this is the Abel estimate from Section 1 applied to a set of density zero. All sums converge absolutely in $L^1$ for fixed $\alpha<1$. The main terms from prescribed blocks add exactly in norm. Their rescaled weights are $\varepsilon\int_t^s h^{-\alpha}dh=r^m-r^n$, proving (1).

## 3. Consequences

For any $0<b<1$ divide the digits into successive runs of lengths $1,2,3,\ldots$. In the run of length $k$ prescribe its first $\lfloor bk\rfloor$ digits and leave the rest fair. The density of prescribed digits is $b$ and changes have density zero. Thus (1) gives the limit $4b/\pi$. Squares and their complement give the endpoints.

For complete oscillation, use alternating prescribed and fair blocks with endpoints $M_0=2$, $M_{k+1}=M_k^4$, assigning the first two digits arbitrarily. For $\varepsilon_k=M_k^{-2}$ the block $(M_k,M_{k+1}]$ has Abel weight $2^{-1/M_k}-2^{-M_k^2}\to1$. The rescaled norm therefore approaches both endpoints. It is continuous for $0<\alpha<1$ by dominated convergence locally in $\alpha$. Formula (1) and the intermediate value theorem give exactly the stated interval of limit points.

## 4. Every dimension

For $d\ge2$ take a nonnegative smooth compactly supported $\phi$ on $\mathbb R^{d-1}$ of integral one and set $v(x,y)=u(x)\phi(y)$. Its singular variation still has mass two. We show

$$
\|(-\Delta_d)^{\alpha/2}v-\phi(-\Delta_1)^{\alpha/2}u\|_1=O(1)
\qquad (1/2\le\alpha<1).
$$

In the symmetric second difference at displacement $(h,k)$ first extract $\phi(y)D_hu(x)$. The remainder consists of $u(x)D_k\phi(y)$ and two signed products of first differences of $u$ and $\phi$. Their total $L^1$ norm is $O(|k|^2+|h||k|)$ near zero and bounded at infinity. They are therefore uniformly integrable against $|(h,k)|^{-d-\alpha}dh\,dk$ in this range. For the extracted term, integration in $k$ gives

$$
\int_{\mathbb R^{d-1}}\frac{dk}{(h^2+|k|^2)^{(d+\alpha)/2}}
=\frac{\pi^{(d-1)/2}\Gamma((1+\alpha)/2)}
{\Gamma((d+\alpha)/2)}|h|^{-1-\alpha}.
$$

This follows by polar coordinates and the beta integral. Multiplication by $c_{d,\alpha}=2^{\alpha-1}\alpha\Gamma((d+\alpha)/2)/(\pi^{d/2}\Gamma(1-\alpha/2))$ gives exactly the one-dimensional constant. This proves the bound and transfers (1).

## 5. Deciding whether the limit exists

Even among a uniformly computable family of continuous compactly supported functions on the line, all with purely singular derivative of variation two, existence of the limit can be $\Sigma^0_2$-complete. Here the input is the program index of the following family.

Always prescribe the square positions. Use the blocks $(M_k,M_{k+1}]$ of Section 3. Leave nonsquares fair on even blocks. On odd block $2s+1$, prescribe every digit if the indexed enumerating program lists a new distinct integer at stage $s$, and otherwise leave nonsquares fair. Every digit choice is computable from its position and the index. Infinitely many fair digits remain, and to approximate the distribution function uniformly within $2^{-m}$ one need only keep a prefix containing $m$ fair digits. Each prefix interval carries at most that mass, so interpolation at its endpoints suffices. The functions are therefore uniformly computable in the supremum norm.

The change positions have density zero. If the program enumerates a finite set the limit is zero. If it enumerates an infinite set, the same weighting as in Section 3 gives complete oscillation, since the squares alone have Abel weight tending to zero. Thus existence is equivalent to finiteness of the enumerated set.

For clarity, finiteness is the assertion that there exists a stage after which no new integer appears. Conversely, given $\exists i\,\forall j\,R(a,i,j)$ with decidable $R$, at stage $s$ enumerate the least $i\le s$ passing all tests $j\le s$, using $s+1$ if there is none. The outputs stabilize at the least true witness when one exists and tend to infinity otherwise. This proves completeness on the specified family.
