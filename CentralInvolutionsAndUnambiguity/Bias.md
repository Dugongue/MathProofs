# A single central test for signed computation

Write $\nu(W)$ for the number of index-24 normal subgroups and $I_W(h)$ for the number containing a central element $h$. Equivalently $I_W(h)=\nu(W/\langle h\rangle)$, by the correspondence theorem. Both counts are in $\#\mathsf P$ by the least-tuple test in [Kernels](Kernels.md).

A promise verifier must meet its path bounds on promised inputs. A promise-SPP language has a GapP function giving one on promised positives and zero on promised negatives. We use differences of two $\#\mathsf P$ counts for GapP. The total version is the usual SPP of [Fenner, Fortnow and Kurtz](https://www.sciencedirect.com/science/article/pii/S0022000005800248).

## A prescribed exceptional pattern

**Theorem 1.** Suppose a unique $k$-bit string $s=s(x)$, $k\ge1$, has first bit zero and its equality indicator $[v=s(x)]$ is uniformly GapP in $(x,v)$. Lengths are polynomially bounded and given by the input format. The hypothesis may hold just on a promise. In polynomial time construct **one** group $W$ from [Kernels](Kernels.md) and $k$ marked central involutions $h_i$. For an index-24 kernel $N$ put $v_i(N)=[h_i\notin N]$. For some known $m\ge1$ the histogram is

$$
 \#\{N:v(N)=v\}=2^m+[v=s]-[v=\bar s].
$$

The bar complements all bits. The total $2^{m+k}$ is known, with an explicit polynomial-time bijection from all $(m+k)$-bit words. Every pattern occurs. The marks are independent even modulo the distinguished involution $z_*$.

**Proof.** For $y$ of first bit zero take a difference of two counts $f(x,y)-g(x,y)=[y=s]-[\bar y=s]$. Represent both by predicates on $m$ bits, padding with forced zeros if needed. Use inputs consisting of the remaining $k-1$ bits of $y$, one tag and an $m$-bit word. At tag zero output $y$ on acceptance of the first predicate and $\bar y$ otherwise. At tag one output $y$ on rejection of the second predicate and $\bar y$ otherwise. Thus $y$ has $2^m+f-g$ preimages and its complement has $2^m-f+g$. Require a tautological final output and keep the pattern wires. The marked construction gives the claimed histogram. If a product of marked elements were $1$ or $z_*$, the corresponding parity would be constant over every pattern, impossible for a nonempty product. The construction uses the verifier for the graph of $s$ and never reads $s$ itself. $\square$

For $a\in\mathbb F_2^k$ write $h(a)=\prod_i h_i^{a_i}$. Every nonzero even-weight $a$ gives exact balance. Every odd-weight $a$ gives

$$
 I_W(h(a))=2^{m+k-1}+(-1)^{a\cdot s}.
$$

This follows by summing the histogram on a hyperplane. Replacing $h(a)$ by $z_*h(a)$ reverses the sign. The coordinate tests recover the whole string.

## Exact promise classifications

**Theorem 2.** Each of the following sign problems is promise-SPP-complete by deterministic polynomial many-one reductions preserving the promise.

1. Compare two index-24 counts promised to differ by exactly one, accepting when the first is larger.
2. Given a group of known count $2^a$ with $a\ge3$ supplied in unary and a central involution, distinguish incidence $2^{a-1}+1$ from $2^{a-1}-1$.
3. Given a marked group as in Theorem 1 with its exceptional histogram, $m$ in unary and an alleged string $u$ of first bit zero, test whether the heavy pattern is $u$.

For hardness the groups can all be finite solvable with a normal 2-subgroup of class at most two and index three. In (2) and (3) they can be given by the construction with tautological output. Structural restrictions are promises.

**Proof.** For (1) the difference $g$ is GapP and promised to be $1$ or $-1$. The same holds in (2) after subtracting the known baseline. The function $\binom{g+1}2$ is GapP and equals the desired bit. For unsigned counts $u,v$,

