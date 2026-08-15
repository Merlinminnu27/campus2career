-- schema.sql
-- Table creations for Campus2Career

CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

CREATE TABLE users (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  email VARCHAR(255) UNIQUE NOT NULL,
  role VARCHAR(50) DEFAULT 'student' CHECK (role IN ('student', 'recruiter', 'admin')),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE student_profiles (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  name VARCHAR(255) NOT NULL,
  roll_number VARCHAR(50) UNIQUE NOT NULL,
  college VARCHAR(255),
  branch VARCHAR(100),
  year VARCHAR(50),
  target_role VARCHAR(255),
  cgpa DECIMAL(3, 2),
  backlogs INTEGER DEFAULT 0,
  streak INTEGER DEFAULT 0,
  prep_hours VARCHAR(100)
);

CREATE TABLE roadmap_stages (
  id VARCHAR(50) PRIMARY KEY,
  label VARCHAR(255) NOT NULL,
  sort_order INTEGER NOT NULL,
  status VARCHAR(50) DEFAULT 'locked' CHECK (status IN ('done', 'progress', 'locked'))
);

CREATE TABLE roadmap_stage_topics (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  stage_id VARCHAR(50) REFERENCES roadmap_stages(id) ON DELETE CASCADE,
  topic_name VARCHAR(255) NOT NULL
);

CREATE TABLE courses (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name VARCHAR(255) NOT NULL,
  category VARCHAR(100) NOT NULL,
  total_topics INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE student_course_progress (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  student_id UUID REFERENCES student_profiles(id) ON DELETE CASCADE,
  course_id UUID REFERENCES courses(id) ON DELETE CASCADE,
  completed_topics INTEGER DEFAULT 0,
  UNIQUE(student_id, course_id)
);

CREATE TABLE aptitude_topics (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name VARCHAR(255) NOT NULL,
  mastery INTEGER DEFAULT 0,
  shortcut_text TEXT
);

CREATE TABLE question_bank (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  company VARCHAR(100),
  year INTEGER,
  topic VARCHAR(100),
  difficulty VARCHAR(50),
  question TEXT NOT NULL,
  answer TEXT NOT NULL,
  shortcut TEXT,
  solved BOOLEAN DEFAULT FALSE
);

CREATE TABLE companies (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name VARCHAR(255) NOT NULL UNIQUE,
  role VARCHAR(255),
  ctc VARCHAR(100),
  prep_pct INTEGER DEFAULT 0
);

CREATE TABLE company_rounds (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  company_id UUID REFERENCES companies(id) ON DELETE CASCADE,
  round_name VARCHAR(255) NOT NULL,
  round_order INTEGER NOT NULL
);

CREATE TABLE coding_problems (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  title VARCHAR(255) NOT NULL,
  difficulty VARCHAR(50),
  topic VARCHAR(100)
);

CREATE TABLE coding_problem_companies (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  problem_id UUID REFERENCES coding_problems(id) ON DELETE CASCADE,
  company_name VARCHAR(255) NOT NULL
);

CREATE TABLE student_coding_progress (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  student_id UUID REFERENCES student_profiles(id) ON DELETE CASCADE,
  problem_id UUID REFERENCES coding_problems(id) ON DELETE CASCADE,
  solved BOOLEAN DEFAULT FALSE,
  UNIQUE(student_id, problem_id)
);

CREATE TABLE projects (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name VARCHAR(255) NOT NULL,
  level VARCHAR(50),
  stack VARCHAR(255),
  status VARCHAR(100) DEFAULT 'Not Started'
);

CREATE TABLE mock_tests (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name VARCHAR(255) NOT NULL,
  type VARCHAR(100),
  total_questions INTEGER NOT NULL,
  duration_minutes INTEGER NOT NULL
);

CREATE TABLE student_mock_results (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  student_id UUID REFERENCES student_profiles(id) ON DELETE CASCADE,
  test_id UUID REFERENCES mock_tests(id) ON DELETE CASCADE,
  score INTEGER,
  attempt_number INTEGER DEFAULT 0
);

CREATE TABLE interview_questions (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  category VARCHAR(100) NOT NULL,
  question_text TEXT NOT NULL
);

CREATE TABLE readiness_scores (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  student_id UUID REFERENCES student_profiles(id) ON DELETE CASCADE,
  dimension VARCHAR(100) NOT NULL,
  score_value INTEGER DEFAULT 0,
  UNIQUE(student_id, dimension)
);

CREATE TABLE jobs (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  company VARCHAR(255) NOT NULL,
  role VARCHAR(255) NOT NULL,
  location VARCHAR(255),
  ctc VARCHAR(100),
  match_pct INTEGER DEFAULT 0,
  eligible BOOLEAN DEFAULT FALSE,
  deadline DATE
);

CREATE TABLE applications (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  student_id UUID REFERENCES student_profiles(id) ON DELETE CASCADE,
  job_id UUID REFERENCES jobs(id) ON DELETE CASCADE,
  status VARCHAR(100) DEFAULT 'Applied',
  applied_date DATE DEFAULT CURRENT_DATE,
  UNIQUE(student_id, job_id)
);

CREATE TABLE daily_goals (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  student_id UUID REFERENCES student_profiles(id) ON DELETE CASCADE,
  description VARCHAR(255) NOT NULL,
  completed BOOLEAN DEFAULT FALSE,
  goal_date DATE DEFAULT CURRENT_DATE
);
