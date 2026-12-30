# Recovering negations near one threshold

Let $x=(x_1,\ldots,x_N)$ be the answers to a polynomial list of GI tests. Other instance data are available to the reduction. Use polynomial-time constructible circuits with fan-in two and logarithmic depth in the total input length. The [graph compilation](../GraphIsomorphismAndOrderBits/Order.md) turns a monotone such circuit into one GI comparison by unfolding. At a conjunction use ordered pairs of rooted inputs. At a disjunction use the two ways to match two unordered children with ordered contents. These constructions duplicate a constant number of pieces per layer.

## Boundary lemma

Suppose an integer score $R(x)$ increases by more than $2e$ whenever one bit is changed from zero to one. Let $t,e$ be known integers with $e\ge0$. Suppose the tests $R\ge t-e$ and $R\ge t+e$ have monotone circuits as above. Let $F$ have a possibly nonmonotone circuit of the same depth order. Require $F=0$ when $R<t-e$ and $F=1$ when $R\ge t+e$.

Then $F$ has a monotone circuit of the required depth. Push negations to inputs by computing both polarities of each gate. In the resulting expression replace each $\neg x_i$ by

$$
[R(x_1,\ldots,x_{i-1},0,x_{i+1},\ldots,x_N)\ge t-e].
$$

On $t-e\le R<t+e$ this is exact. An absent bit changes nothing, and removing a present bit takes the score below the interval. Writing $F^+$ for the resulting circuit, use

$$
[R\ge t+e]\ \lor\ \big([R\ge t-e]\land F^+\big).
$$

Outside the interval the substituted output is immaterial. The substitution adds only a constant number of logarithmic-depth stages.

## Positive weights with bounded ratio

As a separate application take a weighted sum with positive rational weights of polynomial bit length and largest to smallest ratio bounded by a fixed polynomial in total input length. Compare with a supplied rational threshold. At equality even an arbitrary logarithmic-depth test on the same bits is allowed.

Divide weights and threshold by the minimum weight. Multiply by $Q=10(N+1)$ and round to integers $c_i,t$ with error at most one. Put $R=\sum_i c_i x_i$, $e=N+2$. Outside the interval of the lemma the strict comparison agrees because the total error is at most $N+1$. Every $c_i>2e$, and their sum is polynomial. Thresholds on $R$ can be computed by repeating each bit $c_i$ times and using [Ajtai, Komlós and Szemerédi sorting networks](https://doi.org/10.1007/BF02579338), where comparators are AND and OR on bits. Out-of-range thresholds are constants.

The unrestricted circuit for exact comparison exists by clearing denominators during the reduction, leaving polynomial-bit integer constants. Add the selected constants by reducing triples of numbers to two numbers of the same total using bitwise full adders and shifted carries. Each layer has constant depth. After logarithmically many layers, finish with a logarithmic-depth carry computation and comparison. For example, a carry occurs if some lower bit generates it and all intervening bits propagate it. Use a balanced OR over these balanced ANDs. Choose widths sufficient for the total sum. This also tests equality. The empty input list is immediate.

The weight ratio is essential to the size estimate in this argument. For general weights see the unbounded fan-in construction of [Beimel and Weinreb](https://doi.org/10.1016/j.ipl.2005.09.008). Unbounded fan-in logarithmic depth alone does not give the unfolding bound used here.
