# Verification guide · Smooth Sums v1.2.0

Start with the [visual overview](README.md) or parse [results.json](results.json). Each selected statement has a relative source path, a Lean declaration, a scope and a list of hypotheses. Read the actual signature before quoting a result.

## Reproduce both 6/5 cutoffs

Start at [Reader65.lean](six-five/Reader65.lean). `SixFifths.inclusiveCutoff` and `SixFifths.strictCutoff` spell out the two rules. Both follow from the unconditional [SixFifths.cutoffs](six-five/Final65.lean). The inclusive cutoff is 261,669,009 and the strict cutoff is 456,252,876. Counts of all smaller misses are outside the claim.

The [release](https://github.com/PavolKum/smooth-sums/releases/tag/v1.2.0) includes an independently downloadable SHA-256 file. Verify that digest before extraction, then run `python -I -B source_replay.py --files` and `python -I -B source_replay.py 2`. From Git, run `python -I -B six-five/prepare.py 2`. Require exit zero, the two statements, the axiom lists and `PASS Reader65 5358 modules`. The [verification guide](six-five/README.md) distinguishes the two coverage obligations and the shared 7/6 tail. The file six/lean/Final65.lean is an older conditional theorem. Keep it separate from six-five/Final65.lean.

## Reproduce the unconditional 7/6 result

The entry point is [seven-six/ReplayResult.lean](seven-six/ReplayResult.lean). The four final declarations in namespace `SmoothSums` are `cutoff`, `strictCutoff`, `sameTotals` and `cutoffAtLower`. They report only propext, Classical.choice and Quot.sound. The 7/6 count is outside their scope.

Download the [ZIP and checksum](https://github.com/PavolKum/smooth-sums/releases/tag/v1.1.0), check the SHA-256, then extract. Run `python -I -B source_replay.py --files` for integrity and `python -I -B source_replay.py 4` for the kernel build. From Git, use `python -I -B seven-six/prepare.py 4` to restore the flat module layout and run the same driver. Require exit zero, the four expected statements and axiom lists, and the final line `PASS ReplayResult 4851 modules`. See [the full guide](seven-six/README.md).

## Definitions

A 5-smooth integer has the form 2ⁱ3ʲ5ᵏ for nonnegative integers i, j and k. The sum must have at least one term. All terms must differ. For a rational bound p/q with q positive, require q·u ≤ p·v for every ordered pair of terms u, v. The strict version uses < instead. One term is allowed subject to this same constraint.

In [Reject.Fits](six/negative/Reject.lean) the third argument is 0 for inclusive and 1 for strict. The fourth argument is the target. [Join.fits_iff_rep](six/lean/Join.lean) aligns the inclusive predicate with [Oct.Rep](six/lean/Oct.lean). The two conventions agree at 7/6 because no admissible term has a factor of seven. Other ratios can behave differently.

## What to trust

| Scope in JSON | Meaning |
|---|---|
| complete | All positive failures, their number and maximum. Only inclusive 4/3 and 5/4 qualify. |
| cutoff | Exact last exception and coverage of all larger integers. No census is asserted. |
| ratio_interval | Necessary and sufficient inclusive rational bounds for identical sets of attainable totals. |
| single_failure | Exclusion of one integer. A declaration named lastFails alone proves no maximality. |
| witness | One explicit sum with the stated bound. |
| single_threshold | Exact change for a single target. Positive rational denominator required. |
| finite_subset | Every listed integer fails. No completeness conclusion. |
| equivalence | Both rules have identical membership at the indicated ratio. |
| conditional | An intermediate implication with the local premises listed in its type. The final 7/6 theorems discharge both. |

A successful replay checks proofs with the Lean kernel. The standard axioms used across the proofs are propext, Classical.choice and Quot.sound. No external interval computation is installed as an axiom. Source digests detect file changes. The JSON, display, decimal lists and Python checks are aids to inspection.

## Quick path

Use a fresh extraction or checkout. Use Python 3.10+ and Lean **4.24.0** with the core distribution and Std. No Mathlib or pip packages are needed. Set PATH to the compiler's bin directory. The toolchain file also identifies the version for elan. Provision the compiler first if you need an offline run. Do not pass -O to Python.

From the repository root, run these separately and stop on the first failure.

```sh
python -I -B verify.py
python -I -B six/replay.py quick
```

The first checks the manifest, declaration references, exception lists and explicit examples. It does not call Lean. The second runs the checker, selected small cases, the sixteen-term sum and a deliberately false certificate in [TrueSum.lean.fail](six/negative/TrueSum.lean.fail). The checker must reject the assertion that 69 fails under inclusive 5/4. The quick path omits the long computations.

## Earlier results and supporting replays

These commands start fresh builds. Files in build-* are local scratch. Keep the proof trees separate because they reuse some module names. Time and memory vary. A timeout is inconclusive. To extend the replay drivers' timeout limits without editing source files, set the environment variable `SUMS_TIMEOUT_SCALE` to an integer multiplier such as 3. The serial 5/4 replay has no built-in time limit.

| Command from the repository root | Claims and checks |
|---|---|
| `python -I -B four-thirds/replay.py` | [E43.result](four-thirds/Result.lean), eight modules, decimal list and six adverse controls |
| `python -I -B five-four/replay.py` | [E54.final](five-four/lean/Final54.lean), 102 modules in manifest order, then the decimal export |
| `python -I -B five-four/parallel.py 4` | Alternative 5/4 build using four workers and the same dependency graph |
| `python -I -B six/replay.py points` | Exclusions and neighboring witnesses at inclusive and strict 6/5, 19/16, 13/11 and both rules at 32/27 |
| `python -I -B six/replay.py critical` | [First7.closedRule and openRule](six/lean/First7.lean), including the exact lower exclusion and a sum at equality |
| `python -I -B six/replay.py descent --jobs 4` | Regenerate 21 groups of three negative proofs, then [all63 and all149](six/lean/LateJoin.lean), [distinctness and size](six/lean/Descend.lean). Allow substantial time and disk space. |
| `python -I -B six/replay.py tails` | Tail implications for both 6/5 conventions, 13/11 and 7/6, the [split](six/lean/Split.lean) and [first-failure reduction](six/lean/FirstFailure.lean) |
| `python -I -B six/replay.py joined` | [Join.last7](six/lean/CloseSeven.lean), both conventions and the individual negative proof with successful neighbors |
| `python -I -B six/replay.py interval` | [Plateau.exactInterval](six/lean/SharpRange.lean) and both endpoint examples |

For all the six/ stages use `python -I -B six/replay.py all`. This covers the v1.0.0 components and omits the new finite proofs. Use the seven-six/ instructions above for the full 7/6 result. Run the separate commands above for 4/3 and 5/4.

The late proof generator takes [63 integers](six/evidence/late7.txt) as goals and supplies untrusted lists to [Reject.Many](six/negative/Many.lean). Lean checks coverage of the possible terms and eliminates every candidate subset. The proof of [multiplication](six/lean/Descend.lean) gives further exclusions by contraposition. The resulting 149 include the 63 original targets. [LateJoin](six/lean/LateJoin.lean) imports generated modules, so compiling it alone will fail. The driver also splits large sources into imports at declaration boundaries to control peak memory.

## How the coverage premises are handled

[InitialDone](seven-six/InitialDone.lean) and [MiddleDone](seven-six/MiddleDone.lean) discharge the following two 7/6 premises. [LastDone](seven-six/LastDone.lean) and [SharpDone](seven-six/SharpDone.lean) apply the resulting theorems. The earlier 6/5 and 13/11 implications below retain their own assumptions. The final 6/5 result follows a different route through the 7/6 cutoff.

* [Oct.Four.Initial](six/lean/SevenEnd.lean) requires each target in three finite intervals to be expressible using a single listed window for its group. The chosen window can depend on the target. See [the lists](six/lean/SevenLists.lean).
* [Join.Middle 11880262287](six/lean/Join.lean) requires coverage of every integer from 11,880,262,288 through 365,897,128,499. [Join.reduction](six/lean/FirstFailure.lean) reduces which targets need direct checking. It does not prove that the checks succeed.
* The [last-gap implication](six/lean/CloseSeven.lean) and [exact interval](six/lean/SharpRange.lean) require both. The [tighter tail](six/lean/Tight.lean) takes `Oct.Tight.Initial`. [Plateau.promote](six/lean/SharpEnd.lean) derives that premise from `Oct.Four.Initial` by comparing the lists. The exact threshold for one number and the 149 failures need neither.
* The earlier 6/5 tail implications require ten [inclusive half-bands](six/lean/Final65.lean) or nine [strict half-bands](six/lean/StrictFinal.lean). The 13/11 tail requires nine [finite bands](six/lean/WindowEnd.lean). These implications do not supply a census.

The conditional 6/5 assumptions in the index reproduce the local `bands` parameters in the declarations. Some source comments retain names of the original generators. The resulting terms are included directly. You do not need those generators for the replay. The build drivers generate smaller compilation units from the hashed sources, so the hash of a generated piece differs from the original module.

When reporting a discrepancy, record the tag, command, OS, compiler version, failing declaration and smallest counterexample available. Distinguish a missing prerequisite from a rejected theorem. See [attribution](NOTICE.md).
