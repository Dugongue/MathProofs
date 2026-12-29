# Global identification in hierarchical causal models

## Scope and conclusions

[ProofAtlas 485](https://www.proofatlas.ai/open-problems/) asks for completeness in hierarchical causal models, as in [Weinstein and Blei, Discussion, p. 36](https://www.jmlr.org/papers/volume27/25-0899/25-0899.pdf#page=36). Three questions matter. Does an identifying formula exist whenever there are no rivals? Can one decide in finite time whether rivals exist? Which finite graphs allow such a decision without bounding the number of distinct observed subunit laws?

[Sun, Theorems 1.1 and 4.1 and Section 6](https://aixiv.online/html/2612.10717v1) already gives a separation theorem in standard Borel spaces, a finite decision procedure with a support bound, and undecidability for some descriptions of policies. Sun obtains coanalytic hardness for global identification by varying the queried event. The following results concern the global question.

1. For finite graphs with finite unit alphabets, finite or countable subunit alphabets and effective data as below, the set of globally identifiable queries is lightface $\Pi^1_1$-complete. The lower bound holds with a **fixed graph, fixed observed output event, fixed strictly positive dyadic conditional policy and only one integer varying in a root mixture**. The stochastic matrices have effective tail bounds. The obstruction is the existence of a flow through a tree.
2. There is a uniform procedure giving an infinitary Borel formula whenever global identification holds. The complexity classification concerns deciding whether the formula is warranted.
3. With **finite alphabets** and observable subunit nodes closed under taking subunit parents, there is a terminating global test, even with unrestricted distributions on stochastic tables. There can be arbitrary hidden unit variables and hidden subunit parents of unit nodes. The proof gives a uniform finite witness bound by simultaneous quadrature.

The first result excludes an ordinary terminating decision method in the stated generality. The hard query is the probability that one subunit node has a specified distribution in a unit. It is a fixed closed event of the limiting observation. The negative theorem does not concern just the mean of one binary row. The last result leaves open arbitrary hidden subunit parents of observed subunit variables in Sun's finite alphabet question.

## 1. Model and data

Use the limiting experiment of [Sun, Section 2](https://aixiv.online/html/2612.10717v1). All graphs are finite and acyclic. Split the nodes into units and subunits. In topological order keep the past unit values and the joint subunit law. A subunit $v$ with unit parent values $a$ draws a random stochastic table $t_v$ with law $\lambda_{v,a}$. Rows of this table are indexed by joint subunit parent configurations. Multiply the current joint law by this conditional table, retaining the old coordinates. A unit $w$ reads its unit parent values $a_w$ and the current joint marginal $M_w$ of its subunit parents, and draws $x_w$ with probabilities $K_w(x_w\mid a_w,M_w)$. These are arbitrary Borel kernels. The randomizations used at nodes are fresh. Every law of tables conditional on discrete unit parents is realizable using one independent uniform seed per node, by sampling the stipulated table. Its values at different configurations of the unit parents need no particular coupling.

An intervention fixes some unit values and replaces some subunit tables by specified constants. A natural mechanism is shared across all its uses. Observations are the joint law of the observed unit values and the marginal $Q_V$ of the final subunit law on the observed subunit nodes $V$. For a specified intervention consider the corresponding observed law or the probability of a specified event of that observation. A pair of rivals is two models with identical observation laws and different answers. Global identification means no pair exists. The admissible class can require any of the following observational positivity conditions.

* At specified subunit nodes each configuration of the subunit parents has strictly positive marginal probability almost surely.
* At a unit node specified assignments have positive conditional probability almost surely.
* At a subunit node specified whole tables have positive probability under $\lambda_{v,a}$ almost surely in $a$.

The finite unit outputs ensure the finite-sample lifts of [Sun, Lemma 2.1](https://aixiv.online/html/2612.10717v1) exist. The statements are for the ideal observation, also if such lifts are required. They are not decision results from a finite data sample.

## 2. Effective separation

Take finite unit alphabets and finite or countably infinite subunit alphabets with the usual effective enumerations. For a precise index set use primitive recursive rational entries for the prescribed tables and require valid stochastic rows. Validity is arithmetical, testing nonnegativity and equality of countable sums to one. Allow a finite Boolean combination of rational comparisons on coordinates of observed laws within the unit, unit-value tests and equality to a specified effectively given distribution. One can also allow effectively given semialgebraic cylinder tests. Invalid indices may be excluded. Write $\Pi^1_1$ in the lightface sense, with a universal set quantifier over an arithmetical predicate. The proof also applies to total computable entries, since totality and effective real-name validity are arithmetical.

**Proposition.** Global identification in this family is $\Pi^1_1$. A recursive construction yields a countable Boolean formula for each answer bit that is well founded and correct whenever there are no rivals.

Here are details on effectiveness. They also explain why one cannot simply quantify over all Borel function codes and assume an arithmetical test for validity.

Encode countably many real coordinates in $[0,1]$ by nested dyadic cells with a fixed convention for endpoints, interleaving bits. The set of valid names is effectively Borel. Probability tables on countable rows form an effectively Borel subset, since the row sums are limits of finite sums. Measures on such spaces are coded by cylinder masses on the ambient Cantor space. Nonnegativity, total mass and binary splitting determine a probability by the cylinder extension theorem. Require mass one on the valid names. For a measure on the decoded space take the image under the canonical name map to obtain such a code.

The following convention for evaluating fixed effective Borel prescriptions will be useful. A countable recipe built using effective cylinder tests, complement, countable union and specified limits has a real witness to its evaluation, consisting of all intermediate values. Every step can be checked arithmetically once these values are supplied. To obtain probabilities of unions, use limits of finite unions. More explicitly, for a finite family of Borel sets to be intersected one can remove a complemented entry by subtracting, and replace a union by successive finite unions using inclusion-exclusion. The auxiliary tasks use finite lists of subexpressions. They terminate by well-founded recursion on finite multisets of expression ranks, since replacing one entry by finitely many lower entries decreases that order. Equivalently, at limit steps use continuity from below. At cylinder level the values are in the measure code. This also gives integration of bounded effectively Borel functions by approximation by simple functions. Parameters can be included as additional coordinates. For example the mass under a parameterized measure of a cylinder section is effectively Borel in the parameter, and the same recursion extends the assertion to all the sets in the recipe. All prescriptions used here have uniformly generated well-founded syntax. Thus their evaluations exist and are unique. This argument only needs existential witnesses to simultaneous evaluations, without a uniform bound on the running time of transfinite recursion.

For each subunit and unit-parent configuration supply the measure code of its table distribution. For each unit mechanism supply a joint probability on its input and finite output. Decode a kernel at every input by taking the limit of the conditional probabilities on shrinking prefix cells of the input code. At zero denominators use a default, and also use a default if the limit fails. This is a fixed effective Borel prescription. Every supplied code defines a kernel. Conversely, in an actual model take the joint law using a positive mixture of the input laws of every regime in which that kernel is used, followed by the given output kernel. If there are no uses take a default. By martingale convergence the decoded version agrees almost surely for the mixture, hence in every use. Induction in graph order therefore reproduces all regime laws. This is the pooled-input argument of [Sun, Lemma 3.1](https://aixiv.online/html/2612.10717v1) with an explicit decoder.

Regime laws are obtained by finitely many integrations and countably many coordinate sums using these prescriptions. Positivity is tested by zero probability of the failure sets. Check rival observation equality on the cylinder algebra and disagreement on at least one target cylinder or the queried scalar. Thus existence of rivals has an existential real code followed by arithmetical conditions. This proves the upper bound.

For completeness describe the formula output. Use bits recording whether the probability of a generating cylinder exceeds a given rational. Encode the observation by the analogous bits. For each answer bit make two trees representing the possible observation codes with answers one and zero. These are recursive trees on an observation string and an auxiliary string of naturals. Indeed the preceding existential real tests can be converted uniformly into such tree projections by the effective analytic normal form. One can also Skolemize the number quantifiers using auxiliary functions and check finite violations in dovetailed finite prefixes. Join the two trees on their common observation prefix. A branch is a pair of rivals for this bit.

At a joined node let $s$ be the observation prefix and $u,v$ the two auxiliary prefixes. The desired set contains the observations continuing on side one and excludes those continuing on side zero. For each next observation bit $d$, take the union over next side-one entries $i$ of the intersection over next side-zero entries $j$ of the child sets at $(sd,ui,vj)$, restricted to the cylinder $[sd]$. Only legal extensions on each respective side are indexed. An empty union is empty and an empty intersection is the whole cylinder. Unite the two answers for $d$. A continuing path on side one provides an $i$ working against every $j$, and a path on side zero provides a $j$ defeating every $i$. Well-founded induction proves separation. This is [Sun, Section 3.2](https://aixiv.online/html/2612.10717v1) with recursive syntax. When globally identified the resulting sets supply all target bits at every compatible observation. The effective tree facts used here can be found in [Marks, Effective Descriptive Set Theory](https://math.berkeley.edu/~marks/notes/edst_notes3.pdf).

## 3. A fixed decision problem of maximum coanalytic complexity

Take a primitive recursive family of trees $T_j$ of finite strings of naturals, containing the empty string, with the set of $j$ for which $T_j$ has no infinite branch $\Pi^1_1$-complete. This is the usual recursive-tree normal form. For an explicit way of obtaining uniform primitive recursive predicates, on string $s$ of length $m$ simulate a purported recursive tree test of index $j$ on each prefix for $m$ steps. Reject if any rejection has appeared, and always accept the empty string. These predicates give downward closed trees, and on indices of total tree tests their branches are precisely the original branches. Effective analytic normal form supplies the hardness on those indices.

### 3.1 From a branch to a stochastic equation

Let $S=\mathbb N^{<\mathbb N}$. For $s\in S$ put
$$
 b_s=2^{-2-2|s|-\sum_{a<|s|}s_a}.
$$
The children of $s$ have total mass $b_s/2$, so $\sum_s b_s=1/2$. For a probability vector $p$ on $S$ impose the equations
$$
 p_\emptyset=1/2,\qquad
 p_s=2\sum_{i\ge0}p_{s^\frown i},\qquad
 p_s=b_s\quad(s\notin T_j).
 \tag{1}
$$
Each equation is an expectation of a bounded dyadic rational function equated to zero. Enumerate the tests as $L_{jr}(z)$ for $r\in\mathbb N$, starting with the root test, then interleaving the next two tests for each string $s$ in a fixed effective enumeration.
$$
 \mathbf 1_{z=\emptyset}-1/2,\qquad
 \mathbf 1_{z=s}-2\mathbf 1_{z\text{ is a child of }s},\qquad
 \mathbf 1_{s\notin T_j}(\mathbf 1_{z=s}-b_s).
$$
In particular $|L_{jr}|\le2$ and the entries are uniformly primitive recursive with a standard primitive recursive string coding.

A solution of (1) exists exactly when $T_j$ has a branch. In one direction $p-b$ has root value $1/4$, vanishes off the tree and obeys the same flow relation. A positive entry has a positive child, even though some entries might be negative. Iteration gives a branch. Conversely, along a branch add $2^{-|s|-2}$ to $b_s$ at the successive prefixes, including the empty string. This contributes total mass $1/2$ and gives a probability satisfying (1) with every entry positive. The reference probability
$$
                        p^- = b+\tfrac12\delta_{\emptyset}
$$
has full support and always fails (1) by its root coordinate.

A second signed alphabet $D=\mathbb N\times\{-1,1\}$ will be used twice. Fix $d_r=2^{-r-1}$ and $\rho(r,\tau)=d_r/2$. Define the **one fixed** stochastic matrix
$$
 K(r,\tau\mid z,j,\sigma)
   =\frac{d_r}{2}\left(1+\frac{\tau\sigma}{8}L_{jr}(z)\right),
 \qquad z\in S,\quad(j,\sigma),(r,\tau)\in D.
 \tag{2}
$$
Both signs have strictly positive probability and their probabilities sum to $d_r$. For a supplied integer $n$ define the root table
$$
                 t_n=\tfrac12\rho+\tfrac12\delta_{(n,1)}.
$$
Every entry of both tables is dyadic. The common geometric tail of (2) is explicit, and $t_n$ has an explicit tail once the single extra atom is included. Taking independent input rows with laws $p,t_n$ and applying $K$, the symmetric half cancels its signed term. The output has law
$$
 \mu_n(p)(r,\tau)=\frac{d_r}{2}
       \left(1+\frac{\tau}{16}\sum_z p_z L_{nr}(z)\right).
 \tag{3}
$$
Consequently $\mu_n(p)=\rho$ is exactly (1) for $T_n$.

### 3.2 From the stochastic equation to rivals

The graph has exactly five nodes. A hidden bit $U$ has an arrow to an observed unit bit $X$. The observed subunit variable $Z\in S$ has unit parents $U,X$. The observed subunit $T\in D$ has no parents. The observed subunit $A\in D$ has just the two subunit parents $Z,T$. Use the intervention
$$
                  X=1,\qquad T=t_n,\qquad A=K .
$$
Here the last two assignments replace the stochastic tables. The query for every $n$ is the **same** probability
$$
                  \Pr_{\rm intervention}\{Q_A=\rho\}.
 \tag{4}
$$
Require subunit positivity at all subunit nodes and original mechanism positivity at all three assignments.

After intervention each unit has some random law $p$ at $Z$. Conditional on this table, the joint row law of $Z,T$ is $p\otimes t_n$, by the parent lists. Thus $Q_A=\mu_n(p)$ for every model. If $T_n$ is well founded, (4) is identically zero by (1)–(3).

If $T_n$ has a branch take the full-support solution $p^+$ above. The following pair uses the confounding device of [Sun, Proposition 6.1](https://aixiv.online/html/2612.10717v1). In both models take $U$ fair and give $X=1$ probabilities $1/4,3/4$ at $U=0,1$, respectively. Use $t_n,K$ naturally in both models. In the first model $Z$ uses table $p^+$ or $p^-$ with equal probabilities. In the second keep that rule for $X=0$ and at $X=1$ give $p^+$ probabilities $7/8,3/8$ at $U=0,1$.

Under observation the conditional weights of $U$ at $X=1$ are $1/4,3/4$. The resulting probability of $p^+$ there is
$$
              (1/4)(7/8)+(3/4)(3/8)=1/2.
$$
The full joint observed subunit law is determined by the selected table at $Z$, with all other tables identical. Thus the entire observation law agrees. All parent configurations are positive within the unit, and the intervention assignments have positive natural probabilities. Under the intervention the prior weights of $U$ give probabilities $1/2$ and $5/8$ for $p^+$. These are exactly the two answers to (4).

This proves the lower bound even with a fixed gap of $1/8$ and just one varying integer. Compatibility is never at issue. The rival observations themselves have at most four atoms, although each atom specifies a probability law on a countably infinite row space. This explains why the bounded-support result for **finite** alphabets does not settle this problem. The underlying tables of the rival models may be noncomputable, as the nonparametric class permits.

## 4. Finite alphabets and recoverable tables

Now assume all alphabets are finite. Assume that each observed subunit node has only observed subunit parents and that its parent configurations have positive row probabilities almost surely under observation. Its **unit** parents may be hidden. Hidden subunits may affect any unit nodes. Numerical data are real algebraic. The query is an observed interventional law or a probability of a semialgebraic event in that law's sample space. There is no bound on the observation support.

For $v\in V$ let $a_v^*$ be the number of configurations of its unit parents and let $\ell_v$ count table assignments specified for original mechanism positivity. Write $H$ for the product of alphabet sizes of observed units only. Define
$$
        B_v=1+2a_v^*(1+\ell_v)+4,\qquad
        N=H\prod_{v\in V} B_v .
$$

**Theorem.** If global identification fails, there are rivals whose common observation has at most $N$ atoms. Consequently a terminating global test exists and produces a finite rival pair on failure. On success one may output the Borel formula of Section 2, with algebraic constants coded by their effective names.

### Observation as a common density

Fix two rivals, indexed by $i=0,1$. If the targets are laws, choose one bounded Borel test function separating them. For a scalar query take its event indicator. Preserve the expectation of this one test in each model.

For each $v\in V$ let $\lambda_v$ be the equal mixture of the table laws $\lambda^i_{v,a}$ over both models and all their unit-parent configurations. Choose nonnegative bounded Borel densities $f^i_{v,a}$ with respect to it, bounded by $2a_v^*$ everywhere. Write $t$ for the tuple of visible tables and $\Lambda=\bigotimes_{v\in V}\lambda_v$.

In each realized history, $Q_V$ is obtained by multiplying just the visible tables in graph order. To see this, sum out hidden row variables in reverse order. No hidden row variable is a parent in any visible table. Conversely, under the parent support condition every table entry of a visible node is the ordinary conditional probability given its subunit parents in $Q_V$, by the same product factorization. These identities are within a realized unit, before mixing units. In particular equality of observation laws implies equality of the laws of the observed unit vector and $t$.

For a complete unit vector $x$, let $x_o$ be its observable projection and let $a_v(x)$ denote the unit-parent configuration. In model $i$, with $t$ fixed, integrate over all hidden tables $h$ using the product of their individual laws given the configurations $a_v(x)$. The density at observed unit vector $y$ with respect to $\Lambda$ is
$$
 D^i_y(t)=\sum_{x:x_o=y}
 \left(\prod_{v\in V} f^i_{v,a_v(x)}(t_v)\right)
 \int\prod_{w\text{ unit}} K^i_w(x_w\mid a_w(x),M_w(t,h))
       \prod_{v\text{ hidden subunit}}\lambda^i_{v,a_v(x)}(dh_v).
$$
Here $M_w(t,h)$ uses the parent marginal computed at $w$. This formula follows by expanding the generative law in graph order, summing over unit histories and then using Fubini. The integral need not be a probability conditional on the eventual $x$. All factors are bounded and measurable. Thus $D^0_y=D^1_y$ simultaneously for all $y$, $\Lambda$-almost everywhere.

### Simultaneous quadrature

For one visible node $v$ at a time replace $\lambda_v$ by a finitely supported probability $\lambda'_v$, keeping all chosen density functions fixed. Replace both models' natural table laws there by $f^i_{v,a}\lambda'_v$. Keep fixed tables prescribed by interventions unchanged. The following finite list of integrals with respect to the current $\lambda_v$ must be preserved.

* The $2a_v^*$ density integrals and their integrals on each specified assignment singleton. This ensures normalization at every input and preserves all assignment probabilities, including at previously unused inputs.
* The two target test expectations. Each is a linear integral in the current factor if that factor is used naturally, by the same expansion as for $D^i_y$. A replaced node contributes no requirement.
* In each model, the observational probability of the union of all support-condition violations, initially zero. The indicator is a fixed function of the unit history and tables since the unit kernels do not change and the tested table assignment probabilities are retained. Use those original assignment probabilities when defining this integral. It therefore also has a linear integrand obtained by expanding the histories.

All integrands are bounded Borel. Additionally require every selected point to have a section of simultaneous density equality of full measure in the product of the other current factors. This restricts the selection to a full-measure set by Fubini. At most $B_v-1$ real coordinates have been listed. Their vector expectation lies in the convex hull of the values on the allowed set. Indeed it is in the closed convex hull, and on any proper supporting hyperplane through it the random vector must lie almost surely. Restrict to that hyperplane and continue in lower dimension. In relative interior the convex hull and its closure have the same relative interior. Carathéodory's theorem gives a convex combination of at most $B_v$ allowed points. Use these weights and points for $\lambda'_v$.

After the replacement the displayed densities are still the same **functions**, now with respect to the changed product. Their equality holds almost everywhere for that product by the section requirement. This property is available at every subsequent step. The finite integral constraints maintain all support requirements and the discrepancy of the two answers. The visible table tuple therefore ends with at most $\prod_v B_v$ possible values, and the common observation has at most $N$ atoms.

### Finite test and limitation

Apply [Sun, Theorem 4.1](https://aixiv.online/html/2612.10717v1) with this explicit $N$. Its finite-seed reduction applies also to the remaining hidden tables. One can equivalently compress each remaining randomizer by preserving the probabilities of the observable atoms, the separating expectation and the required positive assignments, then use real closed field quantifier elimination. Equality of two unit mechanism inputs compares their **computed marginal laws** and unit parent values. Equal inputs must give the same response probabilities across all histories and regimes. Thus the equalities from deterministic marginalization are included in this test. The finite test decides global failure because the bound is uniform in the original, possibly continuous, distributions of all tables.

When a hidden subunit is a parent of a visible one, the visible joint distribution may determine only a mixture of that table's rows. Equality of observations then need not imply equality of the two densities on the visible table space. The section argument above has no justification in that case. This is the remaining restriction of the finite algorithm.
