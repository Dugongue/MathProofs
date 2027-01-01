# A one-step criterion and large centers

Let $G$ have transitive solvable radical $R$ in degree $p^k>1$. Put $F=O_p(G)$, the largest normal $p$-subgroup, and take $P$ Sylow at $p$. Write
$$
    r=d(F),\qquad t=d(P),\qquad a=\log_p[P:F].
$$

**Corollary 4.** Any of the following bounds suffices for the conclusions of [Theorem 3](Hidden.md).
$$
   r^2+\min\{ra,tr^2\}=O(k),\qquad r^3=O(k),\qquad tr^2=O(k).
$$
The implied constants are fixed in advance. In particular if $P$ is normal, $d(P)^2=O(k)$ suffices without any bound on the ranks of successive centers.

## 1. The action above the normal subgroup

For clarity we give the group facts that convert these conditions into a sequence. A normal subgroup of order prime to $p$ is trivial, since its equal orbit sizes divide both its order and the degree. In particular $F=O_p(R)$ is nontrivial by taking a minimal nontrivial normal subgroup of $G$ inside $R$. The equality follows from characteristicity in $R$ and solvability of normal $p$-groups.

As in [Sylow, Section 2](../GraphPrimePowerActions/Sylow.md#2-the-center-of-the-normal-p-subgroup), $C_G(F)=Z(F)$. Indeed $C_R(F)=Z(F)$ by the Fitting subgroup theorem for solvable groups, since $F$ is the entire Fitting subgroup of $R$. For $C=C_G(F)$, one has $[C,R]\le Z(F)$, centralized by $C$. Commuting with a fixed member of $R$ therefore gives a homomorphism from $C$ into $Z(F)$. Hence $C'$ centralizes $R$. A group centralizing a transitive group acts freely, so $|C'|$ divides $p^k$. It follows that $C$ is solvable normal and lies in $R$, as required.

The kernel on $F/\Phi(F)$ contains $F$, and is a normal $p$-group by the centralizer equality and [Lemma 2](Filtration.md#2-one-matrix-determines-all-graded-actions). Thus
$$
                 G/F\hookrightarrow\mathrm{GL}_r(p).
$$
Taking $p$-parts gives $a\le r(r-1)/2$ by counting ordered bases. Also $R/F$ acts faithfully on the direct sum of the composition factors of its module $F/\Phi(F)$. Indeed the kernel is block unitriangular in a basis adapted to a series, so a normal $p$-subgroup of $R/F$, necessarily trivial by $O_p(R)=F$. By [Wolf, Theorem 3.1](https://doi.org/10.4153/CJM-1982-079-5), this faithful completely reducible action gives $|R/F|\le p^{3r}$. The transitive action of $R/F$ on $F$-orbits now gives at most $p^{3r}$ orbits.

Take the single step $D=F$ of Theorem 3 and stop. Both prices are available and the terminal cost is at most $9r^2$. This proves the first criterion. The other two follow from the bound on $a$ and $t\ge1$. In particular the proof does not require that $F$ itself be transitive.

## 2. An optional step using distinguishable central translations

On a current quotient set in Theorem 3 let $Q$ be the transitive Sylow subgroup, and put
$$
          E=\{z\in Z(Q):z^p=1\},\qquad
          A=\{z\in Z(O_p(L)):z^p=1\}.
$$
By the centralizer calculation applied to $L$, $E\le A$. Allow a step of cost one if the following two conditions hold on the true sequence.

* The $E$-orbits equal the $A$-orbits as a partition.
* Color $z\in E$ by the number of edges between the original parts indexed by $x,zx$ for a current point $x$, distinguishing the diagonal. Equivalently use any fixed polynomial-time invariant color of this ordered pair from the original structure and the current partition. The elements whose color occurs at most $p^b$ times in $E$ span $E$ for some fixed $b$.

The color is independent of $x$ by transitivity and centrality, using the original permutations inducing $Q$. The verifier checks only the second condition and takes the $E$-orbit partition. All its local regular translation actions are stored. For Section 4 of Theorem 3 check preservation of the new partition and transport of the local translation groups by $H$. Do **not** require $H$ to normalize the global $E$.

Indeed on a true orbit the induced abelian transitive group of $A$ is regular and contains the regular image of $E$, so the images agree. Normality of $A$ provides the required transport by $G$. For conjugating maps of Sylow candidates in the normalizer test, the local actions are transported directly by characteristicity of $E$. Only graph comparisons need be covered, so they preserve the colors also on false proposals. At each local orbit the color of an element can be read on any point in that orbit. Every allowed linear comparison is enumerated by taking one source basis of elements of small color multiplicity and trying their images. Test linear bijectivity and all colors, and allow every translation afterwards. For dimension $e$ the cost and order bound are polynomial in the width $p^e$, with at most $p^{(b+1)e}$ maps. These lists are comparison cosets by composition. The products along a path remain polynomial. Thus this optional step preserves all conclusions with no fixed bound on $\dim E$, on $d(Q)$ or on the number of times the step is used.

## 3. Graphs with large central rank

For each $d\ge2$ and odd prime $p$ take the group with elements $(v,w)$ in $V\oplus\bigwedge^2 V$, where $V=\mathbb F_p^d$, and product
$$
    (v,w)(v',w')=(v+v',w+w'+v\wedge v').
$$
Bilinearity gives associativity, the inverse is negation and the exponent is $p$. The commutators have second coordinates $2v\wedge v'$, spanning the whole second summand. This summand is the center, since each nonzero $v$ has nonzero wedge with some $v'$. Thus the center equals the Frattini subgroup, of rank $\binom d2$, and the group needs $d$ generators.

For order greater than $32$ the group admits a graph with full group its regular action by [Godsil's graphical regular representation classification, stated in Morris, Moscatiello and Spiga, Theorem 1.3](https://www.cs.uleth.ca/~morris/Research/GRR-asymptotics.pdf#page=1). It is nonabelian of odd order. On these imprimitive graphs $P=F=G$, $k=d+\binom d2$ and $r^2\le2k$. Even the first central rank is linear in $k$. There are superpolynomially many invariant partitions for fixed $p$ as $d$ grows. Every subgroup of the center gives its coset partition, and graphs of linear maps between two complementary half-dimensional spaces in the center, rounded down and up, already give $p^{\Omega(k^2)}$ distinct subgroups. Corollary 4 uses no special feature of the edges of a chosen regular representation.

### A nonsolvable full group

Specialize the preceding group to $p=3$, call it $B$, and let $Y$ be any of its graphical regular representations of order $q>32$. Take the graph on words of length five over three letters, adjacent at Hamming distance one. Replace every word by a copy of $Y$, putting complete bipartite graphs between copies for adjacent words and no other cross edges.

The word graph has degree ten and distinct words have at most two common neighbors. Indeed distances one and two give respectively one and two common neighbors, and larger distances give none. Thus the symmetric difference of two open neighborhoods for different copies has size at least $(20-4-2)q$ after ignoring their own copies. Within a copy it has size at most $q$. Hence the word fibers are intrinsic. The word graph has group $S_3^5\rtimes S_5$. Translations of letters take any word to the zero word, and the neighbors there are five disjoint edges. Coordinate and letter permutations realize their full permutation group preserving these edges. An automorphism fixing zero and these neighbors pointwise fixes every word, since its distances to them and zero determine each letter.

The full group is consequently $B^{243}\rtimes(S_3^5\rtimes S_5)$. It has a transitive solvable normal subgroup $B^{243}\rtimes S_3^5$ and a nonsolvable quotient $S_5$. Its normal $3$-core is $F=B^{243}\rtimes C_3^5$. Indeed the quotient by this subgroup is $C_2^5\rtimes S_5$, with trivial normal $3$-core by projection to $S_5$. Thus $a=1$ and $r\le243d+5$, while the degree exponent is $5+d+\binom d2$. Corollary 4 applies. The diagonal copy of $Z(B)$ in the base is central in $F$, giving unbounded central rank also in this nonsolvable example.
