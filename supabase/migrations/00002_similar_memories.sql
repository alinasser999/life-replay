-- Function to find similar memories by tag overlap + same year
create or replace function find_similar_memories(
  p_media_id uuid,
  p_user_id uuid,
  p_limit int default 12
) returns table (
  id uuid,
  title text,
  caption text,
  image_url text,
  year text,
  similarity float
) language plpgsql as $$
declare
  v_tags text[];
  v_year text;
begin
  -- Get tags and year from the source memory's analysis
  select ma.tags, extract(year from m.taken_at)::text
  into v_tags, v_year
  from media m
  left join media_analysis ma on ma.media_id = m.id
  where m.id = p_media_id and m.user_id = p_user_id;

  -- If no tags, fall back to same-year memories
  if v_tags is null or array_length(v_tags, 1) is null or v_tags = '{}' then
    return query
      select
        m.id,
        coalesce(ma.caption, m.original_filename, 'Untitled') as title,
        coalesce(ma.description, '') as caption,
        m.thumbnail_path as image_url,
        extract(year from m.taken_at)::text as year,
        0.0::float as similarity
      from media m
      left join media_analysis ma on ma.media_id = m.id
      where m.user_id = p_user_id
        and m.id <> p_media_id
        and m.is_deleted = false
        and extract(year from m.taken_at)::text = v_year
      order by m.created_at desc
      limit p_limit;
    return;
  end if;

  -- Find memories with overlapping tags, sorted by overlap count
  return query
    with candidate as (
      select
        m.id,
        coalesce(ma.caption, m.original_filename, 'Untitled') as title,
        coalesce(ma.description, '') as caption,
        m.thumbnail_path as image_url,
        extract(year from m.taken_at)::text as year,
        ma.tags,
        (
          select count(*)
          from unnest(ma.tags) as t
          where t = any(v_tags)
        )::float / greatest(array_length(v_tags, 1), 1)::float as tag_overlap
      from media m
      left join media_analysis ma on ma.media_id = m.id
      where m.user_id = p_user_id
        and m.id <> p_media_id
        and m.is_deleted = false
        and ma.tags is not null
    )
    select
      c.id, c.title, c.caption, c.image_url, c.year,
      c.tag_overlap as similarity
    from candidate c
    order by c.tag_overlap desc, c.year desc
    limit p_limit;
end;
$$;
