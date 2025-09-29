drop table category_book;
drop table category;
drop table book;
drop table order_book;
drop table "order";
drop table publisher;
drop table book_author;
drop table author;
drop table customer;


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
    phone_number varchar(10) null,
    country varchar(50)
);

create table book
(
    book_id integer generated always as identity primary key,
    isbn varchar(50),
    title varchar(100),
    publication_date date,
    price decimal,
    publisher_id integer,

    constraint uk_isbn unique(isbn),

    constraint fk_book_publisher_id foreign key (publisher_id) references publisher(publisher_id)
);

create table order_book
(
    order_id integer,
    book_id integer,
    quantity integer,
    price_paid decimal,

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
        foreign key(category_id) references book(book_id)
);

















