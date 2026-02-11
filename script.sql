CREATE TABLE kasutajad(
id INTEGER PRIMARY KEY AUTOINCREMENT,
first_name TEXT NOT NULL,
last_name TEXT NOT NULL,
email TEXT NOT NULL,
tekefon TEXT NOT NULL
);

ALTER  TABLE kasutajad RENAME TO users ;

ALTER  TABLE users RENAME  COLUMN telefon TO phone ;

ALTER  TABLE users ADD  COLUMN image INTEGER ;			

INSERT INTO users(first_name, last_name, email, phone,image)
VALUES ('Mario', 'Super', 'mario@email.com', '55555888', 'mario.jpg');
INSERT INTO users (first_name, last_name, email, phone,image);
VALUES ('Karl', 'Suur', 'karl@email.com', '55555888', 'karl.jpg');


SELECT * FROM users WHERE first_name LIKE 'G%' AND email LIKE '%.COM';


SELECT*,
	CASE
		WHEN phone LIKE '137%' THEN 'EESTI'
		ELSE '---'
	END AS eesti
FROM users,
SELECT*,
	CASE
		WHEN email LIKE '%gov%' OR '%edu%' THEN 'HARIDUSASTATUS'
		ELSE '---'
	END AS asutus
FROM users ORDER BY eesti DESC
;


UPDATE users
SET email = 'muudetud@gmail.com', phone = '123'
WHERE id = 1;

DELETE FROM users
WHERE id BETWEEN 5 AND 10;
															  