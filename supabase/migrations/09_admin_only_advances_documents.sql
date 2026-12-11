-- ============================================================
-- CWMS CHANGE SET v9: Admin-only advance decisions & documents
-- Run once in the Supabase SQL Editor.
--
--   1. Supervisors can no longer update salary advance rows
--      (approve / reject / clear is admin only).
--   2. Documents can only be read by admins (previously every
--      authenticated user could read them).
-- ============================================================

-- 1. Salary advances: remove the supervisor UPDATE policy.
--    Admins keep full access through "admin_all_salary_advances".
DROP POLICY IF EXISTS "supervisor_update_site_advances" ON public.salary_advances;

-- 2. Documents: admin-only read.
DROP POLICY IF EXISTS "documents_read_all" ON public.documents;
-- "admin_all_documents" (FOR ALL, admin) already covers SELECT for admins.
