# Part 2: Case Study Analysis (40%)

## Case 1: Biased Hiring Tool - Amazon's AI Recruiting System

### Background
In 2018, Reuters reported that Amazon scrapped an AI recruiting tool that showed bias against female candidates. The system was trained on resumes submitted to Amazon over a 10-year period, predominantly from male applicants, particularly in technical roles.

---

### Task 1: Identify the Source of Bias

**Primary Sources of Bias:**

#### 1. **Training Data Bias (Historical Bias)**
- **Root Cause:** The model was trained on resumes from 2004-2014, when the tech industry had significant gender imbalance
- **Impact:** 75-90% of submitted resumes for technical positions were from male candidates
- **Mechanism:** The algorithm learned to replicate historical hiring patterns, treating male representation as the "successful" pattern
- **Specific Example:** Resumes containing "women's" (e.g., "women's chess club captain") were downgraded

#### 2. **Feature Selection and Representation Bias**
- **Problematic Features:** The model identified gender-correlated features:
  - Attendance at all-women's colleges
  - Participation in women's organizations
  - Gaps in employment history (often associated with caregiving)
  - Specific language patterns more common in female resumes
- **Indirect Discrimination:** Even without explicit gender labels, the model found proxy variables

#### 3. **Model Design Choices**
- **Objective Function:** Optimized to match characteristics of previously hired employees (who were predominantly male)
- **Lack of Fairness Constraints:** No algorithmic fairness metrics incorporated during training
- **No Demographic Parity Checks:** System wasn't tested for differential performance across gender groups

#### 4. **Insufficient Diversity in Development Team**
- **Homogeneous Perspective:** Limited gender and demographic diversity in the team building the system
- **Blind Spots:** Failure to anticipate how historical inequities would be amplified

---

### Task 2: Propose Three Fixes to Make the Tool Fairer

#### **Fix 1: Data Rebalancing and Augmentation**

**Implementation:**
- **Synthetic Minority Oversampling:** Use techniques like SMOTE to balance gender representation in training data
- **Historical Data Debiasing:**
  - Remove or reduce weight of data from periods with known discrimination
  - Use adversarial debiasing to remove gender-correlated patterns
- **Blind Resume Screening:** Remove explicitly gendered information:
  - Names (use anonymized IDs)
  - Pronouns
  - Gender-specific organizations (or recode them neutrally)
  - All-women's/all-men's colleges (recode as institution quality tier)

**Tools:**
- AI Fairness 360: `Reweighing`, `DisparateImpactRemover`
- Fairlearn: `GridSearch` with fairness constraints

**Expected Outcome:** More balanced representation reduces model's tendency to associate one gender with success

---

#### **Fix 2: Fairness-Aware Model Training**

**Implementation:**

**A) Incorporate Fairness Metrics as Constraints:**
- **Demographic Parity:** P(Ŷ=1 | Gender=F) ≈ P(Ŷ=1 | Gender=M)
  - Ensure recommendation rates are similar across genders
- **Equalized Odds:**
  - P(Ŷ=1 | Y=1, Gender=F) ≈ P(Ŷ=1 | Y=1, Gender=M)
  - True positive rates should be equal across groups
- **Calibration:** Scores should have same meaning across groups

**B) Multi-Objective Optimization:**
- Primary objective: Predict job performance
- Secondary constraint: Minimize fairness violations
- Use regularization: Loss = Prediction_Loss + λ × Fairness_Penalty

**C) Adversarial Debiasing:**
- Train two networks simultaneously:
  - Predictor: Recommends candidates
  - Adversary: Tries to predict gender from predictor's internal representations
  - Predictor learns to make accurate predictions while hiding gender information from adversary

**Tools:**
- TensorFlow Fairness Indicators
- Fairlearn: `ExponentiatedGradient`, `GridSearch`
- AIF360: `AdversarialDebiasing`, `PrejudiceRemover`

