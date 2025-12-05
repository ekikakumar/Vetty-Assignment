CREATE DATABASE Vetty;
USE Vetty; 

CREATE TABLE items (
    store_id INT,
    item_id INT,
    item_name VARCHAR(100),
    PRIMARY KEY (store_id, item_id)
);

CREATE TABLE transactions (
    txn_id INT PRIMARY KEY,
    store_id INT,
    item_id INT,
    buyer_id INT,
    gross_transaction_value INT,
    purchase_time TIMESTAMP,
    refund_time TIMESTAMP NULL,
    FOREIGN KEY (store_id, item_id)
        REFERENCES items(store_id, item_id)
);

INSERT INTO items (store_id, item_id, item_name) VALUES
(1, 1, 'waffles'),
(1, 2, 'tea'),
(1, 3, 'coffee'),
(2, 1, 'scarf'),
(2, 2, 'candles'),
(2, 3, 'necklace'),
(3, 1, 'skincare'),
(3, 2, 'haircare'),
(3, 3, 'handwash');

INSERT INTO transactions 
(txn_id, store_id, item_id, buyer_id, gross_transaction_value, purchase_time, refund_time)
VALUES
(1, 1, 1, 1, 10, '2020-10-05 10:00:00', NULL),
(2, 1, 2, 2, 80, '2020-10-06 11:00:00', NULL),
(3, 1, 3, 3, 200, '2020-10-07 12:00:00', NULL),
(4, 2, 1, 1, 100, '2020-10-10 08:00:00', NULL),
(5, 2, 1, 2, 100, '2020-10-11 08:30:00', '2020-10-11 10:30:00'),
(6, 2, 2, 3, 100, '2020-10-12 09:00:00', NULL),
(7, 3, 1, 3, 500, '2020-10-15 15:00:00', NULL),
(8, 3, 2, 3, 200, '2020-10-17 16:00:00', '2020-10-18 15:00:00'),
(9, 3, 3, 2, 300, '2020-10-20 17:00:00', NULL);

