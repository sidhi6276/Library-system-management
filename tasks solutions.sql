select * from books;
select * from branch;
select * from employees;
select * from issued_status;
select * from return_status;
select * from members;

-----project task
--task 1:-Create a New Book Record --

insert into books(isbn , book_title ,category , rental_price , status , author , publisher)
values
('978-1-60129-456-2','To Kill a Mockingbird','Classic',6.00,'yes','Harper Lee','J.B. Lippincott & Co.')

--task 2:- Update an Existing Member's Address--
update members
set member_address='1111 main st'
where member_id = 'C101';

--task 3:--Task 3: Delete a Record from the Issued Status Table -- Objective: 
--Delete the record with issued_id = 'IS121' from the issued_status table.

delete from issued_status
where issued_id = 'IS121';

--task 4 :--Task 4: Retrieve All Books Issued by a Specific Employee -- 
--Objective: Select all books issued by the employee with emp_id = 'E101'.

select * from issued_status
where issued_emp_id = 'E101';

--task5:-List Members Who Have Issued More Than One Book --
--Objective: Use GROUP BY to find members who have issued more than one book.

SELECT issued_emp_id,
count(issued_book_isbn ) 
from issued_status
group by 1
having count (issued_book_isbn ) >1;

--Task 6: Create Summary Tables: 
--Used CTAS to generate new tables based on query results - 
--each book and total book_issued_cnt**
drop table if exists book_issued_cnt;
create table book_issued_cnt as select 
b.isbn,
b.book_title,
count(ist.issued_id) as book_issued_count
from issued_status as ist
join books as b
on ist.issued_book_isbn = b.isbn
group by b.isbn , book_title;

select * from book_issued_cnt ;

--Task 7. Retrieve All Books in a Specific Category:

select * from books
where category = 'Classic';

--Task 8: Find Total Rental Income by Category:

select category,
sum(rental_price)
from books
group by 1;
-- To agar tumhare output me History = 49.50 aa raha hai, 
--iska matlab hai History category ki sari books ke rental_price ka total 49.50 hai — 
--chahe wo books issue huyi ho ya nahi.



select 
b.category,
sum(b.rental_price),
count(*)
from issued_status as ist
join books as b 
on b.isbn = ist.issued_book_isbn 
group by 1

--task9:-List Members Who Registered in the Last 180 Days:
SELECT * FROM members
WHERE reg_date >= CURRENT_DATE - INTERVAL '180 days';

--task10:--List Employees with Their Branch Manager's Name and their branch details:

select 
e.emp_id  as employee_id ,
e.emp_name as employee_name,
m.emp_name as manager_name,
b.branch_id,
b.branch_address,
b.contact_no
from branch as b
join employees as e
on b.branch_id = e.branch_id
join employees as m
on b.manager_id = m.emp_id

--Task 11. Create a Table of Books with Rental Price Above a Certain Threshold:
create table expensive_books as 
select * from books
where rental_price > 7.00;

select * from expensive_books;

--Task 12: Retrieve the List of Books Not Yet Returned

SELECT * FROM issued_status as ist
LEFT JOIN
return_status as rs
ON rs.issued_id = ist.issued_id
WHERE rs.return_id IS NULL;


