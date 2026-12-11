CREATE TABLE IF NOT EXISTS produce (
    id VARCHAR(10) NOT NULL PRIMARY KEY,
    name VARCHAR(20) UNIQUE,
    cat_id VARCHAR(10) SET cat_id IN(1,2,3,4,5),
    color VARCHAR(11),
    price NUMERIC(5,2) CHECK (price >= 0),
    qty NUMERIC(5,0),

    FOREIGN KEY (cat_id)
        REFERENCES category(cat_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS category (
    cat_id VARCHAR(10) NOT NULL PRIMARY KEY,
    name VARCHAR(15) NOT NULL UNIQUE 
);
