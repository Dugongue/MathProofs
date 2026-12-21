# Sharp interaction bounds for losing automatic classification

When backgrounds are not given for free, a change in a single observation may be harmless until a collection of other policies is installed. How many policies can be essential to a first failure of classification?

Use the grammar and contribution model of [Automatic classification of polynomial observations](Policies.md). The background is now fixed at the empty library. Fix a catalogue of nonempty Boolean relations. Each installed policy may be used in any number of root rules or omitted, and any support can be supplied by constant zero and one registers. Permissions in this note install whole policies. Any built-in library may instead be held fixed by adjoining its contribution to every background below.

**Theorem.** Consider the structural hard labels for ordinary satisfiability, quantified truth and counting in the [Boolean classification table](Determination.md). Over all finite catalogues and policy tables, the maximum number of policies in an inclusion-minimal installation making automatic classification undecidable is respectively

$$
\boxed{4,\qquad 2,\qquad 1.}
$$

These maxima are attained even with a single support-sensitive policy among otherwise constant policies. For the joint diagram the maximum is also four.

For each individual task there is an effective hypergraph on the policies, of at most the indicated rank, whose independent sets are exactly the installations admitting uniform classification. Each independent set admits finite extraction for its entire diagram simultaneously over all rational algebra specializations. On every other installation the hard label on unrestricted rational grammars is computably enumerable complete. The hypergraph gives every minimal deletion restoring uniform classification.

## 1. Endogenous backgrounds

For an installation $I$, let $L_I$ consist of all unions of outputs attainable by its policies on arbitrary supports, including the empty union. This is a finite join semilattice. Use (1) of the polynomial observation theorem with $b$ ranging only over $L_I$. Success gives effective finite recovery by that theorem. For failure one can supply the separating $b$ with constant trees in the grammar. The original Diophantine reduction then applies literally. Thus bad installations are increasing under inclusion.

For an increasing hard label a failed cover test has the form

$$
 b\cup f(T)\ \text{easy},\qquad b\cup f(T)\cup f(S)\ \text{hard},
 \qquad S\subset T,\quad |T\setminus S|=1 .
$$

Choose an inclusion-minimal hard sublibrary of the larger union. It must contain a relation supplied by $f(S)$ outside the easy union. Retain policy $f$ and, for every selected relation not already supplied by those two outputs, one policy and constant output supplying it from $b$. The smaller easy side stays easy by deletion and the hard side still contains the witness. The number of retained policies is at most the size of the minimal hard sublibrary.

## 2. A general formula via operation composition

Let $P$ be a finite nonempty list of positive-arity operations on a finite nonempty domain. Declare a library hard if no member of $P$ preserves every relation. Assume some hard library of nonempty relations exists. Write $\langle B\rangle$ for the clone obtained from $B$ and projections by composition, including identification and permutation of arguments. The maximum size of a minimal hard library over unrestricted positive relation arities is exactly

$$
 h(P)=\max\left\{|B|:\varnothing\ne B\subseteq P,\
 P\cap\bigcap_{f\in B}\langle B\setminus\{f\}\rangle=\varnothing\right\}. \tag{2}
$$

Indeed, for each relation $R_i$ of a minimal hard library choose a candidate $f_i$ preserving every other relation. It must violate $R_i$, so these candidates are distinct. With $B$ the selected candidates, every operation in $\langle B\setminus\{f_i\}\rangle$ preserves $R_i$ by composition. A candidate in the displayed intersection would preserve the entire library.

Conversely, for each $f\in B$ construct one relation preserved by the clone $K_f=\langle B\setminus\{f\}\rangle$ and violated by every candidate outside $K_f$. For each arity $k$ occurring in $P$, form the relation of all truth tables of $k$-ary operations in $K_f$, with coordinates indexed by all input tuples. This relation is nonempty by projections and preserved by $K_f$. A missing $k$-ary operation violates it on the $k$ projection tables. Take the Cartesian product over the finitely many arities. Violations survive in a factor since the other factors have rows available. Thus the candidates preserving the resulting relation are exactly $P\cap K_f$. By (2) the library is hard, and dropping the relation for $f$ leaves $f$ preserving every remaining relation. The formula is effective by saturating the finite table sets at the arities queried.

This is the elementary truth-table construction behind the polymorphism–invariant relation correspondence. For background see [Weak bases of Boolean co-clones](https://www.sciencedirect.com/science/article/pii/S0020019014000544). The intersection in (2) also checks candidates outside the witness set $B$.

The same maximum is attained for minimal bad policy installations. Take a minimal hard library, provide each relation by its own policy, and make just one policy supply its relation on zero and the empty library otherwise. Every proper installation can supply only easy libraries. For the whole installation, take all the constant outputs as background in Section 1. This proves sharpness for any such list. For a fixed finite catalogue the analogous number is the maximum size of a minimal hard sublibrary of that catalogue, or zero if none exists, by the same argument.

## 3. The Boolean numbers

Among meet, join, majority and ternary parity no three can occur in $B$. Meet and join together generate majority. Meet with parity generates join by applying parity to $x,y,x\wedge y$, and join with parity generates meet dually. Thus each triple contains an operation generated by the other two. Such an operation would belong to every clone in the intersection in (2). Adding the two unary constants gives the upper bound four for satisfiability. The other two bounds follow immediately.

Use the two unary pins, the binary implication relation $x\le y$, and the relation of even parity on four bits. Each pin rules out the opposite constant. Implication fails ternary parity on $00,01,11$ and is preserved by meet, join and majority. Even parity is preserved by ternary parity and fails meet and join on $1100,1010$, and majority on $1100,1010,1001$. Both nonunary relations contain both constant rows. Dropping any one relation thus leaves a common candidate. All four together leave none. For quantified truth use implication and even parity alone. For counting use implication alone.

For the joint color, a contextual failure has a failed component, giving the same upper bound four. Choose a unary pin as the sole changing policy in the four-relation example. Either presence or absence of this pin leaves the quantified and counting branches unchanged since all their candidate operations preserve the pin. The other policies are constant. On every proper installation all three diagrams are therefore computable, while the full installation already fails for ordinary satisfiability. This proves all assertions.

## 4. Restoration and computation

Enumerate policy subsets up to the appropriate rank, testing Section 1 and keeping just minimal failures. An installation is good exactly when it contains no resulting edge. Thus all inclusion-minimal repairs are the minimal hypergraph transversals. For deletion budget $k$, branch on deleting one vertex of any surviving edge. Every repair must do so. Rank $h$ gives at most $h^k$ leaves for $h\ge 1$, apart from early termination, with polynomial bookkeeping per node after the hypergraph has been built.

For explicit policy tables and fixed candidate list the hypergraph construction itself is polynomial in the table and explicit relation sizes. Compute for each output the subset of candidates it violates by testing tuples of rows. For each installation under test close those masks under union, including the empty mask. There are at most $2^{|P|}$ masks. These are precisely the backgrounds relevant to the hard color. Test all adjacent supports against them. The joint Boolean case uses just the six candidates. The bound is on classifying **which categories admit an algorithm**. It gives no polynomial running time for extracting the actual determining trees of an input grammar.