**Code Example:**
```python
from fairlearn.reductions import ExponentiatedGradient, DemographicParity
from sklearn.ensemble import RandomForestClassifier

mitigator = ExponentiatedGradient(
    RandomForestClassifier(),
    constraints=DemographicParity()
)
mitigator.fit(X_train, y_train, sensitive_features=gender_train)
```

---

#### **Fix 3: Human-in-the-Loop + Transparency Mechanisms**

**Implementation:**

**A) Hybrid Decision System:**
- AI provides ranked recommendations with confidence scores
- Human recruiters make final decisions with access to:
  - Why a candidate was ranked high/low (explainability)
  - Flagged potential bias indicators
- Limit AI's role to initial screening, not final decisions

**B) Explainability Dashboard:**
- SHAP (SHapley Additive exPlanations) values for each prediction
- Highlight which features drove recommendations
- Alert when gender-correlated features have high influence
- Example: "This ranking was influenced by attendance at [College Name] (35%) and specific language patterns (20%)"

**C) Continuous Monitoring:**
- Track hiring outcomes by gender weekly/monthly
- A/B testing: Compare AI-assisted vs. traditional hiring for bias
- Feedback loop: Label outcomes (successful hire or not) and retrain regularly

**D) Bias Audit Reports:**
- Quarterly fairness audits
- External third-party reviews
- Public transparency reports (like Google's diversity reports)

**Tools:**
- SHAP library for explainability
- Fairness dashboards: Google What-If Tool, IBM AI Fairness 360
- MLflow for experiment tracking and monitoring

---

### Task 3: Suggest Metrics to Evaluate Fairness Post-Correction

#### **Group Fairness Metrics**

**1. Demographic Parity (Statistical Parity)**
- **Formula:** P(Ŷ=1 | Gender=F) / P(Ŷ=1 | Gender=M)
- **Ideal Value:** ≈ 1.0
- **Acceptable Range:** 0.8 - 1.2 (80% rule from employment law)
- **What it measures:** Equal recommendation rates across groups
- **Limitation:** Doesn't account for different qualification distributions

**2. Equalized Odds**
- **Formula:**
  - TPR Parity: P(Ŷ=1 | Y=1, Gender=F) ≈ P(Ŷ=1 | Y=1, Gender=M)
  - FPR Parity: P(Ŷ=1 | Y=0, Gender=F) ≈ P(Ŷ=1 | Y=0, Gender=M)
- **What it measures:** Equal true positive and false positive rates
- **Why important:** Ensures equally qualified candidates have equal chances

**3. Equal Opportunity**
- **Formula:** P(Ŷ=1 | Y=1, Gender=F) ≈ P(Ŷ=1 | Y=1, Gender=M)
- **What it measures:** Equal true positive rates (recall) across groups
- **Why important:** Qualified candidates from all groups get recommended equally

**4. Disparate Impact Ratio**
- **Formula:** (% females recommended) / (% males recommended)
- **Legal Threshold:** ≥ 0.8 (EEOC four-fifths rule)
- **Example:** If 40% of male applicants are recommended, at least 32% (40% × 0.8) of female applicants should be

#### **Individual Fairness Metrics**

**5. Consistency**
- **Concept:** Similar individuals should receive similar predictions
- **Implementation:** Check k-nearest neighbors' prediction similarity
- **Threshold:** >90% of similar candidates (by qualifications) get similar scores

**6. Counterfactual Fairness**
- **Question:** Would a candidate's score change if only gender changed?
- **Method:** Flip gender attribute and re-score; difference should be minimal (<5%)

#### **Calibration Metrics**

**7. Calibration by Group**
- **Formula:** For candidates scored at confidence level p, check if approximately p% succeed, separately for each gender
- **Example:** If system gives 80% confidence scores to 100 female and 100 male candidates, approximately 80 from each group should be successful hires

#### **Outcome-Based Metrics**

**8. Hiring Rate Parity**
- **Actual hires:** Track gender distribution of final hires (not just recommendations)
- **Compare to:** Qualified applicant pool demographics

**9. Performance Parity Post-Hire**
- **Method:** Track job performance ratings 6-12 months post-hire
- **Check:** Average performance should be similar for AI-recommended male vs. female hires
- **Why important:** Validates that AI-recommended candidates are equally qualified

#### **Intersectional Metrics**

**10. Intersectional Fairness**
- **Groups:** Gender × Race, Gender × Age, etc.
- **Method:** Compute all above metrics for intersectional groups (e.g., Black women, Asian men)
- **Why important:** Bias often compounds for multiply-marginalized groups

---

### **Recommended Monitoring Dashboard**

```python
# Pseudo-code for fairness monitoring
fairness_report = {
    "demographic_parity": calculate_demographic_parity(predictions, gender),
    "equalized_odds": calculate_equalized_odds(predictions, outcomes, gender),
    "disparate_impact": calculate_disparate_impact(predictions, gender),
    "calibration": calculate_calibration(predictions, outcomes, gender),
    "alert": flag_if_any_metric_exceeds_threshold()
}
```

**Thresholds for Alerts:**
- Demographic parity: <0.8 or >1.2
- Equalized odds difference: >0.1
- Disparate impact: <0.8
- Calibration error: >0.05

---

## Case 2: Facial Recognition in Policing

### Background
Facial recognition technology has been deployed by law enforcement agencies for suspect identification, surveillance, and crowd monitoring. Research (notably by Joy Buolamwini and Timnit Gebru) has shown that these systems have significantly higher error rates for women and people with darker skin tones.

---

### Task 1: Discuss Ethical Risks

#### **1. Wrongful Arrests and Misidentification**

**Risk:**
- **False Positives:** System incorrectly matches innocent person to suspect
- **Disproportionate Impact:** Higher false positive rates for Black individuals (up to 100x higher in some systems)
- **Real Cases:**
  - Robert Williams (Detroit, 2020): Wrongfully arrested based on facial recognition mismatch
  - Michael Oliver and Nijeer Parks: Similar wrongful arrests due to FR errors

**Consequences:**
- Trauma of arrest and detention
- Legal costs and criminal records
- Erosion of trust in law enforcement
- Disproportionate impact on already over-policed communities

**Magnitude:**
- NIST study (2019): Asian and Black faces misidentified 10-100x more than white faces
- Gender Shades study: Error rate for dark-skinned women up to 34.7% vs. 0.8% for light-skinned men

---

#### **2. Privacy Violations**

**Risks:**

**Mass Surveillance:**
- Continuous monitoring of public spaces without consent
- Tracking individuals' movements, associations, and activities
- "Papers, please" society without physical checkpoints
- Chilling effect on free assembly and protest

**Data Collection and Retention:**
- Biometric data collected without knowledge or consent
- Databases vulnerable to breaches
- No meaningful way to "opt out" of public facial recognition
- Third-party data sharing (government to private sector)

**Function Creep:**
- Systems deployed for "serious crimes" expanded to minor offenses
- Surveillance infrastructure persists after initial justification ends
- Example: Post-9/11 surveillance infrastructure now used broadly

**Lack of Informed Consent:**
- People don't know when they're being scanned
- No opportunity to challenge or correct false information
- Violates GDPR principles in EU contexts

---

#### **3. Discrimination and Amplification of Existing Biases**

**Systemic Issues:**
- **Feedback Loop:** Over-policing of minority communities → more training data from these communities → higher false positives → more over-policing
- **Confirmation Bias:** Officers may trust FR matches uncritically, especially if they confirm existing suspicions
- **Unequal Accuracy:** Better performance on privileged groups means unequal protection/risk

**Social Impact:**
- Reinforces racial profiling
- Creates second-tier citizenship for those subject to higher error rates
- Violates Equal Protection principles

---

#### **4. Lack of Accountability and Transparency**

**Problems:**
- **Proprietary Systems:** Commercial vendors don't disclose algorithms (trade secrets)
- **No Public Oversight:** Deployment often without public debate or legislative approval
- **Limited Recourse:** Individuals can't challenge matches or access evidence
- **No Audit Trails:** Difficult to know when/how FR was used in investigations

**Examples:**
- Clearview AI scraped billions of photos without consent
- Police departments using FR without city council approval

---

#### **5. Erosion of Due Process**

**Risks:**
- **Presumption of Guilt:** FR match treated as strong evidence without corroboration
- **Right to Face Accuser:** How to cross-examine an algorithm?
- **Discovery Issues:** Defendants may not know FR was used in investigation
- **Reliability Standards:** Courts unprepared to evaluate FR accuracy claims

---

#### **6. Vulnerability to Manipulation**

**Threats:**
- **Adversarial Attacks:** Subtle image perturbations can fool systems
- **Deepfakes:** Fabricated images could generate false matches
- **Spoofing:** Photos, masks, or 3D models can impersonate others
- **Malicious Database Poisoning:** False entries in watchlists

---

### Task 2: Recommend Policies for Responsible Deployment

#### **Policy Recommendation 1: Strict Use-Case Limitations**

**Provisions:**

**A) Permitted Uses (High-Threshold Only):**
- Identification of suspects in violent felonies (murder, kidnapping, terrorism)
- Finding missing persons (children, endangered adults, disaster victims)
- Requires: judicial warrant + probable cause
- Prohibited for:
  - Misdemeanors
  - Immigration enforcement
  - Protest/demonstration monitoring
  - Continuous public surveillance
  - School surveillance

