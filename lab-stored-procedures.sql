USE sakila;


# In the previous lab we wrote a query to find first name, last name, and emails of all the customers who rented Action movies. 
# Convert the query into a simple stored procedure.

DELIMITER //

CREATE PROCEDURE rented_action_movie_customers()
BEGIN
    SELECT c.first_name, c.last_name, c.email
    FROM customer c
    JOIN rental r
        ON c.customer_id = r.customer_id
    JOIN inventory i
        ON r.inventory_id = i.inventory_id
    JOIN film f
        ON f.film_id = i.film_id
    JOIN film_category fc
        ON fc.film_id = f.film_id
    JOIN category cat
        ON cat.category_id = fc.category_id
    WHERE cat.name = 'Action'
    GROUP BY c.first_name, c.last_name, c.email;
END //

DELIMITER ;

CALL rented_action_movie_customers();


-- Now keep working on the previous stored procedure to make it more dynamic. 
-- Update the stored procedure in a such manner that it can take a string argument for the category name and return the results for all customers that rented movie of that category/genre. 
-- For eg., it could be action, animation, children, classics, etc.

DELIMITER //

CREATE PROCEDURE customers_per_category (
    IN category_name VARCHAR(50)
)
BEGIN
    SELECT c.first_name, c.last_name, c.email
    FROM customer c
    JOIN rental r
        ON c.customer_id = r.customer_id
    JOIN inventory i
        ON r.inventory_id = i.inventory_id
    JOIN film f
        ON f.film_id = i.film_id
    JOIN film_category fc
        ON fc.film_id = f.film_id
    JOIN category cat
        ON cat.category_id = fc.category_id
    WHERE cat.name = category_name
    GROUP BY c.first_name, c.last_name, c.email;
END //

DELIMITER ;

CALL customers_per_category('Animation');



-- Write a query to check the number of movies released in each movie category. 

SELECT c.name AS category, COUNT(f.film_id) AS movie_count
FROM category c
JOIN film_category fc
    ON c.category_id = fc.category_id
JOIN film f
    ON fc.film_id = f.film_id
GROUP BY c.name;


-- Convert the query in to a stored procedure to filter only those categories that have movies released greater than a certain number. 
-- Pass that number as an argument in the stored procedure.

DELIMITER //

CREATE PROCEDURE categories_with_low_count (
    IN low_movie_count INT
)
BEGIN
    SELECT c.name AS category, COUNT(f.film_id) AS movie_count
    FROM category c
    JOIN film_category fc
        ON c.category_id = fc.category_id
    JOIN film f
        ON fc.film_id = f.film_id
    GROUP BY c.name
    HAVING COUNT(f.film_id) > min_movie_count;
END //

DELIMITER ;

CALL categories_with_min_movies(60);


