-- seed.sql
-- Wait for user creation (this would usually be via auth)
INSERT INTO users (id, email, role) VALUES 
('11111111-1111-1111-1111-111111111111', 'student@example.com', 'student');

INSERT INTO student_profiles (id, user_id, name, roll_number, college, branch, year, target_role, streak) VALUES
('22222222-2222-2222-2222-222222222222', '11111111-1111-1111-1111-111111111111', 'Ananya Rao', '20B91A0512', 'Vignan Institute of Technology', 'CSE', '3rd Year', 'Full Stack Developer', 14);

INSERT INTO roadmap_stages (id, label, sort_order, status) VALUES
('foundation', 'Foundation', 1, 'done'),
('intermediate', 'Intermediate', 2, 'done'),
('advanced', 'Advanced', 3, 'progress'),
('placement', 'Placement Preparation', 4, 'progress'),
('career', 'Career Ready', 5, 'locked'),
('jobready', 'Job Ready', 6, 'locked');

INSERT INTO courses (name, category, total_topics) VALUES 
('Data Structures & Algorithms', 'DSA', 42),
('DBMS & SQL', 'Core CS', 24),
('Operating Systems', 'Core CS', 20),
('Computer Networks', 'Core CS', 18),
('Java Programming', 'Programming', 30),
('React & Full-Stack Dev', 'Development', 26);

INSERT INTO aptitude_topics (name, mastery, shortcut_text) VALUES
('Percentages', 88, 'x% of y = y% of x — pick whichever is easier to compute.'),
('Time, Speed & Distance', 71, 'Convert km/h to m/s by multiplying by 5/18.'),
('Time and Work', 64, 'Combined work rate = sum of individual rates (1/days).'),
('Profit and Loss', 79, 'Successive % change = a + b + (ab/100).'),
('Permutation & Combination', 52, 'Order matters → nPr. Order doesn''t → nCr.'),
('Data Interpretation', 69, 'Estimate with rounded figures before exact calculation.'),
('Logical Reasoning', 74, 'Draw the arrangement — don''t solve seating puzzles in your head.'),
('Number System', 83, 'Divisibility by 11: alternating digit sum must be a multiple of 11.');

INSERT INTO question_bank (company, year, topic, difficulty, question, answer, shortcut, solved) VALUES
('TCS', 2025, 'Aptitude', 'Easy', 'A shopkeeper marks an item 40% above cost price and gives a 25% discount. Find the profit percentage.', '5%', 'Net % change = 40 - 25 - (40*25/100) = 5%', true),
('Infosys', 2025, 'DSA', 'Medium', 'Given a rotated sorted array, find the minimum element in O(log n).', 'Binary search on the rotation point', 'Compare the mid element with the rightmost element.', false),
('Wipro', 2024, 'DBMS', 'Medium', 'Explain the difference between 2NF and 3NF with an example.', '3NF additionally removes transitive dependency on the primary key', null, true),
('Amazon', 2025, 'DSA', 'Hard', 'Design a data structure that supports insert, delete and getRandom in O(1) average time.', 'HashMap of value to index + array with swap-and-pop delete', null, false);

INSERT INTO companies (name, role, ctc, prep_pct) VALUES
('TCS', 'Ninja / Digital', '3.36 – 7 LPA', 72),
('Infosys', 'SE / Specialist Programmer', '3.6 – 9.5 LPA', 58),
('Wipro', 'Elite / Turbo', '3.5 – 6.5 LPA', 45),
('Amazon', 'SDE-1', '12 – 20 LPA', 30),
('Accenture', 'ASE', '4.5 LPA', 66),
('Cognizant', 'GenC', '4 – 6.5 LPA', 51);

-- Note: In a real app, IDs from the courses tables would be fetched, mapped and inserted properly into progress tables, etc.
-- This serves as generic seed structure based on the previous mock data.
