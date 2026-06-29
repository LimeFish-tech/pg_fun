WITH RECURSIVE role_hierarchy AS (
    -- прямой родитель
    SELECT r.rolname AS parent_role,
           m.member AS member_oid,
           1 AS level
    FROM pg_auth_members m
    JOIN pg_roles r ON m.roleid = r.oid
    WHERE m.member = 'performance_analyst'::regrole

    UNION ALL

    -- родитель родителя
    SELECT r.rolname,
           m.member,
           rh.level + 1
    FROM pg_auth_members m
    JOIN pg_roles r ON m.roleid = r.oid
    JOIN role_hierarchy rh ON m.member = rh.parent_role::regrole
)
SELECT DISTINCT parent_role AS role_membership
FROM role_hierarchy
ORDER BY 1;
