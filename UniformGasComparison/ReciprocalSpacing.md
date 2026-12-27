# Weak stationary profiles require collapsing reciprocal spacing

Take the hypotheses of [Periodic intensity](PeriodicIntensity.md) with $f=u^3$ of mean one and $v-\alpha u$ constant. Here $C=C_{\rm LO}$, $U=-e_{\rm UEG}$ and $\alpha=4C/3$. Write $k_*^2=12\pi/\alpha$ and measure frequencies in radians per length. Let $\lambda$ be the shortest nonzero reciprocal lattice length divided by $k_*$, including frequencies with zero coefficient.

**Theorem.** For every $\eta>0$ there is a $\delta(\eta)>0$ such that
$$
\lambda\ge\eta,\qquad d=1-\langle u\rangle<\delta(\eta)
\quad\Longrightarrow\quad u=1,\qquad C=U .
$$
Here brackets denote period averages. This strengthens [the first-shell exclusion](FirstShellExclusion.md) in the microscopic setting, allowing shorter inactive reciprocal vectors subject only to a fixed spacing bound. The period lattices and the conditional laws may vary. The configurations themselves need not be periodic.

The proof uses the strict single-mode gap of [Phase and strain](PhaseStrain.md) and a finite-dimensional argument for modes whose amplitudes vanish at different rates. It is informal.

## An exact identity and a one-sided spectral bound

Assume a sequence of nonconstant profiles has $\lambda\ge\eta$ and $d\downarrow0$. Write $w=u-1$ and $\epsilon=\sqrt d$. The earlier periodic comparison gives
$$
\langle u^4\rangle+2\langle u\rangle=3U/C\le3.
$$
Since $\langle u^4\rangle\ge1$, passage to the limit forces $C=U$. These are fixed universal constants, so equality holds for every member. Consequently
$$
2\langle w^3\rangle+\langle w^4\rangle=0,\qquad
Lw=w^2+w^3/3=:b,\qquad
L_k=s_k-1,\quad s_k=|k|^2/k_*^2 .
$$
The first identity uses $\langle u^3\rangle=1$ and the second is the periodic force equation. The phase test now gives, for every active nonzero mode,
$$
s_k-1\ge c\min(|f_k|,t_0)^2>0,\qquad f_k=3s_k w_k. \tag{1}
$$
Thus all active detunings have one sign. We will need strict control at order $\epsilon^2$ on just one leading mode.

## Separating the finite group of near frequencies

We have $\sum_k |w_k|^2\le 2d$ and $\sum_k s_k|w_k|^2=d$ by $\langle u^2\rangle\le1$ and the equation tested against $w$. In rescaled frequency space, separation by $\eta$ gives a uniform bound on $\sum_k(1+s_k)^{-5/3}$ by packing on dyadic shells. As in [Stationary spectrum](StationarySpectrum.md), Hölder and Hausdorff–Young give $\|w\|_5=O(\epsilon)$, hence $\|b_k\|_{\ell^{5/2}}=O(\epsilon^2)$. The norms use cell probability measure.

Extract a subsequence fixing the number and labels of all frequencies with $s_k\le4$ and their limits after rescaling. Include both signs. Let $S$ consist of the labels with $s_k\to1$. Off $S$ the multipliers $1/(s_k-1)$ are bounded in $\ell^{5/3}$ uniformly, so $\sum_{k\notin S}|w_k|=O(\epsilon^2)$. Decompose
$$
w=\epsilon Y+\epsilon^2 Z,\qquad
\operatorname{supp}\widehat Y\subset S,\quad \widehat Z|_S=0.
$$
Both functions are uniformly bounded by the absolute coefficient sums. The zero mode of $b$ is $d$, so $\langle Y^2\rangle\to1$ and $S$ is nonempty.

