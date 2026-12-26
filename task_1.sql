-- Задание 1. Количество заказов в доставке у каждого курьера

SELECT c.login,
       COUNT(o.id) AS orders_count
FROM "Couriers" AS c
LEFT JOIN "Orders" AS o ON c.id = o."courierId"
    AND o."inDelivery" = TRUE
GROUP BY c.login;