# Day 24: Pandas Merging DataFrames

Part of my 100 Days of Machine Learning learning journal. These are my own
study notes and practice code for this day, written in my own words.

## What this topic is about

Today is about inner, left, right, and outer joins between DataFrames. The goal is to understand the idea well enough to
explain it simply, use it in code, and know where it fits in a real machine
learning project. Small, correct examples matter more than memorised
definitions, so the practice file builds the core idea step by step on
synthetic data and prints the result.

## Key concepts

- Labelled rows and columns
- Filtering with boolean masks
- Group summaries
- Careful handling of missing values
- How pandas merging dataframes connects to the days before and after it in this journal

## Worked example

Example: `df[df['marks'] >= 60]` keeps only the rows where marks are at least 60.

## Practice file

`practice.py` contains an original, runnable Python demo for this topic.
It creates small synthetic data, applies the main idea of pandas merging dataframes,
and prints the output so the result can be checked by running:

```bash
python practice.py
```

## Source credit

Learning reference (my fork): https://github.com/Pururajchauhan/100-days-of-machine-learning
The original course material belongs to its original author. The notes and
code in this repository are my own original practice, not copied material.
