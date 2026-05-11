-- Gate Astra: SQLite → PostgreSQL Data Migration
-- Generated: 2026-04-09T05:19:16.069Z
-- Source: prisma/dev.db
--
-- Instructions:
--   1. Set up PostgreSQL and update .env with the DATABASE_URL
--   2. Change prisma/schema.prisma provider to "postgresql"
--   3. Run: npx prisma db push
--   4. Run this SQL against your PostgreSQL database:
--      psql -U gate_user -d gate_astra -f scripts/pg_import.sql
--   OR use the migrate.js script instead (preferred)

BEGIN;

-- User (3 rows)
INSERT INTO "User" ("id", "name", "email", "password", "role", "createdAt") VALUES ('cmn5ny8680000skq7gyyclhj0', 'Demo User', 'demo@gateastra.com', '$2a$12$UIX3zBdposGynb5QHo3Pqurkz2UUY5EMPbRYG6GrrscAqU56Z.bpe', 'USER', 1774420162785) ON CONFLICT DO NOTHING;
INSERT INTO "User" ("id", "name", "email", "password", "role", "createdAt") VALUES ('cmn8j55up00002fttjp0qsg1z', 'Shubham Kumar Dubey', 'happytohelp.13055@gmail.com', '$2a$12$hE9V2Up.PJl08cJvG3U3ZethicXz5KXPfZz4hSFIaJOAAT8gms4ou', 'USER', 1774593486812) ON CONFLICT DO NOTHING;
INSERT INTO "User" ("id", "name", "email", "password", "role", "createdAt") VALUES ('cmn8wr6240000emyiyi5eexf4', 'shivam', 'shivam123@gmail.com', '$2a$12$.51/7/ozMHZK/9AsUAsd6u9C.GjC4hfGopyZTl1BHQXuFa3uRzQhy', 'USER', 1774616348524) ON CONFLICT DO NOTHING;

-- Branch (6 rows)
INSERT INTO "Branch" ("id", "name", "code") VALUES (1, 'Electronics & Communication', 'EC') ON CONFLICT DO NOTHING;
INSERT INTO "Branch" ("id", "name", "code") VALUES (2, 'Instrumentation Engineering', 'IN') ON CONFLICT DO NOTHING;
INSERT INTO "Branch" ("id", "name", "code") VALUES (3, 'Computer Science & IT', 'CS') ON CONFLICT DO NOTHING;
INSERT INTO "Branch" ("id", "name", "code") VALUES (4, 'Civil Engineering', 'CE') ON CONFLICT DO NOTHING;
INSERT INTO "Branch" ("id", "name", "code") VALUES (5, 'Electrical Engineering', 'EE') ON CONFLICT DO NOTHING;
INSERT INTO "Branch" ("id", "name", "code") VALUES (6, 'Mechanical Engineering', 'ME') ON CONFLICT DO NOTHING;

