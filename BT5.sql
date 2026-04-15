create database bt_5;
use bt_5;

create table customers (
    customer_id int auto_increment primary key,
    customer_name varchar(100) not null
);

create table wallets (
    wallet_id int auto_increment primary key,
    customer_id int not null unique,
    balance decimal(12,2) not null default 0 check (balance >= 0),
    foreign key (customer_id) references customers(customer_id)
);

create table transactions (
    transaction_id int auto_increment primary key,
    wallet_id int not null,
    amount decimal(12,2) not null check (amount > 0),
    foreign key (wallet_id) references wallets(wallet_id)
);