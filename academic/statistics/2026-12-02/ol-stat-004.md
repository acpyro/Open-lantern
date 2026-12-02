# Chapter 4 — Sampling distributions
AI-assisted draft — not independently reviewed. Stable ID: ol-stat-004. Original instructional material; not a published edition.

## Objectives
Distinguish data distributions from sampling distributions; derive the mean and variance of a sample mean; enumerate a small sampling distribution; select a finite population correction; assess a normal approximation; calculate the standard error of a proportion; explain why precision is not representativeness.

## 4.1 — From observations to estimates
A factory wants to estimate the mean diameter of a production process. Measuring one component tells us about that component, not the entire process. Measuring a random sample and averaging gives an estimate of the process mean. Another sample will generally yield another estimate. The distribution of these possible estimates, under a specified sampling design, is the sampling distribution. It is not the histogram of the measured components. The population parameter is fixed in this model; the statistic varies before sampling.

Suppose a process produces measurements with mean 100 and standard deviation 20. A single observation may differ substantially from 100. An average of 25 independent observations has standard error 4. An average of 100 has standard error 2. These numbers describe the variability of averages, not the variability of individual products. A specification for individual products must not be evaluated using the standard error of an average as though it were the product standard deviation.

## 4.2 — Deriving the standard error
Let X1 through Xn be independent observations with common mean mu and finite variance sigma squared. Their average is their sum divided by n. Linearity of expectation gives E(mean) = mu. Independence makes the variance of the sum equal to n times sigma squared. Dividing the sum by n divides its variance by n squared. Thus Var(mean) = sigma squared / n and SE(mean) = sigma / sqrt(n). The mean is unbiased under this model, but an individual estimate need not equal the parameter.

When sigma is unknown, the sample standard deviation s gives an estimated standard error s / sqrt(n). It is an estimate, not the known theoretical value. Chapter 5 will explain why this distinction matters for confidence intervals. The formula is not generally valid for dependent observations: covariance terms enter the variance of a sum. For example, consecutive readings from a slowly drifting sensor may be positively correlated. Treating them as independent can understate uncertainty.

## 4.3 — Enumerating an exact distribution
Draw twice independently with replacement from the equally likely values 2, 4 and 6. The nine ordered pairs produce means as follows:

| First draw | Second draw | Mean |
|---|---|---|
| 2 | 2 | 2 |
| 2 | 4 | 3 |
| 2 | 6 | 4 |
| 4 | 2 | 3 |
| 4 | 4 | 4 |
| 4 | 6 | 5 |
| 6 | 2 | 4 |
| 6 | 4 | 5 |
| 6 | 6 | 6 |

Each pair has probability 1/9. Means 2, 3, 4, 5 and 6 have respective probabilities 1/9, 2/9, 3/9, 2/9 and 1/9. The population mean is 4 and its variance is 8/3. The sampling distribution has mean 4 and variance 4/3, so its standard error is about 1.155. This is an exact discrete distribution, not a normal curve. A bar chart would have its tallest bar at 4, with symmetric shorter bars on either side; the table provides the same information without requiring a graphic.

## 4.4 — Normal approximation
If the observations are independent normal variables with the same mean and variance, their mean is exactly normal. For independent identically distributed observations with finite positive variance, the central limit theorem instead says that the standardized sample mean approaches the standard normal distribution as n increases. It does not say that the original observations become normal. Nor does it establish a universal sample size that works for every distribution.

For a normal population with mean 100 and standard deviation 20, the mean of 25 independent draws has standard error 4. The probability that this mean exceeds 108 equals the probability that a standard normal variable exceeds 2, approximately 0.02275. This is a probability about the sampling procedure before observing the data, not a statement about an unknown parameter after observing a sample. For a strongly skewed population, check the suitability of a normal approximation rather than applying a fixed threshold blindly.

## 4.5 — Finite populations
In simple random sampling without replacement from a population of N equally weighted units, with N greater than one and population variance defined using denominator N, the standard error of the sample mean is sigma / sqrt(n) times sqrt((N-n)/(N-1)). This correction reflects the dependence between draws. For N=100, n=25 and sigma=20, the corrected standard error is 4 times sqrt(75/99), approximately 3.482. At n=N the sampling uncertainty about the finite population mean is zero. Measurement error and missing data can still affect the result. If the target is a future process rather than this fixed population, measuring every current unit does not remove all uncertainty about that future process.

