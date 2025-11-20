# AI Ethics Assignment - Complete Workspace
## Theme: "Designing Responsible and Fair AI Systems" 🌍⚖️

**Course:** AI Ethics
**Deadline:** 7 days from assignment date
**Assignment Type:** Group Peer Work

---

## 📁 Project Structure

```
AI Ethics/
├── README.md (this file)
├── Part1_Theoretical/
│   └── theoretical_answers.md (30% of grade)
├── Part2_CaseStudies/
│   └── case_study_analysis.md (40% of grade)
├── Part3_PracticalAudit/
│   ├── fairness_audit.ipynb (25% of grade)
│   └── audit_report_template.md
├── Part4_Reflection/
│   └── ethical_reflection.md (5% of grade)
├── BonusTask/
│   └── healthcare_ai_ethics_policy.md (Extra 10%)
└── Resources/
    └── helpful_links.md
```

---

## 📋 Assignment Overview

### Grading Breakdown
| Component | Weight | File Location |
|-----------|--------|---------------|
| Theoretical Understanding | 30% | [Part1_Theoretical/theoretical_answers.md](Part1_Theoretical/theoretical_answers.md) |
| Case Study Analysis | 40% | [Part2_CaseStudies/case_study_analysis.md](Part2_CaseStudies/case_study_analysis.md) |
| Practical Audit | 25% | [Part3_PracticalAudit/fairness_audit.ipynb](Part3_PracticalAudit/fairness_audit.ipynb) |
| Ethical Reflection | 5% | [Part4_Reflection/ethical_reflection.md](Part4_Reflection/ethical_reflection.md) |
| **Bonus Task** | +10% | [BonusTask/healthcare_ai_ethics_policy.md](BonusTask/healthcare_ai_ethics_policy.md) |

---

## 🚀 Getting Started

### Step 1: Review Assignment Components

Each folder contains templates and guidance for that part of the assignment:

1. **Part 1: Theoretical Understanding**
   - Short answer questions on algorithmic bias, transparency, and GDPR
   - Ethical principles matching exercise
   - **Action:** Open `Part1_Theoretical/theoretical_answers.md` and fill in your responses

2. **Part 2: Case Study Analysis**
   - Amazon's biased hiring tool
   - Facial recognition in policing
   - **Action:** Open `Part2_CaseStudies/case_study_analysis.md` and work through the analyses

3. **Part 3: Practical Audit**
   - Hands-on bias analysis of COMPAS dataset
   - **Action:**
     - Install required libraries (see below)
     - Run `Part3_PracticalAudit/fairness_audit.ipynb`
     - Generate visualizations
     - Complete the 300-word report

4. **Part 4: Ethical Reflection**
   - Reflect on your own project
   - **Action:** Fill out `Part4_Reflection/ethical_reflection.md`

5. **Bonus Task**
   - Healthcare AI ethics policy
   - **Action:** Review and customize `BonusTask/healthcare_ai_ethics_policy.md`

---

### Step 2: Install Required Software

For Part 3 (Practical Audit), you'll need:

```bash
# Install Python packages
pip install aif360 pandas numpy matplotlib seaborn scikit-learn jupyter

# Launch Jupyter Notebook
jupyter notebook Part3_PracticalAudit/fairness_audit.ipynb
```

**System Requirements:**
- Python 3.7+
- Jupyter Notebook or JupyterLab
- 4GB RAM minimum (8GB recommended for dataset processing)

**Troubleshooting:**
- If `aif360` installation fails, try: `pip install aif360 --no-deps` then manually install dependencies
- For Windows users: Some packages may require Microsoft Visual C++ Build Tools

---

### Step 3: Download COMPAS Dataset

The Jupyter notebook will automatically download the COMPAS dataset from ProPublica's GitHub repository. If you prefer to download manually:

**URL:** https://raw.githubusercontent.com/propublica/compas-analysis/master/compas-scores-two-years.csv

Save to: `Part3_PracticalAudit/compas-scores-two-years.csv`

---

## 👥 Group Collaboration Guide

### Recommended Division of Labor

**For a 4-person group:**

