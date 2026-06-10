export type ApplicationStatus = 'applied' | 'interview' | 'offer' | 'rejected';

export interface JobApplication {
  id: string;
  user_id: string;
  company: string;
  role: string;
  status: ApplicationStatus;
  url?: string;
  notes?: string;
  applied_at?: string;
  created_at: string;
  updated_at: string;
}

export interface CreateJobApplicationRequest {
  company: string;
  role: string;
  url?: string;
  notes?: string;
  applied_at?: string;
}

export interface UpdateJobApplicationRequest {
  company?: string;
  role?: string;
  status?: ApplicationStatus;
  url?: string;
  notes?: string;
  applied_at?: string;
}
