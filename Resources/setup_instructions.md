# Setup Instructions for AI Ethics Assignment

This guide will help you set up your environment for Part 3 (Practical Audit).

---

## Prerequisites

Before starting, ensure you have:
- Python 3.7 or higher installed
- pip (Python package manager)
- 4GB RAM minimum (8GB recommended)
- Internet connection (to download datasets)

**Check your Python version:**
```bash
python --version
# or
python3 --version
```

If you don't have Python installed, download from: https://www.python.org/downloads/

---

## Option 1: Quick Setup (Recommended)

### Step 1: Create a Virtual Environment (Recommended)

Creating a virtual environment isolates your project dependencies:

**Windows:**
```bash
cd "AI Ethics\Part3_PracticalAudit"
python -m venv venv
venv\Scripts\activate
```

**Mac/Linux:**
```bash
cd "AI Ethics/Part3_PracticalAudit"
python3 -m venv venv
source venv/bin/activate
```

You should see `(venv)` at the start of your command prompt.

### Step 2: Install Required Packages

Copy and paste this command:

```bash
pip install --upgrade pip
pip install aif360 pandas numpy matplotlib seaborn scikit-learn jupyter notebook
```

**Expected installation time:** 3-5 minutes

### Step 3: Verify Installation

Test that everything works:

```bash
python -c "import aif360; print('AIF360 version:', aif360.__version__)"
python -c "import pandas; print('Pandas version:', pandas.__version__)"
python -c "import matplotlib; print('Matplotlib version:', matplotlib.__version__)"
```

If no errors appear, you're ready!

### Step 4: Launch Jupyter Notebook

```bash
jupyter notebook fairness_audit.ipynb
```

This will open your browser with the notebook. Run all cells to verify everything works.

---

## Option 2: Using Anaconda (Alternative)

If you prefer Anaconda/Conda:

### Step 1: Create Conda Environment

```bash
conda create -n ai_ethics python=3.9
conda activate ai_ethics
```

### Step 2: Install Packages

```bash
conda install pandas numpy matplotlib seaborn scikit-learn jupyter notebook
pip install aif360  # AIF360 not available via conda, use pip
```

### Step 3: Launch Notebook

```bash
jupyter notebook fairness_audit.ipynb
```

---

## Option 3: Google Colab (No Local Installation)

If you have installation problems or limited local resources, use Google Colab:

### Step 1: Upload Notebook to Google Drive

1. Go to https://colab.research.google.com/
2. Click: File → Upload Notebook
3. Upload `fairness_audit.ipynb`

### Step 2: Install Dependencies in Colab

Add this cell at the beginning of the notebook:

```python
!pip install aif360
```

Run the cell. The installation will take ~2 minutes.

### Step 3: Run the Notebook

Execute all cells normally. The dataset will download automatically.

**Benefits:**
- No local installation required
- Free GPU access (not needed for this assignment, but nice to have)
- Easy sharing with group members

**Limitations:**
- Requires internet connection
- Sessions timeout after ~12 hours of inactivity

---

## Troubleshooting Common Issues

### Issue 1: `ModuleNotFoundError: No module named 'aif360'`

**Cause:** AIF360 not installed or wrong Python environment

**Solutions:**

1. **Verify you're in the correct environment:**
   ```bash
   which python  # Mac/Linux
   where python  # Windows
   ```
   Should show path inside your `venv` folder

2. **Reinstall AIF360:**
   ```bash
   pip uninstall aif360
   pip install aif360
   ```

3. **Install from source (if pip fails):**
   ```bash
   git clone https://github.com/Trusted-AI/AIF360.git
   cd AIF360
   pip install -e .
   ```

---

### Issue 2: AIF360 Installation Fails with Compiler Errors

**Cause:** Missing C++ build tools (Windows) or Xcode (Mac)

**Windows Solution:**
1. Download Microsoft C++ Build Tools: https://visualstudio.microsoft.com/visual-cpp-build-tools/
2. Install "Desktop development with C++"
3. Restart terminal and retry installation

**Mac Solution:**
```bash
xcode-select --install
```

**Alternative (Skip Compilation):**
```bash
pip install aif360 --no-deps
pip install numpy scipy pandas scikit-learn matplotlib
```

---