| Team Member | Primary Responsibility | Supporting Tasks |
|-------------|------------------------|------------------|
| Member 1 | Part 1: Theoretical (Questions 1-3) | Review all parts for consistency |
| Member 2 | Part 2: Case Study 1 (Amazon) | Help with Part 3 data loading |
| Member 3 | Part 2: Case Study 2 (Facial Recognition) + Part 3 | Run Jupyter notebook, create visualizations |
| Member 4 | Part 3: Report writing + Part 4 | Compile final PDF submission |

**Everyone contributes to:** Bonus Task (collaborative policy writing)

### Collaboration Best Practices

1. **Set up a shared repository:**
   ```bash
   # Initialize Git repository
   cd "AI Ethics"
   git init
   git add .
   git commit -m "Initial commit: AI Ethics assignment structure"

   # Create GitHub repository and push
   # (Follow GitHub instructions to add remote and push)
   ```

2. **Regular check-ins:**
   - Daily standup (10 min): What did you complete? What's next? Any blockers?
   - Mid-point review (Day 3-4): Review draft work together
   - Final review (Day 6): Ensure all parts are complete and consistent

3. **Use Google Docs for collaborative writing:**
   - Draft answers in Google Docs first
   - Discuss as a group
   - Finalize in the markdown files

4. **Code review for Part 3:**
   - Have at least one other team member run the Jupyter notebook
   - Verify visualizations generate correctly
   - Cross-check calculated metrics

---

## 📊 Submission Checklist

### Required Deliverables

**1. Written Answers (PDF):**
- [ ] Part 1: Theoretical answers (all questions completed)
- [ ] Part 2: Case study analyses (both cases completed)
- [ ] Part 3: 300-word fairness audit report
- [ ] Part 4: Ethical reflection
- [ ] Bonus: Healthcare AI policy (if attempting bonus)
- [ ] **Format:** Combined into single PDF
- [ ] **Filename:** `GroupName_AI_Ethics_Written_Answers.pdf`

**2. Code & Visualizations (GitHub):**
- [ ] `fairness_audit.ipynb` with all cells executed
- [ ] Generated visualizations (PNG files):
  - `fairness_metrics_comparison.png`
  - `confusion_matrices_by_race.png`
  - `bias_disparity_summary.png`
- [ ] `compas_fairness_metrics.csv`
- [ ] `audit_summary.txt`
- [ ] **Repository:** Make public or share link with instructor
- [ ] **README in repo** with instructions to run code

**3. Bonus Task (PLP Community Article):**
- [ ] Healthcare AI ethics policy (1 page)
- [ ] Posted to PLP Academy Community with tag `#AIEthicsAssignment`
- [ ] **Format:** Can be PDF, Medium article, or community post

---

### Quality Assurance

Before submitting, verify:

**Content:**
- [ ] All questions answered thoroughly (not superficial)
- [ ] Case studies include specific examples and citations
- [ ] Jupyter notebook runs without errors
- [ ] Visualizations are clear and properly labeled
- [ ] Report accurately reflects your findings
- [ ] Reflection demonstrates critical thinking
- [ ] Bonus task is comprehensive and professional

**Formatting:**
- [ ] PDF is readable (proper fonts, page breaks)
- [ ] Code is well-commented
- [ ] Markdown renders correctly (preview before submitting)
- [ ] No placeholder text like [INSERT VALUE] remains
- [ ] Consistent citation format

**Mechanics:**
- [ ] Spell-check completed
- [ ] Grammar review done
- [ ] Group member names on all documents
- [ ] Date included

---

## 📚 Key Resources

### Required Reading

1. **ProPublica COMPAS Analysis**
   - https://www.propublica.org/article/machine-bias-risk-assessments-in-criminal-sentencing
   - Read before Part 3

2. **EU Ethics Guidelines for Trustworthy AI**
   - https://digital-strategy.ec.europa.eu/en/library/ethics-guidelines-trustworthy-ai
   - Reference for all parts

3. **AI Fairness 360 Documentation**
   - https://aif360.mybluemix.net/
   - Essential for Part 3

### Supplementary Resources

4. **Amazon Hiring Tool Case**
   - https://www.reuters.com/article/us-amazon-com-jobs-automation-insight-idUSKCN1MK08G

