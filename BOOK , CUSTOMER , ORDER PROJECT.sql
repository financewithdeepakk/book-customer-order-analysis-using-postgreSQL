create table books(
		book_id serial primary key,
		Title varchar (50),
		author varchar (50),
		genre varchar (50),
		publish_year int,
		price numeric (10,2),
		stock int
);
drop table books;

create table customers(
		customer_id serial primary key,
		customer_name varchar (50),
		email varchar (100),
		phone varchar (12),
		city varchar (50),
		country varchar (50)
);


create table orders(
		order_id serial primary key,
		customer_id int references customers(customer_id),
		book_id int references books(book_id),
		order_date date,
		quantity int,
		total_amount numeric (10,2)
);


select * from books;
select * from customers;
select * from orders;


--Q1 retrive all books in the fiction genre
select * from books
where genre='Fiction';
--Q2 find books published after the year 1950
select * from books
where publish_year>1950;

--Q3 list all customers from the japan
select * from customers
where country='Japan';

--Q4 show order placed in jan2023 to apr2023
SELECT * FROM ORDERS
where order_date>='2023-01-01'
	and order_date <'2023-05-01';

--Q5 retrive the total stock of books available
select sum(stock) as total_stock
from books;

--Q6 find the details of the most expensive 
select title , author, price,
	case
	when price>600 then 'expensive' 
	else 'not expensive'
	end as price_category
	from books;

--Q7 show all customer who ordered more than 1 quantity of a book--
select * from orders
where quantity>=15;

--Q8 retrieve all orders where the total amount exceed $2--
select * from orders
where total_amount> 190;

--Q list  all genre available in the books table-
select genre
from books;

--Q10 find the books with lowest stock
select * from books order by stock asc
limit 1;

--11 calculate the total revenue generated from all orders
select sum(total_amount) as revenue
from orders;

--Q12 Retrieve the total number of books sold by for each genre-
select b.genre, sum(o.quantity) as total_book_sold
from orders o
join books b on o.book_id = b.book_id
group by b.genre

--Q13 find the avg price of books in the fantasy genre-
select avg(price) as average_price_fantasy
from books
where genre='Fantasy'

--Q14 list customer who placed atleast 2 orders
select customer_id, count(order_id) as order_count
from orders
group by customer_id
having count (order_id) >=2;

--Q15 find the most frequently ordered book
select book_id, count(order_id) as order_count
from orders
group by book_id
order by order_count desc limit 1

--	Q16show the top 3 most expensive books of fantasy genre
select * from books
where genre='Fantasy'
order by price desc
limit 3;

--Q17 retrieve the total quantity of books sold by each author
select b.author, sum(o.quantity) as total_book_sold
from orders o
join books b on o.book_id=b.book_id
group by b.author;

--Q18 list the cities where customer who spent over $30 are located
select distinct c.city, total_amount
from orders o
join customers c on o.customer_id=c.customer_id
where o.total_amount >250;

select * from books
where price between 500 and