create table VolleyballPartner(
    id int generated always as identity primary key,
    name varchar(20) not null,
    cup varchar(1) default 'B',
    color varchar(5) default 'pink',
    height int check(height > 160),
    game_date timestamp default now()

);