# Smooth Sums · Distinct 5-smooth integers with bounded ratios

How close in size can the pieces of a sum be? Pick different positive integers made by multiplying 2, 3 and 5, in any combination. You may use 1. Each piece can appear only once.

Try **69 = 20 + 24 + 25**. The largest piece is exactly 25% bigger than the smallest. Allow that much room and the sum works. Require even a little less and **no choice of pieces works**. [Lean checks the exclusion](six/negative/Strict69.lean).

[![For the target 11,880,262,287, a spread of 7/6 fails. At exactly 2560/2187 a sum of sixteen terms works.](figures/threshold.svg)](Explore.html)

[Interactive graph · open Explore.html from the proof ZIP](Explore.html) · [Proof guide for people and agents](README-AGENTS.md) · [Machine-readable results](results.json) · [Research Notes](https://github.com/PavolKum/research-notes)

## When do the gaps end?

Allow a largest term at most **4/3** of the smallest. The number 85,211 cannot be made. The next one works with just two pieces, 41,472 + 43,740. From there on every positive integer has a representation. Tightening the limit to **5/4** moves the last gap more than fifty times farther out.

| Inclusive bound | Positive integers missed | Last gap | Every integer works from | Lean theorem |
|---|---:|---:|---:|---|
| 4/3 | [1,547](four-thirds/exceptions.txt) | 85,211 | 85,212 | [E43.result](four-thirds/Result.lean) |
| 5/4 | [72,206](five-four/exceptions_54.txt) | 4,820,631 | 4,820,632 | [E54.final](five-four/lean/Final54.lean) |

Both theorems classify the **entire** exception set and prove the count and maximum in Lean 4.24.0. The Python files let you inspect the decimal lists and replay the proofs. Each theorem stands independently of those files.

## The exact tipping point for one number

For **11,880,262,287**, a spread of 7/6 is too small. The precise minimum ratio is **2,560/2,187**. The [sixteen terms](six/negative/First7Sum.lean) range from 680,244,480 to 796,262,400. The [threshold proof](six/lean/First7.lean) rules out every smaller positive rational ratio. If the inequality must be strict, equality at the threshold fails too.

A second proof rules out [149 distinct totals at 7/6](six/lean/LateJoin.lean). These are individual exclusions. The list is incomplete. The [agent guide](README-AGENTS.md) also points to individual failures and successful sums at 6/5, 19/16, 32/27 and 13/11.

### Two theorems with conditions

There is a separate question about **all** totals. Under two finite coverage assumptions, Lean proves that 11,880,262,287 is the [last gap at 7/6](six/lean/CloseSeven.lean). Under the same assumptions, [exactly this interval](six/lean/SharpRange.lean) of inclusive rational bounds gives the same set of sums as 7/6.

> 729/625 ≤ r < 4,782,969/4,096,000

One assumption covers 354,016,866,212 consecutive integers. The other concerns three overlapping bands reaching 925,655,039,999. **This release does not prove those assumptions in Lean.** The separate arithmetic runs are outside this proof package. The proof of impossibility for one integer stands independently of the claims about all greater integers.

## Check the work

Download the [proof package](https://github.com/PavolKum/smooth-sums/releases/tag/v1.0.0) or clone the repository. From its root, with Python 3.10+ and Lean 4.24.0 on PATH, run

```sh
python -I -B verify.py
python -I -B six/replay.py quick
```

The first command checks the files and example sums. The second runs Lean, including a deliberately false claim that must be rejected. [Full rebuild instructions](README-AGENTS.md) cover the longer proofs.

## Context and credit

This is a fixed-ratio question in additive number theory related to [Erdős problem 123](https://www.erdosproblems.com/123). For the earlier eventual-existence result see [Hou, Shakov, Kudeba and Principia Harness](https://github.com/antoshashakov/Principia-Math-Solutions/tree/933af0bf8acc32e5be785319e9864e6dc5b24cea/erdos123). The doubling method builds on [Dominik M. B.](https://doi.org/10.5281/zenodo.25162011). See also the [earlier 4/3 paper](https://doi.org/10.5281/zenodo.25615086) and [prior-work review](https://github.com/PavolKum/research-notes/blob/11feb5dd8dc3b8504352914b777c282fe84a30d0/smooth-sums/PRIORITY.md). No historical priority or peer review is claimed.

Code and proofs were produced and checked by AI systems. Directed by Pavol Kumorovitz.

[Licence and attribution](NOTICE.md) · [Citation](CITATION.cff)