$$
 \binom{u-v+1}2=\binom u2+u+\binom v2-uv.
$$

A pair of distinct witnesses is counted once by requiring increasing order. This avoids a closure assumption about division. In (3) count witnesses giving $u$ and subtract $2^m$. Since $u$ starts with zero it cannot be the light pattern.

Conversely, for a promised bit $b$ in GapP use $s=(0,1-b)$ in Theorem 1. Equality to $s$ is GapP by cases. Test the second mark in (2) or the pattern $00$ in (3). For (1) use $W/\langle h_2\rangle$ versus a tautological circuit group on $m+1$ bits. Both are explicit and their counts differ by $2b-1$. The second mark is central and quotienting does not affect the outer cyclic quotient. This proves the claims. $\square$

A promise-UP verifier for **either polarity** of one of these universal tests is therefore equivalent to promise-SPP equalling promise-UP. Promise-SPP is closed under complement by $1-g$ and contains promise-UP. Applying hardness separately to a language and its complement gives the two verifiers. In particular such a result implies the total equality $\mathsf{SPP}=\mathsf{UP}=\mathsf{coUP}$. A collapse of total classes alone is not used for a promise converse.

## What is obtained for isomorphism

Let $L$ be GI, ordinary finite-field tensor isomorphism or its special-linear version with determinant one in each named slot. We take [GI in SPP](https://www.sciencedirect.com/science/article/pii/S089054010600023X) unconditionally. For each tensor problem assume its own polynomial-range unique maximum presentation, denoted by $M$. This consists of a polynomial-time predicate and ordered score rows $0,\ldots,h-1$ with polynomial $h$, empty on no inputs, having exactly one word at the highest occupied row on yes inputs. At lower rows multiplicities are unrestricted.

If $c_i$ is the row count, then $\chi_L=1-\prod_i(1-c_i)$ is GapP. Products of polynomially many uniformly given differences are realized by guessing a term per factor, retaining the sign and taking the difference of the two sign counts. Append a distinct bottom sentinel so that a winner always exists. For the resulting counts $d_i$, the indicator that word $w$ wins is

$$
 \sum_i [w\text{ belongs to row }i]\prod_{j>i}(1-d_j).
$$

The top occupied factor kills every lower contribution. This realizes the **whole winner** in Theorem 1 after prefixing zero. No test of optimality is invoked.

The following transfer includes adaptive queries. For a deterministic polynomial-time oracle computation with an SPP oracle, encode a proposed reply string with forced zero padding. Replay the computation. For each query multiply the oracle's GapP indicator or its complement according to the proposed answer. Multiply also by the padding and output checks. Exactly the correct transcript has weight one. Summing over transcripts gives the indicator of any prescribed polynomial-length deterministic output. Multiple named oracles are handled by tags. Thus the full output or the transcript is encoded in a single group, also for adaptive computations combining GI and both assumed tensor languages.

**Exact restricted version.** Fix $L$ and use only the two-bit construction for its decision, with either $h_2$ or $z_*h_2$ named by a flag. Give $x$ and the flag as input so there is no recognition promise. Then

$$
 \text{positive incidence test in UP}
 \iff \text{negative incidence test in UP}
 \iff L\in\mathsf{UP}\cap\mathsf{coUP}.
$$

Indeed the two flags test the two polarities, and conversely a pair of unique verifiers handles either flag. The same equivalence holds on the labelled family for all adaptive deterministic transcripts over $L$ and all odd masks with a reversal flag. In the forward direction include a one-query program. In the reverse direction attach the unique proof for each answer on the guessed path, killing a wrong transcript at its first error. Use a polynomial clock given in unary for a uniform program family. No decoding of construction data from unlabelled groups is presumed.

In particular a missing tensor polarity rules out *either* one-sided certificate on that tensor's flagged family, even with known total population and marks spanning just two dimensions modulo $z_*$. This is a consequence of the equivalence. It does not decide which tensor profiles occur.