5. **Gender Shades Study (Facial Recognition Bias)**
   - http://gendershades.org/
   - Buolamwini & Gebru (2018)

6. **NIST Face Recognition Vendor Test**
   - https://www.nist.gov/news-events/news/2019/12/nist-study-evaluates-effects-race-age-sex-face-recognition-software

7. **Algorithmic Justice League**
   - https://www.ajl.org/
   - Case studies and advocacy resources

### Tools and Libraries

- **AI Fairness 360 (IBM):** Bias detection and mitigation
  - GitHub: https://github.com/Trusted-AI/AIF360
  - Tutorials: https://aif360.mybluemix.net/resources#tutorials

- **Fairlearn (Microsoft):** Fairness assessment and unfairness mitigation
  - Docs: https://fairlearn.org/

- **Google What-If Tool:** Interactive ML fairness exploration
  - https://pair-code.github.io/what-if-tool/

---

## 🎯 Tips for Success

### General

1. **Start early:** Don't wait until day 6 to begin
2. **Read examples:** The templates include detailed examples—use them as guides
3. **Cite sources:** Reference ProPublica, EU guidelines, research papers
4. **Be specific:** Avoid vague statements like "bias is bad"—quantify and provide examples
5. **Connect concepts:** Reference course lectures and readings

### For Each Part

**Part 1 (Theoretical):**
- Define terms clearly before giving examples
- Use real-world cases (news articles, research studies)
- For GDPR question, focus on practical impacts, not just legal text

**Part 2 (Case Studies):**
- Root cause analysis: Don't just describe the bias—explain WHY it occurred
- Actionable solutions: Be specific (not "collect better data" but "oversample minority groups to achieve demographic parity")
- Think holistically: Technical solutions alone aren't enough—consider policy, governance

**Part 3 (Practical Audit):**
- Understand the metrics: Know what FPR, FNR, PPV mean and why they matter
- Visualize effectively: Charts should tell a story
- 300-word report: Be concise but comprehensive
  - Structure: Findings (100 words) → Implications (100 words) → Remediation (100 words)

**Part 4 (Reflection):**
- Be honest and introspective
- Use course concepts (reference specific principles, frameworks)
- Show you've thought through tradeoffs and challenges
- Concrete commitments, not platitudes

**Bonus Task:**
- Professional tone (this could be a real policy document)
- Balance comprehensiveness with readability
- Practical implementation guidance, not just abstract principles

---

## ⚠️ Common Pitfalls to Avoid

1. **Plagiarism:** This is a group assignment, but all work must be original
   - Cite all sources
   - Don't copy-paste from websites
   - Paraphrase and synthesize

2. **Superficial Analysis:**
   - "Bias is bad" ✗
   - "African-American defendants face 2x higher false positive rates, leading to wrongful detention and harsher sentences" ✓

3. **Ignoring Intersectionality:**
   - Don't analyze only single demographic dimensions (race alone)
   - Consider combinations (race + gender, race + age)

4. **Code That Doesn't Run:**
   - Test your Jupyter notebook on a fresh kernel
   - Include all necessary imports
   - Document any manual steps (data downloads, etc.)

5. **Inconsistent Group Work:**
   - Ensure all sections have similar depth and quality
   - Harmonize writing style
   - Cross-reference between parts (e.g., mention Amazon case in theoretical section)

---

## 🆘 Getting Help

### During Assignment

1. **PLP Academy Community:** Post questions with `#AIEthicsAssignment`
2. **Office Hours:** [Insert instructor office hours]
3. **AI Fairness 360 GitHub Issues:** For technical problems with the library
4. **Stack Overflow:** For Python/Jupyter errors (search first!)

### Debugging Part 3 (Jupyter Notebook)

**Common Errors:**

| Error | Solution |
|-------|----------|
| `ModuleNotFoundError: No module named 'aif360'` | Run `pip install aif360` in terminal |
| `FileNotFoundError: compas-scores-two-years.csv` | Check internet connection; notebook auto-downloads. Or download manually. |
| `KeyError: 'race'` | Ensure you've loaded the correct dataset and haven't modified column names |
| Metrics return `NaN` or `inf` | Check for division by zero; ensure filtered dataset has sufficient samples |

