# Two unrestricted late bases in an online matroid array

Let $M$ have rank $n=2m$ with flats $F_0\subset\cdots\subset F_m$ of ranks $2j$ at indices $j$. Each incoming basis is to be permuted irrevocably into one row of an array so that every column ends as a basis. Grades are $F_j\setminus F_{j-1}$.

**Theorem.** Suppose the first $n-2$ bases arrive in pairs $r=1,\ldots,m-1$, each basis having two entries per grade. For $j>r$ require that the two grade-$j$ sets of pair $r$ span the same flat. Lower grades have no further restriction. Then there is an online strategy accepting two arbitrary final bases, even in rank-preserving matroid extensions. The first row of a pair needs no knowledge of the second.

## Allocation lemma

More generally take a flag of ranks increasing from zero to $n$ by increments $d_i$. Suppose flats $U_i$ of ranks $n-d_i$ contain $F_{i-1}$ and satisfy $r(U_i\cup F_i)=n$. Every basis $B$ partitions into bases $B_i$ of the contractions $M/U_i$. Indeed submodularity applied to $S\cup U_i$ and $S\cup F_i$ gives for $S\subseteq B$

$$
r_{M/U_i}(S)\ge d_i+r(S\cup F_{i-1})-r(S\cup F_i).
$$

Here contracted elements are treated as loops. Summing gives at least $r(S)=|S|$. Edmonds' matroid union theorem partitions $B$ into independent sets for these contractions and total size forces equality in every capacity. The proof persists after rank-preserving extension by taking the new closures of the original flats.

## Building the prefix

Group columns into pairs $i=1,\ldots,m$. Send grade $j$ of row pair $r$ to pair $i=j-r$ modulo $m$, using representatives $1,\ldots,m$. Split the first two entries arbitrarily between its columns. Both incoming grade sets are bases in $(M|F_j)/F_{j-1}$ by adaptation. In rank two each entry forbids at most one opposite partner by parallelism, and conversely. A perfect matching of independent pairs therefore places the second row.

Each column of pair $i$ has all grades except $i$. Reading by increasing grade gives independence since every present grade gains two even over the whole preceding flat. The lower grades span $F_{i-1}$. Every higher grade $j>i$ came from pair $r=j-i<j$, so both columns at that grade span the same rank-two flat. Thus the two columns have common closure $U_i$ of rank $n-2$ containing $F_{i-1}$. Adjoining $F_i$ restores the missing grade and gives full rank.

Allocate each final basis separately by the lemma. Within each column pair place the first allocated pair arbitrarily and match the second in $M/U_i$ using the same rank-two argument. This finishes the proof.

## Weaker hypothesis and larger blocks

For $j>i$ one needs equality of the two incoming spans only after contracting the common closure $Y$ of $F_{i-1}$ together with grades $i+1,\ldots,j-1$ already placed in either column. Indeed these grades have smaller positive offsets and $Y\subseteq F_{j-1}$. The chosen independent pairs modulo $F_{j-1}$ remain independent modulo $Y$, hence span the common rank-two flat there. Induction supplies the required equality at every stage. This test is well defined before the lower grades arrive because it includes the whole flat $F_{i-1}$.

For $n=md$ use increments and blocks of size $d$ throughout. The same construction works offline conditional on Rota's basis property in the following rank-$d$ instances. For $j\le r$ rearrange the $d$ grade bases in $(M|F_j)/F_{j-1}$. For $j>r$ require common span modulo $Y$ as above and rearrange in that rank-$d$ flat of $M/Y$. Each resulting column block at this grade spans the common flat column by column. Each column's grade entries also stay independent modulo $F_{j-1}$ because the common flat has rank gain $d$ there, witnessed by an original grade basis. Finally allocate each of the last $d$ bases and rearrange in each $M/U_i$. This reduction makes no assertion of unrestricted local solvability for general $d$.

For related flag results see *Rota's basis conjecture in dimension and characteristic p*, arXiv:2612.11136, Theorems 28–29.
