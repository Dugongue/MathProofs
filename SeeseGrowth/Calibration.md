# Why escaping computable bounds requires care

This comparison theorem concerns ordinary MSO with a **restricted universe of representatives**. It does not furnish a graph class of unbounded clique-width. It separates two proposed growth conclusions for the logical mechanism of small representatives, even on a computable universe of finite graphs.

**Theorem.** For any computably enumerable set $A$ of positive integers there is a computable universe $\mathcal U_A$ of finite disjoint unions of cliques, with the following properties.

* The common MSO theory of every subfamily of unbounded order computes $A$. The theory of the whole universe has exactly the Turing degree of $A$.
* For every such subfamily the oracles computing a majorant of its least-representative growth **inside the universe** are exactly the oracles computing $A$.
* There is a choice of $A$ for which this growth has no computable upper bound, yet is smaller than a fixed computable function at infinitely many ranks, simultaneously for all the subfamilies.

Fix a stage enumeration of $A$ and let $t_j$ be the entry stage for $j\in A$. For $s\ge1$ let $G_s$ have one clique of size
$$
 2^{j+1}+[j\text{ has entered by stage }s]
$$
for each $1\le j\le s$, with no other vertices or edges. Set $\mathcal U_A=\{G_s:s\ge1\}$. The number of components identifies the only possible $s$, so membership is decidable. The orders increase strictly. For each unbounded-order subfamily $\mathcal C$ let $R^*_{\mathcal C}(i)$ denote the maximum over its members of the least order of an equivalent member of $\mathcal U_A$ at rank $i$.

Put $m(i)=\max(\{i\}\cup\{t_j:j\le i,\ j\in A\})$. For a fixed constant $c$ and an effective type count $N_i$ we have
$$
 m(i)\le R^*_{\mathcal C}(i+c),\qquad
 R^*_{\mathcal C}(i)\le 2^{m(i)+N_i+4}.
$$

Indeed a clique component of size exactly $2^{j+1}+1$ is testable at rank $j+c$. Select a point of the component as the exception. Quantify $j+1$ unary sets. For each binary word require exactly one other vertex in its closed neighborhood with that membership pattern. Every other vertex there has one of those patterns. In this universe the closed neighborhood is the component, and no different index uses that size. For $j\in A$ the sentence holds eventually, and no representative satisfying it can precede stage $t_j$. Requiring a component at the $i$th size with either final bit also forces stage at least $i$. This proves the lower estimate. The common theory decides whether the negation of the exact incremented-size sentence holds everywhere, which detects $j\notin A$.

For the upper estimate, cliques of orders at least $2^i$ have the same ordinary rank-$i$ type. With $r$ moves left match chosen points and match counts of unchosen points by membership patterns in played sets up to truncation at $2^r$. A point move removes one point from a class. A set move splits each class in two, allowing the smaller counts to be mirrored exactly and larger counts to be matched up to the halved threshold. Adjacency is inequality. This proves the assertion by the point and set game.

From stage $m(i)$ onward all clique sizes for indices at most $i$ have stabilized. The later ones all have the same rank-$i$ type, irrespective of entry. Since disjoint union respects equivalence, the graph type thereafter evolves by iteration of one function on at most $N_i$ possible types. All types encountered anywhere have occurred by stage $m(i)+N_i$, giving the upper bound by summing the component sizes. With oracle $A$ compute $m(i)$ by waiting for the finitely many positive entries, hence decide common theory of the whole universe. Conversely an upper bound for $R^*_{\mathcal C}(i+c)$ lets one decide all entries through $i$ by waiting that many stages.

## A choice separating the two growth demands

Enumerate the partial computable numerical functions $\varphi_e$. At each positive stage $s$ assign every unfinished $e\le s$ lacking a witness a different fresh integer $x_e>s$, never reusing a witness. If possible act for the least unfinished $e\le s$ with $\varphi_e(x_e)$ converged within $s$ steps and of value less than $s$. Enumerate $x_e$ into $A$, permanently finish $e$ and discard the witnesses of all larger unfinished indices.

Every total function's index acts. Smaller indices can each act only once, so a pending witness eventually remains fixed and becomes eligible. At the action stage $m(x_e)\ge s>\varphi_e(x_e)$. Thus $m$ has no computable majorant, and neither does the shifted representative bound.

There are infinitely many action stages whose acting index is smaller than every subsequently acting index. In the infinite sequence of distinct acting indices, take the minimum of the whole sequence, then the minimum of its strict tail and repeat. At such a stage $s$, every future action uses a witness assigned after $s$, since all pending higher indices lost their witnesses. Thus $m(s)=s$. The upper estimate gives $R^*_{\mathcal C}(s)<2^{s+N_s+5}$ at all these ranks.

The restriction on representatives is essential here. Every graph displayed has clique-width at most two. The [pumping bound](Tower.md) gives a computable upper bound for its unrestricted minimum sizes. The example explains why a proof of full Busy Beaver growth for unrestricted unbounded-width classes needs an additional argument beyond the general reflection principle.
