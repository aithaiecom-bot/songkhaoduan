-- Enable RLS
ALTER TABLE public.audit_logs ENABLE ROW LEVEL SECURITY;

-- Allow authenticated users to insert logs for themselves or anyone (system logs are usually append-only by app logic)
-- We'll restrict to authenticated users.
DROP POLICY IF EXISTS "Authenticated users can insert audit logs" ON public.audit_logs;
CREATE POLICY "Authenticated users can insert audit logs" ON public.audit_logs
    FOR INSERT WITH CHECK (auth.role() = 'authenticated');

-- Ensure SELECT policies exist (re-applying to be safe or if they were missing)
DROP POLICY IF EXISTS "Superadmin views all logs" ON public.audit_logs;
CREATE POLICY "Superadmin views all logs" ON public.audit_logs
    FOR SELECT USING (
        EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'superadmin')
    );

DROP POLICY IF EXISTS "Admins view agency logs" ON public.audit_logs;
CREATE POLICY "Admins view agency logs" ON public.audit_logs
    FOR SELECT USING (
        EXISTS (
            SELECT 1 FROM public.profiles p 
            WHERE p.id = auth.uid() AND p.role = 'admin' 
            AND EXISTS (
                 SELECT 1 FROM public.profiles target 
                 WHERE target.id = public.audit_logs.user_id 
                 AND target.agency_id = p.agency_id
            )
        )
    );
