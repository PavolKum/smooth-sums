# Attribution and licence

Code and proofs were produced and checked by AI systems. Directed by Pavol Kumorovitz.

The [MIT licence](LICENSE) covers the original code, Lean sources and documentation. The original numerical lists, datasets and illustrations are licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Suggested credit is Pavol Kumorovitz, Smooth Sums v1.2.0, with a link to [this release](https://github.com/PavolKum/smooth-sums/releases/tag/v1.2.0). Third-party works retain their original terms.

The 4/3 sources and decimal list are reproduced from [Research Notes](https://github.com/PavolKum/research-notes/tree/11feb5dd8dc3b8504352914b777c282fe84a30d0/smooth-sums) under those terms. The 5/4 proof adapts the earlier checker and adds a residue decomposition. The remaining Lean proofs, certificate inputs, replay programs and diagrams were developed as part of this research. The decimal files contain mathematical integers. The batch generator creates proof terms locally. No external code libraries, compiler binaries, recordings or machine logs are bundled.

The doubling construction builds on [Dominik M. B.](https://doi.org/10.5281/zenodo.25162011). See the [earlier formal existence result](https://github.com/antoshashakov/Principia-Math-Solutions/tree/933af0bf8acc32e5be785319e9864e6dc5b24cea/erdos123), [Shrinking123](https://github.com/hewzhew/Shrinking123) and [the 4/3 paper](https://doi.org/10.5281/zenodo.25615086) for context. The earlier paper's DOI identifies only that paper.

| External dependency | Version used for verification | Date |
|---|---|---|
| Lean and Std, installed separately | 4.24.0 | 27–29 December 2026 |
| Python standard library | 3.11 and 3.14 | 27–29 December 2026 |

The upstream [Lean distribution](https://github.com/leanprover/lean4/tree/v4.24.0) and [Python](https://docs.python.org/3/license.html) have their own licensing terms. The interactive page runs locally in a modern browser without fetching data.
