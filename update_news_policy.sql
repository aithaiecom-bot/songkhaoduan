-- Allow specific roles to update news
-- 1. Superadmins can update ALL news
-- 2. Agency Admins can update news belonging to their agency
-- 3. Authors can update their OWN news (e.g. editing content), but usually cannot approve themselves (logic handled in app but RLS grants update access)

CREATE POLICY "Allow update for authorized users" ON public.news
    FOR UPDATE USING (
        -- Check if user is the author
        auth.uid() = author_id 
        OR 
        -- Check if user is Superadmin or Admin of the agency
        EXISTS (
            SELECT 1 FROM public.profiles 
            WHERE id = auth.uid() 
            AND (
                role = 'superadmin' 
                OR 
                (role = 'admin' AND agency_id = public.news.agency_id)
            )
        )
    );

-- Also need DELETE policy if we want them to delete news
CREATE POLICY "Allow delete for authorized users" ON public.news
    FOR DELETE USING (
        auth.uid() = author_id 
        OR 
        EXISTS (
            SELECT 1 FROM public.profiles 
            WHERE id = auth.uid() 
            AND (
                role = 'superadmin' 
                OR 
                (role = 'admin' AND agency_id = public.news.agency_id)
            )
        )
    );
