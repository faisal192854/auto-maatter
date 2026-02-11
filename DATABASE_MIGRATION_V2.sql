-- MIGRATION V2: Content Management & Admin System

-- 1. Create ADMINS table
create table if not exists admins (
  email text primary key,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Enable RLS
alter table admins enable row level security;

-- Policy: Only service role can manage admins initially, or other admins
create policy "Admins can view other admins" 
  on admins for select 
  using ( auth.email() in (select email from admins) );

-- 2. Create COURSES table
create table if not exists courses (
  id text primary key,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null,
  title text not null,
  price numeric not null,
  description text,
  duration text,
  level text,
  image_url text,
  features text[]
);

alter table courses enable row level security;

-- Policy: Everyone can read
create policy "Public read access for courses" 
  on courses for select 
  using ( true );

-- Policy: Only admins can write
create policy "Admins can insert courses" 
  on courses for insert 
  with check ( auth.email() in (select email from admins) );

create policy "Admins can update courses" 
  on courses for update 
  using ( auth.email() in (select email from admins) );

create policy "Admins can delete courses" 
  on courses for delete 
  using ( auth.email() in (select email from admins) );


-- 3. Create PRODUCTS table
create table if not exists products (
  id text primary key,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null,
  title text not null,
  price numeric not null,
  bundle_price numeric,
  description text,
  file_type text,
  image_url text
);

alter table products enable row level security;

-- Policy: Everyone can read
create policy "Public read access for products" 
  on products for select 
  using ( true );

-- Policy: Only admins can write
create policy "Admins can insert products" 
  on products for insert 
  with check ( auth.email() in (select email from admins) );

create policy "Admins can update products" 
  on products for update 
  using ( auth.email() in (select email from admins) );

create policy "Admins can delete products" 
  on products for delete 
  using ( auth.email() in (select email from admins) );


-- 4. Create PORTFOLIO_ITEMS table
create table if not exists portfolio_items (
  id text primary key,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null,
  title text not null,
  description text,
  tags text[],
  image_url text
);

alter table portfolio_items enable row level security;

-- Policy: Everyone can read
create policy "Public read access for portfolio" 
  on portfolio_items for select 
  using ( true );

-- Policy: Only admins can write
create policy "Admins can insert portfolio" 
  on portfolio_items for insert 
  with check ( auth.email() in (select email from admins) );

create policy "Admins can update portfolio" 
  on portfolio_items for update 
  using ( auth.email() in (select email from admins) );

create policy "Admins can delete portfolio" 
  on portfolio_items for delete 
  using ( auth.email() in (select email from admins) );


-- 5. Seed Initial Data (from current hardcoded files)

-- Add current user as admin (optional, user needs to add themselves manually or via this script)
-- user email: vibecoda00@gmail.com
insert into admins (email) values ('vibecoda00@gmail.com') on conflict do nothing;

-- Seed Courses
insert into courses (id, title, price, description, duration, level, image_url, features) values
('1', 'AI Automation Mastery', 499, 'The complete blueprint to starting your own automation agency. From outreach to fulfillment.', '12 Weeks', 'Advanced', 'https://picsum.photos/600/400?random=10', ARRAY['50+ Video Lessons', 'Private Community', 'Weekly Q&A Calls']),
('2', 'Python for No-Coders', 149, 'Learn just enough Python to break out of the "No-Code" limitations. Scripts, APIs, and Webhooks.', '4 Weeks', 'Beginner', 'https://picsum.photos/600/400?random=11', ARRAY['Project Based', 'Source Code Included', 'Lifetime Updates']),
('3', 'Prompt Engineering 101', 99, 'Stop guessing. Start engineering. Learn the structure behind perfect outputs for GPT-4 and Gemini.', '2 Weeks', 'Beginner', 'https://picsum.photos/600/400?random=12', ARRAY['Cheat Sheets', '100+ Templates', 'Model Agnostic'])
on conflict (id) do nothing;

-- Seed Products
insert into products (id, title, price, bundle_price, description, file_type, image_url) values
('p1', 'The Ultimate Prompt Pack', 29, 45, '500+ Engineered prompts for Marketing, Coding, and Copywriting.', 'PDF + JSON', 'https://picsum.photos/400/400?random=20'),
('p2', 'Notion Agency OS', 59, null, 'Complete operating system for running an automation agency. Tasks, CRM, and Invoice templates.', 'Notion Template', 'https://picsum.photos/400/400?random=21'),
('p3', 'n8n Workflow Library', 89, null, '20 Pre-built workflows for common business automations. Import and run.', 'JSON', 'https://picsum.photos/400/400?random=22')
on conflict (id) do nothing;

-- Seed Portfolio
insert into portfolio_items (id, title, description, tags, image_url) values
('1', 'Auto-Content Engine', 'A fully automated pipeline that researches trending topics, generates scripts, and produces video content using GenAI.', ARRAY['Python', 'Gemini API', 'FFmpeg'], 'https://picsum.photos/800/600?random=1'),
('2', 'Customer Support Bot', 'RAG-based chatbot deployed for a SaaS client, reducing ticket volume by 60%. Handles complex queries with memory.', ARRAY['LangChain', 'Pinecone', 'React'], 'https://picsum.photos/800/600?random=2'),
('3', 'Sales CRM Automation', 'Integration between email, calendar, and CRM to automatically qualify leads and schedule calls.', ARRAY['n8n', 'Zapier', 'HubSpot'], 'https://picsum.photos/800/600?random=3'),
('4', 'AI Image Generator App', 'Web application allowing users to fine-tune image models for brand-specific assets.', ARRAY['Stable Diffusion', 'Next.js', 'Stripe'], 'https://picsum.photos/800/600?random=4'),
('5', 'E-commerce AI Agent', 'Personalized shopping assistant that recommends products based on user behavior and preferences.', ARRAY['OpenAI', 'Shopify', 'Node.js'], 'https://picsum.photos/800/600?random=5'),
('6', 'Legal Doc Analyzer', 'Automated contract review tool highlighting risks and suggesting edits for legal teams.', ARRAY['NLP', 'Python', 'AWS'], 'https://picsum.photos/800/600?random=6'),
('7', 'Financial Forecaster', 'Predictive analytics dashboard for finance teams using historical data and market trends.', ARRAY['TensorFlow', 'React', 'D3.js'], 'https://picsum.photos/800/600?random=7'),
('8', 'Smart Home Hub', 'IoT integration platform controlling lighting, temperature, and security via voice commands.', ARRAY['IoT', 'Raspberry Pi', 'MQTT'], 'https://picsum.photos/800/600?random=8'),
('9', 'Health Diagnosis AI', 'Preliminary symptom checker and doctor recommendation system for telemedicine apps.', ARRAY['Healthcare', 'AI', 'Flutter'], 'https://picsum.photos/800/600?random=9'),
('10', 'Voice Voice Voice', 'Real-time voice cloning and translation service for international conference calls.', ARRAY['Audio', 'WebRTC', 'Go'], 'https://picsum.photos/800/600?random=10'),
('11', 'Cybersecurity Sentinel', 'Real-time threat detection system monitoring network traffic for anomalies.', ARRAY['Security', 'Rust', 'Elastic'], 'https://picsum.photos/800/600?random=11'),
('12', 'EdTech Tutor', 'Adaptive learning platform that customizes curriculum based on student performance.', ARRAY['Education', 'Vue.js', 'Firebase'], 'https://picsum.photos/800/600?random=12')
on conflict (id) do nothing;
