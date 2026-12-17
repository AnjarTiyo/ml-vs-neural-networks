REPORT_DIR := reports
SOURCE     := main
# Submission name: Assignment_<no>_<id>_PPA_<no>_<Name>
JOBNAME    := Assignment_26_590436_PPA_07400_Anjar-Tiyo-Saputro
OUT_DIR    := output

.PHONY: report clean-report

# Build reports/output/$(JOBNAME).pdf from reports/$(SOURCE).tex
report:
	cd $(REPORT_DIR) && latexmk -pdf -interaction=nonstopmode -outdir=$(OUT_DIR) -jobname=$(JOBNAME) $(SOURCE).tex
	@echo "PDF: $(REPORT_DIR)/$(OUT_DIR)/$(JOBNAME).pdf"

# Remove LaTeX build files, keep the PDF
clean-report:
	cd $(REPORT_DIR) && latexmk -c -outdir=$(OUT_DIR) -jobname=$(JOBNAME) $(SOURCE).tex
