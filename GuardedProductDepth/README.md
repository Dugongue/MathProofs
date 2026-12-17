# The depth of guarded multiplication in weak arithmetic

[Paper (PDF)](GuardedProducts.pdf) · [LaTeX source](GuardedProducts.tex) · [Finite checks](depth_checks.py)

A fixed number of sequential guarded multiplication layers admits an exact comparison of the available and requested short lengths up to polynomial padding and polylogarithmic factors. The upper bound uses one product per round. The converse allows polynomial parallelism and lists of answers. The proof uses simultaneous prefix prediction under random restrictions.

The paper derives a strict depth hierarchy for one subpolynomial guard and describes the order inside every nontrivial interval of guard strengths. The language contains all nonuniform constant-depth functions. The lower bounds concern this specific model.

This is a research manuscript for review. The strengthened arguments have not been independently peer reviewed or formalized.

## Reproduction

Run pdfLaTeX twice on the source. The distributed PDF uses ASCII-encoded streams for publication. Run `python depth_checks.py` with Python 3.11 or later and assertions enabled. The script checks all 32,766 nonempty bit strings through length 14 for the prefix identity, 324 packed batch layers, and finite instances of the local carry equations. These checks do not certify asymptotic claims.
