drop table if exists customer_log;
drop table if exists customers;

create table customers (
    customer_id serial primary key,
    name varchar(50),
    email varchar(50)
);

create table customer_log (
    log_id serial primary key,
    customer_name varchar(50),
    action_time timestamp
);

create or replace function log_new_customer()
returns trigger
as $$
begin
    insert into customer_log(customer_name, action_time)
    values (new.name, now());
    return new;
end;
$$ language plpgsql;

create trigger trg_log_customer_insert
after insert on customers
for each row
execute function log_new_customer();

insert into customers(name, email) values
('nguyen van a', 'a@gmail.com'),
('tran thi b', 'b@gmail.com'),
('le van c', 'c@gmail.com'),
('pham thi d', 'd@gmail.com'),
('hoang van e', 'e@gmail.com'),
('do thi f', 'f@gmail.com'),
('vu van g', 'g@gmail.com'),
('bui thi h', 'h@gmail.com'),
('dang van i', 'i@gmail.com'),
('ngo thi k', 'k@gmail.com'),
('pham van l', 'l@gmail.com'),
('le thi m', 'm@gmail.com'),
('nguyen van n', 'n@gmail.com'),
('tran van o', 'o@gmail.com'),
('ho thi p', 'p@gmail.com');

select * from customer_log;
