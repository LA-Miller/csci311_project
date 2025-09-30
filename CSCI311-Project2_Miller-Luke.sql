drop table category_book;
drop table book_author;
drop table order_book;
drop table book;
drop table publisher;
drop table author;
drop table "order";
drop table customer;
drop table category;




create table category
(
    category_id integer generated always as identity primary key,
    name varchar(50)
);

create table customer
(
    customer_id integer generated always as identity primary key,
    first_name varchar(50),
    last_name varchar(50),
    email_address varchar(100),
    shipping_address varchar(100),
    shipping_city varchar(50),
    shipping_state varchar(50),
    shipping_zip varchar(20)
);


create table "order"
(
    order_id integer generated always as identity primary key,
    order_date date,
    customer_id integer,

    constraint fk_order_customer_id foreign key (customer_id) references customer(customer_id)
);


create table author
(
    author_id integer generated always as identity primary key,
    first_name varchar(50),
    last_name varchar(50),
    biography varchar(1000)
);

create table publisher
(
    publisher_id integer generated always as identity primary key,
    name varchar(50),
    phone_number varchar(20) null,
    country varchar(50)
);

create table book
(
    book_id integer generated always as identity primary key,
    isbn varchar(50),
    title varchar(100),
    publication_date date,
    price number(8,2),
    publisher_id integer,

    constraint uk_isbn unique(isbn),

    constraint fk_book_publisher_id foreign key (publisher_id) references publisher(publisher_id)
);

create table order_book
(
    order_id integer,
    book_id integer,
    quantity integer,
    price_paid number(8,2),

    constraint fk_order_book_order_id foreign key(order_id) references "order"(order_id),

    constraint fk_order_book_book_id foreign key(book_id) references book(book_id)
);

create table book_author
(
    book_id integer,
    author_id integer,

    constraint fk_book_author_book_id foreign key (book_id) references book(book_id),

    constraint fk_book_author_author_id foreign key (author_id) references author(author_id)
);

create table category_book
(
    category_id integer primary key,
    book_id integer,

    constraint fk_category_book_category_id
        foreign key(category_id) references category(category_id),

    constraint fk_category_book_book_id
        foreign key(book_id) references book(book_id)
);

/*
Add the following books, using whatever DML necessary:
"Dune" is written by Frank Herbert. It was published August 1, 1965 by Chilton Books. Chilton Books operated in the United States
and could have been reached at (333) 444-5555. The ISBN for Dune is 978-0441172719. It is available for $9.99. It should be categorized
under science fiction. "Introduction to Algorithms" is algorithms textbook that was written by Thomas Cormen, Charles Leiserson,
Ronald Rivest, Clifford Stein, and Paul Atreides. It was originally published January 17, 1989. It is published by MIT Press, who can be
reached at (222)-333-4444. It is available for $98.99. It should be categorized under computer science and technology.
The ISBN is 978-0262033848.
*/

-- Dune
insert into publisher(name, phone_number, country)
values ('Chilton Books', '3334445555', 'US');

insert into book(isbn, title, publication_date, price, publisher_id)
values ('978-0441172719', 'Dune', date '1965-08-01', 9.99,
        (select publisher_id from publisher where name = 'Chilton Books'));

insert into category(name)
values('Science Fiction');

insert into author(first_name, last_name)
values('Frank', 'Herbert');

insert into book_author(book_id, author_id)
values ((select book_id from book where title = 'Dune'),
        (select author_id from author where first_name = 'Frank' and last_name = 'Herbert'));

insert into category_book(category_id, book_id)
values((select category_id from category where name = 'Science Fiction'),
       (select book_id from book where title = 'Dune'));

-- Intro to algorithms
insert into publisher(name, phone_number)
values('MIT Press', '222333444');

insert into book(isbn, title, publication_date, price, publisher_id)
values('978-0262033848', 'Introduction to Algorithms', date '1989-01-17', 98.99,
       (select publisher_id from publisher where name = 'MIT Press'));

insert into category(name)
values('Computer Science and Technology');

insert into category_book(category_id, book_id)
values((select category_id from category where name = 'Computer Science and Technology'),
       (select book_id from book where title = 'Introduction to Algorithms'));

insert into author(first_name, last_name)
values('Thomas', 'Cormen');

insert into author(first_name, last_name)
values('Charles', 'Leiserson');

insert into author(first_name, last_name)
values('Ronald', 'Rivest');

insert into author(first_name, last_name)
values('Clifford', 'Stein');

insert into author(first_name, last_name)
values('Paul', 'Atreides');

insert into book_author(book_id, author_id)
values((select book_id from book where title = 'Introduction to Algorithms'),
        (select author_id from author where first_name = 'Thomas' and last_name = 'Cormen'));

insert into book_author(book_id, author_id)
values((select book_id from book where title = 'Introduction to Algorithms'),
        (select author_id from author where first_name = 'Charles' and last_name = 'Leiserson'));

insert into book_author(book_id, author_id)
values((select book_id from book where title = 'Introduction to Algorithms'),
        (select author_id from author where first_name = 'Ronald' and last_name = 'Rivest'));

insert into book_author(book_id, author_id)
values((select book_id from book where title = 'Introduction to Algorithms'),
        (select author_id from author where first_name = 'Clifford' and last_name = 'Stein'));

insert into book_author(book_id, author_id)
values((select book_id from book where title = 'Introduction to Algorithms'),
        (select author_id from author where first_name = 'Paul' and last_name = 'Atreides'));

update book set price = 69.98 where book_id = 2;

/*
 Task 2.3
 If I try to delete "Introduction to Algorithms" I would get a foreign key violation since that row in the book table is referenced by several other tables via foreign keys.
 I use it to get the book_id in book_author as well as category_book.
 */

delete from book_author where author_id = 6;
delete from author where first_name = 'Paul' and last_name = 'Atreides';

select * from book;
select * from publisher;
select * from category;
select * from category_book;
select * from author;
select * from book_author;




















