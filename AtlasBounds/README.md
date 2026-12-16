# Four questions on counting, geometry and matching

Research drafts for independent review. The numbers follow [ProofAtlas, edition 36](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). We make no priority claim. The two quantitative bounds leave the corresponding extremal values open. The counting rules and product below depend on how one interprets the desired form of an answer.

## 273 · Kronecker coefficients

[Rectangular stability and a positive rule](Kronecker.md) realizes every coefficient as a final increase at a single shared column. Coupled tilings count the excess directly. The rule may require searching globally for a tiling. A separate rule gives polynomial verification for a family with bounded block heights. We do not settle the general polynomial verification problem.

## 405 · Square-lattice connective constant

[A spatial decomposition](Walks.md) bounds the constant between reciprocals of two positive roots from the same finite box polynomial. The logarithmic width in two dimensions is at most $m^{-1}\exp(-c\sqrt{\log m})$ for large $m$, using the cited displacement and counting estimates. An [absolutely convergent product](Product.md) gives a separate exact expression with an explicit error bound. Its factors encode exponentially many walks and leave a simpler evaluation unresolved.

## 437 · Heilbronn triangles

[Short integer relations in the determinant construction](Triangles.md) gives the proposed lower bound $\Delta(n)\gg_\eta n^{-2+\eta}$ for every $\eta<2/3913$. In particular the saving $1/1957$ is admissible under this argument. The proof separates repeated labels and uses a smaller auxiliary modulus. It gives no matching upper bound.

## 499 · Random-order online matching

[Five hidden pools](Matching.md) gives the proposed upper bound $0.81652297$ for the optimal competitive ratio. The examples can have a perfect matching, bounded degrees and logarithmic girth. An earlier numerical estimate is lower. A matching guarantee for online algorithms is still needed.

## Verification

[Programs and observed results](Checks.md) contains four reproducible checks. They test finite instances and arithmetic, including the interval certificate for the matching bound. The general arguments have not been formally verified or independently refereed.