**B) Human Review Requirement:**
- FR can only generate investigative leads, never sole basis for action
- Minimum 2 trained officers must independently review matches
- Officers must document reasons for accepting/rejecting FR results
- Body camera footage mandatory during FR-based stops

**C) Sunset Provisions:**
- Deployment authorization expires after 2 years
- Requires public review and renewal with demonstrated necessity
- Independent audit before renewal

---

#### **Policy Recommendation 2: Accuracy and Bias Standards**

**Provisions:**

**A) Minimum Performance Thresholds:**
- Overall false positive rate: <0.1%
- **Demographic Parity:** False positive rates across demographic groups must be within 2x of each other
  - Example: If FPR for Group A is 0.05%, FPR for all groups must be ≤0.1%
- True positive rate: >95% across all demographic groups
- Pre-deployment testing required on demographically representative datasets

**B) Continuous Monitoring:**
- Quarterly accuracy audits by independent third parties
- Real-world performance tracking (not just lab conditions)
- Immediate suspension if accuracy falls below thresholds
- Public reporting of performance metrics

**C) Training Data Requirements:**
- Must reflect local population demographics (±5%)
- Prohibition on mugshot-only training data (bias toward criminalized populations)
- Regular dataset updates to prevent drift

**D) Vendor Accountability:**
- Vendors must disclose training data sources and composition
- Contractual performance guarantees with penalties for failures
- Liability for wrongful arrests due to FR errors

