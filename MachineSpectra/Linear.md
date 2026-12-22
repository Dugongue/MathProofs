# Linear observation machines have the same canonical tests

Let $V$ be a finite-dimensional binary vector space. The universal move is $v\in V$. Response $i$ is an arbitrary Boolean function of a linear observation $L_i v$. A circuit checks the universal move and all response bits. Truth asks for functions winning for every $v$. All dimensions, matrices and the circuit are explicit. The responses need not be linear.

The information in observation $i$ is the subspace $A_i\le V^*$ spanned by the rows of $L_i$. Equivalently it is the partition into cosets of $K_i=A_i^\perp$. Write $K_A=A^\perp$ for a view $A$. Every choice of basis of $A_i$ gives the same function space by linear recoding. The observation maps can be unrelated, with no simultaneous coordinate representation. Already three distinct lines in a binary plane cannot all be coordinate lines.

**Theorem.** Fix a nonempty class of such arrangements, up to linear isomorphism and permutations of the responses, closed under deleting responses and restricting the universal domain to any linear subspace, with the observations restricted accordingly. Under this promise, the entire classification of the [coordinate theorem](Games.md) holds with exactly its coordinate templates. In particular the NEXPTIME and PSPACE tests and fixed-prefix reductions need no extra noncoordinate test. Finite forbidden arrangements give an effective classifier.

Membership in the classification uses whole families of templates as before. A coordinate list denotes the spans of the named coordinate functionals. Each lower machine of the coordinate theorem works unchanged, and the general exponential nondeterministic upper bound follows by guessing truth tables on observation images. We prove the required upper reductions. The distinction from simply changing basis is that different small coordinate restrictions are extracted at different stages.

## A least dimension dichotomy

Let $q\ge2$ exclude all five first templates at size $q$. In a nonempty arrangement put $J=\bigcap_i A_i$ and choose a view $A$ of minimum dimension. Either
$$
 \dim A-\dim J\le b=4q^2
$$
or some view $B$ has both differences from $A$ of dimension at least $4q$ modulo $A\cap B$, with every other view containing $A+B$.

To prove this choose an inclusion-minimal collection of views $B_i$ with $A\cap\bigcap_i B_i=J$. For each such $i$ take a functional in $A\cap\bigcap_{j\ne i}B_j$ outside $B_i$, and a vector $v_i\in K_{B_i}$ on which that functional is nonzero. These functionals and vectors pair as the identity matrix. In particular the $v_i$ are independent. Restricting to their span, each selected observation misses its own coordinate vector and reads all others by the indicated functionals. Hence there are fewer than $q$ selected views. Since
$$
 \dim A-\dim J\le\sum_i(\dim A-\dim(A\cap B_i))
$$
by the map to the direct sum of quotients, failure of the small bound gives $B$ as claimed as far as the two dimensions are concerned, using minimality of $\dim A$.

Suppose a third view $C$ does not contain $A+B$. Put $W=K_A\cap K_B$. Choose $k\in K_C\setminus W$. In $K_B$ take a complement $P$ of $W$, and in $K_A$ a complement $Q$ of $W$. Both have dimension at least $4q$. Write $k=p+r+w$ in $P\oplus Q\oplus W$ if it lies there, using zero components otherwise. Shrink $P,Q$ by at most one dimension each to $P',Q'$ avoiding respectively $p,r$ when nonzero. This ensures $k$ is independent modulo $W$ of $P'+Q'$ when $k$ lies in $K_A+K_B$. The same independence is automatic otherwise. Consequently on their direct sum $A$ reads the first space and $B$ the second, and if $k$ is also used, each reads its own space plus the bit on $k$ whenever it sees $k$. Indeed any cancellation in the first observation would put $k$ in $P'+K_A$, and likewise for the second. When $p=0$ in the decomposition $A$ misses $k$, and when $r=0$ so does $B$.

Write $c$ for the observation map with view $C$. On each of $P',Q'$ call the rank high if at least $2q$. On a low side choose a $q$-space killed by $c$, possible by nullity. On a high side choose a $q$-space on which $c$ is injective. With two high sides choose disjoint images, possible by choosing the second modulo the first. Denote the chosen spaces by $X,Y$.

* With one high side, restriction to $X+Y$ gives the repeated-view template.
* With both high, add $k$. The third view sees $X,Y$ and misses $k$, giving one of the two extra-bit templates.
* With neither high, the rank of $c$ on $K_A+K_B$ is $\dim C-\dim(C\cap A\cap B)\ge4q$. To obtain a third $q$-space directly, tighten the low-side choice as follows. If either rank is at least $q$ and the other is below $2q$, choose an injective $q$-space on that side and a killed $q$-space on the other. This already gives the repeated-view template. Thus both ranks are below $q$. Restoring the at most one lost dimension on each side gives ranks at most $q$ on $P,Q$. Hence $c$ has rank at least $2q$ on $W$ and a $q$-space there supplies the third disjoint address.

