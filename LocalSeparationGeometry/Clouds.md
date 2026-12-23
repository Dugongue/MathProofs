# Opposite answers with the same local geometry

An obstruction to the [critical distance fit](README.md) can be required to have considerable additional structure. The construction below preserves polynomial circuit complexity in both directions up to polynomial changes of budget. It gives unconditional results about local observations and a conditional normal form for the stronger circuit obstruction.

## 1. Statement

Fix any language $f$. There is one language $F$ obtained from it by replacing $n$ bits by $N=64n$ bits. It is in NP if $f$ is in NP, and in P if $f$ is in P. Also $F\in\mathrm P/\mathrm{poly}$ if and only if $f\in\mathrm P/\mathrm{poly}$. Restrict to lengths $n\ge 1$, handling an empty word separately.

At every sufficiently large length with both answers there are disjoint equal-sized sets $X$ of positive and $Y$ of negative words for $F$, each a union of cosets of the same linear subspace of dimension $N/8$, with these properties.

1. Any two distinct words anywhere in $X\cup Y$ have Hamming distance between $N/4$ and $3N/4$.
2. On each individual coset, the uniform law on any at most $N/64$ coordinates is the full uniform law. Thus the two classes are indistinguishable even by adaptive coordinate queries up to that depth.
3. No real polynomial of degree at most $N/64$ is strictly positive on $X$ and strictly negative on $Y$.

The third property follows by averaging every monomial, reducing exponents on Boolean inputs. The second gives identical transcript laws since each branch fixes at most the specified number of bits.

If $f\notin\mathrm P/\mathrm{poly}$, for **every** fixed polynomial circuit budget $s(N)$ and every fixed inverse-polynomial $\varepsilon(N)>0$, infinitely many lengths admit such clouds on which **all** circuits of size at most $s$ have acceptance rates differing by at most $\varepsilon$. Only polynomially many cosets are needed on each side. Consequently at every polynomial rank and scale budget there are infinitely many lengths with such clouds resisting the critical fit, even with the logarithmic denominator loss in the main theorem. Conversely this last conclusion implies $f\notin\mathrm P/\mathrm{poly}$.

The additional hardness is conditional. The unconditional three properties already hold for the lift of a single input bit.

## 2. A uniform projection

Work over the binary field. We first construct a polynomial-time uniform surjective linear map $H$ from $N$ bits to $2n$ bits whose row space has minimum nonzero weight greater than $N/32$. Only $H$ enters the definition of the language.

Put $k=\lceil\log_2(4n)\rceil$ and $t=\lceil 2n/k\rceil$. Pack $2n$ bits with zero padding into the $t$ coefficients of a polynomial over the field of $2^k$ elements. Evaluate at $2t$ distinct elements, possible since $2t\le 2^k$. A nonzero polynomial gives at least $t+1$ nonzero symbols. Encode each symbol linearly by $8k$ bits with minimum distance at least $k$.

Here is an elementary uniform choice of the inner map. Choose the $k$ basis images successively, each outside every ball of radius $k-1$ about the span so far. Such a vector exists since each ball has size at most $2^{8kH_2(1/8)}$, where $H_2$ is binary entropy and $H_2(1/8)<3/4$. Even $2^k$ such balls do not exhaust the cube. Choose the lexicographically first available image. The search is polynomial in $n$ since $k=O(\log n)$. A field presentation can likewise be fixed by trying monic polynomials of degree $k$ and testing for divisors up to half that degree, using existence of finite fields.

The resulting linear encoding uses $16kt\le64n$ bits since $k\le 2n$. Pad the rest with zeros and use the encoding matrix with its $2n$ basis images as rows of $H$. The nonzero weight is at least $k(t+1)>2n$. Define
$$
F(z)=f(\text{first }n\text{ bits of }Hz)
$$
at these lengths and make other lengths negative. The class preservation assertions follow by composition and by taking any linear right inverse of $H$ and setting the last $n$ bits to zero.

## 3. Choosing the clouds independently of the decision rule

Let $W=\ker H$ and take a uniform $N/8$-dimensional subspace $E$ of $W$. Independently choose a uniform linear right inverse $S$ of $H$. We show that one choice works simultaneously for all label pairs $(x,i)$, where $x,i$ are $n$-bit words.

First, no nonzero vector of weight at most $N/64$ belongs to $W^\perp$ by the row distance. For each such vector its functional on $W$ is nonzero, and the probability it vanishes on $E$ is at most $2^{-N/8}$ by choosing a random independent basis in sequence. A union bound costs at most $2^{NH_2(1/64)-N/8}$.

