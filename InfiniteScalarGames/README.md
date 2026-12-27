# Infinite-dimensional scalar Grothendieck games

These four research notes concern the real Grothendieck constant $K$ in [Atlas problem 203](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). They do not determine its exact value.

For an odd Gaussian correlation $H(t)=\sum c_jt^j$, the scalar variational principle maximizes $L(H)=c_1-\sum_{j>1}|c_j|$. Its dual minimizes the support function of the correlations over multipliers $q_1=1$, $|q_j|\le1$. Both values are $I=1/K$.

* [Antiperiods and stability](InfiniteGame.md) gives a uniform obstruction to alternating signs on arithmetic progressions starting at one. For any maximizing sequence, the total positive coefficient mass above degree one tends to zero at a power rate in the deficit. In particular every sharp law has $H(1)=I$ and nonpositive higher coefficients.
* [The negative cubic multiplier](InfiniteLaw.md) evaluates the game with $q_3=-a$ and all higher multipliers zero for $0\le a\le3/5$. Its value at the right endpoint is $9/(5\pi)$. Other multiplier profiles remain to be optimized.
* [Small-ball bounds](InfiniteDual.md) controls how often a nearly optimal response polynomial can be close to zero in a game of finite degree. The constants depend on the degree and top multiplier.
* [Rotational games](Angular.md) gives a necessary condition on the mass near parallel and antiparallel directions for equality on a fixed sphere with the identity vector assignment. The result covers signed measures under an exponential moment assumption on the interior odd part.

The first note leaves open the possibility of periodic minimizing multipliers. None of these exclusions identifies an optimal profile and a matching correlation with a known value.

## Arithmetic checks

Run the [sine test](infinite_game.py) and [cubic estimates](infinite_law.py) with Python 3.10 or later and assertions enabled.

~~~sh
python infinite_game.py
python infinite_law.py
~~~

Both scripts use the standard library. They verify finite auxiliary calculations. The analytic arguments are given in the notes and have not been formally verified.