## 4.6 — Proportions
For n independent Bernoulli trials with common success probability p, the count X is binomial and the sample proportion X/n has mean p and standard error sqrt(p(1-p)/n). For p=0.4 and n=100 this is approximately 0.049, or 4.90 percentage points. The expected counts of successes and failures are 40 and 60. A common introductory guideline for a normal approximation is that both expected counts are at least ten. This is a heuristic, not a guarantee. For p=0.02 and n=100, the expected success count is only two; prefer an exact binomial calculation for probabilities.

## 4.7 — Design before calculation
Imagine a survey of internet access conducted only through an online form. Even a very large response count may omit households without reliable internet. Increasing the sample size can reduce random variability but cannot by itself repair coverage bias. Define the target population, identify a sampling frame, choose a defensible selection method and document nonresponse. A narrow interval around a biased estimate can be misleading. Keep a record of measurement units, exclusions and assumptions before interpreting any result.

## 4.8 — Python laboratory
Use only synthetic values. The following program enumerates the nine ordered pairs and verifies the exact distribution. Python 3 standard library only.

```python
from itertools import product
from collections import Counter
from statistics import mean, pvariance
from math import isclose

population = [2, 4, 6]
means = [mean(pair) for pair in product(population, repeat=2)]
counts = Counter(means)
assert dict(counts) == {2: 1, 3: 2, 4: 3, 5: 2, 6: 1}
assert mean(means) == 4
assert isclose(pvariance(means), 4/3)
for value, count in sorted(counts.items()):
    print(value, count / len(means))
```

Expected output probabilities, in order, are approximately 0.1111, 0.2222, 0.3333, 0.2222 and 0.1111. Change repeat to three, remove the assertions specific to two draws, and predict the new variance before running. There are 27 ordered triples; the variance should be 8/9. Explain why enumeration grows exponentially and why simulation may be preferable for larger samples.

## 4.9 — Exercises
1. A population standard deviation is 24. Find the standard error for 36 independent draws.
2. How must sample size change to halve standard error?
3. For the population in section 4.3, find the probability that the mean of two draws is at least 5.
4. A finite population has N=101, sigma=10 and n=25. Find the corrected standard error.
5. For p=0.02 and n=100, explain why a normal approximation deserves caution.
6. A voluntary survey has 10,000 responses. Explain why this alone does not establish representativeness.
7. A sample of 25 independent measurements has s=10. Find the estimated standard error and explain why it is estimated.
8. A normal population has mean 100 and sigma=20. Find the probability that a mean of 100 independent draws exceeds 104.

## 4.10 — Solutions
1. 24/6 = 4.
2. Quadruple n, holding sigma and sampling assumptions fixed.
3. Three of nine pairs yield means 5 or 6; probability 1/3.
4. 10/5 times sqrt(76/100) = approximately 1.744.
5. Expected successes equal two, below the common guideline of ten; use the binomial distribution.
6. Volunteers may systematically differ from nonrespondents. Sample size does not establish coverage or eliminate self-selection.
7. 10/5 = 2; the population standard deviation is unknown and s varies across samples.
8. SE=2; standardized threshold is 2; upper tail probability approximately 0.02275.

## Glossary
Parameter: numerical feature of a population or model. Statistic: numerical function of sample observations. Sampling distribution: probability distribution of a statistic under repeated sampling. Standard error: standard deviation of that distribution. Bias: difference between expected estimator and target parameter. Finite population correction: adjustment to sampling variance for sampling without replacement. Bernoulli trial: binary outcome with a specified success probability. Central limit theorem: limiting normality of standardized sums under suitable assumptions.

## References and reuse
Penn State STAT 414, lesson 26: https://online.stat.psu.edu/stat414/Lesson26 — free reading, redistribution terms not established; link only.
MIT 18.05, probability readings: https://ocw.mit.edu/courses/18-05-introduction-to-probability-and-statistics-spring-2022/resources/readings/ — supplemental reading; course license CC BY-NC-SA as stated at https://openlearninglibrary.mit.edu/courses/course-v1%3AMITx%2B18.05r_10%2B2022_Summer/about ; attribution, noncommercial use and share-alike required for adaptations. No third-party text or figures reproduced.
