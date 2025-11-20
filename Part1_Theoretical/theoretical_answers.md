# Part 1: Theoretical Understanding (30%)

## 1. Short Answer Questions

### Q1: Define algorithmic bias and provide two examples of how it manifests in AI systems.

**Answer:**

Algorithmic bias refers to systematic and repeatable errors in a computer system that create unfair outcomes, privileging one group over others. It occurs when an AI system reflects the implicit values or prejudices of its creators, training data, or decision-making processes.

**Example 1: Hiring Algorithms**
- AI recruiting tools trained on historical hiring data may perpetuate gender or racial discrimination
- If past hires were predominantly male in technical roles, the algorithm learns to favor male candidates
- Amazon's recruiting tool (2014-2018) penalized resumes containing words like "women's" (e.g., "women's chess club")

**Example 2: Criminal Justice Risk Assessment**
- COMPAS (Correctional Offender Management Profiling for Alternative Sanctions) system
- ProPublica's analysis showed Black defendants were nearly twice as likely to be incorrectly labeled as high-risk compared to white defendants
- False positive rates differed significantly across racial groups, leading to unfair sentencing recommendations

---

### Q2: Explain the difference between transparency and explainability in AI. Why are both important?

**Answer:**

**Transparency:**
- Refers to openness about how an AI system is built, deployed, and operates
- Includes disclosure of: data sources, model architecture, training methodology, limitations, and stakeholders
- Focuses on the "what" and "how" of the system's construction
- Example: Documenting that a loan approval system uses credit scores, income, and employment history

**Explainability:**
- Refers to the ability to understand and interpret specific decisions made by an AI system
- Focuses on the "why" behind individual predictions or outputs
- Includes techniques like LIME, SHAP, attention mechanisms, or decision trees
- Example: Explaining why a specific loan application was rejected (e.g., "income below threshold" or "insufficient credit history")

**Why Both Are Important:**

1. **Accountability:** Transparency allows external auditing; explainability enables challenging specific decisions
2. **Trust:** Users trust systems they can understand at both systemic and individual decision levels
3. **Debugging:** Transparency helps identify systemic issues; explainability helps diagnose specific failures
4. **Regulatory Compliance:** GDPR Article 22 requires both disclosure of automated decision-making and the right to explanation
5. **Fairness:** Transparency reveals potential biases in design; explainability shows if bias affects individual cases
6. **User Empowerment:** People can make informed decisions about using AI systems and can provide meaningful feedback

---

### Q3: How does GDPR (General Data Protection Regulation) impact AI development in the EU?

**Answer:**

GDPR significantly impacts AI development in the EU through several key provisions:

**1. Data Protection Principles (Article 5):**
- **Purpose Limitation:** AI systems must have specific, legitimate purposes; data cannot be repurposed without consent
- **Data Minimization:** Collect only necessary data for AI training and operation
- **Accuracy:** Training data must be accurate and kept up to date
- **Storage Limitation:** Data retention must be justified and time-limited

**2. Right to Explanation (Article 22):**
- Individuals have the right not to be subject to solely automated decision-making with legal or significant effects
- When automated decisions are made, data subjects have the right to obtain meaningful information about the logic involved
- Requires explainable AI systems, particularly in high-stakes domains (credit, employment, healthcare)

**3. Consent and Lawful Basis (Article 6):**
- Explicit consent required for processing personal data in AI systems
- Special category data (race, health, biometric) requires additional protections (Article 9)
- Impacts facial recognition, health AI, and predictive analytics

**4. Data Protection Impact Assessments (Article 35):**
- Required for AI systems that involve high-risk processing
- Must assess risks to individual rights and freedoms
- Mandates consultation with Data Protection Officers

**5. Privacy by Design and Default (Article 25):**
- AI systems must incorporate data protection from the earliest design stages
- Techniques include: federated learning, differential privacy, data anonymization
- Default settings must be privacy-preserving

**6. Right to Erasure/Right to be Forgotten (Article 17):**
- Individuals can request deletion of their data
- Challenges for AI: how to "unlearn" data from trained models
- Requires mechanisms for data removal and model retraining

**7. Cross-Border Data Transfer Restrictions (Articles 44-50):**
- Limits transfer of EU citizen data to non-EU countries
- Impacts global AI companies using cloud infrastructure
- Requires Standard Contractual Clauses or adequacy decisions

**Practical Impacts on AI Development:**
- Increased development costs (compliance infrastructure)
- Need for explainable AI architectures (over black-box models)
- Documentation requirements (data provenance, model cards)
- Regular audits and impact assessments
- Privacy-preserving techniques (federated learning, differential privacy)
- Potential penalties up to €20 million or 4% of global revenue

---

## 2. Ethical Principles Matching

Match the following principles to their definitions:

**A) Justice** → **4. Fair distribution of AI benefits and risks**

**B) Non-maleficence** → **1. Ensuring AI does not harm individuals or society**

**C) Autonomy** → **2. Respecting users' right to control their data and decisions**

**D) Sustainability** → **3. Designing AI to be environmentally friendly**

---

### Explanation:

**A) Justice (Definition 4):**
- Focuses on fairness, equity, and distributive justice
- Ensures AI benefits are accessible to all groups, not just privileged populations
- Addresses algorithmic fairness and prevents discrimination
- Example: Ensuring healthcare AI performs equally well across different demographic groups

**B) Non-maleficence (Definition 1):**
- Derived from medical ethics: "First, do no harm"
- Requires careful risk assessment before deployment
- Includes safety testing, adversarial robustness, and fail-safes
- Example: Autonomous vehicles must minimize risk of accidents

**C) Autonomy (Definition 2):**
- Respects individual agency and self-determination
- Includes informed consent, data sovereignty, and meaningful human control
- Users should understand and control how AI affects them
- Example: Users should be able to opt-out of algorithmic recommendations

**D) Sustainability (Definition 3):**
- Addresses environmental impact of AI systems
- Considers energy consumption of training large models (carbon footprint)
- Promotes efficient architectures and green computing practices
- Example: Using smaller, optimized models instead of unnecessarily large ones

---

## Additional Notes for Group Discussion:

1. Consider how these principles sometimes conflict (e.g., explainability vs. accuracy in complex models)
2. Discuss real-world tradeoffs your group has encountered
3. Prepare examples from recent news or research papers
4. Review EU Ethics Guidelines for Trustworthy AI for comprehensive framework

---

**Prepared by:** [Your Group Name]
**Date:** [Date]
**Course:** AI Ethics Assignment
