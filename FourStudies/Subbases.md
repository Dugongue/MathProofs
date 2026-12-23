# A sharp range of subbasis sizes in a basis without minimal subbases

Fix an integer $h\ge 3$. For a set $D$ of positive integers write $D(x)=|D\cap[1,x]|$. Write $f_D(n)$ for the largest size of a family of representations of $n$ by exactly $h$ distinct members of $D$ with mutually disjoint supports. A subbasis here need only represent every sufficiently large integer using at most $h$ terms, allowing repetitions.

Set $k=h-1$ and, for large $x$, put

$$
F(x)=\left(\frac{\log x}{\log\log x}\right)^k,\qquad
R_\theta(x)=(\log x)^{1-\theta}F(x)^\theta
\quad(0\le\theta\le1).
$$

**Theorem.** There is a single set $A$ of positive integers with the following properties.

1. We have $f_A(n)\gg_h F(n)$ for all sufficiently large $n$. Every subbasis of $A$ remains a basis after any finite deletion.
2. Every subbasis $D\subseteq A$ satisfies

$$
D(x)\gg_h x\frac{\log x}{F(x)}
$$

for all sufficiently large $x$, with the starting point allowed to depend on $D$.

3. For each $\theta\in[0,1]$, among the subsets $D\subseteq A$ satisfying $f_D(n)\gg R_\theta(n)$ for all sufficiently large $n$, the sharp order of the smallest counting function is

$$
x\frac{R_\theta(x)}{F(x)}.
$$

More precisely, every such $D$ satisfies the corresponding lower bound for all large $x$, and a single $D$ for that $\theta$ attains the upper bound for all large $x$. For $\theta<1$ one can require $f_D(n)\ge C R_\theta(n)$ eventually for any prescribed $C>0$, allowing the upper-bound constant to depend on $C$.

In particular the lower bound in part 2 is attained even with an arbitrarily large constant times $\log n$ disjoint representations. The sharpness here concerns the same ambient set $A$ throughout.

## Background and inputs

