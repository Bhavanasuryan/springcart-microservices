CREATE DATABASE IF NOT EXISTS springcart_products;
CREATE DATABASE IF NOT EXISTS springcart_cart;
CREATE DATABASE IF NOT EXISTS springcart_orders;
CREATE DATABASE IF NOT EXISTS springcart_payments;
GRANT ALL PRIVILEGES ON springcart_products.* TO 'root'@'%';
GRANT ALL PRIVILEGES ON springcart_cart.* TO 'root'@'%';
GRANT ALL PRIVILEGES ON springcart_orders.* TO 'root'@'%';
GRANT ALL PRIVILEGES ON springcart_payments.* TO 'root'@'%';
FLUSH PRIVILEGES;