---

#### **Policy Recommendation 3: Transparency and Oversight**

**Provisions:**

**A) Public Transparency:**
- **Pre-Deployment:** Public comment period (minimum 90 days) before adoption
- **Ongoing Disclosure:**
  - Monthly public reports: number of scans, matches, arrests
  - Demographic breakdown of FR use
  - False positive/negative rates
- **Technology Disclosure:** System vendor, algorithms, accuracy test results

**B) Community Control:**
- Requires approval by elected body (city council, county board)
- Community advisory boards with veto power
- Annual public hearings on FR use

**C) Independent Oversight:**
- **Algorithmic Audit Commission:** Technical experts + civil rights advocates
- Unannounced audits of FR use
- Power to suspend deployment for violations
- Whistleblower protections for officers reporting misuse

**D) Data Protection:**
- Encryption of biometric databases
- Strict access controls (audit logs of all queries)
- Retention limits: Delete non-match data within 48 hours
- Match data retention only with criminal conviction

---

#### **Policy Recommendation 4: Individual Rights and Remedies**

**Provisions:**

**A) Notice Rights:**
- Signage in areas with FR surveillance
- Notification to defendants when FR used in investigation
- Annual notices to individuals in FR databases

**B) Access and Correction:**
- Right to know if your image is in database
- Right to challenge and correct entries
- Process for removal if wrongly included

