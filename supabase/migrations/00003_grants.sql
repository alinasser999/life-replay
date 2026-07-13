-- Grant schema usage and function execution to roles
grant usage on schema public to anon, authenticated;
grant execute on function find_similar_memories to authenticated;
