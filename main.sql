-- Instructions
-- Write queries, stored procedures to answer the following questions:

-- In the previous lab we wrote a query to find first name, last name, and emails of all the customers who rented Action movies. Convert the query into a simple stored procedure. Use the following query:
/*
  select first_name, last_name, email
  from customer
	  join rental on customer.customer_id = rental.customer_id
	  join inventory on rental.inventory_id = inventory.inventory_id
	  join film on film.film_id = inventory.film_id
	  join film_category on film_category.film_id = film.film_id
	  join category on category.category_id = film_category.category_id
  where category.name = "Action"
  group by first_name, last_name, email;
*/

DELIMITER //


CREATE PROCEDURE GetActionMovieCustomers()
BEGIN
    SELECT first_name, last_name, email
    FROM customer
    JOIN rental ON customer.customer_id = rental.customer_id
    JOIN inventory ON rental.inventory_id = inventory.inventory_id
    JOIN film ON film.film_id = inventory.film_id
    JOIN film_category ON film_category.film_id = film.film_id
    JOIN category ON category.category_id = film_category.category_id
    WHERE category.name = "Action"
    GROUP BY first_name, last_name, email;
END //

DELIMITER ;


 CALL GetActionMovieCustomers();

-- Now keep working on the previous stored procedure to make it more dynamic. Update the stored procedure in a such manner that it can take a string argument for the category name and return the results for all customers that rented movie of that category/genre. For eg., it could be action, animation, children, classics, etc.
DELIMITER //

CREATE PROCEDURE GetMovieCustomers_by_genre(in genre varchar(15))
BEGIN
    SELECT first_name, last_name, email
    FROM customer
    JOIN rental ON customer.customer_id = rental.customer_id
    JOIN inventory ON rental.inventory_id = inventory.inventory_id
    JOIN film ON film.film_id = inventory.film_id
    JOIN film_category ON film_category.film_id = film.film_id
    JOIN category ON category.category_id = film_category.category_id
    WHERE category.name = genre
    GROUP BY first_name, last_name, email;
END //

DELIMITER ;

CALL GetMovieCustomers_by_genre ("Action");
CALL GetMovieCustomers_by_genre ("Children");



-- Write a query to check the number of movies released in each movie category. Convert the query in to a stored procedure to filter only those categories that have movies released greater than a certain number. Pass that number as an argument in the stored procedure.

DELIMITER //


-- DROP PROCEDURE IF EXISTS get_genres_by_number_of_movies;

CREATE PROCEDURE get_genres_by_number_of_movies(in num int)
select * from
	(
	select distinct 
	 c.name as category_name
	, count(film_id) over(partition by category_id) as number_of_movies
    from film_category
    join category c
    using (category_id)
    ) as sub
    where sub.number_of_movies > num ;
END //

DELIMITER ;

CALL get_genres_by_number_of_movies(60);

