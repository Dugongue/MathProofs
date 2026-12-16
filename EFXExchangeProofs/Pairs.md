# Appending a pair with an exceptional agent

All goods are indivisible and valuations are nonnegative and additive. EFX requires every agent to value her own bundle at least as much as any other bundle after deletion of any one good, including a good she values at zero.

**Pair extension theorem.** Start with any EFX allocation of some old goods. Suppose two new goods $g,h$ are weakly below every old good for each agent except possibly one agent $d$. We can add them while preserving EFX, keeping each old bundle intact inside some final bundle, and weakly increasing every agent's utility. Agent $d$ may value either new good arbitrarily highly. The other agents need not agree on which new good is better.

Consequently, take any ordered partition of the goods into blocks of size one or two. For each block, all but at most one agent must rank its goods weakly below every earlier good. **The exceptional agent may change from one block to the next.** Complete EFX then exists for any numbers of agents and goods. This includes the case where all but one agent agree on an order and the remaining agent has arbitrary additive values.

For comparison, [Markakis and Santorinaios, Theorem 5](https://comsoc-community.org/archive/comsoc-2023/comsoc/papers/paper75.pdf) prove existence for common tiers of size at most three under cancelable valuations. Here we allow a different dissenter at each step and start from a given allocation.

## Envy paths

Draw an arrow from $i$ to $j$ if $i$ strictly prefers the bundle of $j$ to her own. A source has no incoming arrows. Every agent values a source bundle at most as highly as her own.

On a directed cycle give each agent her successor's bundle. Everyone on the cycle strictly gains and EFX persists because the bundles are unchanged as a collection and every observer's utility weakly rises. Clear cycles until there are none, which terminates by finiteness. In an acyclic graph every vertex is reachable from a source, allowing a path of length zero.

On a path from a source to an agent $i$, give each predecessor her successor's old bundle and give $i$ a new bundle in place of the source bundle. When $i$ weakly gains, only the new bundle needs to be checked as an EFX target.

**One insertion.** Let $B$ be a source bundle reaching $d$. Append a good $a$ to $B$. If $d$ prefers $B+a$ to her own bundle, use the path to give her $B+a$. Otherwise leave it with the source owner. For every other agent $i$, deleting any item from $B+a$ leaves at most the value of $B$ to $i$ if $v_i(a)\le v_i(x)$ for all $x\in B$. For $d$, either she receives the bundle or she already covered the whole bundle. This proves the one-good case. Here $B+a$ denotes adjoining one good.

## Two insertions

Label the goods so that $v_d(g)\ge v_d(h)$. Use one insertion for $g$ and clear cycles. Write $S+g$ for the bundle now containing $g$. All other bundles contain only old goods. Call agents other than $d$ ordinary.

If an old source bundle reaches $d$, insert $h$ there. Otherwise $S+g$ is a source reaching $d$. We distinguish three possibilities.

**No ordinary agent prefers $S+h$ to her present bundle.** Insert $h$ at $S+g$, routing the enlarged bundle to $d$ along the path if she prefers it. Deleting $g$ leaves $S+h$ and deleting $h$ leaves $S+g$. Deleting any old good gives an ordinary observer at most the value of $S+g$, since $h$ was below the deleted good. The path protects $d$ as before.

**Some ordinary agent $j$ prefers $S+h$ and is reachable from $S+g$.** Shift along that path, giving $j$ the bundle $S+h$ and setting $g$ aside. Ordinary observers cover all one-good deletions from $S+h$ because they covered $S$ and $h$ is below each old good. Agent $d$ covered $S+g$ and therefore covers $S+h$. All utilities weakly increase.

Clear cycles. Insert $g$ at a source reaching $d$. An old source works directly. If the source is $S+h$, ordinary agents now cover $S+h$ and still cover $S+g$ because they covered it before the shift. They therefore cover every deletion from $S+h+g$, using $g$ below the old goods for old-item deletions. Route to $d$ if needed.

**An ordinary agent $j$ prefers $S+h$ and is unreachable from $S+g$.** Some old source $T$ reaches $j$. If $d$ does not prefer $T+h$ to her present bundle, simply append $h$ to $T$. Otherwise she strictly prefers $T+g$ as well. The paths from $S+g$ to $d$ and from $T$ to $j$ are disjoint. An intersection would make $j$ reachable from $S+g$. Shift both paths simultaneously, ending with $T+g$ for $d$ and $S+h$ for $j$.

Both recipients strictly gain. Agent $d$ covers $S+h$ since she covered $S+g$. Ordinary agents cover every deletion of the two new bundles since both old parts $S,T$ were covered and the appended goods are below every old item in their rows. This proves the theorem, including ties and empty old bundles.

## What a smallest counterexample would require

Take an additive counterexample with the fewest goods for its number of agents, if one exists. For each good $a$, at least two agents $i$ must admit disjoint bundles $U,V$ from the remaining goods with $x\in V$ such that
$$
 v_i(V)\le v_i(U)<v_i(V)-v_i(x)+v_i(a).
$$
In particular at least two agents must each rank $a$ strictly above some other good.

Indeed the remaining goods have an EFX allocation. Clear cycles and choose a source reaching the sole possible exception if there is one, or any source otherwise. Perform the one-insertion step with this exception. Any failure must be an observer other than that exception who objects to the new bundle after deletion of an old good. Take $V$ to be the old source bundle and $U$ the observer's **final** bundle. They are disjoint, including when the observer started at the source and moved along the path. The source property and weak improvement give the first inequality, and the violation gives the second. This proves the necessary condition.
