# A family with exponential Ramsey growth under iterated palette constructions

For even $s\ge4$ define a triple system $H_s$ on $a,b$ and $x_i,z_i$ for $i$ modulo $s$. Its triples are

$$
abz_i,\qquad az_ix_i,\qquad z_ix_ix_{i+1}.
$$

All edges are connected by steps sharing two vertices. Yet in the displayed order of the three families, each triple adds at least two previously unused pairs. In particular any nonempty subfamily of $e$ triples covers at least $2e+1$ pairs.

We classify the palettes avoiding $H_s$, deduce its uniform Turán density, and obtain an exponential Ramsey bound even for arbitrary iterations of such palettes. The question of [Conlon, Fox, Gunby, He, Mubayi, Suk and Verstraëte, Conjecture 4.3](https://arxiv.org/pdf/2404.02021) concerns unrestricted hosts. We leave that question open.

## Exact palette criterion

A palette is a set of allowed words $(p,q,r)$ on a finite alphabet. A realization orders the vertices and labels each unordered pair. An edge $u<v<w$ requires the word of labels on $uv,uw,vw$ in that order to be allowed. Extra allowed edges need not be included. Let $P,Q,R$ be the sets of letters occurring in the respective positions.

**Theorem.** The palette admits no realization of $H_s$ if and only if $P,Q,R$ are pairwise disjoint.

Suppose first that the sets are disjoint. The label on any pair in an edge determines its two ranks within that edge. The order of the vertices assigns each rank to the appropriate endpoint. Thus $a,b$ have constant respective ranks $A,B$ in all $abz_i$, and all $z_i$ have the remaining rank $C$ there. By the shared pair $az_i$, the vertex $x_i$ has rank $B$ in $az_ix_i$. By the shared pair $z_ix_i$, the ranks of $x_i,x_{i+1}$ in the last triple are $B,A$. This requires the same strict comparison all the way around the cycle, which is impossible.

Conversely, if a letter $r$ occurs in both $R$ and $Q$, choose a word $(p,q,r)$. Order $a,b$, then all the $x_i$, then all the $z_i$. Use this word on both of the first two families. If $x_{i+1}<x_i$, use it again on the last triple. Otherwise use a word with $r$ in the middle position. This respects the only previously assigned pair $x_i z_i$. Reversing the order and interchanging the first and last positions deals with $P\cap Q$.

Finally take words $T=(p,q,r)$ and $U=(u,v,p)$ witnessing $P\cap R\ne\varnothing$. Use the following order of blocks, with arbitrary internal orders.

$$
X_{\rm even}<a<Z_{\rm odd}<X_{\rm odd}<Z_{\rm even}<b .
$$

Here $X$ and $Z$ denote the indexed vertices of the corresponding letter. Use $T$ on $az_ib$ in increasing order. For even $i$ use $U$ on $x_i a z_i$ and $x_i x_{i+1}z_i$. The two overlaps require $p$ on $az_i$ and $v$ on $x_i z_i$. For odd $i$ use $T$ on $az_ix_i$ and $x_{i+1}z_ix_i$, respecting $p$ on $az_i$ and $r$ on $z_ix_i$. All assignments agree, proving the theorem.

By [Lamaison’s palette theorem](https://arxiv.org/abs/2408.09643), the uniform Turán density is the supremum of the densities of avoiding palettes. For an alphabet of size $k$ each such palette has at most $|P||Q||R|\le k^3/27$ words. One word on three distinct letters attains equality. Thus $\pi_u(H_s)=1/27$.

## Iteration with unequal parts

Start with singletons. At each step order any number of nonempty previously constructed parts, label their pairs by any palette avoiding $H_s$, and add arbitrary triples across three distinct parts whose indices form allowed words. Keep the internal edges. No edge meets exactly two parts. Palettes, labels and arities may vary freely from node to node.

All resulting triple systems are $H_s$-free. Indeed a copy meeting multiple parts must be entirely transversal on its edges by connectivity through shared pairs. Projection to part indices would then realize $H_s$ by ordering vertices within each part arbitrarily and pulling back the labels between parts. Further edge deletions are harmless.

**Theorem.** The maximum order of such a system with independence number less than $n$ is $2^{\Theta(n)}$.

For the upper bound let $t$ be the independence number. We prove by induction that the order is at most $64^t$. Ignore unary steps. Colour pairs of parts according to whether their label belongs to $Q$. Every monochromatic clique of parts has an independent transversal, by the criterion. Thus there are at most $4^t$ parts by the usual two-colour graph Ramsey bound $R(t+1,t+1)\le\binom{2t}{t}$. Also independent sets in any two parts can be combined. Therefore each part has independence number at most $t-1$, and all but at most one have independence number at most $t/2$. For $t\ge2$ induction gives the upper bound

$$
64^{t-1}+4^t64^{t/2}\le64^t .
$$

For the lower bound use a single step on $N$ singletons with one allowed word on three distinct letters. Label pairs independently and uniformly, taking all allowed triples. Within any $n$ vertices choose three disjoint groups of size $m=\lfloor n/3\rfloor$. Index each group modulo $m$ and take triples with indices $i,j,i+j$ in the respective groups. These $m^2$ trials use disjoint sets of pairs. Hence the probability of any independent $n$-set is at most

$$
N^n(26/27)^{m^2},
$$

which is below one for $N=\lfloor 2^{cn}\rfloor$ with $c>0$ sufficiently small and $n$ large.

## Unrestricted comparison

For fixed even $s$ we obtain

$$
2^{\Omega(n)}\le r(H_s,K_n^{(3)})\le 2^{O_s(n\log n)}.
$$

The lower bound was just proved. For the upper bound use the classical bound for the link of a triangle recalled in [Conlon et al., Section 1](https://arxiv.org/pdf/2404.02021). This triple system has one apex and three other vertices, with all edges consisting of the apex and two others. Map all $z_i$ to the apex and map $a$, the even $x_i$ together with $b$, and the odd $x_i$ to the three other vertices respectively. This embeds $H_s$ in a fixed blow-up.

To see why cloning preserves the upper bound, suppose every $M$-set contains a copy of a given $h$-vertex system in a host of order $L$ with no independent $n$-set, where $M$ is its Ramsey threshold. Double counting gives at least $\binom Lh/\binom Mh\ge (L/M)^h$ labelled embeddings. For $L>M^h$ two agree off the vertex to be cloned, giving the desired enlargement. Iterating a fixed number of times costs only a fixed power. The logarithmic factor in the unrestricted upper exponent remains.
