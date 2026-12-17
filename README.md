# ML vs Neural Networks

> **Temporary README.** Replace with the final version before submission.

Coursework for **Machine Learning and Its Applications** (PPA), Magister Kecerdasan Artificial (MKA), Universitas Gadjah Mada (UGM).

- **Author:** Anjar Tiyo Saputro, S.Kom
- **Supervisor:** Rifki Afina Putri, S.T., M.S., Ph.D.

## Topic

When do neural networks beat traditional machine learning, and when do they not? Logistic regression, gradient-boosted trees and an MLP are compared under one protocol on a tabular dataset (Adult Income) and an image dataset (Fashion-MNIST).

## Experiment

- **Datasets:** D1 Adult Income (tabular, 70/15/15 stratified split) and D2 Fashion-MNIST (10,000 train / 2,000 validation from the first 60,000 rows; last 10,000 rows as test).
- **Models:** M1 Logistic Regression (L2), M2 HistGradientBoosting, M3 MLP (ReLU, Adam, early stopping).
- **Protocol:** at most 5 hyperparameter configurations per model. Selection by validation macro-F1, then a single test evaluation. `random_state=42` everywhere.
- **Outputs:** `table1.csv` (test results) and `figure1_confusion_matrices.png` (confusion matrices of the best model per dataset).

The notebook is meant to run on Google Colab (CPU). Notebook outputs will be added after the Colab run finishes.

## Structure

```
notebooks/
└── Assignment_26_590436_PPA_07400_Anjar-Tiyo-Saputro.ipynb   # experiments (outputs pending)
reports/
├── Assignment_26_590436_PPA_07400_Anjar-Tiyo-Saputro.tex     # LaTeX source
└── output/                                                    # built PDF
Makefile
```

## Build the report

Requires `pdflatex` and `latexmk`.

```bash
make report         # builds reports/output/<name>.pdf
make clean-report   # removes build files, keeps the PDF
```
