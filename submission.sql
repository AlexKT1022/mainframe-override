select first_name, last_name
from forum_posts join forum_accounts on author = username 
where date between '2048-04-01' and '2048-04-30' and content ilike '%emptystack%';
--  first_name | last_name
-- ------------+-----------
--  Brad       | Steele

select *from emptystack_accounts
where last_name = 'Steele';
--     username    |  password   | first_name | last_name
-- ----------------+-------------+------------+-----------
--  triple-cart-38 | password456 | Andrew     | Steele
--  lance-main-11  | password789 | Lance      | Steele

select *from forum_accounts
where first_name = 'Andrew' or first_name = 'Lance' and last_name = 'Steele';
--     username     | first_name | last_name
-- -----------------+------------+-----------
--  sharp-engine-57 | Andrew     | Steele

select * from emptystack_accounts
where first_name = 'Andrew' and last_name = 'Steele';
--     username    |  password   | first_name | last_name
-- ----------------+-------------+------------+-----------
--  triple-cart-38 | password456 | Andrew     | Steele

select username, password from emptystack_messages
join emptystack_accounts on emptystack_messages.from = emptystack_accounts.username
where body ilike '%taxi%';
--    username   |    password
-- --------------+----------------
--  your-boss-99 | notagaincarter

select * from emptystack_projects where code ilike 'taxi';
--     id    | code
-- ----------+------
--  DczE0v2b | TAXI