Next consider the subspace $D=E+\operatorname{im} S$. For nonzero secret $a$ and fixed $E$, $Sa$ is uniform on its fiber of $H$, since one may add a uniform linear map into $W$ to any right inverse. For every word outside $W$ the probability it belongs to $D$ is therefore $2^{N/8}/|W|$. For a nonzero word in $W$ the probability it belongs to $D$ is $(2^{N/8}-1)/(|W|-1)$, no larger.

The probability some nonzero word of $D$ has weight below $N/4$ or above $3N/4$ is at most $2^{1+N(H_2(1/4)-1+1/8+1/32)}$. Both bounds tend to zero, since $H_2(1/64)<1/8$ and $H_2(1/4)<27/32$. Fix a choice avoiding both events.

Every projection of $E$ onto at most $N/64$ coordinates is surjective, since a failure gives a nonzero dual word supported there. The same uniformity holds on each coset
$$
S(x,i)+E .
$$
These cosets are disjoint for different pairs, lie inside $D$, and have the constant answer $f(x)$. The difference of two distinct words is a nonzero word of $D$, proving the distance claim. Taking one coset of each answer suffices for the unconditional conclusions. Neither $E$ nor $S$ must be produced by the language decider.

## 4. Simultaneous resistance to small circuits

We give the argument to specify the quantifiers. Its small-sample principle is related to [Lipton and Young, *Simple Strategies for Large Zero-Sum Games with Applications to Complexity Theory*](https://arxiv.org/abs/cs/0205035).

Fix $s$ and $0<\varepsilon\le1$ as in the statement. Use an original-input circuit budget $s'=s+C N^2$ for a sufficiently large absolute constant. At infinitely many lengths there are distributions $\mu_+,\mu_-$ on opposite inputs of $f$ such that every circuit $g$ on $n$ bits of size at most $s'$ satisfies
$$
|\mathbb E_{\mu_+}g-\mathbb E_{\mu_-}g|\le\varepsilon/2.
$$
Indeed if no such pair exists at a nonconstant length, use finite minimax with pairs of opposite words against signed circuit tests. For every distribution on pairs one signed test has expected gap greater than $\varepsilon/2$. Hence a mixture gives gap at least $\varepsilon/2$ for each pair. Negated tests can be implemented by complementing the output. By sampling $O((n+1)/\varepsilon^2)$ tests and thresholding their sum as in the main proof, one obtains a circuit of size polynomial in $s',n,1/\varepsilon$ for the whole length. Constant lengths need only a constant circuit. If only finitely many lengths had the asserted distributions this would put $f$ in $\mathrm P/\mathrm{poly}$.

For each of $m$ distinct labels $i$ draw independent $x_i^+,x_i^-$ according to the two laws. Form $X,Y$ by taking the union of the corresponding whole cosets on the two sides. Labels prevent multiplicity even for repeated original inputs. For a fixed test of size $s$ on $N$ bits the expected gap is at most $\varepsilon/2$ in absolute value. To see this, fix $i$ and a translate $w\in E$ and prepend the affine map $x\mapsto S(x,i)+w$. It uses at most $CN^2$ binary gates. Apply the original bound and average.

The sampled gap is an average of $m$ independent random variables in $[-1,1]$, one per label. There are at most $2^{O((s+1)\log(N+s+2))}$ binary circuits after trivial normalizations, by listing predecessor indices and gate tables. Hoeffding's inequality and the union bound give the claim with
$$
m=\left\lceil C'\frac{(s+1)\log(N+s+2)}{\varepsilon^2}\right\rceil
$$
for a sufficiently large constant $C'$. This is below $2^n$ for all sufficiently large $n$.

Finally, fix polynomial factor budgets and the allowed logarithmic loss $k$. Write $D_0=r+N+1$. Every classifier in Section 3 of the main proof has polynomial circuit size. Take $s$ to dominate that bound and $\varepsilon=1/(2D_0)$. A fit on these two whole clouds with error at most $1/(D_0-k)$ would give an advantage at least $1/D_0$, a contradiction. The converse follows from the exact circuit fit. Thus the geometric restriction on the clouds costs nothing at the level of the nonuniform separation criterion.

In particular one may fix $f$ to be CLIQUE with the requested clique size in the input. The lifted language is still NP-complete by the polynomial-time right inverse. Failure of the critical fit on such structured clouds infinitely often for every polynomial budget is then equivalent to $\mathrm{NP}\not\subseteq\mathrm P/\mathrm{poly}$. Indeed polynomial-size circuits are closed under polynomial-time many-one reductions, by composing with circuits for the reduction and selecting the answer for its output length from polynomially many possibilities. This is sufficient for $\mathrm P\ne\mathrm{NP}$. We have no converse from that uniform separation alone.

The whole clouds are exponentially large. One may sample smaller hard multisets by the main uniform convergence argument, but that sampling need not preserve exact coordinate uniformity.
