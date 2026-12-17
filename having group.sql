
select * from books;

-- Find Null 
SELECT *
FROM books
WHERE isbn IS NULL;
-- Find Not Null

select * from books where isbn is not null;

--colalace
select *, coalesce(isbn,0) as isbn from books

-- Limit By books 
select * from books limit 10;

--offSet 
select * from books offset 5

--pagination

select * from books limit 5 offset 5
select * from books limit 5 offset 5 * 1
select * from books limit 5 offset 5 * 2
select * from books limit 5 offset 5 * 3


--Group By 
select category from books group by category;
SELECT DISTINCT category
FROM books;


select category ,sum(price*stock) as "Total" from books group by category;

SELECT category, MIN(price) AS lowest_price
FROM books
GROUP BY category;

SELECT category, MAX(price) AS highest_price
FROM books
GROUP BY category;

SELECT category, MAX(price) AS highest_price
FROM books
GROUP BY category;

SELECT category, AVG(price) AS avg_price
FROM books
GROUP BY category;

--Having 
select category ,sum(price*stock) as "Total" from books group by category having sum(price*stock) is not null
select category ,sum(price*stock) as "Total" from books group by category having sum(price*stock) > 10000;

-- Update books
update books
set isbn =1004 where id =4;

update books
set isbn =1008 where id =8;
--Mulitple updates
update books
set isbn = 
case 
when id =16 then 1016
when id = 8 then 1008
when id = 14 then 1014
end
where id in(16,8)

--
ALTER TABLE books
DROP COLUMN isbn;



