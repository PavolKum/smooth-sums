# The last impossible sum at 6/5

Allow the largest term to be exactly 20% bigger than the smallest. Then **261,669,009** fails and every larger integer works. Require it to be less than 20% bigger and the last failure moves to **456,252,876**.

Each sum uses distinct positive integers of the form 2ⁱ3ʲ5ᵏ, with nonnegative exponents. A sum must have at least one term. For each ordered pair of terms u, v the condition is 5u + e ≤ 6v. The parameter e is 0 for the inclusive rule and 1 for the strict rule.

| Rule | Last failure | Every integer works from |
|---|---:|---:|
| At most 6/5 | 261,669,009 | 261,669,010 |
| Strictly below 6/5 | 456,252,876 | 456,252,877 |

## What Lean checks

[Reader65.lean](Reader65.lean) restates both conclusions using explicit inequalities. [Final65.lean](Final65.lean) contains the theorem `SixFifths.cutoffs`. Its first conjunct is strict, its second inclusive. Each asserts both failure at the boundary and success for every larger integer. It makes no claim about the number of smaller misses, limiting behavior or historical priority.

1. The exclusion proofs end in `PartStrictP14.lean` and `PartClosedP13.lean`. They test all eligible choices for each proposed last failure.
2. [Reduce65.lean](Reduce65.lean) uses the already proved 7/6 cutoff. Every sum valid at 7/6 is strictly within 6/5. This covers all integers from 11,880,262,288 onward.
3. Suppose there were a first failure above the strict cutoff and below that tail. If dividing by 2, 3 or 5 gives an integer still above the cutoff, the quotient already works. Multiplying its terms gives a valid sum for the supposed failure. The proof keeps boundary multiples when the quotient equals the cutoff.
4. [Bridge65.lean](Bridge65.lean) checks coverage by finite groups of targets. For each target the selected terms must lie in one permitted interval. Different targets can use different intervals. The 160 strict tiles cover the required cases through 11,880,262,287. Sixteen inclusive tiles cover 261,669,010 through 456,252,876. Above that point the strict result suffices.
5. [Gaps65.lean](Gaps65.lean) converts the two finite covers to the premises of the reduction. Both are discharged in the final theorem. Lean reports only propext, Classical.choice and Quot.sound.

## Reproduce the proof

The ZIP is self-contained apart from Python 3.10+ and the full Lean 4.24.0 installation with Lean and Std. It contains 5,358 Lean modules, including the 4,851 dependencies shared with the 7/6 proof. In a checkout, the shared modules remain in the seven-six tree. The preparation script verifies digests and creates a flat build directory. Keep this proof separate from the earlier conditional module of the same name under six/lean.

| Starting point | Check the source inventory | Build from fresh sources |
|---|---|---|
| Extracted proof ZIP | `python -I -B source_replay.py --files` | `python -I -B source_replay.py 2` |
| Repository root | `python -I -B six-five/prepare.py --files` | `python -I -B six-five/prepare.py 2` |

Check the ZIP against its published SHA-256 before extraction. Put Lean 4.24.0 on PATH. No Mathlib, pip packages or network access are needed for the build. Allow hours, several GiB of RAM per worker and at least 40 GiB of working disk space. Use one worker on a constrained machine. A STOP file beside source_replay.py prevents further launches. A timeout is inconclusive.

A complete check must exit successfully, print the statement and axiom lists and end with `PASS Reader65 5358 modules`. The inventory command checks hashes, pinned source identity and structure. It cannot certify proofs or authenticate its own script. Check the external ZIP digest first. The replay uses the Lean kernel and its built-in natural number arithmetic. DigitsTree.lean computes candidate bitmaps. The kernel checks their equality with the defining subset calculation.

## How AI was used

Pavol Kumorovitz chose which ratios to pursue and used short animated examples to understand the effect of equality. AI agents shared mathematical notes and checking tools through a local research workspace. Separate assignments developed the finite search and the Lean verifier. One implementation generated candidate windows and another replayed their arithmetic. A negative control removed the only witness from a small valid certificate. Lean rejected the altered case. The proof uses the checked terms, with no assumption that the search program is correct.

Code and proofs were produced and checked by AI systems. Directed by Pavol Kumorovitz.

The original proof and replay code are available under the [MIT license](https://github.com/PavolKum/smooth-sums/blob/v1.2.0/LICENSE). The doubling construction builds on [Dominik M. B.](https://doi.org/10.5281/zenodo.25162011). See the [repository attribution](https://github.com/PavolKum/smooth-sums/blob/v1.2.0/NOTICE.md) for prior work and license details.
