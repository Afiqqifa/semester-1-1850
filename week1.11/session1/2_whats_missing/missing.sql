select m.name, m.item_id, o.order_id from menu_items m left join order_items o on m.item_id=o.item_id group by m.item_id;

select o.order_id, o.customer_id from orders o left join reviews r on o.order_id=r.order_id where r.order_id is null;

select c.customer_id from customers c left join loyalty_accounts l on c.customer_id=l.customer_id where l.account_id is null;
