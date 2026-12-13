# How much can a single checksum bit change?

Use the class and parameters from the [setup](Setup.md). For sufficiently large $d$, there is a common map $G$ consisting of the last $h-1$ coordinates of a single extension-field evaluation, in the power basis with the constant coefficient first. Keep those coordinates fixed.

For each $1\le m<N$, a family of $2^m$ choices for the missing coordinate gives rank-$h$ linear fingerprints injective on the whole class. One choice lets the zero-address bit be read without ANDs. The family realizes **every labeling of the same list of $m$ occupied fingerprints** at that address.

For an AND budget $q\ge0$ put

$$
D(q,h)=q^2+2q(h+1)+h+1.
$$

The fraction of choices admitting a predictor with at most $q$ ANDs on the list is at most $2^{D(q,h)-m}$. Taking $m=D(q,h)+h$ works for every fixed polynomial budget $q=q(d)$ for all sufficiently large $d$. In particular $q=h$ gives a list requiring more than $h$ products. This is a **modified fingerprint** result. It leaves the corresponding question for a single unmodified evaluation open.

## The common projection

For $a$ of degree $h$ in $\mathbb F_{2^h}$ put

$$
E_a(x)=P_x(a,a^2,a^4,\ldots,a^{2^{d-1}}).
$$

Denote the all-one table by $\mathbf 1$. Choose $a$ so that for all $x,y\in S_d$ and $e\in\mathbb F_2$,

$$
E_a(x+y+e\mathbf 1)=0\quad\Longrightarrow\quad x+y=e\mathbf 1.
$$

Every excluded nonzero table gives a nonzero univariate polynomial of degree less than $N$, so at most $2^{2L+1}N$ elements are excluded. At most $h2^{h/2}$ elements lie in proper subfields. Their sum is less than $2^h$.

Drop the coefficient of $1$ from $E_a$ to obtain $G$. Two valid tables with the same $G$ differ by zero or $\mathbf 1$. Hence for any linear form $\lambda$ with $\lambda(\mathbf 1)=1$, the map

$$
H_\lambda(x)=(\lambda(x),Gx)
$$

is injective on $S_d$ and has rank $h$, since $G$ has rank $h-1$ and kills $\mathbf 1$.

## Encoding arbitrary labels

Take the first $m$ nonzero addresses in binary order. Write $e_j$ for the point indicator at address $j$. For each mask $w\in\mathbb F_2^m$ set

$$
\lambda_w(x)=x_0+\sum_{j=1}^m w_j(x_j+x_0).
$$

At the zero mask the first fingerprint bit gives $x_0$ on the whole class. For any mask the table $x^{(j)}=e_j+w_j\mathbf 1$ belongs to $S_d$. A product of $d$ literals computes the point indicator and one addition complements it, using at most $2d$ gates. We have

$$
H_{\lambda_w}(x^{(j)})=(0,Ge_j),\qquad x^{(j)}_0=w_j.
$$

The list is independent of the mask. Its points are distinct by the common projection property. More generally the label at any fixed address $i$ is $w_j+[i=j]$. Only $m+1$ different label vectors occur as $i$ varies.

## Counting and scope

Each input of AND gate $j$, numbered from one, is an affine form in the $h$ inputs and $j-1$ earlier gate values. There are at most $2^{2(h+j)}$ choices for the pair. There are at most $2^{h+q+1}$ final affine forms. Padding unused gates gives at most $2^{D(q,h)}$ circuits in this representation. Comparing with the $2^m$ possible labelings proves the bound. A union bound gives simultaneous hardness at all addresses with failure probability at most $(m+1)2^{D(q,h)-m}$. The same proof works for coordinatewise products starting from the affine span, since each such product is one AND.

For a deterministic specification one may take the first irreducible modulus with the common projection property and the first mask avoiding every circuit in this count, when the failure bound is below one. This is a finite search. No polynomial-time construction of that mask is claimed.

By [gate elimination](Setup.md), hardness above $q$ at a single address forces the addressed checker to use at least $N-h+q$ ANDs. With $q=h+1$ the bound exceeds $N$. The hypothesis on mask length matters. For each fixed polynomial $m(d)$, its bits can be supplied as advice and its linear form evaluated on a short circuit description in polynomial time by computing $m+1$ Boolean values. The [conditional polynomial upper bound](Setup.md) therefore still applies, with an exponent that can depend on the growth of $m$. Increasing that exponent to defeat each fixed budget changes the family. It does not yield a superpolynomial gap for one family with polynomial advice.

Computing a checksum from an expanded table costs no ANDs, while its description can store many independent labels. For the original single evaluation the modulus has only $h+1$ binary coefficients. The arbitrary mask in this construction is an extra resource.

For the counting method see Boyar, Peralta and Pochuev, [On the multiplicative complexity of Boolean functions](https://www.sciencedirect.com/science/article/pii/S0304397599001826).
