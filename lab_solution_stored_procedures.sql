USE sakila;
#find first name, last name, and emails of all the customers who rented Action movies.
SELECT first_name, last_name, email
FROM customer
INNER JOIN rental
USING(customer_id)
INNER JOIN inventory
USING(inventory_id)
INNER JOIN FILM
USING(film_id)
INNER JOIN film_category
USING(film_id)
INNER JOIN category
USING(category_id)
WHERE name ="Action"
GROUP BY first_name, last_name, email;

DELIMITER //
CREATE PROCEDURE customers_by_category2(
IN p_category_name varchar(20)
)
BEGIN
SELECT first_name, last_name, email
FROM customer 
INNER JOIN rental
USING(customer_id)
INNER JOIN inventory
USING(inventory_id)
INNER JOIN FILM
USING(film_id)
INNER JOIN film_category
USING(film_id)
INNER JOIN category
USING(category_id)
WHERE category.name = p_category_name
GROUP BY first_name, last_name, email;

END //
DELIMITER ;



CALL customers_by_category2('Action');
CALL customers_by_category2('Drama');

SELECT COUNT(film_id) AS film_num, category.name
FROM FILM_CATEGORY
INNER JOIN CATEGORY
USING (category_id)
GROUP BY category_id;

#Convert the query into a stored procedure to filter only those categories that have movies released greater than a 
#certain number. Pass that number as an argument in the stored procedure

DELIMITER //
CREATE PROCEDURE get_category_high_num3 ()
BEGIN 
SELECT COUNT(film_id) AS film_num, category.name
FROM FILM_CATEGORY
INNER JOIN CATEGORY
USING (category_id)
GROUP BY category_id, category.name
HAVING COUNT(film_id)>60;
END //
DELIMITER ;

CALL get_category_high_num3();