**C) Legal Remedies:**
- Private right of action for violations
- Statutory damages for unauthorized FR use
- Attorney's fees for successful plaintiffs
- Exclusionary rule: Evidence from non-compliant FR inadmissible

**D) Opt-Out Mechanisms:**
- For non-criminal databases, individuals can request exclusion
- Special protections for minors, activists, journalists

---

#### **Policy Recommendation 5: Moratorium on Real-Time Surveillance**

**Rationale:**
- Real-time FR in public spaces poses unique mass surveillance risks
- Technology not accurate enough for real-time use
- Chilling effect on First Amendment rights (protest, assembly)

**Provisions:**
- Complete ban on real-time facial recognition in public spaces
- Exception: Narrow, time-limited use for imminent threat (active shooter, bomb threat)
  - Requires emergency judicial authorization
  - 24-hour time limit
  - Mandatory post-incident review

**Models:**
- San Francisco, Boston, Portland have enacted FR bans
- EU proposed AI Act classifies real-time biometric surveillance as "high-risk"

---

#### **Policy Recommendation 6: Training and Accountability for Officers**

**Provisions:**

**A) Mandatory Training:**
- FR limitations and error rates
- Bias in facial recognition
- Legal requirements for FR use
- De-escalation when FR generates leads (avoid confirmation bias)

**B) Disciplinary Measures:**
- Violations of FR policy subject to discipline
- Termination for intentional misuse
- Criminal penalties for unauthorized access to FR databases

**C) Audit Trails:**
- Every FR query logged with:
  - Officer ID and justification
  - Case number
  - Results and subsequent actions
- Random audits of query appropriateness

---

### **Implementation Roadmap**

**Phase 1 (Months 1-3):** Moratorium and Assessment
- Immediate pause on new FR deployments
- Audit existing systems for compliance
- Community listening sessions

**Phase 2 (Months 4-6):** Policy Development
- Draft legislation incorporating above recommendations
- Public comment period
- Revise based on feedback

**Phase 3 (Months 7-9):** Pilots and Testing
- Limited pilots with strict oversight
- Independent accuracy testing
- Community oversight board training

**Phase 4 (Month 10+):** Conditional Deployment
- Roll out only if accuracy thresholds met
- Continuous monitoring
- Annual review and renewal

---

### **Alternative: Complete Ban**

**Rationale:**
- Some jurisdictions have concluded FR risks outweigh benefits
- Accuracy may never be sufficient for high-stakes policing
- Privacy and civil liberties concerns may be insurmountable

**Jurisdictions with Bans:**
- San Francisco, Oakland, Berkeley (California)
- Boston, Cambridge (Massachusetts)
- Portland (Oregon)

**Our Recommendation:**
- If policies above cannot be fully implemented and enforced, a ban is preferable to unregulated deployment
- At minimum, enact moratorium until strong safeguards in place

---

## Summary and Group Discussion Questions

1. **Amazon Case:**
   - What other industries might face similar hiring bias issues?
   - Can bias ever be completely eliminated, or only mitigated?
   - Should companies be required to disclose use of AI in hiring?

2. **Facial Recognition Case:**
   - Are there any acceptable uses of FR in policing?
   - How do we balance public safety with civil liberties?
   - What role should community consent play?

3. **Cross-Cutting:**
   - When should we fix biased systems vs. abandon them?
   - Who should be held accountable when AI causes harm?
   - How can marginalized communities have voice in AI governance?

---

**Prepared by:** [Your Group Name]
**Date:** [Date]
**Course:** AI Ethics Assignment
