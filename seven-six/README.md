# The last impossible sum at 7/6

**11,880,262,287 fails. Every integer from 11,880,262,288 onward works.** Lean proves both statements, with the ratio bound interpreted either strictly or inclusively.

Choose a nonempty set of distinct positive integers whose only possible prime factors are 2, 3 and 5. The integer 1 is allowed. The sum is admissible if the largest term is at most 7/6 of the smallest. No two allowed terms have ratio exactly 7/6, since that would require a factor of seven.

The same collection of totals is obtainable at precisely these **inclusive rational bounds** r.

> 729/625 ≤ r < 4,782,969/4,096,000

At the left endpoint, 625 + 729 makes 1,354. Tightening further loses that number. At the excluded right endpoint, 4,096,000 + 4,782,969 makes 8,878,969, a number impossible at 7/6.

## Inspect the claims

[ReplayResult.lean](ReplayResult.lean) gives the definitions and the four final declarations. The code uses exponent triples throughout its public statements.

| Theorem in SmoothSums | What it establishes |
|---|---|
| `cutoff` | Exact last exception for the inclusive rule at 7/6 |
| `strictCutoff` | Exact last exception for the strict rule at 7/6 |
| `sameTotals` | Exact half-open interval of inclusive rational bounds giving the same set of sums |
| `cutoffAtLower` | Exact last exception for the inclusive rule at 729/625 |

Both finite premises from the earlier argument have proofs here. None of these declarations assumes a coverage calculation supplied by another program. The complete **count** of smaller failures is outside these theorems.

## Replay

Install the full Lean 4.24.0 distribution including Lean and Std, and Python 3.10 or later. Put Lean on PATH or set LEAN to its executable. No Mathlib or pip packages are needed.

Download the [standalone ZIP and SHA-256](https://github.com/PavolKum/smooth-sums/releases/tag/v1.1.0). Verify the detached checksum, extract into a fresh directory, and run these commands from the extracted folder.

```sh
python -I -B source_replay.py --files
python -I -B source_replay.py 4
```

From a **Git checkout** the generated modules are grouped by proof step for browsing. Run `python -I -B seven-six/prepare.py --files` or `python -I -B seven-six/prepare.py 4` from the repository root. The helper reconstructs the flat import layout for the same driver. Use only one of the two replay routes.

The inventory check validates hashes, import order, reachability and interval counts. Only the full command compiles all 4,851 modules. Allow hours and reserve 40 GiB of working storage. Omit the worker count to use a single worker. The driver runs the largest tables separately and disables asynchronous command elaboration to limit memory use. If Linux kills a compiler without diagnostic output it retries that module once in isolation and reduces concurrency. An interrupted or failed build establishes no result.

## How the proof works

1. **Exclude one integer.** [Reject.lean](Reject.lean) checks possible minimum terms and rules out the target by sums and divisibility. The PartSevenP modules check its concrete certificates.
2. **Cover the finite gap.** [MiddleDone.lean](MiddleDone.lean) joins 468 overlapping blocks. [FirstFailure.lean](FirstFailure.lean) uses strong induction. If a smaller quotient above the cutoff has a sum, multiplying every term by 2, 3 or 5 gives a sum for its multiple. Multiples at the boundary still need direct proof.
3. **Reach infinity.** [InitialDone.lean](InitialDone.lean) joins 118 blocks into three starting groups covering 559,757,911,500 distinct totals. [SevenEnd.lean](SevenEnd.lean), [Reach.lean](Reach.lean) and [Four.lean](Four.lean) extend coverage indefinitely by doubling.
4. **Combine the results.** [LastDone.lean](LastDone.lean) connects the rejection, middle and upper tail. [SharpDone.lean](SharpDone.lean) supplies the interval of equivalent rational bounds.
5. **Check a block.** [Ribbon.lean](Ribbon.lean) splits terms by divisibility and proves the subset bitmap is sound. [DigitsTree.lean](DigitsTree.lean) supplies numeral hints. Lean checks the assembled bitmap against the defining computation. [Tiles.lean](Tiles.lean) proves that a set bit certifies a sum inside one permitted window. Each target may use a different window. Terms from different windows cannot be pooled into one witness.

## Reproduction and credit

On 27 December 2026 the full proof built on Windows and again from source in an offline Linux x86-64 container using Lean 4.24.0 and Python 3.11.2. The clean Linux build took 8,556 seconds with four workers and a 14 GiB memory limit. The released Lean files and replay driver are byte-identical to the tested inputs. Release documentation and manifests were prepared separately. The predicate definitions, all four statements and axiom reports matched. The only reported axioms are propext, Classical.choice and Quot.sound. Both builds use the same Lean kernel.

For context see the [4/3 preprint](https://doi.org/10.5281/zenodo.25615086), the [earlier formal existence theorem](https://github.com/antoshashakov/Principia-Math-Solutions/tree/933af0bf8acc32e5be785319e9864e6dc5b24cea/erdos123), and the [doubling argument of Dominik M. B.](https://doi.org/10.5281/zenodo.25162011). No historical priority or peer review is claimed.

Code and proofs were produced and checked by AI systems. Directed by Pavol Kumorovitz. [Licensing and attribution](https://github.com/PavolKum/smooth-sums/blob/v1.1.0/NOTICE.md).