The logarithmic question in [Erdős problem 870](https://www.erdosproblems.com/870) has negative answers for total counts by Turturean and Koch [1]. Vengrovski [2] proves the stronger negative answer for disjoint counts, including the finite-deletion property in part 1. We use his two finite lemmas, adding tests on successive blocks and retaining a sparse set of special summands during thinning. We detail the input to distinguish the quantitative refinement from the underlying counterexample.

All intervals below refer to integers. For large $x$ let $t(x)$ be the largest nonnegative integer $t$ with $(4t^k+1)^{kt}\le x$, and let

$$
T(x)=t(x)^k,\qquad L(x)=\left\lceil T(x)/2^k\right\rceil,\qquad
w(x)=4h\bigl(h(T(x)+1)+1\bigr).
$$

The logarithm of the defining expression is asymptotic to $k^2 t\log t$, so $L(x)\asymp_h T(x)\asymp_h F(x)$. For $x$ between fixed positive powers of $b$, the functions $F(x),R_\theta(x)$ and $\log x$ are each comparable with their values at $b$.

Use consecutive stages $(a,b,c)$ with $b=a^{60}$, $c=b^{60}$, starting sufficiently large. The next stage is $(b,c,c^{60})$. Write $p=\lfloor a/(100h)\rfloor$, $f=\lfloor b/(100h)\rfloor$ and $m=\lfloor a/(300h)\rfloor$. The following are the parts of [2, Lemmas 2 and 3] we use.

* The stage accepts a list of at most $b^2$ sets $S_i\subseteq[p,b)$ of size at least $L(a)$. It supplies $B\subseteq[f,c)$ and distinct targets $y_i\in[b,b^{55}]$. Some integers in $[b,b^{55}]$, including the targets, are exceptional. For any ambient set containing $B$ and the input sets and agreeing with $B$ on $[b,b^{55}]$, every representation of an exceptional integer by at most $h$ terms uses only terms at least $m$. At $y_i$ it must meet $S_i$. Each exceptional integer has at least $L(a)$ disjoint representations by $h$ distinct terms.
* Every other $n\in[b,c)$ has $h$ centers of sum $n$ whose intervals of radius $w(b)$ lie in $B$. By the box lemma [2, Lemma 2], $n$ has at least $T(b)$ disjoint representations by $h$ distinct members of $B$. There is also a list of at most $b$ subsets of $B$, each of size at least $L(b)$, such that any set meeting all of them contains $h$ distinct summands of $n$ in $B$.

We use two additional facts about the particular choice of $B$ in [2, §§4–5]. We verify them from its explicit intervals.

**Initial segment size.** Uniformly for $b\le x\le c$,

$$
|B\cap[1,x]|\gg_h x.
$$

Indeed, with $U=b^{50}$, $Z=b^{10}$ and $W=b^7$, row zero contains $[f,U]$ apart from holes around positive multiples of $b^4$ of radius $2b$, a window $[Z-16W,Z+16(b+1)W]$, and holes around positive multiples of $b^{16}$ of radius $4Z$. Up to $x\in[b,U]$ the two series of holes remove $O(xb/b^4+xZ/b^{16})$ points, since a hole of spacing $q$ cannot start before $q/2$ and at most $2x/q$ such holes can meet $[1,x]$. The window removes $O(bW)$ only if $x\ge Z/2$. These losses are $o(x)$ uniformly. The retained segment up to $U$ suffices for $U\le x\le 2(Y+16U)$ where $Y=(3328(h-3)+1664)U$. Above this range the final interval $[Y+16U,c)$ suffices.

**Special summands.** There is $H_b\subseteq B$ such that

$$
|H_b\cap[1,x]|\ll_h x/b
\qquad(f\le x\le c).
$$

At $n=y_i$, each $s\in S_i$ extends to a representation by $h$ distinct terms with all remaining terms in $H_b$. These representations are pairwise disjoint as $s$ varies. Every exceptional nontarget has at least $b$ disjoint representations by $h$ distinct elements of $H_b$.

To see this, take the special representations in [2, §5, the interval $I$]. At a target use $s\in S_i$. At other exceptional integers use the $b$ choices $s=Z+16jW$ for $1\le j\le b$. With $r=h-3$ and $M=b^{16}$ the remaining terms are

$$
496U+hsM,\qquad
3328U+(hs+v)M\quad(1\le v\le r),\qquad
1168U+(n-Y)-s-M\sum_{v=0}^{r}(hs+v).
$$

These are the left term, pads and right term in [2, formula (5)]. Their sum with $s$ is $n$. The offsets used are allowed since $s\le 2Z$ and $h(2Z+1)\le b^{12}$. The three ranges are separate, the coefficient intervals $[hs,hs+r]$ are disjoint for distinct $s$, and the right term strictly decreases. Include in $H_b$ the $b$ special nontarget choices and the remaining terms displayed above for all indicated representations, excluding the low input terms at targets. There are at most $b^2(2(h+2)w(b)+1)$ exceptional integers, since the exceptional windows have radius $(h+2)w(b)$. Each contributes at most $hb$ high terms, all at least $U$ for sufficiently large $b$. Thus these high terms number $O_h(b^3 w(b))$, while the $b$ low choices are at least $Z$. The stated uniform estimate follows.

## The extra tests

Order each stage's $B$ increasingly, and divide it into consecutive blocks of $2L(b)$ elements, discarding a final incomplete block for this operation only. Write $l=L(b)$. In each full block choose at most $b$ subsets of size $l$ so that a set hitting all of them must have more than

$$
q=\left\lfloor\frac{\log b}{4\log 4}\right\rfloor
$$

elements in the block. Indeed $q\le l/2$ eventually. A uniformly random $l$-subset avoids any fixed $q$-set with probability

$$
\prod_{j=0}^{q-1}\frac{l-j}{2l-j}\ge 4^{-q}\ge b^{-1/4}.
$$

For $b$ independent choices the probability that some $q$-set hits all of them is at most $2^{2l}\exp(-b^{3/4})<1$. Smaller hitting sets would extend to ones of size $q$. This proves existence.

Start the first stage with no inputs. Pass to the next stage all these extra tests and all the box-lemma lists for ordinary integers in $[b,c)$. There are at most $bc+bc\le c^2$ sets, all in $[f,c)$ of size at least $L(b)$, as required. Define $A$ to be the union of the resulting stage sets $B$. The input sets are contained in $A$. Earlier terms are below $b$, and later ones are above $b^{55}$ for large $b$, so the stage conclusions apply.

## Lower bounds and deletion

The two disjoint packing estimates give $f_A(n)\gg_h F(n)$ since $b\le n<c=a^{3600}$. Let $D\subseteq A$ be any subbasis. For every sufficiently late stage, $D$ meets every outgoing test because each is assigned a target in the next stage and any representation there must meet the test. Thus every full block contains more than $q$ members of $D$. For $b\le x<c$ the initial segment estimate gives $\gg_h x/L(b)$ full blocks below $x$, proving part 2.

If $f_D(n)\gg R_\theta(n)$, take one test per full block. At its target, pairwise disjoint representations must meet that test in different elements. The target lies between $c$ and $c^{55}$, so this forces $\gg R_\theta(b)$ elements per block, proving the lower bound of part 3.

At every sufficiently large ordinary integer the box tests give a representation in $D$ with terms at least $f$. At each large exceptional integer any existing representation in $D$ has terms at least $m$. Both cutoffs tend to infinity. This proves the finite-deletion assertion.

## A subbasis attaining the scale

For $\theta=1$ take $A$ itself. Fix $\theta<1$ and $C>0$. In each sufficiently late stage we will meet every outgoing test in at least

$$
u_b=\lceil K R_\theta(b)\rceil
$$

points for a sufficiently large fixed $K$. Take $K\ge 1000$ and increase it so that $u_b\ge h C R_\theta(n)+h$ for all $b\le n\le b^{3600}$ at large stages. This is possible by comparability on fixed power ranges.

Select elements of $B$ independently with probability $\rho_b=4u_b/L(b)$, which tends to zero. Each test has expected count at least $4u_b$. The Chernoff lower-tail inequality bounds the probability of a count below $u_b$ by $\exp(-9u_b/8)$. There are at most $c^2=b^{120}$ tests. Also, for each integer $f\le x\le c$ the selected count up to $x$ is stochastically bounded by a binomial variable with parameters $x,\rho_b$. The chance of exceeding $2\rho_b x$ is at most $\exp(-\rho_b x/3)$. Summing over all tests and cutoffs gives a quantity tending to zero since $u_b\ge K\log b$ and $\rho_b f/\log b\to\infty$. Fix an outcome satisfying all the bounds. Include $H_b$ as well, and take $D$ to be the union of these selections.

For an ordinary $n\in[b,c)$ repeatedly find a representation by the box tests and remove its $h$ terms. As long as fewer than $u_b$ terms have been removed every test is still met. This gives at least $\lceil u_b/h\rceil$ disjoint representations. An exceptional target uses the previous stage's $u_a$ hits in its input set, extended disjointly by $H_b$. A nontarget exceptional integer uses the $b$ disjoint special representations. These three estimates give $f_D(n)\ge C R_\theta(n)$ eventually.

For the counting bound let $Q(x)=R_\theta(x)/F(x)$. Each stage contributes $O_{h,K}(xQ(b))$ up to any $f\le x\le c$, using the estimate for $H_b$. Given $b\le x<c$, the preceding stage contributes $O_{h,K}(b Q(a))$, and all stages earlier than that lie below $a=b^{1/60}$. The following stage can contribute only if $x\ge\lfloor c/(100h)\rfloor$, when its contribution is $O_{h,K}(xQ(c))$. No later stage contributes. All these bounds sum to $O_{h,K}(xQ(x))$ by comparability and $a=o(b Q(b))$. This proves the theorem.

## References

1. [Erdős problem 870, statement, source history and discussion of the constructions by D. Turturean and B. L. Koch](https://erdosproblems.ai/wiki/problems/additive_bases/E0870).
2. George Vengrovski, [Disjoint representations in additive bases without minimal subbases](https://hexagonmath.org/pdf/2612.06338v1#page=2), December 2026, Lemmas 2 and 3 and Sections 4–5.
