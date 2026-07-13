-- Storage RLS policies for authenticated access
CREATE POLICY "Authenticated users can view own files"
ON storage.objects FOR SELECT
TO authenticated
USING (bucket_id IN ('originals', 'thumbnails', 'replays') AND auth.uid()::text = (storage.foldername(name))[1]);

CREATE POLICY "Authenticated users can upload own files"
ON storage.objects FOR INSERT
TO authenticated
WITH CHECK (bucket_id IN ('originals', 'thumbnails', 'replays') AND auth.uid()::text = (storage.foldername(name))[1]);

CREATE POLICY "Authenticated users can update own files"
ON storage.objects FOR UPDATE
TO authenticated
USING (bucket_id IN ('originals', 'thumbnails', 'replays') AND auth.uid()::text = (storage.foldername(name))[1]);

CREATE POLICY "Authenticated users can delete own files"
ON storage.objects FOR DELETE
TO authenticated
USING (bucket_id IN ('originals', 'thumbnails', 'replays') AND auth.uid()::text = (storage.foldername(name))[1]);
