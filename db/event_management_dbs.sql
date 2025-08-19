create table users (
    id serial primary key,
    name text not null,
    email text unique not null
);

----------------------------------------------------------------------

create table events (
    id serial primary key,
    title text not null,
    datetime timestamptz not null,
    location text not null,
    capacity integer not null check (capacity > 0 and capacity <= 1000)
);

----------------------------------------------------------------------

insert into events(id,title,datetime,location,capacity) values (2,'xyz','2025-08-25 10:00:00+05:30','kop',500);
create table registrations (
    id serial primary key,
    user_id integer references users(id) on delete cascade,
    event_id integer references events(id) on delete cascade,
    unique(user_id, event_id)
);

select *from events;
SELECT * FROM users;


INSERT INTO users (name, email) VALUES ('Viraj', 'viraj@example.com');
SELECT * FROM events WHERE datetime > NOW() ORDER BY datetime ASC, location ASC;

select *from events;






