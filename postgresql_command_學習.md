# 啟動、登入
## Windows啟動方式
```
## 啟動 postgresql
net start postgresql-x64-18

## 登入 使用者 Postgres
psql -U postgres

* psql 不加 -U 會用「目前 Windows 使用者名稱」     

## 操作基本上都在 
postgres=# ...
```

## docker 啟動方式
```
## 啟動 container
docker start container

## 登入 使用者 Postgres
docker exec -it container psql -U postgres -d postgres

* psql 不加 -U 會用「目前 Windows 使用者名稱」

## 操作基本上都在 
postgres=# ...
```

# 資料庫Db操作

```
## 查看資料庫
\l

## 建立資料庫
create database [name];

*** 記得一旦進入postgres，就是sql指令模式，結尾要記得;
否則，會一直累加，
若不要先前暫存指令，輸入: \r

## 連線至新的資料庫
\c [database_name]

## 查詢現在時間
select now();

## 刪除資料庫
drop database [database_name];
```

# 資料表
```
## 建立資料表
create table [table_name] (fields);

## 查看資料表列 
\dt

## 查看資料表內容
\d [table_name]

## 更改資料表名稱
alter table [table_name] rename to [new_table_name];
```

# 執行檔案命令
```

# \i
\i file_path
*** 記得是單引號
ex: templemanagement=# \i 'D:/code/Postgresql學習/db1.sql'
``` 

# create table 約束條件
```
## check 條件限制

## default 默認值

## timestamp 年月日時分

ex:

create table VolleyballPartner(
    id int generated always as identity primary key,
    name varchar(20) not null,
    cup varchar(1) default 'B',
    color varchar(5) default 'pink',
    height int check(height > 160),
    game_date timestamp default now()

);

create table DonateType(
    id int generated always as identity primary key,
    name varchar(20) not null,
    price int not null,
    note varchar(20),
    modifyDate timestamp default now()

);

create table DonateType_Prototype(
    id int generated always as identity primary key,
    name varchar(20) not null,
    modifyDate timestamp default now()

);

create table DonateType_Category(
    id int generated always as identity primary key,
    category_name varchar(10) not null,
    modifyDate timestamp default now()

);
```

# insert  (與一般sql相同)
```
ex:
insert into DonateType_Prototype (name) values ('安斗');
```


# select (與一般sql相同)
```
* 若提前加入 \x ，會變成擴展模式。(展開欄位)
select * from volleyballpartner;

## 配置選項
## order
## limit
## offset : 從第n個取

ex:
select * from volleyballpartner order by height asc;
select * from volleyballpartner order by height desc;
select * from volleyballpartner order by height asc limit 1;
select * from volleyballpartner order by height asc limit 1 offset 1;

```

## 統計選項
```
## distinct
## sum
## max/min
## group by/having

ex:
select distinct color from volleyballpartner;
select color, max(height) from volleyballpartner group by color;
select color, max(height) as max,sum(height) as sumheight from volleyballpartner group by color;
```

## 方便函數
```
## length
## concat
## substring
## random
## alias


ex:
select name, length(color) from volleyballpartner;
select concat(name,'/',cup) from volleyballpartner;
select concat(name, '/', substring(color,1,1)) from volleyballpartner;
select concat(name,'/',cup) as concat_test from volleyballpartner;
select name from volleyballpartner order by random() limit 1;
```

# 更新與刪除 (與一般sql相同)

```
update volleyballpartner set cup='f' where name='Rain';
update volleyballpartner set cup='g' where name='Rain' or name='Cloud';
delete from volleyballpartner where name = 'Wind';


```

# 變更資料表結構
```
## alter table
## create index : 建立索引，加速搜尋
## drop index

alter table volleyballpartner add sport varchar(10);
alter table volleyballpartner rename sport to test_sport;
alter table volleyballpartner alter column test_sport type varchar(20);
alter table volleyballpartner drop sport;

ALTER TABLE donation_operation
ALTER COLUMN price DROP NOT NULL;

ALTER TABLE donation_operation
ALTER COLUMN price SET NOT NULL;

create index sport_index on volleyballpartner(test_sport);
drop index sport_index;

```

# 視圖 view
```
create view info_volley as select name, cup, color from volleyballpartner;

## 查看view 列表
\dv 

## 查看特定view
\d [view_name]

## 使用view (如同資料表)
select * from [view_name];

## 丟棄view
drop [view_name];
```

# transcation 交易
```
## begin
## commit
## rollback

ex:
select * from volleyballpartner;
begin;
update volleyballpartner set cup='z' where name='Rain';
update volleyballpartner set cup='z' where name='Chen';
select * from volleyballpartner;
commit;

select * from volleyballpartner;
begin;
update volleyballpartner set cup='y' where name='Rain';
update volleyballpartner set cup='y' where name='Chen';
select * from volleyballpartner;
rollback;
select * from volleyballpartner;

```