-- Subject (31 rows)
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (11, 'General Aptitude', 'GA', NULL, TRUE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (14, 'Signals & Systems', 'SS', 1, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (15, 'Electromagnetic Theory', 'EMT', 1, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (16, 'Electronic Devices & Circuits', 'EDC', 1, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (17, 'Control Systems', 'CTRL', 1, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (20, 'Digital Circuits', 'DC', 1, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (21, 'Power Systems', 'PS', 5, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (22, 'Electric Machines', 'EM', 5, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (23, 'Power Electronics', 'PE', 5, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (24, 'Network Analysis', 'NAEE', 5, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (25, 'Control Systems', 'CTEE', 5, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (26, 'Strength of Materials', 'SOM', 6, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (27, 'Heat Transfer', 'HT', 6, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (28, 'Machine Design', 'MD', 6, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (29, 'Thermodynamics', 'TD', 6, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (30, 'Fluid Mechanics', 'FM', 6, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (31, 'Structural Analysis', 'SA', 4, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (32, 'Water Resources', 'WR', 4, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (33, 'Environmental Engineering', 'ENV', 4, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (34, 'Geotechnical Engineering', 'GT', 4, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (35, 'Transportation Engineering', 'TE', 4, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (36, 'Digital Logic', 'DL', 3, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (37, 'Compiler Design', 'CD', 3, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (38, 'Programming and Data Structures', 'PDS', 3, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (39, 'Engineering Mathematics', 'EMATH', 3, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (41, 'Computer Organization And Architecture', 'COA', 3, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (42, 'Algorithms', 'ALGO', 3, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (43, 'Theory Of Computation', 'TOC', 3, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (44, 'Operating System', 'OS', 3, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (45, 'Databases', 'DBMS', 3, FALSE) ON CONFLICT DO NOTHING;
INSERT INTO "Subject" ("id", "name", "code", "branchId", "isCommon") VALUES (46, 'Computer Networks', 'CN', 3, FALSE) ON CONFLICT DO NOTHING;

-- Question (107 rows)
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (55, 11, 2026, 'MCQ', 1, 0.33, 'The antonym of the word protagonist is ________.', NULL, 'agnostic', NULL, 'antagonist', NULL, 'arsonist', NULL, 'anarchist', NULL, 'B', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (56, 11, 2026, 'MCQ', 1, 0.33, 'The figure shows two 4-tile patterns.

Either one or both of the patterns can be used any number of times and in any
orientation to construct a new pattern. Which one of the options below cannot be
constructed by using only these two 4-tile patterns assuming there are no overlaps
among them?
', 'https://drive.google.com/file/d/1Qv5z0h_PHQW0p0Gv79YU0j691JNZmqXH/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1c5dDeXTVpDHLbywPeDLvavbPy2Wid99r/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1CzIpr4WS8nqvvKEmkVjAb09PDMn7iPkf/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1TBRYV_kfMhg6vw9MhrtfEL0FjhZr14Nc/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/11Yb_4f4a_j2w28j_Dqr1GnD5KaMldNd3/view?usp=drive_link', 'C', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (57, 11, 2026, 'MCQ', 1, 0.33, 'Consider a knock-out women’s badminton singles tournament where there are no
ties. The loser in each game is eliminated from the tournament. Every player
plays until she is defeated or remains the last undefeated player. The last
undefeated player is declared the winner of the tournament. If there are 64 players
in the beginning of the tournament, how many games should be played in total to
declare the winner of the tournament?', NULL, '127', NULL, '64', NULL, '63', NULL, '32', NULL, 'C', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (58, 11, 2026, 'MCQ', 1, 0.33, 'A student needs to enroll for a minimum of 60 credits. A student cannot enroll for
more than 70 credits. The credits are divided amongst project and three distinct
sets of courses namely, core courses, specialization courses, and elective courses.
It is compulsory for a student to enroll for exactly 15 credits of core courses and
exactly 20 credits of project. In addition, a student has to enroll for a minimum of
10 credits of specialization courses. The maximum credits of elective courses that
a student can enroll for is ______
', NULL, '10', NULL, '15', NULL, '20', NULL, '25', NULL, 'D', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (59, 11, 2026, 'MCQ', 1, 0.33, '‘When the teacher is in the room, all students stand silently.’
If the above statement is true, which one of the following statements is not
necessarily true? ', NULL, 'If any student is not standing silently, then the teacher is not in the room. ', NULL, 'When the teacher is in the room, all students are silent.', NULL, 'If all students are standing, then the teacher is in the room.', NULL, 'When the teacher is in the room, all students are standing.', NULL, 'C', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (60, 11, 2026, 'MCQ', 2, 0.67, 'Combinatorics deals with problems involving counting. For example, “How many
distinct arrangements of N distinct objects in M spaces on a circle are possible?”
is a typical problem in combinatorics. This kind of counting is sometimes used in
the modeling of several physical phenomena. Often, in such models, the different
combinatorial possibilities are assigned probability values. Assigning probabilities
enables the computation of the average values of physical quantities.
Consider the following statements:
P: Combinatorics is always invoked in the modeling of physical phenomena.
Q: Modeling some physical phenomena involves assigning probabilities to
combinatorial possibilities in order to compute average values of physical
quantities.
Based on the passage above, what can be inferred about statements P and Q?
', NULL, 'P is False and Q is False', NULL, 'P is False and Q is True', NULL, 'P is True and Q is False', NULL, 'P is True and Q is True', NULL, 'B', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (61, 11, 2026, 'MCQ', 2, 0.67, 'In Panel I of the figure below, the front view and top view of a structure are
shown. Which one of the 3D structures shown in Panel II possesses the views
shown in Panel I? 
', 'https://drive.google.com/file/d/198SByr9rCD4PoFS7KdI-0HgnRUloHSMk/view?usp=drive_link', '(i)', NULL, '(ii)', NULL, '(iii)', NULL, '(iv)', NULL, 'D', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (62, 11, 2026, 'MCQ', 2, 0.67, ' ', 'https://drive.google.com/file/d/1a14wFODKnw4sUeS96DAx-RwY3JTlJBpn/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/18_8-PvzUus3F9Ny364TDCfv7XfvQl0zs/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1kt10Or5bZbTsG5JEz4eLx_W9_EzY3BT7/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1K2AReSoBAxd4EOvaGux0MUKSiy79HTIw/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1sfHsnMQP64CRFQdNpd5HQ5qe13qIGR5c/view?usp=drive_link', 'A', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (63, 11, 2026, 'MCQ', 2, 0.67, 'In the 2020 summer Olympics’ Javelin throw finals, Neeraj Chopra exhibited a
spectacular performance to win the gold medal. The silver medal was won by
Jakub Vadlejch and the bronze medal was won by Vitezlav Vesely. There were
six rounds of throws with each athlete having one throw per round. The best of
all the throws of each athlete is considered for the medal. Following were the
observations about the throws:
i. The first and second rounds were dominated by Neeraj Chopra with a gold
medal performance in his second throw, while the other two athletes did
not have any medal winning throws in these rounds.
ii. The throws in the last round by both Jakub Vadlejch and Vitezlav Vesely
were fouls and were not considered for scoring.
iii. After four rounds, Vitezlav Vesely was in the second position and could
not improve upon his best throw in the succeeding rounds.
iv. In the fourth round, the throw by Jakub Vadlejch was the best in that
round.
In which round did Vitezlav Vesely have his best throw?
', NULL, 'Third', NULL, 'Fourth', NULL, 'Fifth', NULL, 'Sixth', NULL, 'A', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (64, 11, 2026, 'MCQ', 2, 0.67, 'An unbiased six-faced dice whose faces are marked with numbers 1, 2, 3, 4, 5,
and 6 is rolled twice in succession and the number on the top face is recorded
each time. The probability that the number appearing in the second roll is an
integer multiple of the number appearing in the first roll is __________
', NULL, '1 / 6', NULL, '5 / 18', NULL, '7 / 18', NULL, '5 / 6', NULL, 'C', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (65, 39, 2026, 'MCQ', 1, 0.33, 'An urn contains one red ball and one blue ball. At each step, a ball is picked
uniformly at random from the urn, and this ball together with another ball of the
same color is put back in the urn. The probability that there are equal number of red
and blue balls after two steps is ', NULL, '1 / 4', NULL, '1 / 3', NULL, '1 / 2', NULL, '2 / 3 ', NULL, 'B', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (66, 39, 2026, 'MCQ', 1, 0.33, 'Consider 4 × 4 matrices with their elements from {𝟎, 𝟏}. The number of such
matrices with even number of 𝟏s in every row and every column is', NULL, '512', NULL, '1025', NULL, '1023', NULL, '255', NULL, 'A', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (67, 39, 2026, 'MCQ', 1, 0.33, 'For 𝑛 > 1, the maximum multiplicity of any eigenvalue of an 𝑛 × 𝑛 matrix with
elements from ℝ is ________', NULL, 'n', NULL, 'n - 1', NULL, '1', NULL, 'n + 1', NULL, 'A', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (68, 41, 2026, 'MCQ', 1, 0.33, 'Match each addressing mode in List I with a data element or an element of a data
structure (in a high-level language) in List II:
', 'https://drive.google.com/file/d/1i3leZG4IvXavFSte_etIHENvLZaP87IS/view?usp=drive_link', 'P–4, Q–3, R–1, S–2', NULL, 'P–4, Q–2, R–1, S–3', NULL, 'P–1, Q–4, R–3, S–2 ', NULL, 'P–2, Q–3, R–1, S–4', NULL, 'B', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (69, 41, 2026, 'MCQ', 1, 0.33, 'Consider a processor P whose instruction set architecture is the load-store
architecture. The instruction format is such that the first operand of any instruction
is the destination operand.
Which one of the following sequences of instructions corresponds to the high-level
language statement Z = X + Y ?
Note: X, Y, and Z are memory operands. R0, R1, and R2 are registers.', NULL, 'ADD Z, X, Y', NULL, 'LOAD R0, X
ADD Z, R0, Y
', NULL, 'ADD R0, X, Y
STORE Z, R0', NULL, 'LOAD R0, X
LOAD R1, Y
ADD R2, R0, R1
STORE Z, R2', NULL, 'D', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (70, 41, 2026, 'MCQ', 1, 0.33, 'Which one of the following dependencies among the register operands of different
instructions can cause a data hazard in a pipelined processor?', NULL, 'Read-after-read', NULL, 'Read-after-write', NULL, 'Write-after-read', NULL, 'Write-after-write', NULL, 'B', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (71, 42, 2026, 'MCQ', 1, 0.33, 'Consider the following recurrence relations:

', 'https://drive.google.com/file/d/1aTwaTLE_KAn8KlweecB38GfB1pczczp1/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/12OP7Y_PLO1Xf-uXN7nCYEn0NMea_zt47/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1o0K77At5ozCdVkwa1XqwqzVkScflMd3r/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1Kp-bJ8YCNREJDW8JNUx9j83HyPI9DuW6/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1cJbuT0jK2gN9iYjj7DsV4OPnkZTF-YCP/view?usp=drive_link', 'A', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (72, 46, 2026, 'MCQ', 1, 0.33, 'With respect to a TCP connection between a client and a server, which one of the
following statements is true?', NULL, 'The client and server use a two-way handshake mechanism before the start of data
transmission', NULL, 'The server cannot initiate closing of the connection before the client initiates
closing of the connection', NULL, 'The TCP connection is half-duplex', NULL, 'The client and server can initiate closing of the connection at the same time
', NULL, 'D', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (73, 46, 2026, 'MSQ', 1, 0, 'Which of the following statements is/are true with respect to the interaction of a
web browser with a web server using HTTP 1.1? ', NULL, 'HTTP 1.1 facilitates downloading multiple objects of the same webpage over the
same TCP connection, if the objects are stored in the same server', NULL, 'HTTP 1.1 facilitates downloading multiple objects of the same webpage over the
same TCP connection, even if they are stored in different servers', NULL, 'HTTP 1.1 facilitates sending a request for downloading one object without waiting
for a previously requested object to be downloaded completely', NULL, 'HTTP 1.1 facilitates downloading multiple webpages on the same server to be
downloaded over a single TCP connection
', NULL, NULL, 'A,C,D', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (74, 39, 2026, 'MSQ', 1, 0, ' ', 'https://drive.google.com/file/d/19L3PkbyuGj8D_wKMT-qPTy_os_ZKucb2/view?usp=drive_link', 'Determinant of 𝑀 is 1', NULL, 'Determinant of 𝑀 is 0', NULL, 'Rank of 𝑀 is 1', NULL, 'There are at least two non-zero vectors in the null space of M', NULL, NULL, 'B,D', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (75, 36, 2026, 'MSQ', 1, 0, 'Consider the following Boolean expression of a function F :
', 'https://drive.google.com/file/d/15VUSZ_-119c2EWa3RN88MgLn8TTS3Vhv/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/13AVyAK-wKbhw3MvW9Ce-tN7WaQocTz-S/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1a90EMr2yLkPfADtq80n2pgTbl2VRIw9g/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1pqdXXnsAHaViN8zNaZAnR2lNxNNy4ykj/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1szlk1EFEAMEFDFhACcZrJn_Am0XDPAtC/view?usp=drive_link', NULL, 'A,C', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (76, 41, 2026, 'MSQ', 1, 0, 'Consider the 8-bit signed integers 𝑋, 𝑌 and 𝑍 represented using the sign-magnitude
form. The binary representations of 𝑋 and 𝑌 are as follows:
𝑋: 10110100 𝑌: 01001100
Which of the following operations to compute 𝑍 result(s) in an arithmetic
overflow?', NULL, 'Z = X + Y', NULL, 'Z = X - Y', NULL, 'Z = - X + Y', NULL, 'Z = - X - Y', NULL, NULL, 'B,D', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (77, 38, 2026, 'MSQ', 1, 0, 'Let 𝑛 be an odd number greater than 100. Consider a binary minheap with
𝑛 elements stored in an array 𝑃 whose index starts from 1.
Which of the following indices of 𝑃 do/does NOT correspond to any leaf node of
the minheap?', NULL, '( n + 1 ) / 2', NULL, '( n - 1 ) / 2', NULL, '( n - 3 ) / 2', NULL, 'n', NULL, NULL, 'B,C', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (78, 38, 2026, 'MSQ', 1, 0, 'Consider a hash table 𝑃[0, 1, … , 10] that is initially empty. The hash table is
maintained using open addressing with linear probing. The hash function used is
ℎ(𝑥) = (𝑥 + 7) mod 11.
Consider the following sequence of insertions performed on 𝑃:
1, 13, 22, 15, 11, 24
Which of the following positions in the hash table is/are empty after these insertions
are performed?', NULL, '0', NULL, '10', NULL, '2', NULL, '1', NULL, NULL, 'C', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (79, 43, 2026, 'MSQ', 1, 0, 'Consider the following grammar where 𝑆 is the start symbol, and 𝑎 and 𝑏 are
terminal symbols.
𝑆 → 𝑎𝑆𝑏𝑆 ∣ 𝑏𝑆 ∣ ϵ
Which of the following statements is/are true?
', NULL, 'The grammar is ambiguous', NULL, 'The string 𝑎𝑏𝑏 has two distinct derivations in this grammar', NULL, 'The string 𝑎𝑏𝑎𝑏 has only one rightmost derivation', NULL, 'The language generated by the grammar is undecidable
', NULL, NULL, 'A,B,C', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (80, 43, 2026, 'MSQ', 1, 0, 'Let M be a nondeterministic finite automaton (NFA) with 6 states over a finite
alphabet.
Which of the following options CANNOT be the number of states in the minimal
deterministic finite automaton (DFA) that is equivalent to 𝑀 ?
', NULL, '32', NULL, '65', NULL, '1', NULL, '128', NULL, NULL, 'B,D', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (81, 38, 2026, 'MSQ', 1, 0, 'Consider the following C statements: 

char *str1 = "Hello;         /* Statement S1 */
char *str2 = "Hello;";     /* Statement S2 */
int *str3 = "Hello";         /* Statement S3 */

Which of the following options is/are correct?
', NULL, 'S1 and S2 have syntactic errors', NULL, 'S2 has a lexical error and S3 has a syntactic error', NULL, 'S1 has a lexical error and S3 has a semantic error', NULL, 'S1 has a syntactic error and S3 has a semantic error', NULL, NULL, 'C', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (82, 38, 2026, 'MSQ', 1, 0, 'Which of the following statements is/are true?', NULL, 'LL(1) parser uses backtracking
', NULL, 'For a grammar to be LL(1), it must be left-recursive', NULL, 'For a grammar to be LL(1), it must be left-factored', NULL, 'The LL(1) parsers are more powerful than the SLR parsers
', NULL, NULL, 'C', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (83, 44, 2026, 'MSQ', 1, 0, 'With respect to deadlocks in an operating system, which of the following
statements is/are FALSE?', NULL, 'Banker’s algorithm is used to prevent deadlocks', NULL, 'Deadlock formation can be prevented by ensuring that the hold and wait
condition is not allowed
', NULL, 'An assignment edge in a resource allocation graph is marked from a process to a
resource
', NULL, 'A safe state guarantees that all processes can finish without formation of a
deadlock', NULL, NULL, 'A,C', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (84, 44, 2026, 'MSQ', 1, 0, 'Let 𝑃,𝑄, 𝑅 and 𝑆 be the attributes of a relation in a relational schema. Let 𝑋 ⟶ 𝑌
indicate functional dependency in the context of a relational database, where
𝑋, 𝑌 ⊆ {𝑃,𝑄, 𝑅, 𝑆}.
Which of the following options is/are always true?
', NULL, 'If ( {𝑃,𝑄} ⟶ {𝑅} and {𝑃} ⟶ {𝑅} ), then {𝑄} ⟶ {𝑅}', NULL, 'If {𝑃,𝑄} ⟶ {𝑅}, then ( {𝑃} ⟶ {𝑅} or {𝑄} ⟶ {𝑅} )', NULL, 'If ( {𝑃} ⟶ {𝑅} and {𝑄} ⟶ {𝑆} ), then {𝑃,𝑄} ⟶ {𝑅, 𝑆}', NULL, 'If {𝑃} ⟶ {𝑅}, then {𝑃, 𝑄} ⟶ {𝑅}', NULL, NULL, 'C,D', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (85, 44, 2026, 'MSQ', 1, 0, 'In the context of relational database normalization, which of the following
statements is/are true?', NULL, 'It is always possible to obtain a dependency-preserving 3NF decomposition of a
relation
', NULL, 'It is always possible to obtain a dependency-preserving 1NF decomposition of a
relation', NULL, 'It is not always possible to obtain a dependency-preserving BCNF decomposition
of a relation
', NULL, 'It is not always possible to obtain a dependency-preserving 2NF decomposition of
a relation', NULL, NULL, 'A,B,C', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (86, 39, 2026, 'NAT', 1, 0, ' ', 'https://drive.google.com/file/d/1BCHAH1aKHtT_MOia5LAVyXJ8A6Ewvrtm/view?usp=drive_link', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (88, 38, 2026, 'NAT', 1, 0, 'The height of a binary tree is the number of edges in the longest path from the root
to a leaf in the tree. The maximum possible height of a full binary tree with
23 nodes is _________. (answer in integer)
', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 11, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (89, 38, 2026, 'NAT', 1, 0, 'Consider the following program in C:
#include <stdio.h>
void func(int i, int j) {
 if(i < j) {
 int i = 0;
 while (i < 10) {
 j += 2;
 i++;
 }
 }
 printf("%d", i);
}
int main() {
 int i = 9, j = 10;
 func(i, j);
 return 0;
}
The output of the program is _________. (answer in integer)
Note: Assume that the program compiles and runs successfully', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (90, 44, 2026, 'NAT', 1, 0, 'Consider a system consisting of 𝑘 instances of a resource 𝑅, being shared by
5 processes. Assume that each process requires a maximum of two instances of
resource 𝑅 and a process can request or release only one instance at a time. Further,
a process can request the second instance of the resource only after acquiring the
first instance.
The minimum value of 𝑘 for the system to be deadlock-free is ________. (answer
in integer)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (92, 41, 2026, 'MCQ', 2, 0.67, 'Consider the real valued variables X, Y and Z represented using the IEEE 754 singleprecision floating-point format. The binary representations of X and Y in hexadecimal
notation are as follows:
X: 35C00000              Y: 34A00000
Let 𝑍 = 𝑋 + 𝑌.
Which one of the following is the binary representation of 𝑍, in hexadecimal
notation?', NULL, '35C80000', NULL, '35CC0000
', NULL, '35E80000
', NULL, '35EC0000
', NULL, 'C', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (93, 36, 2026, 'MCQ', 2, 0.67, 'Consider a 2-bit saturating up/down counter that performs the saturating up count
when the input P is 0, and the saturating down count when P is 1. The Next State
table of the counter is as shown. The counter is built as a synchronous sequential
circuit using D flip-flops.
', 'https://drive.google.com/file/d/1Kbbb5OT0lTIp2wBJF4p-WawOfTbk7kap/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1bd1s6hqlg0Il4up-KQ8CVdItx6Cd5rUK/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1ZLxxOmOWaybfhFLZJ-RnJYPgJ8yxwm5m/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1OYSQmSTg8j2x2X7vYVEgGip_ObHTJccu/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1T3ZXbRJeGFSX7PR10mYGveVUDDkGdpM7/view?usp=drive_link', 'B', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (94, 41, 2026, 'MCQ', 2, 0.67, ' ', 'https://drive.google.com/file/d/1Ki4hkYT83AmY0OZeVg3ICthb3HOsP5k0/view?usp=drive_link', 'N = 𝑀 + 𝐿
', NULL, 'N = 𝑀 − 𝐿
', NULL, 'N = 𝑀 + K
', NULL, 'N = 𝑀 − K
', NULL, 'A', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (95, 38, 2026, 'MCQ', 2, 0.67, 'Consider the following code snippet in C language that computes the number of
nodes in a non-empty singly linked list pointed to by the pointer variable head.
struct node{
 int elt;
 struct node *next;
};
int getListSize (struct node *head)
{
 if( E1 ) return 1;
 return E2;
}
Which one of the following options gives the correct replacements for the
expressions E1 and E2?', NULL, 'E1: head == NULL
E2: 1 + getListSize(head)', NULL, 'E1: head->next == NULL
E2: 1 + getListSize(head->next)
', NULL, 'E1: head == NULL
E2: 1 + getListSize(head->next)
', NULL, 'E1: head->next == NULL
E2: 1 + getListSize(head)
', NULL, 'B', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (96, 38, 2026, 'MCQ', 2, 0.67, 'Let 𝑃 be the set of all integers from 1 to 15. Consider any order of insertion of the
elements of 𝑃 into a binary search tree that creates a complete binary tree.
Which one of the following elements can NEVER be the third element that is
inserted?', NULL, '4', NULL, '2', NULL, '10', NULL, '5', NULL, 'D', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (97, 42, 2026, 'MCQ', 2, 0.67, '
', 'https://drive.google.com/file/d/1unhRrVrk7N8cvNqxLbAooRtkUO7iglXy/view?usp=drive_link', 'Only S1 is true', NULL, 'Only S2 is true', NULL, 'Both S1 and S2 are true', NULL, 'Neither S1 nor S2 is true', NULL, 'A', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (98, 37, 2026, 'MCQ', 2, 0.67, 'Consider the control flow graph shown in the figure. 
', 'https://drive.google.com/file/d/1rw4eQ7aDtH3sOQG0v_IJMctf4RbObX0S/view?usp=drive_link', 'B4: { 𝑏 + 𝑖 }
B5: { 𝑐 + 𝑚 }
', NULL, 'B4: { 𝑔 ∗ 𝑘 }
B5: { 𝑐 + 𝑚 }', NULL, 'B4: { 𝑔 ∗ 𝑘, 𝑏 + 𝑖 }
B5: { }
', NULL, 'B4: { 𝑔 ∗ 𝑘 }
B5: { }
', NULL, 'D', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (99, 45, 2026, 'MCQ', 2, 0.67, ' Consider a relational database schema with two relations 𝑅(𝑃,𝑄) and 𝑆(𝑋, 𝑌).
Let 𝐸 = {⟨𝑢⟩ ∣ ∃𝑣 ∃𝑤 ⟨𝑢, 𝑣⟩ ∈ 𝑅 ∧ ⟨𝑣, 𝑤⟩ ∈ 𝑆} be a tuple relational calculus
expression.
Which one of the following relational algebraic expressions is equivalent to 𝐸 ?
', NULL, NULL, 'https://drive.google.com/file/d/1GUBLzCq2xTzL5Dly6ubGK7PDRwFtKDOk/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1j0EhV0scdrcJIPQ3JLWPjrZGgM8tp6pm/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1eJhCzWPnvxvALpy-qhDtNry0Ywybwz4t/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1T-hEVFJwKxpjhIhRwDgGPLYVeiSo7cSp/view?usp=drive_link', 'B', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (100, 46, 2026, 'MCQ', 2, 0.67, 'A TCP sender successfully establishes a connection with a TCP receiver and starts
the transmission of segments. The TCP congestion control mechanism’s slow-start
threshold is set to 10000 segments. Assume that the round-trip time is fixed at
1 millisecond. Assume that the sender always has data to send, the segments are
numbered from 1, and no segment is lost. Let 𝑡 denote the time (in milliseconds) at
which the transmission of segment number 2000 starts.
Which one of the following options is correct?', NULL, '9 ≤ 𝑡 < 10', NULL, '10 ≤ 𝑡 < 11', NULL, '11 ≤ 𝑡 < 12', NULL, '12 ≤ 𝑡 < 13', NULL, 'B', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (101, 46, 2026, 'MCQ', 2, 0.67, 'Consider the implementation of sliding window protocol over a lossless link, with a
window size of 𝑊 frames, where each frame is of size 1000 bits (including header).
The bandwidth of the link is 100 kbps and the one-way propagation delay
is 100 milliseconds. Assume that processing times at the sender and receiver are zero
and the transmission time of acknowledgements is also zero. Which one of the
following options gives the minimum size of 𝑊 (in number of frames) required to
achieve 100% link utilization?
', NULL, '10', NULL, '21', NULL, '20', NULL, '11', NULL, 'B', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (102, 39, 2026, 'MSQ', 2, 0, ' ', 'https://drive.google.com/file/d/17jWugFCZJOA1xf2tlXVqUuu5fiQC6SEx/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1YkW7b1AdqVJUOzLx5vP0QnitkbAOcQmH/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1Pi5A33DwuYJpPZ2-KLMvEKg2eX5R2Xl7/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1tqiq_5c3L2MLs0G90CnxFYghRvp9pgFb/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1D-Gs1xdyi-xAakC30wW7N7SKwhcv_J48/view?usp=drive_link', 'D', 'A,C,D', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (103, 42, 2026, 'MSQ', 2, 0, ' ', 'https://drive.google.com/file/d/1P6Y9NG_kFjHb2nRphtQcEGZxZcf-X75O/view?usp=drive_link', 'The degree of 𝑣 is at least 𝑘 + 1', NULL, 'The vertex 𝑣 is on a path of length 𝑘 + 1', NULL, 'The vertex 𝑣 is on a cycle of length 𝑘 + 1', NULL, 'The vertex 𝑣 is a part of a clique of size �', NULL, NULL, 'A', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (104, 36, 2026, 'MSQ', 2, 0, 'Consider a Boolean function F with the following minterm expression:
𝐹(𝑃,𝑄, 𝑅, 𝑆) = ∑𝑚 (1, 2, 3, 4, 5, 7, 10, 12, 13, 14)
Which of the following options is/are the minimal sum-of-products expression(s)
of F ?', NULL, NULL, 'https://drive.google.com/file/d/1ZCvNEGTsVWc1ojnbegMhl1lTnppjXpHL/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1-DwYP0zd3SjCAXkiMjPR5Ph--j3mMOQ7/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1tR0ZQDxnIRGI5x3Yskw-jD52rCaYcxMY/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1OZRBs_b6AoJFmmfdMoapWlFKnIo3zzy-/view?usp=drive_link', NULL, 'B,D', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (105, 42, 2026, 'MSQ', 2, 0, 'Let 𝐺(𝑉, 𝐸) be a simple, undirected, edge-weighted graph with unique edge weights.
Which of the following statements about the minimum spanning trees (MST)
of 𝐺 is/are true?', NULL, 'In every cycle 𝐶 of 𝐺, the edge with the largest weight in 𝐶 is not in any MST', NULL, 'In every cycle 𝐶 of 𝐺, the edge with the smallest weight in 𝐶 is in every MST', NULL, 'For every vertex 𝑣 ∈ 𝑉, the edge with the largest weight incident on 𝑣 is not in any
MST
', NULL, 'For every vertex 𝑣 ∈ 𝑉, the edge with the smallest weight incident on 𝑣 is in every
MST', NULL, NULL, 'A,D', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (106, 42, 2026, 'MSQ', 2, 0, 'Consider the following pseudocode for depth-first search (DFS) algorithm which
takes a directed graph 𝐺(𝑉, 𝐸) as input, where 𝑑[𝑣] and 𝑓[𝑣] are the discovery time
and finishing time, respectively, of the vertex 𝑣 ∈ 𝑉.', 'https://drive.google.com/file/d/1UT1mKeLJ3qSe4FlB7zyIXPdGxAcCbk75/view?usp=drive_link', '𝑑[𝑢] < 𝑑[𝑣] < 𝑓[𝑣] < 𝑓[𝑢]
', NULL, '𝑑[𝑣] < 𝑑[𝑢] < 𝑓[𝑢] < 𝑓[𝑣]', NULL, '𝑑[𝑣] < 𝑓[𝑣] < 𝑑[𝑢] < 𝑓[𝑢]
', NULL, '𝑑[𝑢] < 𝑑[𝑣] < 𝑓[𝑢] < 𝑓[𝑣]', NULL, NULL, 'B,D', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (107, 43, 2026, 'MSQ', 2, 0, 'Let 𝐿1 and 𝐿2 be two languages over a finite alphabet, such that 𝐿1 ∩ 𝐿2 and 𝐿2 are
regular languages.
Which of the following statements is/are always true?', NULL, NULL, 'https://drive.google.com/file/d/1e9kpaT-0joN55yU6j-mVj9dFFclVMc6b/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/131VvhDWyJfqgbgZGuLYfkshS1nHDh9j7/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1DMREmZB5fS3riLlUS2DnSEJOiXScJz7d/view?usp=drive_link', NULL, 'https://drive.google.com/file/d/1hfGSbD-k8IHC8wLMgWw5MW1bXBcfLRfc/view?usp=drive_link', NULL, 'C', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (108, 43, 2026, 'MSQ', 2, 0, 'Consider the following context-free grammar 𝐺.
 𝑆 → 𝑎𝑏𝑎𝐴𝐵𝐴𝑏𝑏𝑎
 𝐴 → 𝑎𝑎𝐵𝐵𝐴𝑏 | 𝑏𝐵𝑎𝑏𝑎𝑎
 𝐵 → 𝑎𝐵𝑏 | 𝑎𝑏
In the above grammar, 𝑆 is the start symbol, 𝑎 and 𝑏 are terminal symbols, and 𝐴 and
𝐵 are non-terminal symbols.
Let 𝐿(𝐺) be the language generated by the grammar 𝐺. For a string 𝑠 ∈ 𝐿(𝐺), let
𝑛1(𝑠) be the number of 𝑎’s in 𝑠 and 𝑛2(𝑠) be the number of 𝑏’s in 𝑠.
Which of the following statements is/are true?', NULL, 'There is a string 𝑠 ∈ 𝐿(𝐺) such that 𝑛1(𝑠) < 𝑛2(𝑠)
', NULL, 'For every string 𝑠 ∈ 𝐿(𝐺), 𝑛1(𝑠) ≥ 𝑛2(𝑠)
', NULL, 'There is a string 𝑠 ∈ 𝐿(𝐺) such that 𝑛1(𝑠) > 2(𝑛2(𝑠))
', NULL, 'For every string 𝑠 ∈ 𝐿(𝐺), 𝑛1(𝑠) ≤ 2(𝑛2(𝑠))
', NULL, NULL, 'B,D', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (109, 43, 2026, 'MSQ', 2, 0, ' ', 'https://drive.google.com/file/d/19-W1sG1jcn4tcHD1ShnUF1XpHjj5chsn/view?usp=drive_link', 'The languages P and Q are the same', NULL, 'SDD2 is S-attributed and contains only synthesized attributes', NULL, 'SDD1 is L-attributed and contains only inherited attributes', NULL, 'The specifications of SDD1 and SDD2 are such that the same entries get added to
the symbol table', NULL, NULL, 'A,B,D', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (110, 41, 2026, 'MSQ', 2, 0, 'Consider a system that has a cache memory unit and a memory management unit
(MMU). The address input to the cache memory is a physical address. The MMU
has a translation lookaside buffer (TLB). Assume that when a page is evicted from
the main memory, the corresponding blocks in the cache are marked as invalid.
For a given memory reference, which of the following sequences of events can
NEVER happen?', NULL, 'TLB miss, Page table hit, Cache hit', NULL, 'TLB hit, Page table miss, Cache hit
', NULL, 'TLB miss, Page table miss, Cache hit', NULL, 'TLB miss, Page table miss, Cache miss', NULL, NULL, 'B,C', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (111, 42, 2026, 'MSQ', 2, 0, 'An undirected, unweighted, simple graph 𝐺(𝑉, 𝐸) is said to be 2-colorable if there
exists a function 𝑐: 𝑉 → {0, 1} such that for every (𝑢, 𝑣) ∈ 𝐸, 𝑐(𝑢) ≠ 𝑐(𝑣).
Which of the following statements about 2-colorable graphs is/are true?', NULL, 'If 𝐺 is 2-colorable, then 𝐺 may contain cycles of odd length', NULL, 'If 𝐺 is 2-colorable, then 𝐺 may contain cycles of even length
', NULL, 'An optimal algorithm for testing whether 𝐺 is 2-colorable runs in time Θ(|𝑉| + |𝐸|),
if 𝐺 is represented as an adjacency list', NULL, 'An optimal algorithm for testing whether 𝐺 is 2-colorable runs in time Θ(|𝐸| log|𝑉|),
if 𝐺 is represented as an adjacency list', NULL, NULL, 'B,C', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (112, 46, 2026, 'MSQ', 2, 0, 'An ISP having an address block 202.16.0.0/15 assigns a block of 6000 IP addresses
to a client, using the classless internet domain routing (CIDR) super-netting
approach. Which of the following address blocks can be assigned by the ISP? ', NULL, '202.16.0.0/19', NULL, '202.17.64.0/19', NULL, '202.16.32.0/19', NULL, '202.17.24.0/19', NULL, NULL, 'A,B,C', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (113, 39, 2026, 'NAT', 2, 0, 'Let 𝐺 be an undirected graph, which is a path on 8 vertices. The number of matchings
in 𝐺 is ______. (answer in integer)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 34, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (114, 39, 2026, 'NAT', 2, 0, 'Let 𝑋 be a random variable which takes values in the set {1, 2, 3, 4, 5, 6, 7, 8}.
Further, Pr(𝑋 = 1) = Pr(𝑋 = 2) = Pr(𝑋 = 5) = Pr(𝑋 = 7) = (1 / 6)
 and
Pr(𝑋 = 3) = Pr(𝑋 = 4) = Pr(𝑋 = 6) = Pr(𝑋 = 8) = (1 / 12)
.
The expected value of 𝑋, denoted by 𝐸[𝑋], is equal to ___________. (rounded off
to two decimal places)
', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4.25, 4.24, 4.26, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (115, 41, 2026, 'NAT', 2, 0, 'Consider a hard disk with a rotational speed of 15000 rpm. The time to move the
read/write head from a track to its adjacent track is 1 millisecond. Initially, the head
is on track 0. The number of sectors per track is 400. The sector size is 1024 bytes.
It is necessary to transfer data from 10 randomly located sectors in each of the
following tracks in the order: 5, 12 and 7.
The total time for the data transfer (in milliseconds) from the hard disk is _________.
(rounded off to one decimal place)
', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 77.3, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (116, 41, 2026, 'NAT', 2, 0, 'The EX stage of a pipelined processor performs the memory read operations for
LOAD instructions, and the operations for the arithmetic and logic instructions. Let
𝑡𝐸𝑋 denote the time taken by the EX stage to perform the operation for an instruction.
For each instruction type, the values of 𝑡𝐸𝑋 and M (the number of instructions of that
type in a sequence of 100 instructions for a program P), are given in the table below.
The duration of the pipeline clock cycle is 1 nanosecond. Assume that the latch time
for the interstage buffers in the pipeline is negligible.', 'https://drive.google.com/file/d/1jWOzlY6KSVL3YuutaYpN7nVAkHjuwJAL/view?usp=drive_link', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 95, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (117, 38, 2026, 'NAT', 2, 0, 'Consider the recursive functions represented by the following code segment:
int bar(int n){
 if (n == 1) return 0;
 else return 1 + bar(n/2);
}
int foo(int n){
 if (n == 1) return 1;
 else return 1 + foo(bar(n));
}
The smallest positive integer n for which foo(n) returns 5 is ______. (answer in
integer)
Note: Ignore syntax errors (if any) in the function.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 65536, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (118, 38, 2026, 'NAT', 2, 0, 'The following sequence corresponds to the preorder traversal of a binary search
tree 𝑇:
50, 25, 13, 40, 30, 47, 75, 60, 70, 80, 77
The position of the element 60 in the postorder traversal of 𝑇 is ______. (answer in
integer)
Note: The position begins with 1.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 7, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (119, 38, 2026, 'NAT', 2, 0, 'Consider the following program snippet. Assume that the program compiles and runs
successfully. Further, assume that the fork() system call is always successful in
creating a process.
int main () {
 int i;
 for (i = 0; i < 3; i++){
 if (fork() == 0){
 continue;
 }
 break;
 }
 printf("Hello!");
 return 0;
}
The total number of times that the printf statement gets executed is ________.
(answer in integer)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (120, 44, 2026, 'NAT', 2, 0, 'Consider a CPU that has to execute two types of processes. The first type,
Actuators (A), requires a CPU burst of 6 seconds. The second type, Controllers (C),
requires a CPU burst of 8 seconds. A new process of type A arrives at time 𝑡 = 10,
20, 30, 40, and 50 (in seconds). Similarly, a new process of type C arrives at time 𝑡 =
11, 22, 33, 44, and 55 (in seconds). The CPU scheduling policy is First Come First
Serve (FCFS). The first process of type A starts running at 𝑡 = 10 seconds. The
average waiting time (in seconds) for the 10 processes is ___________. (rounded off
to one decimal place)
', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9.5, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (121, 45, 2026, 'NAT', 2, 0, 'Consider a relational database schema with a relation 𝑅(𝐴, 𝐵, 𝐶,𝐷). If {𝐴, 𝐵} and
{𝐴, 𝐶} are the only two candidate keys of the relation 𝑅, then the number of superkeys
of relation 𝑅 is ______. (answer in integer)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (122, 11, 2026, 'MCQ', 1, 0.33, 'Expedite, Hasten, Hurry, __________  
Fill the blank by choosing a word with a meaning similar to that of the words 
given above.', NULL, 'Accelerate', NULL, 'Retard', NULL, 'Provide', NULL, 'Disable', NULL, 'A', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (123, 11, 2026, 'MCQ', 1, 0.33, 'A black square PQRS has been cut into two parts. One part of it is shown in
Panel I. Which one of the shapes in Panel II is the other part?', 'https://drive.google.com/file/d/1y4W2A55M0yI5x1DIJsfciBXjJDtDHgyC/view?usp=drive_link', '(i)', NULL, '(ii)', NULL, '(iii)', NULL, '(iv)', NULL, 'C', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (124, 11, 2026, 'MCQ', 1, 0.33, 'A day can only be cloudy or sunny. The probability of a day being cloudy is 0.5, 
independent of the condition on other days. What is the probability that in any 
given four days, there will be three cloudy days and one sunny day?', NULL, '1/4', NULL, '3/4', NULL, '2/3', NULL, '3/8', NULL, 'A', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (125, 11, 2026, 'MCQ', 1, 0.33, 'The values of Stock A and Stock B on a particular day are Rs. 50 and Rs. 80, 
respectively. An investor invests Rs. 100 in Stock A and Rs. 80 in Stock B. He 
sells all the stocks the next day when the value of Stock A is Rs. 55 and Stock B  
is Rs. 70. The profit made by the investor is Rs. ________', NULL, '0', NULL, '5', NULL, '10', NULL, '20', NULL, 'A', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (126, 11, 2026, 'MCQ', 1, 0.33, ''' When it is raining, peacocks dance.’ 
Based only on this sentence, which one of the following options is necessarily 
true?', NULL, 'Peacocks dance only when it is raining.', NULL, 'When peacocks dance, it is raining.', NULL, 'When peacocks are not dancing, it is not raining.', NULL, 'When it is not raining, peacocks do not dance.', NULL, 'C', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (127, 11, 2026, 'MCQ', 2, 0.67, 'Water : P :: Food : Q 
Choose the P and Q combination from the options below to form a meaningful 
analogy.', NULL, 'P = Thirst; Q = Hunger', NULL, 'P = Drink; Q = Hunger', NULL, 'P = Thirst; Q = Satiated', NULL, 'P = Wet; Q = Critic', NULL, 'A', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (128, 11, 2026, 'MCQ', 2, 0.67, 'Two tiles are missing in Panel I. Which one of the options in Panel II is the
appropriate choice for the missing tiles? ', 'https://drive.google.com/file/d/1Ouk57aqBqyodTFflcUI71InZ0PJ1sc7a/view?usp=drive_link', '(i)', NULL, '(ii)', NULL, '(iii)', NULL, '(iv)', NULL, 'A', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (129, 11, 2026, 'MCQ', 2, 0.67, 'Figures (i) and (ii) represent intercity highway systems. The black dots represent 
cities and the line segments between them represent intercity highways.  
A salesperson needs to make a trip. She needs to start from a city, visit each of the 
remaining cities exactly once, and finally return to the same city from which she 
started.   
Which one of the following options is then true?', 'https://drive.google.com/file/d/1yFmvdTONWGQPSXVgjrJ-arnm-RpfSiE7/view?usp=drive_link', 'Such a trip is possible for (i), but not for (ii).', NULL, 'Such a trip is possible for (ii), but not for (i).', NULL, 'Such a trip is possible for both (i) and (ii). ', NULL, 'Such a trip is possible neither for (i) nor for (ii).', NULL, 'A', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (130, 11, 2026, 'MCQ', 2, 0.67, 'The figure in Panel I below is a grid of cells with four rows and four columns.
The numbers on the top and on the left represent the number of cells that are to
be shaded in that column and row, respectively. Which one of the options shown
in Panel II below represents the grid shaded correctly?', 'https://drive.google.com/file/d/1dDxuz-_YQfAcz5aCgnher0lO9SLyRxjg/view?usp=drive_link', '(i)', NULL, '(ii)', NULL, '(iii)', NULL, '(iv)', NULL, 'B', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (131, 11, 2026, 'MCQ', 2, 0.67, 'An unbiased six-faced dice whose faces are marked with numbers 1, 2, 3, 4, 5,   
and 6 is rolled twice in succession and the number on the top face is recorded   
each time. The probability that the sum of the two recorded numbers is a prime 
number is ________', NULL, '3 / 36', NULL, '13 / 36', NULL, '15 / 36', NULL, '19 / 36', NULL, 'C', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (132, 39, 2026, 'MCQ', 1, 0.33, 'For two different persons 𝑥 and 𝑦, the predicate 𝑀(𝑥, 𝑦) denotes that x knows y.
Consider the following statement.
There is a person who does not know anyone else, but that person is known by
everyone else.
Which one of the following expressions represents the above statement?', NULL, '(∃𝑦)(∀𝑥) ((𝑥 ≠ 𝑦) → (𝑀(𝑥, 𝑦) ∧ ¬𝑀(𝑦, 𝑥)))', NULL, '(∀𝑦)(∃𝑥) ((𝑥 ≠ 𝑦) → (𝑀(𝑥, 𝑦) ∧ ¬𝑀(𝑦, 𝑥)))', NULL, '(∃𝑦)(∃𝑥) ((𝑥 ≠ 𝑦) → (𝑀(𝑥, 𝑦) ∧ ¬𝑀(𝑦, 𝑥)))', NULL, '(∀𝑦)(∀𝑥) ((𝑥 ≠ 𝑦) → (𝑀(𝑥, 𝑦) ∧ ¬𝑀(𝑦, 𝑥)))', NULL, 'A', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (133, 38, 2026, 'MCQ', 1, 0.33, 'The  set  T  represents  various  traversals  over binary  tree.  The  set  S  represents  the 
order of visiting nodes during a traversal.  
T                                                   S 
I: Inorder                                      L: left subtree, node, right subtree 
II: Preorder                                  M: node, left subtree, right subtree 
III: Postorder                               N: left subtree, right subtree, node 
Which one of the following is the correct match from T to S ?', NULL, 'I – L, II – M, III – N', NULL, 'I – M, II – L, III – N', NULL, 'I – N, II – M, III – L', NULL, 'I – L, II – N, III – M', NULL, 'A', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (134, 43, 2026, 'MCQ', 1, 0.33, 'Which one of the following statements is equivalent to the following assertion?
Turing machine 𝑀 decides the language 𝐿 ⊆ {0,1}<sup>*</sup>', NULL, 'Turing machine 𝑀 halts on all input strings in {0,1}<sup>*</sup>', NULL, 'Turing machine 𝑀 accepts all input strings in L', NULL, 'Turing machine 𝑀 rejects all input strings in {0,1}<sup>∗</sup> − L', NULL, 'Turing machine 𝑀 accepts all input strings in 𝐿 and rejects all input strings in
{0,1}<sup>∗</sup> − L', NULL, 'D', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (135, 39, 2026, 'MCQ', 1, 0.33, 'The probability density function 𝑓(𝑥) of a random variable 𝑋 which takes real
values is', 'https://drive.google.com/file/d/1fWNrizZMN29Ib82tA7SlvMh3k2V4qeiK/view?usp=drive_link', '𝑋 is an exponential random variable', NULL, '𝑋 is a normal random variable', NULL, '𝑋 is a Poisson random variable', NULL, '𝑋 is a uniform random variable', NULL, 'B', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (136, 45, 2026, 'MCQ', 1, 0.33, 'In the context of DBMS, consider the two sets T and S given below.
T                                                           S
I: Logical schema                                L: Views
II: Physical schema                             M: File organization and indexes
III: External schema                             N: Relations

Which one of the following is the correct match from T to S ?', NULL, 'I – L, II – M, III – N', NULL, 'I – M, II – L, III – N', NULL, 'I – N, II – M, III – L', NULL, 'I – N, II – L, III – M', NULL, 'C', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (137, 39, 2026, 'MCQ', 1, 0.33, 'Which one of the following options is not a property of Boolean Algebra?

Note: + is OR operation, . is AND operation, and  ′  is NOT operation', NULL, '𝑎 + 𝑏 = 𝑏 + 𝑎', NULL, '𝑎 . 𝑎 ′ = 1', NULL, '𝑎 + 𝑎 ′ = 1', NULL, '𝑎 . 𝑏 = 𝑏 . 𝑎', NULL, 'B', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (138, 38, 2026, 'MCQ', 1, 0.33, 'In C runtime environment, which one of the following is stored in heap?', NULL, 'A static variable declared inside a function', NULL, 'An array of integers declared inside a function', NULL, 'A dynamically allocated array of integers created using malloc() function call', NULL, 'Return address of a function', NULL, 'C', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (139, 41, 2026, 'MCQ', 1, 0.33, 'Consider the following two statements about interrupt handling mechanisms in a
CPU.
S1: In non-vectored interrupt mechanism, it usually takes more time to start the
Interrupt Service Routine (ISR) when compared to that in a vectored interrupt
mechanism.
S2: In daisy-chain interrupt mechanism, the CPU polls all the input devices
individually to determine the source of the interrupt.

Which one of the following options is correct with respect to S1 and S2 ?
', NULL, 'Both S1 and S2 are true', NULL, 'Both S1 and S2 are false', NULL, 'S1 is true and S2 is false', NULL, 'S1 is false and S2 is true', NULL, 'C', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (140, 38, 2026, 'MCQ', 1, 0.33, 'Consider the following three ANSI-C programs, P1, P2, and P3

', 'https://drive.google.com/file/d/1D4G1zlynfBNffi-0TSe1aliu96o0kZWK/view?usp=drive_link', 'Only P1 will compile without any error', NULL, 'Only P2 will compile without any error', NULL, 'Only P3 will compile without any error', NULL, 'All three programs P1, P2, and P3 will compile without any error', NULL, 'A', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (141, 45, 2026, 'MCQ', 1, 0.33, 'Consider concurrent execution of two transactions 𝑇1 and 𝑇2 in a DBMS, both of
which access a data object 𝐴. For these two transactions to not conflict on 𝐴, which
one of the following statements must be true?', NULL, 'Both 𝑇1 and 𝑇2 only read 𝐴', NULL, '𝑇1 reads 𝐴 and 𝑇2 writes 𝐴', NULL, '𝑇1 writes 𝐴 and 𝑇2 reads 𝐴', NULL, 'Both 𝑇1 and 𝑇2 write 𝐴', NULL, 'A', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (142, 46, 2026, 'MCQ', 1, 0.33, 'Consider a file of size 4 million bytes being transferred between two hosts
connected via a path consisting of three consecutive links of bandwidth 2 Mbps,
500 kbps, and 1 Mbps, respectively. All processing delays and propagation delays
are negligible. Assume that there is no other background traffic over the path and
no other additional overhead to transfer the file.
Which one of the following is the total time (in seconds) to transfer the file?
Note: 1M=10<sup>6</sup>
, 1k=10<sup>3</sup>
', NULL, '731', NULL, '64', NULL, '8', NULL, '16', NULL, 'B', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (143, 46, 2026, 'MCQ', 1, 0.33, 'Which one of the following protocols may need to broadcast some of its messages?', NULL, 'SMTP', NULL, 'FTP', NULL, 'DHCP', NULL, 'HTTP', NULL, 'C', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (144, 44, 2026, 'MCQ', 1, 0.33, 'Which one of the following CPU scheduling algorithms cannot be preemptive?', NULL, 'Shortest Remaining Time First (SRTF) Scheduling', NULL, 'First Come First Serve (FCFS) Scheduling', NULL, 'Round Robin Scheduling', NULL, 'Priority Scheduling', NULL, 'B', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (145, 42, 2026, 'MCQ', 1, 0.33, 'Consider the following functions, where 𝑛 is a positive integer.
𝑛<sup>1/3</sup> , log(𝑛) , log(𝑛!), 2<sup>log(𝑛)</sup>
Which one of the following options lists the functions in increasing order of
asymptotic growth rate?
Note: Assume the base of log to be 2. ', NULL, 'log(𝑛) , 𝑛<sup>1/3</sup>, 2<sup>log(𝑛)</sup>, log(𝑛!) ', NULL, '𝑛<sup>1/3</sup>, log(𝑛) , log(𝑛!) , 2<sup>log(𝑛)</sup>', NULL, 'log(𝑛) , 𝑛<sup>1/3</sup>, log(𝑛!) , 2<sup>log(𝑛)</sup>', NULL, '2<sup>log(𝑛)</sup>, 𝑛<sup>1/3</sup>, log(𝑛) , log(𝑛!) ', NULL, 'A', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (146, 42, 2026, 'MSQ', 1, 0, 'Which of the following can be recurrence relation(s) corresponding to an algorithm
with time complexity Θ(𝑛)?', NULL, '𝑇(𝑛) = 𝑇(𝑛 − 1) + 1  , 𝑇(1) = 1', NULL, '𝑇(𝑛) = 2𝑇 (𝑛 / 2) + 1  , 𝑇(1) = 1', NULL, '𝑇(𝑛) = 2𝑇 (𝑛 / 2) + 𝑛 , 𝑇(1) = 1', NULL, '𝑇(𝑛) = 𝑇(𝑛 − 1) + 𝑛 , 𝑇(1) = 1', NULL, NULL, 'A,B', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (147, 39, 2026, 'MSQ', 1, 0, 'Let 𝑅 be a binary relation on the set {1, 2, … , 10}, where (𝑥, 𝑦) ∈ 𝑅 if the product
of 𝑥 and 𝑦 is square of an integer. Which of the following properties is/are satisfied
by 𝑅?', NULL, 'Reflexive', NULL, 'Symmetric', NULL, 'Transitive', NULL, 'Antisymmetric ', NULL, NULL, 'A,B,C', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (149, 39, 2026, 'MSQ', 1, 0, ' ', 'https://drive.google.com/file/d/1tjb-7XsuLcGcADUbM2X2FaNXuWxCY_7m/view?usp=drive_link', 'The value of 𝐼(𝑎) is independent of the value of 𝑎', NULL, 'The value of 𝐼(𝑎) can vary with the value of 𝑎', NULL, 'There exists 𝑎 ∈ (−∞, +∞) such that 𝐼(𝑎) is a positive real number', NULL, 'There exists 𝑎 ∈ (−∞, +∞) such that 𝐼(𝑎) is a negative real number', NULL, NULL, 'A,C', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (150, 36, 2026, 'MSQ', 1, 0, 'In a system, numbers are represented using 4-bit two’s complement form. Consider
four numbers 𝑁1 =1011, 𝑁2 =1101, 𝑁3 =1010 and 𝑁4 =1001 in the system.
Which of the following operations will result in arithmetic overflow?', NULL, '𝑁1 + 𝑁2', NULL, '𝑁2 + 𝑁3', NULL, '𝑁3 − 𝑁4', NULL, '𝑁1 + 𝑁4', NULL, NULL, 'B,D', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (151, 43, 2026, 'MSQ', 1, 0, 'Which of the following grammars is/are ambiguous?', NULL, '𝑆 → 𝑎𝑆𝑏 | ϵ', NULL, '𝐸 → 𝐸 + 𝐸 | 𝐸 ∗ 𝐸 | 𝑖d', NULL, '𝑆 → 𝑎𝑆 | 𝑆𝑎 | ϵ', NULL, '𝑆 → 𝑎𝑆 | ϵ', NULL, NULL, 'B,C', NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (152, 38, 2026, 'NAT', 1, 0, 'The keys 5, 28, 19, 15, 26, 33, 12, 17, 10 are inserted into a hash table using the
hash function ℎ(𝑘) = 𝑘 𝑚𝑜𝑑 9. The collisions are resolved by chaining. After all
the keys are inserted, the length of the longest chain is __________. 
(answer in integer)
', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (153, 39, 2026, 'NAT', 1, 0, 'Consider the system of linear equations given below.
𝑎𝑥 + 𝑦 = 𝑏
16𝑥 + 𝑎𝑦 = 24
Suppose the values of a and b are chosen such that the system of linear equations
produce multiple solutions. Then the product of a and b is __________. 
(answer in integer)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 24, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (154, 42, 2026, 'NAT', 1, 0, 'Consider an array 𝐴 = [10, 7, 8, 19, 41, 35, 25, 31]. Suppose the merge sort
algorithm is executed on array 𝐴 to sort it in increasing order. The merge sort
algorithm will carry out a total of 7 merge operations.
A merge operation on sorted left array 𝐿 and sorted right array 𝑅 is said to be void
if the output of the merge operation is the elements of array 𝐿 followed by the
elements of array 𝑅.
The number of void merge operations among these 7 merge operations
is __________. (answer in integer)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (155, 46, 2026, 'NAT', 1, 0, 'If an IP network uses a subnet mask of 255.255.240.0, the maximum number of IP
addresses that can be assigned to network interfaces is __________. (answer in
integer)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4094, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (157, 41, 2026, 'NAT', 1, 0, 'The 32-bit IEEE 754 single precision representation of a number is 0xC2710000.
The number in decimal representation is ________. (rounded off to two decimal
places)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, -60.25, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (158, 37, 2026, 'NAT', 1, 0, 'A lexical analyzer uses the following token definitions
 𝑙𝑒𝑡𝑡𝑒𝑟 → [𝐴 − 𝑍𝑎 − 𝑧]
 𝑑𝑖𝑔𝑖𝑡 → [0 − 9]
 𝑖𝑑 → 𝑙𝑒𝑡𝑡𝑒𝑟 (𝑙𝑒𝑡𝑡𝑒𝑟 | 𝑑𝑖𝑔𝑖𝑡)*
 𝑛𝑢𝑚𝑏𝑒𝑟 → 𝑑𝑖𝑔𝑖𝑡
+
 𝑤𝑠 → (𝑏𝑙𝑎𝑛𝑘 | 𝑡𝑎𝑏 | 𝑛𝑒𝑤𝑙𝑖𝑛𝑒)
+
For the string given below,
𝑥1 23𝑚𝑚 78 𝑦 7𝑧 𝑧𝑧5 14𝐴 8𝐻 𝐴𝑎𝑌𝑐𝐷
the number of tokens (excluding 𝑤𝑠) that will be produced by the lexical analyzer
is __________. (answer in integer)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 13, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (159, 39, 2026, 'MCQ', 2, 0.67, 'Consider a complete graph 𝐾<sub>𝑛</sub> with 𝑛 vertices (𝑛 > 4). Note that multiple spanning
trees can be constructed over 𝐾<sub>𝑛</sub>. Each of these spanning trees is represented as a
set of edges. The Jaccard coefficient between any two sets is defined as the ratio of
the size of the intersection of the two sets to the size of the union of the two sets.
Which one of the following options gives the lowest possible value for the Jaccard
coefficient between any two spanning trees of 𝐾<sub>𝑛</sub> ?
', NULL, '1 / n', NULL, '1 / (2𝑛 − 3)', NULL, '0', NULL, '1 / (n - 1 )', NULL, 'C', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (160, 42, 2026, 'MCQ', 2, 0.67, 'Let 𝐺 be a weighted directed acyclic graph with 𝑚 edges and 𝑛 vertices. Given 𝐺
and a source vertex 𝑠 in 𝐺, which one of the following options gives the worst case
time complexity of the fastest algorithm to find the lengths of shortest paths from 𝑠
to all vertices that are reachable from 𝑠 in 𝐺?', NULL, 'Θ(𝑚 + 𝑛)', NULL, 'Θ(𝑚 + 𝑛 log(𝑛))', NULL, 'Θ(𝑛𝑚)', NULL, 'Θ(𝑛<sup>3</sup>)', NULL, 'A', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (161, 42, 2026, 'MCQ', 2, 0.67, 'Consider an array 𝐴 of integers of size 𝑛. The indices of 𝐴 run from 1 to 𝑛. An
algorithm is to be designed to check whether 𝐴 satisfies the condition given below.
∀𝑖,𝑗 ∈ {1, … , 𝑛 − 1} such that 𝑖 > 𝑗, (𝐴[𝑖 + 1] − 𝐴[𝑖]) > (𝐴[𝑗 + 1] − 𝐴[𝑗])
Which one of the following gives the worst case time complexity of the fastest
algorithm that can be designed for the problem?
', NULL, 'Θ(𝑛)', NULL, 'Θ(log(𝑛))', NULL, 'Θ(𝑛 log(𝑛))', NULL, 'Θ(𝑛<sup>2</sup>)', NULL, 'A', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (162, 42, 2026, 'MCQ', 2, 0.67, 'Consider a table 𝑇, where the elements 𝑇[𝑖][𝑗], 0 ≤ 𝑖,𝑗 ≤ 𝑛, represent the cost of
the optimal solutions of different subproblems of a problem that is being solved
using a dynamic programming algorithm. The recursive formulation to compute the
table entries is as follows:
𝑇[0][𝑘] = 𝑇[𝑘][0] = 1 for 𝑘 = 0,1,2, … , 𝑛
𝑇[𝑖][𝑗] = 2𝑇[𝑖 − 1][𝑗] + 3𝑇[𝑖][𝑗 − 1] for 1 ≤ 𝑖,𝑗 ≤ 𝑛
Consider the following two algorithms to compute entries of 𝑇. Assume that for
both the algorithms, for all 0 ≤ 𝑖,𝑗 ≤ 𝑛, 𝑇[𝑖][𝑗] has been initialized to 1.

algorithm 𝐵<sub>1</sub>: 
                                            For 𝑖 = 1, 2, … , 𝑛
                                                   For 𝑗 = 1, 2, … , 𝑛
                                                          𝑇[𝑖][𝑗] = 2𝑇[𝑖 − 1][𝑗] + 3𝑇[𝑖][𝑗 − 1]


Algorithm 𝐵<sub>2</sub>:  
                                             For 𝑠 = 2, 3, … , 2𝑛
                                                   For 𝑖 = 1, 2, … , 𝑛
                                                         For 𝑗 = 1, 2, … , 𝑛
                                                               If (𝑖 + 𝑗 == 𝑠)
                                                                    𝑇[𝑖][𝑗] = 2𝑇[𝑖 − 1][𝑗] + 3𝑇[𝑖][𝑗 − 1]
Algorithm 𝐵<sub>𝑘</sub>, 𝑘 ∈ {1,2} is said to be correct if and only if it calculates the correct
values of 𝑇[𝑖][𝑗], for all 0 ≤ 𝑖,𝑗 ≤ 𝑛, (as per the recursive formulation) at the end
of the execution of the algorithm 𝐵<sub>𝑘</sub>.
Which one of the following statements is true?
', NULL, 'Both algorithms 𝐵<sub>1</sub> and 𝐵<sub>2</sub> are correct', NULL, 'Algorithm 𝐵<sub>1</sub> is correct, but algorithm 𝐵<sub>2</sub> is incorrect', NULL, 'Algorithm 𝐵<sub>2</sub> is correct, but algorithm 𝐵<sub>1</sub> is incorrect', NULL, 'Both algorithms 𝐵<sub>1</sub> and 𝐵<sub>2</sub> are incorrect', NULL, 'B', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (163, 36, 2026, 'MCQ', 2, 0.67, 'Consider the following 4-variable Boolean function
𝐹(𝐴, 𝐵, 𝐶, 𝐷) = Σ𝑚(0, 1, 2, 3, 8, 9, 10, 11)
Consider 𝐴 as MSB, 𝐷 as LSB. Which one of the following options represents the
minimal sum of products form for the above function?

Note: + is OR operation, . is AND operation, ′ is NOT operation', NULL, '𝐴′ + 𝐵′ + 𝐶′ + 𝐷′', NULL, '𝐵′', NULL, '𝐴′ . 𝐵′ + 𝐴 . 𝐵', NULL, '𝐴′', NULL, 'B', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (164, 37, 2026, 'MCQ', 2, 0.67, 'Consider the canonical 𝐿𝑅(0) parsing of the grammar below using terminals
{𝑎, 𝑏, 𝑐} and non-terminals {𝐴, 𝐵, 𝐶, 𝑆} with 𝑆 as the start symbol.
𝑆 → 𝐴𝐶𝐵
𝐴 → 𝑎𝐴 | 𝜖
𝐶 → 𝑐𝐶 | 𝜖
𝐵 → 𝑏𝐵 | 𝑏
Which one of the following options gives the number of shift-reduce conflicts that
will occur in the 𝐿𝑅(0) ACTION table?', NULL, '2', NULL, '3', NULL, '4', NULL, '5', NULL, 'D', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;
INSERT INTO "Question" ("id", "subjectId", "year", "questionType", "marks", "negativeMarks", "questionText", "questionImageUrl", "optionA", "optionAImageUrl", "optionB", "optionBImageUrl", "optionC", "optionCImageUrl", "optionD", "optionDImageUrl", "correctOption", "correctOptions", "numericalAnswer", "numericalRangeLow", "numericalRangeHigh", "explanation", "explanationImageUrl") VALUES (165, 45, 2026, 'MCQ', 2, 0.67, ' In the context of schema normalization in relational DBMS, consider a set F of
functional dependencies. The set of all functional dependencies implied by F is
called the closure of F. To compute the closure of F, Armstrong’s Axioms can be
applied. Consider 𝑋, 𝑌, and 𝑍 as sets of attributes over a relational schema. The three
rules of Armstrong’s Axioms are described as follows.
Reflexivity: If 𝑌 ⊆ 𝑋 , then 𝑋 → 𝑌
Augmentation: If 𝑋 → 𝑌, then 𝑋𝑍 → 𝑌𝑍 for any Z
Transitivity: If 𝑋 → 𝑌 and 𝑌 → 𝑍, then 𝑋 → 𝑍
The additional rule of Union is defined as follows.
Union: If 𝑋 → 𝑌 and 𝑋 → 𝑍, then 𝑋 → 𝑌𝑍
It can be proved that the additional rule of Union is also implied by the three rules
of Armstrong’s Axioms. Listed below are four combinations of these three rules.
Which one of these combinations is both necessary and sufficient for the proof ?
', NULL, 'Reflexivity, Augmentation, and Transitivity', NULL, 'Reflexivity and Augmentation', NULL, 'Transitivity', NULL, 'Augmentation and Transitivity', NULL, 'D', NULL, NULL, NULL, NULL, NULL, NULL) ON CONFLICT DO NOTHING;

-- Test (18 rows)
INSERT INTO "Test" ("id", "title", "creatorId", "duration", "isFullTest", "createdAt") VALUES ('325f909f-a338-4547-ad8b-5027404263ab', 'prac', 'cmn8j55up00002fttjp0qsg1z', 5, FALSE, 1774597588850) ON CONFLICT DO NOTHING;
INSERT INTO "Test" ("id", "title", "creatorId", "duration", "isFullTest", "createdAt") VALUES ('8926aca5-0d69-4c92-81c8-f888adc78b5f', 'happy', 'cmn8j55up00002fttjp0qsg1z', 5, FALSE, 1774616282077) ON CONFLICT DO NOTHING;
INSERT INTO "Test" ("id", "title", "creatorId", "duration", "isFullTest", "createdAt") VALUES ('0bc799b9-f310-464d-bf59-83f13166b39b', 'math ', 'cmn8j55up00002fttjp0qsg1z', 5, FALSE, 1774619129393) ON CONFLICT DO NOTHING;
INSERT INTO "Test" ("id", "title", "creatorId", "duration", "isFullTest", "createdAt") VALUES ('7d31b028-df42-4a83-bad5-2976e8ac6afe', 'testing', 'cmn8j55up00002fttjp0qsg1z', 5, FALSE, 1774619951978) ON CONFLICT DO NOTHING;
INSERT INTO "Test" ("id", "title", "creatorId", "duration", "isFullTest", "createdAt") VALUES ('2615e301-1a4a-403c-ac3d-1a7247182d0f', 'test', 'cmn8wr6240000emyiyi5eexf4', 10, FALSE, 1774620785876) ON CONFLICT DO NOTHING;
INSERT INTO "Test" ("id", "title", "creatorId", "duration", "isFullTest", "createdAt") VALUES ('3ab3f63a-8b05-41ef-ae53-270358ccc45f', 'full', 'cmn8wr6240000emyiyi5eexf4', 180, TRUE, 1774621227247) ON CONFLICT DO NOTHING;
INSERT INTO "Test" ("id", "title", "creatorId", "duration", "isFullTest", "createdAt") VALUES ('ca81ef6c-06e4-48da-af69-e924eac70108', '7', 'cmn8j55up00002fttjp0qsg1z', 30, FALSE, 1774621876386) ON CONFLICT DO NOTHING;
INSERT INTO "Test" ("id", "title", "creatorId", "duration", "isFullTest", "createdAt") VALUES ('5b58f97f-799b-4b71-a89a-f489d3809a7d', 'testingphaze', 'cmn8j55up00002fttjp0qsg1z', 180, TRUE, 1774640266160) ON CONFLICT DO NOTHING;
INSERT INTO "Test" ("id", "title", "creatorId", "duration", "isFullTest", "createdAt") VALUES ('211c3d69-a987-422f-8ad6-6a081a80900a', 'time', 'cmn8j55up00002fttjp0qsg1z', 5, FALSE, 1774641116077) ON CONFLICT DO NOTHING;
INSERT INTO "Test" ("id", "title", "creatorId", "duration", "isFullTest", "createdAt") VALUES ('e7059641-244e-45a4-b5a1-7f22ff353e03', 'testing', 'cmn8j55up00002fttjp0qsg1z', 30, FALSE, 1774641498773) ON CONFLICT DO NOTHING;
INSERT INTO "Test" ("id", "title", "creatorId", "duration", "isFullTest", "createdAt") VALUES ('8175b8c3-5020-414f-ac03-f0d62614580a', 'test again', 'cmn8j55up00002fttjp0qsg1z', 30, FALSE, 1774641757642) ON CONFLICT DO NOTHING;
INSERT INTO "Test" ("id", "title", "creatorId", "duration", "isFullTest", "createdAt") VALUES ('1f1d8d77-cb2d-40dd-b9e4-15caaf18ed18', 'test again', 'cmn8j55up00002fttjp0qsg1z', 30, FALSE, 1774642140348) ON CONFLICT DO NOTHING;
INSERT INTO "Test" ("id", "title", "creatorId", "duration", "isFullTest", "createdAt") VALUES ('6bc4057c-abda-4c0d-910c-84c7aff98560', 'test again', 'cmn8j55up00002fttjp0qsg1z', 30, FALSE, 1774642335317) ON CONFLICT DO NOTHING;
INSERT INTO "Test" ("id", "title", "creatorId", "duration", "isFullTest", "createdAt") VALUES ('bc4df44d-a91e-41f6-901a-8991143c1a9e', 'test', 'cmn8j55up00002fttjp0qsg1z', 30, FALSE, 1774642631562) ON CONFLICT DO NOTHING;
INSERT INTO "Test" ("id", "title", "creatorId", "duration", "isFullTest", "createdAt") VALUES ('34da0ead-da96-44ed-8ba0-85691b3cc58f', 'test again', 'cmn8j55up00002fttjp0qsg1z', 30, FALSE, 1774643475954) ON CONFLICT DO NOTHING;
INSERT INTO "Test" ("id", "title", "creatorId", "duration", "isFullTest", "createdAt") VALUES ('3d1b5c0b-d46e-4bfc-a83f-ee0e3550da09', 'practice', 'cmn8j55up00002fttjp0qsg1z', 30, FALSE, 1774643762802) ON CONFLICT DO NOTHING;
INSERT INTO "Test" ("id", "title", "creatorId", "duration", "isFullTest", "createdAt") VALUES ('7f9d4c62-275d-451d-9f5b-ed046f5fa786', 'practicer', 'cmn8j55up00002fttjp0qsg1z', 180, TRUE, 1774864158784) ON CONFLICT DO NOTHING;
INSERT INTO "Test" ("id", "title", "creatorId", "duration", "isFullTest", "createdAt") VALUES ('b070475a-388c-4061-8860-bbc5894fcdb4', 'test 1', 'cmn8j55up00002fttjp0qsg1z', 30, FALSE, 1775059868673) ON CONFLICT DO NOTHING;

-- TestQuestion (361 rows)
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (31, '325f909f-a338-4547-ad8b-5027404263ab', 59, 1) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (32, '325f909f-a338-4547-ad8b-5027404263ab', 56, 2) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (33, '325f909f-a338-4547-ad8b-5027404263ab', 57, 3) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (34, '325f909f-a338-4547-ad8b-5027404263ab', 62, 4) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (35, '325f909f-a338-4547-ad8b-5027404263ab', 55, 5) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (36, '325f909f-a338-4547-ad8b-5027404263ab', 61, 6) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (37, '325f909f-a338-4547-ad8b-5027404263ab', 58, 7) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (38, '325f909f-a338-4547-ad8b-5027404263ab', 60, 8) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (39, '8926aca5-0d69-4c92-81c8-f888adc78b5f', 90, 1) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (40, '8926aca5-0d69-4c92-81c8-f888adc78b5f', 104, 2) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (41, '8926aca5-0d69-4c92-81c8-f888adc78b5f', 106, 3) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (42, '8926aca5-0d69-4c92-81c8-f888adc78b5f', 57, 4) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (43, '8926aca5-0d69-4c92-81c8-f888adc78b5f', 100, 5) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (44, '8926aca5-0d69-4c92-81c8-f888adc78b5f', 95, 6) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (45, '8926aca5-0d69-4c92-81c8-f888adc78b5f', 96, 7) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (46, '8926aca5-0d69-4c92-81c8-f888adc78b5f', 88, 8) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (47, '8926aca5-0d69-4c92-81c8-f888adc78b5f', 105, 9) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (48, '8926aca5-0d69-4c92-81c8-f888adc78b5f', 101, 10) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (49, '0bc799b9-f310-464d-bf59-83f13166b39b', 102, 1) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (50, '0bc799b9-f310-464d-bf59-83f13166b39b', 114, 2) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (51, '0bc799b9-f310-464d-bf59-83f13166b39b', 86, 3) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (52, '0bc799b9-f310-464d-bf59-83f13166b39b', 113, 4) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (53, '0bc799b9-f310-464d-bf59-83f13166b39b', 66, 5) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (54, '0bc799b9-f310-464d-bf59-83f13166b39b', 67, 6) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (55, '0bc799b9-f310-464d-bf59-83f13166b39b', 65, 7) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (56, '0bc799b9-f310-464d-bf59-83f13166b39b', 74, 8) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (57, '7d31b028-df42-4a83-bad5-2976e8ac6afe', 55, 1) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (58, '7d31b028-df42-4a83-bad5-2976e8ac6afe', 85, 2) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (59, '7d31b028-df42-4a83-bad5-2976e8ac6afe', 114, 3) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (60, '7d31b028-df42-4a83-bad5-2976e8ac6afe', 88, 4) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (61, '7d31b028-df42-4a83-bad5-2976e8ac6afe', 119, 5) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (62, '7d31b028-df42-4a83-bad5-2976e8ac6afe', 100, 6) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (63, '7d31b028-df42-4a83-bad5-2976e8ac6afe', 118, 7) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (64, '7d31b028-df42-4a83-bad5-2976e8ac6afe', 111, 8) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (65, '7d31b028-df42-4a83-bad5-2976e8ac6afe', 93, 9) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (66, '7d31b028-df42-4a83-bad5-2976e8ac6afe', 61, 10) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (67, '7d31b028-df42-4a83-bad5-2976e8ac6afe', 99, 11) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (68, '7d31b028-df42-4a83-bad5-2976e8ac6afe', 62, 12) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (69, '7d31b028-df42-4a83-bad5-2976e8ac6afe', 77, 13) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (70, '7d31b028-df42-4a83-bad5-2976e8ac6afe', 68, 14) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (71, '7d31b028-df42-4a83-bad5-2976e8ac6afe', 94, 15) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (72, '2615e301-1a4a-403c-ac3d-1a7247182d0f', 65, 1) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (73, '2615e301-1a4a-403c-ac3d-1a7247182d0f', 96, 2) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (74, '2615e301-1a4a-403c-ac3d-1a7247182d0f', 56, 3) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (75, '2615e301-1a4a-403c-ac3d-1a7247182d0f', 71, 4) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (76, '2615e301-1a4a-403c-ac3d-1a7247182d0f', 101, 5) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (77, '2615e301-1a4a-403c-ac3d-1a7247182d0f', 106, 6) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (78, '2615e301-1a4a-403c-ac3d-1a7247182d0f', 86, 7) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (79, '2615e301-1a4a-403c-ac3d-1a7247182d0f', 99, 8) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (80, '2615e301-1a4a-403c-ac3d-1a7247182d0f', 80, 9) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (81, '2615e301-1a4a-403c-ac3d-1a7247182d0f', 115, 10) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (82, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 96, 1) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (83, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 68, 2) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (84, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 92, 3) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (85, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 104, 4) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (86, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 93, 5) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (87, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 102, 6) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (88, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 89, 7) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (89, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 55, 8) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (90, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 71, 9) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (91, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 108, 10) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (92, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 59, 11) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (93, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 88, 12) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (94, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 56, 13) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (95, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 112, 14) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (96, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 101, 15) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (97, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 105, 16) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (98, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 116, 17) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (99, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 106, 18) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (100, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 110, 19) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (101, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 81, 20) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (102, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 72, 21) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (103, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 65, 22) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (104, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 73, 23) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (105, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 97, 24) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (106, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 111, 25) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (107, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 113, 26) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (108, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 67, 27) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (109, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 58, 28) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (110, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 66, 29) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (111, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 64, 30) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (112, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 99, 31) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (113, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 98, 32) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (114, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 82, 33) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (115, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 80, 34) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (116, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 94, 35) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (117, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 119, 36) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (118, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 95, 37) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (119, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 76, 38) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (120, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 70, 39) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (121, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 78, 40) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (122, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 57, 41) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (123, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 114, 42) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (124, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 117, 43) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (125, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 63, 44) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (126, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 107, 45) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (127, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 85, 46) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (128, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 60, 47) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (129, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 79, 48) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (130, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 61, 49) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (131, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 120, 50) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (132, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 86, 51) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (133, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 103, 52) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (134, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 90, 53) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (135, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 62, 54) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (136, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 69, 55) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (137, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 75, 56) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (138, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 83, 57) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (139, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 115, 58) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (140, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 109, 59) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (141, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 118, 60) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (142, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 77, 61) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (143, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 121, 62) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (144, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 74, 63) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (145, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 100, 64) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (146, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 84, 65) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (147, 'ca81ef6c-06e4-48da-af69-e924eac70108', 111, 1) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (148, 'ca81ef6c-06e4-48da-af69-e924eac70108', 103, 2) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (149, 'ca81ef6c-06e4-48da-af69-e924eac70108', 117, 3) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (150, 'ca81ef6c-06e4-48da-af69-e924eac70108', 99, 4) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (151, 'ca81ef6c-06e4-48da-af69-e924eac70108', 90, 5) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (152, 'ca81ef6c-06e4-48da-af69-e924eac70108', 116, 6) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (153, 'ca81ef6c-06e4-48da-af69-e924eac70108', 83, 7) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (154, 'ca81ef6c-06e4-48da-af69-e924eac70108', 100, 8) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (155, 'ca81ef6c-06e4-48da-af69-e924eac70108', 101, 9) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (156, 'ca81ef6c-06e4-48da-af69-e924eac70108', 55, 10) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (157, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 55, 1) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (158, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 58, 2) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (159, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 59, 3) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (160, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 56, 4) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (161, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 57, 5) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (162, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 61, 6) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (163, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 63, 7) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (164, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 62, 8) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (165, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 60, 9) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (166, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 64, 10) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (167, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 68, 11) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (168, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 72, 12) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (169, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 71, 13) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (170, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 65, 14) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (171, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 69, 15) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (172, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 70, 16) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (173, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 66, 17) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (174, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 67, 18) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (175, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 81, 19) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (176, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 77, 20) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (177, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 85, 21) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (178, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 78, 22) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (179, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 73, 23) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (180, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 75, 24) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (181, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 80, 25) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (182, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 74, 26) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (183, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 82, 27) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (184, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 79, 28) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (185, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 84, 29) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (186, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 76, 30) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (187, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 83, 31) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (188, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 90, 32) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (189, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 86, 33) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (190, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 89, 34) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (191, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 88, 35) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (192, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 97, 36) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (193, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 101, 37) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (194, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 94, 38) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (195, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 99, 39) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (196, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 95, 40) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (197, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 98, 41) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (198, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 92, 42) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (199, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 96, 43) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (200, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 100, 44) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (201, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 93, 45) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (202, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 102, 46) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (203, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 107, 47) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (204, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 109, 48) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (205, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 110, 49) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (206, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 112, 50) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (207, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 105, 51) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (208, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 108, 52) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (209, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 106, 53) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (210, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 103, 54) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (211, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 104, 55) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (212, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 111, 56) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (213, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 118, 57) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (214, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 119, 58) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (215, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 117, 59) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (216, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 121, 60) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (217, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 116, 61) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (218, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 115, 62) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (219, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 113, 63) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (220, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 120, 64) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (221, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 114, 65) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (222, '211c3d69-a987-422f-8ad6-6a081a80900a', 66, 1) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (223, '211c3d69-a987-422f-8ad6-6a081a80900a', 58, 2) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (224, '211c3d69-a987-422f-8ad6-6a081a80900a', 68, 3) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (225, '211c3d69-a987-422f-8ad6-6a081a80900a', 81, 4) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (226, '211c3d69-a987-422f-8ad6-6a081a80900a', 74, 5) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (227, '211c3d69-a987-422f-8ad6-6a081a80900a', 79, 6) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (228, '211c3d69-a987-422f-8ad6-6a081a80900a', 78, 7) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (229, '211c3d69-a987-422f-8ad6-6a081a80900a', 84, 8) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (230, '211c3d69-a987-422f-8ad6-6a081a80900a', 88, 9) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (231, '211c3d69-a987-422f-8ad6-6a081a80900a', 101, 10) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (232, '211c3d69-a987-422f-8ad6-6a081a80900a', 100, 11) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (233, '211c3d69-a987-422f-8ad6-6a081a80900a', 93, 12) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (234, '211c3d69-a987-422f-8ad6-6a081a80900a', 64, 13) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (235, '211c3d69-a987-422f-8ad6-6a081a80900a', 105, 14) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (236, '211c3d69-a987-422f-8ad6-6a081a80900a', 113, 15) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (237, 'e7059641-244e-45a4-b5a1-7f22ff353e03', 55, 1) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (238, 'e7059641-244e-45a4-b5a1-7f22ff353e03', 58, 2) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (239, 'e7059641-244e-45a4-b5a1-7f22ff353e03', 62, 3) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (240, 'e7059641-244e-45a4-b5a1-7f22ff353e03', 65, 4) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (241, 'e7059641-244e-45a4-b5a1-7f22ff353e03', 72, 5) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (242, 'e7059641-244e-45a4-b5a1-7f22ff353e03', 83, 6) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (243, 'e7059641-244e-45a4-b5a1-7f22ff353e03', 88, 7) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (244, 'e7059641-244e-45a4-b5a1-7f22ff353e03', 101, 8) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (245, 'e7059641-244e-45a4-b5a1-7f22ff353e03', 93, 9) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (246, 'e7059641-244e-45a4-b5a1-7f22ff353e03', 95, 10) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (247, '8175b8c3-5020-414f-ac03-f0d62614580a', 63, 1) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (248, '8175b8c3-5020-414f-ac03-f0d62614580a', 77, 2) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (249, '8175b8c3-5020-414f-ac03-f0d62614580a', 100, 3) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (250, '8175b8c3-5020-414f-ac03-f0d62614580a', 93, 4) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (251, '8175b8c3-5020-414f-ac03-f0d62614580a', 96, 5) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (252, '8175b8c3-5020-414f-ac03-f0d62614580a', 97, 6) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (253, '8175b8c3-5020-414f-ac03-f0d62614580a', 98, 7) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (254, '8175b8c3-5020-414f-ac03-f0d62614580a', 110, 8) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (255, '8175b8c3-5020-414f-ac03-f0d62614580a', 106, 9) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (256, '8175b8c3-5020-414f-ac03-f0d62614580a', 118, 10) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (257, '1f1d8d77-cb2d-40dd-b9e4-15caaf18ed18', 56, 1) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (258, '1f1d8d77-cb2d-40dd-b9e4-15caaf18ed18', 64, 2) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (259, '1f1d8d77-cb2d-40dd-b9e4-15caaf18ed18', 61, 3) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (260, '1f1d8d77-cb2d-40dd-b9e4-15caaf18ed18', 72, 4) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (261, '1f1d8d77-cb2d-40dd-b9e4-15caaf18ed18', 71, 5) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (262, '1f1d8d77-cb2d-40dd-b9e4-15caaf18ed18', 67, 6) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (263, '1f1d8d77-cb2d-40dd-b9e4-15caaf18ed18', 83, 7) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (264, '1f1d8d77-cb2d-40dd-b9e4-15caaf18ed18', 80, 8) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (265, '1f1d8d77-cb2d-40dd-b9e4-15caaf18ed18', 81, 9) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (266, '1f1d8d77-cb2d-40dd-b9e4-15caaf18ed18', 74, 10) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (267, '1f1d8d77-cb2d-40dd-b9e4-15caaf18ed18', 89, 11) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (268, '1f1d8d77-cb2d-40dd-b9e4-15caaf18ed18', 86, 12) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (269, '1f1d8d77-cb2d-40dd-b9e4-15caaf18ed18', 101, 13) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (270, '1f1d8d77-cb2d-40dd-b9e4-15caaf18ed18', 102, 14) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (271, '1f1d8d77-cb2d-40dd-b9e4-15caaf18ed18', 105, 15) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (272, '1f1d8d77-cb2d-40dd-b9e4-15caaf18ed18', 104, 16) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (273, '1f1d8d77-cb2d-40dd-b9e4-15caaf18ed18', 120, 17) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (274, '1f1d8d77-cb2d-40dd-b9e4-15caaf18ed18', 114, 18) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (275, '1f1d8d77-cb2d-40dd-b9e4-15caaf18ed18', 115, 19) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (276, '1f1d8d77-cb2d-40dd-b9e4-15caaf18ed18', 117, 20) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (277, '6bc4057c-abda-4c0d-910c-84c7aff98560', 55, 1) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (278, '6bc4057c-abda-4c0d-910c-84c7aff98560', 59, 2) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (279, '6bc4057c-abda-4c0d-910c-84c7aff98560', 66, 3) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (280, '6bc4057c-abda-4c0d-910c-84c7aff98560', 83, 4) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (281, '6bc4057c-abda-4c0d-910c-84c7aff98560', 89, 5) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (282, '6bc4057c-abda-4c0d-910c-84c7aff98560', 92, 6) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (283, '6bc4057c-abda-4c0d-910c-84c7aff98560', 104, 7) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (284, '6bc4057c-abda-4c0d-910c-84c7aff98560', 106, 8) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (285, '6bc4057c-abda-4c0d-910c-84c7aff98560', 111, 9) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (286, '6bc4057c-abda-4c0d-910c-84c7aff98560', 116, 10) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (287, 'bc4df44d-a91e-41f6-901a-8991143c1a9e', 69, 1) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (288, 'bc4df44d-a91e-41f6-901a-8991143c1a9e', 77, 2) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (289, 'bc4df44d-a91e-41f6-901a-8991143c1a9e', 78, 3) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (290, 'bc4df44d-a91e-41f6-901a-8991143c1a9e', 90, 4) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (291, 'bc4df44d-a91e-41f6-901a-8991143c1a9e', 96, 5) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (292, 'bc4df44d-a91e-41f6-901a-8991143c1a9e', 107, 6) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (293, 'bc4df44d-a91e-41f6-901a-8991143c1a9e', 112, 7) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (294, 'bc4df44d-a91e-41f6-901a-8991143c1a9e', 111, 8) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (295, 'bc4df44d-a91e-41f6-901a-8991143c1a9e', 117, 9) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (296, 'bc4df44d-a91e-41f6-901a-8991143c1a9e', 115, 10) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (297, '34da0ead-da96-44ed-8ba0-85691b3cc58f', 57, 1) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (298, '34da0ead-da96-44ed-8ba0-85691b3cc58f', 61, 2) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (299, '34da0ead-da96-44ed-8ba0-85691b3cc58f', 66, 3) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (300, '34da0ead-da96-44ed-8ba0-85691b3cc58f', 75, 4) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (301, '34da0ead-da96-44ed-8ba0-85691b3cc58f', 80, 5) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (302, '34da0ead-da96-44ed-8ba0-85691b3cc58f', 79, 6) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (303, '34da0ead-da96-44ed-8ba0-85691b3cc58f', 90, 7) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (304, '34da0ead-da96-44ed-8ba0-85691b3cc58f', 104, 8) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (305, '34da0ead-da96-44ed-8ba0-85691b3cc58f', 121, 9) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (306, '34da0ead-da96-44ed-8ba0-85691b3cc58f', 117, 10) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (307, '3d1b5c0b-d46e-4bfc-a83f-ee0e3550da09', 57, 1) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (308, '3d1b5c0b-d46e-4bfc-a83f-ee0e3550da09', 59, 2) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (309, '3d1b5c0b-d46e-4bfc-a83f-ee0e3550da09', 55, 3) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (310, '3d1b5c0b-d46e-4bfc-a83f-ee0e3550da09', 66, 4) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (311, '3d1b5c0b-d46e-4bfc-a83f-ee0e3550da09', 78, 5) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (312, '3d1b5c0b-d46e-4bfc-a83f-ee0e3550da09', 81, 6) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (313, '3d1b5c0b-d46e-4bfc-a83f-ee0e3550da09', 73, 7) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (314, '3d1b5c0b-d46e-4bfc-a83f-ee0e3550da09', 83, 8) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (315, '3d1b5c0b-d46e-4bfc-a83f-ee0e3550da09', 103, 9) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (316, '3d1b5c0b-d46e-4bfc-a83f-ee0e3550da09', 110, 10) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (317, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 57, 1) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (318, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 122, 2) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (319, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 59, 3) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (320, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 124, 4) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (321, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 125, 5) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (322, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 63, 6) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (323, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 61, 7) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (324, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 64, 8) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (325, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 60, 9) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (326, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 130, 10) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (327, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 134, 11) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (328, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 141, 12) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (329, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 133, 13) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (330, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 139, 14) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (331, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 70, 15) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (332, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 144, 16) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (333, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 135, 17) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (334, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 68, 18) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (335, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 85, 19) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (336, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 147, 20) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (337, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 149, 21) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (338, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 82, 22) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (339, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 84, 23) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (340, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 146, 24) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (341, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 83, 25) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (342, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 77, 26) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (343, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 73, 27) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (344, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 155, 28) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (345, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 157, 29) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (346, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 154, 30) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (347, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 153, 31) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (348, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 86, 32) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (349, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 89, 33) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (350, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 90, 34) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (351, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 88, 35) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (352, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 160, 36) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (353, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 94, 37) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (354, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 97, 38) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (355, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 99, 39) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (356, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 163, 40) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (357, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 165, 41) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (358, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 161, 42) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (359, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 92, 43) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (360, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 162, 44) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (361, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 98, 45) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (362, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 101, 46) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (363, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 100, 47) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (364, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 96, 48) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (365, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 95, 49) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (366, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 107, 50) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (367, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 104, 51) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (368, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 103, 52) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (369, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 112, 53) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (370, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 106, 54) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (371, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 108, 55) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (372, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 105, 56) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (373, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 111, 57) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (374, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 113, 58) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (375, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 121, 59) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (376, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 118, 60) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (377, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 116, 61) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (378, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 115, 62) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (379, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 119, 63) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (380, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 120, 64) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (381, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 117, 65) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (382, 'b070475a-388c-4061-8860-bbc5894fcdb4', 65, 1) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (383, 'b070475a-388c-4061-8860-bbc5894fcdb4', 80, 2) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (384, 'b070475a-388c-4061-8860-bbc5894fcdb4', 146, 3) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (385, 'b070475a-388c-4061-8860-bbc5894fcdb4', 81, 4) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (386, 'b070475a-388c-4061-8860-bbc5894fcdb4', 89, 5) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (387, 'b070475a-388c-4061-8860-bbc5894fcdb4', 161, 6) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (388, 'b070475a-388c-4061-8860-bbc5894fcdb4', 99, 7) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (389, 'b070475a-388c-4061-8860-bbc5894fcdb4', 160, 8) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (390, 'b070475a-388c-4061-8860-bbc5894fcdb4', 112, 9) ON CONFLICT DO NOTHING;
INSERT INTO "TestQuestion" ("id", "testId", "questionId", "order") VALUES (391, 'b070475a-388c-4061-8860-bbc5894fcdb4', 119, 10) ON CONFLICT DO NOTHING;

-- TestAttempt (20 rows)
INSERT INTO "TestAttempt" ("id", "testId", "userId", "startedAt", "submittedAt", "score", "totalMarks") VALUES (3, '325f909f-a338-4547-ad8b-5027404263ab', 'cmn8j55up00002fttjp0qsg1z', 1774597596672, 1774597620839, -0.33, 11) ON CONFLICT DO NOTHING;
INSERT INTO "TestAttempt" ("id", "testId", "userId", "startedAt", "submittedAt", "score", "totalMarks") VALUES (4, '8926aca5-0d69-4c92-81c8-f888adc78b5f', 'cmn8wr6240000emyiyi5eexf4', 1774616361200, 1774616506028, 8.33, 17) ON CONFLICT DO NOTHING;
INSERT INTO "TestAttempt" ("id", "testId", "userId", "startedAt", "submittedAt", "score", "totalMarks") VALUES (5, '8926aca5-0d69-4c92-81c8-f888adc78b5f', 'cmn8j55up00002fttjp0qsg1z', 1774616534524, 1774616591571, 6.33, 17) ON CONFLICT DO NOTHING;
INSERT INTO "TestAttempt" ("id", "testId", "userId", "startedAt", "submittedAt", "score", "totalMarks") VALUES (6, '0bc799b9-f310-464d-bf59-83f13166b39b', 'cmn8j55up00002fttjp0qsg1z', 1774619132963, 1774619210498, 9, 11) ON CONFLICT DO NOTHING;
INSERT INTO "TestAttempt" ("id", "testId", "userId", "startedAt", "submittedAt", "score", "totalMarks") VALUES (7, '7d31b028-df42-4a83-bad5-2976e8ac6afe', 'cmn8j55up00002fttjp0qsg1z', 1774619955309, 1774620125189, 3, 25) ON CONFLICT DO NOTHING;
INSERT INTO "TestAttempt" ("id", "testId", "userId", "startedAt", "submittedAt", "score", "totalMarks") VALUES (8, '2615e301-1a4a-403c-ac3d-1a7247182d0f', 'cmn8wr6240000emyiyi5eexf4', 1774620789978, 1774620878425, 0, 15) ON CONFLICT DO NOTHING;
INSERT INTO "TestAttempt" ("id", "testId", "userId", "startedAt", "submittedAt", "score", "totalMarks") VALUES (9, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 'cmn8j55up00002fttjp0qsg1z', 1774621253131, 1774621341131, 4.33, 100) ON CONFLICT DO NOTHING;
INSERT INTO "TestAttempt" ("id", "testId", "userId", "startedAt", "submittedAt", "score", "totalMarks") VALUES (10, '3ab3f63a-8b05-41ef-ae53-270358ccc45f', 'cmn8wr6240000emyiyi5eexf4', 1774621349497, 1774621508491, 3.33, 100) ON CONFLICT DO NOTHING;
INSERT INTO "TestAttempt" ("id", "testId", "userId", "startedAt", "submittedAt", "score", "totalMarks") VALUES (11, 'ca81ef6c-06e4-48da-af69-e924eac70108', 'cmn8j55up00002fttjp0qsg1z', 1774621879043, NULL, NULL, 10) ON CONFLICT DO NOTHING;
INSERT INTO "TestAttempt" ("id", "testId", "userId", "startedAt", "submittedAt", "score", "totalMarks") VALUES (12, '5b58f97f-799b-4b71-a89a-f489d3809a7d', 'cmn8j55up00002fttjp0qsg1z', 1774640280842, 1774640678837, 35.99, 100) ON CONFLICT DO NOTHING;
INSERT INTO "TestAttempt" ("id", "testId", "userId", "startedAt", "submittedAt", "score", "totalMarks") VALUES (13, '211c3d69-a987-422f-8ad6-6a081a80900a', 'cmn8j55up00002fttjp0qsg1z', 1774641120032, 1774641162295, 0, 21) ON CONFLICT DO NOTHING;
INSERT INTO "TestAttempt" ("id", "testId", "userId", "startedAt", "submittedAt", "score", "totalMarks") VALUES (14, 'e7059641-244e-45a4-b5a1-7f22ff353e03', 'cmn8j55up00002fttjp0qsg1z', 1774641502844, 1774641565725, 0, 14) ON CONFLICT DO NOTHING;
INSERT INTO "TestAttempt" ("id", "testId", "userId", "startedAt", "submittedAt", "score", "totalMarks") VALUES (15, '8175b8c3-5020-414f-ac03-f0d62614580a', 'cmn8j55up00002fttjp0qsg1z', 1774641761649, 1774641846099, 8.99, 19) ON CONFLICT DO NOTHING;
INSERT INTO "TestAttempt" ("id", "testId", "userId", "startedAt", "submittedAt", "score", "totalMarks") VALUES (16, '1f1d8d77-cb2d-40dd-b9e4-15caaf18ed18', 'cmn8j55up00002fttjp0qsg1z', 1774642147965, 1774642162205, 0, 30) ON CONFLICT DO NOTHING;
INSERT INTO "TestAttempt" ("id", "testId", "userId", "startedAt", "submittedAt", "score", "totalMarks") VALUES (17, '6bc4057c-abda-4c0d-910c-84c7aff98560', 'cmn8j55up00002fttjp0qsg1z', 1774642340964, 1774642414264, 3, 15) ON CONFLICT DO NOTHING;
INSERT INTO "TestAttempt" ("id", "testId", "userId", "startedAt", "submittedAt", "score", "totalMarks") VALUES (18, 'bc4df44d-a91e-41f6-901a-8991143c1a9e', 'cmn8j55up00002fttjp0qsg1z', 1774642637880, 1774642831895, 10, 16) ON CONFLICT DO NOTHING;
INSERT INTO "TestAttempt" ("id", "testId", "userId", "startedAt", "submittedAt", "score", "totalMarks") VALUES (19, '34da0ead-da96-44ed-8ba0-85691b3cc58f', 'cmn8j55up00002fttjp0qsg1z', 1774643494479, 1774643515149, 3, 14) ON CONFLICT DO NOTHING;
INSERT INTO "TestAttempt" ("id", "testId", "userId", "startedAt", "submittedAt", "score", "totalMarks") VALUES (20, '3d1b5c0b-d46e-4bfc-a83f-ee0e3550da09', 'cmn8j55up00002fttjp0qsg1z', 1774643767505, 1774643779661, 1, 12) ON CONFLICT DO NOTHING;
INSERT INTO "TestAttempt" ("id", "testId", "userId", "startedAt", "submittedAt", "score", "totalMarks") VALUES (21, '7f9d4c62-275d-451d-9f5b-ed046f5fa786', 'cmn8j55up00002fttjp0qsg1z', 1774864171098, 1774864298718, 0, 100) ON CONFLICT DO NOTHING;
INSERT INTO "TestAttempt" ("id", "testId", "userId", "startedAt", "submittedAt", "score", "totalMarks") VALUES (22, 'b070475a-388c-4061-8860-bbc5894fcdb4', 'cmn8j55up00002fttjp0qsg1z', 1775059882251, 1775059987684, 0.99, 15) ON CONFLICT DO NOTHING;

-- Response (426 rows)
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (41, 3, 55, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (42, 3, 56, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (43, 3, 57, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (44, 3, 58, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (45, 3, 59, 'B', NULL, NULL, -0.33) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (46, 3, 60, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (47, 3, 61, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (48, 3, 62, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (49, 4, 57, 'B', NULL, NULL, -0.33) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (50, 4, 88, NULL, NULL, 11, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (51, 4, 90, NULL, NULL, 6, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (52, 4, 95, 'B', NULL, NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (53, 4, 96, 'B', NULL, NULL, -0.67) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (54, 4, 100, 'C', NULL, NULL, -0.67) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (55, 4, 101, 'B', NULL, NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (56, 4, 104, NULL, 'B,D', NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (57, 4, 105, NULL, 'B,C,D', NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (58, 4, 106, NULL, 'B,D', NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (59, 5, 57, 'A', NULL, NULL, -0.33) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (60, 5, 88, NULL, NULL, 11, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (61, 5, 90, NULL, NULL, 6, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (62, 5, 95, 'B', NULL, NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (63, 5, 96, 'B', NULL, NULL, -0.67) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (64, 5, 100, 'C', NULL, NULL, -0.67) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (65, 5, 101, 'B', NULL, NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (66, 5, 104, NULL, 'B,C', NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (67, 5, 105, NULL, 'B,C', NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (68, 5, 106, NULL, 'B,D', NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (69, 6, 65, 'B', NULL, NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (70, 6, 66, 'A', NULL, NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (71, 6, 67, 'A', NULL, NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (72, 6, 74, NULL, 'A,C,D', NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (73, 6, 86, NULL, NULL, 3.4, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (74, 6, 102, NULL, 'A,C,D', NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (75, 6, 113, NULL, NULL, 34, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (76, 6, 114, NULL, NULL, 4.26, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (77, 7, 55, 'C', NULL, NULL, -0.33) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (78, 7, 61, 'D', NULL, NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (79, 7, 62, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (80, 7, 68, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (81, 7, 77, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (82, 7, 85, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (83, 7, 88, NULL, NULL, 67, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (84, 7, 93, 'B', NULL, NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (85, 7, 94, 'C', NULL, NULL, -0.67) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (86, 7, 99, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (87, 7, 100, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (88, 7, 111, NULL, 'C,D', NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (89, 7, 114, NULL, NULL, 56, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (90, 7, 118, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (91, 7, 119, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (92, 8, 56, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (93, 8, 65, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (94, 8, 71, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (95, 8, 80, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (96, 8, 86, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (97, 8, 96, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (98, 8, 99, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (99, 8, 101, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (100, 8, 106, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (101, 8, 115, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (102, 9, 55, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (103, 9, 56, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (104, 9, 57, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (105, 9, 58, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (106, 9, 59, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (107, 9, 60, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (108, 9, 61, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (109, 9, 62, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (110, 9, 63, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (111, 9, 64, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (112, 9, 65, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (113, 9, 66, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (114, 9, 67, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (115, 9, 68, 'B', NULL, NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (116, 9, 69, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (117, 9, 70, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (118, 9, 71, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (119, 9, 72, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (120, 9, 73, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (121, 9, 74, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (122, 9, 75, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (123, 9, 76, NULL, 'B', NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (124, 9, 77, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (125, 9, 78, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (126, 9, 79, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (127, 9, 80, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (128, 9, 81, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (129, 9, 82, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (130, 9, 83, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (131, 9, 84, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (132, 9, 85, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (133, 9, 86, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (134, 9, 88, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (135, 9, 89, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (136, 9, 90, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (137, 9, 92, 'C', NULL, NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (138, 9, 93, 'B', NULL, NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (139, 9, 94, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (140, 9, 95, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (141, 9, 96, 'B', NULL, NULL, -0.67) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (142, 9, 97, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (143, 9, 98, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (144, 9, 99, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (145, 9, 100, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (146, 9, 101, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (147, 9, 102, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (148, 9, 103, NULL, 'B', NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (149, 9, 104, NULL, 'A', NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (150, 9, 105, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (151, 9, 106, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (152, 9, 107, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (153, 9, 108, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (154, 9, 109, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (155, 9, 110, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (156, 9, 111, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (157, 9, 112, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (158, 9, 113, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (159, 9, 114, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (160, 9, 115, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (161, 9, 116, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (162, 9, 117, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (163, 9, 118, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (164, 9, 119, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (165, 9, 120, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (166, 9, 121, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (167, 10, 55, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (168, 10, 56, 'C', NULL, NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (169, 10, 57, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (170, 10, 58, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (171, 10, 59, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (172, 10, 60, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (173, 10, 61, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (174, 10, 62, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (175, 10, 63, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (176, 10, 64, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (177, 10, 65, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (178, 10, 66, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (179, 10, 67, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (180, 10, 68, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (181, 10, 69, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (182, 10, 70, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (183, 10, 71, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (184, 10, 72, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (185, 10, 73, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (186, 10, 74, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (187, 10, 75, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (188, 10, 76, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (189, 10, 77, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (190, 10, 78, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (191, 10, 79, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (192, 10, 80, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (193, 10, 81, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (194, 10, 82, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (195, 10, 83, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (196, 10, 84, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (197, 10, 85, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (198, 10, 86, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (199, 10, 88, NULL, NULL, 11, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (200, 10, 89, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (201, 10, 90, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (202, 10, 92, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (203, 10, 93, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (204, 10, 94, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (205, 10, 95, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (206, 10, 96, 'B', NULL, NULL, -0.67) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (207, 10, 97, 'A', NULL, NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (208, 10, 98, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (209, 10, 99, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (210, 10, 100, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (211, 10, 101, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (212, 10, 102, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (213, 10, 103, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (214, 10, 104, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (215, 10, 105, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (216, 10, 106, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (217, 10, 107, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (218, 10, 108, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (219, 10, 109, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (220, 10, 110, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (221, 10, 111, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (222, 10, 112, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (223, 10, 113, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (224, 10, 114, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (225, 10, 115, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (226, 10, 116, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (227, 10, 117, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (228, 10, 118, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (229, 10, 119, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (230, 10, 120, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (231, 10, 121, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (232, 12, 55, 'B', NULL, NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (233, 12, 56, 'C', NULL, NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (234, 12, 57, 'C', NULL, NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (235, 12, 58, 'D', NULL, NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (236, 12, 59, 'C', NULL, NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (237, 12, 60, 'B', NULL, NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (238, 12, 61, 'D', NULL, NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (239, 12, 62, 'B', NULL, NULL, -0.67) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (240, 12, 63, 'C', NULL, NULL, -0.67) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (241, 12, 64, 'C', NULL, NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (242, 12, 65, 'B', NULL, NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (243, 12, 66, 'A', NULL, NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (244, 12, 67, 'A', NULL, NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (245, 12, 68, 'B', NULL, NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (246, 12, 69, 'D', NULL, NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (247, 12, 70, 'D', NULL, NULL, -0.33) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (248, 12, 71, 'A', NULL, NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (249, 12, 72, 'D', NULL, NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (250, 12, 73, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (251, 12, 74, NULL, 'A,C,D', NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (252, 12, 75, NULL, 'B,D', NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (253, 12, 76, NULL, 'A,D', NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (254, 12, 77, NULL, 'B,C', NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (255, 12, 78, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (256, 12, 79, NULL, 'A,B,D', NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (257, 12, 80, NULL, 'B,D', NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (258, 12, 81, NULL, 'A', NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (259, 12, 82, NULL, 'D', NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (260, 12, 83, NULL, 'A,C', NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (261, 12, 84, NULL, 'B', NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (262, 12, 85, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (263, 12, 86, NULL, NULL, 3, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (264, 12, 88, NULL, NULL, 11, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (265, 12, 89, NULL, NULL, 9, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (266, 12, 90, NULL, NULL, 6, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (267, 12, 92, 'C', NULL, NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (268, 12, 93, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (269, 12, 94, 'A', NULL, NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (270, 12, 95, 'B', NULL, NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (271, 12, 96, 'B', NULL, NULL, -0.67) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (272, 12, 97, 'A', NULL, NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (273, 12, 98, 'D', NULL, NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (274, 12, 99, 'B', NULL, NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (275, 12, 100, 'C', NULL, NULL, -0.67) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (276, 12, 101, 'B', NULL, NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (277, 12, 102, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (278, 12, 103, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (279, 12, 104, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (280, 12, 105, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (281, 12, 106, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (282, 12, 107, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (283, 12, 108, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (284, 12, 109, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (285, 12, 110, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (286, 12, 111, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (287, 12, 112, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (288, 12, 113, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (289, 12, 114, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (290, 12, 115, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (291, 12, 116, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (292, 12, 117, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (293, 12, 118, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (294, 12, 119, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (295, 12, 120, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (296, 12, 121, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (297, 13, 58, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (298, 13, 64, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (299, 13, 66, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (300, 13, 68, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (301, 13, 74, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (302, 13, 78, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (303, 13, 79, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (304, 13, 81, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (305, 13, 84, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (306, 13, 88, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (307, 13, 93, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (308, 13, 100, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (309, 13, 101, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (310, 13, 105, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (311, 13, 113, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (312, 14, 55, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (313, 14, 58, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (314, 14, 62, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (315, 14, 65, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (316, 14, 72, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (317, 14, 83, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (318, 14, 88, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (319, 14, 93, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (320, 14, 95, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (321, 14, 101, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (322, 15, 63, 'A', NULL, NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (323, 15, 77, NULL, 'B,C', NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (324, 15, 93, 'C', NULL, NULL, -0.67) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (325, 15, 96, 'B', NULL, NULL, -0.67) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (326, 15, 97, 'A', NULL, NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (327, 15, 98, 'D', NULL, NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (328, 15, 100, 'C', NULL, NULL, -0.67) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (329, 15, 106, NULL, 'B', NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (330, 15, 110, NULL, 'B,C', NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (331, 15, 118, NULL, NULL, 7, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (332, 16, 56, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (333, 16, 61, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (334, 16, 64, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (335, 16, 67, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (336, 16, 71, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (337, 16, 72, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (338, 16, 74, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (339, 16, 80, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (340, 16, 81, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (341, 16, 83, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (342, 16, 86, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (343, 16, 89, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (344, 16, 101, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (345, 16, 102, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (346, 16, 104, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (347, 16, 105, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (348, 16, 114, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (349, 16, 115, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (350, 16, 117, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (351, 16, 120, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (352, 17, 55, 'B', NULL, NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (353, 17, 59, 'C', NULL, NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (354, 17, 66, 'A', NULL, NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (355, 17, 83, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (356, 17, 89, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (357, 17, 92, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (358, 17, 104, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (359, 17, 106, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (360, 17, 111, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (361, 17, 116, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (362, 18, 69, 'D', NULL, NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (363, 18, 77, NULL, 'B,C', NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (364, 18, 78, NULL, 'C', NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (365, 18, 90, NULL, NULL, 6, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (366, 18, 96, 'D', NULL, NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (367, 18, 107, NULL, 'C', NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (368, 18, 111, NULL, 'C', NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (369, 18, 112, NULL, 'B,C', NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (370, 18, 115, NULL, NULL, 77.3, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (371, 18, 117, NULL, NULL, 16384, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (372, 19, 57, 'C', NULL, NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (373, 19, 61, 'D', NULL, NULL, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (374, 19, 66, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (375, 19, 75, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (376, 19, 79, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (377, 19, 80, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (378, 19, 90, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (379, 19, 104, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (380, 19, 117, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (381, 19, 121, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (382, 20, 55, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (383, 20, 57, 'C', NULL, NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (384, 20, 59, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (385, 20, 66, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (386, 20, 73, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (387, 20, 78, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (388, 20, 81, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (389, 20, 83, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (390, 20, 103, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (391, 20, 110, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (392, 21, 57, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (393, 21, 59, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (394, 21, 60, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (395, 21, 61, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (396, 21, 63, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (397, 21, 64, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (398, 21, 68, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (399, 21, 70, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (400, 21, 73, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (401, 21, 77, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (402, 21, 82, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (403, 21, 83, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (404, 21, 84, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (405, 21, 85, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (406, 21, 86, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (407, 21, 88, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (408, 21, 89, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (409, 21, 90, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (410, 21, 92, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (411, 21, 94, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (412, 21, 95, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (413, 21, 96, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (414, 21, 97, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (415, 21, 98, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (416, 21, 99, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (417, 21, 100, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (418, 21, 101, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (419, 21, 103, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (420, 21, 104, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (421, 21, 105, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (422, 21, 106, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (423, 21, 107, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (424, 21, 108, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (425, 21, 111, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (426, 21, 112, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (427, 21, 113, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (428, 21, 115, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (429, 21, 116, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (430, 21, 117, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (431, 21, 118, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (432, 21, 119, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (433, 21, 120, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (434, 21, 121, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (435, 21, 122, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (436, 21, 124, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (437, 21, 125, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (438, 21, 130, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (439, 21, 133, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (440, 21, 134, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (441, 21, 135, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (442, 21, 139, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (443, 21, 141, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (444, 21, 144, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (445, 21, 146, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (446, 21, 147, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (447, 21, 149, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (448, 21, 153, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (449, 21, 154, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (450, 21, 155, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (451, 21, 157, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (452, 21, 160, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (453, 21, 161, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (454, 21, 162, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (455, 21, 163, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (456, 21, 165, NULL, NULL, NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (457, 22, 65, 'B', NULL, NULL, 1) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (458, 22, 80, NULL, 'B', NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (459, 22, 81, NULL, 'A,D', NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (460, 22, 89, NULL, NULL, 20, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (461, 22, 99, 'A', NULL, NULL, -0.67) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (462, 22, 112, NULL, 'C', NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (463, 22, 119, NULL, NULL, 4, 2) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (464, 22, 146, NULL, 'D', NULL, 0) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (465, 22, 160, 'D', NULL, NULL, -0.67) ON CONFLICT DO NOTHING;
INSERT INTO "Response" ("id", "attemptId", "questionId", "selectedOption", "selectedOptions", "numericalAnswer", "marksAwarded") VALUES (466, 22, 161, 'C', NULL, NULL, -0.67) ON CONFLICT DO NOTHING;

-- No data in Feedback
-- Reset sequences for auto-increment columns
SELECT setval(pg_get_serial_sequence('"Branch"', 'id'), COALESCE((SELECT MAX(id) FROM "Branch"), 0) + 1, false);
SELECT setval(pg_get_serial_sequence('"Subject"', 'id'), COALESCE((SELECT MAX(id) FROM "Subject"), 0) + 1, false);
SELECT setval(pg_get_serial_sequence('"Question"', 'id'), COALESCE((SELECT MAX(id) FROM "Question"), 0) + 1, false);
SELECT setval(pg_get_serial_sequence('"TestQuestion"', 'id'), COALESCE((SELECT MAX(id) FROM "TestQuestion"), 0) + 1, false);
SELECT setval(pg_get_serial_sequence('"TestAttempt"', 'id'), COALESCE((SELECT MAX(id) FROM "TestAttempt"), 0) + 1, false);
SELECT setval(pg_get_serial_sequence('"Response"', 'id'), COALESCE((SELECT MAX(id) FROM "Response"), 0) + 1, false);
SELECT setval(pg_get_serial_sequence('"Feedback"', 'id'), COALESCE((SELECT MAX(id) FROM "Feedback"), 0) + 1, false);

COMMIT;
