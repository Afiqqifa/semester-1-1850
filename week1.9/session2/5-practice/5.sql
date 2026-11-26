PRAGMA foreign_keys =  ON;

CREATE TABLE Branch (
    branch_id INTEGER PRIMARY KEY, 
    street TEXT NOT NULL,
    city TEXT NOT NULL,
    postcode TEXT NOT NULL
);


CREATE TABLE Staff(
    staff_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    role TEXT NOT NULL,
    branch INTEGER REFERENCES Branch(branch_id)
);