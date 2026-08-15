require('dotenv').config();
const express = require('express');
const cors = require('cors');

const app = express();
const PORT = process.env.PORT || 5000;

app.use(cors());
app.use(express.json());

// Routes
const studentsRoute = require('./routes/students');
const coursesRoute = require('./routes/courses');
const roadmapRoute = require('./routes/roadmap');
const aptitudeRoute = require('./routes/aptitude');
const questionsRoute = require('./routes/questions');
const companiesRoute = require('./routes/companies');
const codingRoute = require('./routes/coding');
const projectsRoute = require('./routes/projects');
const mockTestsRoute = require('./routes/mockTests');
const interviewRoute = require('./routes/interview');
const readinessRoute = require('./routes/readiness');
const jobsRoute = require('./routes/jobs');

app.use('/api/students', studentsRoute);
app.use('/api/courses', coursesRoute);
app.use('/api/roadmap', roadmapRoute);
app.use('/api/aptitude', aptitudeRoute);
app.use('/api/questions', questionsRoute);
app.use('/api/companies', companiesRoute);
app.use('/api/coding', codingRoute);
app.use('/api/projects', projectsRoute);
app.use('/api/mocktests', mockTestsRoute);
app.use('/api/interview', interviewRoute);
app.use('/api/readiness', readinessRoute);
app.use('/api/jobs', jobsRoute);

app.get('/api/health', (req, res) => {
  res.json({ status: 'ok', msg: 'Campus2Career API running' });
});

app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});
