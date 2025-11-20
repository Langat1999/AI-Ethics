# Quick Start Guide - AI Ethics Assignment

**Welcome!** This is your 5-minute quick start to get up and running with the AI Ethics assignment.

---

## 🎯 What You Need to Do

This assignment has **4 main parts + 1 bonus:**

| Part | What | Time Estimate | File Location |
|------|------|---------------|---------------|
| 1 | Answer theoretical questions | 2-3 hours | [Part1_Theoretical/theoretical_answers.md](Part1_Theoretical/theoretical_answers.md) |
| 2 | Analyze 2 case studies | 4-5 hours | [Part2_CaseStudies/case_study_analysis.md](Part2_CaseStudies/case_study_analysis.md) |
| 3 | Code: Bias audit of COMPAS dataset | 3-4 hours | [Part3_PracticalAudit/fairness_audit.ipynb](Part3_PracticalAudit/fairness_audit.ipynb) |
| 4 | Reflect on your own project | 1-2 hours | [Part4_Reflection/ethical_reflection.md](Part4_Reflection/ethical_reflection.md) |
| Bonus | Write healthcare AI ethics policy | 2-3 hours | [BonusTask/healthcare_ai_ethics_policy.md](BonusTask/healthcare_ai_ethics_policy.md) |

**Total time:** ~15-20 hours for full assignment (including bonus)

---

## ⚡ Get Started in 3 Steps

### Step 1: Read the Full Assignment (10 minutes)

Open [README.md](README.md) and skim through to understand:
- Grading rubric
- Submission requirements
- Timeline recommendations

### Step 2: Set Up Your Environment (15 minutes)

**For Part 3 (coding), you need to install Python packages:**

```bash
# Create virtual environment (recommended)
python -m venv venv

# Activate it
# Windows:
venv\Scripts\activate
# Mac/Linux:
source venv/bin/activate

# Install packages
pip install aif360 pandas numpy matplotlib seaborn scikit-learn jupyter notebook
```

**Having issues?** See detailed help: [Resources/setup_instructions.md](Resources/setup_instructions.md)

**Don't want to install locally?** Use Google Colab (no installation needed):
- Go to https://colab.research.google.com/
- Upload the Jupyter notebook
- Add `!pip install aif360` at the top

### Step 3: Start Working! (Choose Your Starting Point)

**Option A: Start with Theory (Recommended for most)**
1. Open [Part1_Theoretical/theoretical_answers.md](Part1_Theoretical/theoretical_answers.md)
2. Read the questions and example answers provided
3. Fill in your responses

**Option B: Start with Code (If you prefer hands-on)**
1. Navigate to `Part3_PracticalAudit/`
2. Open the Jupyter notebook: `jupyter notebook fairness_audit.ipynb`
3. Run each cell and observe the results
4. Write your 300-word report

**Option C: Start with Case Studies (If you like real-world scenarios)**
1. Open [Part2_CaseStudies/case_study_analysis.md](Part2_CaseStudies/case_study_analysis.md)
2. Work through the Amazon hiring bias case
3. Then tackle the facial recognition case

---

## 📝 All Files You Need

### Main Assignment Files (Complete These)

1. **[Part1_Theoretical/theoretical_answers.md](Part1_Theoretical/theoretical_answers.md)**
   - Short answer questions
   - Matching exercise
   - Pre-filled with guidance and examples

2. **[Part2_CaseStudies/case_study_analysis.md](Part2_CaseStudies/case_study_analysis.md)**
   - Amazon hiring bias: identify bias sources, propose fixes, suggest metrics
   - Facial recognition: discuss ethical risks, recommend policies
   - Detailed templates with examples provided

3. **[Part3_PracticalAudit/fairness_audit.ipynb](Part3_PracticalAudit/fairness_audit.ipynb)**
   - Jupyter notebook with complete code
   - Analyzes COMPAS dataset for racial bias
   - Generates visualizations automatically
   - You write a 300-word summary report

4. **[Part4_Reflection/ethical_reflection.md](Part4_Reflection/ethical_reflection.md)**
   - Reflect on your own project (past or future)
   - Comprehensive template with prompts

5. **[BonusTask/healthcare_ai_ethics_policy.md](BonusTask/healthcare_ai_ethics_policy.md)** (Optional +10%)
   - 1-page policy for healthcare AI
   - Full example policy provided for reference

### Helper Files (For Reference)

- **[README.md](README.md)** - Complete assignment overview
- **[Resources/helpful_links.md](Resources/helpful_links.md)** - All the links you need
- **[Resources/setup_instructions.md](Resources/setup_instructions.md)** - Detailed installation help

---

## 🚨 Most Important Things to Know

