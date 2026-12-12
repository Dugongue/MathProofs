# Intrinsic exterior-square vectors from a quartic pencil in odd characteristic

**Research draft.** Fix a finite field $k=\mathbb F_q$ of odd characteristic. Use the [joint short-trace model, §4](ShortTraces.md) on $X=k^h$ with $V=\bigwedge^2 X$, $m=\binom h2$. Thus $A$ is uniform alternating on $V$, $B$ is independently uniform symmetric subject to the four-index relation there, and $\omega$ is an independent uniform alternating three-form on $X$.

**Theorem.** For every fixed $D>0$ there is a deterministic polynomial-time equivariant procedure producing a nonempty list of boundedly many nonzero vectors of $V$, except with probability at most $q^{-Dm}$ for sufficiently large $h$. On failure it declines. Equivariance concerns the full output set. All auxiliary extension elements can be chosen by fixed rules depending on the invariant pencil tests alone.

We use $P(z)=A+zB$. When it is singular over $k(z)$, a small generic kernel already suffices. In the regular case we turn inverse matrices into alternating forms on $X$ with the aid of $\omega$.

## 1. Corank estimates

For each fixed $\delta>0$ the probability that $B$ has corank above $\delta m$ is at most $q^{-Dm}$ for any fixed $D$ and sufficiently large $h$. We give details because of the imposed four-index relations.

Annihilating a specified $s$-space $Y\subset V$ imposes $sm-s(s-1)/2$ independent equations on an unrestricted symmetric form. In the restricted model the loss is the dimension of the intersection of $Y\odot V$ with the span of the four-index relation tensors in $\operatorname{Sym}^2 V$, where $\odot$ denotes symmetric product. For fixed $s$ this intersection has dimension $O_s(h)$.

Indeed give the basis letters distinct weights $2^i$ and pairs their summed weights. Use leading terms of largest weight. Choose an echelon basis of $Y$ with $s$ distinct pivot pairs. The highest-weight part of any vector of $Y\odot V$ is supported on products containing at least one pivot pair. To verify this, extend the echelon basis by the remaining coordinate pairs. Their distinct highest terms form the coordinate basis, so the symmetric products have distinct leading monomials even at equal weight. Those with at least one echelon factor form a basis of $Y\odot V$. Each four-index relation has three terms of equal weight corresponding to the three pairings of four distinct indices. Different four-sets have distinct weights. Thus the highest four-set of a vector in the intersection must have a pivot edge in each pairing. At least three vertices then belong to the set of at most $2s$ indices used in the pivot pairs. Otherwise choose a pairing with neither pair entirely in that set. The number of possible highest four-sets is $O_s(h)$, proving the bound by elimination.

Consequently the expected number of ordered independent $s$-tuples in the kernel of $B$ is at most $q^{O_s(h)}$, summing over at most $q^{ms}$ tuples. A kernel of dimension above $\delta m$ supplies at least $q^{s\delta m-O_s(1)}$ tuples. Take $s$ sufficiently large in terms of $D,\delta$.

