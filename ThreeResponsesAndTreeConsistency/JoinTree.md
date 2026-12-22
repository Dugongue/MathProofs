# A polynomial hierarchy boundary for three CNF responses

Consider three existential Boolean responses with arbitrary dependency sets and a CNF test with unrestricted clause length. The exclusive overlap of two views consists of bits seen by those two but not the third.

**Theorem.** If the smallest exclusive overlap is at most $c\log_2 N$ for fixed $c\ge0$ and input size $N$, truth is $\Pi_3^P$-complete. Hardness holds with two exclusive overlaps empty. Without the bound the [balanced triangle](BareTriangle.md) gives NEXP-completeness. No separation between these classes is assumed.

In particular this classifies the join tree case on three views, where the middle view contains the intersection of the others. Compare [Cheng et al., SAT 2025](https://doi.org/10.4230/LIPIcs.SAT.2025.10).

## Eliminating the middle table

Rename the views
$$
 A(U,X,P,I),\qquad B(U,X,Y,J),\qquad C(U,Y,P,K),
$$
where $U$ is common, $P$ the small overlap, and the blocks are disjoint. Remove tautologies and then erase literals on bits seen by no response, since these literals can be falsified simultaneously for each clause separately.

First quantify universally over $U$. Branches are independent since every response sees it. Expand all assignments to $P$, keeping separate copies of $A,C$ for each value and the same $B$ for all. There are polynomially many copies. Replace any clause lacking $B$ by two clauses adding opposite literals of $B$. Each clause demands a value of $B$ when all universal literals and all present outer response literals in it are false. The universal conditions are subcubes, meaning conjunctions of fixed individual bits.

For fixed $X=x,Y=y,J=j$ a conflict is one demand for zero and one for one, possibly at different private inputs $I,K$ and different expanded copies. Enumerate every such pair of clause types. Discard pairs incompatible on $J$. For each remaining pair the existence of a conflict somewhere is a conjunction $L(A)\land R(C)$. Indeed $L$ asks whether there exists a common $x$ meeting both guards on $X$ and, separately for each clause, a private input in its $I$ subcube at which its specified $A$ literal fails. An absent literal requires only nonemptiness of the subcube. Define $R$ symmetrically with a common $y$ and separate $K$ choices. These are independent: the two private inputs of an individual clause can be combined freely and the two clauses use the same admissible $j$. In the absence of conflict the middle bit satisfies all demands separately at each address.

Existentially choose for each pair which side must be false, then universally test the chosen sides at every $x$ or $y$. At fixed $x$ all chosen left obligations use only the private tables $A_p(x,\cdot)$ for this $x$. They can be solved independently of every other $x$ and of all right obligations.

Specifically, to make $L$ false at an applicable $x$ one of the two outer literals must hold everywhere on its private subcube. Introduce a Boolean flag per requested uniform literal, with absent literals represented by false. Require one of the two flags for every applicable obligation. Add binary clauses forbidding pairs of flags demanding opposite values on the same copy on intersecting subcubes. This polynomial-size 2-SAT test is exact. A table supplies truthful flags, and chosen flags can be realized by filling their subcubes as required and using arbitrary bits elsewhere. Intersection is checked by comparing fixed bits. The right side works identically. This yields a polynomial predicate after universal, existential and universal blocks.

## Lower bound

Use truth of $\forall U\,\exists V\,\forall X$ with DNF matrix, the standard third universal level complete problem. For example, for a circuit predicate universally quantify its gate values in the last block and accept a local gate violation or a true output. The resulting DNF has polynomial size.

Let $C(U,K)$ store the bits of $V$ by a logarithmic private index. Let $A(U,X,I)$ and $B(U,X,J)$ store identical copies of a sequence of bits $s_0,\ldots,s_m$, where $m$ is the number of terms. Equate corresponding entries using the two private indices, pin $s_0=1$ and $s_m=0$. For each literal $l$ in term $i$ require
$$
 s_{i-1}\land\neg l\ \Longrightarrow\ s_i .
$$
Use $A$ for the antecedent bit, $B$ for the consequent and $C$ if the literal uses $V$. Every index condition is just a conjunction of fixed bits guarding a CNF clause. If all terms fail, propagation contradicts the last pin. If some term holds, set the sequence to one before the first true term and zero from that term on. Thus the formula works for every $U,X$ exactly when the required middle choices exist. Only $A,B$ have a possibly nonempty exclusive overlap, as claimed.
