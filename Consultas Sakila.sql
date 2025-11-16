# Gema Antón
#Ejercicios BBDD Sakila


-- Para este ejercicio utilizaremos la bases de datos Sakila que hemos estado utilizando durante el repaso de SQL.
--  Es una base de datos de ejemplo que simula una tienda de alquiler de películas. 
-- Contiene tablas como `film` (películas), `actor` (actores), `customer` (clientes), `rental` (alquileres),
-- `category` (categorías), entre otras. Estas tablas contienen información sobre películas, actores, clientes, 
-- alquileres y más, y se utilizan para realizar consultas y análisis de datos en el contexto de una tienda de alquiler de películas.

# 1. Selecciona todos los nombres de las películas sin que aparezcan duplicados.

/* Lo primero de todo voy a ubicarme en la base de datos Sakila.
	Para que no aparezcan duplicados uso distinct columna */

USE Sakila;
-- 
SELECT DISTINCT TITLE
FROM FILM;

# 2. Muestra los nombres de todas las películas que tengan una clasificación de "PG-13".

SELECT title AS Titulo, rating AS Categoria
FROM FILM
WHERE rating = 'PG-13';


# 3. Encuentra el título y la descripción de todas las películas que contengan la cadena de caracteres "amazing" en su descripción.

SELECT title Pelicula, description Descripción
FROM FILM
WHERE description LIKE '%amazing%';

# 4. Encuentra el título de todas las películas que tengan una duración mayor a 120 minutos.
# Uso lenght para hacer check rápido de que su duración es mayor a 120

SELECT title Pelicula, length Duracion
FROM film
WHERE length > 120;

# 5. Recupera los nombres y apellidos de todos los actores.
-- con distinct me da 199 rows, por tanto hay uno que se repite, pero no se repite su ID.
-- Primero extraigo con la primera consulta, luego saco el duplicado con su id

SELECT DISTINCT first_name, last_name
FROM actor;
--
SELECT a.first_name, a.last_name, a.actor_id
FROM actor a
INNER JOIN actor b
ON a.first_name = b.first_name
WHERE a.last_name  = b.last_name
AND a.actor_id <> b.actor_id; 

# 6. Encuentra el nombre y apellidos de los actores que tengan "Gibson" en su apellido.

SELECT first_name Nombre, last_name Apellidos
FROM actor
WHERE last_name in ('Gibson');

-- 

# 7. Encuentra los nombres y apellidos de los actores que tengan un actor_id entre 10 y 20.

SELECT first_name Nombre, last_name Apellidos, actor_id
FROM actor
WHERE actor_id BETWEEN 10 and 20;

# 8. Encuentra el título de las películas en la tabla `film` que no sean ni "R" ni "PG-13" en cuanto a su clasificación.

SELECT title Pelicula, rating Clasificación
FROM film
WHERE rating NOT IN ('R','PG-13');

#9. Encuentra la cantidad total de películas en cada clasificación de la tabla `film` y muestra la clasificación junto con el recuento.

SELECT c.name Categoria, COUNT(f.film_id) 'Total Peliculas'
FROM FILM f
INNER JOIN FILM_CATEGORY fc
ON f.film_id = fc.film_id
INNER JOIN CATEGORY C
ON c.category_id = fc.category_id
GROUP BY c.name;

#10. Encuentra la cantidad total de películas alquiladas por cada cliente y muestra el ID del cliente, 
# su nombre y apellido junto con la cantidad de películas alquiladas.

SELECT * FROM customer;
SELECT * FROM RENTAL;

SELECT c.customer_id ID, CONCAT(c.first_name , ' ' ,c.last_name ) 'Nombre y Apellido', COUNT(r.rental_id) `Total Peliculas`
FROM rental r
INNER JOIN customer c
ON c.customer_id = r.customer_id
GROUP BY c.customer_id ;


# 11. Encuentra la cantidad total de películas alquiladas por categoría y muestra el nombre de la categoría 
# junto con el recuento de alquileres.

SELECT * FROM RENTAL;
SELECT * FROM film;
SELECT * FROM Customer;
select * from inventory;
SELECT * FROM category;
SELECT * FROM film_category;


SELECT c.name Categoria, count(r.inventory_id) 'Alquileres por categoría'
FROM category c
INNER JOIN film_category fc
ON c.category_id = fc.category_id
INNER JOIN inventory i 
ON i.film_id = fc.film_id
INNER JOIN rental R 
ON R.inventory_id = i.inventory_id
GROUP BY c.name;


# 12. Encuentra el promedio de duración de las películas para cada clasificación de la tabla `film` y muestra la clasificación junto con el promedio de duración.

SELECT rating Clasificación, AVG(length) 'Promedio Duración'
FROM film
GROUP BY rating;

# 13. Encuentra el nombre y apellido de los actores que aparecen en la película con title "Indian Love".

SELECT * FROM film;
SELECT * FROM film_actor;
SELECT * FROM actor;

SELECT CONCAT(a.first_name ,' ',a.last_name ) AS Nombre, f.title Titulo
FROM actor a
INNER JOIN film_actor fa
ON a.actor_id = fa.actor_id
INNER JOIN film f
ON fa.film_id = f.film_id
WHERE F.title in ("Indian Love");



# 14. Muestra el título de todas las películas que contengan la cadena de caracteres "dog" o "cat" en su descripción.

