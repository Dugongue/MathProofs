# Ordinary Shannon capacity on prime Cayley graphs

A uniform approximation theorem for a restricted class of graphs would suffice for all finite graphs. The class consists of **prime Cayley graphs on alternating groups**, of diameter two, whose complements have diameter three. Here prime means having no nontrivial module in the sense of modular decomposition. Even the groups for all queries of a given accuracy can be taken to be the same. We also compare all finite block lengths with arbitrary auxiliary channels.

All graphs are finite, simple and nonempty. Write $`G^m`$ for the strong power and $`\Theta(G)=\lim_m\alpha(G^m)^{1/m}`$ for Shannon capacity. This limit exists by concatenation. Two letters are distinguishable if they are distinct and nonadjacent. Words are distinguishable if some coordinate distinguishes them. A map preserving distinguishable pairs sends codes injectively to codes, also in strong products with the identity on an arbitrary other graph.

The use of fixed compositions is classical. See [Vrana on probabilistic refinements](https://arxiv.org/abs/1903.01857) and the earlier [discussion of type-class padding](https://www.gokhanmergen.com/agentic-information-theory/problems/shannon-capacity-computability.html). The issue here is imposing the group, both diameters and primeness while retaining quantitative bounds in products.

## A simultaneous approximation theorem

Let $`G`$ be noncomplete with $`N`$ vertices. Choose an integer $`b\ge1`$ and put
```math
 k=b+3N,\qquad Q=(4\sqrt{k})^{N-1},\qquad R=N^{3N+1}.
```
There is an explicit family $`\mathcal H_b`$ of at most $`\binom{b+N-1}{N-1}`$ graphs of the stated class on the alternating group $`A_{k+1}`$. For every auxiliary graph $`B`$ and every $`m\ge1`$,
```math
 \frac{\alpha(G^{mb}\boxtimes B)}{(mb+1)^{N-1}Q^m}
 \ \le\ \max_{H\in\mathcal H_b}\alpha(H^m\boxtimes B)
 \ \le\ R^m\alpha(G^{mb}\boxtimes B).
 \tag{1}
```
In particular for every graph $`F`$ the same family satisfies
```math
 \frac{\Theta(G^b\boxtimes F)}{Q}
 \ \le\ \max_{H\in\mathcal H_b}\Theta(H\boxtimes F)
 \ \le\ R\Theta(G^b\boxtimes F).
 \tag{2}
```
Indeed take $`B=F^m`$ in (1) and pass to $`m`$-th roots. A finite maximum commutes with these limits. The maximizing graph may depend on the auxiliary channel. No multiplicativity of capacity on unrelated factors is required.

## The group construction

A composition $`t=(t_a)_{a\in V(G)}`$ of $`k`$ specifies the multiplicities of the letters in a word. Use all $`t`$ with each $`t_a\ge3`$, giving the stated count by subtracting three from each entry. Fix distinguishable letters $`u,v`$ of $`G`$. Choose a word $`w`$ of composition $`t`$ with $`w_1=u,w_2=v`$. Let $`K=A_k`$ fix the last position in $`L=A_{k+1}`$ and let permutations act by $`(\sigma w)_i=w_{\sigma^{-1}i}`$. Put
```math
 D=\{d\in K:w\text{ and }dw\text{ are distinguishable}\},\qquad
 g=(1\ 2)(k\ k+1).
```
Define $`H=H_t`$ by making its **complement** the undirected Cayley graph with edges $`\{\sigma,\sigma s\}`$ for $`s\in D\cup\{g\}`$. The set is inverse closed and omits the identity. The graph $`H`$ itself is Cayley.

Two comparisons will be useful.

* The words of type $`t`$ in $`G^k`$ map into $`H`$ by choosing representatives in $`K`$ that send $`w`$ to these words. Such permutations exist because a transposition of equal letters in $`w`$ can correct parity. The definition of $`D`$ makes this an induced embedding.
* In the other direction, fix any letter $`x`$ and send $`\sigma`$ to $`\sigma(w,x)`$ in $`G^{k+1}`$. This preserves distinguishability by the definition of $`D`$ and because $`g`$ interchanges positions one and two. In particular any code in $`H^m\boxtimes B`$ gives one in $`G^{m(k+1)}\boxtimes B`$. Grouping the image by the $`m(3N+1)`$ extra letters proves the upper bound of (1).

## Both diameters and primeness

Write $`J=\overline H`$. Within each left coset of $`K`$, any two vertices have at least three common $`J`$-neighbors. In fact for $`\sigma,\tau`$ in that coset choose distinct positions $`i,j`$ of the respective words $`\sigma(w,x),\tau(w,x)`$ both carrying $`u`$, avoiding the common last-letter position $`\sigma(k+1)`$. This is possible since $`t_u\ge2`$. Require a new permutation in the same coset to send two specified distinct occurrences of $`v`$ to $`i,j`$ respectively. There are $`(k-2)!/2\ge3`$ such even permutations. Each gives a common neighbor.

Every element $`\pi\in L\setminus K`$ belongs to $`DgD`$. To see this set $`i=\pi^{-1}(k+1)`$ and choose $`d\in K`$ with $`d(i)=k`$. Impose two more assignments $`d(j)=a`$ and $`d(l)=c`$ with
```math
 w_j=u,\qquad w_a=v,\qquad w_{\pi(l)}=u,\qquad w_{g(c)}=v .
```
Choose $`j\ne i`$ and $`a\ne k`$ first. We can still take $`l\notin\{i,j\}`$ since only the two domain positions $`j,k+1`$ could account for occurrences of $`u`$ lost from the first $`k`$ positions under $`\pi`$. Similarly choose $`c\notin\{k,a\}`$ since $`g(k)=k+1`$ and at most two occurrences of $`v`$ are lost. Here each required letter occurs at least three times. The partial assignment extends to an even permutation since $`k-3\ge2`$. Then $`d\in D`$ and $`\pi d^{-1}g`$ fixes $`k+1`$ and carries $`g(c)`$ to $`\pi(l)`$, so also belongs to $`D`$. This proves the factorization.

Thus $`J`$ has diameter at most three. From the identity only $`g`$, $`Dg`$ and $`gD`$ can be reached outside $`K`$ in at most two steps. Their total size is smaller than $`k|K|`$, proving exact diameter three. In $`H`$ every vertex has degree at least $`|L|-1-|K|>|L|/2`$. This gives diameter two since $`H`$ is not complete.

A module is a set $`M`$ such that every vertex outside $`M`$ is adjacent to either all of $`M`$ or none of it. Check primeness in $`J`$, which has the same modules as $`H`$. Each vertex has exactly one edge leaving its coset, given by right multiplication by $`g`$. These edges are a matching. Thus a module contained in one coset has at most one vertex. Suppose $`M`$ meets more than one coset and let $`C`$ be one that it meets. Fix $`y\in M\setminus C`$. Any vertex in $`C\setminus M`$ adjacent to $`M\cap C`$ must be the unique external neighbor of $`y`$. Deleting at most that one vertex leaves the graph on $`C`$ connected by the common-neighbor bound. Consequently $`C\setminus M`$ has size at most one. Size one is impossible because that vertex would have to see all of $`C\cap M`$ by connectivity and the module condition, while $`D`$ omits a nonidentity even permutation fixing $`w`$. Thus $`M`$ is a union of cosets. If proper, connectivity gives an edge entering $`M`$, but its external endpoint sees only one vertex of $`M`$. This contradiction proves primeness.

## Extracting blocks of one type

In a largest code for $`G^{mb}\boxtimes B`$ retain the most frequent composition of the $`G`$-word, losing a factor at most $`(mb+1)^{N-1}`$. Denote the letter counts by $`n_a`$. Choose integers $`t_a\ge\max(3,\lceil n_a/m\rceil)`$ summing to $`k`$. This is possible since the sum of the lower bounds is at most $`b+3N`$. Append the same letters in all words so the total counts become $`mt_a`$.

After a common uniform permutation of these $`mk`$ positions, each individual word has probability at least $`Q^{-m}`$ of having composition $`t`$ in every one of its $`m`$ consecutive blocks. Indeed take independent letters with probabilities $`t_a/k`$ and condition on totals $`mt_a`$. This gives exactly the uniform permutation distribution. The desired block event already implies these totals, so conditioning only increases its probability.

For one block, expose the counts successively for the first $`N-1`$ letters, conditioning each time on the preceding prescribed counts. Each next count is binomial with integer mean $`t_a`$ and variance at most $`k/4`$. The mean is a mode by the ratio of successive probabilities. By Chebyshev's inequality at least $`3/4`$ of the mass lies within $`\sqrt{k}`$ of the mean, on at most $`2\sqrt{k}+1`$ integer values. Thus the mode has probability at least $`1/(4\sqrt{k})`$. Multiplication proves the asserted probability bound.

Some common permutation therefore retains at least the claimed fraction of the code. The auxiliary entries have not been changed. Embed the retained blocks in $`H_t`$ by the first comparison, proving (1).

## Consequences for approximation

Taking $`F`$ to be a singleton and writing $`M_b=\max_{H\in\mathcal H_b}\Theta(H)`$ gives
```math
 (M_b/R)^{1/b}\le\Theta(G)\le(QM_b)^{1/b}.
```
The ratio of the bounds is $`(QR)^{1/b}`$, tending effectively to one for fixed $`N`$. Since $`\Theta(G)\le N`$, absolute precision follows as well. Complete graphs have capacity one. Hence uniform computability of ordinary finite graph capacity is equivalent to uniform computability for the stated prime Cayley graphs alone, even if one requires the alternating group degree to exceed any prescribed fixed cutoff. The queries at any chosen precision can all be specified in advance.

The same assertion holds for **uniform constant-factor approximation**, with any given factor greater than one. If one can return a value within factor $`C`$ on the Cayley class, the ratio above increases only by $`C^{2/b}`$ using the two-sided convention. More generally, factors $`C(k)`$ suffice whenever $`C(k)^{1/k}`$ tends effectively to one in the alternating group degree. The construction changes the group as precision increases. It does not infer that a single fixed graph has noncomputable capacity.
