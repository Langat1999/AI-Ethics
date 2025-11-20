# Helpful Resources for AI Ethics Assignment

## 📖 Core Reading Materials

### Required Resources

1. **ProPublica COMPAS Analysis**
   - URL: https://www.propublica.org/article/machine-bias-risk-assessments-in-criminal-sentencing
   - Why: Original investigation revealing racial bias in COMPAS risk assessment
   - Use for: Part 2 (Case Studies), Part 3 (Practical Audit)

2. **EU Ethics Guidelines for Trustworthy AI**
   - URL: https://digital-strategy.ec.europa.eu/en/library/ethics-guidelines-trustworthy-ai
   - Why: Comprehensive framework for ethical AI principles
   - Use for: All parts (theoretical foundation)

3. **AI Fairness 360 Documentation**
   - URL: https://aif360.mybluemix.net/
   - GitHub: https://github.com/Trusted-AI/AIF360
   - Why: Tool we'll use for practical audit
   - Use for: Part 3 (Practical Audit)

---

## 📰 Case Study Resources

### Amazon Hiring Tool Bias

1. **Reuters Investigation (2018)**
   - URL: https://www.reuters.com/article/us-amazon-com-jobs-automation-insight-idUSKCN1MK08G
   - Summary: Amazon scrapped AI recruiting tool that showed bias against women
   - Key Takeaway: Historical bias in training data perpetuates discrimination

2. **Harvard Business Review Analysis**
   - URL: https://hbr.org/2019/05/all-the-ways-hiring-algorithms-can-introduce-bias
   - Summary: Broader analysis of AI bias in hiring
   - Use for: Understanding sources of bias beyond Amazon case

### Facial Recognition Bias

1. **Gender Shades Study (Buolamwini & Gebru, 2018)**
   - Website: http://gendershades.org/
   - Paper: http://proceedings.mlr.press/v81/buolamwini18a.html
   - Summary: Foundational research showing racial and gender bias in commercial FR systems
   - Key Finding: Error rates up to 34.7% for dark-skinned women vs. 0.8% for light-skinned men

2. **NIST Face Recognition Vendor Test (2019)**
   - URL: https://www.nist.gov/news-events/news/2019/12/nist-study-evaluates-effects-race-age-sex-face-recognition-software
   - Report: https://nvlpubs.nist.gov/nistpubs/ir/2019/NIST.IR.8280.pdf
   - Summary: Government study of 189 FR algorithms across demographics
   - Key Finding: False positive rates 10-100x higher for Asian and Black faces

3. **Algorithmic Justice League**
   - URL: https://www.ajl.org/
   - Summary: Organization founded by Joy Buolamwini focused on algorithmic fairness
   - Use for: Additional case studies, advocacy perspective

4. **Real-World FR Misidentification Cases**
   - Robert Williams wrongful arrest: https://www.nytimes.com/2020/06/24/technology/facial-recognition-arrest.html
   - ACLU study: https://www.aclu.org/news/privacy-technology/how-is-face-recognition-surveillance-technology-racially-biased

---

## 🛠️ Technical Tools & Libraries

### AI Fairness 360 (IBM)

1. **Main Documentation**
   - URL: https://aif360.mybluemix.net/
   - Includes: Fairness metrics, bias mitigation algorithms, tutorials

2. **GitHub Repository**
   - URL: https://github.com/Trusted-AI/AIF360
   - Installation: `pip install aif360`

3. **Tutorials**
   - Getting Started: https://aif360.mybluemix.net/resources#tutorials
   - COMPAS Demo: https://github.com/Trusted-AI/AIF360/blob/master/examples/tutorial_medical_expenditure.ipynb
   - Video Intro: https://www.youtube.com/watch?v=X9YPierkTEw

4. **API Documentation**
   - Metrics: https://aif360.readthedocs.io/en/latest/modules/metrics.html
   - Algorithms: https://aif360.readthedocs.io/en/latest/modules/algorithms.html

### Fairlearn (Microsoft)

1. **Documentation**
   - URL: https://fairlearn.org/
   - GitHub: https://github.com/fairlearn/fairlearn
   - Why: Alternative fairness toolkit, user-friendly

2. **User Guide**
   - URL: https://fairlearn.org/v0.8.0/user_guide/index.html
   - Topics: Fairness metrics, mitigation algorithms, assessment tools

