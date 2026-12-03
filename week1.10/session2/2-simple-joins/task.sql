-- How many loyalty account holders are there in each tier? Show the tier and the count.select tier, count(tier) from loyalty_accounts group by tier;
select tier, count(tier) from loyalty_accounts group by tier;
-- Show each order's ID next to the name of the restaurant it came from.
select orders.order_id, restaurants.name from orders join restaurants on orders.restaurant_id= restaurants.restaurant_id;
-- Show each menu item's name next to its restaurant's name.
 select restaurants.name, menu_items.name from restaurants join menu_items on restaurants.restaurant_id=menu_items.restaurant_id;
-- Show each loyalty account's tier next to the customer's name.
select loyalty_accounts.tier, customers.name from loyalty_accounts join customers on loyalty_accounts.customer_id=customers.customer_id;
-- List all orders from Italian restaurants, newest first.
select orders.order_id, orders.order_time from orders join restaurants on orders.restaurant_id=restaurants.restaurant_id and restaurants.cuisine='Italian' order by orders.order_time desc;
-- Shselect rewards.name from rewards join reward_transactions on rewards.reward_id=reward_transactions.reward_id;
-- How many menu items does each restaurant offer? Show the restaurant's name.
-- Shselect rewards.name from rewards join reward_transactions on rewards.reward_id=reward_transactions.reward_id;
-- How many orders has each driver delivered? Show the driver's name, busiest first.
select drivers.name, count(orders.order_id) from drivers join orders on drivers.driver_id=orders.driver_id and orders.status='delivered' group by drivers.name order by count(orders.order_id) desc;
-- Which reward has been used the most? Show its name.
select rewards.name, count(reward_transactions.order_id) from rewards join reward_transactions on rewards.reward_id=reward_transactions.reward_id group by rewards.name order by count(reward_transactions.order_id) desc limit 1;
-- Challenge: What is the average rating of reviews for each restaurant? Show the restaurant's name, rounded to 1 decimal place.
