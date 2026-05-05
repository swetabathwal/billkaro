-- ============================================================
-- BillKaro — Seed Data
-- SAC Codes for Indian Freelancer Services
-- Run AFTER schema.sql
-- ============================================================

INSERT INTO sac_codes (service_name, service_category, sac_code, description, gst_rate, is_popular, sort_order) VALUES

-- Technology
('Web Development', 'Technology', '998314', 'IT design and development services', 18.00, TRUE, 1),
('App Development', 'Technology', '998314', 'Mobile application development services', 18.00, TRUE, 2),
('UI/UX Design', 'Technology', '998314', 'IT design services including UI/UX', 18.00, TRUE, 3),
('Software Consulting', 'Technology', '998311', 'IT management consulting services', 18.00, TRUE, 4),
('DevOps / Cloud Setup', 'Technology', '998313', 'IT infrastructure management services', 18.00, FALSE, 5),
('Cybersecurity', 'Technology', '998313', 'IT security management services', 18.00, FALSE, 6),
('Data Analytics', 'Technology', '998314', 'Data processing and analytics services', 18.00, FALSE, 7),
('Machine Learning / AI', 'Technology', '998314', 'Artificial intelligence development services', 18.00, FALSE, 8),
('QA Testing', 'Technology', '998314', 'Software testing and QA services', 18.00, FALSE, 9),
('WordPress Development', 'Technology', '998314', 'Web development services', 18.00, TRUE, 10),

-- Creative
('Graphic Design', 'Creative', '998392', 'Graphic design and illustration services', 18.00, TRUE, 11),
('Logo Design', 'Creative', '998392', 'Graphic design services — logo creation', 18.00, TRUE, 12),
('Video Editing', 'Creative', '998391', 'Film/video production editing services', 18.00, TRUE, 13),
('Motion Graphics', 'Creative', '998391', 'Animation and motion graphics production', 18.00, FALSE, 14),
('Photography', 'Creative', '999000', 'Photography services', 18.00, TRUE, 15),
('Videography', 'Creative', '999000', 'Videography and cinematography services', 18.00, FALSE, 16),
('3D Modeling', 'Creative', '998392', '3D design and modeling services', 18.00, FALSE, 17),
('Illustration', 'Creative', '998392', 'Illustration and drawing services', 18.00, FALSE, 18),
('Brand Identity Design', 'Creative', '998392', 'Branding and visual identity services', 18.00, TRUE, 19),

-- Content & Writing
('Content Writing', 'Content', '998439', 'Content creation and writing services', 18.00, TRUE, 20),
('Copywriting', 'Content', '998439', 'Advertising and marketing copywriting', 18.00, TRUE, 21),
('Technical Writing', 'Content', '998439', 'Technical documentation services', 18.00, FALSE, 22),
('Ghostwriting', 'Content', '998439', 'Writing services — ghostwriting', 18.00, FALSE, 23),
('Proofreading & Editing', 'Content', '998439', 'Editing and proofreading services', 18.00, FALSE, 24),
('Translation', 'Content', '998441', 'Translation and interpretation services', 18.00, FALSE, 25),
('Scriptwriting', 'Content', '998391', 'Script and screenplay writing services', 18.00, FALSE, 26),

-- Marketing & Social
('Digital Marketing', 'Marketing', '998361', 'Digital/internet marketing services', 18.00, TRUE, 27),
('Social Media Management', 'Marketing', '998361', 'Social media marketing services', 18.00, TRUE, 28),
('SEO Services', 'Marketing', '998361', 'Search engine optimization services', 18.00, TRUE, 29),
('Email Marketing', 'Marketing', '998361', 'Email marketing campaign services', 18.00, FALSE, 30),
('PPC / Ads Management', 'Marketing', '998361', 'Pay-per-click advertising management', 18.00, FALSE, 31),
('Influencer Marketing', 'Marketing', '998361', 'Influencer marketing services', 18.00, FALSE, 32),
('Performance Marketing', 'Marketing', '998361', 'Performance-based marketing services', 18.00, FALSE, 33),

-- Consulting & Professional
('Business Consulting', 'Consulting', '998311', 'Management consulting services', 18.00, TRUE, 34),
('HR Consulting', 'Consulting', '998311', 'Human resource consulting services', 18.00, FALSE, 35),
('Financial Consulting', 'Consulting', '998311', 'Financial advisory and consulting', 18.00, FALSE, 36),
('Legal Consulting', 'Consulting', '998311', 'Legal advisory services', 18.00, FALSE, 37),
('Training & Coaching', 'Consulting', '999294', 'Educational and training services', 18.00, TRUE, 38),
('Mentoring', 'Consulting', '999294', 'Professional mentoring services', 18.00, FALSE, 39),

-- Audio / Music
('Music Production', 'Audio', '999261', 'Music composition and production', 18.00, FALSE, 40),
('Podcast Production', 'Audio', '998391', 'Audio production and editing services', 18.00, FALSE, 41),
('Voice Over', 'Audio', '999291', 'Voice acting and voice-over services', 18.00, FALSE, 42),
('Sound Design', 'Audio', '999261', 'Sound design and audio engineering', 18.00, FALSE, 43),

-- Other
('Virtual Assistant', 'Other', '998519', 'Administrative support services', 18.00, TRUE, 44),
('Research Services', 'Other', '998311', 'Research and analysis services', 18.00, FALSE, 45),
('Event Management', 'Other', '998551', 'Event planning and management services', 18.00, FALSE, 46),
('Other Services', 'Other', '999000', 'Other professional services', 18.00, FALSE, 99);