---

## 🌟 Going Above and Beyond

Want to exceed expectations? Consider:

1. **Additional Fairness Metrics:**
   - Implement fairness metrics not in the template (individual fairness, counterfactual fairness)

2. **Bias Mitigation Comparison:**
   - Compare multiple debiasing techniques (reweighing, adversarial, post-processing)
   - Quantify accuracy-fairness tradeoffs

3. **Interactive Visualizations:**
   - Use Plotly for interactive charts
   - Create dashboard with filters (explore bias by age, gender, race combinations)

4. **Extended Case Studies:**
   - Find additional real-world AI ethics failures
   - Analyze recent news (2024-2025)

5. **Policy Implementation:**
   - Develop a detailed implementation timeline for your bonus task policy
   - Create training materials for healthcare staff

6. **Literature Review:**
   - Synthesize 5-10 academic papers on algorithmic fairness
   - Compare different fairness definitions and their tradeoffs

---

## 📅 Recommended Timeline

**Day 1-2:**
- [ ] Review all assignment materials
- [ ] Divide tasks among group members
- [ ] Complete Part 1 (Theoretical)
- [ ] Install software for Part 3

**Day 3-4:**
- [ ] Complete Part 2 (Case Studies)
- [ ] Run Part 3 Jupyter notebook
- [ ] Generate visualizations
- [ ] Draft Part 3 report

**Day 5:**
- [ ] Complete Part 4 (Reflection)
- [ ] Work on Bonus Task
- [ ] First full group review

**Day 6:**
- [ ] Finalize all written components
- [ ] Compile PDF
- [ ] Test code on fresh environment
- [ ] Proofread everything

**Day 7:**
- [ ] Final polish
- [ ] Submit deliverables
- [ ] Post bonus task to community
- [ ] Celebrate! 🎉

---

## 📝 Reflection Questions for Discussion

Use these to guide your group meetings:

1. **Ethical Tensions:**
   - When do fairness and accuracy conflict? How do we navigate this?
   - Can predictive policing ever be ethical?

2. **Real-World Application:**
   - How would you implement these principles in your future career?
   - What organizational structures enable ethical AI?

3. **Limitations of Technical Solutions:**
   - Can we "solve" bias with better algorithms alone?
   - What role do policy, law, and social change play?

4. **Personal Responsibility:**
   - As future AI developers/users, what is your ethical obligation?
   - How do you balance employer demands with ethical concerns?

---

## 🎓 Learning Outcomes

By completing this assignment, you will:

✅ Understand key AI ethics principles (fairness, transparency, accountability)
✅ Identify and analyze bias in real-world AI systems
✅ Apply technical fairness metrics using industry-standard tools
✅ Propose comprehensive solutions combining technical, policy, and governance approaches
✅ Reflect critically on ethical implications of your own work
✅ Communicate complex ethical issues to diverse audiences

---

## 🤝 Academic Integrity

This is a **group assignment**, so collaboration within your group is expected and encouraged. However:

- **Between groups:** Do not share answers or code with other groups
- **Online resources:** You may consult documentation, papers, and tutorials, but cite all sources
- **AI assistants (ChatGPT, etc.):** May be used for brainstorming and clarification, but not to generate answers wholesale. All submitted work must reflect your own understanding.
- **Code reuse:** Snippets from AIF360 documentation/tutorials are OK (with citation), but analysis and interpretation must be your own

**When in doubt, cite it.** Better to over-cite than risk plagiarism.

---

## �� Contact Information

**Instructor:** [Name]
**Email:** [Email]
**Office Hours:** [Times]
**PLP Community:** #AIEthicsAssignment

---

## 🙏 Acknowledgments

This assignment draws on:
- ProPublica's COMPAS analysis
- IBM's AI Fairness 360 project
- EU Ethics Guidelines for Trustworthy AI
- Research by Joy Buolamwini, Timnit Gebru, Cynthia Dwork, and many others in the fairness, accountability, and transparency community

---

**Good luck! Build AI that's fair, transparent, and human-centric!** 🌟

---

**README Version:** 1.0
**Last Updated:** [Date]
