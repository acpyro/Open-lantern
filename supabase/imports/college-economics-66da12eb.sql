-- Source snapshot: 66da12ebbb18cc414795e67686c374120103e3f4
-- New draft editions, never publish automatically. Original graphics retained in college.html.
begin;
insert into public.departments(id,name) values ('english-composition','English Composition') on conflict(id) do nothing;
insert into public.departments(id,name) values ('mathematics','Mathematics') on conflict(id) do nothing;
insert into public.departments(id,name) values ('general-biology','General Biology') on conflict(id) do nothing;
insert into public.departments(id,name) values ('general-psychology','General Psychology') on conflict(id) do nothing;
insert into public.departments(id,name) values ('economics','Economics') on conflict(id) do nothing;
insert into public.departments(id,name) values ('research-and-college-success','Research and College Success') on conflict(id) do nothing;
insert into public.departments(id,name) values ('general-chemistry','General Chemistry') on conflict(id) do nothing;
insert into public.departments(id,name) values ('american-government','American Government') on conflict(id) do nothing;
insert into public.departments(id,name) values ('world-history','World History') on conflict(id) do nothing;
insert into public.departments(id,name) values ('sociology','Sociology') on conflict(id) do nothing;
insert into public.departments(id,name) values ('physics','Physics') on conflict(id) do nothing;
insert into public.departments(id,name) values ('philosophy','Philosophy') on conflict(id) do nothing;
insert into public.departments(id,name) values ('accounting','Accounting') on conflict(id) do nothing;
insert into public.departments(id,name) values ('computer-science','Computer science') on conflict(id) do nothing;
insert into public.sources(id,title,url,license_note) values ('import-source-1-66da12eb','CS50x: Introduction to Computer Science','https://cs50.harvard.edu/x/','Supplementary link only; no third-party material republished. Verify source-specific licensing before adaptation.') on conflict(id) do nothing;
insert into public.sources(id,title,url,license_note) values ('import-source-2-66da12eb','Justice','https://pll.harvard.edu/course/justice','Supplementary link only; no third-party material republished. Verify source-specific licensing before adaptation.') on conflict(id) do nothing;
insert into public.sources(id,title,url,license_note) values ('import-source-3-66da12eb','Big Data for Social Good','https://pll.harvard.edu/course/big-data-social-good','Supplementary link only; no third-party material republished. Verify source-specific licensing before adaptation.') on conflict(id) do nothing;
insert into public.sources(id,title,url,license_note) values ('import-source-4-66da12eb','Introduction to Probability','https://pll.harvard.edu/course/introduction-probability','Supplementary link only; no third-party material republished. Verify source-specific licensing before adaptation.') on conflict(id) do nothing;
insert into public.sources(id,title,url,license_note) values ('import-source-5-66da12eb','Rhetoric: The Art of Persuasive Writing and Public Speaking','https://pll.harvard.edu/course/rhetoric-art-persuasive-writing-and-public-speaking','Supplementary link only; no third-party material republished. Verify source-specific licensing before adaptation.') on conflict(id) do nothing;
insert into public.sources(id,title,url,license_note) values ('import-source-6-66da12eb','https://openstax.org/books/principles-economics-3e/pages/preface','https://openstax.org/books/principles-economics-3e/pages/preface','Supplementary link only; no third-party material republished. Verify source-specific licensing before adaptation.') on conflict(id) do nothing;
insert into public.sources(id,title,url,license_note) values ('import-source-7-66da12eb','https://openstax.org/books/principles-economics-3e/pages/1-key-concepts-and-summary','https://openstax.org/books/principles-economics-3e/pages/1-key-concepts-and-summary','Supplementary link only; no third-party material republished. Verify source-specific licensing before adaptation.') on conflict(id) do nothing;
insert into public.sources(id,title,url,license_note) values ('import-source-8-66da12eb','https://openstax.org/books/principles-economics-3e/pages/2-key-concepts-and-summary','https://openstax.org/books/principles-economics-3e/pages/2-key-concepts-and-summary','Supplementary link only; no third-party material republished. Verify source-specific licensing before adaptation.') on conflict(id) do nothing;
insert into public.sources(id,title,url,license_note) values ('import-source-9-66da12eb','https://books.core-econ.org/the-economy/microeconomics/index.html','https://books.core-econ.org/the-economy/microeconomics/index.html','Supplementary link only; no third-party material republished. Verify source-specific licensing before adaptation.') on conflict(id) do nothing;
insert into public.sources(id,title,url,license_note) values ('import-source-10-66da12eb','https://www.core-econ.org/te2-0-micro-guide/','https://www.core-econ.org/te2-0-micro-guide/','Supplementary link only; no third-party material republished. Verify source-specific licensing before adaptation.') on conflict(id) do nothing;
insert into public.sources(id,title,url,license_note) values ('import-source-11-66da12eb','https://openstax.org/books/principles-economics-3e/pages/2-introduction-to-choice-in-a-world-of-scarcity','https://openstax.org/books/principles-economics-3e/pages/2-introduction-to-choice-in-a-world-of-scarcity','Supplementary link only; no third-party material republished. Verify source-specific licensing before adaptation.') on conflict(id) do nothing;
insert into public.books(id,department_id,title,author_credit) values ('college-english-composition','english-composition','College Foundations: English Composition','Round Table Press / Open Lantern — AI-assisted original draft') on conflict(id) do nothing;
insert into public.editions(id,book_id,version,review_status,is_public,license_note) values ('college-english-composition-0.1-66da12eb','college-english-composition','0.1-66da12eb','ai-assisted-draft',false,'Original draft; independent educational review and publication license confirmation pending. Third-party references linked only.') on conflict(id) do nothing;
insert into public.chapters(id,edition_id,position,title,body,learning_objectives) values ('college-course-1-66da12eb','college-english-composition-0.1-66da12eb',1,'Writing a college argument','Learning objective: Develop a specific thesis, build paragraphs around evidence, and revise an argument.

## From topic to thesis

A topic names an area of interest; a thesis makes a claim about it. ''College attendance'' is a topic. ''Community colleges should offer evening tutoring because many students work during the day'' is a thesis. The second statement can be evaluated and challenged. A strong thesis sets boundaries so the writer can investigate the claim in the available space. A research question such as ''What prevents working students from using tutoring?'' can guide evidence gathering before a thesis is finalized.

## Paragraphs and evidence

An argument paragraph makes one main claim, introduces relevant evidence, and explains how the evidence supports the claim. A quotation is not self-explanatory. If a survey reports that students work evenings, explain what this suggests about scheduling, whether the survey represents the relevant campus, and what it cannot establish. A survey from one institution may not apply to all colleges. Use transitions to express relationships such as contrast, cause, qualification or continuation.

## Counterarguments and revision

Consider a reasonable objection: evening tutoring may increase staffing costs. A response could acknowledge the cost and propose a limited pilot with attendance and learning outcomes measured. Addressing objections makes an argument more precise. During revision, first check the thesis and paragraph order, then evidence quality, then sentence clarity and grammar. Proofreading cannot repair a missing argument. Cite borrowed ideas as well as quotations using the instructor''s required citation style.

## Worked example

Weak thesis: Technology is good for school. Stronger thesis: Introductory college courses should provide accessible recordings of key demonstrations so students can revisit difficult procedures. The stronger version identifies an audience, intervention and purpose. Evidence would need to address accessibility and learning outcomes, not simply student enthusiasm.','["Develop a specific thesis, build paragraphs around evidence, and revise an argument."]'::jsonb) on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-1-66da12eb-q1','college-course-1-66da12eb','Rewrite ''Social media affects people'' as a specific, debatable thesis.','One possible answer: First-year seminars should teach students to verify social-media claims before sharing them, because source evaluation is a transferable skill.','One possible answer: First-year seminars should teach students to verify social-media claims before sharing them, because source evaluation is a transferable skill.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-1-66da12eb-q2','college-course-1-66da12eb','Why is a quotation alone insufficient evidence?','Explain its relevance, credibility and relationship to the claim.','Explain its relevance, credibility and relationship to the claim.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-1-66da12eb-q3','college-course-1-66da12eb','What is a counterargument to evening tutoring?','Evening staffing may be costly; compare likely benefits with costs.','Evening staffing may be costly; compare likely benefits with costs.') on conflict(id) do nothing;
insert into public.chapters(id,edition_id,position,title,body,learning_objectives) values ('college-course-23-66da12eb','college-english-composition-0.1-66da12eb',2,'Audience, persuasive appeals and responsible evidence','Learning objective: Identify audience needs and revise a persuasive passage so evidence supports its claims.

## Rhetorical situation

Communication happens in a situation involving a writer, an audience, a purpose and constraints. A proposal to a department chair needs a different level of detail from a message to a classmate. An audience may need background, evidence about costs, a clear request, or explanations of unfamiliar terms. Knowing an audience helps a writer select useful information; it does not justify concealing important evidence or manipulating readers.

## Appeals and evidence

Traditional rhetoric identifies appeals associated with reasoning, credibility and emotion. Reasoning connects claims and evidence. Credibility depends partly on trustworthy expertise, transparency and accuracy. Emotion can convey why a problem matters, but emotional force is not proof of a factual claim. A compelling story may illustrate a problem while being unrepresentative of the larger population. Combine examples with appropriate evidence, explain limitations, and avoid replacing analysis with slogans.

## Style and revision

Prefer concrete nouns and precise verbs when they clarify meaning. Explain terms on first use, especially for a mixed audience. Make the requested action clear and proportionate to the evidence. During revision, examine each paragraph for a distinct function: background, evidence, explanation, objection or recommendation. Remove repeated claims that add no information. Check whether sources support the exact wording rather than a weaker or different claim.

## Worked example

Draft: ''Everyone knows textbooks are too expensive, so all professors should immediately stop assigning them.'' Revision: ''Our department should pilot openly licensed introductory readings in two courses, evaluate accessibility and learning outcomes, and compare student costs before deciding whether to expand.'' The revision avoids an unsupported universal claim, specifies a feasible action and creates a method for evaluating it. It still needs evidence about costs, availability, licensing and instructional quality before being submitted.

## Further reading

Harvard University: Rhetoric: The Art of Persuasive Writing and Public Speaking. Original Open Lantern chapter; course link is for supplementary study and topic alignment, not a claim that its text has been adapted or that Harvard reviewed this material.','["Identify audience needs and revise a persuasive passage so evidence supports its claims."]'::jsonb) on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-23-66da12eb-q1','college-course-23-66da12eb','Why does a compelling personal story not establish a population-wide rate?','It may illustrate a problem but cannot establish representativeness.','It may illustrate a problem but cannot establish representativeness.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-23-66da12eb-q2','college-course-23-66da12eb','What is one useful way to adapt a proposal for a budget committee?','Include estimated costs, realistic alternatives and how success would be measured.','Include estimated costs, realistic alternatives and how success would be measured.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-23-66da12eb-q3','college-course-23-66da12eb','Rewrite ''Everybody agrees this policy works'' responsibly.','For example, ''The available evaluation suggests benefits in the studied setting, but further evidence is needed before generalizing.''','For example, ''The available evaluation suggests benefits in the studied setting, but further evidence is needed before generalizing.''') on conflict(id) do nothing;
insert into public.chapter_sources(chapter_id,source_id) values ('college-course-23-66da12eb','import-source-5-66da12eb') on conflict do nothing;
insert into public.books(id,department_id,title,author_credit) values ('college-college-algebra','mathematics','College Foundations: College Algebra','Round Table Press / Open Lantern — AI-assisted original draft') on conflict(id) do nothing;
insert into public.editions(id,book_id,version,review_status,is_public,license_note) values ('college-college-algebra-0.1-66da12eb','college-college-algebra','0.1-66da12eb','ai-assisted-draft',false,'Original draft; independent educational review and publication license confirmation pending. Third-party references linked only.') on conflict(id) do nothing;
insert into public.chapters(id,edition_id,position,title,body,learning_objectives) values ('college-course-2-66da12eb','college-college-algebra-0.1-66da12eb',1,'Functions, linear models and systems','Learning objective: Evaluate functions, interpret slopes and solve simultaneous equations.

## Functions

A function assigns exactly one output to every input in its domain. The domain is the set of allowed inputs; the range is the set of resulting outputs. In f(x) = 3x + 2, f(4) = 14. Parentheses in function notation indicate evaluation, not multiplication. A graph represents input-output pairs. If a vertical line crosses a graph more than once, that graph cannot represent y as a function of x. In f(x) = 1/x, zero is excluded because division by zero is undefined.

## Linear relationships

A linear model has a constant rate of change: y = mx + b. The slope m tells how much output changes per unit of input; b gives the value when x is zero. A printing service charging $5 plus $0.20 per page can be modeled as C(p) = 5 + 0.20p. The slope is $0.20 per page. The domain for an ordinary order is nonnegative whole numbers, not all real numbers. Avoid extrapolating a model to inputs that do not make sense.

## Systems of equations

A system asks for values satisfying multiple equations at once. Graphically, the solution to two intersecting lines is their intersection. Substitution replaces one variable with an equivalent expression; elimination adds or subtracts equations to cancel a variable. Parallel distinct lines have no solution. Coincident lines have infinitely many solutions. Substitute a candidate solution into both original equations to verify it.

## Worked example

Two printing plans cost A(p) = 5 + 0.20p and B(p) = 11 + 0.10p. Set them equal: 5 + 0.20p = 11 + 0.10p. Subtract 5 and 0.10p to obtain 0.10p = 6. Therefore p = 60 and both cost $17. Below 60 pages A is cheaper; above 60 B is cheaper. For x + y = 10 and 2x + y = 14, subtract the first equation from the second: x = 4, then y = 6.','["Evaluate functions, interpret slopes and solve simultaneous equations."]'::jsonb) on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-2-66da12eb-q1','college-course-2-66da12eb','Evaluate f(−2) if f(x) = 4x − 1.','−9.','−9.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-2-66da12eb-q2','college-course-2-66da12eb','Find the slope through (1, 3) and (5, 11).','(11 − 3)/(5 − 1) = 2.','(11 − 3)/(5 − 1) = 2.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-2-66da12eb-q3','college-course-2-66da12eb','Solve x + y = 12 and x − y = 4.','x = 8, y = 4.','x = 8, y = 4.') on conflict(id) do nothing;
insert into public.chapters(id,edition_id,position,title,body,learning_objectives) values ('college-course-16-66da12eb','college-college-algebra-0.1-66da12eb',2,'Quadratic equations and polynomial models','Learning objective: Factor simple quadratics, use the quadratic formula, and interpret a parabola.

## Quadratic functions

A quadratic function has the form f(x) = ax² + bx + c with a nonzero. Its graph is a parabola opening upward when a is positive and downward when a is negative. The vertical intercept is c. The axis of symmetry is x = −b/(2a), and the vertex lies on that axis. The roots are values for which the output equals zero. Depending on the coefficients, there may be two distinct real roots, one repeated real root, or no real roots.

## Solving equations

Factoring uses the zero-product property: if uv = 0 over the real numbers, then u = 0 or v = 0. For x² − 5x + 6 = 0, factor as (x − 2)(x − 3) = 0, so x = 2 or 3. Not every quadratic factors conveniently over integers. The quadratic formula x = (−b ± √(b² − 4ac))/(2a) works for every quadratic with a nonzero, allowing complex solutions when necessary. The discriminant b² − 4ac determines the number of distinct real roots.

## Model interpretation

A simple area model for a rectangular garden with 20 m of perimeter is A(w) = w(10 − w), with 0 < w < 10. Expanding gives A(w) = −w² + 10w. The maximum occurs at the vertex w = 5, so the garden is a 5 m by 5 m square with area 25 m². The polynomial exists for every real w, but negative widths and widths larger than the available perimeter do not describe a physical garden.

## Worked example

Solve 2x² + 3x − 2 = 0. The discriminant is 3² − 4(2)(−2) = 25. The formula gives x = (−3 ± 5)/4, so x = 1/2 or x = −2. Checking the first root: 2(1/4) + 3(1/2) − 2 = 0. Checking the second: 2(4) − 6 − 2 = 0.

Diagram: Area = w(10 − w), with a maximum at w = 5 m and A = 25 m². Endpoints are limiting values, not usable gardens. Full graphic preserved in the original College Foundations page (course-16).','["Factor simple quadratics, use the quadratic formula, and interpret a parabola."]'::jsonb) on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-16-66da12eb-q1','college-course-16-66da12eb','Factor x² − 9.','(x − 3)(x + 3).','(x − 3)(x + 3).') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-16-66da12eb-q2','college-course-16-66da12eb','Solve x² + 2x + 1 = 0.','x = −1, a repeated root.','x = −1, a repeated root.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-16-66da12eb-q3','college-course-16-66da12eb','Find the vertex x-coordinate of f(x) = −2x² + 8x + 1.','x = 2; f(2) = 9.','x = 2; f(2) = 9.') on conflict(id) do nothing;
insert into public.books(id,department_id,title,author_credit) values ('college-introductory-statistics','mathematics','College Foundations: Introductory Statistics','Round Table Press / Open Lantern — AI-assisted original draft') on conflict(id) do nothing;
insert into public.editions(id,book_id,version,review_status,is_public,license_note) values ('college-introductory-statistics-0.1-66da12eb','college-introductory-statistics','0.1-66da12eb','ai-assisted-draft',false,'Original draft; independent educational review and publication license confirmation pending. Third-party references linked only.') on conflict(id) do nothing;
insert into public.chapters(id,edition_id,position,title,body,learning_objectives) values ('college-course-3-66da12eb','college-introductory-statistics-0.1-66da12eb',1,'Describing data and avoiding misleading conclusions','Learning objective: Calculate descriptive statistics and distinguish a sample from a population.

## Data and measurement

A population includes every member of the group a study aims to understand. A sample is a subset. A variable is a characteristic measured for each observation. Categorical variables describe groups such as a student''s major. Quantitative variables describe numeric amounts such as study hours. A sample chosen only from students attending an optional study session may not represent the entire college. Sampling bias is a systematic distortion that larger sample size alone may not fix.

## Center and spread

The arithmetic mean is the sum divided by the number of observations. The median is the middle value after sorting, or the mean of the two middle values for an even number. The mode is the most frequent value, if one exists. The range is maximum minus minimum. Sample standard deviation is the square root of the sum of squared deviations from the mean divided by n − 1. An extreme value can move the mean and standard deviation substantially while leaving the median relatively stable.

## Graphs and inference

A bar chart compares categories; a histogram groups quantitative observations into numeric intervals. A scatterplot shows pairs of quantitative measurements. Check axis units and scales. Correlation describes association, not proof of causation: students who sleep more may have higher grades for many reasons, including schedules and health. Random assignment in a well-designed experiment helps balance confounding factors. Random sampling serves a different purpose: improving representativeness.

## Worked example

Study times are 2, 3, 3, 4 and 8 hours. Mean = 20/5 = 4 hours; median = 3; mode = 3; range = 6. The sum of squared deviations from 4 is 4 + 1 + 1 + 0 + 16 = 22. Sample variance is 22/4 = 5.5 hours squared, and sample standard deviation is about 2.35 hours. If 8 changes to 18, the mean becomes 6 while the median remains 3.

Diagram: Individual study-hour observations, not a histogram. Full graphic preserved in the original College Foundations page (course-3).','["Calculate descriptive statistics and distinguish a sample from a population."]'::jsonb) on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-3-66da12eb-q1','college-course-3-66da12eb','Find the mean and median of 1, 2, 2, 5, 10.','Mean = 4; median = 2.','Mean = 4; median = 2.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-3-66da12eb-q2','college-course-3-66da12eb','A survey of 100 library visitors estimates all students'' reading habits. What is a concern?','Library visitors may differ systematically from other students.','Library visitors may differ systematically from other students.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-3-66da12eb-q3','college-course-3-66da12eb','Does a positive association between tutoring and grades prove causation?','No. Selection effects and other confounders could explain the association.','No. Selection effects and other confounders could explain the association.') on conflict(id) do nothing;
insert into public.chapters(id,edition_id,position,title,body,learning_objectives) values ('college-course-18-66da12eb','college-introductory-statistics-0.1-66da12eb',2,'Probability, independence and conditional events','Learning objective: Apply complement, addition and multiplication rules and distinguish independence from mutual exclusivity.

## Probability basics

A probability is a number between zero and one describing the chance of an event under a specified model. A sample space contains the possible outcomes. An event is a set of outcomes. The complement of event A contains outcomes not in A, so P(not A) = 1 − P(A). Equally likely outcomes can be counted, but not every real process has equally likely outcomes. A model''s assumptions should be stated explicitly.

## Combining events

The addition rule is P(A or B) = P(A) + P(B) − P(A and B), because outcomes in both events would otherwise be counted twice. Mutually exclusive events cannot occur together. Independence means learning that one event occurred does not change the probability of the other. For independent events, P(A and B) = P(A)P(B). Two mutually exclusive events with positive probability cannot be independent, because occurrence of one rules out the other.

## Conditional probability

Conditional probability P(A given B) equals P(A and B)/P(B), provided P(B) is positive. Conditioning changes the reference group. Suppose 30 students take biology, 20 take chemistry, 10 take both and 50 students are surveyed. The probability a randomly selected surveyed student takes chemistry given that they take biology is 10/30 = 1/3. It differs from the unconditional chemistry probability 20/50 = 0.4.

## Worked example

A bag contains three red and two blue balls. With replacement, two random draws have probability (3/5)(3/5) = 9/25 of both being red. Without replacement, the second probability given the first was red is 2/4; the joint probability is (3/5)(2/4) = 3/10. The difference arises because removing a ball changes the remaining composition.','["Apply complement, addition and multiplication rules and distinguish independence from mutual exclusivity."]'::jsonb) on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-18-66da12eb-q1','college-course-18-66da12eb','For a fair six-sided die, what is the probability of not rolling a six?','5/6.','5/6.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-18-66da12eb-q2','college-course-18-66da12eb','If independent events have probabilities 0.4 and 0.5, find the probability of both.','0.2.','0.2.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-18-66da12eb-q3','college-course-18-66da12eb','Can mutually exclusive events each with positive probability also be independent?','No. Their intersection has probability zero while the product is positive.','No. Their intersection has probability zero while the product is positive.') on conflict(id) do nothing;
insert into public.chapters(id,edition_id,position,title,body,learning_objectives) values ('college-course-22-66da12eb','college-introductory-statistics-0.1-66da12eb',3,'Random variables, expectation and uncertainty','Learning objective: Compute expected value and variance for a discrete random variable and explain the distinction between long-run averages and individual outcomes.

## From events to random variables

A random variable assigns a numeric value to each outcome of a random experiment. A discrete random variable has a finite or countably infinite set of possible values. Its probability mass function specifies the probability of each value. The probabilities must be nonnegative and sum to one. For example, the number of successful deliveries in a batch can range from zero to the size of the batch. A probability distribution describes uncertainty under a stated model, not a list of guaranteed future events.

## Expectation

Expected value is a probability-weighted average. If a variable takes values x₁ through xₖ with probabilities p₁ through pₖ, its expectation is the sum of xᵢpᵢ. It need not be a possible observed outcome: the expected value of a fair six-sided die is 3.5, though no roll equals 3.5. Repeated independent trials under stable conditions can make the sample mean approach the expectation. This does not imply a small sample will match it.

## Variance and spread

Variance is the expected squared deviation from the mean: Var(X) = E[(X − E[X])²]. Standard deviation is its square root, expressed in the original measurement units. Two distributions can have the same mean and very different risk or uncertainty. For independent variables, the variance of their sum equals the sum of their variances; if variables are dependent, covariance terms matter. Expected values add regardless of independence when the expectations exist.

## Worked example

A fictional delivery operation completes 0, 1 or 2 orders in a short period with probabilities 0.2, 0.5 and 0.3. Expected orders = 0(0.2) + 1(0.5) + 2(0.3) = 1.1. The second moment is 0²(0.2) + 1²(0.5) + 2²(0.3) = 1.7. Variance = 1.7 − 1.1² = 0.49; standard deviation is 0.7 orders. A single period cannot produce exactly 1.1 orders. If ten independent periods follow this model, expected total orders equal 11, with variance 4.9.

## Further reading

Harvard University: Introduction to Probability. Original Open Lantern chapter; course link is for supplementary study and topic alignment, not a claim that its text has been adapted or that Harvard reviewed this material.','["Compute expected value and variance for a discrete random variable and explain the distinction between long-run averages and individual outcomes."]'::jsonb) on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-22-66da12eb-q1','college-course-22-66da12eb','A variable equals 0 with probability 0.75 and 4 with probability 0.25. Find its mean.','1.','1.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-22-66da12eb-q2','college-course-22-66da12eb','Why can an expected value differ from every possible observed value?','It is a weighted average, not a promised individual outcome.','It is a weighted average, not a promised individual outcome.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-22-66da12eb-q3','college-course-22-66da12eb','For the same 0-or-4 variable, find variance.','E[X²] = 4; variance = 4 − 1² = 3.','E[X²] = 4; variance = 4 − 1² = 3.') on conflict(id) do nothing;
insert into public.chapter_sources(chapter_id,source_id) values ('college-course-22-66da12eb','import-source-4-66da12eb') on conflict do nothing;
insert into public.books(id,department_id,title,author_credit) values ('college-general-biology','general-biology','College Foundations: General Biology','Round Table Press / Open Lantern — AI-assisted original draft') on conflict(id) do nothing;
insert into public.editions(id,book_id,version,review_status,is_public,license_note) values ('college-general-biology-0.1-66da12eb','college-general-biology','0.1-66da12eb','ai-assisted-draft',false,'Original draft; independent educational review and publication license confirmation pending. Third-party references linked only.') on conflict(id) do nothing;
insert into public.chapters(id,edition_id,position,title,body,learning_objectives) values ('college-course-4-66da12eb','college-general-biology-0.1-66da12eb',1,'Cells, membranes and energy','Learning objective: Compare cell types and explain transport, ATP and respiration.

## The cell as a system

Cells are fundamental units of life. Both prokaryotic and eukaryotic cells have a plasma membrane, genetic information and ribosomes. Prokaryotes lack a membrane-bound nucleus; eukaryotes have one and generally possess specialized membrane-bound organelles. In many eukaryotes, mitochondria participate in aerobic respiration. Plant cells typically contain a cell wall, and photosynthetic plant cells contain chloroplasts. Cells maintain internal conditions through regulated exchanges with their surroundings.

## Membrane transport

A phospholipid bilayer forms a selective boundary. Small nonpolar molecules can diffuse through it; ions and many polar molecules require proteins. Diffusion is net movement down a concentration gradient due to random molecular motion. Osmosis is net water movement across a selectively permeable membrane in response to water potential differences. Facilitated diffusion uses membrane proteins without directly requiring cellular energy. Active transport moves substances against an electrochemical gradient using energy directly or indirectly.

## Energy and metabolism

Metabolism includes the chemical reactions occurring in a cell. Enzymes increase reaction rates by lowering activation energy, but do not change the overall equilibrium. ATP helps couple energy-releasing reactions to energy-requiring processes. In aerobic respiration, cells harvest energy from nutrients, transferring electrons through pathways that ultimately use oxygen as the terminal electron acceptor. Glycolysis occurs in the cytosol; in typical eukaryotes later aerobic stages are associated with mitochondria. Photosynthesis stores light energy in chemical forms.

## Worked example

An animal cell placed in a solution with a higher concentration of effectively nonpenetrating solutes than its interior tends to lose water and shrink. In a solution with lower effective solute concentration outside, water tends to enter and the cell may swell. The direction of net movement depends on relevant concentration and pressure differences and membrane permeability. Plant cell walls can limit swelling and allow turgor pressure to develop.','["Compare cell types and explain transport, ATP and respiration."]'::jsonb) on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-4-66da12eb-q1','college-course-4-66da12eb','Name three structures shared by prokaryotic and eukaryotic cells.','Plasma membrane, genetic material and ribosomes.','Plasma membrane, genetic material and ribosomes.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-4-66da12eb-q2','college-course-4-66da12eb','Does facilitated diffusion directly consume ATP?','No. It moves substances down their electrochemical gradient through proteins.','No. It moves substances down their electrochemical gradient through proteins.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-4-66da12eb-q3','college-course-4-66da12eb','What does an enzyme change?','It lowers activation energy, increasing the reaction rate, without changing equilibrium.','It lowers activation energy, increasing the reaction rate, without changing equilibrium.') on conflict(id) do nothing;
insert into public.books(id,department_id,title,author_credit) values ('college-general-psychology','general-psychology','College Foundations: General Psychology','Round Table Press / Open Lantern — AI-assisted original draft') on conflict(id) do nothing;
insert into public.editions(id,book_id,version,review_status,is_public,license_note) values ('college-general-psychology-0.1-66da12eb','college-general-psychology','0.1-66da12eb','ai-assisted-draft',false,'Original draft; independent educational review and publication license confirmation pending. Third-party references linked only.') on conflict(id) do nothing;
insert into public.chapters(id,edition_id,position,title,body,learning_objectives) values ('college-course-5-66da12eb','college-general-psychology-0.1-66da12eb',1,'Behavior, learning and scientific methods','Learning objective: Distinguish classical and operant conditioning and evaluate research.

## Psychology as a science

Psychology studies behavior and mental processes using empirical methods. A hypothesis is a testable prediction; a theory is a broader explanatory framework supported and revised through evidence. Researchers use observation, surveys, experiments and other methods. An operational definition specifies how a variable is measured or manipulated. Memory could be measured as the number of words correctly recalled after a delay. Different measures capture different aspects of a concept.

## Learning through association

Classical conditioning occurs when a stimulus comes to predict another stimulus and can elicit a learned response. A sound repeatedly paired with food may eventually produce a response associated with food. Operant conditioning concerns how consequences affect the future probability of behavior. Reinforcement increases behavior; punishment decreases it. Positive means adding a stimulus, negative means removing one. Negative reinforcement is not punishment: silencing an unpleasant alarm by fastening a seat belt can reinforce fastening.

## Research quality and ethics

In an experiment, an independent variable is manipulated and a dependent variable measured. Random assignment helps reduce systematic preexisting differences between groups. A control group provides a comparison. Consider alternative explanations, measurement reliability, validity, and whether findings generalize. Ethical research protects participants through appropriate informed consent, confidentiality, risk minimization and review. Classroom examples should not be used to diagnose people.

## Worked example

A researcher assigns students randomly to two groups. One studies a word list by rereading, the other uses retrieval practice for the same amount of time. Both complete an identical test two days later. Study technique is the independent variable and recall score is the dependent variable. Random assignment helps reduce selection bias, while equal study time controls one potential confound. Replication with other groups would strengthen confidence.','["Distinguish classical and operant conditioning and evaluate research."]'::jsonb) on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-5-66da12eb-q1','college-course-5-66da12eb','A student studies more because studying stops an unpleasant reminder. What is this?','Negative reinforcement, if removal of the reminder increases studying.','Negative reinforcement, if removal of the reminder increases studying.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-5-66da12eb-q2','college-course-5-66da12eb','What is the dependent variable in a study of light exposure and reaction time?','Reaction time.','Reaction time.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-5-66da12eb-q3','college-course-5-66da12eb','Why use random assignment?','To help balance preexisting differences across conditions.','To help balance preexisting differences across conditions.') on conflict(id) do nothing;
insert into public.books(id,department_id,title,author_credit) values ('college-principles-of-economics','economics','College Foundations: Principles of Economics','Round Table Press / Open Lantern — AI-assisted original draft') on conflict(id) do nothing;
insert into public.editions(id,book_id,version,review_status,is_public,license_note) values ('college-principles-of-economics-0.1-66da12eb','college-principles-of-economics','0.1-66da12eb','ai-assisted-draft',false,'Original draft; independent educational review and publication license confirmation pending. Third-party references linked only.') on conflict(id) do nothing;
insert into public.chapters(id,edition_id,position,title,body,learning_objectives) values ('college-course-6-66da12eb','college-principles-of-economics-0.1-66da12eb',1,'Supply, demand, equilibrium and policy','Learning objective: Calculate equilibrium and distinguish shortages from surpluses.

## Demand and supply

Demand describes the quantity buyers are willing and able to purchase at each price, other conditions fixed. Supply describes the quantity sellers are willing and able to offer at each price. In a standard competitive model, demand slopes downward and supply slopes upward. A change in the good''s own price moves along a curve. Changes in income, preferences, technology or input costs can shift a curve. For a normal good, higher income increases demand; for an inferior good, it reduces demand, other things equal.

## Equilibrium and adjustment

Market equilibrium is the price where quantity demanded equals quantity supplied. Below it, a shortage means buyers want more than sellers offer. Above it, a surplus means sellers offer more than buyers want. Price adjustments may coordinate plans, but real markets include contracts, regulations, imperfect information and market power. A simple model is a useful baseline, not a complete account of every market.

## Policy and welfare

A binding price ceiling is a legal maximum below equilibrium. It may create shortages, waiting or nonprice rationing. A binding price floor is a minimum above equilibrium and may create excess supply. Consumer surplus is the difference between willingness to pay and the price paid; producer surplus is the difference between the price received and minimum acceptable amount in the supply model. Policy evaluation should consider distribution, administrative costs, externalities and institutional context.

## Worked example

Let Qd = 100 − 5P and Qs = 20 + 5P. Equating them gives P = 8 and Q = 60. At P = 6, Qd = 70 and Qs = 50: shortage = 20. At P = 10, Qd = 50 and Qs = 70: surplus = 20. Improved technology shifts supply to Qs = 40 + 5P. Equating demand and new supply yields P = 6 and Q = 70.

Diagram: Scaled graph of Qd = 100 − 5P and Qs = 20 + 5P. The equilibrium is Q = 60, P = 8. Full graphic preserved in the original College Foundations page (course-6).','["Calculate equilibrium and distinguish shortages from surpluses."]'::jsonb) on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-6-66da12eb-q1','college-course-6-66da12eb','At P = 4, find the shortage using the original equations.','Qd = 80, Qs = 40, shortage = 40.','Qd = 80, Qs = 40, shortage = 40.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-6-66da12eb-q2','college-course-6-66da12eb','If input costs rise, which curve shifts and how?','Supply shifts left, all else equal.','Supply shifts left, all else equal.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-6-66da12eb-q3','college-course-6-66da12eb','Does a price ceiling of $12 bind if equilibrium is $8?','No.','No.') on conflict(id) do nothing;
insert into public.chapters(id,edition_id,position,title,body,learning_objectives) values ('college-course-17-66da12eb','college-principles-of-economics-0.1-66da12eb',2,'Elasticity, revenue and consumer responsiveness','Learning objective: Calculate midpoint price elasticity of demand and interpret total revenue changes.

## Elasticity

Elasticity measures proportional responsiveness. Price elasticity of demand compares the percentage change in quantity demanded with the percentage change in price. The ratio is ordinarily negative for a downward-sloping demand curve; introductory economics often reports its absolute magnitude. Demand is elastic when magnitude exceeds one, inelastic when it is less than one, and unit elastic when it equals one. Elasticity differs from slope because it is expressed as a ratio of proportional changes and has no units.

## The midpoint method

For two observed points, divide each change by the average of its starting and ending values. If price rises from $10 to $12 and quantity demanded falls from 100 to 80, percentage price change is 2/11 ≈ 18.18%, while quantity change is −20/90 ≈ −22.22%. The elasticity magnitude is approximately 1.22. Using the midpoint avoids obtaining a different magnitude simply because the direction of comparison is reversed.

## Revenue and market conditions

Total revenue equals price times quantity sold. In the example, revenue falls from $1,000 to $960 as price rises. When demand is elastic, an increase in price along an unchanged demand curve tends to reduce revenue over the relevant range; with inelastic demand, it tends to increase revenue. Revenue is not profit because costs have not been subtracted. Substitutes, time available to adjust and the importance of a purchase in a budget can affect responsiveness.

## Worked example

A theater lowers its ticket price from $20 to $16. Attendance rises from 200 to 260. Midpoint price change is −4/18 ≈ −22.22%; midpoint quantity change is 60/230 ≈ 26.09%. Elasticity magnitude is approximately 1.17. Total revenue rises from $4,000 to $4,160. The result assumes the quantity change is a response along the same demand curve; if a popular new show simultaneously increases demand, these two observations alone do not identify price elasticity.','["Calculate midpoint price elasticity of demand and interpret total revenue changes."]'::jsonb) on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-17-66da12eb-q1','college-course-17-66da12eb','If price rises 10% and quantity demanded falls 5%, what is elasticity magnitude using those percentages?','0.5, inelastic.','0.5, inelastic.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-17-66da12eb-q2','college-course-17-66da12eb','Does higher total revenue guarantee higher profit?','No. Costs can rise or change in other ways.','No. Costs can rise or change in other ways.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-17-66da12eb-q3','college-course-17-66da12eb','Why is elasticity different from slope?','It measures percentage changes rather than changes in raw units.','It measures percentage changes rather than changes in raw units.') on conflict(id) do nothing;
insert into public.chapters(id,edition_id,position,title,body,learning_objectives) values ('college-course-21-66da12eb','college-principles-of-economics-0.1-66da12eb',3,'Opportunity, mobility and interpreting social data','Learning objective: Distinguish absolute and relative mobility and explain why observational differences need careful causal analysis.

## Economic mobility

Mobility describes changes in economic position. Absolute upward income mobility can refer to earning more in real terms than one''s parents did at a comparable age. Relative mobility concerns movement in the distribution, such as rising from a lower income percentile to a higher one. An economy can experience rising real incomes across most groups without changing relative ranks much. Conversely, rank changes need not mean everyone''s living standard has improved. Always ask how income, time, household composition and prices are measured.

## Place and opportunity

Neighborhoods differ in access to schools, employment, transportation, housing and public services. Comparing outcomes across places may reveal patterns worth investigating. However, families do not move randomly, so differences may reflect both local conditions and characteristics of the people who live there. A statistical association between a neighborhood and later earnings is not automatically the effect of living in that neighborhood. Causal studies need credible comparison groups, a defensible design and transparent assumptions.

## Reading group statistics

An average summarizes a distribution but hides variation. When evaluating income data, distinguish nominal dollars from inflation-adjusted dollars; distinguish individual income from household income; and examine sample sizes and uncertainty. A percentile measures position relative to a reference distribution. Comparing the 40th percentile across two periods does not necessarily compare the same people. A mobility measure should specify whose outcomes are followed and over what interval.

## Worked example

Consider a fictional sample of ten adult children from lower-income households. Six have higher inflation-adjusted earnings than their parents did at the same age. Four moved from the bottom income fifth into a higher fifth. In this example absolute upward mobility is 60%, while the specified relative mobility measure is 40%. The two measures answer different questions. A second fictional town with an absolute rate of 80% cannot automatically be credited with a causal advantage; differences in sample composition and economic history must be considered.

## Further reading

Harvard University: Big Data for Social Good. Original Open Lantern chapter; course link is for supplementary study and topic alignment, not a claim that its text has been adapted or that Harvard reviewed this material.','["Distinguish absolute and relative mobility and explain why observational differences need careful causal analysis."]'::jsonb) on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-21-66da12eb-q1','college-course-21-66da12eb','Can everyone earn more in real terms while relative ranks remain unchanged?','Yes. Absolute incomes can rise even if ordering stays the same.','Yes. Absolute incomes can rise even if ordering stays the same.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-21-66da12eb-q2','college-course-21-66da12eb','Why is comparing two towns not automatically a causal experiment?','The people, histories and conditions may differ in ways unrelated to the proposed cause.','The people, histories and conditions may differ in ways unrelated to the proposed cause.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-21-66da12eb-q3','college-course-21-66da12eb','Why adjust historical income for inflation?','To compare purchasing power instead of confusing price changes with changes in real income.','To compare purchasing power instead of confusing price changes with changes in real income.') on conflict(id) do nothing;
insert into public.chapter_sources(chapter_id,source_id) values ('college-course-21-66da12eb','import-source-3-66da12eb') on conflict do nothing;
insert into public.books(id,department_id,title,author_credit) values ('college-research-and-college-success','research-and-college-success','College Foundations: Research and College Success','Round Table Press / Open Lantern — AI-assisted original draft') on conflict(id) do nothing;
insert into public.editions(id,book_id,version,review_status,is_public,license_note) values ('college-research-and-college-success-0.1-66da12eb','college-research-and-college-success','0.1-66da12eb','ai-assisted-draft',false,'Original draft; independent educational review and publication license confirmation pending. Third-party references linked only.') on conflict(id) do nothing;
insert into public.chapters(id,edition_id,position,title,body,learning_objectives) values ('college-course-7-66da12eb','college-research-and-college-success-0.1-66da12eb',1,'Reading sources, taking notes and academic integrity','Learning objective: Evaluate evidence, cite sources and establish a study routine.

## Reading with purpose

Before reading, inspect headings, summary and key terms. Convert headings into questions. Identify the main claim, definitions and supporting evidence. After a section, close the text and write a short explanation from memory. Compare it with the original and correct misunderstandings. Active recall and spaced practice help reveal gaps that familiar-looking text can conceal.

## Source evaluation

Start with the author, publisher, purpose and publication date. A primary source provides original evidence, such as a study''s data or historical document. A secondary source interprets or synthesizes primary material. The distinction depends partly on the research question. Check whether claims are supported by appropriate methods and whether a source has been corrected or superseded. A publication''s reputation does not eliminate the need to assess the specific claim.

## Academic integrity

Citations identify borrowed ideas, data and exact language. Direct quotations require quotation marks or appropriate block formatting and attribution. Paraphrasing requires expressing an idea in your own words and still citing the source. Changing a few words is insufficient. Keep notes that distinguish quotations from paraphrases and your own analysis. Follow course policies on collaboration and AI use. Verify that any suggested citation actually exists and supports the claim.

## Worked example

For a week with a history reading, algebra quiz and biology lab, schedule separate focused sessions: preview history and write questions, solve algebra problems without notes before checking answers, and prepare for the lab by reviewing safety procedures and variables. Return to missed problems the next day. Schedule breaks and leave buffer time. If you cannot explain a concept or solve a new problem, seek feedback from an instructor or tutor.','["Evaluate evidence, cite sources and establish a study routine."]'::jsonb) on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-7-66da12eb-q1','college-course-7-66da12eb','Can you omit a citation if you paraphrase a researcher''s idea?','Generally no; the idea still requires attribution.','Generally no; the idea still requires attribution.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-7-66da12eb-q2','college-course-7-66da12eb','Why is a large sample not sufficient proof of quality?','Bias, confounding and invalid measurements may remain.','Bias, confounding and invalid measurements may remain.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-7-66da12eb-q3','college-course-7-66da12eb','Describe an active-recall exercise for biology.','Close the book, draw or explain a cell from memory, then check and correct it.','Close the book, draw or explain a cell from memory, then check and correct it.') on conflict(id) do nothing;
insert into public.books(id,department_id,title,author_credit) values ('college-general-chemistry','general-chemistry','College Foundations: General Chemistry','Round Table Press / Open Lantern — AI-assisted original draft') on conflict(id) do nothing;
insert into public.editions(id,book_id,version,review_status,is_public,license_note) values ('college-general-chemistry-0.1-66da12eb','college-general-chemistry','0.1-66da12eb','ai-assisted-draft',false,'Original draft; independent educational review and publication license confirmation pending. Third-party references linked only.') on conflict(id) do nothing;
insert into public.chapters(id,edition_id,position,title,body,learning_objectives) values ('college-course-8-66da12eb','college-general-chemistry-0.1-66da12eb',1,'Atoms, moles and chemical equations','Learning objective: Describe atoms, balance equations and convert mass to moles.

## Atoms and elements

An element is defined by its atomic number, the number of protons in the nucleus. Isotopes have different numbers of neutrons. Neutral atoms contain equal numbers of protons and electrons; ions have gained or lost electrons relative to neutral atoms. Chemical behavior depends strongly on electron arrangements, especially valence electrons. A chemical formula identifies the kinds and relative numbers of atoms, not necessarily detailed geometry.

## Counting with moles

The mole is the SI unit of amount of substance. One mole contains exactly 6.02214076 × 10²³ specified entities. Molar mass relates grams and moles: n = mass/molar mass. Water has a molar mass of approximately 18.02 g/mol. A 36.04 g sample contains approximately 2.00 mol of water molecules. Dividing grams by grams per mole yields moles. A mole is not a mass: equal amounts in moles of different substances generally have different masses.

## Conservation and stoichiometry

A balanced equation has equal numbers of atoms of each element on both sides. Change coefficients, not subscripts, to balance it. Subscripts are part of the substance''s identity. In 2H₂ + O₂ → 2H₂O, the mole ratio of hydrogen to oxygen to water is 2:1:2. Stoichiometry uses these ratios to calculate quantities. A limiting reactant is consumed first according to the reaction stoichiometry. Theoretical yield assumes completion; actual yields can be lower.

## Worked example

For 2H₂ + O₂ → 2H₂O, suppose 3.00 mol H₂ and 2.00 mol O₂ are available. Hydrogen requires 1.50 mol oxygen, so hydrogen is limiting. The theoretical water yield is 3.00 mol, or approximately 54.1 g. This is a paper calculation only, not an experiment to perform; hydrogen and oxygen mixtures can be hazardous.','["Describe atoms, balance equations and convert mass to moles."]'::jsonb) on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-8-66da12eb-q1','college-course-8-66da12eb','How many neutrons are in carbon-14, atomic number 6?','8.','8.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-8-66da12eb-q2','college-course-8-66da12eb','How many moles are in 44.01 g of CO₂ (44.01 g/mol)?','1.00 mol.','1.00 mol.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-8-66da12eb-q3','college-course-8-66da12eb','Balance N₂ + H₂ → NH₃.','N₂ + 3H₂ → 2NH₃.','N₂ + 3H₂ → 2NH₃.') on conflict(id) do nothing;
insert into public.books(id,department_id,title,author_credit) values ('college-american-government','american-government','College Foundations: American Government','Round Table Press / Open Lantern — AI-assisted original draft') on conflict(id) do nothing;
insert into public.editions(id,book_id,version,review_status,is_public,license_note) values ('college-american-government-0.1-66da12eb','college-american-government','0.1-66da12eb','ai-assisted-draft',false,'Original draft; independent educational review and publication license confirmation pending. Third-party references linked only.') on conflict(id) do nothing;
insert into public.chapters(id,edition_id,position,title,body,learning_objectives) values ('college-course-9-66da12eb','college-american-government-0.1-66da12eb',1,'Constitutional government and the separation of powers','Learning objective: Explain how the Constitution divides authority and distinguishes federalism from checks and balances.

## Why a constitution matters

A constitution establishes the basic rules of government. The United States Constitution creates federal institutions, assigns powers, and limits government authority. The first ten amendments, known as the Bill of Rights, protect important liberties. Later amendments have changed the constitutional system, including citizenship, voting protections and the selection of senators. Understanding government requires distinguishing the text of the Constitution from the laws, judicial decisions and institutional practices that implement it.

## Three branches

Article I establishes Congress, which exercises federal legislative powers. Article II establishes the presidency and executive authority. Article III establishes the federal judicial power. The branches are not completely independent: legislation ordinarily requires passage by both houses and presentment to the president; Congress can override a veto by the required two-thirds votes. Federal courts can evaluate the constitutionality of laws in cases within their jurisdiction. Checks and balances describe these interactions; separation of powers describes the allocation of different functions.

## Federalism and civil liberties

Federalism distributes governing authority between the national government and the states. The federal government has enumerated powers, including the power to regulate interstate commerce. States exercise broad governing authority subject to the federal Constitution and valid federal law. Civil liberties constrain government interference with protected freedoms, while civil rights concern legal protections against unequal treatment. The Fourteenth Amendment plays an important role in applying constitutional protections to states. Rights questions often involve interpretation and competing interests.

## Worked example

Suppose Congress passes a bill and the president vetoes it. The bill ordinarily does not become law unless Congress overrides the veto by a two-thirds vote in each house. If a resulting law is challenged in an appropriate court case, the court may consider whether it conflicts with the Constitution. This is an example of checks and balances, not federalism; federalism would involve the division of authority between a state and the national government.','["Explain how the Constitution divides authority and distinguishes federalism from checks and balances."]'::jsonb) on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-9-66da12eb-q1','college-course-9-66da12eb','What is the difference between federalism and separation of powers?','Federalism divides power between levels of government; separation of powers distributes functions among branches.','Federalism divides power between levels of government; separation of powers distributes functions among branches.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-9-66da12eb-q2','college-course-9-66da12eb','Which branch ordinarily enacts federal statutes?','Congress, subject to the constitutional legislative process.','Congress, subject to the constitutional legislative process.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-9-66da12eb-q3','college-course-9-66da12eb','Can a president''s veto always prevent a bill from becoming law?','No. Congress can override it with the required two-thirds votes in both houses.','No. Congress can override it with the required two-thirds votes in both houses.') on conflict(id) do nothing;
insert into public.books(id,department_id,title,author_credit) values ('college-world-history','world-history','College Foundations: World History','Round Table Press / Open Lantern — AI-assisted original draft') on conflict(id) do nothing;
insert into public.editions(id,book_id,version,review_status,is_public,license_note) values ('college-world-history-0.1-66da12eb','college-world-history','0.1-66da12eb','ai-assisted-draft',false,'Original draft; independent educational review and publication license confirmation pending. Third-party references linked only.') on conflict(id) do nothing;
insert into public.chapters(id,edition_id,position,title,body,learning_objectives) values ('college-course-10-66da12eb','college-world-history-0.1-66da12eb',1,'Civilizations, agriculture and historical evidence','Learning objective: Explain how historians use evidence and why early agricultural societies developed differently.

## History is an interpretation of evidence

Historians investigate how human societies changed over time. Their evidence includes artifacts, written records, oral traditions, architecture and environmental data. A primary source comes from the period or participants under study; a secondary source analyzes such evidence. Sources have perspectives and limitations. A royal inscription may exaggerate victories, and surviving tax records may reveal more about official institutions than about ordinary households. Comparing independent evidence can strengthen interpretations.

## The development of agriculture

For much of human history, communities obtained food through hunting, gathering, fishing and other strategies. Agriculture arose in multiple regions at different times. Cultivation and animal domestication sometimes supported denser settlements, food storage and specialized occupations. These changes were neither instantaneous nor universal. Some societies combined farming with foraging or pastoralism. Agriculture also brought challenges, including greater dependence on harvests and, in many places, new exposure to disease and unequal control of resources.

## Cities, states and exchange

Early urban centers developed in regions including Mesopotamia, the Nile Valley, the Indus Valley and China. Water management, trade, political institutions, religious practices and craft specialization shaped these societies in different ways. Writing systems emerged in several places and served purposes such as administration, ritual and recordkeeping. Not every complex society developed writing, and the absence of written records does not imply the absence of sophisticated institutions. Archaeology helps recover histories that written sources overlook.

## Worked example

Imagine excavators find storage jars, standardized weights and imported stone at a settlement. These objects support hypotheses about storage, exchange and trade. They do not by themselves prove that a king controlled trade or that everyone shared resources equally. Researchers could compare the distribution of goods among households, investigate the stone''s origin and examine other settlements to test competing explanations.','["Explain how historians use evidence and why early agricultural societies developed differently."]'::jsonb) on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-10-66da12eb-q1','college-course-10-66da12eb','Why might a ruler''s inscription be incomplete evidence?','It may present events selectively to legitimize the ruler.','It may present events selectively to legitimize the ruler.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-10-66da12eb-q2','college-course-10-66da12eb','Did agriculture begin everywhere at the same time?','No; cultivation and domestication developed independently in multiple regions over long periods.','No; cultivation and domestication developed independently in multiple regions over long periods.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-10-66da12eb-q3','college-course-10-66da12eb','What can imported stone suggest, and what can it not establish alone?','It suggests movement of material through exchange or travel but does not identify the exact political or economic system.','It suggests movement of material through exchange or travel but does not identify the exact political or economic system.') on conflict(id) do nothing;
insert into public.books(id,department_id,title,author_credit) values ('college-sociology','sociology','College Foundations: Sociology','Round Table Press / Open Lantern — AI-assisted original draft') on conflict(id) do nothing;
insert into public.editions(id,book_id,version,review_status,is_public,license_note) values ('college-sociology-0.1-66da12eb','college-sociology','0.1-66da12eb','ai-assisted-draft',false,'Original draft; independent educational review and publication license confirmation pending. Third-party references linked only.') on conflict(id) do nothing;
insert into public.chapters(id,edition_id,position,title,body,learning_objectives) values ('college-course-11-66da12eb','college-sociology-0.1-66da12eb',1,'Society, culture and social institutions','Learning objective: Distinguish social structure, culture and individual behavior using sociological perspectives.

## The sociological perspective

Sociology studies social relationships, institutions and patterns of collective life. A sociological question connects individual experiences with broader conditions. For example, a student''s difficulty finishing a degree might involve personal circumstances, tuition, transportation, work schedules and access to childcare. These explanations need not exclude one another. The sociological imagination connects biography with historical and institutional context.

## Culture, norms and roles

Culture includes shared meanings, symbols, knowledge, practices and material objects. Norms are expectations for behavior; values express ideas about what matters. A role is a set of expectations associated with a social position. Role conflict occurs when expectations from different roles compete, such as when a worker must attend a meeting during a required class. Socialization is the process through which people learn norms and identities, but people also challenge and change them.

## Institutions and perspectives

Institutions such as education, families, governments and markets organize recurring social activities. Functionalist approaches examine how institutions contribute to social coordination and stability, including unintended consequences. Conflict approaches examine power, inequality and competing interests. Symbolic interactionist approaches examine how people create meanings in everyday interactions. Each highlights different questions. A well-designed study should specify evidence that could support or challenge an explanation.

## Worked example

Consider differences in participation in campus clubs. A functionalist might investigate how clubs help students develop connections. A conflict-oriented researcher might examine whether membership fees and time demands exclude some students. An interactionist might study how newcomers learn club norms. Researchers could combine interviews, observation and participation records, taking care not to infer motives from attendance alone.','["Distinguish social structure, culture and individual behavior using sociological perspectives."]'::jsonb) on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-11-66da12eb-q1','college-course-11-66da12eb','Give an example of role conflict.','A parent who must work during a child''s school meeting faces competing expectations.','A parent who must work during a child''s school meeting faces competing expectations.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-11-66da12eb-q2','college-course-11-66da12eb','Which perspective emphasizes everyday meanings?','Symbolic interactionism.','Symbolic interactionism.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-11-66da12eb-q3','college-course-11-66da12eb','Does a statistical group difference explain every individual?','No. Group patterns do not determine each person''s experience or establish causes by themselves.','No. Group patterns do not determine each person''s experience or establish causes by themselves.') on conflict(id) do nothing;
insert into public.books(id,department_id,title,author_credit) values ('college-physics','physics','College Foundations: Physics','Round Table Press / Open Lantern — AI-assisted original draft') on conflict(id) do nothing;
insert into public.editions(id,book_id,version,review_status,is_public,license_note) values ('college-physics-0.1-66da12eb','college-physics','0.1-66da12eb','ai-assisted-draft',false,'Original draft; independent educational review and publication license confirmation pending. Third-party references linked only.') on conflict(id) do nothing;
insert into public.chapters(id,edition_id,position,title,body,learning_objectives) values ('college-course-12-66da12eb','college-physics-0.1-66da12eb',1,'Motion, forces and energy','Learning objective: Use basic kinematics, Newton''s second law and kinetic energy in one-dimensional examples.

## Describing motion

Position describes where an object is relative to a reference point. Displacement is final position minus initial position, while distance is the total length of the path. Average velocity is displacement divided by elapsed time; average speed is distance divided by elapsed time. Acceleration describes the rate of change of velocity. Velocity and acceleration have direction, so a negative value indicates direction relative to the chosen coordinate system, not automatically slowing down.

## Newton''s laws

Newton''s first law states that an object remains at rest or moves with constant velocity unless acted on by a nonzero net external force. Newton''s second law for constant mass is Fnet = ma. The third law describes equal and opposite interaction forces on different objects. A free-body diagram shows external forces acting on one chosen object. For a box on a level surface, these may include gravity, the normal force, an applied push and friction. Do not cancel action-reaction forces on the same diagram; they act on different objects.

## Work and energy

Work by a constant force equals force times displacement times the cosine of the angle between them. Kinetic energy is KE = ½mv². The work-energy theorem states that net work equals the change in kinetic energy. Gravitational potential energy near Earth''s surface is approximately mgh relative to a selected height. Mechanical energy is conserved when only conservative forces do work; friction may transfer mechanical energy into thermal energy. Total energy remains conserved for a properly defined isolated system.

## Worked example

A 2 kg cart starts at rest on a horizontal frictionless track. A constant horizontal net force of 6 N accelerates it at 3 m/s². After 4 seconds its speed is 12 m/s and displacement is ½(3)(4²) = 24 m. The net work is 6 × 24 = 144 J. Its kinetic energy is ½(2)(12²) = 144 J. Both methods agree because the assumptions of constant net force and no friction are satisfied.','["Use basic kinematics, Newton''s second law and kinetic energy in one-dimensional examples."]'::jsonb) on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-12-66da12eb-q1','college-course-12-66da12eb','A 5 kg object experiences a net force of 20 N. Find acceleration.','4 m/s².','4 m/s².') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-12-66da12eb-q2','college-course-12-66da12eb','What is the kinetic energy of a 3 kg object moving at 4 m/s?','24 J.','24 J.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-12-66da12eb-q3','college-course-12-66da12eb','An object travels 10 m east and 10 m west in 5 seconds. What is its average velocity?','Zero; net displacement is zero, although average speed is 4 m/s.','Zero; net displacement is zero, although average speed is 4 m/s.') on conflict(id) do nothing;
insert into public.books(id,department_id,title,author_credit) values ('college-philosophy','philosophy','College Foundations: Philosophy','Round Table Press / Open Lantern — AI-assisted original draft') on conflict(id) do nothing;
insert into public.editions(id,book_id,version,review_status,is_public,license_note) values ('college-philosophy-0.1-66da12eb','college-philosophy','0.1-66da12eb','ai-assisted-draft',false,'Original draft; independent educational review and publication license confirmation pending. Third-party references linked only.') on conflict(id) do nothing;
insert into public.chapters(id,edition_id,position,title,body,learning_objectives) values ('college-course-13-66da12eb','college-philosophy-0.1-66da12eb',1,'Logic, arguments and ethical reasoning','Learning objective: Identify premises and conclusions, distinguish validity from truth, and compare ethical frameworks.

## What makes a reason an argument?

In philosophy, an argument is a set of statements offered in support of a conclusion. Premises are the reasons; the conclusion is what they are meant to establish. Arguments may be explicit or implicit. A deductive argument is valid if it is impossible for all premises to be true and its conclusion false. Soundness requires validity and true premises. An inductive argument offers evidence that makes a conclusion more or less plausible without guaranteeing it.

## Recognizing weaknesses

An argument can fail because its premises are unsupported, because its inference is weak, or because relevant alternatives are ignored. A false dilemma presents too few options. An ad hominem attack substitutes an irrelevant personal criticism for evaluation of a claim. A hasty generalization draws a broad conclusion from inadequate examples. These labels are useful only when we explain the specific flaw; calling something a fallacy is not a substitute for analyzing it.

## Ethical reasoning

Ethical philosophy examines how people ought to act and what makes actions or institutions right or wrong. Consequentialist theories emphasize consequences; deontological theories emphasize duties or constraints; virtue ethics emphasizes character and practical wisdom. These approaches are diverse rather than single fixed formulas. A decision about allocating limited tutoring resources might raise questions about overall benefit, equal treatment, commitments to students and the virtues of a responsible educator. Good ethical arguments make assumptions explicit and consider objections.

## Worked example

Premise 1: All squares have four sides. Premise 2: This figure is a square. Conclusion: This figure has four sides. The inference is valid. If the figure is actually a circle, premise 2 is false and the argument is unsound even though its form remains valid. Contrast this with ''All squares have four sides; this figure has four sides; therefore it is a square.'' A rectangle that is not a square is a counterexample to the second inference.','["Identify premises and conclusions, distinguish validity from truth, and compare ethical frameworks."]'::jsonb) on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-13-66da12eb-q1','college-course-13-66da12eb','Can a valid argument have a false premise?','Yes. Validity concerns the relationship between premises and conclusion.','Yes. Validity concerns the relationship between premises and conclusion.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-13-66da12eb-q2','college-course-13-66da12eb','What is needed for a deductive argument to be sound?','It must be valid and all premises must be true.','It must be valid and all premises must be true.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-13-66da12eb-q3','college-course-13-66da12eb','Which ethical family emphasizes consequences?','Consequentialism, though theories differ about which consequences matter.','Consequentialism, though theories differ about which consequences matter.') on conflict(id) do nothing;
insert into public.chapters(id,edition_id,position,title,body,learning_objectives) values ('college-course-20-66da12eb','college-philosophy-0.1-66da12eb',2,'Justice, fairness and public decisions','Learning objective: Compare three approaches to fairness and explain an ethical disagreement without misrepresenting either side.

## What is being distributed?

Questions of distributive justice ask how benefits and burdens should be allocated. Examples include scholarships, access to medical services, tax obligations and responsibilities for shared resources. Equal treatment can mean equal shares, equal opportunities, equal legal rights or applying the same procedure to everyone. These meanings are not interchangeable. Giving everyone an identical resource may produce unequal practical access when people begin with different needs or circumstances.

## Competing principles

A welfare-based approach considers the overall consequences of a policy. A rights-based approach asks whether actions respect protected freedoms, duties or claims even when doing so is costly. An opportunity-oriented approach examines whether people have a fair chance to pursue valued goals. These are broad categories: different thinkers interpret welfare, rights and opportunity differently. A careful argument identifies which conception it uses, explains why, and asks whether the proposed rule can be defended consistently across comparable cases.

## The role of evidence

Ethical reasoning is not merely collecting facts, but factual assumptions still matter. A policy may look attractive because an advocate predicts benefits that never occur. Conversely, accurate data cannot by itself establish which moral principle ought to govern a decision. Distinguish empirical premises, which concern what happens, from normative premises, which concern what ought to happen. In a public argument, participants may share evidence while disagreeing about moral priorities.

## Worked example

A college has funds for ten tutoring sessions and receives twenty requests. One policy distributes sessions by lottery among eligible students; another prioritizes students with the greatest academic need; a third allocates them where expected learning gains are greatest. A lottery provides an equal procedural chance but may neglect differences in need. Prioritizing need may help disadvantaged students but requires trustworthy criteria. Maximizing expected gains may increase aggregate learning yet leave some students underserved. A defensible decision states its goal, checks practical consequences, considers safeguards and explains how it handles competing values.

## Further reading

Harvard University: Justice. Original Open Lantern chapter; course link is for supplementary study and topic alignment, not a claim that its text has been adapted or that Harvard reviewed this material.','["Compare three approaches to fairness and explain an ethical disagreement without misrepresenting either side."]'::jsonb) on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-20-66da12eb-q1','college-course-20-66da12eb','Is treating everyone identically always the same as providing equal opportunity?','No. Different circumstances can affect people''s ability to use identical resources.','No. Different circumstances can affect people''s ability to use identical resources.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-20-66da12eb-q2','college-course-20-66da12eb','Identify an empirical premise in the tutoring example.','For example, one group is predicted to gain more from tutoring; that prediction requires evidence.','For example, one group is predicted to gain more from tutoring; that prediction requires evidence.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-20-66da12eb-q3','college-course-20-66da12eb','Give a possible reason to favor a lottery and a reason to reject it.','It offers equal chances and transparent selection, but may not prioritize urgent need.','It offers equal chances and transparent selection, but may not prioritize urgent need.') on conflict(id) do nothing;
insert into public.chapter_sources(chapter_id,source_id) values ('college-course-20-66da12eb','import-source-2-66da12eb') on conflict do nothing;
insert into public.books(id,department_id,title,author_credit) values ('college-accounting','accounting','College Foundations: Accounting','Round Table Press / Open Lantern — AI-assisted original draft') on conflict(id) do nothing;
insert into public.editions(id,book_id,version,review_status,is_public,license_note) values ('college-accounting-0.1-66da12eb','college-accounting','0.1-66da12eb','ai-assisted-draft',false,'Original draft; independent educational review and publication license confirmation pending. Third-party references linked only.') on conflict(id) do nothing;
insert into public.chapters(id,edition_id,position,title,body,learning_objectives) values ('college-course-14-66da12eb','college-accounting-0.1-66da12eb',1,'Financial statements and double-entry bookkeeping','Learning objective: Apply the accounting equation and trace basic business transactions.

## The accounting equation

Financial accounting records and reports economic events. The basic equation is Assets = Liabilities + Equity. Assets are resources controlled by a business with economic benefit; liabilities are obligations; equity is the residual interest after liabilities. A balance sheet reports financial position at a point in time. An income statement reports revenues and expenses over a period. A cash flow statement explains cash movements from operating, investing and financing activities. These statements answer different questions.

## Debits and credits

Double-entry bookkeeping records each transaction with equal total debits and credits. Debit means left side and credit means right side, not automatically good or bad. Asset and expense accounts normally increase with debits. Liability, equity and revenue accounts normally increase with credits. When a business borrows cash, debit cash and credit a loan liability. When it earns cash revenue, debit cash and credit revenue. A balanced trial balance can help identify certain errors, but it cannot catch every incorrect or omitted transaction.

## Accrual and cash

Accrual accounting recognizes revenue when earned under applicable recognition rules and expenses when incurred or otherwise recognized under applicable accounting standards, rather than simply when cash moves. Cash accounting focuses on receipts and payments. A company that performs a service on credit may record revenue and an account receivable before collecting payment. When payment arrives, cash increases and receivables decrease; the revenue is not recorded a second time.

## Worked example

An owner contributes $1,000 cash. The business purchases $300 of equipment for cash, performs services for $500 cash and pays $120 in operating expenses. Assuming the equipment remains an asset and ignoring depreciation and taxes for this exercise, ending cash is $1,080 and equipment is $300. Assets total $1,380, liabilities are zero, and equity equals the $1,000 contribution plus $380 net income. The accounting equation balances.','["Apply the accounting equation and trace basic business transactions."]'::jsonb) on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-14-66da12eb-q1','college-course-14-66da12eb','A business buys $200 of supplies on credit. Which accounts increase?','Supplies (asset, debit) and accounts payable (liability, credit).','Supplies (asset, debit) and accounts payable (liability, credit).') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-14-66da12eb-q2','college-course-14-66da12eb','Is borrowing $1,000 from a bank revenue?','No. Cash and a liability increase.','No. Cash and a liability increase.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-14-66da12eb-q3','college-course-14-66da12eb','A company has assets of $9,000 and liabilities of $4,000. Find equity.','$5,000.','$5,000.') on conflict(id) do nothing;
insert into public.books(id,department_id,title,author_credit) values ('college-computer-science','computer-science','College Foundations: Computer Science','Round Table Press / Open Lantern — AI-assisted original draft') on conflict(id) do nothing;
insert into public.editions(id,book_id,version,review_status,is_public,license_note) values ('college-computer-science-0.1-66da12eb','college-computer-science','0.1-66da12eb','ai-assisted-draft',false,'Original draft; independent educational review and publication license confirmation pending. Third-party references linked only.') on conflict(id) do nothing;
insert into public.chapters(id,edition_id,position,title,body,learning_objectives) values ('college-course-15-66da12eb','college-computer-science-0.1-66da12eb',1,'Algorithms, data and computational problem solving','Learning objective: Describe algorithm correctness, basic data structures and growth in computational work.

## Algorithms and abstraction

An algorithm is a well-defined procedure for solving a class of problems. A program is an implementation of such procedures in a computing environment. Abstraction hides details that are not needed at a particular level. For example, a function that returns the largest number in a list can be used without knowing how it compares every element. Before writing code, define acceptable inputs, expected outputs and edge cases.

## Data structures

A list represents an ordered collection. A stack supports last-in, first-out behavior, like a stack of plates. A queue supports first-in, first-out behavior, like customers waiting in a line. A map associates keys with values, such as student IDs with records. Choosing a structure depends on operations required: searching, adding, removing, ordering or looking up values. The best choice depends on the implementation and constraints, not just the structure''s name.

## Correctness and efficiency

Linear search checks elements one at a time until a target is found or the list ends. Binary search can repeatedly halve the remaining search interval when the data are sorted and efficient indexed access is available. Big-O notation expresses an asymptotic upper bound on growth, abstracting away constant factors. In a conventional array implementation, worst-case linear search is O(n) and binary search is O(log n). Binary search is not automatically better if sorting or maintaining order is expensive.

## Worked example

To find the largest item in a nonempty list, set best to the first element, then inspect each remaining element and replace best if a larger element appears. After each step, best is the largest among the items examined so far. At the end it is the largest in the entire list. A list of only negative numbers still works; starting best at zero would produce an incorrect result for that case. An empty list requires a defined error or other documented behavior.','["Describe algorithm correctness, basic data structures and growth in computational work."]'::jsonb) on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-15-66da12eb-q1','college-course-15-66da12eb','What is the usual worst-case search complexity of scanning an unsorted array?','O(n).','O(n).') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-15-66da12eb-q2','college-course-15-66da12eb','Why must standard binary search operate on sorted data?','The ordering lets a comparison eliminate half of the remaining candidate interval.','The ordering lets a comparison eliminate half of the remaining candidate interval.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-15-66da12eb-q3','college-course-15-66da12eb','Which structure naturally models people waiting in arrival order?','A queue.','A queue.') on conflict(id) do nothing;
insert into public.chapters(id,edition_id,position,title,body,learning_objectives) values ('college-course-19-66da12eb','college-computer-science-0.1-66da12eb',2,'Functions, decomposition and testing','Learning objective: Design a small function, state its input and output contract, and test ordinary and boundary cases.

## From a large problem to small ones

A useful program rarely begins as one enormous sequence of instructions. Decomposition divides a problem into parts that can be understood and tested separately. A school library application might need to record a borrower, check whether a book is available, record the loan, and calculate a due date. Each responsibility can be expressed through a function with a clear purpose. Separating the calculation from the user interface makes it possible to test the calculation without asking a person to enter data every time.

## Function contracts

A contract describes what callers may provide and what the function promises to return or do. A precondition is a requirement before the function runs; a postcondition describes the result if those requirements are met. A function that computes an average might require a nonempty sequence of numbers. What should happen for an empty sequence? Decide explicitly rather than allowing accidental division by zero. A pure function returns a result determined by its arguments without modifying outside state. Not every useful function is pure; reading a file and displaying a message are legitimate side effects. Separating them from the calculation can simplify reasoning.

## Testing and debugging

Testing compares an observed result with an expected result. Start with simple examples whose answers you can compute by hand. Boundary tests target values near a change of behavior: zero items, one item, the maximum supported amount, or an exact threshold. Tests do not prove that a program has no bugs, but they can provide evidence about its behavior. When a test fails, reproduce it, inspect intermediate values, formulate a hypothesis, change one thing, and run the test again. Keep regression tests for previously discovered defects.

## Worked example

A library charges an illustrative late fee of 25 cents per overdue day, with a cap of 500 cents. Define the input as a nonnegative integer number of overdue days and the output as integer cents. The minimum of 25 times the days and 500 produces the result. Storing money in cents avoids floating-point rounding issues for this simple policy. Test 0, 1, 19, 20 and 21 days: the expected results are 0, 25, 475, 500 and 500. Negative input is invalid and should be rejected. The code below is original and is not a CS50 assignment solution.

```
def late_fee(days):
    if type(days) is not int or days < 0:
        raise ValueError("days must be a nonnegative integer")
    return min(25 * days, 500)

assert [late_fee(d) for d in [0, 1, 19, 20, 21]] == [0, 25, 475, 500, 500]
```

## Further reading

Harvard University: CS50x: Introduction to Computer Science. Original Open Lantern chapter; course link is for supplementary study and topic alignment, not a claim that its text has been adapted or that Harvard reviewed this material.','["Design a small function, state its input and output contract, and test ordinary and boundary cases."]'::jsonb) on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-19-66da12eb-q1','college-course-19-66da12eb','Why is a function contract useful?','It makes valid inputs, outputs and expected behavior explicit.','It makes valid inputs, outputs and expected behavior explicit.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-19-66da12eb-q2','college-course-19-66da12eb','What should a boundary test near the cap check?','At 19, 20 and 21 days, expect 475, 500 and 500 cents.','At 19, 20 and 21 days, expect 475, 500 and 500 cents.') on conflict(id) do nothing;
insert into public.assessments(id,chapter_id,prompt,answer,explanation) values ('college-course-19-66da12eb-q3','college-course-19-66da12eb','Does passing all five tests prove the function is correct for all inputs?','No; the tests support confidence for those cases, not a proof for every input.','No; the tests support confidence for those cases, not a proof for every input.') on conflict(id) do nothing;
insert into public.chapter_sources(chapter_id,source_id) values ('college-course-19-66da12eb','import-source-1-66da12eb') on conflict do nothing;
insert into public.books(id,department_id,title,author_credit) values ('principles-of-economics','economics','Principles of Economics: From Foundations to Global Markets','Round Table Press / Open Lantern — AI-assisted original draft') on conflict(id) do nothing;
insert into public.editions(id,book_id,version,review_status,is_public,license_note) values ('principles-of-economics-0.1-66da12eb','principles-of-economics','0.1-66da12eb','ai-assisted-draft',false,'Original draft; independent educational review and publication license confirmation pending. Third-party references linked only.') on conflict(id) do nothing;
insert into public.chapters(id,edition_id,position,title,body,learning_objectives) values ('principles-economics-1-66da12eb','principles-of-economics-0.1-66da12eb',1,'The economic way of thinking','## 1.1 — The economy begins with choices

Imagine that a small town has one public building available for renovation. Some residents want to convert it into a classroom where adults can earn job qualifications. Others want a clinic, a childcare center, or a shared workspace for small businesses. All four ideas might serve genuine needs. The building, however, cannot be fully dedicated to all four at once. The town also has a limited budget and only a certain number of people available to carry out the work. Before deciding what to build, the community must ask which uses are feasible, what each would accomplish, and what would be sacrificed by selecting one rather than another.

This situation illustrates a central feature of economic life: making choices when resources have competing uses. Economics is not confined to money, stock prices, or business. It examines how people and institutions organize the production, distribution, and use of resources. It asks why particular outcomes arise, who benefits from them, what alternatives are available, and how changes in rules or circumstances might affect those outcomes. The questions are relevant to a worker considering additional training, a farmer choosing crops, a hospital deciding how to schedule staff, and a government evaluating transportation projects.

An economy is the organized network of activities through which people produce, distribute, exchange and consume goods and services. A good is a tangible or sometimes digitally delivered product, such as a chair, a bag of rice, or an electronic book. A service is an activity that provides value, such as repairing a vehicle or teaching a class. Production often combines both: a restaurant purchases ingredients and equipment, then combines them with labor to provide prepared food and hospitality. Households, businesses, public agencies, nonprofit organizations and informal networks all participate in economic activity.

Throughout this book, we will distinguish the study of what happens from the question of what ought to happen. An economist can investigate whether a tuition subsidy increases enrollment without concluding that every subsidy is desirable. Deciding whether it is desirable requires additional consideration of costs, competing priorities, distributional effects and ethical commitments. Both questions matter. Confusing them makes it difficult to understand what evidence can establish and what remains a choice about values.

The opening example will recur throughout the chapter. It is fictional, so we can specify assumptions and do arithmetic without implying that the results describe an actual town. As you study, keep asking whether a calculation is describing a real observation, a hypothetical example, or a prediction from a model. These are distinct kinds of claims, even when they use the same numbers.

## 1.2 — Scarcity is not the same as poverty

Scarcity means that available resources cannot satisfy every competing use at the same time. It is not necessary for a resource to be physically rare. A town may have plentiful land but little land near existing infrastructure that is suitable for a particular project. A company may have enough computers but too few trained employees to operate them. A student may have free access to a thousand courses yet lack the hours needed to complete them all. The relevant limitation depends on the objective, the available technology, the institutional rules and the period under consideration.

Poverty is a different concept. It describes an inadequate level of resources or capabilities according to some specified threshold or standard. A wealthy household faces scarcity because time and resources have alternative uses, but it may not experience poverty. A low-income household may face much more severe constraints, including the inability to obtain adequate food, shelter or medical care. Recognizing that everyone faces tradeoffs should never obscure the unequal consequences of those tradeoffs. Choosing between two leisure activities is different from choosing between essential expenses.

Consider water. In a region with abundant clean water and effective delivery infrastructure, another small household use may be inexpensive. During a drought, or in a community with damaged pipes, the same quantity may be costly to deliver. Water may exist in a river but be unsuitable for drinking without treatment. Scarcity is therefore connected not merely to physical quantities but also to access, quality, location and the means of making a resource useful. Rules about ownership and allocation can determine who is able to obtain it.

Economics also distinguishes scarcity from a shortage. In later chapters, a shortage will have a specific market meaning: at a particular price, buyers seek a larger quantity than sellers offer. Such a shortage might be reduced by increased production, changes in price or alternative distribution arrangements. Scarcity remains even after a shortage is resolved, because the resources used to supply the product could have served another purpose. A store with shelves full of bread has not eliminated the alternative uses of the flour, ovens, electricity or labor.

Scarcity does not mean that societies cannot become more prosperous. New techniques can allow workers to produce more with the same inputs. Improved public health can make more productive activity possible. Better institutions can reduce waste and help people coordinate. These developments expand the set of feasible choices. They do not generally make every conceivable use simultaneously possible. Even an economy with advanced automation must decide where to locate facilities, how to allocate energy, what to repair and how to respond to uncertainty.

A practical habit is to identify the binding constraint in a decision. A classroom may have enough funding for books but no room for additional students. Buying more books will not necessarily increase enrollment if physical space is the immediate limit. Once more space becomes available, a shortage of instructors may become the next constraint. Economic reasoning requires attention to which resource is limiting an outcome at a particular point, rather than assuming that one input always explains the problem.

## 1.3 — Resources, production and institutions

A production process transforms inputs into outputs. Economists often distinguish labor, natural resources and produced capital. Labor includes human effort and skills used in productive activity. Natural resources include land, water, minerals and ecological processes. Physical capital consists of produced assets used to make other goods or services, such as machinery, buildings and tools. Human capital refers to productive knowledge, skills and health embodied in people. The term does not imply that people themselves are owned assets; it describes capabilities that can be developed and used.

Financial capital, such as funds obtained from investors or lenders, should be distinguished from physical capital. Money can help acquire a machine, but the machine itself contributes directly to a production process. If every business has more money while the available stock of machines and workers remains unchanged, there is no automatic increase in real productive capacity. Financial arrangements can make it easier to mobilize existing resources, direct them toward valuable activities and finance the creation of additional productive assets. The relationship between finance and real production will become important in macroeconomics.

Entrepreneurship involves identifying opportunities, organizing resources, experimenting with products or processes and bearing uncertainty. An entrepreneur may introduce a cheaper production technique or discover demand for a previously unavailable service. Productive organization also occurs in public agencies, cooperatives, charities and households. A school principal who improves classroom scheduling and a community organization that coordinates volunteers are solving resource allocation problems even if neither seeks private profit.

Institutions are the rules, practices and organizations that structure economic interaction. A contract specifies obligations. Property rights define claims to use or control resources. Courts, professional standards, community norms and administrative processes affect whether promises are credible and disputes can be resolved. Institutions can support cooperation, but they can also exclude participants or concentrate power. The economic consequences of a rule depend partly on how it is enforced and who has access to the rights or protections it offers.

For example, two people might be willing to exchange a used bicycle for a payment. They need some confidence that the bicycle belongs to the seller, that payment will be honored, and that important defects have not been concealed. A market with trusted payment mechanisms and clear ownership records can reduce the effort required to complete an exchange. If buyers cannot assess quality, transactions that would have benefited both parties may not occur. Later chapters will explore information problems and possible institutional responses.

Economic systems use multiple coordination mechanisms. Prices guide many transactions in market economies. Organizations also coordinate through internal plans, contracts and managerial decisions. Households may allocate chores through custom or negotiation without paying a price for every task. Governments use budgets, regulations and direct provision of services. Most real economies combine these mechanisms. A useful analysis asks which arrangement is operating in a specific setting, what information it uses, what incentives it creates and what difficulties it faces.

Return to the fictional town. An architect, building materials and a construction crew are productive inputs. The public building is an existing capital asset. A municipal budget gives the town financial means to purchase some inputs. Its procurement rules and decision-making procedures are institutions. Each is important, but none should be confused with the others. Adding dollars to the budget does not automatically produce trained workers if none are available locally, and acquiring workers does not establish that the community has legal authority to proceed with a project.

## 1.4 — Opportunity cost: identifying the best alternative

Whenever choosing one option prevents another, the decision involves an opportunity cost. Opportunity cost is the value of the best alternative that is forgone. The word best is essential: if you could spend an evening on one of four activities, the opportunity cost of your chosen activity is not the sum of the values of all three activities you did not select. Those alternatives were mutually exclusive in the first place. Your actual sacrifice is the most valuable alternative you could realistically have chosen instead.

To apply the idea, first define the decision. Then list the feasible alternatives, excluding options that are unavailable or inconsistent with the decision''s constraints. Finally, identify the alternative that offers the greatest value according to the relevant decision maker or evaluation criterion. The last step can be difficult because benefits are not always measured in dollars. An evening with a family member, an hour of sleep or the satisfaction of completing a difficult assignment may have substantial value even without a market price.

Suppose a student has three hours available on Saturday. They could work at a job paying $18 per hour, attend a free exam preparation session, or spend the time on a personal project. Assume working is the student''s next-best feasible alternative to attending the session. The wages forgone equal $54 before taxes. That is a monetary component of the opportunity cost. If the job also has transportation expenses, a proper comparison should use net rather than gross financial benefits. If the student cannot actually obtain a shift on Saturday, the $54 is not an available alternative and should not be counted as the forgone wage.

Attending the session may be worthwhile because of better understanding, higher expected grades, or reduced stress. An economic analysis does not instruct the student to select the activity with immediate cash income. It provides a way to account for what the student gives up. The rationality of a decision depends on the objectives, information and constraints, not solely on whether the decision increases a bank balance.

For a business, opportunity cost may be less visible than a bill. Imagine a photographer who owns a vacant studio and considers using it for a new service. If another business would rent the studio for $600 per month net of costs, using the room internally forgoes that rental income, assuming renting is the best alternative and is actually feasible. The photographer does not have to write a check for $600, but the foregone income matters in evaluating the new service. This distinction between explicit payments and implicit costs will later help explain the difference between accounting profit and economic profit.

Opportunity costs can also change over time. A student who initially has no job offer may later have a paid internship available. A community whose former school building has been vacant may receive an offer to lease it. These changes alter the available alternatives even if the preferred project remains identical. Good analysis uses the relevant information available at the decision point, rather than assuming that past opportunities are still available.

A frequent error is double counting. Suppose a person spends $40 on a course and forgoes an available shift worth $70 in net earnings. If those costs are independent, the total opportunity cost of attending can include the $40 cash outlay and the $70 forgone earnings, because both are resources surrendered relative to the alternative. But if the $70 has already been calculated as the overall difference between the options including the fee, adding the $40 again is incorrect. State precisely what each number measures and what comparison it represents.

## 1.5 — Constraints and the value of an extra unit

Many economic decisions are not all-or-nothing. A student may choose how many hours to study, a bakery may choose how many loaves to bake, and a city may choose how many bus trips to schedule. Marginal analysis examines the consequences of making a small change to an existing choice. In a discrete setting, marginal benefit is the additional benefit of one more unit, and marginal cost is the additional cost of that unit. When quantities are continuous, later courses express marginal relationships using derivatives.

Suppose a community tutoring center evaluates how many extra sessions to schedule each week. The estimated learning benefits, measured in a common illustrative value unit, are 120 for the first session, 95 for the second, 70 for the third, 45 for the fourth and 20 for the fifth. Suppose each session costs 60 units. The first three have marginal benefits greater than their costs. The fourth and fifth do not. If sessions must be added in sequence, effects are independent apart from the listed changes, and the center''s objective is to maximize net benefit, three sessions are the best choice among the quantities listed.

Total benefit at three sessions is 120 + 95 + 70 = 285. Total cost is 3 × 60 = 180. Net benefit is 105. At four sessions, total benefit becomes 330 and cost becomes 240, giving net benefit of 90. Adding a session can increase total benefit while reducing net benefit. This explains why doing more of something valuable is not automatically the best decision. The relevant question is what additional value the next unit produces relative to the additional resources it consumes.

Diminishing marginal benefit describes a situation in which additional units produce progressively smaller benefits, holding the relevant circumstances fixed. The first hour spent learning a difficult concept might clarify many misunderstandings, while the fifth hour spent on the same topic might offer less improvement. This is a possible pattern, not an immutable rule. A student might initially struggle until a breakthrough makes the next hour unusually productive. A business might need to reach a minimum scale before its output becomes valuable. When benefits are not declining smoothly, comparing only the immediate next step can miss a better overall plan.

Marginal analysis also helps distinguish fixed costs from variable costs. Imagine that a workshop rents a room for a day for $100 and pays $5 in materials for each participant. Once the room has been rented under a nonrefundable agreement, adding another participant may require only the materials cost, provided capacity has not been reached. Before renting the room, however, the decision to hold the workshop should account for the rent. A cost that is fixed with respect to participant numbers is not necessarily irrelevant to the earlier decision about whether to operate at all.

If an additional participant requires renting a second room, marginal cost rises at the capacity threshold. An analyst must specify the time horizon and the decision under consideration. A cost that cannot be changed this afternoon may be avoidable next month. A production facility''s short-run capacity may be fixed, while its long-run capacity can change through investment. This distinction will be central when the book develops business cost curves and market supply.

## 1.6 — Sunk costs and decisions about the future

A sunk cost is a cost already incurred that cannot be recovered through the alternatives now available. In making a forward-looking decision, a sunk cost that is identical across the feasible alternatives should not determine which alternative is chosen. What matters is the difference in future consequences. The definition depends on recoverability, not simply on whether money was spent in the past.

Suppose you purchase a nonrefundable ticket for $35 and later learn that attending the event will require a $20 taxi fare and several hours you would rather use to prepare for an important exam. The ticket price is lost whether you attend or not. The forward-looking comparison includes the enjoyment you expect from the event, the additional travel expense, and the value of your alternative use of time. Attending solely to avoid wasting the $35 does not restore the money. If the ticket could instead be sold for $25, the forgone resale value would be relevant to attending. The original purchase price is not the same as the current opportunity cost.

Businesses encounter the same problem. A firm may invest heavily in developing a product and then discover that expected sales are lower than anticipated. Continuing development might be justified if expected future benefits exceed future avoidable costs. It might be better to abandon the project if continuing consumes more resources than it is expected to create in value. The past spending may still matter for accounting reports, taxes, contractual commitments, or evaluating past management performance, but its irrecoverable portion should not by itself justify additional spending.

This does not mean that people should quit every difficult project. Consider a student who has completed two years of a degree. Their past tuition may be sunk, but their accumulated knowledge and completed credits can change future options. Finishing might now require only one additional year, and the qualification might have significant future benefits. The relevant reason to continue is not simply that two years have already been spent; it is that completing the remaining requirements offers benefits relative to the remaining costs and realistic alternatives.

Psychological pressures can make sunk costs especially difficult to ignore. People may feel committed to proving an earlier decision was correct or may fear explaining a change of plans. A useful procedure is to write down the options available from today forward, estimate their consequences, and ask whether the earlier spending can be recovered. It is also important to consider how today''s choice affects promises and relationships. Abandoning a project may create a future penalty or harm others who relied on the commitment. Those future consequences are not sunk costs.

In the town example, assume $8,000 was already spent on a feasibility study of a childcare center. If the study is nonrefundable and the findings show that the center would require much more money than initially expected, the town should evaluate the remaining costs and benefits of that option against the other feasible uses. It can still use the study''s information. Discarding an unattractive plan need not mean the study was worthless; information that prevents a larger mistake can be valuable.

## 1.7 — A budget constraint you can calculate

A budget constraint describes combinations of purchases that are affordable given available income and prices. For an illustrative student budget, let x be the number of weekly meals purchased at a campus cafe and y be the number of local bus rides purchased. Assume each meal costs $8, each ride costs $2, and the student has $40 available specifically for these purchases. The affordability condition is 8x + 2y ≤ 40, with both quantities nonnegative. If meals and rides are purchased only in whole units, feasible choices are the integer combinations satisfying the inequality.

When the entire budget is spent, the equation becomes 8x + 2y = 40. Rearranging yields y = 20 − 4x. A graph with meals on the horizontal axis and rides on the vertical axis has a horizontal intercept of five meals and a vertical intercept of twenty rides. The line has slope −4. That means one additional meal requires giving up four rides when the budget is fully committed and prices remain fixed. The slope measures a tradeoff in units of rides per meal; it is not a percentage.

The combinations (0,20), (1,16), (2,12), (3,8), (4,4) and (5,0) all spend exactly $40. The combination of two meals and six rides costs $28 and leaves $12 unspent, so it is affordable but does not exhaust the budget. Three meals and ten rides cost $44 and are unaffordable under the stated constraint. Whether the student prefers one feasible bundle to another depends on their needs and preferences. The budget equation alone cannot identify their preferred bundle.

Suppose the budget increases to $56 while prices remain constant. The intercepts rise to seven meals and twenty-eight rides, and the slope remains −4. The entire budget line shifts outward in parallel because purchasing power has increased without changing relative prices. If instead the meal price falls to $5 while the budget remains $40 and the bus fare remains $2, the horizontal intercept rises to eight meals, while the vertical intercept stays at twenty rides. The line becomes flatter, with slope −2.5. A meal now costs the equivalent of two and a half rides at the continuous tradeoff rate; whole-unit purchases may require an adjustment to the nearest feasible combination.

The simplified model assumes constant unit prices and ignores discounts, monthly bus passes, minimum purchases, and the possibility that the student can earn more income. In a real decision, those features could alter the feasible set. The purpose of this example is to learn how to translate an economic constraint into mathematics and interpret the meaning of a graph. A model is useful when its assumptions fit the question being asked, not because its diagram looks precise.

Notice that affordability and desirability are separate. A bundle on the budget line may be undesirable because it lacks something essential. A student who needs eight rides to reach campus cannot reasonably treat all bundles as equally useful. A household may choose to reserve some funds rather than spend everything. Later chapters will introduce formal models of consumer choice and explore their strengths and limitations. For now, the essential task is to calculate what can be purchased and identify what additional purchases would displace.

## 1.8 — Production possibilities and tradeoffs

A production possibilities frontier represents the maximum feasible combinations of outputs given a particular quantity of resources, available technology, and an assumed time period. Instead of describing a person''s spending options, it describes productive options. Consider a community workshop that can allocate a fixed set of workers and equipment between building desks and making bookshelves. Suppose the efficient daily combinations are zero desks and thirty shelves, two desks and twenty-seven shelves, four desks and twenty-two shelves, six desks and fifteen shelves, or eight desks and zero shelves.

Moving from zero to two desks sacrifices three shelves, so the average opportunity cost of each additional desk over that interval is 1.5 shelves. Moving from two to four desks sacrifices five shelves, or 2.5 shelves per desk. Moving from four to six sacrifices seven shelves, or 3.5 per desk. The final interval sacrifices fifteen shelves, or 7.5 per desk. In this example, the opportunity cost of additional desks increases as more resources are devoted to desks.

One reason for rising opportunity cost is that different inputs are suited to different tasks. A worker specializing in shelf assembly might contribute relatively little to desk construction compared with an experienced desk maker. Initially, the workshop can move workers who are relatively effective at desks. As the workshop expands desk production, it may need to move workers who are especially productive at shelves. More shelves are then sacrificed for each additional desk. This is one possible explanation of a bowed frontier, not a necessary feature of every production system.

A point inside the frontier can be feasible while producing less of at least one output than is possible without reducing the other, if the frontier and available resources are correctly specified. Equipment breakdowns, scheduling problems, unused capacity or coordination failures may contribute to such an outcome. An interior point can also reflect a deliberate decision to leave resources available for emergency needs, maintenance or rest that the model does not count as an output. Analysts should not automatically label workers or managers wasteful simply because a two-output model omits activities they value.

A point beyond the frontier is infeasible under the assumptions. To reach it, the workshop might need additional resources, better technology or organizational improvements. Technological progress need not expand productive capacity equally for all goods. A new automated shelf-cutting machine might increase the maximum number of shelves while doing little to increase desk output. The frontier could shift outward more strongly along one axis than the other. Changes in the resource stock and technique determine the shape of the new feasible set.

Productive efficiency differs from allocative efficiency. Productive efficiency concerns whether more of one output can be obtained without giving up another, given available resources and technology. Allocative efficiency concerns whether the mix of outputs matches the relevant social valuation of those outputs under a specified criterion. A workshop can be technically efficient while making a product that few people need. Determining the socially preferred combination also requires considering who receives the outputs, how benefits and costs are measured, and which interests count. This distinction prevents the diagram from settling a public decision by itself.

## 1.9 — Incentives, coordination and unintended consequences

An incentive is a feature of a situation that changes the relative attractiveness of an action. A wage can make working additional hours more attractive. A waiting list can discourage applications for a service. A requirement to document professional qualifications can encourage training while raising barriers for some people. Incentives need not be financial: reputation, convenience, social recognition, moral commitment and personal satisfaction can all affect decisions.

Economic predictions about incentives are usually conditional. If a grocery store raises the price of a product while competing prices, household income and preferences remain unchanged, some customers may switch to substitutes or purchase less. But if the price rise occurs during a holiday when demand is growing, observed sales might rise anyway. To isolate the effect of the price itself, we need to distinguish the incentive from other simultaneous changes. This is one reason that economic models state assumptions explicitly.

People can respond to a rule in ways that its designers did not anticipate. Suppose a college rewards instructors solely for the number of assignments graded per hour. Some instructors may find more efficient methods, a welcome improvement. Others may spend less time giving thoughtful feedback because careful evaluation lowers the measured performance rate. The reward targets a measurable indicator, not necessarily the underlying educational objective. A better assessment system would consider quality as well as speed and would examine whether the measurement creates incentives to neglect important tasks.

Coordination problems arise when the value of an action depends on what others do. A regional bus service may be more useful if its schedule connects with train departures. A school computer lab may be underused when students cannot obtain help during its opening hours. A merchant may hesitate to adopt a new payment system until enough customers use it, while customers hesitate until enough merchants accept it. In such situations, individually understandable choices can produce an outcome that few participants prefer collectively.

Economic institutions can help solve some coordination problems. Common standards allow devices to work together. Contracts clarify responsibilities. Public infrastructure can provide a shared platform for many businesses and households. Cooperatives can allow participants to organize jointly. These arrangements also have costs and can create new problems. A standard might become outdated, a contract might be difficult to enforce, and a public program might distribute benefits unevenly. Economic analysis compares feasible alternatives rather than an imperfect existing arrangement with an idealized replacement.

A useful framework for evaluating a policy is to describe its intended outcome, identify the mechanism by which it is expected to work, predict how affected people might respond, and then specify evidence that could reveal success or failure. In the tutoring example, the intended outcome may be greater learning rather than merely more sessions. If incentives encourage attendance without improving understanding, the program may achieve its administrative target without achieving its educational purpose. The distinction between measured output and ultimate objectives is essential for applied economics.

## 1.10 — Microeconomics, macroeconomics and levels of explanation

Microeconomics studies decisions and interactions among economic agents such as households, firms and workers, as well as the markets and institutions through which they interact. Typical questions concern why a company hires a certain number of workers, how consumers respond to prices, what determines the cost of producing a good, or how a market functions when only a few firms compete. Microeconomics also examines external effects, bargaining, public goods, uncertainty and many situations in which no conventional market price exists.

Macroeconomics studies economy-wide outcomes such as aggregate production, employment, inflation, growth, and the functioning of monetary and fiscal institutions. It asks why economic activity sometimes declines across many industries, why the general price level changes, how financial conditions influence spending, and what explains differences in long-run living standards. Macroeconomic questions involve the interactions of many decisions and cannot always be answered by simply applying a rule that makes sense for one household.

For instance, an individual household might increase its financial security by reducing discretionary purchases and saving more. If many households simultaneously cut spending during a period of weak demand and firms respond by reducing output and employment, total income may fall. Under certain assumptions, the economy-wide increase in realized saving may be smaller than households intended. This possibility is associated with the paradox of thrift. It does not mean saving is always bad. The effect depends on economic conditions, financial intermediation, investment responses and policy. It illustrates why a conclusion at one level of analysis may not transfer directly to another.

An individual firm''s price increase is not automatically inflation. Inflation describes an increase in the general price level over a specified period. A particular price can rise because demand for that product increases, because its inputs become expensive, or because its producer changes its strategy. Many individual prices and their weights must be considered to measure overall inflation. Similarly, a single business hiring employees does not by itself establish that national unemployment has fallen; other businesses may be reducing employment at the same time.

Microeconomic and macroeconomic explanations are connected. Household spending, business investment, labor contracts and financial transactions contribute to aggregate outcomes. Aggregate conditions, in turn, influence individual choices. Higher unemployment may make job searches more difficult; changes in interest rates may influence housing purchases and business investment. A full understanding of economic life requires moving between these levels while keeping track of how the relevant variables are defined.

The organization of this textbook reflects this relationship. We will first develop tools for understanding choices and markets, then examine institutions and public policy, and finally study economy-wide and international outcomes. The same ideas of incentives, tradeoffs, constraints and evidence will recur in different forms. Learning to recognize a familiar principle in a new setting is more important than memorizing a separate definition for every chapter.

## 1.11 — Models, assumptions and evidence

A model is a deliberately simplified representation of a situation. A map of a city does not show every tree or every room inside a building. It includes features useful for a particular purpose, such as streets for navigation or elevation for hiking. An economic model similarly selects variables and relationships relevant to a question. The budget equation earlier in this chapter included income and two prices but omitted weather, preferences and many other factors. That simplification made it possible to study affordability clearly.

The expression other things equal, often called ceteris paribus, indicates that a relationship is examined while specified other factors are held fixed. If the price of a bus ride rises while the student''s dedicated budget and meal price remain unchanged, the budget constraint changes in a predictable way. In actual life, the budget may increase or the student may find another transportation option at the same time. A conditional prediction is not the same as a prediction that every other factor will literally remain unchanged.

Models can be evaluated in several ways. Internal consistency asks whether the conclusions follow logically from the assumptions. Empirical adequacy asks whether predictions or relationships fit relevant observations. Usefulness asks whether the model helps answer the question at hand. A mathematically correct model may be poorly suited to a particular institution. A realistic-sounding narrative may be internally inconsistent or impossible to test. Strong economic reasoning combines clarity about assumptions with willingness to examine evidence and revise conclusions.

Suppose a college notices that students who use its tutoring center have higher examination scores. This observation is an association. Perhaps tutoring improves scores. Perhaps students who already have more time or motivation are more likely to attend. Perhaps instructors recommend tutoring to students who are struggling, which could bias the association in the opposite direction. The raw difference alone does not isolate the causal effect. A comparison of students who differ only in whether they receive tutoring would be more informative, but creating such a comparison is challenging.

A well-designed randomized experiment can help because assigning participants randomly to different conditions tends to balance preexisting characteristics across groups. Researchers must still address issues such as participants who do not attend assigned sessions, missing outcome data, spillovers between students and ethical obligations. Many economic questions cannot be studied through random assignment, so researchers use other research designs and explicit assumptions to estimate causal relationships. No method should be treated as infallible.

We can also distinguish descriptive evidence from forecasts. A chart of past monthly sales describes recorded outcomes. A forecast of next month''s sales uses a model, assumptions or judgment to predict an uncertain future. Historical regularities may break down when institutions, technology or behavior change. Good forecasts communicate uncertainty rather than presenting a single number as guaranteed. Later chapters will use official economic data and show how to assess units, definitions, revisions and the limitations of causal claims.

## 1.12 — Efficiency, equity and policy evaluation

Efficiency is concerned with how resources are used relative to some objective or feasible alternatives. Equity concerns fairness in the distribution of opportunities, benefits and burdens. These concepts should not be treated as opposites in every case. Improving access to a useful service may reduce barriers and expand productive capacity at the same time. In other cases, a policy may generate tensions between aggregate benefits and how those benefits are distributed. A careful analyst explains the particular tradeoff rather than assuming that efficiency and equity always move in opposite directions.

One formal concept is Pareto efficiency. An allocation is Pareto efficient if there is no feasible change that makes at least one person better off without making anyone worse off, given the specified preferences and constraints. This definition does not tell us whether the allocation is fair. An extremely unequal distribution of resources may be Pareto efficient if redistributing any resources would make the current holder worse off. Nor does the concept imply that governments should never make changes that impose costs on some people. It is a particular criterion, useful for identifying certain opportunities for mutual improvement, not a complete moral theory.

Consider the town''s renovated building. A clinic may benefit residents who lack transportation to existing healthcare services. A training center may improve access to employment opportunities. A childcare center may help parents work or study. Each project could create benefits that are not fully reflected in direct fees collected. Evaluating them requires estimating resource costs, likely usage, implementation risks, distribution of benefits, and feasible alternatives. Some effects can be measured in dollars; others require additional indicators or explicit judgments.

Suppose the town estimates a training center would generate $160,000 in annual social benefits and cost $110,000 annually, whereas a childcare center would generate $180,000 and cost $140,000. Under these illustrative assumptions, the estimated annual net benefits are $50,000 and $40,000 respectively. This comparison is not a complete investment appraisal. Construction costs, timing, uncertainty, distributional impacts and assumptions about the monetary valuation of benefits are omitted. The result is conditional on the specified figures and should not be reported as a real-world finding.

A positive economic statement is one that concerns what is, was, or would be under stated conditions, and is in principle subject to empirical evaluation. A normative statement expresses a judgment about what ought to be. ''The proposed center is estimated to serve 120 residents per month'' is a positive claim, even if the estimate turns out to be wrong. ''The town ought to prioritize residents with the fewest alternatives'' is a normative claim. Many recommendations contain both types of statement. The quality of a recommendation depends on the credibility of its factual premises and the defensibility of its values.

An economic evaluation should make both visible. Instead of saying that a project is obviously best, state the objective, the available evidence, the uncertainty, the assumptions and the competing priorities. It is possible for reasonable people to disagree even after accepting the same factual findings. When disagreement concerns facts, additional evidence may help. When it concerns moral priorities, transparent reasoning and public deliberation are necessary. Economics provides powerful tools for those discussions without eliminating the need for judgment.

## 1.13 — Applied case study: the Lantern Community Learning Center

Assume a nonprofit has $12,000 available for an initial one-year pilot. It can organize tutoring workshops, purchase computer equipment, or provide transportation assistance. It has already received a donated room. Its director proposes twenty workshops at $300 each, four laptops at $900 each, and $2,400 in transportation support. The costs are $6,000, $3,600 and $2,400 respectively, exactly exhausting the budget. The proposal is financially feasible under the assumption that all other costs are already covered or genuinely unnecessary. The analyst should verify that assumption before treating the proposal as realistic.

The director learns that the room needs $1,200 in additional accessibility improvements before the program can operate. The original package is no longer feasible. One option is to reduce the number of workshops from twenty to sixteen, saving $1,200. Another is to retain the workshops, reduce the laptop purchase from four to three, and reduce transportation support by $300. A third is to seek more funding. If the required improvements cannot be postponed, each feasible plan must include them. The choice is not merely about saving the largest number of dollars; it is about which combination of reductions has the smallest loss of value relative to realistic alternatives.

Suppose each workshop can serve up to twelve students and the center expects an average of eight participants. Sixteen workshops would therefore provide an expected 128 attendances, compared with 160 at twenty workshops, a difference of 32 attendances. These are not necessarily unique students because a person may attend multiple workshops. If an evaluation reports 160 students served on the basis of attendance records alone, it could exaggerate the program''s reach. A measurement definition can change how a result is interpreted.

Computer access and transportation might complement workshops. A learner without a laptop may struggle to practice between sessions. A learner without transportation may be unable to attend in the first place. If eliminating a laptop or reducing transit support makes workshops inaccessible to certain learners, comparing independent benefit estimates may understate the effect. An analyst should investigate whether one resource''s productivity depends on the availability of another. The best allocation might change once those relationships are included.

The director could begin with a smaller pilot and collect evidence before expanding. Useful measures include the number of distinct learners enrolled, attendance by session, completion of practice exercises, pre- and post-assessment scores, costs per participant, accessibility complaints and the experiences of people unable to attend. A rise in scores after a workshop would be encouraging but would not by itself establish a causal effect, since students could have improved through independent study. The evaluation design should reflect the resources available and the risks of drawing incorrect conclusions.

Finally, the nonprofit must consider its objectives. If it aims to maximize the total number of attendances, it may choose a different allocation than if it aims to reach learners who face the greatest barriers. If it aims to establish a sustainable long-term program, it may reserve some funds for equipment maintenance instead of maximizing first-year activity. The economic framework does not select the objective for the organization. It helps the organization understand the consequences of its choices, identify assumptions that need testing and communicate the reasons behind its final decision.

This case combines nearly every concept in the chapter. Scarcity appears in the fixed budget and limited equipment. Opportunity cost appears in the reduction of workshops or laptops. Marginal analysis helps assess the value of one more session. Institutions matter through the nonprofit''s rules, accessibility obligations and funding arrangements. Measurement matters because attendances and unique learners are different outcomes. Equity matters because some learners face greater barriers. The aim of an introductory course is to learn how these ideas work together, not merely to memorize their definitions separately.

## Chapter assessment

### 1. Scarcity and shortage

A school has enough desks for current classes but cannot simultaneously use one classroom for a mathematics lesson and a music lesson. Is this scarcity, a shortage in the specific market sense, or both? Explain.

**Answer:** It is scarcity of usable classroom time. The facts do not establish a market shortage because no price or relationship between quantities demanded and supplied at that price is specified.

### 2. Opportunity cost

You have one evening available. The feasible options are tutoring for $60 net, completing an application you value at $85, and attending a free concert you value at $45. If you complete the application, what is the opportunity cost under the stated valuations?

**Answer:** $60, the value of the best alternative, assuming all valuations are comparable and no other costs apply.

### 3. Sunk cost

You spent $150 on a nonrefundable training course. A new opportunity requires the same remaining time and gives you $240 of net future benefit, compared with $100 of future benefit from completing the course. What should a forward-looking comparison conclude under these assumptions?

**Answer:** The new opportunity offers $140 more future net benefit. The nonrecoverable $150 is common to both choices and does not reverse that comparison.

### 4. Budget line

A household has $90 for two goods. A costs $15 per unit and B costs $5. Write the budget equation when all funds are spent, find both intercepts, and calculate the opportunity cost of one unit of A in units of B.

**Answer:** 15A + 5B = 90. Intercepts: A = 6 and B = 18. B = 18 − 3A, so one more A displaces three B.

### 5. Feasibility

Using the previous household budget, is a bundle of four A and seven B affordable? Find the largest whole number of B that can be bought with four A.

**Answer:** Four A and seven B cost 60 + 35 = $95, which is infeasible. Four A leave $30, enough for six B.

### 6. Marginal benefit

A service has marginal benefits of 100, 75, 55, 30 and 10 for successive units, with constant marginal cost 50. Find the quantity maximizing net benefit under the sequential model, and calculate net benefit.

**Answer:** Three units. Total benefit is 230, total cost is 150 and net benefit is 80. The fourth unit costs more than its additional benefit.

### 7. Production frontier

A producer moves from 2 desks and 27 shelves to 4 desks and 22 shelves. Calculate the opportunity cost per additional desk. Repeat for a move from 6 desks and 15 shelves to 8 desks and no shelves.

**Answer:** The first interval costs 5/2 = 2.5 shelves per desk. The second costs 15/2 = 7.5 shelves per desk.

### 8. Productive versus allocative efficiency

A factory produces the maximum possible amount of a product that very few customers want. Can it be productively efficient yet not allocatively efficient?

**Answer:** Yes. Technical efficiency does not establish whether the output mix serves valued uses.

### 9. Levels of analysis

A restaurant raises the price of soup 10%. Does this alone establish that national inflation is 10%?

**Answer:** No. Inflation concerns the general price level, measured across a broad collection of goods and services.

### 10. Causal inference

Participants in an optional computer training program earn more than nonparticipants a year later. Give two reasons why the difference alone may not identify the effect of the program.

**Answer:** Participants may have more prior experience or more time available to seek jobs, among other possible differences. A credible causal design needs to address competing explanations.

### 11. Positive versus normative

Classify the following: ''The transit program is predicted to increase attendance by 8%'' and ''The college should prioritize students who cannot afford transportation.''

**Answer:** The first is a positive, testable prediction. The second expresses a normative priority.

### 12. Institutional tradeoffs

A workshop introduces a reward based exclusively on the number of products completed each hour. Identify one intended effect and one possible unintended effect, then suggest an evaluation measure.

**Answer:** The intended effect is higher throughput. A possible unintended effect is reduced product quality. Evaluate defect rates and customer satisfaction alongside units completed.

### 13. Community case

The nonprofit must save $1,200 after adding an accessibility expense. If workshops cost $300 and laptops cost $900, compare reducing four workshops with reducing one laptop and one workshop. What information is missing before choosing?

**Answer:** Both options save $1,200. We need the marginal benefits of the workshops and laptop, how they interact, who loses access, and whether other alternatives are available.

### 14. Policy comparison

Project A has estimated annual benefits of $90,000 and costs of $60,000. Project B has benefits of $130,000 and costs of $105,000. Calculate annual net benefits. Why is this not necessarily enough for a final choice?

**Answer:** A: $30,000. B: $25,000. Initial investment, duration, uncertainty, distribution, omitted benefits and values can change the evaluation.

### 15. Open-ended application

Select a real decision from school, work or household life. Specify the objective, resources, feasible alternatives, best forgone alternative, important uncertainties and an observable outcome that would help evaluate the choice.

**Answer:** Answers vary. A strong response identifies feasible alternatives, avoids counting sunk costs as future sacrifices, distinguishes facts from assumptions, and specifies a measurable outcome.

### 16. Challenge: changes in constraints

For the student meal-and-ride example, calculate the new budget line if income falls to $32 and the meal price also falls to $4, with rides still $2. Compare it with the original line.

**Answer:** 4x + 2y = 32, or y = 16 − 2x. The ride intercept falls from 20 to 16; the meal intercept rises from 5 to 8. Some bundles become feasible and others no longer are, so neither entire feasible set contains the other.

## Glossary

- **Scarcity:** A situation in which resources have competing uses that cannot all be satisfied simultaneously.
- **Opportunity cost:** The value of the best feasible alternative forgone by a choice.
- **Marginal benefit:** The additional benefit of an incremental change.
- **Marginal cost:** The additional cost of an incremental change.
- **Sunk cost:** An incurred cost that cannot be recovered.
- **Budget constraint:** A representation of affordable combinations given prices and available funds.
- **Production possibilities frontier:** The boundary of maximum feasible output combinations under specified resources and technology.
- **Productive efficiency:** Producing without a feasible increase in one output that leaves other outputs unchanged or higher.
- **Allocative efficiency:** An output allocation consistent with a specified valuation of alternative uses and associated costs.
- **Institution:** A rule, practice or organization structuring economic interaction.
- **Incentive:** A feature of a decision environment that changes the relative attractiveness of an action.
- **Physical capital:** Produced assets used as inputs to production.
- **Human capital:** Productive knowledge, skills and capabilities embodied in people.
- **Microeconomics:** The study of economic agents and their interactions.
- **Macroeconomics:** The study of economy-wide economic outcomes and relationships.
- **Positive statement:** A descriptive or predictive claim subject in principle to empirical evaluation.
- **Normative statement:** A claim involving a judgment about what ought to be.
- **Causal effect:** A change in an outcome attributable to a specified intervention or cause.
- **Pareto efficiency:** A condition in which no feasible change makes someone better off without making someone else worse off.

## References and further study

- [OpenStax, Principles of Economics 3e, Preface](https://openstax.org/books/principles-economics-3e/pages/preface)
- [OpenStax, Principles of Economics 3e, Chapter 1 overview](https://openstax.org/books/principles-economics-3e/pages/1-key-concepts-and-summary)
- [OpenStax, Principles of Economics 3e, Chapter 2 overview](https://openstax.org/books/principles-economics-3e/pages/2-key-concepts-and-summary)
- [CORE Econ, The Economy 2.0, Microeconomics](https://books.core-econ.org/the-economy/microeconomics/index.html)
- [CORE Econ, teaching guide for microeconomics](https://www.core-econ.org/te2-0-micro-guide/)

Exposition word count (whitespace method): 6827; exercises, solutions and glossary: 1155. Hypothetical examples. Independent manuscript; not academically reviewed.','[]'::jsonb) on conflict(id) do nothing;
insert into public.chapter_sources(chapter_id,source_id) values ('principles-economics-1-66da12eb','import-source-6-66da12eb') on conflict do nothing;
insert into public.chapter_sources(chapter_id,source_id) values ('principles-economics-1-66da12eb','import-source-7-66da12eb') on conflict do nothing;
insert into public.chapter_sources(chapter_id,source_id) values ('principles-economics-1-66da12eb','import-source-8-66da12eb') on conflict do nothing;
insert into public.chapter_sources(chapter_id,source_id) values ('principles-economics-1-66da12eb','import-source-9-66da12eb') on conflict do nothing;
insert into public.chapter_sources(chapter_id,source_id) values ('principles-economics-1-66da12eb','import-source-10-66da12eb') on conflict do nothing;
insert into public.chapters(id,edition_id,position,title,body,learning_objectives) values ('principles-economics-2-66da12eb','principles-of-economics-0.1-66da12eb',2,'Budget Constraints and Production Possibilities','Draft; instructor review pending. All numerical examples are illustrative.

## 2.1 — The geometry of feasible choices

A household considering how to allocate its weekly spending and a workshop deciding what to produce face different problems, but both can be described by sets of feasible choices. Chapter 1 introduced two examples of these sets. In this chapter we develop the mathematical tools needed to interpret their boundaries, compare alternative constraints and recognize when their assumptions fail. The purpose is not to memorize a particular diagram. It is to learn how to translate a practical limitation into a representation that can support decisions.

A feasible set contains every combination satisfying the conditions specified in a model. Those conditions may include money, time, physical capacity, eligibility, legal requirements or technical limitations. If a student needs to attend a required laboratory session, a schedule that overlaps with the laboratory may be infeasible even if the student has enough total hours for all proposed activities. Feasibility therefore depends on the arrangement of resources as well as their quantity.

A boundary separates feasible from infeasible combinations in the dimensions being considered. A budget line often describes bundles that spend exactly the available budget. A production frontier describes maximum feasible combinations of outputs. Neither boundary describes the decision maker''s preferences. The distinction matters because an option can be feasible without being desirable, and an option can be desirable without being feasible. Economic models of choice usually require both information about feasible alternatives and some criterion for ranking them.

Begin with a simple case and identify what changes when an assumption is relaxed. Suppose goods can be divided continuously, all prices are fixed, income is known, and the consumer can buy either good in any quantity they can afford. Those assumptions create a straight-line budget boundary. If goods must be bought in whole units, only certain points are available. If prices depend on quantities purchased, the boundary may bend or contain discontinuities. If income is uncertain, the consumer may have to choose plans before knowing which budget will ultimately apply. The familiar straight line is useful precisely because its simplicity provides a baseline against which more complicated problems can be understood.

## 2.2 — Deriving the two-good budget line

Let x represent the number of units of one good and y represent the number of units of another. Let pₓ and pᵧ denote their positive prices per unit, and let M denote the money available for these purchases. The budget set is the set of nonnegative combinations satisfying pₓx + pᵧy ≤ M. The boundary for full expenditure is pₓx + pᵧy = M. Solving this equation for y gives y = M/pᵧ − (pₓ/pᵧ)x. This equation has the familiar form of a straight line, with a vertical intercept of M/pᵧ and a slope of −pₓ/pᵧ.

Suppose a student has $72 available for printing and campus meals. A meal costs $9 and a bundle of printing credits costs $3. Let x count meals and y count printing bundles. The constraint is 9x + 3y ≤ 72. On the boundary, y = 24 − 3x. If the student purchases no meals, the maximum number of printing bundles is 24. If no printing bundles are purchased, eight meals are affordable. The slope of −3 means that one additional meal on the fully spent budget requires giving up three printing bundles. It does not mean the student likes meals three times as much as printing or that all students would make that trade.

A bundle with four meals and eight printing bundles costs 4 × 9 + 8 × 3 = $60, leaving $12. It lies inside the feasible set. A bundle with five meals and nine printing bundles costs $72 and lies on the boundary. A bundle with six meals and seven printing bundles costs $75 and is outside the feasible set. Each classification follows from the inequality rather than from estimating the appearance of a graph. If the graph is drawn accurately, the plotted points should agree with the arithmetic.

The ratio of prices is a relative price. The price of one meal in terms of printing bundles is three bundles per meal. The price of one printing bundle in terms of meals is one-third of a meal per bundle. These are reciprocals, not the same number. A common error is to reverse the horizontal and vertical units while interpreting a slope. When y is on the vertical axis, the magnitude of the slope tells us how much y must be surrendered for an additional unit of x along the boundary. Always write down the units alongside the calculation.

The budget line can describe purchases that are not physically divisible. It is still a useful visual guide, but the feasible choices are integer points. If meal prices change to $10 while printing bundles still cost $3, the continuous horizontal intercept becomes 7.2 meals. The largest feasible whole number of meals is seven, with $2 remaining if no printing bundles are bought. The distinction between a continuous model and a discrete purchase decision is important whenever rounding changes the actual options.

## 2.3 — Income changes, price changes and purchasing power

When M changes and both prices remain fixed, the slope of the budget line does not change. Its intercepts are proportional to income. In the student example, increasing the budget from $72 to $90 changes the intercepts from eight meals and twenty-four printing bundles to ten meals and thirty printing bundles. The original feasible set is contained in the new one: every old combination can still be purchased. The student is not required to spend the additional money, so the expanded set creates opportunities without forcing an unwanted purchase.

When the price of one good changes and the other price and income remain fixed, only one intercept changes. Suppose the meal price falls from $9 to $6. The horizontal intercept increases from eight meals to twelve meals, and the printing intercept remains twenty-four bundles. The new line is y = 24 − 2x, which is flatter. A meal now displaces two rather than three printing bundles. The consumer has gained purchasing power for bundles containing meals, and the relative price has changed. These two consequences will be distinguished more formally in the chapter on consumer choice.

A proportional change in both prices and income leaves the budget set unchanged. If every price and the budget double, the new constraint is 2pₓx + 2pᵧy ≤ 2M. Dividing by two returns the original constraint. The units of money changed in the numerical description, but the real purchasing opportunities did not. If all prices double and income does not, both intercepts are halved while their ratio stays unchanged. These examples illustrate why nominal figures should not be interpreted without attention to prices.

Changes need not make the whole feasible set larger or smaller. Suppose the student''s budget falls to $60 while meals become cheaper at $5 and printing bundles remain $3. The new meal intercept is twelve, higher than before, while the printing intercept is twenty, lower than before. The old boundary and new boundary cross. The old line is y = 24 − 3x; the new one is y = 20 − (5/3)x. Equating gives 4 = (4/3)x, so x = 3 and y = 15. Bundles that emphasize meals can become more affordable while bundles emphasizing printing become less affordable. It would be misleading to describe the change as an unambiguous gain or loss for every consumer without information about their preferred purchases.

A budget line shows what can be purchased under stated prices. It does not show how consumption actually changes. Even when a good becomes cheaper, a person might not buy more if their circumstances or priorities also change. A demand relationship is a different object, describing quantities chosen at different prices under specified conditions. The next chapters will develop the distinction between a movement in constraints and a behavioral response.

## 2.4 — Multiple constraints, necessities and time

Not every purchase bundle that fits a money budget is available in practice. Assume a commuter has $72 for meals and printing, but must obtain at least six printing bundles to complete course assignments. Add the constraint y ≥ 6. The old horizontal intercept at eight meals and zero printing is no longer available. With six printing bundles costing $18, at most six $9 meals can be purchased. The feasible set is the intersection of the original budget set with the minimum requirement. In this example, the two constraints can be satisfied simultaneously. If required printing costs more than $72, no bundle satisfies both requirements.

Minimum requirements can matter especially for people with limited resources. If essential expenses absorb most of a household''s income, the funds remaining for discretionary choices may be small. An income increase may expand possibilities less dramatically than expected if essential prices also rise. A household''s response to a budget change therefore depends not only on the total amount of money but on what commitments it must meet and what substitutes are accessible.

Consider a different student with 18 hours per week available for paid work and independent study, after all other obligations are accounted for. Let w be work hours and s be study hours. The time constraint is w + s ≤ 18. Assume the student earns $15 net per work hour and needs at least $120 from the job each week. This adds the constraint 15w ≥ 120, or w ≥ 8. At most ten study hours remain if the student works the minimum eight hours. If an upcoming exam requires twelve hours of study to meet a chosen preparation goal, both goals cannot be met under the original time limit.

The student might seek a higher wage, reduce a different commitment, obtain assistance, or postpone a nonessential purchase. These responses change the feasible set rather than magically eliminating the original constraint. If the wage rises to $20 per hour and the income requirement remains $120, the minimum work time falls to six hours and twelve study hours become feasible. If the job only offers shifts of four hours, however, six hours may not be an available schedule. Eight hours might remain the smallest feasible commitment. The model needs to incorporate the actual shift structure before predicting what the student can do.

Constraints can interact in ways that make a seemingly minor problem decisive. A worker might have the money to purchase a training course but be unable to attend its scheduled sessions. Another might have time and interest but lack internet access required by the course. Removing the money constraint alone helps the first case little; improving schedule flexibility helps the second only if connectivity also becomes available. Applied economic analysis often begins by learning which constraints are important to the people affected rather than assuming a single explanation fits everyone.

## 2.5 — Nonlinear prices and piecewise budget boundaries

Real pricing schedules sometimes violate the assumption of constant prices per unit. A retailer may offer bulk discounts, a utility may charge different rates at different consumption levels, or a subscription may include an initial allowance followed by additional charges. The total expenditure function can then be nonlinear or piecewise linear. A price schedule must be interpreted carefully before it is converted into a budget equation.

Suppose a student buys data access and notebooks with $50 available. The first four units of data cost $5 each, and every additional unit costs $2. Each notebook costs $5. Let d count data units and n count notebooks. For d between zero and four, the total data charge is 5d. For d above four, the charge is 20 + 2(d − 4). The budget boundary is therefore n = 10 − d for the first segment and n = (38 − 2d)/5 for the second segment. At d = 4, both formulas give n = 6. The boundary is continuous at the threshold, but its slope changes from −1 to −0.4 notebooks per additional data unit.

The largest data quantity under the continuous model is found by solving 20 + 2(d − 4) = 50, giving d = 19. The student could obtain nineteen data units if no notebooks are purchased. A purchase of ten data units costs 20 + 2 × 6 = $32, leaving $18 for notebooks. The continuous model permits 3.6 notebooks; if notebooks are indivisible, three are affordable and $3 remains. At each quantity, the calculation must use the correct pricing segment.

An all-units discount differs from the incremental discount above. Suppose a seller charges $5 per unit for fewer than ten units but charges $4 per unit on every unit if at least ten are bought. Nine units cost $45 and ten units cost $40. Spending falls at the threshold even as quantity increases. This creates a discontinuity in total expenditure and can make a bundle with a larger quantity affordable when a smaller quantity is not, holding other purchases fixed. The simplified assumption that every smaller quantity costs less no longer applies.

Fixed access fees create another pattern. A $15 membership fee plus $2 per use is not equivalent to a uniform price of $2 for someone deciding whether to join. If membership is optional, a consumer has the option of not joining and spending the full budget elsewhere. Once the nonrefundable fee has been paid, the future marginal charge per use may indeed be $2. The economically relevant constraint depends on when the decision is being made. Before joining, include the fee; after joining, do not count an unrecoverable fee again as the incremental cost of using the service.

These examples prepare us for real-world models of tariffs, taxation and consumer choice. The point is not to make every introductory graph complicated. It is to know exactly why the simple graph is straight and when the assumptions supporting that straight line need modification.

## 2.6 — Constructing a production possibilities frontier

A production possibilities frontier represents the boundary of feasible output combinations for a given set of resources, technologies and time horizon. To construct one, specify the outputs, specify the available inputs, and identify the maximum amount of one output that can be produced at each selected level of the other. The result depends on assumptions about how easily resources can be reallocated, whether inputs can be left idle, and whether different production activities interact.

Consider a fictional workshop with six hours of a flexible machine''s time available each day. A desk requires two hours and a stool requires one hour. Assume other inputs are sufficient, production times are constant and there are no setup delays. Let D be desks and S be stools. Feasible production satisfies 2D + S ≤ 6. The full-capacity boundary is S = 6 − 2D. The intercepts are three desks and six stools. Each extra desk displaces two stools if the machine is fully used. In this model the opportunity cost is constant because machine time is the sole limiting resource and each activity uses it at a fixed rate.

Now introduce specialized labor. Suppose desks require skilled carpentry while stools can be assembled efficiently by a broader range of workers. If the workshop begins by producing mostly stools, shifting the workers best suited to desks may produce additional desks at modest cost in stools. As more workers shift, the next workers may be relatively less productive at desks, and more stools may be sacrificed per desk. The resulting frontier can be piecewise linear or bowed outward rather than a single straight line.

Use a numerical example with efficient combinations (0, 36), (2, 32), (4, 26), (6, 16) and (8, 0), where the first coordinate counts desks and the second counts stools. The successive opportunity costs per desk are 2, 3, 5 and 8 stools. This schedule is consistent with increasing opportunity cost of additional desk production. A plotted line connecting these combinations assumes intermediate output bundles are feasible according to linear interpolation; if outputs must be whole numbers or specialized workers cannot be divided, that interpolation is only an approximation.

The frontier is not necessarily a description of what is actually produced. A workshop could produce four desks and twenty stools even if four desks and twenty-six stools are feasible under its specified resources. The six missing stools may reflect downtime, a deliberate maintenance schedule or other outputs the model omits. A technical analyst needs to distinguish actual production observations from estimates of the feasible boundary. Observed production by itself does not tell us how much more could have been made.

A frontier is specific to its time horizon. A day-to-day model might treat the workshop''s machines as fixed. Over a year the workshop can purchase new equipment, train employees and reorganize production. The original boundary may shift. A model of immediate resource allocation should not assume the same feasible set as a model of long-term investment.

## 2.7 — Marginal rates of transformation

The marginal rate of transformation, often abbreviated MRT, describes how much output of one good must be given up to obtain an additional unit of another while remaining on the production frontier. With discrete output combinations, a useful measure over an interval is the magnitude of the change in vertical output divided by the change in horizontal output. With a differentiable frontier written as S = f(D), the local MRT of desks in terms of stools is −f′(D), when the frontier slopes downward. Its units are stools per desk.

In the workshop schedule from the previous section, the interval from four desks and twenty-six stools to six desks and sixteen stools has a change in desks of two and a reduction in stools of ten. The average opportunity cost is five stools per additional desk. That is an interval measure. If a smooth curve passes through the points, the instantaneous MRT at a particular desk quantity need not equal five. Introductory examples often connect discrete points with straight segments for clarity, but later mathematical models can distinguish interval and local rates.

Consider an illustrative continuous frontier S = 36 − D² for D between zero and six. The maximum stool output is thirty-six when no desks are produced, and the maximum desk output is six when no stools are produced. At D = 2, the frontier gives S = 32. At D = 3, S = 27. The opportunity cost of moving from two to three desks is five stools. If you know calculus, the derivative is −2D, so the local MRT at D = 2 is four and at D = 3 is six. The average rate of five lies between those local rates. Students who have not studied calculus can work entirely with the finite changes and return to derivatives later.

A larger MRT for desks means desk production is relatively more costly in terms of stools at that point. It does not imply that the monetary price of desks must be higher in every market. Market prices depend on demand, market organization and other conditions as well as production possibilities. Under particular competitive assumptions, prices can help coordinate production choices so that relative prices correspond to marginal transformation rates. Establishing those conditions requires models that will be developed in later chapters.

There is a parallel between the slope of a budget line and the slope of a production frontier. Both describe tradeoffs, but their sources differ. The budget slope comes from prices faced by a buyer. The frontier slope comes from productive constraints and technology. Confusing the two can lead to circular reasoning. An analyst should identify which constraint is being described, the units of its slope, and whether its slope is constant or varies with output.

## 2.8 — Shifts in productive capacity and growth

A movement along a fixed frontier reallocates existing resources. A shift of the frontier changes the feasible production possibilities themselves. Training, new machinery, organizational improvements and changes in available natural resources can shift productive capacity. A shift need not affect all output categories equally. A machine designed specifically for stool production may increase stool capacity while leaving the maximum desk output unchanged. A general improvement in energy reliability could benefit both activities.

Return to the constant-capacity workshop with six machine hours and the condition 2D + S ≤ 6. Suppose a scheduling improvement makes eight productive machine hours available each day without requiring additional time from other limiting resources. The new condition is 2D + S ≤ 8. The desk intercept rises from three to four and the stool intercept from six to eight. The boundary moves outward in parallel because production times per unit are unchanged. If instead an improved desk-making method reduces machine time per desk from two hours to one, with total capacity still six hours, the new condition is D + S ≤ 6. The desk intercept rises to six while the stool intercept remains six; the slope changes from −2 to −1.

Capital accumulation can itself require a current sacrifice. Suppose workers could devote some of their time to building a new machine instead of producing goods for immediate consumption. Doing so may reduce current output but expand future capacity. The investment decision depends on the value of the goods sacrificed today, the probability the machine works as intended, expected future demand, maintenance needs and the time until benefits arrive. A production frontier can show the current tradeoff between consumption goods and capital goods, but evaluating the investment requires comparing outcomes over time.

Growth in measured output is also distinct from growth in wellbeing. A community might produce more manufactured goods while experiencing pollution or depletion of resources that are not represented as outputs in the diagram. Conversely, preventive maintenance and environmental restoration may produce valuable future outcomes that a narrow current-output measure ignores. Analysts should include relevant effects or explicitly acknowledge what the model excludes. A larger feasible set creates possibilities, but the use of those possibilities depends on choices, distribution and institutions.

Production capacity can shrink as well as grow. A natural disaster may damage machinery and infrastructure. A prolonged illness affecting workers may reduce available labor hours. Soil degradation can lower agricultural yields. Resilience investments may appear to reduce immediate production because resources are devoted to preparedness, while improving the ability to maintain production in future adverse conditions. A static frontier is a snapshot, not a complete theory of long-run economic change.

## 2.9 — Comparative decisions and shadow values

A constraint is binding at a particular solution if it is met with equality and limits the relevant choice. A budget that is not fully spent is slack with respect to that purchase bundle. A factory with unused machine time may have a different binding constraint, such as insufficient materials. Whether relaxing a constraint improves the objective depends on what the decision maker is trying to achieve and whether other constraints prevent useful additional activity.

Suppose a community workshop has eight machine hours and six skilled labor hours. A desk requires two machine hours and one skilled labor hour; a stool requires one machine hour and one skilled labor hour. The constraints are 2D + S ≤ 8 and D + S ≤ 6. With four desks and no stools, machine capacity is exhausted but two skilled labor hours remain. With zero desks and six stools, skilled labor is exhausted but two machine hours remain. At the intersection, subtracting the second equality from the first yields D = 2, then S = 4. Both constraints bind at that point.

Assume the contribution toward a chosen objective is 50 units for each desk and 35 for each stool. For this simplified linear problem with divisible outputs, compare the vertices of the feasible polygon: (0,0), (4,0), (2,4) and (0,6). Objective values are 0, 200, 240 and 210. The best listed solution is two desks and four stools. This method works because a linear objective over a bounded polygon attains its maximum at at least one vertex. Real problems may involve integer outputs, nonlinear objectives, uncertainty or more constraints, so the method cannot be applied indiscriminately.

A shadow value measures the increase in the optimized objective from a small relaxation of a constraint, within the range where the relevant conditions remain unchanged. In this example, increasing machine capacity from eight to nine while skilled labor remains six moves the intersection to three desks and three stools. The objective rises from 240 to 255, an increase of fifteen. Increasing skilled labor from six to seven while machine capacity remains eight moves the intersection to one desk and six stools. The objective rises to 260, an increase of twenty. For these small changes, the shadow values are fifteen objective units per machine hour and twenty per skilled labor hour.

These numbers are not universal market prices. They describe the value of extra capacity to the specified optimization problem at the current resource levels. If many extra labor hours become available, the machine constraint may eventually become the only relevant limitation, and the value of further labor capacity can fall to zero. A different objective, such as prioritizing desk donations to a school, could also change the shadow values. This is why managers and policy analysts should not assume an input has the same incremental value regardless of context.

## 2.10 — Applied case: allocating a semester''s resources

Imagine a college learning center has $4,800 for evening support over an eight-week term. An instructor-led workshop costs $240 and a supervised practice session costs $120. Let W count workshops and P count practice sessions. The financial constraint is 240W + 120P ≤ 4,800, equivalent to 2W + P ≤ 40. The center also has at most thirty available room slots, so W + P ≤ 30. Assume each session occupies one slot and session quantities must be whole numbers.

If the center schedules only workshops, it can afford twenty and use twenty slots. If it schedules only practice sessions, room capacity limits it to thirty even though the budget could purchase forty. At the intersection of the two constraints, subtract W + P = 30 from 2W + P = 40 to obtain W = 10 and P = 20. Both resources are exhausted. Every proposed schedule must satisfy both inequalities. For example, twelve workshops and sixteen practice sessions cost $4,800 and use twenty-eight slots. Twelve workshops and twenty practice sessions exceed the budget even though the room capacity is also exceeded.

Suppose the center uses expected learning benefit units of 18 for a workshop and 11 for a practice session. The objective is 18W + 11P. At the three nonzero vertices, the objective is 360 for twenty workshops, 400 for ten workshops and twenty practice sessions, and 330 for thirty practice sessions. Under the stated linear assumptions, the mixed schedule maximizes the objective. This is an illustrative comparison, not a finding about the effectiveness of actual educational sessions.

What if practice sessions are valuable only after learners attend at least one workshop? Then the benefits may not be additive, and the objective needs to reflect that complementarity. What if workshops are scheduled when working learners cannot attend? Then expected benefit may differ by time slot and participant group. What if the center must reserve five room slots for accessibility-related individual appointments? The room constraint becomes W + P ≤ 25 for the remaining activities, and the optimal mix may change. Good analysis specifies assumptions, checks them against operational information, and revises the model when necessary.

An evaluator could compare different schedules by measuring unique participants, repeated attendance, mastery of common learning objectives and accessibility. Participation counts alone may reward large sessions even if their educational impact is weak. Cost per attendance can be informative but should be interpreted alongside learning outcomes and the distribution of access. The center should not choose a precise-looking numerical objective before determining whether its units represent the results it actually values.

This example illustrates the main lesson of the chapter: a resource constraint is not an answer by itself. It tells us which plans are feasible. A criterion ranks those plans. Assumptions determine whether the criterion is appropriate, and evidence helps assess whether the anticipated outcomes occur. Learning to distinguish these elements is a foundation for understanding consumer behavior, production decisions and public policy.

## Assessment

### 1. Budget equation

A household has $120. Meals cost $12 and books cost $8. Derive the budget line with meals horizontal.

**Answer:** 12x + 8y = 120, or y = 15 − 1.5x. Intercepts: 10 meals and 15 books.

### 2. Feasible bundles

Is 6 meals and 7 books affordable? How many whole books can be purchased with 6 meals?

**Answer:** Cost is $128, so no. $48 remains after meals, allowing 6 books.

### 3. Income change

Increase the budget to $160 at unchanged prices. What happens to the slope?

**Answer:** It remains −1.5. The intercepts become 13⅓ meals and 20 books in the continuous model.

### 4. Price change

With the original $120 budget, reduce the meal price to $8. Write the new boundary.

**Answer:** 8x + 8y = 120, or y = 15 − x. Both intercepts equal 15.

### 5. Nominal and real values

All prices and income rise by 20%. Does the budget set change?

**Answer:** No, dividing the new constraint by 1.2 recovers the original one.

### 6. Multiple constraints

A student has 20 hours and must earn $150 at $15 per hour. What is the maximum study time?

**Answer:** 10 hours, assuming work is available in the required increments and no other constraints apply.

### 7. Incremental pricing

The first 4 data units cost $5 each; additional units cost $2. Calculate the cost of 12 units.

**Answer:** $20 + 8 × $2 = $36.

### 8. All-units discount

Nine items cost $5 each, but ten items qualify for $4 per item on the entire purchase. Which total is lower?

**Answer:** Ten items cost $40, compared with $45 for nine.

### 9. Production frontier

Each desk uses 2 machine hours and each stool uses 1. With 12 machine hours, find both intercepts and the MRT.

**Answer:** 6 desks or 12 stools; 2 stools per desk.

### 10. Increasing opportunity cost

Moving from 4 desks and 26 stools to 6 desks and 16 stools costs how many stools per extra desk?

**Answer:** 10/2 = 5 stools per desk.

### 11. Capacity shift

Machine hours increase from 12 to 18, unchanged techniques. Write the new frontier.

**Answer:** S = 18 − 2D, with intercepts 18 stools and 9 desks.

### 12. Technological change

With 12 machine hours, desk time falls from 2 hours to 1. Write the new boundary.

**Answer:** S = 12 − D. The desk intercept doubles from 6 to 12.

### 13. Binding constraints

Find the intersection of 2D + S = 10 and D + S = 7.

**Answer:** D = 3 and S = 4.

### 14. Optimization

With the constraints in the preceding problem and objective 50D + 35S, compare (5,0), (3,4) and (0,7).

**Answer:** 250, 290 and 245 respectively. The intersection is best under the linear assumptions.

### 15. Shadow value

For the preceding problem, increase machine hours from 10 to 11 while labor stays at 7. Find the new intersection and objective change.

**Answer:** D = 4, S = 3. Objective = 305, an increase of 15.

### 16. Case analysis

Explain why maximizing attendance may not maximize learning.

**Answer:** Attendance is an input or intermediate outcome; learning depends on session quality, practice, accessibility and other factors.

### 17. Challenge

With W + P ≤ 25 and 2W + P ≤ 40, maximize 18W + 11P for nonnegative quantities.

**Answer:** Vertices (0,25), (15,10), (20,0) yield 275, 380 and 360. The maximum is 380 at 15 workshops and 10 practice sessions.

## Glossary

- **Feasible set:** All combinations satisfying the model''s constraints.
- **Budget line:** The set of two-good bundles spending exactly the available budget.
- **Relative price:** The price of one good measured in units of another.
- **Binding constraint:** A constraint satisfied at equality that limits the relevant choice.
- **Slack:** Unused capacity under a constraint.
- **Piecewise linear:** A relationship consisting of multiple straight-line segments.
- **Marginal rate of transformation:** The opportunity cost of more of one output in units of another on a production frontier.
- **Shadow value:** The local change in the optimized objective from relaxing a resource constraint by one unit.
- **Capital accumulation:** An increase in productive assets over time.

## Further reading

- [OpenStax, Principles of Economics 3e, chapter 2](https://openstax.org/books/principles-economics-3e/pages/2-introduction-to-choice-in-a-world-of-scarcity)
- [CORE Econ, The Economy 2.0: Microeconomics](https://books.core-econ.org/the-economy/microeconomics/index.html)

Exposition word count (whitespace): 4622; assessment and glossary: 636.','[]'::jsonb) on conflict(id) do nothing;
insert into public.chapter_sources(chapter_id,source_id) values ('principles-economics-2-66da12eb','import-source-11-66da12eb') on conflict do nothing;
insert into public.chapter_sources(chapter_id,source_id) values ('principles-economics-2-66da12eb','import-source-9-66da12eb') on conflict do nothing;
commit;
