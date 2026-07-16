# Downloading the Malawi L2SWBM COPULA Project

## Option 1: Clone the Repository (Recommended)

To download the complete project, open a terminal (or Git Bash) and run:

```bash
git clone git@github.com:rrubangu/Malawi_L2SWBM_COPULA_Synthetic_Training.git
```

Then move into the project folder:

```bash
cd Malawi_L2SWBM_COPULA_Synthetic_Training
```

The project files will be available locally on your computer.

---

## Option 2: Download ZIP File

1. Go to the GitHub repository page:

   **Malawi L2SWBM COPULA Synthetic Training**

2. Click the green **Code** button.

3. Select **Download ZIP**.

4. Extract the downloaded ZIP file to your desired location.

---

# Project Structure

After downloading, the main folders are:

```
Malawi_L2SWBM_COPULA_Synthetic_Training/

└── Malawi/
    ├── Copula/
    │   ├── code/
    │   ├── data/
    │   ├── output/
    │   └── params/
    │
    └── L2SWBM/
        ├── Code/
        ├── Config/
        ├── Data/
        └── Malawi_Results_Outputs/
```

---

# Requirements

Before running the model, install the required software:

* R (version recommended by the project setup)
* RStudio (recommended)
* Required R packages listed in the project scripts

---

# Running the L2SWBM Model

1. Open RStudio.

2. Open the project file:

```
Malawi/L2SWBM/
```

or open the RStudio project file if available.

3. Review the configuration file:

```
Malawi/L2SWBM/Config/workflow_config.json
```

4. Run the scripts in order:

```
01_Malawi_main_L2SWBM.Rmd
02_Components_L2SWBM.Rmd
03_L2SWBM_Medians_Table.Rmd
04_PER_Histograms_Plots.Rmd
```

---

# Running the COPULA Analysis

Navigate to:

```
Malawi/Copula/code/
```

Run the scripts in sequence:

```
01_Malawi_Copula.Rmd
02_Malawi_Copula_Back2Back_Analysis.Rmd
03_Try_Copula_Final.Rmd
04_Malawi_Copula_Correlation_Validation_Final.Rmd
```

---

# Notes on Large Output Files

#### Large Intermediate Model Files

Large intermediate model objects (`.rds` and `.RData` files) are not included in this GitHub repository because they exceed GitHub's file size limits.

These files are generated during model execution and can be recreated by running the provided workflow scripts.

To reproduce these files:

1. Download the repository.
2. Follow the setup instructions.
3. Run the L2SWBM and COPULA workflows in the specified order.

The generated intermediate files will be saved in the corresponding output directories.

The repository includes all required:

* source code,
* configuration files,
* input datasets,
* and workflow scripts needed to reproduce the analysis.