### Issue 3: Jupyter Notebook Not Found

**Cause:** Jupyter not installed or not in PATH

**Solution:**
```bash
pip install jupyter notebook
```

**If still not working:**
```bash
python -m notebook fairness_audit.ipynb
```

---

### Issue 4: Kernel Crashes When Running Cells

**Cause:** Insufficient memory or incompatible package versions

**Solutions:**

1. **Restart kernel:** Kernel → Restart & Clear Output

2. **Increase memory allocation (if using virtual machine):**
   - Allocate at least 4GB RAM

3. **Use subset of data:**
   In the notebook, after loading the dataset, add:
   ```python
   df = df.sample(n=2000, random_state=42)  # Use smaller sample
   ```

---

### Issue 5: Dataset Download Fails

**Cause:** Network issue or ProPublica URL changed

**Solution:** Download manually and place in the notebook directory

1. Go to: https://github.com/propublica/compas-analysis
2. Download `compas-scores-two-years.csv`
3. Save to: `Part3_PracticalAudit/compas-scores-two-years.csv`
4. Modify notebook cell:
   ```python
   # Change this line:
   df = pd.read_csv(url)

   # To this:
   df = pd.read_csv('compas-scores-two-years.csv')
   ```

---

### Issue 6: Plots Don't Display in Jupyter

**Cause:** Backend configuration issue

**Solution:** Add this at the beginning of the notebook:
```python
%matplotlib inline
import matplotlib.pyplot as plt
plt.style.use('default')
```

---

### Issue 7: Permission Denied Errors (Mac/Linux)

**Cause:** Insufficient permissions

**Solution:**
```bash
sudo pip install aif360  # Use with caution
# OR better:
pip install --user aif360
```

---

## Package Versions (Tested)

For reference, these versions are known to work together:

```
aif360==0.5.0
pandas==1.3.5
numpy==1.21.6
matplotlib==3.5.3
seaborn==0.12.2
scikit-learn==1.0.2
jupyter==1.0.0
notebook==6.4.12
```

If you encounter version conflicts, install these specific versions:

```bash
pip install aif360==0.5.0 pandas==1.3.5 numpy==1.21.6 matplotlib==3.5.3 seaborn==0.12.2 scikit-learn==1.0.2 jupyter==1.0.0 notebook==6.4.12
```

---

## Verifying Your Setup

Run this test script to ensure everything is working:

**Save as `test_setup.py`:**

```python
#!/usr/bin/env python3
"""Test script to verify AI Ethics assignment setup"""

def test_imports():
    """Test that all required packages can be imported"""
    print("Testing package imports...")

    try:
        import pandas as pd
        print("✓ pandas:", pd.__version__)
    except ImportError as e:
        print("✗ pandas not found:", e)
        return False

    try:
        import numpy as np
        print("✓ numpy:", np.__version__)
    except ImportError as e:
        print("✗ numpy not found:", e)
        return False

    try:
        import matplotlib
        print("✓ matplotlib:", matplotlib.__version__)
    except ImportError as e:
        print("✗ matplotlib not found:", e)
        return False

    try:
        import seaborn as sns
        print("✓ seaborn:", sns.__version__)
    except ImportError as e:
        print("✗ seaborn not found:", e)
        return False

    try:
        import sklearn
        print("✓ scikit-learn:", sklearn.__version__)
    except ImportError as e:
        print("✗ scikit-learn not found:", e)
        return False

    try:
        import aif360
        print("✓ aif360:", aif360.__version__)
    except ImportError as e:
        print("✗ aif360 not found:", e)
        return False

    return True

def test_aif360_functionality():
    """Test basic AIF360 functionality"""
    print("\nTesting AIF360 functionality...")

    try:
        from aif360.datasets import StandardDataset
        from aif360.metrics import BinaryLabelDatasetMetric
        print("✓ AIF360 imports successful")
        return True
    except Exception as e:
        print("✗ AIF360 functionality test failed:", e)
        return False

def test_data_access():
    """Test ability to download COMPAS dataset"""
    print("\nTesting data access...")

    try:
        import pandas as pd
        url = "https://raw.githubusercontent.com/propublica/compas-analysis/master/compas-scores-two-years.csv"
        df = pd.read_csv(url, nrows=5)  # Just read first 5 rows
        print(f"✓ Successfully accessed COMPAS dataset ({len(df)} rows loaded for test)")
        return True
    except Exception as e:
        print("✗ Data access failed:", e)
        print("  (This is non-critical - you can download manually if needed)")
        return True  # Don't fail setup for network issues

def main():
    print("="*60)
    print("AI ETHICS ASSIGNMENT - SETUP VERIFICATION")
    print("="*60)

    tests_passed = 0
    tests_total = 3

    if test_imports():
        tests_passed += 1

    if test_aif360_functionality():
        tests_passed += 1

    if test_data_access():
        tests_passed += 1

    print("\n" + "="*60)
    if tests_passed == tests_total:
        print("✓ ALL TESTS PASSED - Your environment is ready!")
        print("\nNext steps:")
        print("1. Navigate to Part3_PracticalAudit/")
        print("2. Run: jupyter notebook fairness_audit.ipynb")
        print("3. Execute all cells in the notebook")
    else:
        print(f"✗ {tests_total - tests_passed} test(s) failed")
        print("\nPlease review the errors above and:")
        print("1. Check the troubleshooting section in setup_instructions.md")
        print("2. Ensure all packages are installed: pip install aif360 pandas numpy matplotlib seaborn scikit-learn jupyter")
        print("3. Verify you're using Python 3.7+")
    print("="*60)

if __name__ == "__main__":
    main()
```

