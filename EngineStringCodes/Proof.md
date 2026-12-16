# The channel count and the loss from one missing dimension

Write $z_i(t)$ for the left derivative trace of string $i$ with the unit sine normalization of [EngineStringPorts](../EngineStringPorts/Proof.md). Use finite complex packets with independent signed-frequency coefficients $a_{i,n}$, $n\ne0$, at $\lambda_{i,n}=\pi n/\ell_i$. The input norm at order $s$ is
$$\sum_{i,n}(1+|\lambda_{i,n}|)^{-2s}|a_{i,n}|^2$$
before taking a square root. Let $Y(t)=Mz(t)$ be the vector of $N$ traces. For $d=2a+b$ faults use the squared observation size
$$\int_{-T/2}^{T/2}\min_{|J|=\max(0,N-d)}\sum_{j\in J}|Y_j(t)|^2\,dt.$$

This is the distance test for two rival packets under the fault model. At each time they may disagree freely on the union of the erased and two corrupted sets, of size at most $d$. Conversely any set of at most $d$ discarded differences can be split into these three sets. With finite channel sets one can choose minimizing subsets measurably by ordered tie breaking. Thus a bound of the squared input norm by a constant times this integral controls the distance between rival packets fitting the same noisy readings. For exact noiseless base data the constructed codes can also be decoded pointwise by trying the allowed bad sets. The lower bounds remain valid when a finite sum of squares of arbitrary linear scalar readings is added to the right side.

## Integer loss levels

For $K\ge1$ an integer, let $q$ denote the rank ceiling in [the statement](README.md), before adding $d$. The [partition result](../EngineStringPorts/Proof.md) gives $q$ disjoint groups whose derivative sums jointly satisfy the estimate at every order $K-1+\varepsilon$. The estimate follows by summing the group estimates. Send these $q$ traces through the rows $(1,j,\ldots,j^{q-1})$, $0\le j<q+d$. Every $q$ rows are invertible because a polynomial of degree below $q$ cannot have $q$ distinct roots unless zero. The least singular value over the finite collection of square survivor matrices is positive. Hence **at each time** the minimum surviving energy is at least a fixed positive multiple of the joint group energy, and integration proves sufficiency even with changing faults.

For necessity discard $d$ fixed coordinates, leaving $h=\max(0,N-d)$ channels. Suppose a set $S$ violates $|S|\le h(1+K(r(S)-1))$. If $r(S)=1$, the strings in $S$ have infinitely many common frequencies. The matrix on these strings has a nonzero kernel and at each common frequency gives a completely invisible packet after dividing by the nonzero derivative multipliers.

Otherwise put $p=r(S)-1\ge1$. Choose a reference string in $S$. By simultaneous pigeonholing of a rational basis of the length ratios modulo one, as in [the arithmetic comparison](../EngineStringPorts/Proof.md), there are arbitrarily large reference frequencies $\omega$ with a frequency $\lambda_i$ of each string satisfying $|\lambda_i-\omega|\le C\omega^{-1/p}$. The argument also works with rational ratios, which become exact after clearing denominators.

Write $u_i$ for the surviving column on string $i$ and $e_i=\lambda_i-\omega$. There is a unit coefficient vector $c$ supported on $S$ with
$$\sum_i c_i e_i^j u_i=0,\qquad 0\le j\le Kp,$$
because there are at most $h(Kp+1)$ scalar equations. Let the packet coefficient be $\omega c_i/d_{i,\lambda_i}$, where the derivative multiplier has size comparable to $\omega$. Its unweighted coefficient norm is comparable to one. On a fixed bounded observation interval the trace has size
$$O(\omega\,\omega^{-(Kp+1)/p})=O(\omega^{1-K-1/p})$$
by Taylor expansion of the exponentials around the common frequency. At order $K-1+\varepsilon$ the input norm is comparable to $\omega^{1-K-\varepsilon}$. Taking $0<\varepsilon<1/p$ contradicts a uniform bound.

If there are $j$ supplementary linear readings, choose $j+1$ such packets with disjoint spectral indices and arbitrarily small observation norms after normalizing their weighted input norms. A linear combination with coefficient norm one kills the readings and keeps weighted norm one. Its norm on the fixed surviving channels is arbitrarily small by the triangle inequality. The minimum over moving sets can only be smaller. The same argument applies to the exactly invisible packets. This proves necessity for arbitrary fixed complex mixing matrices and finite observation times.

## One missing dimension

Take $h=m-1$ surviving channels for $m$ strings. When $p=r(\{1,\dots,m\})-1=0$, exact common frequencies rule out every estimate. For $p\ge1$, use the same simultaneous packets and the homogeneous equation at $j=0$ alone. Since $m>h$ it has a nonzero solution. The resulting trace is $O(\omega^{1-1/p})$. Thus no order below $1/p-1$ works, including with finite supplementary readings.

For the matching bound use $m-1$ differences $z_i-z_1$. All pairwise differences are their linear combinations. The Fourier calculation for two strings gives
$$\sum_{n\ne0} n^2 |a_{i,n}|^2\|n\ell_j/\ell_i\|_{\mathbb R/\mathbb Z}^2
 \le C_{ij}\int_{-T/2}^{T/2}|z_i(t)-z_j(t)|^2dt.$$
This estimate holds even with rationally proportional pairs. The test function $\sin(\ell_i z)\sin(\ell_j z)/(z-\lambda_{i,n})$ has the stated value up to a fixed factor at its selected frequency and vanishes at all others. At a repeated frequency the selected value is zero as well, exactly as required. The bounded Fourier analysis estimate of [the scalar proof](../EngineStringPorts/Proof.md) applies to these individual progressions.

For each $i$, choose $p$ ratios independent over the rationals modulo one. The [Subspace Theorem comparison](../EngineStringPorts/Proof.md) bounds the product of their distances to integers below by $c_\varepsilon |n|^{-1-p\varepsilon}$. Hence at least one distance is at least $c'_\varepsilon |n|^{-1/p-\varepsilon}$. Sum the pair inequalities to get the bound at $1/p-1+\varepsilon$. Applying the same Vandermonde coding to the differences handles moving faults. No exact endpoint assertion is needed.