### Other Tools

1. **Google What-If Tool**
   - URL: https://pair-code.github.io/what-if-tool/
   - Use: Interactive exploration of ML model fairness
   - Demo: https://pair-code.github.io/what-if-tool/demos/age.html

2. **SHAP (SHapley Additive exPlanations)**
   - URL: https://shap.readthedocs.io/
   - GitHub: https://github.com/slundberg/shap
   - Use: Explainability for Part 3 visualizations

3. **LIME (Local Interpretable Model-agnostic Explanations)**
   - URL: https://github.com/marcotcr/lime
   - Paper: https://arxiv.org/abs/1602.04938
   - Use: Alternative explainability method

---

## 📚 Academic Papers & Research

### Foundational Papers on Fairness

1. **"Fairness Definitions Explained" (Verma & Rubin, 2018)**
   - URL: https://fairware.cs.umass.edu/papers/Verma.pdf
   - Summary: Comprehensive overview of 20+ fairness definitions
   - Use for: Part 1 (understanding different fairness concepts)

2. **"A Survey on Bias and Fairness in Machine Learning" (Mehrabi et al., 2021)**
   - URL: https://arxiv.org/abs/1908.09635
   - Summary: Taxonomy of bias types, mitigation strategies
   - Length: 58 pages (skim sections relevant to your assignment)

3. **"Fairness and Abstraction in Sociotechnical Systems" (Selbst et al., 2019)**
   - URL: https://dl.acm.org/doi/10.1145/3287560.3287598
   - Summary: Critiques technical fairness approaches, emphasizes social context
   - Key Concept: "Abstraction traps" in fairness work

### COMPAS-Specific Research

1. **"Machine Bias" (Angwin et al., ProPublica, 2016)**
   - URL: https://www.propublica.org/article/machine-bias-risk-assessments-in-criminal-sentencing
   - Use for: Part 3 methodology

2. **Response by Northpointe (COMPAS creators)**
   - URL: https://www.equivant.com/response-to-propublica-demonstrating-accuracy-equity-and-predictive-parity/
   - Why: Understand the counter-argument (different fairness definitions)

3. **"Inherent Trade-Offs in the Fair Determination of Risk Scores" (Kleinberg et al., 2016)**
   - URL: https://arxiv.org/abs/1609.05807
   - Summary: Mathematical proof that certain fairness metrics are mutually exclusive
   - Key Insight: You can't satisfy all fairness definitions simultaneously

### Healthcare AI Ethics

1. **"Dissecting Racial Bias in an Algorithm Used to Manage Health of Populations" (Obermeyer et al., Science, 2019)**
   - URL: https://www.science.org/doi/10.1126/science.aax2342
   - Summary: Healthcare spending as biased proxy for health needs
   - Use for: Bonus task examples

2. **"Ensuring Fairness in Machine Learning to Advance Health Equity" (Rajkomar et al., NEJM, 2018)**
   - URL: https://www.acpjournals.org/doi/10.7326/M18-1990
   - Summary: Framework for fairness in clinical ML

---

## 📺 Videos & Multimedia

### Introductory Videos

1. **Joy Buolamwini TED Talk: "How I'm Fighting Bias in Algorithms"**
   - URL: https://www.youtube.com/watch?v=UG_X_7g63rY
   - Length: 9 minutes
   - Topics: Facial recognition bias, coded gaze

2. **Cathy O'Neil: "Weapons of Math Destruction"**
   - URL: https://www.youtube.com/watch?v=TQHs8SA1qpk
   - Length: 18 minutes (talk), also a book
   - Topics: Harmful feedback loops in predictive algorithms

3. **AI Fairness 360 Tutorial**
   - URL: https://www.youtube.com/watch?v=X9YPierkTEw
   - Length: 30 minutes
   - Topics: Hands-on tutorial using the toolkit

### Documentaries

1. **"Coded Bias" (Netflix, 2020)**
   - Length: 90 minutes
   - Summary: Documentary following Joy Buolamwini and the Algorithmic Justice League
   - Great for: Understanding real-world impacts of bias

---

## 📜 Legal & Policy Resources

### GDPR (General Data Protection Regulation)

