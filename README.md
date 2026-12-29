# Smooth Sums · Distinct 5-smooth integers with bounded ratios

**How much does one equality sign matter?** Let the largest piece be at most 20% bigger than the smallest. The last impossible sum is **261,669,009**. Require the difference to be strictly less than 20% and the last gap jumps to **456,252,876**.

[The two 6/5 theorems](six-five/Reader65.lean) · [Proof ZIP and checksum](https://github.com/PavolKum/smooth-sums/releases/tag/v1.2.0) · [How the proof works](six-five/README.md) · [Agent README](README-AGENTS.md)

How close in size can the pieces of a sum be? Pick different positive integers made by multiplying 2, 3 and 5, in any combination. You may use 1. Each piece can appear only once.

Try **69 = 20 + 24 + 25**. The largest piece is exactly 25% bigger than the smallest. Allow that much room and the sum works. Require even a little less and **no choice of pieces works**. [Lean checks the exclusion](six/negative/Strict69.lean).

[![For the target 11,880,262,287, a spread of 7/6 fails. At exactly 2560/2187 a sum of sixteen terms works.](figures/threshold.svg)](Explore.html)

[Interactive graph · open Explore.html from a checkout](Explore.html) · [Machine-readable results](results.json) · [Research Notes](https://github.com/PavolKum/research-notes)

## When do the gaps end?

Allow a largest term at most **4/3** of the smallest. The number 85,211 cannot be made. The next one works with just two pieces, 41,472 + 43,740. From there on every positive integer has a representation. Tightening the limit to **5/4** moves the last gap more than fifty times farther out.

| Allowed ratio | Positive integers missed | Last gap | Every integer works from | Lean theorem |
|---|---:|---:|---:|---|
| 4/3 | [1,547](four-thirds/exceptions.txt) | 85,211 | 85,212 | [E43.result](four-thirds/Result.lean) |
| 5/4 | [72,206](five-four/exceptions_54.txt) | 4,820,631 | 4,820,632 | [E54.final](five-four/lean/Final54.lean) |
| 6/5 inclusive | Count outside this proof | 261,669,009 | 261,669,010 | [SixFifths.inclusiveCutoff](six-five/Reader65.lean) |
| 6/5 strict | Count outside this proof | 456,252,876 | 456,252,877 | [SixFifths.strictCutoff](six-five/Reader65.lean) |
| 7/6 | Count outside this proof | 11,880,262,287 | 11,880,262,288 | [SmoothSums.cutoff](seven-six/ReplayResult.lean) |

The 4/3 and 5/4 results classify the entire exception set, including the count. The 6/5 and 7/6 results prove the last failures and coverage of all larger integers. At 7/6 the inclusive and strict rules agree because a ratio of exactly 7/6 would require a factor of seven. Lean 4.24.0 checked all four ratios.

## The number that equality rescues

**456,252,876** has a [sixteen-term representation](six/negative/Neighbors.lean). Its smallest piece is 26,214,400 and its largest is 31,457,280. The largest is exactly six fifths of the smallest. With the strict inequality, Lean rules out every alternative. The [6/5 proof](six-five/README.md) uses the [7/6 theorem](seven-six/ReplayResult.lean) for the infinite tail and checks the intervening ranges separately.

## The exact tipping point for one number

For **11,880,262,287**, a spread of 7/6 is too small. The precise minimum ratio is **2,560/2,187**. The [sixteen terms](six/negative/First7Sum.lean) range from 680,244,480 to 796,262,400. The [threshold proof](six/lean/First7.lean) rules out every smaller positive rational ratio. If the inequality must be strict, equality at the threshold fails too.

A second proof rules out [149 distinct totals at 7/6](six/lean/LateJoin.lean). These are individual exclusions. The list is incomplete. The [agent guide](README-AGENTS.md) also points to individual failures and successful sums at 19/16, 32/27 and 13/11.

## How far can 7/6 move?

Tighten the rule from 7/6 to 729/625 and **every attainable total stays attainable**. Tighten any further and 1,354 drops out. Lean proves that [exactly this interval](seven-six/ReplayResult.lean) of inclusive rational bounds gives the same set of sums as 7/6.

> 729/625 ≤ r < 4,782,969/4,096,000

At the excluded right endpoint, 4,096,000 + 4,782,969 makes 8,878,969 possible. The tipping point for that number comes earlier than the one in the graph above.

The [middle proof](seven-six/MiddleDone.lean) covers the gap above the last exception. The [upper proof](seven-six/InitialDone.lean) verifies three starting groups and carries the argument to infinity. A clean offline Linux build reproduced all 4,851 modules of the 7/6 proof after the Windows build.

## Check the work

For the [standalone 6/5 proof ZIP](https://github.com/PavolKum/smooth-sums/releases/tag/v1.2.0), verify the checksum, extract it and run `python -I -B source_replay.py 2`. This includes the 7/6 proof.

For the [standalone 7/6 proof ZIP](https://github.com/PavolKum/smooth-sums/releases/tag/v1.1.0), extract it and run `python -I -B source_replay.py 4`. Allow hours for the full check. For a quick check of the Git checkout, use Python 3.10+ and Lean 4.24.0 on PATH from the repository root.

```sh
python -I -B verify.py
python -I -B six/replay.py quick
```

The first command checks the files and example sums. The second runs Lean, including a deliberately false claim that must be rejected. [Full rebuild instructions](README-AGENTS.md) cover the longer proofs.

## Context and credit

This is a fixed-ratio question in additive number theory related to [Erdős problem 123](https://www.erdosproblems.com/123). For the earlier eventual-existence result see [Hou, Shakov, Kudeba and Principia Harness](https://github.com/antoshashakov/Principia-Math-Solutions/tree/933af0bf8acc32e5be785319e9864e6dc5b24cea/erdos123). The doubling method builds on [Dominik M. B.](https://doi.org/10.5281/zenodo.25162011). See also the [earlier 4/3 paper](https://doi.org/10.5281/zenodo.25615086) and [prior-work review](https://github.com/PavolKum/research-notes/blob/11feb5dd8dc3b8504352914b777c282fe84a30d0/smooth-sums/PRIORITY.md). No historical priority or peer review is claimed.

Code and proofs were produced and checked by AI systems. Directed by Pavol Kumorovitz.

[Licence and attribution](NOTICE.md) · [Citation](CITATION.cff)
