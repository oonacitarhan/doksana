# Longshots Website and Game Analysis

**Website:** [longshots.app](https://longshots.app/)

**Reference date:** 5 November 2026, Europe/Istanbul

**Observed edition:** Match day 3

**Purpose:** Establish a detailed reference for discussing a Turkish adaptation. Product choices for that adaptation remain open.

Longshots turns football knowledge into goal distance. A player answers seven open questions, with 25 seconds available for each question. An accepted answer earns one of five distances, ranging from a six-yard finish to a 100-yard goal. The seven distances add up to the final score. The experience combines a brief daily quiz, animated football feedback, a personal match report, public competition, and results designed for sharing.

The most important distinction is between **an answer’s scoring tier** and **the percentage of players who selected it today**. The live interface presents both, but the observed percentages do not determine the distance through a simple universal formula. For example, on the inspected FA Cup question, Wigan Athletic appeared at 24% and earned 55 yards, while Arsenal appeared at 4% and earned six yards. An adaptation therefore needs an explicit decision about how answer tiers are assigned; “use today’s rarity percentage” would not reproduce the observed behavior.

## Contents

1. Product concept and positioning
2. Evidence and confidence
3. Information architecture
4. First visit and onboarding
5. A complete question cycle
6. Answer recognition and unsuccessful attempts
7. Scoring and performance levels
8. Questions and editorial structure
9. The observed round
10. Full time and the match report
11. Team sheets and answer discovery
12. Daily schedule and streaks
13. Golden Boot leaderboard
14. Archive
15. Accounts and cross-device history
16. Sharing and distribution
17. Visual identity and interface components
18. Stadium animation and sound
19. Responsive behavior and accessibility
20. Public technical structure
21. Persistence and client data concepts
22. Reliability and operational dependencies
23. Product strengths and tradeoffs
24. Questions for a Turkish adaptation
25. Verification matrix and remaining unknowns
26. Sources and evidence index

## 1 Product concept and positioning

### The central idea

Most trivia games reward identifying a correct answer. Longshots adds a second objective: identify a correct answer that feels less obvious. Questions have many valid answers, so knowing the most famous player or club is sufficient to participate but may produce a modest score. A player with deeper football knowledge can search their memory for a less prominent answer and receive a longer goal.

This creates two decisions inside a short time window. First, the player must decide whether an answer belongs to the requested set. Second, they must decide whether to submit a safe answer immediately or spend more time searching for something better. The 25-second deadline makes that tradeoff meaningful without requiring complicated rules.

The football treatment carries the explanation. A common answer becomes a close finish, a more obscure answer becomes a long shot, and failure to answer before the deadline becomes a tackle. The points are distances in yards rather than an abstract currency. The pitch animation gives those distances a visible meaning.

### What the player actually controls

The player controls the text they submit and when they submit it. They do not manually aim the ball, choose shot power, move a character, or perform a reaction-based football action in the inspected flow. The football scene visualizes the answer outcome. It is the presentation of a knowledge game rather than a separate football simulation.

There is also no answer-selection menu in the observed round. Input is free text. An answer can be a club, player, manager, or another football entity appropriate to the question. The absence of a visible list prevents the interface from supplying the answer pool during play.

### Session length and cadence

Seven questions at 25 seconds give a maximum nominal answering allowance of **175 seconds**, or two minutes and 55 seconds. Actual sessions also include entry, network responses, animations, voluntary pauses on result reveals, and the final report. A player who answers quickly can use much less than the full answering allowance.

Only the current daily round is available to a guest through the normal play flow. The archive expands the available content for signed-in users. A countdown and streak provide reasons to return for the next daily edition.

### Audience and tone

The content targets people with an interest in football history, clubs, competitions, and individual careers. The inspected edition mixes English domestic football with World Cup, Spanish, and German topics. The vocabulary, measurements, date formatting, performance labels, and humor give the experience a British football character.

The game is approachable because many questions admit famous answers. Its competitive ceiling depends on remembering less prominent answers. This allows casual fans and highly knowledgeable fans to play the same set while pursuing different ambitions.

**Sources:** [Live application](https://longshots.app/), [public frontend bundle](https://longshots.app/assets/index-4ue2XEHJ.js).

## 2 Evidence and confidence

This analysis distinguishes three forms of evidence:

| Evidence type | Meaning | Examples |
| --- | --- | --- |
| Observed | Behavior encountered in the live browser session | Completing a guest round, retrying after wrong answers, opening a team sheet, seeing archive sign-in restrictions |
| Frontend confirmed | Behavior or configuration present in the JavaScript, CSS, HTML, or manifest delivered publicly by the site | Score values, rank thresholds, share-image dimensions, local storage keys, responsive breakpoints |
| Interpretation | An explanation of why the product works or what a future adaptation would need to decide | The role of suspense, incentives created by sharing, editorial workload |

The inspected public material does **not** expose the full server implementation. Server-side name matching, tier-assignment policy, database constraints, eligibility enforcement, and fraud controls cannot be reconstructed conclusively from the frontend alone.

One complete guest round was played. It included two wrong submissions followed by a successful recovery, one deliberate timeout, a lowercase surname-only answer, an accent-free answer, and a reload after completion. No account was created or signed into; no email code was requested. Account-only behavior is identified as frontend confirmed where relevant.

Public search results were also checked, but the functional description below relies on the live product and its own delivered assets. Search visibility and site-reported counts are not independent evidence of commercial success, unique users, or retention.

### Snapshot limitations

Daily content, answer percentages, leaderboard entries, and population counts can change. The examples describe match day 3 on 5 November 2026. The score of the inspected round was 162 yards. Its displayed comparison was approximately the 56th percentile against a site-reported population of 202,586 at one observation. Those population figures are the application’s own output; their uniqueness and methodology were not independently audited.

The JavaScript and CSS filenames identify the exact deployed assets inspected. Later deployments can replace those filenames and alter behavior. Their sizes and hashes are recorded in the accompanying evidence index.

## 3 Information architecture

### A single application with several screens

The primary experience operates at the root website address. Moving among onboarding, play, results, and Clubhouse did not require separate conventional article-style pages. These are application states within one interface.

```mermaid
flowchart TD
    A[Current daily round] --> B[Introduction]
    B --> C[Timed question]
    C --> D[Outcome reveal]
    D -->|Questions remain| C
    D -->|Round complete| E[Full time report]
    B --> F[Clubhouse]
    E --> F
    F --> G[Golden Boot]
    F --> H[Archive]
    F --> I[Account]
    H -->|Eligible signed-in player| J[Past daily round]
    J --> C
```

The diagram describes normal navigation. Server restrictions still determine whether requested daily content is accessible.

### The main screens

| Screen | Primary task | Principal elements |
| --- | --- | --- |
| Introduction | Understand the premise and start | Brand, match-day identity, concise instructions, start button, Clubhouse, Instagram link, sound control |
| Play | Answer the current question under time pressure | Question, timer, shot progress, running yards, pitch, text field, submission button |
| Outcome reveal | Understand what the answer earned | Goal or timeout result, distance tier, canonical answer, selection percentage when available, continuation button |
| Full time | Interpret and share the round | Total score, performance level, population comparison, shot map, match report, tier ladder, sharing, streak, countdown |
| Clubhouse | Access competition, history, and identity | Three tabs for leaderboard, archive, and account |
| Team sheet | Explore an answer pool after playing | Question category, tier groups, accepted names, percentages, highlighted personal answer |

### Navigation changes during play

The active play header is deliberately smaller in scope than the introduction and results headers. It contains the brand, progress indicators, running score, and sound control. The normal Clubhouse and Instagram actions are absent from the observed active-question header. This keeps the answer task prominent and reduces opportunities to wander away mid-question.

The close control in Clubhouse returns to the appropriate match screen. Before playing it returns to the introduction; after a completed round it returns to the report. Team sheets are dialogs layered over the report, rather than separate destinations that replace it.

**Sources:** [Live application](https://longshots.app/), [public frontend bundle](https://longshots.app/assets/index-4ue2XEHJ.js).

## 4 First visit and onboarding

### Header

The introduction header identifies the game, the current match-day number, and a short date. It offers access to Clubhouse, the game’s Instagram account, and a sound control. When a continuing streak exists, the frontend also supports a flame indicator with the streak length.

The inspected edition was identified as match day 3, dated 5 November. Match-day numbering supplies a compact reference that can appear in conversation, shared results, archive entries, and leaderboards.

### Main introduction

A large italic wordmark sits above a short explanation of the daily quiz. The explanation communicates the quantity of questions, the time allowance, and the connection between less obvious answers and longer distances. Key terms receive the lime accent used throughout the interface.

Below that is a three-step instruction list. In substance, it tells players to submit a correct member of the requested set, seek less obvious choices for greater distance, and avoid exhausting the timer. The wording uses football actions to explain success and failure.

One subtle ambiguity in the onboarding is worth preserving in the analysis: language about wrong answers being saved refers to the goalkeeper stopping a shot. In the live round, a wrong submission did **not** immediately end the question. Another attempt remained possible while time was available.

### Start action and loading

The start action is a large, high-contrast button near the bottom of the mobile introduction. Its football terminology reinforces the theme. The frontend disables it until the daily questions have loaded and supplies a themed loading label.

If fetching the daily content fails, the interface has a retry state. If an archive request requires authentication, the action instead directs the player toward account access. These are distinct application states, not one generic disabled button.

### Sign-up friction

Current-day play is available without entering an email address or choosing a nickname. The player can experience the game and reach a meaningful result before encountering optional account benefits. Registration is attached to history and public competition rather than the first question.

This is a significant part of the experience: a visitor arriving from a shared result can try the premise immediately.

## 5 A complete question cycle

### Question entry

Opening a question starts a fresh 25-second local countdown. The question appears as a large heading, with important subject terms highlighted. A smaller note can carry a cutoff date or an eligibility clarification.

The header shows which of the seven questions is active through a row of small markers. Completed markers use the answer tier’s color; an unsuccessful completed question uses the failure color. A running total sits beside them.

The answer field receives focus automatically in the inspected flow. The submission button is disabled when the field is blank. Typing a nonempty answer enables it. There is no visible suggestion dropdown or autocomplete list.

### Submission

The player can press the submit button or the keyboard’s Enter key. Both were tested successfully. The frontend suppresses normal browser spelling assistance for this field and gives the keyboard an action hint suited to submission.

The request goes to the application’s round endpoint. During a pending request, the submission control is disabled and can show a compact pending indicator. A network error has a dedicated connection-related hint and allows the player to try again.

### Accepted answer

For a successful response, the frontend receives a canonical answer name and a scoring tier. It disables the answer field, starts the corresponding goal animation, and prepares the result record. The running score updates when the successful shot reaches its reveal stage.

The reveal includes the accepted name, distance category, yards earned, and—when population data is available—a statistic describing how many of that day’s players selected the answer. Canonicalization is visible: the input `kuyt` became Dirk Kuyt, and `Ailton` became Aílton.

The player then chooses when to continue. There is no observed requirement to press the next-question action within another deadline. A new 25-second clock starts on the next question rather than continuing one shared countdown for the whole round.

### Wrong submission

An unsuccessful answer triggers football-themed feedback. In the inspected test, nonsensical text produced a shot-away-from-goal message, and Cristiano Ronaldo on the World Cup final scorer question produced an over-the-goal message. The input remained available afterward.

The frontend chooses among several unsuccessful-shot presentations. Therefore, the specific miss message is not a reliable explanation of *why* a football answer is wrong. A particular animation should not be read as a factual classification of the mistake.

### Timeout

When the clock reaches zero, the player is shown a slide-tackle outcome. That question earns zero yards. The reveal points the player toward the answer information available at full time, and a continuation action advances the round.

The deliberate timeout in the inspected round occurred on a question about clubs with La Liga participation. No answer was entered. The total remained unchanged at 64 yards, and the final report recorded an unanswered, zero-yard question.

### End of the round

After the seventh reveal, the continuation action changes to a full-time action. The application then presents the aggregate report. There was no ordinary replay-today button on the inspected completed-round screen.

The nominal state sequence is:

```mermaid
stateDiagram-v2
    [*] --> Answering
    Answering --> Checking: Submit nonempty text
    Checking --> Answering: Wrong or ambiguous answer
    Checking --> GoalAnimation: Accepted answer
    Answering --> TackleAnimation: Deadline expires
    Checking --> TackleAnimation: Server reports late submission
    GoalAnimation --> Reveal
    TackleAnimation --> Reveal
    Reveal --> Answering: Next question
    Reveal --> FullTime: Seventh question complete
```

“Checking” in this diagram is a conceptual pending-request state. The actual frontend retains its answering phase while an asynchronous submission is in progress and separately tracks whether a request is pending.

**Sources:** [Observed gameplay](https://longshots.app/), [public frontend bundle](https://longshots.app/assets/index-4ue2XEHJ.js).

## 6 Answer recognition and unsuccessful attempts

### What was directly established

| Input behavior | Test | Result |
| --- | --- | --- |
| Normal full name | Demba Ba for the Chelsea league-scorer question | Accepted |
| Lowercase surname only | `kuyt` for the Premier League hat-trick question | Accepted and rendered as Dirk Kuyt |
| Omitted accent | `Ailton` for the Bundesliga top-scorer question | Accepted and rendered as Aílton |
| Clearly invalid text | A deliberately nonsensical phrase on the final-scorer question | Rejected, with another attempt available |
| Real footballer outside the requested set | Cristiano Ronaldo on the men’s World Cup final scorer question | Rejected, with another attempt available |
| Recovery after mistakes | Geoff Hurst after the two unsuccessful submissions above | Accepted before the deadline; 18 yards awarded |

These tests establish useful tolerance for particular inputs. They do not prove that all misspellings, partial names, nicknames, accents, or translated names are accepted.

### Additional response categories in the frontend

The public frontend handles several server response types beyond a simple correct/incorrect result:

| Response category | Frontend behavior | Confidence |
| --- | --- | --- |
| Accepted goal | Uses returned answer and tier; starts goal presentation | Observed and frontend confirmed |
| Ambiguous input | Displays a clarification hint; selects the input for revision; removes that submission from the attempt count | Frontend confirmed; not triggered in the test round |
| Near-miss or woodwork response | Uses post/crossbar presentation and can show a server-provided note | Frontend confirmed; exact server trigger unknown |
| Generic unsuccessful answer | Selects a miss presentation and leaves answering possible | Observed and frontend confirmed |
| Late submission | Moves to the timeout treatment | Frontend confirmed; server timing boundary not measured |
| Transport failure | Displays a connection hint and permits another request | Frontend confirmed; not deliberately induced |

It would be incorrect to assume that a woodwork response always means a spelling mistake. The server policy responsible for that category was not available.

### Time and attempts

The frontend records an attempt count. It does not impose a visible fixed number of lives or a visible three-attempt limit. In the inspected question, three submissions were possible within one 25-second window.

The local clock keeps running during ordinary unsuccessful-attempt feedback because the question remains in the answering phase. A successful answer exits that phase and freezes the displayed remaining time. The visible distance is determined by the returned tier; there is no separate client-side bonus calculation based on submitting with more seconds remaining.

The public code does not show a client-side deduction of earned yards for an earlier wrong answer. However, because the backend decides the returned tier and may enforce additional rules, the general statement “mistakes can never affect scoring” would go beyond the evidence. The tested recovery earned its returned 18-yard tier.

### Data requirements implied by this behavior

To provide a similarly forgiving experience, the system must connect varied typed forms to canonical entities, identify whether those entities satisfy the question, and communicate ambiguity without incorrectly rejecting a legitimate answer. Longshots’ exact matching algorithm, alias sources, and any use of machine learning remain unknown.

The observed behavior is compatible with curated aliases and a server-side matcher. It does not establish that the site uses a language model for judging answers.

## 7 Scoring and performance levels

### Distances awarded for accepted answers

| Tier | Yards added | Visual identity | Role in the football metaphor |
| --- | ---: | --- | --- |
| Tap-in | 6 | Silver or off-white | A close finish for an obvious answer |
| Edge of the box | 18 | Blue | A stronger answer from the edge of the area |
| 40-yarder | 40 | Lime | A recognizable long-range goal |
| Halfway line | 55 | Violet | A highly unusual answer represented from near halfway |
| Keeper’s goal | 100 | Gold | The special maximum-distance answer |
| Unsuccessful completed question | 0 | Red in the report and progress treatment | No scored goal |

The five successful tier values and their colors are constants in the public frontend. The server returns which tier an accepted answer belongs to. The score is the sum of the yards associated with each completed result.

With seven questions, the maximum possible total is **700 yards**. A perfect total requires seven maximum-distance results. The inspected leaderboard contained a 700-yard entry with seven keeper-tier results, consistent with this maximum; that entry’s validity was not independently audited.

### Performance bands

| Final total | Performance level |
| --- | --- |
| 0–99 yards | Sunday League |
| 100–179 yards | Non-League |
| 180–259 yards | Championship |
| 260–379 yards | Top Flight |
| 380–700 yards | Ballon d’Or |

The application derives the level from the highest threshold reached. These bands appear in the final report as a ladder. The player’s own band receives emphasis.

The level is distinct from public leaderboard position and from the population comparison. Someone can receive the same performance label on different days while ranking differently against that day’s players.

### Scoring tier and observed answer frequency are separate

The following live examples make the distinction concrete:

| Answer and question | Displayed selection share at observation | Distance |
| --- | ---: | ---: |
| Arsenal in the FA Cup winners set | 4% | 6 yards |
| Wigan Athletic in the same set | 24% | 55 yards |
| Demba Ba in the Chelsea league-scorer set | Less than 1% | 40 yards |
| Geoff Hurst in the World Cup final-scorer set | 6% | 18 yards |
| Guus Hiddink in the Real Madrid manager set | 1% | 18 yards |

Wigan Athletic and Arsenal are especially informative because they belong to the same question. Their displayed percentages contradict an interpretation in which the current selection share alone is passed through one monotonically decreasing distance formula.

The safe description is that the game uses answer categories supplied by the round service and also displays daily answer-frequency statistics. Whether those categories are manually curated, based on earlier data, periodically revised, or produced by another backend process is unresolved.

### How displayed percentages work

The frontend computes the displayed share as the answer’s count divided by the question population, multiplied by 100. It suppresses this statistic when the returned population is below 20. Positive values below one percent receive a less-than-one-percent display; other values are rounded. A zero count can receive wording indicating that no other player has selected the answer.

This threshold matters for a new adaptation: early launch traffic may be too low to show a meaningful daily frequency statistic. Longshots already has a frontend path that omits it in that situation.

### Why total yards are more informative than correct count

Two players can answer all seven questions correctly and receive very different totals. Seven six-yard answers produce 42 yards. Seven 55-yard answers produce 385 yards, enough for the highest performance band. Correctness is therefore a prerequisite for earning distance, while answer choice determines much of the competitive outcome.

These are calculations from the confirmed scoring values, not extra bonus rules.

**Sources:** [Live team sheet and report](https://longshots.app/), [scoring and statistics logic in the public frontend](https://longshots.app/assets/index-4ue2XEHJ.js).

## 8 Questions and editorial structure

### Observed daily mix

The seven questions in the inspected edition can be described as follows. These descriptions summarize the requested answer sets rather than reproduce every prompt.

| Position | Requested answer set | Entity type | Scope clarification |
| --- | --- | --- | --- |
| 1 | Clubs with an FA Cup title | Club | Historical winners |
| 2 | Footballers with a Chelsea Premier League goal | Player | Specific club and competition |
| 3 | Scorers in a men’s World Cup final | Player | Shootouts and own goals excluded; the decisive 1950 match explicitly included |
| 4 | Clubs with La Liga participation | Club | Participation rather than winning |
| 5 | Premier League hat-trick scorers | Player | Explicit cutoff of 4 November 2026 |
| 6 | Real Madrid managers | Manager | Caretakers explicitly included |
| 7 | Seasonal Bundesliga leading scorers | Player | Achievement across past seasons |

This mixture varies geography, competition, entity type, and historical depth. It avoids asking the player to perform precisely the same recall task seven times.

### Questions describe sets

Each question describes a set with multiple eligible members. The product depends on those sets being sufficiently large to support a range of obvious and obscure answers. An excessively narrow set would remove much of the strategic choice. An excessively broad or vague set would make eligibility disputes more common.

The explicit 1950 World Cup clarification illustrates how much editorial precision is required. Without that note, a knowledgeable player could reasonably disagree about whether a scorer belongs in a final-related category. Similarly, including caretakers changes the valid manager pool.

### Cutoff dates

The hat-trick question included a visible date. This establishes a temporal boundary for an answer set that can expand after new matches. A date is part of the question’s meaning, not just decoration.

An archive needs to retain the historical meaning of that question. Otherwise a newly eligible answer could appear correct under today’s knowledge but remain outside the originally published pool. The observed frontend supports showing such notes; the backend’s historical data policy was not inspected.

### Short category labels

In addition to full prompts, the application uses compact category labels in the match report, archive preview, and share image. This is an efficient editorial pattern: one record can contain both a fully qualified question and a short label suited to limited screen space.

The archive showed previews of the first few categories rather than all seven full prompts. Match day 2 included themes involving Bundesliga clubs, Arsenal league scorers, and World Cup nations. Match day 1 included World Cup hosts, Liverpool league scorers, and Premier League clubs.

### Size of answer pools

The report exposed these team-sheet counts in the inspected edition:

| Category | Count displayed on the team-sheet button |
| --- | ---: |
| FA Cup winners | 44 |
| Chelsea Premier League scorers | 182 |
| World Cup final scorers | 64 |
| La Liga clubs | 62 |
| Premier League hat-trick scorers | 212 |
| Real Madrid managers | 51 |
| Bundesliga top scorers | 47 |

These counts reflect the answer arrays available in the reveal data. A protected keeper answer was withheld in the observed same-day team sheets, so the numbers should not automatically be treated as the complete number of valid answers including every hidden target.

There were 662 visible entries across these seven counts. They are entries across question-specific pools, not 662 distinct people or clubs, and not a measure of the site’s entire database.

## 9 The observed round

### Results by question

| Question | Submitted or resolved answer | Tier | Yards | Running total |
| --- | --- | --- | ---: | ---: |
| FA Cup title holders | Arsenal | Tap-in | 6 | 6 |
| Chelsea league scorers | Demba Ba | 40-yarder | 40 | 46 |
| World Cup final scorers | Geoff Hurst | Edge of the box | 18 | 64 |
| La Liga participants | No answer before the deliberate timeout | Unsuccessful | 0 | 64 |
| Premier League hat-trick scorers | Dirk Kuyt, entered as `kuyt` | 40-yarder | 40 | 104 |
| Real Madrid managers | Guus Hiddink | Edge of the box | 18 | 122 |
| Bundesliga seasonal top scorers | Aílton, entered as `Ailton` | 40-yarder | 40 | 162 |

The final result was **162 of 700 possible yards**, placing the round in the Non-League band. Six questions ended with accepted answers and one ended with a timeout.

On the World Cup question, the successful Geoff Hurst answer followed both a deliberately invalid phrase and a real but ineligible player. This sequence directly confirmed that an unsuccessful submission does not consume the whole question while time remains.

### What the round established

The round verified the complete guest path from introduction through full time, the per-question reset of the timer, the cumulative score, successful Enter-key submission, another attempt after a rejection, canonical answer display, timeout treatment, answer reveal access, and return to the completed result after reloading.

It did not directly test a 55-yard answer, a 100-yard answer, an ambiguous-name response, a connection failure, or a logged-in archive game. Those features have different evidence levels in the verification matrix below.

## 10 Full time and the match report

### Score presentation

The final screen leads with a large yards total and a short performance verdict. The number animates upward over approximately 1.4 seconds in the public frontend. An observation made during that animation can show a smaller transient number even though the report already carries the correct final total.

Below the headline result, a progress bar expresses the proportion of the 700-yard maximum. The screen also shows the total in explicit numerical form. Together these support both a quick visual reading and an exact comparison.

### Population comparison

Once ranking data returns, the result can show the share of that day’s player population the round outperformed. The frontend calculates that display from returned beaten-player and population values. It has separate text for the first finisher and for an archive result compared with the historical day’s players.

The inspected result showed 56% against a reported population of 202,586. The implementation of the underlying population and treatment of ties belong to the server and were not independently verified.

This comparison can appear for a guest. Public Golden Boot eligibility is a separate account-based feature.

### Shot map

The report includes a top-down pitch. Successful answers become numbered circles positioned according to their goal distance, with curved dotted routes toward the goal. Different tier colors distinguish the results. An unsuccessful question receives a red cross.

The map visualizes answer outcomes; it does not record user-controlled aiming. The lateral offsets are generated by the interface, and the distances come from the scoring categories. This is useful to understand before reproducing the feature: the necessary data is a list of answer outcomes, not real ball-tracking data.

### Match report rows

Each row contains the question number, a short category label, the accepted answer or an unanswered indication, the yards earned, and the tier. It also provides a team-sheet action when reveal data is available.

The row may identify the special keeper answer after it becomes revealable. During the inspected current-day round, that answer was protected and the report indicated that it would become available the following day.

The report does not expose a transcript of every wrong text submission. Its primary record is the eventual successful answer or the zero-yard outcome, although attempt counts are represented in the underlying client result data.

### Other results-screen components

The remaining screen provides the performance ladder, image and text sharing, streak status, a countdown to the next round, Clubhouse shortcuts, and a social follow action. It consequently serves several purposes: explain the score, teach the answer space, support comparison, encourage sharing, and invite a return visit.

**Sources:** [Live results screen](https://longshots.app/), [public frontend bundle](https://longshots.app/assets/index-4ue2XEHJ.js).

## 11 Team sheets and answer discovery

### Opening the answer pool

A team-sheet action on a report row opens a dialog for that question. On a smaller layout it is styled as a sheet rising from the bottom; the stylesheet supports a centered dialog at wider sizes. It has a heading, a close action, an independently scrollable body, and grouped names.

The answer groups are ordered from the highest-value tier down to the six-yard tier. Each group identifies its distance and the number of disclosed names within it. Names appear as compact chips or list items. The player’s own answer receives a distinct treatment.

When enough population data is available, each answer also shows its selection share. Within a tier, the frontend sorts names by observed answer count. These percentages make the screen interesting even after the player already understands which answers are valid.

### What the FA Cup sheet showed

The inspected sheet disclosed 14 halfway-line answers, 13 answers in the 40-yard category, 12 edge-of-area answers, and five six-yard answers. The keeper category remained protected. These four visible groups add up to the displayed count of 44.

The six-yard group contained the most widely recognized recent English powerhouses. The longer-distance groups included both less prominent contemporary clubs and historically significant early winners. This illustrates that the product can reward historical depth as well as contemporary knowledge.

The Wigan Athletic statistic also showed that collective strategy can make an ostensibly obscure answer popular. Many players may deliberately choose a club they expect other people to overlook. The resulting popularity can differ from the answer’s assigned tier.

### Protected maximum answers

The current-day sheet withheld the keeper category rather than revealing every high-value target immediately after a guest round. The frontend includes a later request to fill in protected keeper data once the viewed day is in the past.

This limits one obvious source of same-day answer leakage through the built-in post-game report, while still allowing richer historical review later. It does not prove that all cheating or external sharing is prevented.

The maximum tier is treated as a special discovery. The frontend reads a keeper answer from reveal data and has a distinct celebration for earning that tier. The public UI suggests a singled-out target, but the backend’s policy for selecting it—and whether every future question always has exactly one such target—was not established.

### Learning as part of retention

The sheet provides a reason to remain on the page after scoring. A player can identify answers they knew but failed to recall, discover unfamiliar valid members, and compare their choice with the group. This makes the final report a small football-learning experience as well as a score receipt.

## 12 Daily schedule and streaks

### Match-day numbering

The public frontend uses 3 November 2026 at 00:00 UTC as the origin of its match-day calculation. It advances the number in fixed periods of 86,400,000 milliseconds. That is consistent with match day 3 on the inspection date.

This is evidence of the deployed numbering configuration, not independent proof of the product’s original launch date or the absence of earlier prototypes.

### Countdown and timezone behavior

The countdown uses the same fixed UTC-based arithmetic. On 5 November 2026, the next boundary is midnight UTC, which is also midnight in the United Kingdom on that date and **03:00 on 6 November in Istanbul**.

The frontend contains user-facing language describing a UK-midnight refresh. Its inspected arithmetic does not use a Europe/London timezone conversion, however. UTC midnight and UK midnight differ during British summer time. The current deployment therefore contains a potential future discrepancy between its explanatory copy and its fixed arithmetic; summertime runtime behavior was not observed.

The calendar date shown in the introduction is formatted separately using the browser’s local date. Near a boundary, a user’s local calendar date and the UTC-based edition can differ. A Turkish adaptation should choose its intended daily boundary explicitly rather than inherit this arrangement accidentally.

### Streak rules visible in the frontend

A streak counts consecutive completed current-day editions. The frontend distinguishes archive plays from rounds played as ordinary daily entries and excludes archive-marked rounds from this calculation.

The current streak can remain visible from yesterday before today is completed. Finishing today extends it. The client also calculates a best streak. A tooltip can show the best run when it exceeds the current run.

The inspected first completed round produced a one-day streak and invited a return for a second day. Historical archive activity is presented as part of the record rather than a way to retroactively build the daily streak.

### Persistence implications

Guest streak calculation uses the browser’s stored day history. Clearing that storage or changing browsers can therefore affect the locally visible history. The signed-in path has a history-sync mechanism, described below, that can populate another device with stored rounds.

**Source:** [Day numbering, countdown, and streak logic in the public frontend](https://longshots.app/assets/index-4ue2XEHJ.js).

## 13 Golden Boot leaderboard

### Role and access

Golden Boot is the public daily competition table within Clubhouse. A guest can inspect it. The interface asks the player to sign in to have a round represented there, and the account flow supplies a public nickname.

The visible explanation limits eligibility to rounds played on the relevant day. A new table begins with the next daily edition. Archive rounds do not qualify for the historic public table according to the interface’s stated rule.

### Table structure

Each entry has a rank, nickname, total yards, and an optional count of keeper-tier goals. The top three places receive medal symbols. The current user’s nickname can receive a separate highlight.

The client requests up to 50 entries from the leaderboard RPC. This is a top-table presentation rather than a visible list of every participant. Total yards are the main value shown; keeper-goal counts provide extra context.

The inspected table used shared rank numbers for equal totals. For example, two entries could both receive rank seven, with the next visible entry ranked nine. This is consistent with competition-style ranking in that snapshot. The server’s full ordering and tie-break policy was not available, so keeper-goal count should not be assumed to be a confirmed tie-breaker.

### Historical browsing

Previous and next controls let the player change the displayed match day. The next control is disabled at the latest available edition. This permits historical comparison without requiring the user to replay a round.

### Distinction from the final-score comparison

The Golden Boot table and the report’s population comparison are different products. The former displays selected named competitors; the latter compares a score with a returned daily distribution. A guest can receive the population comparison while still being prompted to sign in for the named table.

**Sources:** [Live Clubhouse](https://longshots.app/), [leaderboard frontend and RPC call](https://longshots.app/assets/index-4ue2XEHJ.js).

## 14 Archive

### What is visible to a guest

The archive tab lists past daily editions with their match-day number and short topic previews. On the inspection date it showed match days 2 and 1. Its normal ordering is newest first.

The guest view displayed a sign-in action and disabled play controls for unplayed historical rounds. The list itself remained visible, so visitors could understand the benefit of creating an account before doing so.

### Historical-round states

The public frontend distinguishes several conditions:

| Stored state | Archive action |
| --- | --- |
| No progress | Begin the historical round, subject to sign-in |
| Partial progress | Resume the historical round |
| Complete | Open the stored result showing the yards total |

The round screen also supports returning to today’s edition after viewing historical content. Historical results can compare the replay’s total with the population that played that match day, with wording that makes it a retrospective comparison.

### What archive play contributes

The stated rule is that archive rounds belong on the player’s record but do not enter Golden Boot. The frontend separately marks archive participation for streak calculations. This preserves a distinction between an on-time daily achievement and later practice or exploration.

### What remains untested

A signed-in historical round was not played. The visible restriction and the frontend’s resume, stored-result, and historical-comparison paths are established, but the complete server-side enforcement of archive eligibility was not tested.

## 15 Accounts and cross-device history

### Authentication flow

The account tab begins with an email field and a send-code action. It describes a passwordless flow using a six-digit email code. The public frontend supports both entering that numeric code and following a link from the email.

The initial field is an email input with email autocomplete and keyboard hints. The code field accepts six numeric digits, uses a one-time-code autocomplete hint, and disables sign-in until six digits are present. The frontend also supports changing the email address after requesting a code.

No code was requested during this inspection. Delivery speed, code expiry, resend behavior, and rate limiting were not tested.

### Nicknames

Once signed in, the frontend presents the player’s email and public nickname controls. It supports choosing an initial nickname and changing it later.

The inspected validation allows 3–16 characters with an ASCII letter or digit at each end. Internal characters can include ASCII letters, digits, spaces, periods, underscores, and hyphens. Whitespace is normalized before saving. A client-side moderation check rejects selected offensive patterns, and the save code handles duplicate-name and constraint errors from the backend.

That character policy is important for Turkish adaptation: it does not directly accept letters such as İ, ı, Ş, ş, Ğ, ğ, Ç, ç, Ö, ö, Ü, and ü. The original’s nickname field should therefore be treated as a local convention, not a language-neutral design ready for Turkish names.

The screen’s short description of nickname rules is less detailed than the actual validation. The complete rules reside in the client and, to an unknown extent, the backend constraints.

### Guest-to-account transition

The frontend creates a persistent anonymous player identifier for guest use. On sign-in it calls a backend operation intended to associate that identifier’s rounds with the account, then fetches stored play history.

This supports a useful product promise: the player can try the game first and associate the result with an account afterward. The precise server rules for which prior rounds may be claimed were not inspected.

### Cross-device record

The signed-in interface promises that rounds follow the account across devices. The frontend fetches play records, maps them into the local result format, records archive status, and populates missing local day history.

The visible sync logic skips a day if local data for that day already exists. That is an implementation observation, not proof of a sync bug. Conflict handling for partial or competing local histories would need separate testing.

### Other account features in the bundle

The frontend includes a mechanism to fetch account messages and display an acknowledgment dialog. It pauses their display while a round is being played. No such message appeared in the guest session. This suggests support for occasional account-specific notices, without establishing how the operator uses them.

### Privacy claims and actual scope

The sign-in copy states that the email is used for authentication. That is the product’s statement, not an independently reviewed privacy policy. The gameplay submission path also sends an anonymous player identifier, edition, result information, and a mobile-versus-desktop classification. It is therefore inaccurate to describe the game as doing no data collection merely because a guest does not provide an email.

No prominent terms, privacy, advertising, or payment navigation appeared in the inspected screens. That observation does not establish that such pages or arrangements do not exist elsewhere.

**Sources:** [Live account tab](https://longshots.app/), [authentication, nickname, and sync logic in the public frontend](https://longshots.app/assets/index-4ue2XEHJ.js).

## 16 Sharing and distribution

### Two result-sharing formats

The final report offers an image action and a text action. These serve different destinations. A portrait image is suitable for social stories and visual posts; compact text is suited to chats and feeds where a few lines and emoji are enough.

The frontend can invoke the device’s native share sheet. When image-file sharing is unavailable, it falls back to saving a PNG. When native text sharing is unavailable, it attempts to copy the result to the clipboard. Completion and failure have short feedback messages.

These paths were inspected in the public frontend. No result was sent to a person or posted on a social account during the research.

### Text result structure

The text format contains the game name, match-day number, total yards, performance level, one colored square for each question, and the website origin. Successful tiers use their associated square colors; an unsuccessful question uses a black square.

A schematic representation is:

```text
[Game name] · [Edition] · [Total yards] · [Performance level]
[Seven colored outcome squares]
[Website address]
```

This format lets players compare outcomes without including their actual answer names. It preserves the challenge for someone who has not played while giving enough information to start a conversation.

The match-day number is essential: two totals from different question sets are not necessarily comparable. The site address makes a shared result a direct acquisition path.

### Image result structure

The frontend generates the share image in a browser canvas at **1080 by 1920 pixels**, a 9:16 portrait ratio. Its composition includes:

1. Edition and short date.
2. Large game branding.
3. A prominent yards total.
4. The performance level.
5. A population comparison when available, otherwise a level-related line.
6. Seven compact rows with category labels, yards, and tier labels.
7. A streak statement when the streak exceeds one day.
8. Website and social identity.

The rows use category labels rather than the submitted answer names. This is another deliberate limit on spoilers in the share asset. The image is a formatted result card; it is not a screenshot of the complete final page and does not reproduce the interactive shot map.

Font-loading checks run before the canvas is rendered. Long category labels are shortened to fit their available width. The file name includes the match-day number, helping distinguish saved daily results.

One implementation detail is that the date used for the image comes from the current browser date. For an archive edition, the inspected generation code does not derive that date from the historical match-day origin. A historical image could therefore pair an old edition number with the date on which the image is generated. This is a frontend observation to test if historical sharing becomes important.

### Social account

Instagram actions appear in the introduction and results areas. The published account is [@longshotsapp](https://www.instagram.com/longshotsapp/). The frontend includes device-specific attempts to open the Instagram app, with a web destination available as fallback.

The follow action ties the daily game to a repeat-distribution channel. Its purpose is understandable from its placement near tomorrow’s round and the completed report. The operator’s posting schedule and social performance were not verified.

### Website link previews

The homepage supplies Open Graph and Twitter-card metadata. It points to a static **1200 by 630** preview image, includes a description of the premise, and identifies the canonical root address. These are separate from the personalized 1080 by 1920 results image.

The distinction matters: a bare website link receives a generic promotional preview; a generated result image carries that player’s daily outcome.

**Sources:** [Homepage metadata](https://longshots.app/), [sharing implementation in the public frontend](https://longshots.app/assets/index-4ue2XEHJ.js), [published Instagram destination](https://www.instagram.com/longshotsapp/).

## 17 Visual identity and interface components

### Overall visual direction

The site uses an evening stadium setting: dark sky, floodlights, stands, small spectator forms, green turf, pitch markings, and a distant goal. Dark navy panels sit against this environment. Bright lime supplies the primary emphasis.

The aesthetic resembles a stylized football broadcast or arcade interface, while the typography and controls remain contemporary and legible. The football scene is persistent enough to make the product recognizable before a player reads the instructions.

### Brand treatment

The large wordmark uses heavy italic lettering. The first portion is light and the latter portion receives the lime accent. A curved ball-flight motif and football mark appear in the larger brand treatment. A compact square icon supports the header and installed-app identity.

Branding shrinks substantially during active play so the question and pitch can occupy the screen. The full introduction and share image are the main brand-heavy surfaces.

### Color system

The following values come directly from the inspected stylesheet:

| Token role | Color | Use |
| --- | --- | --- |
| Deep background | `#070C16` | Page foundation and dark contrast |
| Primary navy surface | `#0D1626` | Cards and control surfaces |
| Secondary navy | `#121E33` | Supporting surfaces |
| Main text | `#F4F1EA` | Primary reading and key labels |
| Muted text | `#8C97AB` | Metadata, secondary explanations, supporting values |
| Primary lime | `#C6F432` | Main actions, important words, 40-yard tier |
| Gold | `#F2C14E` | Maximum tier and competition accents |
| Red | `#FF4D5E` | Urgent time and unsuccessful outcomes |
| Blue | `#5AB4FF` | 18-yard tier |
| Violet | `#A58CFF` | 55-yard tier |
| Silver | `#D9DEE7` | Six-yard tier and secondary light details |
| Turf | `#1D5F29` | Pitch base |
| Alternate turf | `#22702F` | Pitch striping |

Colors have semantic roles across the game. The same tier color appears in shot progress, shot feedback, the report, answer groups, the shot map, and shared result symbols. This reduces the need to relearn visual meaning on each screen.

### Typography

**Archivo** is the main display and interface family. It supplies substantial, compact headings and the emphatic italic brand style. The delivered assets include several heavy weights and a heavy italic face.

**JetBrains Mono** supports the timer, distances, compact labels, category metadata, and button lettering. Monospaced typography helps the changing clock and numbers feel stable and reinforces the scorekeeping character.

The inspected question heading computed to Archivo at 26 pixels and weight 800 in the original narrow browser layout. Exact size is responsive; the stylesheet uses viewport-dependent sizing for several headline components.

### Buttons and inputs

Primary buttons use the lime background with dark text, generous height, rounded corners, uppercase lettering, and substantial character spacing. A subdued shadow and inner edge create depth. Secondary actions use dark surfaces with thin outlines.

The standard mobile answer field and submission control are approximately 54 pixels high. A main full-width action is generally 56 pixels high. At the desktop play breakpoint, the answer controls increase to about 60 pixels.

The answer input darkens the surface behind the text. Focus adds a lime edge and glow. Buttons and inputs have visible focus treatment. Disabled controls become lower-opacity and lose their active cursor behavior.

### Cards and hierarchy

Cards use rounded corners, subtle outlines, dark gradients, and some backdrop blur. They separate the shot map, detailed report, performance ladder, and Clubhouse content without introducing a new visual language.

Large numbers and heavy headings establish the primary hierarchy. Small uppercase monospaced labels establish context. Muted prose explains details without competing with the score or the question.

### Interface component inventory

| Component | Reused purpose |
| --- | --- |
| Compact brand | Identity in a limited header area |
| Match-day label | Edition reference across game states |
| Sound control | Persistent audio preference |
| Clubhouse icon | Entry to competition, archive, and account |
| Primary button | Start, submit, advance, authenticate, or share |
| Secondary button | Supporting actions without equal visual emphasis |
| Countdown strip | Remaining answer time and urgency |
| Seven progress markers | Round position and completed tier outcomes |
| Tier pill | Reusable label and color for a distance category |
| Card | Group related result or account information |
| Sheet dialog | Explore one question without losing the report |
| Toast | Confirm a copy, save, or explain a transient failure |

This component consistency is a large part of the product’s coherence. A Turkish adaptation would need an equally consistent system even if its branding, palette, and football imagery differ.

**Source:** [Deployed stylesheet](https://longshots.app/assets/index-B-_gce6z.css).

## 18 Stadium animation and sound

### Two football views

The active question uses a perspective pitch, facing a goal. The final report uses a top-down pitch. These views serve different purposes: the first dramatizes an individual answer, while the second summarizes all seven outcomes.

The perspective scene includes goal geometry, keeper positioning, ball movement, and selected defensive or unsuccessful-shot actions. The public frontend constructs this scene with SVG elements and JavaScript animation logic. It is not dependent on a publicly identified video stream or a full external 3D game engine.

### Outcome animations

The animation system has paths for a scored goal, a post hit, a crossbar hit, a wide shot, a high shot, a goalkeeper save, a block, a shot far into the stands, and a slide tackle. The server response category influences which class of presentation is used; some variation is selected locally.

Longer scoring distances affect the visual shot setup and duration. The halfway tier is worth 55 yards numerically, while the perspective placement uses a 57.5 coordinate corresponding to the scene’s halfway geometry. The score and the graphical coordinate should not be mistaken for the same measurement variable.

The ball trajectory is generated from segments with positions, flight peaks, and durations. The keeper moves toward an outcome-dependent position. A tackle introduces a moving defender. These are tailored reactions to an answer result rather than physics controlled by the user.

### Celebration

Ordinary goals and maximum-tier goals have different presentation paths. The maximum tier receives gold-related treatment, a stronger celebration, and a short screen-shake effect in the frontend. A vibration request can reinforce a successful result on compatible devices.

The browser’s support and the user’s device determine whether haptics actually occur. No physical-device haptic or auditory test was performed.

### Sound implementation

The frontend uses the browser’s Web Audio capabilities to synthesize effects. It constructs tones and noise, routes them through audio nodes, and associates sound functions with game events. Pointer or keyboard interaction initializes or resumes audio, reflecting browser requirements around starting sound.

Events include entering play, shooting, goals, unsuccessful outcomes, urgent countdown ticks, progressing through results, and final-score celebration. The timer becomes visually urgent during the final five seconds; the code supports increasingly urgent audio cues as time runs down.

A stored mute preference persists between visits in the same browser. The sound control’s accessible label changes to describe the available action. Sound is therefore an optional layer around the visual and textual result, rather than the only way to understand success.

### Background atmosphere

The surrounding stadium backdrop remains part of the page identity across introduction, Clubhouse, and results. It can be dimmed for play and Clubhouse states to keep the active interface in front. Promotional markings around the pitch reinforce the game’s own identity and social account.

**Source:** [Stadium, animation, and Web Audio implementation in the public frontend](https://longshots.app/assets/index-4ue2XEHJ.js).

## 19 Responsive behavior and accessibility

### Narrow layout

The default content shell has a maximum width of **480 pixels**, with approximately 16-pixel side gutters. Results and Clubhouse remain focused single-column reading surfaces. The mobile introduction stacks branding, premise, instructions, and start action vertically.

The play screen is treated differently from the scrolling report. It occupies the visible viewport, keeps the answer row at the bottom, and lets the pitch consume the remaining height. This preserves immediate access to typing and submission during a timed question.

The code listens to the browser’s visual viewport height and offset. It also uses safe-area insets. These choices are relevant on mobile devices where the onscreen keyboard and browser chrome change the usable height.

### Responsive breakpoints in the stylesheet

| Width or preference | Main behavior |
| --- | --- |
| At or below 400 pixels | Shortens the match-day label |
| At or below 440 pixels | Hides selected brand/date text in introduction and results headers |
| 720 pixels and above | Centers the answer sheet as a rounded dialog rather than a bottom-attached sheet |
| 720–979 pixels | Allows the play shell to widen to about 560 pixels |
| 980 pixels and above | Expands the introduction and gameplay into dedicated desktop layouts |
| Reduced-motion preference | Makes CSS animations almost instantaneous |

At the large-screen breakpoint, the introduction’s instruction list becomes a three-column row. The gameplay shell can expand to 1120 pixels, headings and progress markers grow, and answer controls have more room. The answer reveal can place its explanation beside the continuation button.

The desktop layout was sampled by changing the browser viewport, and its rules were inspected in CSS. It was not exhaustively validated across phones, tablets, desktop browsers, orientations, keyboard combinations, or assistive technologies.

### Accessibility features present

The inspected interface exposes semantic headings, buttons, input labels, a tab group for Clubhouse, descriptive labels for icon controls, and a named graphic for the final shot map. A team sheet is represented as a modal dialog. Its close control receives focus, and the frontend listens for Escape to dismiss it.

Keyboard submission of an answer worked. Explicit focus styling is present. Answer text does not rely on color alone: distances, category names, and written outcome messages accompany colored feedback. Audio can be muted.

The continually changing next-day countdown has live announcement behavior disabled in its container. That can reduce repetitive announcements while a player is reading the report.

### Accessibility questions still requiring testing

The CSS reduced-motion rule does not, by itself, prove that JavaScript-driven requestAnimationFrame motion, Web Audio, haptics, or every celebration respects the same preference. The public code contains several such effects. A full motion-accessibility claim would need direct testing and inspection of each path.

Similarly, setting focus on a dialog close control and handling Escape does not establish a complete keyboard focus trap. Screen-reader announcement of urgent time, outcomes, and dynamic score changes was not tested.

The 25-second recall limit is intrinsic to this game mode and can disadvantage players with reading, typing, motor, or cognitive differences. Whether there is an alternative timing mode was not established in the inspected interface.

Actual-device keyboard overlap, zoom, longer translated text, contrast under animated backgrounds, and Turkish font coverage would need their own checks before an adaptation could claim equivalent usability.

**Sources:** [Live semantic interface](https://longshots.app/), [responsive and focus styles](https://longshots.app/assets/index-B-_gce6z.css), [viewport and dialog logic](https://longshots.app/assets/index-4ue2XEHJ.js).

## 20 Public technical structure

### Browser application

The homepage is a small HTML shell containing an application root, metadata, a JavaScript module, and a stylesheet. The public frontend contains React rendering and component logic. Vite-related asset and service-worker registration markers are present in the delivered HTML.

The body does not contain a conventional server-rendered article explaining the game. This is why a simple text extraction of the root page returned no readable content even though the browser displayed a working application. Browser rendering was necessary to inspect the experience.

The initial downloaded HTML was 2,361 bytes. The inspected JavaScript bundle was 417,508 bytes, and the stylesheet was 48,664 bytes. These are downloaded file byte counts, not compressed transfer sizes, total page weight, or performance measurements.

### Conceptual architecture

```mermaid
flowchart LR
    A[React browser interface] --> B[Round API]
    A --> C[Supabase authentication]
    A --> D[Statistics and leaderboard RPCs]
    A --> E[Browser storage]
    A --> F[SVG and Web Audio]
    A --> G[Canvas result image]
    A --> H[Native share or download]
    C --> I[Account session]
    I --> A
```

This diagram reflects client-visible responsibilities. It does not show the private implementation behind the round service or assert that every backend operation lives in the same deployment.

### Round endpoint

The frontend posts JSON to `/api/round`. It includes an authentication token when a signed-in session is available. The client exposes these actions:

| Action | Client-visible purpose |
| --- | --- |
| `day` | Fetch the edition’s question metadata |
| `start` | Obtain a token for a particular question |
| `shoot` | Submit typed text against that question token |
| `reveal` | Retrieve answer-group information for the finished question |
| `finish` | Submit the completed round and associated result receipts |
| `keepers` | Retrieve protected maximum-tier information for an older edition |
| `archive` | Fetch the list of historical editions |

The browser starts the question request when the local question begins. Accepted results include a receipt that is carried into the round-completion submission. This indicates that the client is designed to carry server-issued evidence of successful answers, rather than merely posting a total number typed by the browser.

It does not prove that receipts are cryptographically protected, perfectly enforced, or sufficient to prevent cheating. Those are server implementation questions, and no security testing was performed.

### Supabase usage visible in the frontend

The application uses Supabase for passwordless authentication and public client calls involving profiles, play history, leaderboards, answer counts, population comparisons, guest-round association, and messages.

Observed frontend names include `profiles` and `plays` for data access and RPC names such as `daily_boot`, `answer_counts`, `day_rank`, `claim_rounds`, `my_messages`, and `message_seen`. These identify client dependencies; they do not reveal the complete database schema, policies, indexes, or privileged server implementation.

No private credentials are needed to describe these responsibilities. Public frontend configuration should not be confused with permission to inspect private account data, and none was used for that purpose here.

### Server authority and client authority

| Responsibility | Visible owner |
| --- | --- |
| Render screens and controls | Browser |
| Display local countdown | Browser |
| Identify answer text and return canonical result | Round service |
| Return scoring tier | Round service |
| Animate ball and visual reactions | Browser |
| Convert returned tiers into displayed yards | Browser |
| Save local progress and mute choice | Browser |
| Provide email authentication | Supabase authentication |
| Provide ranked tables and aggregate counts | Backend RPCs |
| Generate personalized share image | Browser canvas |

This division is more useful than trying to infer an entire private repository from a minified bundle. It identifies the public product’s necessary functions without pretending to know internal infrastructure that was not exposed.

### Progressive web app configuration

The HTML links a web app manifest and registers a service worker. The manifest specifies a short app name, standalone display, portrait orientation, a root start URL and scope, dark background/theme colors, and 192- and 512-pixel icons including a maskable variant. Apple mobile web app metadata is also present.

These are clear signals of an installation-oriented mobile web experience. They do not demonstrate that the complete game works offline. Answer validation, statistics, archive access, and account operations depend on network services in the inspected client.

No native iOS or Android app listing was verified. The website’s manifest is not evidence that a separate app-store binary exists.

### Analytics signal

The delivered JavaScript contains Vercel Web Analytics integration code. Its presence identifies an intended analytics capability. Whether every analytics request succeeded, exactly what events the operator reviews, and where all services are hosted were not established.

**Sources:** [Homepage HTML](https://longshots.app/), [frontend bundle](https://longshots.app/assets/index-4ue2XEHJ.js), [web app manifest](https://longshots.app/manifest.webmanifest).

## 21 Persistence and client data concepts

### Stored browser state

The frontend uses local storage for several product concepts. The names below describe storage categories; no values from a real user account were read.

| Stored concept | Purpose |
| --- | --- |
| Anonymous player identifier | Recognize a guest browser across visits and support associating rounds with a later account |
| Results by match day | Restore completed questions and final outcomes |
| Revealed answer sheets by match day | Reopen post-game answer information |
| Archive flags | Distinguish historical practice from ordinary daily participation |
| Submission markers | Avoid repeatedly submitting the same completed round through the normal client path |
| Mute preference | Retain sound choice |
| Authentication session | Keep the signed-in experience available across visits |

This is more than a stateless daily page. Guest use has continuity within a browser even without account creation.

### Local result shape

The public code’s result concept includes a question identifier, returned tier when successful, number of attempts, accepted answer when available, optional keeper information, and an optional server-issued receipt. The final total is derived from these question outcomes.

Question metadata separately carries an identifier, full prompt, and short category label. Reveal information groups canonical answer names by tier and can mark maximum-tier information as protected.

The split supports multiple views of the same play: the live question needs a full prompt, the report needs a short label and accepted answer, the share card needs compact category and score information, and the answer sheet needs the complete disclosed pool.

### Reload behavior

After finishing the inspected round, a browser reload returned to the completed report and retained the 162-yard result. This directly verifies completed-round persistence in that browser.

Immediately after reload, the frontend can show stored results before fresh question metadata finishes loading. In that brief state, internal category identifiers can appear in place of human-readable short labels. The source has a fallback for this case. It should be understood as a loading presentation, not evidence that the final category names were lost.

Partial question results are saved when a question reaches its reveal stage. The next in-progress question is reconstructed from the stored result count. Continuous preservation of an unfinished question’s exact remaining seconds across reloads was not tested.

### Sync behavior

Account sign-in can bring remotely stored rounds into local history. Archive flags are preserved when those remote records are mapped. The client then notifies the interface that its history changed so the visible state can update.

The presence of local state and remote state introduces conflict cases: a partially played day on one device, a completed day on another, browser storage deletion, failed completion upload, or signing in after a guest round. The observed source reveals intended handling for some of these cases, but a complete sync reliability claim would require targeted account testing.

### Limits of guest identity

A browser-generated identifier is useful for continuity but does not by itself prove that each browser belongs to a unique person. The visible client mechanisms are insufficient to establish strong one-person-one-entry enforcement. Any such enforcement would depend on server policy beyond what was inspected.

## 22 Reliability and operational dependencies

### Loading and retry design

The product includes themed loading states for questions, archive entries, and leaderboards. The initial daily-content failure has a retry action. Submission errors use a connection-related hint rather than permanently recording the answer as wrong.

The round API wrapper performs limited retries for eligible failures and avoids retrying ordinary client-error responses in the same way as transient server errors. This is evidence of basic resilience handling, not a measured uptime guarantee.

Statistics are allowed to fail quietly: answer-frequency and rank requests can return no result without stopping the core interface. Their optional rendering prevents every statistics outage from becoming a completely blank game.

### Timing and latency

The browser sets its local question deadline when it starts the question and also requests a server token. A slow network can consume part of the player’s available local answering time. The backend can separately classify a submission as late.

How much timing tolerance exists, which clock is authoritative for the final acceptance boundary, and how requests near zero seconds are resolved remain server-side questions. The report should therefore not promise an exact 25.000-second server acceptance interval.

### Completion upload

At full time, the client attempts to submit the round before fetching the population comparison. It carries question results, attempt counts, available receipts, an anonymous player identifier, and a coarse device classification based on pointer characteristics.

The local completion marker is intended to avoid duplicate submissions. Failure handling in the client means that a visible local report and a successfully recorded backend round are related but distinct states. The backend’s deduplication and eventual-recovery guarantees were not inspected.

### Editorial operations

A functioning daily release requires more than publishing seven prompt strings. The observed behavior implies a continuing need to maintain:

1. Valid answer pools and canonical names.
2. Accepted aliases and ambiguous-name treatment.
3. A defensible tier assignment for each answer.
4. A special maximum-tier policy.
5. Eligibility notes and time cutoffs.
6. Short labels for reports and shared images.
7. Historical content that remains consistent with its original edition.
8. A release calendar that keeps daily content available.

These are inferred operational requirements from the product, not a claim about the original team’s staffing or private editorial tools.

### Quality of football data

Because players have a strong interest in the subject, a rejected legitimate answer or a disputed answer pool can undermine the entire round. The detailed exceptions in the observed questions show that the original product already faces these editorial boundary problems.

The frontend does not establish which sports databases, websites, manual researchers, or automated processes supply the question data. An adaptation should not assume it can inherit a reliable dataset merely by reproducing the screens.

### Support and moderation

Nickname moderation and account-message capability are visible in the frontend. A public bug-report, answer-appeal, or general support workflow did not appear in the inspected play and Clubhouse screens. Whether the operator handles those requests through social channels or elsewhere is unknown.

## 23 Product strengths and tradeoffs

### Strengths supported by the observed design

**An immediately explainable goal.** Correct but less obvious answers earn longer goals. The connection between knowledge depth and football distance is memorable and easy to demonstrate.

**A low-friction first session.** Guest play reaches the full result without requiring email or a nickname. The account benefits become relevant after the player has experienced the product.

**A meaningful risk decision.** A safe answer can be submitted quickly, while searching for a better answer risks using the clock. The product creates strategy through recall and confidence rather than complicated controls.

**Several forms of feedback.** The player receives an individual goal animation, cumulative yards, a performance band, a shot map, a population comparison, and a named competition table. These views explain different aspects of achievement.

**Useful post-game depth.** Team sheets let the player inspect the answer space, learn, and debate choices after the short session has ended.

**Sharing that preserves the challenge.** The compact text and category-based image describe performance while withholding the actual submitted names.

**A coherent visual system.** Football terminology, pitch views, color semantics, typography, and sound all reinforce the same premise.

### Tradeoffs and tensions

**The rarity promise is broader than the visible scoring explanation.** Live percentages can diverge sharply from distance categories. A knowledgeable player may reasonably wonder why a popular answer is still a long-distance goal. The application does not explain that distinction prominently in the inspected onboarding.

**Input tolerance carries substantial responsibility.** Free text is satisfying because it tests recall, but it requires robust alias and ambiguity handling. A player has limited time to recover from a mismatch between their intended answer and the system’s recognition.

**Timed typing is not equally easy for everyone.** Device keyboards, connection speed, reading speed, and unfamiliar spelling can influence the experience. Those factors are especially relevant when introducing another language.

**A short daily session limits content consumption.** Daily scarcity supports habit formation but leaves an enthusiastic guest with no normal second fresh round that day. The archive provides an additional path after sign-in.

**Shared challenge creates spoiler pressure.** Revealing ordinary answer sheets at full time supports learning but can help someone preparing another attempt elsewhere. Protecting maximum-tier answers reduces one part of this tension without eliminating it.

**Competitive credibility depends on unseen enforcement.** The interface supplies a leaderboard and receipt-bearing results, but public frontend inspection cannot establish strong anti-cheat guarantees or the legitimacy of every displayed high score.

**Editorial work grows with ambition.** Seven broad, carefully bounded answer sets each day require sustained football-data maintenance. The most difficult work may be validating content and resolving edge cases rather than drawing the pitch.

### What can be said about monetization and popularity

No purchase flow, subscription offer, paywall for ordinary current-day play, or visible third-party advertising placement was encountered in the inspected screens. The archive was account-gated, not visibly payment-gated. This does not establish the operator’s entire business model or future plans.

The site reported substantial daily populations and exposed a populated leaderboard. Those observations establish the presence of social comparison in the product. They do not independently establish unique active users, revenue, user growth, acquisition cost, or retention.

## 24 Questions for a Turkish adaptation

This section records decisions raised by the original product. It does not choose a name, copy the original branding, define the Turkish edition’s scope, or begin implementation.

### Football subject matter

The first decision is whether the adaptation means the same international football material in Turkish, a game primarily about Turkish football, or a deliberate mixture. Those options imply different answer pools, sources, audience knowledge, and difficulty expectations.

Turkish football content also requires precise historical boundaries. Competition renaming, club name changes, old league structures, predecessor competitions, caretaker appointments, and disputed interpretations can affect eligibility. Every question needs a clear intended set before scoring can feel fair.

### Scoring policy

The observed original assigns fixed distance categories while separately showing daily answer frequencies. A Turkish version needs an explicit policy for tier assignment: editorial judgment, a historical baseline, live population data, or another declared process.

Those policies create different incentives. With curated categories, a target can stay valuable even after many players discover it. With live rarity, the value of an answer can change with participation, and the system must decide when scores freeze and how early and late players compare.

The original’s behavior should be understood before selecting one of these approaches. Neither policy should be treated as an accidental technical detail.

### Language and recognition

Turkish input creates concrete normalization questions, especially the relationship among `I`, `İ`, `ı`, and `i`. Names may also be entered with or without Turkish diacritics, accents from other languages, common abbreviations, or familiar club short names.

Examples for a future recognition policy to address include Fenerbahçe/Fenerbahce, Beşiktaş/Besiktas, and Başakşehir/Basaksehir. These are examples of decisions for the adaptation, not tests of the original site’s current matcher.

Nickname validation also needs a separate decision. The original client’s ASCII rule should not silently prevent users from using ordinary Turkish letters.

### Terminology and measurement

The original uses yards, British performance labels, and English football expressions. A Turkish edition must decide whether to retain the original numerical distances or express goal distance in meters, whether distances are literal or stylized, and how the labels should sound in Turkish.

Changing units affects more than a suffix. It can change score totals, category names, performance thresholds, pitch coordinates, share-image text, player expectations, and comparisons. A consistent policy is necessary before visual and scoring details are finalized.

### Daily boundary

A Turkey-focused audience may expect a Europe/Istanbul midnight refresh. Retaining the original UTC boundary would currently mean a 03:00 local refresh. The edition identifier, displayed date, countdown, leaderboard eligibility, archive transitions, and streak calculation all need to agree on the chosen boundary.

The original’s separate use of local date formatting and fixed UTC edition arithmetic is an implementation detail worth making explicit rather than reproducing automatically.

### Distribution and identity

The original strongly supports group-chat text and portrait social images. A Turkish edition should decide which sharing destinations matter most, what language the result card uses, and which information can be revealed without spoiling the day’s challenge.

Its own name, wordmark, art direction, copy, sound identity, and content should be treated as design decisions. The reference analysis describes observable mechanics and implementation responsibilities; it is not a grant to reuse the original’s assets or proprietary content.

### Account and archive scope

An initial version could make different choices about optional email sign-in, public nicknames, a daily top table, historical play, and cross-device records. The original demonstrates how those features connect, but their presence does not make every feature mandatory for the first Turkish release.

Before scoping development, the useful discussion is which part of the experience must feel complete at launch and what ongoing question-production process can reliably support it.

## 25 Verification matrix and remaining unknowns

### Behavior verification

| Feature or claim | Evidence status | Practical limit |
| --- | --- | --- |
| Guest current-day play | Directly tested | One edition in one browser session |
| Seven questions with 25-second local clocks | Directly observed and frontend confirmed | Server acceptance tolerance not measured |
| Free-text answers | Directly tested | No exhaustive alias or language test |
| Button and Enter-key submission | Directly tested | Other input devices not tested |
| Another attempt after a wrong submission | Directly tested | Backend attempt-rate limits unknown |
| Successful answer after two mistakes | Directly tested | No general claim about all backend scoring policies |
| Lowercase surname accepted | Directly tested for Kuyt | Not universal surname support |
| Accent omitted and canonical name returned | Directly tested for Aílton | Not universal accent support |
| Blank answer times out for zero yards | Directly tested | Submission exactly at zero not tested |
| Five scoring distances | Frontend confirmed; three successful tiers tested | Server tier-assignment method unknown |
| 700-yard maximum | Frontend confirmed | Leaderboard score authenticity not audited |
| Performance thresholds | Live report and frontend confirmed | Labels may change in later deployments |
| Current selection share differs from tier | Directly observed within one question | Source of tier assignments unknown |
| Full-time report and shot map | Directly observed | No exhaustive visual testing |
| Team-sheet grouping and protected keeper tier | Directly observed | Later-day reveal not exercised live |
| Population comparison | Directly observed and frontend confirmed | Population definition and tie rules unknown |
| Public Golden Boot viewing | Directly observed | Eligibility enforcement and ranking SQL unknown |
| Archive list and guest restriction | Directly observed | Signed-in historical gameplay not tested |
| Email code flow | Initial form observed; later flow frontend confirmed | No email delivery or verification test |
| Nickname validation | Frontend confirmed | Backend policy only partly inferable from handled errors |
| Cross-device history | Frontend confirmed | No multi-device account test |
| Completed-round persistence after reload | Directly tested | Storage clearing and partial-question reload not tested |
| Image sharing and fallback | Frontend confirmed | No native share or download action exercised |
| Text sharing and fallback | Frontend confirmed | No clipboard or native share action exercised |
| Streak and next-day countdown | Directly observed and frontend confirmed | Midnight rollover not observed live |
| UTC-based day arithmetic | Frontend confirmed | Summer copy discrepancy not observed at runtime |
| Responsive layouts | CSS inspected and desktop state sampled | No full device/browser matrix |
| Web Audio, haptics, special celebrations | Frontend confirmed | No auditory or physical-device verification |
| PWA manifest and registration | Public HTML and manifest confirmed | Installation and offline operation untested |

### Important unresolved questions

1. **How are answer tiers assigned?** The frontend receives them, but the assignment process is not public in the inspected material.
2. **How is the maximum-tier answer selected?** The UI protects it for the current day; the editorial selection rule is unknown.
3. **What does the matcher accept?** Particular aliases worked, but typo thresholds, transliteration, nicknames, and ambiguous names require server knowledge or further controlled testing.
4. **What football sources define eligibility?** No authoritative question-source catalog was identified in the inspected interface.
5. **How are population statistics defined?** The backend returns counts, but unique-person, browser, completion, and tie semantics are not established.
6. **How is daily leaderboard eligibility enforced?** The UI describes an on-time rule; the underlying server protections were not reviewed.
7. **What happens in sync conflicts?** The frontend has history-merging behavior, but competing partial and complete histories were not tested.
8. **What is the operational release process?** Scheduling, editorial review, correction policy, and data tooling remain private.
9. **How complete is accessibility support?** Several useful features are present, but timing, motion, focus management, and assistive technology behavior need deeper testing.
10. **What are the full privacy, support, and business arrangements?** They cannot be inferred from the observed sign-in copy, analytics marker, and absence of payment controls alone.

These questions identify the boundary between a detailed public-product analysis and access to the original operator’s private implementation.

## 26 Sources and evidence index

### Primary sources

| Source | Address | Use in this analysis |
| --- | --- | --- |
| Live application and homepage HTML | [longshots.app](https://longshots.app/) | Browser-observed screens, gameplay, report, team sheets, Clubhouse, metadata |
| Deployed JavaScript | [index-4ue2XEHJ.js](https://longshots.app/assets/index-4ue2XEHJ.js) | Score constants, thresholds, interaction states, API responsibilities, account flow, storage, sharing, timers, graphics, sound |
| Deployed stylesheet | [index-B-_gce6z.css](https://longshots.app/assets/index-B-_gce6z.css) | Palette, fonts, sizing, layout, breakpoints, focus and reduced-motion rules |
| Web app manifest | [manifest.webmanifest](https://longshots.app/manifest.webmanifest) | Installed-web-app configuration and icon declarations |
| Published social destination | [Instagram account](https://www.instagram.com/longshotsapp/) | Destination linked by the application; account content and audience were not audited |

### Local supporting record

The companion `research/longshots_evidence_index.json` records the exact primary-asset URLs, downloaded sizes, SHA-256 hashes, observed round results, and the principal behavioral checks. It is an index of the evidence, not a copy of the original application source code.

### Scope completed

The reference covers the visible current-day product, a full guest session, public post-game exploration, account and archive entry points, and the client implementation delivered to every browser. It is sufficient to begin a grounded discussion of the Turkish version’s audience, rules, content, terminology, and scope. Private backend behavior remains qualified where the public evidence does not establish it.
