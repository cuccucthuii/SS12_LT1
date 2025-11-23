CREATE TABLE customers
(
    customer_id SERIAL PRIMARY KEY,
    name        VARCHAR(50),
    email       VARCHAR(50)
);

CREATE TABLE customer_log
(
    log_id        SERIAL PRIMARY KEY,
    customer_name VARCHAR(50),
    action_time   TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO customers (name, email)
VALUES ('Pham Minh Tuan', 'tuan.pm@example.com'),
       ('Le Thi Huong', 'huong.lt@example.com'),
       ('Tran Van Dat', 'dat.tv@example.com'),
       ('Nguyen Thi Mai', 'mai.nt@example.com'),
       ('Hoang Xuan Nghia', 'nghia.hx@example.com');

create or replace function fn_log_cus()
returns trigger
language plpgsql
as $$
   begin
       INSERT INTO customer_log(customer_name, action_time)
       values (new.name, now());
       return new;
   end;
$$;

create trigger tg_log_cus AFTER insert ON customers
    for each row
    execute function fn_log_cus();

INSERT INTO customers (name, email)
VALUES ('Phan ABC', 'abc.pm@example.com');

select * from customer_log;