1. **Official GDPR Text**
   - URL: https://gdpr-info.eu/
   - Key Articles: 5 (principles), 22 (automated decisions), 35 (impact assessments)

2. **GDPR and AI Summary**
   - URL: https://iapp.org/news/a/the-eu-general-data-protection-regulation-and-artificial-intelligence/
   - Use for: Part 1, Question 3

### US Regulations

1. **EEOC Guidance on AI in Hiring**
   - URL: https://www.eeoc.gov/laws/guidance/americans-disabilities-act-and-use-software-algorithms-and-artificial-intelligence
   - Relevant to: Amazon hiring case

2. **Algorithmic Accountability Act**
   - URL: https://www.congress.gov/bill/117th-congress/house-bill/6580
   - Summary: Proposed US legislation requiring bias audits

### International Guidelines

1. **OECD AI Principles**
   - URL: https://oecd.ai/en/ai-principles
   - Summary: International framework for responsible AI

2. **UNESCO Recommendation on the Ethics of AI**
   - URL: https://en.unesco.org/artificial-intelligence/ethics
   - Adopted: 2021 by 193 countries

---

## 🎓 Online Courses (Optional Deep Dive)

1. **Coursera: "AI For Everyone" (Andrew Ng)**
   - URL: https://www.coursera.org/learn/ai-for-everyone
   - Length: ~6 hours
   - Free audit available

2. **MIT: "Ethics of AI"**
   - URL: https://ocw.mit.edu/courses/res-10-002-ethics-of-ai-spring-2020/
   - Format: Free open courseware

3. **Fast.ai: "Practical Data Ethics"**
   - URL: https://ethics.fast.ai/
   - Format: Free online course with videos

---

## 🔍 Datasets for Exploration

### Pre-Processed Fairness Datasets

1. **COMPAS Recidivism**
   - URL: https://github.com/propublica/compas-analysis
   - Format: CSV
   - Size: ~7,000 records

2. **Adult Income Dataset (Census)**
   - URL: https://archive.ics.uci.edu/ml/datasets/adult
   - Use: Common fairness benchmark (predict income, analyze by race/gender)

3. **German Credit Dataset**
   - URL: https://archive.ics.uci.edu/ml/datasets/statlog+(german+credit+data)
   - Use: Credit risk fairness analysis

4. **AIF360 Built-in Datasets**
   - Documentation: https://aif360.readthedocs.io/en/latest/modules/datasets.html
   - Includes: Bank marketing, COMPAS, German credit, and more

---

## 💬 Community & Discussion Forums

1. **PLP Academy Community**
   - Tag: #AIEthicsAssignment
   - Use for: Questions, collaboration, sharing insights

2. **AI Fairness 360 GitHub Issues**
   - URL: https://github.com/Trusted-AI/AIF360/issues
   - Use for: Technical problems with the library

3. **r/MachineLearning (Reddit)**
   - URL: https://www.reddit.com/r/MachineLearning/
   - Use for: General ML discussions, fairness research

4. **FAT* Conference (FAccT)**
   - URL: https://facctconference.org/
   - What: Premier conference on fairness, accountability, transparency
   - Use for: Latest research, past proceedings

---

## 📊 Visualization Resources

### Creating Effective Charts

1. **Matplotlib Gallery**
   - URL: https://matplotlib.org/stable/gallery/index.html
   - Use for: Inspiration for Part 3 visualizations

2. **Seaborn Examples**
   - URL: https://seaborn.pydata.org/examples/index.html
   - Particularly useful: Heatmaps for confusion matrices

3. **Data Visualization Best Practices**
   - URL: https://www.storytellingwithdata.com/
   - Book/Blog: "Storytelling with Data" by Cole Nussbaumer Knaflic

---

## 🎯 Checklists & Templates

### Fairness Audit Checklist

From Google's PAIR (People + AI Research):
- URL: https://pair.withgoogle.com/guidebook/
- Includes: Fairness assessment, explainability, user needs

### Model Cards Template

From "Model Cards for Model Reporting" (Mitchell et al., 2019):
- Paper: https://arxiv.org/abs/1810.03993
- GitHub template: https://github.com/tensorflow/model-card-toolkit
- Use for: Bonus task documentation

### Data Sheets for Datasets

From "Datasheets for Datasets" (Gebru et al., 2018):
- Paper: https://arxiv.org/abs/1803.09010
- Use for: Understanding training data provenance

