# From short lists to exact multiclass compression

This note gives a sufficient condition for the transfer in [Attias, Hanneke and Ramaswami, Open Problem 3.3](https://arxiv.org/pdf/2410.13012#page=6). In their sequence model the full transfer holds for polynomially many labels at each input. It also holds for certain classes with infinitely many labels at every input. The binary reconstruction may be improper and unstable. The general question for arbitrary classes remains open here.

## 1. A quantitative reduction

Let $\mathcal H\subseteq Y^X$ be nonempty, with $Y\ne\varnothing$. We consider exact realizable compression under zero-one loss. A sample is a finite sequence of examples $(x,h(x))$ for one $h\in\mathcal H$. The encoder sends a sequence of examples from the sample and a string of bits. The length of the sequence plus the number of bits is the cost. A fixed decoder must produce a predictor agreeing with the entire sample.

**Convention.** [Definition 2.1 and footnote 1 of Attias, Hanneke and Ramaswami](https://arxiv.org/pdf/2410.13012#page=4) define inclusion of sequences by inclusion of their underlying sets. Consequently, the transmitted sequence may use repetitions and its own order. The savings below depend on this convention. Any auxiliary bits are charged at their full length.

Write $d$ for the graph dimension, the largest number of distinct inputs $x_i$ with reference labels $y_i$ for which the match patterns $(\mathbf 1[h(x_i)=y_i])_i$ range over the full binary cube. The binary class

$$
\mathcal G=\{(x,y)\mapsto\mathbf 1[h(x)=y]\mid h\in\mathcal H\}
$$

has VC dimension $d$. Indeed, a shattered collection of pairs must have distinct inputs, by the all-ones pattern, and shattering then means exactly graph shattering. Suppose $\mathcal G$ admits a binary scheme of size $k\ge1$. Put $b=\max\{2,k\}$.

Assume an initial encoder can send at most $a$ sample examples and an index in $[M]=\{1,\ldots,M\}$, from which a fixed rule produces lists $L(x)\subseteq Y$ with $|L(x)|\le q$ and $y\in L(x)$ for every sample example $(x,y)$. Here $q,M$ are positive integers. The index and all encoder choices may depend on the full sample. This is the list compression framework used in [Brukhim, Carmon, Dinur, Moran and Yehudayoff](https://arxiv.org/abs/2203.01550), with the index made explicit.

**Theorem 1.** There is an exact multiclass scheme of cost at most

$$
a+2k+2+
\left\lceil\log_b M\right\rceil+
\left\lceil k\log_b q\right\rceil+
\left\lceil\log_2(a+1)\right\rceil+
\left\lceil\log_2(k+1)\right\rceil.
$$

**Proof.** Fix orders for the possible lists, for example by fixing a well-order of $Y$. If the sample contains fewer than $b$ distinct examples, send those examples with a one-bit flag. They give every required prediction. Otherwise send the other flag and a dictionary consisting of $b$ distinct examples of the sample in some order. A subsequent block of $m$ examples drawn with repetition from this dictionary represents $m$ digits in base $b$. The decoder identifies the digits by the positions of their examples in the dictionary.

Send the length of the initial sequence in $\lceil\log_2(a+1)\rceil$ bits, that sequence itself and the index in $\lceil\log_b M\rceil$ dictionary digits. Both parties now have the lists. Form the binary sample consisting, for each $(x,y)$ in the original sample, of

$$
\big((x,z),\mathbf 1[y=z]\big)\qquad (z\in L(x)).
$$

This is realizable by $\mathcal G$. Apply the binary scheme. Let $t$ denote its transmitted sequence length and $u$ its bit length, so $t+u\le k$. Send $t$ in $\lceil\log_2(k+1)\rceil$ bits. For each retained binary example, send the original example $(x,y)$ at that input. Send the ordered tuple of the $t$ ranks of the queried labels $z$ in their respective lists as one integer in $[q^t]$, using $\lceil t\log_b q\rceil$ dictionary digits. Append the $u$ binary side bits unchanged. All lengths except the last are determined by the fixed parameters and the headers. The remaining side bits are exactly the binary side string.

The decoder recovers every retained binary example, including its binary answer, by comparing $y$ with the recovered $z$. It therefore recovers the binary predictor. On every sample input exactly one member of $L(x)$ receives answer one. Output that member whenever unique and use a fixed default otherwise. Malformed messages can also receive a default predictor. The cost is at most the displayed bound since $b\le k+1$ and $t+u\le k$. $\square$

Let $f$ be any finite universal size bound for binary classes at each VC dimension and take $k=\lfloor f(d)\rfloor$. For $d\ge1$ one always has $k\ge d$. Indeed, on $n\ge d$ inputs the class of indicators of sets of size at most $d$ has VC dimension $d$. Its complete labelings require at least $\binom nd$ different messages. A scheme of size at most $d-1$ gives at most $\sum_{i=0}^{d-1}(2n)^i\,2^{d-i}$ messages, which fails for large $n$ at fixed $d$. At $d=0$ all hypotheses coincide and no message is needed.

**Corollary 2.** The desired $O(f(d))$ conclusion holds whenever $a=O(k)$, $M\le b^{O(k)}$ and $q\le b^{O(1)}$. In particular it holds if $\sup_x|\{h(x)\mid h\in\mathcal H\}|$ is polynomially bounded in $1+d$, even if the union of these sets is infinite. For finite $Y$, taking the same list $Y$ everywhere gives cost

$$
O\!\left(k+\frac{k\log |Y|}{\log(2+k)}\right).
$$

For a fixed universal $f$, the existence of list schemes with the three bounds in Corollary 2 for every class is equivalent to the general transfer statement for that $f$. For the reverse implication take singleton lists and encode the side string of a size $O(k)$ scheme by one of $2^{O(k)}$ indices. All constants in an assertion uniform across classes must be uniform in these bounds as well.

## 2. Polynomial constraints with ambiguous labels

Here is a source of small lists. Let $K$ be an algebraically closed field, $V$ a nonempty affine algebraic set over $K$ of dimension $r$, and $\Delta$ the sum of the degrees of its irreducible components. The degree of an irreducible affine set is the degree of its projective closure. Fix a subset $P\subseteq V$. For every $(x,y)$ take a family of polynomial equations in the ambient coordinates, of degrees at most $D\ge1$, and let $A_{x,y}$ be their common zero set in $V$. Suppose

* every $h\in\mathcal H$ has some $\theta\in P$ lying in $A_{x,h(x)}$ for all $x$,
* for all $\theta\in P$ and $x\in X$ there are at most $q$ labels $y$ with $\theta\in A_{x,y}$.

Neither uniqueness of $\theta$ nor uniqueness of the label at $\theta$ is required. There is no restriction on the number of equations attached to an example.

**Theorem 3.** This model admits a list scheme with $a=r$, $M=\Delta D^r$ and list length at most $q$. In particular it admits the $O(f(d))$ transfer whenever $r=O(k)$, $\Delta D^r\le b^{O(k)}$ and $q\le b^{O(1)}$.

**Proof.** For every irreducible component or subvariety $W$ encountered and every example $(x,y)$ with $W\not\subseteq A_{x,y}$, fix one of its equations $p=0$ whose polynomial does not vanish identically on $W$. The choice uses only $W$ and the example. The irreducible components of $W\cap Z(p)$ all have dimension less than $\dim W$, and the sum of their degrees is at most $D\deg W$ by the [affine Bézout inequality of Heintz](https://doi.org/10.1016/0304-3975%2883%2990002-6). An empty intersection contributes zero.

Choose a parameter $\theta\in P$ witnessing the sample, and an irreducible component $W$ of $V$ containing it. Whenever a sample example $(x,y)$ has $W\not\subseteq A_{x,y}$, record that example and pass to an irreducible component of $W\cap Z(p)$ containing $\theta$. Such a component exists because $\theta\in A_{x,y}$. One example may be recorded several times when it imposes several equations. The strictly decreasing dimension allows at most $r$ recorded examples. At termination $W\subseteq A_{x,y}$ for every sample example.

Given the sequence alone, the decoder starts with all components of $V$. For each successive example it discards a current variety already contained in that example's zero set, since the encoder would never record that step there. At any other current variety it performs the fixed cut and keeps all its irreducible components. After $j$ steps the sum of degrees across all surviving choices, even with multiplicity of paths, is at most $\Delta D^j$ by induction. Each nonempty component has degree at least one. Thus the recorded sequence admits at most $\Delta D^r$ possible final choices. An index in a fixed ordering recovers the intended $W$.

Output $L(x)=\{y\mid W\subseteq A_{x,y}\}$. Every member satisfies $\theta\in A_{x,y}$, so the list has length at most $q$. It includes every required label by termination. The decoder needs no knowledge of $\theta$. $\square$

The same bound with $a=r+s$ allows each hypothesis to violate its witnessing constraints at up to $s$ inputs, with one extra index factor $s+1$. Store the exceptional sample examples first, once per exceptional input, and include their number in the index. Use the construction on the other examples and overwrite the exceptional lists with the transmitted singleton labels.

## 3. An infinite alphabet at every input

Let $r\ge2$, set $D=q=r$, and take any nonempty class $\mathcal C\subseteq\{0,\ldots,q-1\}^{T}$ of finite graph dimension $e$. Extend its members to a new symbol $\ast$ by $c(\ast)=0$. An input $(p,t)$ consists of a **nonconstant** complex polynomial of total degree at most $D$ in $r$ variables and a tag $t\in T\cup\{\ast\}$. Consider all functions

$$
h_{\theta,c}(p,t)=p(\theta)+c(t),
\qquad \theta\in\mathbb C^r,\quad c\in\mathcal C.
$$

Every input admits every complex label. Indeed a nonconstant complex polynomial restricts to a nonconstant univariate polynomial on some affine line, hence is surjective. Even a single hypothesis produces arbitrarily many distinct labels on finite samples, by adding distinct constants to the same polynomial. When $\mathcal C$ varies on a tag, a label at that tag need not identify the polynomial value.

The single equation

$$
\prod_{j=0}^{q-1}\big(p(\theta)+j-y\big)=0
$$

has degree at most $qD$ and permits exactly $q$ labels at each parameter and input. Theorem 3 applies with $V=P=\mathbb C^r$ and $M=(qD)^r$. We verify that the graph dimension $d$ satisfies

$$
e+r\lfloor\log_2 D\rfloor\le d\le C\big(e+r\log_2(2qD)\big)
$$

for an absolute constant $C$. Hence $d=\Theta(e+r\log(2+r))$, and Corollary 2 gives size $O(f(d))$ for every universal binary bound $f$.

For the lower bound put $m=\lfloor\log_2 D\rfloor$. Choose $2^m$ distinct complex numbers indexed by binary strings of length $m$. For each bit position use a univariate polynomial of degree at most $2^m-1$ interpolating that bit on the chosen numbers. These are nonconstant. Apply each polynomial separately to each of the $r$ coordinates and use the tag $\ast$ and reference label $1$. The $rm$ matches can be chosen freely by setting the coordinates of $\theta$ to the indexed numbers. For the remaining $e$ matches take tags and reference labels witnessing graph shattering by $\mathcal C$. Use for each of those inputs the same polynomial in the first coordinate, namely the product of the $2^m$ linear factors vanishing on the chosen numbers. Its degree is at most $D$ and it vanishes at every parameter used above. The $e$ additional matches are determined independently by $c$.

For the upper bound, fix $n$ inputs $(p_i,t_i)$ and reference labels $y_i$. The zero pattern of the $nq$ polynomials $p_i+j-y_i$, for $0\le j<q$, specifies at each $i$ either a unique required tag value $j$ or an impossible match. The number of patterns is at most $\binom{r+nqD}{r}$. We give the product argument of [Rónyai, Babai and Ganapathy](https://people.cs.uchicago.edu/~laci/papers/zero.pdf). For each realized set $B$ of nonvanishing polynomials take their product, with the empty product equal to one, and a parameter realizing $B$. Evaluate the products at those parameters, ordering both lists by increasing $|B|$. The matrix is triangular with nonzero diagonal since the product for $B$ can be nonzero at a parameter for $B'$ only if $B\subseteq B'$. The products are linearly independent and have degree at most $nqD$.

With the pattern fixed, the possible matches from the tags are bounded by $\sum_{i=0}^{\min(e,n)}\binom ni$ by the Sauer–Shelah lemma for the binary graph of $\mathcal C$. Repeated tag queries, fixed answers at $\ast$ and impossible matches cannot increase its VC dimension. Thus shattering requires

$$
2^n\le \binom{r+nqD}{r}\sum_{i=0}^{\min(e,n)}\binom ni .
$$

If $n\ge r+e$, taking natural logarithms gives

$$
n\ln2\le r\ln(2qD)+(r+e)\ln\!\left(\frac{2\exp(1)n}{r+e}\right).
$$

Here we used the binomial bounds separately and the binary entropy bound $\ln 2$ to combine the terms in $r$ and $e$, with zero terms omitted. Since $\ln(2\exp(1)u)\le u(\ln2)/2$ for all sufficiently large $u$, the asserted estimate follows by taking $u=n/(r+e)$. The case $n<r+e$ is immediate.

The reduction is existential. It supplies a finite message bound without requiring any effective representation of the field, the equations or the initial binary decoder.