All alternatives contradict exclusion. This proves the dichotomy.

## The two recursive stages

Branch universally on the values of a basis of $J$. These values are known to every remaining player, so solutions glue freely across branches. Within a branch the universal input lies in an affine translate of $J^\perp$. Subtracting a chosen origin changes observations by known constants, and the residual arrangement is a permitted linear restriction. Record the origin and embedding to evaluate saved constraints exactly.

In the small case store a table indexed by at most $b$ remaining observation bits for $A$, enumerate table choices existentially and remove the row. Otherwise $J=A\cap B$ since all other rows contain $A+B$. After branching on $J$, extend its basis separately to $A$ and $B$. The two sets of added functionals form independent address blocks together modulo $J$. All later rows see both. Use the succinct 2-SAT stage of the coordinate theorem, testing recursively each pair of addresses and their proposed answers on the corresponding affine fiber with these rows removed. Address-wise solutions glue by visibility of both addresses. The same polynomial stack bound applies since embeddings, linear offsets and stored tables have polynomial descriptions. Choices of rows and bases use only linear algebra, for instance by scanning pairs and testing the stated containments. This proves the PSPACE bound.

## Bounded prefixes without simultaneous coordinates

Now also exclude the disjoint pair and staircase at size $q$. The large pair cannot arise even without any third view, by restricting to $q$-spaces in $P,Q$ above. Repeatedly retain the current intersection in a minimum-dimensional row and remove that row, all in the original dual space. Each row loses at most $b$ dimensions. The retained subspaces form a flag. Choose a basis of $V^*$ adapted to that flag. In the resulting coordinates each original row reads its retained prefix and at most $b$ additional linear forms, which can mix many later bits.

We justify the following extraction rule. Given a prefix in these coordinates and $m$ selected rows, impose on each universal block that **all** additional linear forms of the selected rows vanish on the subspace used in the block. This costs at most $bm$ dimensions per block. Restrict the input to the direct sum of the chosen subspaces, taking all omitted coordinates zero. Every selected row now sees precisely its selected preceding blocks, because its retained coordinates decode them and the extra forms vanish.

Consequently the number of distinct retained levels is at most $H=q(bq+1)+1$. Otherwise one could choose $q$ representative rows with each retained dimension increasing by at least $bq+1$ from the preceding choice, starting at zero. Apply the extraction rule to the successive increments to keep one input bit in each, exhibiting the forbidden staircase.

For the upper translation, expand the at most $b$ extra bits per row by a multiplexer as before, using circuits for their actual linear values. The resulting ordinary quantified prefix has at most $2H+1$ blocks. All available prefixes also obey this bound since already nested views are retained exactly. Choose $N$ excluding each unavailable word through that length at size $N$. Mark existential blocks smaller than $2^b N$ and universal blocks smaller than $N+bNH$. Delete by the independent-copy and merging argument in the coordinate theorem. The resulting word is available. Take $N$ distinct original representatives in one unmarked constituent of each surviving existential block. There are at most $NH$ representatives. Apply the extraction rule to one unmarked constituent per surviving universal block, keeping $N$ bits in each. This witnesses the word in the original class. This proves the reduction to the tagged union.

## Finite forbidden arrangements

Test containment of each finite forbidden arrangement by enumerating injections of its ambient vector space, choices of rows and changes of basis. Put $r$ at least two and at least the maximum of the dimension and row count of every obstruction. Size $q=(r+1)^2$ suffices in each canonical test. Indeed a forbidden occurrence in any larger template uses at most $r$ rows and a subspace of dimension at most $r$.

For the grouped templates and prefix words, compress the projection of that subspace within each named coordinate block to at most $r$ coordinates by invertible transformations preserving the views. For the zero-diagonal family keep the selected row coordinates and compress the projection on the other coordinates together, since every selected row sees all the latter. For the staircase divide coordinates into intervals of identical visibility by the selected rows. There are at most $r+1$ intervals. Compress each to at most $r$ coordinates, keeping the endpoint corresponding to each selected row as a slot even when the projection is zero. This needs at most $(r+1)^2$ slots. Indeed one may include the endpoint among the retained coordinates and choose an arbitrary invertible basis change within the interval as the selected rows see all or none of that interval. Order the retained slots as before, using unused trailing positions if needed. The selected staircase rows at the retained endpoints now have exactly the same restricted observations. Thus any occurrence compresses to size $q$. The finite tests and the preceding explicit bounds give the classifier.
