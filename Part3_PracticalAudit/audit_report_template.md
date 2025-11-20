# COMPAS Fairness Audit - Written Report (300 words)

**Author:** [Your Group Name]
**Date:** [Date]
**Assignment:** AI Ethics - Part 3 Practical Audit

---

## Summary of Findings

Our analysis of the COMPAS recidivism risk assessment dataset revealed significant racial bias in algorithmic predictions. African-American defendants exhibited a false positive rate (FPR) of [INSERT VALUE from notebook]%, compared to [INSERT VALUE]% for Caucasian defendants—representing a [INSERT RATIO]x disparity. This means African-American individuals who did not reoffend were substantially more likely to be incorrectly labeled high-risk.

Conversely, Caucasian defendants showed a higher false negative rate (FNR) of [INSERT VALUE]% versus [INSERT VALUE]% for African-Americans, indicating they were more often incorrectly classified as low-risk despite reoffending. While overall accuracy appeared similar across groups ([INSERT]% vs [INSERT]%), the distribution of error types demonstrates systemic unfairness violating equal treatment principles.

Precision analysis further confirmed bias: when COMPAS predicted high risk for Caucasian defendants, the accuracy was [INSERT]% compared to only [INSERT]% for African-American defendants, suggesting the algorithm's confidence is calibrated differently across racial groups.

---

## Ethical Implications

These disparities have profound real-world consequences. African-American defendants face heightened risk of wrongful detention, denied bail, harsher sentencing recommendations, and restricted parole opportunities based on inaccurate risk assessments. This algorithmic bias perpetuates historical injustices in the criminal justice system, creating a feedback loop where over-policing and biased data reinforce discriminatory outcomes.

The system violates core ethical principles including justice (fair distribution of benefits/harms), non-maleficence (do no harm), and autonomy (right to challenge decisions). Defendants lack transparency into how scores are generated and meaningful recourse to contest erroneous classifications. Vulnerable populations bear disproportionate costs while privileged groups receive systematically more favorable treatment, eroding trust in both AI systems and judicial institutions.

---

## Remediation Steps

**Data-Level Interventions:**
- Collect training data that accurately reflects population demographics rather than over-representing criminalized communities
- Remove historical bias through techniques like reweighing or synthetic oversampling
- Audit datasets for proxy variables that encode protected attributes

**Algorithmic Solutions:**
- Implement fairness constraints during model training (e.g., equalized odds, demographic parity)
- Use adversarial debiasing to prevent models from learning race-correlated patterns
- Apply post-processing calibration to equalize error rates across groups
- Employ explainable AI techniques (SHAP, LIME) to identify discriminatory features

**Policy and Governance:**
- Mandate independent third-party audits with public reporting of fairness metrics
- Require human review of all algorithmic recommendations before action
- Establish legal right to explanation and appeal for affected individuals
- Implement sunset clauses requiring periodic reauthorization with demonstrated fairness

**Fundamental Reconsideration:**
- Question whether predictive risk assessment should be used in high-stakes criminal justice contexts where errors cause severe harm and existing systems reflect centuries of discrimination

---

## Visualizations Generated

1. **fairness_metrics_comparison.png** - Side-by-side comparison of FPR, FNR, precision, and recall by race
2. **confusion_matrices_by_race.png** - Detailed error analysis showing prediction vs. actual outcomes
3. **bias_disparity_summary.png** - Key metrics highlighting racial disparities

---

## References

- ProPublica COMPAS Analysis: https://www.propublica.org/article/machine-bias-risk-assessments-in-criminal-sentencing
- AI Fairness 360 Documentation: https://aif360.mybluemix.net/
- Buolamwini, J., & Gebru, T. (2018). Gender Shades: Intersectional Accuracy Disparities in Commercial Gender Classification
- NIST Study on Face Recognition Vendor Test (2019)

---

**Total Word Count:** [Approximately 300 words - adjust as needed to meet exact requirement]

---

## Instructions for Completion

1. Run the Jupyter notebook (`fairness_audit.ipynb`) to generate all metrics and visualizations
2. Insert the specific numerical values from your notebook output into the [INSERT VALUE] placeholders above
3. Review and adjust wording to ensure it flows naturally with your specific results
4. Ensure total word count is approximately 300 words (currently structured to meet this requirement)
5. Include the three generated PNG files with your submission
6. Export this report as PDF for final submission

---

## Group Collaboration Notes

**Division of Labor:**
- [Name 1]: Data loading and preprocessing
- [Name 2]: Fairness metrics calculation and AIF360 implementation
- [Name 3]: Visualization creation and analysis
- [Name 4]: Written report and synthesis

**Meeting Notes:**
- [Date]: Discussed methodology and fairness metrics to prioritize
- [Date]: Reviewed preliminary findings and visualizations
- [Date]: Finalized report and checked for consistency

---

**GitHub Repository:** [Insert link to your group's repository with code]
