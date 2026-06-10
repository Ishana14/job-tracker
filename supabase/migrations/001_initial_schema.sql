-- Create job_applications table
create table if not exists job_applications (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users not null,
  company text not null,
  role text not null,
  status text not null default 'applied'::text check (status in ('applied', 'interview', 'offer', 'rejected')),
  url text,
  notes text,
  applied_at date,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- Create indexes
create index if not exists idx_job_applications_user_id on job_applications(user_id);
create index if not exists idx_job_applications_status on job_applications(status);

-- Enable Row Level Security
alter table job_applications enable row level security;

-- Create policy for users to see only their own applications
create policy "Users can see their own applications"
  on job_applications for select
  using (auth.uid() = user_id);

-- Create policy for users to insert their own applications
create policy "Users can insert their own applications"
  on job_applications for insert
  with check (auth.uid() = user_id);

-- Create policy for users to update their own applications
create policy "Users can update their own applications"
  on job_applications for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

-- Create policy for users to delete their own applications
create policy "Users can delete their own applications"
  on job_applications for delete
  using (auth.uid() = user_id);
