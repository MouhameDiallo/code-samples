-- from this exercise : https://www.codewars.com/kata/642d3e2c6555a30d83798f54

WITH sub as (SELECT store.store_id, name as category, COUNT(rental_id) as num_rentals
FROM store JOIN inventory ON store.store_id = inventory.store_id
    JOIN film_category ON inventory.film_id = film_category.film_id
    JOIN category ON category.category_id = film_category.category_id
    JOIN rental ON rental.inventory_id = inventory.inventory_id
GROUP BY category.category_id, store.store_id
ORDER BY store.store_id ASC, num_rentals DESC, category ASC),

ranked as(
  SELECT *, ROW_NUMBER() OVER(
  PARTITION BY store_id
  ORDER BY num_rentals DESC, category ASC
) as rank FROM sub
)
SELECT store_id, category, num_rentals
from ranked
WHERE rank <= 5;