**Run the test:**
```bash
python test_setup.py
```

---

## Alternative Tools (If All Else Fails)

If you absolutely cannot get AIF360 working locally:

### Option 1: Use Fairlearn Instead

Fairlearn is easier to install and covers similar ground:

```bash
pip install fairlearn pandas numpy matplotlib seaborn scikit-learn
```

You'll need to adapt the notebook code, but the concepts remain the same.

### Option 2: Manual Fairness Calculations

You can calculate fairness metrics manually without specialized libraries:

```python
from sklearn.metrics import confusion_matrix

# Calculate fairness metrics manually
tn, fp, fn, tp = confusion_matrix(y_true, y_pred).ravel()
fpr = fp / (fp + tn)
fnr = fn / (fn + tp)
```

This is more work but demonstrates deeper understanding!

---

## Getting Help

If you're still stuck after trying these solutions:

1. **Post in PLP Community:** Tag `#AIEthicsAssignment` with:
   - Your operating system
   - Python version
   - Exact error message
   - What you've tried so far

2. **Check AIF360 GitHub Issues:** https://github.com/Trusted-AI/AIF360/issues
   - Search for your error message
   - Many common issues have solutions posted

3. **Use Office Hours:** [Insert instructor office hours]

4. **Stack Overflow:** Search for error messages
   - Tag: `python`, `aif360`, `machine-learning`

---

## Best Practices

1. **Use virtual environments:** Keeps projects isolated and prevents conflicts
2. **Document your environment:** Keep track of package versions in case you need to recreate
3. **Test early:** Don't wait until the night before to discover installation issues
4. **Backup your work:** Use Git or cloud storage
5. **Ask for help early:** Don't struggle alone for hours

---

## Quick Reference Commands

**Activate virtual environment:**
```bash
# Windows
venv\Scripts\activate

# Mac/Linux
source venv/bin/activate
```

**Deactivate virtual environment:**
```bash
deactivate
```

**List installed packages:**
```bash
pip list
```

**Update a package:**
```bash
pip install --upgrade package_name
```

**Export environment (for sharing with group):**
```bash
pip freeze > requirements.txt
```

**Install from requirements file:**
```bash
pip install -r requirements.txt
```

---

## Success Checklist

Before starting the assignment, verify:

- [ ] Python 3.7+ installed
- [ ] Virtual environment created and activated
- [ ] All packages installed (`pip install aif360 pandas numpy matplotlib seaborn scikit-learn jupyter`)
- [ ] Test script runs without errors
- [ ] Jupyter Notebook launches successfully
- [ ] Can access COMPAS dataset (or have downloaded manually)
- [ ] First cells of `fairness_audit.ipynb` run without errors

---

**Setup Guide Version:** 1.0
**Last Updated:** [Date]

**Good luck with your assignment!** 🚀
