DROP TABLE temples CASCADE CONSTRAINTS;
DROP TABLE admin_user CASCADE CONSTRAINTS;

create sequence temple_seq
    start with 1
    increment by 1
    nocache
    nocycle

create sequence admin_user_seq
    start with 1
    increment by 1
    nocache
    nocycle

create table admin_user (
    id number primary key,
    username varchar2(100) unique not null,
    password_hash varchar2(255) not null,
    email varchar2(255),
    full_name varchar2(255),
    created_at timestamp default current_timestamp,
    updated_at timestamp default current_timestamp
);


--temple documentation
create table temples (
    id number primary key,
    temple_name varchar2(500) not null,
    temple_description clob,
    presiding_deity varchar2(500),
    location_city  varchar2(255),
    location_state varchar2(255),
    nearest_town varchar2(255),
    country varchar2(100) default 'India',
    visited_date date,
    temple_history clob,
    special_poojas clob,
    personal_notes clob,
    latitude number (10, 7),
    longitude number (10, 7),
    created_at timestamp default current_timestamp,
    updated_at timestamp default current_timestamp
);

drop index idx_temple_name;
drop index idx_temple_state;
drop index idx_temple_visited_date;
drop index idx_admin_username;

--indexes for performance
CREATE INDEX idx_temple_name ON temples(temple_name);
CREATE INDEX idx_temple_state ON temples(location_state);
CREATE INDEX idx_temple_visited_date ON temples(visited_date);
CREATE INDEX idx_admin_username ON admin_user(username);


--auto update timestamps
CREATE OR REPLACE TRIGGER trg_temples_updated_at
BEFORE UPDATE ON temples
FOR EACH ROW
BEGIN
  :NEW.updated_at := CURRENT_TIMESTAMP;
END;
/

CREATE OR REPLACE TRIGGER trg_admin_updated_at
BEFORE UPDATE ON admin_user
FOR EACH ROW
BEGIN
  :NEW.updated_at := CURRENT_TIMESTAMP;
END;
/

--trigger for auto populate id from sequence
CREATE OR REPLACE TRIGGER trg_temples_id
BEFORE INSERT ON temples
FOR EACH ROW
BEGIN
  IF :NEW.id IS NULL THEN
    SELECT temple_seq.NEXTVAL INTO :NEW.id FROM dual;
  END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_admin_id
BEFORE INSERT ON admin_user
FOR EACH ROW
BEGIN
  IF :NEW.id IS NULL THEN
    SELECT admin_user_seq.NEXTVAL INTO :NEW.id FROM dual;
  END IF;
END;
/


INSERT INTO temples (
  temple_name,
  temple_description,
  presiding_deity,
  location_city,
  location_state,
  nearest_town,
  country,
  visited_date,
  temple_history,
  special_poojas,
  personal_notes,
  latitude,
  longitude
) VALUES (
  'Brihadeeswarar Temple',
  'One of the largest and most magnificent temples in India, a UNESCO World Heritage Site.',
  'Lord Shiva',
  'Thanjavur',
  'Tamil Nadu',
  'Thanjavur',
  'India',
  TO_DATE('2024-01-15', 'YYYY-MM-DD'),
  'Built by Raja Raja Chola I in 1010 AD, this temple is a masterpiece of Dravidian architecture. The vimana (temple tower) is 216 feet tall and was the tallest structure in India at the time. The Kumbam (apex) weighs approximately 80 tons and was carved from a single rock.',
  'Abhishekam is performed six times daily. Special poojas during Mahashivaratri and Arudra Darshan attract thousands of devotees.',
  'The architectural grandeur left me speechless. Standing before the towering vimana, I felt the devotion of the Chola dynasty. The sanctum sanctorum has a peaceful energy that stays with you long after you leave.',
  10.7829,
  79.1313
);

select * from temples;


INSERT INTO admin_user (
  id,
  username,
  password_hash,
  email,
  full_name
) VALUES (
  admin_user_seq.NEXTVAL,
  'admin',
  '$2a$10$xN3kZ6oMOhYnCfHSWUQw3uYTjKz5E3vXqpJZIm1GJxN9dF8z7.YK2',
  'admin@templejournal.com',
  'Temple Journal Admin'
);

select * from admin_user;


commit;