### 1. **This is Group Work**
- Form groups of 3-4 people
- Divide tasks (see [README.md](README.md) for suggestions)
- All group members' names on submission

### 2. **Templates Are Guides, Not Answers**
The files contain:
- ✅ Structure and prompts
- ✅ Example frameworks
- ✅ Guidance on what to include
- ❌ NOT final answers you can copy-paste

**You must fill in your own analysis!**

### 3. **Submission Format**

**What to submit:**
1. **PDF**: Combine Parts 1, 2, 3 report, 4 (and bonus if doing it)
2. **GitHub**: Code from Part 3 with visualizations
3. **Community Post**: Bonus task (if doing it)

**When:** 7 days from assignment date

### 4. **Grading Breakdown**
- 30% - Theoretical accuracy (Part 1)
- 40% - Case study depth (Part 2)
- 25% - Technical execution (Part 3)
- 5% - Reflection quality (Part 4)
- +10% - Bonus task

---

## 🎓 Tips for Success

### Do This ✅
- Start early (don't wait until day 6!)
- Read the provided examples carefully
- Run the Jupyter notebook multiple times to understand it
- Cite sources (ProPublica, EU guidelines, research papers)
- Be specific (quantify bias, provide concrete examples)
- Proofread before submitting

### Don't Do This ❌
- Copy-paste from templates without customizing
- Skip reading the required resources (ProPublica, EU guidelines)
- Wait until the last day to install software
- Give vague answers like "bias is bad"
- Ignore the word count (300 words for Part 3 report)

---

## 🆘 Need Help?

### If You're Stuck on...

**Part 1 (Theory):**
- Review: [Resources/helpful_links.md](Resources/helpful_links.md) - "Core Reading Materials"
- Ask: What are real-world examples of this concept?

**Part 2 (Case Studies):**
- Read: ProPublica COMPAS article (link in resources)
- Read: Amazon hiring tool investigation (link in resources)
- Ask: What caused this bias? How can we prevent it?

**Part 3 (Code):**
- See: [Resources/setup_instructions.md](Resources/setup_instructions.md) - Troubleshooting section
- Try: Google Colab if local installation fails
- Ask: Post error messages in PLP Community with `#AIEthicsAssignment`

**Part 4 (Reflection):**
- Ask yourself: What ethical concerns does my project have?
- Use: The template's checklist and prompts

**General Questions:**
- Check: [README.md](README.md) - Very comprehensive
- Post: PLP Academy Community with `#AIEthicsAssignment`
- Attend: Office hours [insert times]

---

## 📋 Daily Checklist

Use this to stay on track:

**Day 1:**
- [ ] Form your group
- [ ] Read full README
- [ ] Set up Python environment
- [ ] Start Part 1 (theoretical questions)

**Day 2:**
- [ ] Finish Part 1
- [ ] Start Part 2 (Amazon case study)

**Day 3:**
- [ ] Finish Part 2 (both case studies)
- [ ] Run Part 3 Jupyter notebook
- [ ] Understand the code and results

**Day 4:**
- [ ] Write Part 3 report (300 words)
- [ ] Generate all visualizations
- [ ] Start Part 4 (reflection)

**Day 5:**
- [ ] Finish Part 4
- [ ] (Optional) Work on bonus task
- [ ] Group review: Check all parts complete

**Day 6:**
- [ ] Proofread everything
- [ ] Compile PDF
- [ ] Test code runs on clean environment
- [ ] Finalize GitHub repo

**Day 7:**
- [ ] Final polish
- [ ] Submit PDF
- [ ] Submit GitHub link
- [ ] (Optional) Post bonus task to community
- [ ] Celebrate! 🎉

---

## 🏁 Ready to Start?

**Your next action:**

1. Open [Part1_Theoretical/theoretical_answers.md](Part1_Theoretical/theoretical_answers.md)
2. Read Q1 and the example answer provided
3. Write your own response
4. Continue through all questions
5. Move to next part when done

**Or, if you prefer starting with code:**

1. Open terminal
2. Run: `pip install aif360 pandas numpy matplotlib seaborn scikit-learn jupyter`
3. Run: `jupyter notebook Part3_PracticalAudit/fairness_audit.ipynb`
4. Execute cells and observe results

---

## 📞 Quick Contact

- **PLP Community:** Tag `#AIEthicsAssignment`
- **Instructor:** [Email]
- **Office Hours:** [Times]

---

**You've got this!** The templates provide extensive guidance. Just follow them step by step, fill in your analysis, and you'll have a comprehensive, high-quality submission. 🌟

**Estimated total time: 15-20 hours spread over 7 days = ~2-3 hours per day**

---

**Quick Start Version:** 1.0
**Last Updated:** [Date]