Use the real orthonormal basis $\sqrt2\cos(k\cdot x),\sqrt2\sin(k\cdot x)$ for one representative of each pair in $S$. Write $y_i$ for the coordinates of $Y$ and $l_i=s_k-1$ for their respective multipliers. Passing to a subsequence fixes all zero-sum triple relations on $S$, so that $P(y)=\langle Y^3\rangle$ is a single real cubic polynomial independent of the sequence index. Replace negative $l_i$ by zero since the corresponding coordinates vanish by (1). Hence all $l_i\ge0$ and $l_i\to0$.

Define
$$
D_i=l_i y_i^2/\epsilon^2,\qquad D=\sum_i D_i.
$$
Each $D_i$ stays bounded. Indeed
$$
\langle w Lw\rangle=-\langle w^4\rangle/6
=\epsilon^4 D+\epsilon^2\langle Z b\rangle ,
$$
and $b=O(\epsilon^2)$ uniformly. Pass to limits of $y_i,D_i$, writing them as $y_i^*,D_i^*$. At least one $y_i^*$ is nonzero. For such an index $|w_k|\ge\epsilon |y_i|/\sqrt 2$, so (1) implies $D_i^*>0$.

## Two relations for the same cubic

The preceding energy identity gives
$$
D=-\tfrac16\langle Y^4\rangle-\langle ZY^2\rangle+O(\epsilon).
$$
Expanding the exact cubic and quartic identity and dividing by $\epsilon^4$ therefore gives
$$
P(y)=3\epsilon D+O(\epsilon^2). \tag{2}
$$
On the other hand, projection of $Lw=b$ onto the $i$th real basis function gives
$$
\partial_i P(y)=3l_i y_i/\epsilon+O(\epsilon). \tag{3}
$$
Directly dividing by $y_i$ here would lose control of the vanishing modes.

## A finite-dimensional contradiction

Form the semialgebraic set of $(\epsilon,y,l,(D_i)_i)$ with $\epsilon>0$, $l_i\ge0$, $\epsilon^2 D_i=l_i y_i^2$ and
$$
|P(y)-3\epsilon\sum_i D_i|\le M\epsilon^2,\qquad
|\epsilon\partial_i P(y)-3l_i y_i|\le M\epsilon^2.
$$
A fixed sufficiently large $M$ works along the sequence by (2) and (3). Thus $(0,y^*,0,(D_i^*)_i)$ is in its closure. By the [semialgebraic curve selection lemma](https://arxiv.org/abs/2504.03348), there is a real analytic arc reaching this point at parameter zero and lying in the set for small positive parameters $t$. Only the finite system above needs to hold on this arc. No analytic dependence of the profiles or their lattices is presumed.

Let $a>0$ be the order of vanishing of $\epsilon(t)$. For each $y_i$ not identically zero let $b_i\ge0$ be its order, taking $b_i=0$ for a nonzero limit. Identically zero coordinates contribute nothing and are omitted. Differentiating $P(y(t))$ by its leading term from (2) yields
$$
\lim_{t\downarrow0}\frac{t}{3\epsilon}\frac{d}{dt}P(y(t))
=a\sum_i D_i^* .
$$
Indeed $P(y(t))/\epsilon(t)\to3\sum D_i^*>0$ and both functions are analytic at zero. By the chain rule and the second inequality of the system the same limit equals
$$
\lim_{t\downarrow0}\sum_i D_i(t)\frac{t y_i'(t)}{y_i(t)}
=\sum_i b_i D_i^*,
$$
since the errors are bounded by a constant times $\sum_i|t y_i'(t)|\to0$. For every $D_i^*>0$ the order of $l_i$ is strictly positive and finite. The identity $\epsilon^2 D_i=l_i y_i^2$ then gives $2a=\operatorname{ord}_0(l_i)+2b_i$, so $b_i<a$. This contradicts the two limits and proves the theorem.

This reasoning does not control an unbounded number of near frequencies as reciprocal spacing tends to zero. It also leaves open large contrast and profiles without the force equation.