---

## 🆘 Troubleshooting & Help

### Python/Jupyter Issues

1. **Stack Overflow**
   - URL: https://stackoverflow.com/
   - Tag: `python`, `jupyter-notebook`, `machine-learning`

2. **AIF360 Installation Problems**
   - GitHub Issues: https://github.com/Trusted-AI/AIF360/issues
   - Common fix: `pip install aif360 --no-deps` then install dependencies manually

### Writing & Grammar

1. **Grammarly** (Free version)
   - URL: https://www.grammarly.com/
   - Use for: Proofreading written sections

2. **Hemingway Editor**
   - URL: http://www.hemingwayapp.com/
   - Use for: Simplifying complex sentences

---

## 📖 Additional Reading (Going Deeper)

### Books

1. **"Weapons of Math Destruction" by Cathy O'Neil**
   - Topics: Harmful algorithms in credit, policing, hiring, insurance
   - Level: Non-technical, accessible

2. **"Algorithms of Oppression" by Safiya Noble**
   - Topics: Racial bias in search engines, tech companies
   - Level: Academic but readable

3. **"Artificial Unintelligence" by Meredith Broussard**
   - Topics: Limitations of AI, technochauvinism
   - Level: Journalistic, accessible

4. **"Race After Technology" by Ruha Benjamin**
   - Topics: Racial justice and emerging technologies
   - Level: Academic, social theory focus

### Journal Articles

1. **AI Ethics Journal Articles Database**
   - URL: https://airtable.com/shrBxYKjkJGRb8r4S/tblVBbLZXSjmj01tZ
   - Curated by: Montreal AI Ethics Institute

---

## 🌐 Organizations to Follow

1. **Partnership on AI**
   - URL: https://partnershiponai.org/
   - Focus: Multi-stakeholder AI ethics initiatives

2. **AI Now Institute (NYU)**
   - URL: https://ainowinstitute.org/
   - Focus: Social implications of AI, policy research

3. **Data & Society**
   - URL: https://datasociety.net/
   - Focus: Social and cultural issues arising from data-centric technologies

4. **Center for Democracy & Technology**
   - URL: https://cdt.org/
   - Focus: Digital rights, algorithmic accountability

---

## 📝 Citation Guide

### Recommended Citation Format

Use APA style for academic citations:

**Journal Article:**
> Buolamwini, J., & Gebru, T. (2018). Gender shades: Intersectional accuracy disparities in commercial gender classification. *Proceedings of Machine Learning Research, 81*, 1-15.

**Website:**
> Angwin, J., Larson, J., Mattu, S., & Kirchner, L. (2016, May 23). Machine bias. *ProPublica*. https://www.propublica.org/article/machine-bias-risk-assessments-in-criminal-sentencing

**Tool/Software:**
> Bellamy, R. K. E., et al. (2019). AI Fairness 360: An extensible toolkit for detecting and mitigating algorithmic bias. *IBM Journal of Research and Development, 63*(4/5), 4:1-4:15.

### Citation Management

- **Zotero** (Free): https://www.zotero.org/
- **Mendeley** (Free): https://www.mendeley.com/

---

## ✅ Final Checklist

Use this to ensure you've consulted all required resources:

**Required (Must Review):**
- [ ] ProPublica COMPAS analysis
- [ ] EU Ethics Guidelines
- [ ] AI Fairness 360 documentation
- [ ] Amazon hiring bias articles
- [ ] Gender Shades study

**Strongly Recommended:**
- [ ] NIST face recognition study
- [ ] Fairness definitions paper (Verma & Rubin)
- [ ] Joy Buolamwini TED talk
- [ ] COMPAS response by Northpointe (understand counter-arguments)

**Optional (For Deeper Understanding):**
- [ ] Coded Bias documentary
- [ ] Additional case studies from Algorithmic Justice League
- [ ] Healthcare AI ethics papers (for bonus task)
- [ ] Fast.ai data ethics course

---

**Resource Guide Version:** 1.0
**Last Updated:** [Date]
**Maintained By:** [Your Group Name / Course Instructor]

---

**Have a resource to add?** Submit suggestions to [instructor email] or post in PLP Community with `#AIEthicsResources`

---

**Happy learning!** 📚✨
