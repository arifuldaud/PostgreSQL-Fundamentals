--sub querys
select max(price) from books;

--which books is mnost expensive
select * from books where price = (select max(price) from books)

--which book is highest 2nd price 

SELECT *
FROM books
WHERE price = (
    SELECT MAX(price)
    FROM books
    WHERE price < (
        SELECT MAX(price)
        FROM books
    )
);


select avg(price) from books

select * from books
where price < (select avg(price) from books);