SELECT title Pelicula, description Descripción
FROM FILM
WHERE description LIKE '%cat%'
OR description LIKE '%dog%';

# 15. Hay algún actor o actriz que no aparezca en ninguna película en la tabla `film_actor`.
USE SAKILA;
SELECT a.first_name, a.last_name, f.film_id
FROM actor a
LEFT JOIN film_actor f
ON a.actor_id = f.actor_id
WHERE f.actor_id IS NULL
;

# 16. Encuentra el título de todas las películas que fueron lanzadas entre el año 2005 y 2010.

select * from film;

SELECT title, release_year
FROM FILM
WHERE release_year IN (2005, 2006, 2007, 2008, 2009, 2010);


# 17. Encuentra el título de todas las películas que son de la misma categoría que "Family".
#Subconsulta

SELECT * FROM category;
SELECT * FROM film_category;

SELECT f.title Pelicula, c.name Categoria
FROM FILM f
INNER JOIN film_category fc 
ON f.film_id = fc.film_id
INNER JOIN category c
ON c.category_id = fc.category_id
WHERE c.name IN (SELECT name
				FROM category 	
                WHERE name = 'Family');			
				

# 18. Muestra el nombre y apellido de los actores que aparecen en más de 10 películas.

SELECT * FROM ACTOR;
SELECT * FROM film_actor;

SELECT CONCAT(a.first_name, ' ',a.last_name) Nombre, count(f.film_id) 'Total Peliculas'
FROM actor a
INNER JOIN film_actor f
ON a.actor_id = f.actor_id
GROUP BY f.actor_id
HAVING count(f.film_id)>10;

# 19. Encuentra el título de todas las películas que son "R" y tienen una duración mayor a 2 horas en la tabla `film`.

SELECT * FROM film;
SELECT * FROM category;
SELECT * FROM film_category;

SELECT title, rating, length 
FROM film
WHERE rating = 'R' AND
length > 120;

# 20. Encuentra las categorías de películas que tienen un promedio de duración superior a 120 minutos
# y muestra el nombre de la categoría junto con el promedio de duración.

SELECT * FROM film;
SELECT * FROM category;
SELECT * FROM film_category;


SELECT  c.name, AVG(f.length) 
FROM film f
INNER JOIN film_category fc
ON fc.film_id = f.film_id
INNER JOIN category c 
ON c.category_id = fc.category_id
GROUP BY c.name
HAVING AVG(f.length)>120
;

# 21. Encuentra los actores que han actuado en al menos 5 películas y muestra el nombre del actor junto con la cantidad de películas en las que han actuado.
USE sakila;
SELECT * FROM actor;
SELECT * FROM film_actor;

SELECT CONCAT(a.first_name, ' ',a.last_name) Nombre, count(f.film_id) 
FROM actor a
INNER JOIN film_actor f
ON a.actor_id = f.actor_id
GROUP BY f.actor_id
HAVING count(f.film_id) > 5;

#22. Encuentra el título de todas las películas que fueron alquiladas por más de 5 días. Utiliza una subconsulta para encontrar los rental_ids con una duración superior a 5 días y luego selecciona las películas correspondientes.

SELECT * FROM RENTAL;
SELECT * FROM INVENTORY;
SELECT * FROM FILM;

SELECT f.title , DATEDIFF(return_date, rental_date) AS Dias, r.rental_id
FROM film f
INNER JOIN inventory i 
ON f.film_id = i.film_id
INNER JOIN rental r 
ON r.inventory_id = i.inventory_id
WHERE r.rental_id IN (
    SELECT rental_id
    FROM rental
    WHERE DATEDIFF(return_date, rental_date) > 5
);


#23. Encuentra el nombre y apellido de los actores que no han actuado en ninguna película de la categoría "Horror". 
# Utiliza una subconsulta para encontrar los actores que han actuado en películas de la categoría "Horror" y luego exclúyelos de la lista de actores.

SELECT * FROM ACTOR;
SELECT * FROM FILM_ACTOR;
SELECT * FROM FILM;
SELECT * FROM film_category;
SELECT * FROM CATEGORY;

SELECT a.first_name, a.last_name
FROM actor a
WHERE a.actor_id NOT IN (
    SELECT fa.actor_id
    FROM film_actor fa
    INNER JOIN film f ON f.film_id = fa.film_id
    INNER JOIN film_category fc ON fc.film_id = f.film_id
    INNER JOIN category c ON c.category_id = fc.category_id
    WHERE c.name = 'Horror'
);


#24. Encuentra el título de las películas que son comedias y tienen una duración mayor a 180 minutos en la tabla `film`.

SELECT  f.title, f.length, c.name
FROM film f
INNER JOIN film_category fc
ON fc.film_id = f.film_id
INNER JOIN category c 
ON c.category_id = fc.category_id
WHERE c.name in ('Comedy')
AND F.length>180
;



/*

- Dominar las queries básicas
- Dominar las funciones `groupby`, `where` y `having``. \*
- Dominar el uso de `joins` (incluyendo `union` y `union all``)\*
- Dominar el uso de subconsultas. \*
- Dominar el uso de las subconsultas correlacionadas

### Otros criterios a tener en cuenta

- El repositorio de GitHub debe tener README explicando en qué consiste el proyecto y quién lo ha hecho

¡Al turrón!
*/
