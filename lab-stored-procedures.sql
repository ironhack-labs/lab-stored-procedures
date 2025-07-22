USE sakila;

DROP PROCEDURE IF EXISTS get_action_movie_customers;
DROP PROCEDURE IF EXISTS get_movie_customers;
DROP PROCEDURE IF EXISTS get_movie_count;


-- Convert the query into a simple stored procedure.
DELIMITER //
CREATE PROCEDURE get_action_movie_customers()
BEGIN
  select first_name, last_name, email
  from customer
  join rental on customer.customer_id = rental.customer_id
  join inventory on rental.inventory_id = inventory.inventory_id
  join film on film.film_id = inventory.film_id
  join film_category on film_category.film_id = film.film_id
  join category on category.category_id = film_category.category_id
  where category.name = "Action"
  group by first_name, last_name, email;
END //
DELIMITER;


-- Update the stored procedure in a such manner that it can take a string argument 
-- for the category name and return the results for all customers that rented movie of
--  that category/genre. For eg., it could be action, animation, children, classics, etc.

DELIMITER //
CREATE PROCEDURE get_movie_customers(category_name VARCHAR(20))
BEGIN
  select first_name, last_name, email
  from customer
  join rental on customer.customer_id = rental.customer_id
  join inventory on rental.inventory_id = inventory.inventory_id
  join film on film.film_id = inventory.film_id
  join film_category on film_category.film_id = film.film_id
  join category on category.category_id = film_category.category_id
  where category.name = category_name
  group by first_name, last_name, email;
END;

CALL get_movie_customers("Action")

DELIMITER //
CREATE PROCEDURE get_movie_count(min_movie_count INT)
BEGIN
	SELECT 
		c.name,
		COUNT(fc.film_id) as movie_count
	FROM category as c
	JOIN film_category as fc
	ON c.category_id = fc.category_id
	GROUP BY c.name
	HAVING COUNT(fc.film_id) > min_movie_count
	ORDER BY COUNT(fc.film_id) DESC;
END;

CALL get_movie_count(60)