We also need that on the regular locus every matrix $P(\lambda)$ over the algebraic closure has corank at most $\delta m$, up to the same exceptional bound. If the corank exceeds $\delta m$ then $\lambda$ is a root of the determinant of multiplicity exceeding $\delta m$, by clearing the nonzero block at $\lambda$. All its conjugates have the same property, so its degree $e$ over $k$ is bounded by $1/\delta$. Fix such a $\lambda$ and condition on $B$. For an independent ordered $s$-tuple over $k_e=\mathbb F_{q^e}$ in this kernel, all $es$ conjugate vectors together must be independent over the algebraic closure. Indeed choose any $z_0$ with $P(z_0)$ invertible. These are independent lists in distinct eigenspaces of $P(z_0)^{-1} B$ with eigenvalues $1/(z_0-\lambda')$ for the conjugates $\lambda'$. The equations thus prescribe the alternating form $A$ on a ground space of dimension $es$ against all vectors, by taking the coordinates of the original $s$ vectors in a ground basis of $k_e$. This coordinate expansion has the same span after extension as the conjugates by the invertible Moore matrix.

There are at most $q^{esm}$ tuples, and the cost of prescribing the alternating form on that many independent ground vectors is $esm-es(es+1)/2$ equations. Hence the expected number of tuples on the regular locus is at most $q^{O_{s,e}(1)}$. A corank exceeding $\delta m$ gives at least $q^{es\delta m-O_{s,e}(1)}$ tuples. Increase $s$ and sum over the bounded set of possible $\lambda$. This proves the claim.

## 2. The singular case

For each fixed $D$ the nullity over $k(z)$ is bounded by a constant except with probability $q^{-Dm}$ for large $h$. Condition on $B$ of rank $R\ge 3m/4$, using §1. Suppose there are at least $2t$ independent rational kernel vectors, where $t$ is a sufficiently large fixed constant. Choose $2t$ polynomial kernel vectors successively, taking at each step the least degree possible outside the rational span of the preceding choices. Write these as $v_i(z)=\sum_{j=0}^{d_i}v_{ij}z^j$.

All coefficients $v_{ij}$ are independent. Suppose otherwise and let $r$ be the largest index occurring in a dependence, with $d=d_r$. Multiply each of the first $r$ polynomial vectors by the scalar polynomial $\sum_j c_{ij} z^{d-j}$ for its coefficients $c_{ij}$ in that dependence, then sum. This combination is outside the span of the first $r-1$ choices and has zero coefficient in degree $d$. Splitting at the gap gives two kernel vectors, since multiplication by the degree-one pencil does not cause overlap. The lower one has degree below $d$, and the upper one after division by $z^{d+1}$ also has degree below $d$. This contradicts the greedy rule.

The vectors $Bv_{ij}$ with $j<d_i$ are likewise independent. In the same argument use $d-1$ in place of $d$ in the multipliers. The coefficient in degree $d-1$ is now killed by $B$, so splitting after degree $d-1$ still separates the equations. Both pieces, with $z^d$ removed from the second, have degree below $d$, again a contradiction.

Use only the first $t$ vectors. The number $k'=\sum_{i\le t}(d_i+1)$ of their coefficients is at most $m/2$ by independence and nondecreasing degrees. They are mutually orthogonal for $B$. Indeed
$$
               (x+z)v_i(x)^{\mathsf t} B v_j(z)=0
$$
by the two kernel equations and the opposite transpose laws of $A$ and $B$. Their $t$ leading coefficients must belong to $\ker B$, giving at most $q^{t(m-R)}$ choices. The other $s=k'-t$ coefficients have independent $B$-images, so choosing them successively with mutual orthogonality costs at most $q^{ms-s(s-1)/2}$ possibilities. The equations prescribe $A$ on every one of the $k'$ independent coefficients, costing $mk'-k'(k'+1)/2$ independent equations. The surplus over the choices is
$$
                tR-k'(t+1)+t(t+1)/2\ \ge\ tm/4-m/2 .
$$
Sum over polynomially many degree lists and take $t$ large enough. This proves the desired bound.

For nonzero generic nullity below $2t$, return the nonzero elements of the specialization at zero of the rational kernel. More precisely, take the values at zero of all vectors of the kernel regular there. A basis matrix written in columns can be normalized to identity on a row minor of least valuation. The remaining entries are regular by minor ratios. Conversely every regular vector has regular coefficients by the identity rows. Hence the specialization has the same dimension as the rational kernel and is intrinsic. The search for a minor is polynomial since the nullity is bounded.

## 3. Alternating inverse matrices on the regular locus

Choose a sufficiently large fixed integer $a$ in terms of $D$. In an extension $E$ of polynomial size exceeding $4m+4a+4$, take nonzero $x_1,\ldots,x_a$ distinct up to sign, with $P(x_i),P(-x_i)$ invertible. This is possible by the determinant degree bound. Use a fixed order on the field and take the first choices, since the rank tests are invariant. Put
$$
                    Q_i=P(x_i)^{-1}+P(-x_i)^{-1}.
$$
These are alternating matrices from $V^*$ to $V$ over $E$ since $P(x)^{\mathsf t}=-P(-x)$.

Use the simultaneous estimates of §1 with $\delta=1/(10a)$. Every nonzero linear combination of the $Q_i$ over $E$ has rank at least $4m/5$. To see this take $z_0$ outside the chosen parameters and the determinant roots and set $T=P(z_0)^{-1}B$. Then
$$
                 P(x)^{-1}=(I+(x-z_0)T)^{-1}P(z_0)^{-1}.
$$
A linear combination gives $f(T)P(z_0)^{-1}$ for a rational function whose denominator is invertible at $T$ and whose numerator is nonzero of degree at most $2a-1$. Indeed the scalar fractions $1/(1+(x-z_0)t)$ have distinct poles. Each geometric eigenspace of $T$ has dimension at most $\delta m$, using $B$ at eigenvalue zero and a pencil value otherwise. Factoring the numerator over the closure and summing the coranks proves the claim.

## 4. Using the cubic traces

View the independent alternating three-form as a map $\omega:X\to V^*$ by evaluation on the first argument. Each
$$
                       K_i=\omega^{\mathsf t} Q_i\omega
$$
is an alternating bilinear form on $X$ over $E$, hence an element of $V^*_E$. We show that some $K_i$ is nonzero outside probability $q^{-Dm}$ with any required margin.

Choose two disjoint groups of $r=\lfloor h/100\rfloor$ basis letters each and write $Z$ for the span of the remaining letters. Condition on all cubic coefficients except triples with one letter from these groups and two in $Z$. For each selected letter the corresponding column of $\omega$ consists of a fixed part and an independent uniform ground vector in $U=(\bigwedge^2 Z)^*$, in the indicated coordinate splitting. Restricting both sides of the $Q_i$ to these coordinates costs at most $2(m-\dim U)$ in rank. Thus each nonzero combination retains rank at least $m/2$ there for large $h$.

Expose the first group. For each letter $j$ in that group consider the $a$ vectors
$$
                  (Q_i\omega_j)|_U,\qquad 1\le i\le a ,
$$
where restriction means as a functional on $U_E$ and $\omega_j$ is its column. The probability that these fail to increase the total $E$-span by $a$ is at most
$$
                       |E|^a q^{-m/2+ar}\ \le\ q^{-m/3}.
$$
Indeed for each nonzero coefficient tuple over $E$, the combination applied to the fresh random part has rank at least $m/2$, and projection modulo the earlier span loses at most $ar$. Equations of rank $u$ over $E$ cost at least $u$ ground conditions on independent uniform ground coordinates by fixing nonpivot coordinates first. The same conditional estimate at every step implies that the probability of at least $r/2$ failures is at most $2^r q^{-mr/6}$.

Otherwise there are at least $ar/2$ independent functionals. If all $K_i$ vanish then every second-group column satisfies their prescribed values, independently across the $r$ columns. This costs at least $ar^2/2$ ground conditions. Since $r^2/m$ stays bounded below, increasing $a$ gives the required exponent. In all estimates use $D+2$ instead of $D$ before summing the exceptions.

Take the first nonzero $K_i$ and apply $P(x_1)^{-1}$ to obtain a nonzero vector of $V_E$. Expand in a fixed ground basis of $E$ and return the first nonzero coefficient vector. All constructions commute with the ground action. The polynomial and rational computations have polynomial cost. For example determinants of the degree-one pencils have degree at most $m$, their pivot ratios have the same degree bound separately in numerator and denominator, and a polynomial-size extension is constructed by enumerating monic polynomials of the required logarithmic degree and testing irreducibility. The first-choice rules use only invariant zero or rank tests. This proves the theorem.

Applied to [the normalized pencil model](ShortTraces.md), the procedure gives a bounded list of exterior-square vectors of the first trace radical. [Recovery from an exterior-square vector](Wedge.md) explains the additional argument needed to use those vectors. $\square$
