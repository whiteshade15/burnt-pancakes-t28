# Burnt pancakes: T(28) = 43

T(n) is the smallest number of prefix flips that turns the burnt stack -1, -2, ..., -n (smallest pancake on top, every burnt side up) into 1, 2, ..., n. A flip of size k reverses the top k pancakes and turns each of them over.

**Result: T(28) = 43.**

- **Upper bound (new here):** `solutions.txt` contains two different sequences of 43 flips that sort the stack of 28. Each number is the size of a flip, counted from the top.
- **Lower bound (known):** at least 3n/2 + 1 flips are needed, which gives 43 for n = 28 (Cibulka, 2011).

Before this, the sources we read left T(28) as 43 or 44. For even n, the value is either 3n/2 + 1 or 3n/2 + 2 (Jäger and Oijid, 2026). We made only a quick literature search, so an earlier unpublished result is possible.

## Check it

The two checkers share no code. Both print `28 43 OK` for each sequence.

```
while read -r s; do python3 verify.py 28 "$s"; done < solutions.txt
awk -v n=28 -f verify2.awk solutions.txt
```

## How it was found

The sequences come from a computer search, written and run with the help of Claude (Anthropic). The search uses two facts:

- In a sequence of 3n/2 + 1 flips, every flip must raise Cibulka's potential by its maximum, 4/3.
- Turning over every pancake in place commutes with every flip. So each rotation of a solution, and its reversal, is also a solution, and every part of the sequence must meet the same condition.

The same program finds the 37 flips for n = 24 and the 40 flips for n = 26 published by Jäger and Oijid. For n = 28 it stopped at its first successful stage, 5 of 128, so the total number of solutions is not known.

## References

- J. Cibulka, *On average and highest number of flips in pancake sorting*, Theoretical Computer Science 412 (2011), 822-834. https://doi.org/10.1016/j.tcs.2010.11.028
- G. Jäger, N. Oijid, *Exact number of flips required to sort a burnt stack of pancakes*, 2026. https://arxiv.org/abs/2601.09447
- OEIS A078942. https://oeis.org/A078942

Author: Cyrus White (whiteshade15)
