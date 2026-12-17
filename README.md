# ML vs Neural Networks

When do neural networks beat traditional machine learning, and when do they not?

Coursework for **Machine Learning and Its Applications** (PPA), Magister Kecerdasan Artificial (MKA), Universitas Gadjah Mada (UGM).

- **Author:** Anjar Tiyo Saputro, S.Kom (26/590436/PPA/07400)
- **Supervisor:** Rifki Afina Putri, S.T., M.S., Ph.D.

## Overview

Logistic regression, gradient-boosted trees and an MLP are compared under one protocol on a tabular dataset (Adult Income) and an image dataset (Fashion-MNIST).

- **Datasets:** D1 Adult Income (tabular, 70/15/15 stratified split) and D2 Fashion-MNIST (10,000 train / 2,000 validation from the first 60,000 rows; last 10,000 rows as test).
- **Models:** M1 Logistic Regression (L2), M2 HistGradientBoosting, M3 MLP (ReLU, Adam, early stopping).
- **Protocol:** at most 5 hyperparameter configurations per model. Selection by validation macro-F1, then a single test evaluation. `random_state=42` everywhere.

### Headline results (test macro-F1)

| Model | D1 Adult Income | D2 Fashion-MNIST |
|---|---|---|
| M1 LogReg | 0.778 | 0.833 |
| M2 HistGB | 0.815 | 0.873 |
| M3 MLP | 0.793 | 0.861 |

Full results, selected hyperparameters and training times are in Table I of the report.

## Repository structure

```
notebooks/
└── Assignment_26_590436_PPA_07400_Anjar-Tiyo-Saputro.ipynb   # experiments, with saved outputs
reports/
├── main.tex                                                   # report source (IEEE format)
├── figure1_confusion_matrices.png                             # Figure 1, produced by the notebook
└── output/
    └── Assignment_26_590436_PPA_07400_Anjar-Tiyo-Saputro.pdf  # built report
Makefile                                                       # make report
```

## Preconditions

### Notebook (experiments)

- **Python environment:** Google Colab (CPU runtime) was used for the reported results. A local Jupyter setup also works but has not been tested for this repo.
- **Libraries:** `scikit-learn` (the results use **1.6.1**), `pandas`, `numpy`, `matplotlib`, and Jupyter. Colab already includes them.
- **Internet access:** the datasets are downloaded from OpenML with `fetch_openml` (`adult` v2 and `Fashion-MNIST` v1).
- **Time:** expect roughly 25 minutes on a Colab CPU runtime. Most of it is HistGB on Fashion-MNIST (about 5 minutes per configuration).

### Report (LaTeX)

- `pdflatex` and `latexmk` (TeX Live or TinyTeX) and `make`.
- LaTeX packages: `IEEEtran` (TinyTeX: `tlmgr install ieeetran`), `lmodern`, `microtype`, `booktabs`, `tabularx`, `xcolor`, `amsmath`, `hyperref`.
- `reports/figure1_confusion_matrices.png` must exist next to `main.tex`. Without it the PDF shows a placeholder box.

## How to run

### 1. Run the experiments

1. Open `notebooks/Assignment_26_590436_PPA_07400_Anjar-Tiyo-Saputro.ipynb` in Google Colab (File > Upload notebook).
2. Run all cells (Runtime > Run all).
3. Download the files written to the Colab working directory:
   - `figure1_confusion_matrices.png`: copy it to `reports/`.
   - `table1.csv`: the test results table (kept for reference).
4. Download the executed notebook (File > Download > Download .ipynb) to keep the outputs.

To run locally instead:

```bash
pip install scikit-learn==1.6.1 pandas numpy matplotlib jupyter
jupyter notebook notebooks/
```

### 2. Build the report

```bash
make report         # builds reports/output/Assignment_26_590436_PPA_07400_Anjar-Tiyo-Saputro.pdf
make clean-report   # removes LaTeX build files, keeps the PDF
```

`make report` runs `latexmk` inside `reports/`. If the source did not change, `latexmk` skips the rebuild. To force one, run `cd reports && latexmk -pdf -g -outdir=output -jobname=Assignment_26_590436_PPA_07400_Anjar-Tiyo-Saputro main.tex`.

## Notes

- The numbers in the report come from the Colab run of the notebook. A rerun on another machine can give slightly different training times, and scikit-learn versions other than 1.6.1 may change the scores.
- AI assistance is disclosed in the AI Use Statement at the end of the report.
