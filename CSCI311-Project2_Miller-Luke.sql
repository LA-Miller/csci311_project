drop table category;
drop table category_book;

create table category
(
    category_id integer generated always as identity primary key,
    name varchar(50)
);

create table category_book
(
    category_id integer primary key,
    book_id integer,

    constraint fk_category_id
        foreign key(category_id) references category(category_id),

    constraint fk_category_book_id
        foreign key(category_id) references book(book_id)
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

    constraint fk_publisher_id foreign key (publisher_id) references publisher(publisher_id)
);

create table publisher
(
    publisher_id integer generated always as identity primary key,
    name varchar(50),
    phone_number varchar(10) null,
    country varchar(50)
)