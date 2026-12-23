# 🛒 SpringCart — Microservices E-Commerce Platform

A cloud-native e-commerce backend built with Spring Boot + Spring Cloud.

## 🏗️ Architecture

```
                        ┌─────────────────────────────────────────────┐
                        │              CLIENT (React UI)               │
                        └─────────────────────┬───────────────────────┘
                                              │ HTTPS :443
                        ┌─────────────────────▼───────────────────────┐
                        │         API GATEWAY  :8080                   │
                        │  JWT Auth · Rate Limit · Load Balance        │
                        └───┬─────────┬──────────┬──────────┬─────────┘
                            │         │          │          │
               ┌────────────▼──┐ ┌────▼────┐ ┌──▼─────┐ ┌──▼──────┐
               │ Product :8081 │ │Cart:8082│ │Ord:8083│ │Pay:8084 │
               └───────┬───────┘ └────┬────┘ └──┬─────┘ └──┬──────┘
                       │              │          │          │
               ┌───────▼──────────────▼──────────▼──────────▼────────┐
               │                   MySQL :3306                         │
               │ products_db  cart_db  orders_db  payments_db         │
               └──────────────────────────────────────────────────────┘
                                         │
               ┌─────────────────────────▼────────────────────────────┐
               │              Eureka Server :8761                       │
               │              Service Discovery & Registry              │
               └──────────────────────────────────────────────────────┘
```

## 🚀 Services

| Service         | Port | Description                          |
|----------------|------|--------------------------------------|
| Eureka Server  | 8761 | Service discovery & registration     |
| API Gateway    | 8080 | JWT auth, routing, load balancing    |
| Product Service| 8081 | Product catalog, search, inventory   |
| Cart Service   | 8082 | Shopping cart management             |
| Order Service  | 8083 | Order lifecycle management           |
| Payment Service| 8084 | Payment processing & refunds         |

## 🔑 JWT Authentication

All protected routes require: `Authorization: Bearer <token>`

## ▶️ Quick Start

### Docker Compose (Recommended)
```bash
docker-compose up --build
```

### Local Development
```bash
# 1. Start MySQL
# 2. Start Eureka Server
cd eureka-server && mvn spring-boot:run

# 3. Start API Gateway
cd api-gateway && mvn spring-boot:run

# 4. Start all microservices
cd product-service && mvn spring-boot:run &
cd cart-service && mvn spring-boot:run &
cd order-service && mvn spring-boot:run &
cd payment-service && mvn spring-boot:run &
```

### Kubernetes
```bash
kubectl apply -f k8s/namespace.yml
cp k8s/secrets.example.yml k8s/secrets.yml   # then fill in your own values
kubectl apply -f k8s/secrets.yml
kubectl apply -f k8s/mysql-deployment.yml
kubectl apply -f k8s/eureka-deployment.yml
kubectl apply -f k8s/api-gateway-deployment.yml
kubectl apply -f k8s/product-deployment.yml
kubectl apply -f k8s/cart-deployment.yml
kubectl apply -f k8s/order-deployment.yml
kubectl apply -f k8s/payment-deployment.yml
```

## 📡 API Endpoints

### Products (Public)
```
GET    /api/products                  → List all products (paginated)
GET    /api/products/{id}             → Get product by ID
GET    /api/products/category/{cat}   → Filter by category
GET    /api/products/search?q=query   → Full-text search
GET    /api/products/categories       → List all categories
GET    /api/products/price-range?min=&max= → Price filter
```

### Cart (Auth Required)
```
GET    /api/cart                      → Get user's cart
POST   /api/cart/items                → Add item to cart
PUT    /api/cart/items/{productId}    → Update item quantity
DELETE /api/cart/items/{productId}    → Remove item
DELETE /api/cart                      → Clear cart
```

### Orders (Auth Required)
```
POST   /api/orders                    → Create order from cart
GET    /api/orders                    → Get user's orders
GET    /api/orders/{id}               → Get order details
POST   /api/orders/{id}/cancel        → Cancel order
PATCH  /api/orders/{id}/status        → Update order status (Admin)
```

### Payments (Auth Required)
```
POST   /api/payments                  → Process payment
GET    /api/payments/order/{orderId}  → Get payments for order
GET    /api/payments/my-payments      → Get user's payment history
POST   /api/payments/{id}/refund      → Refund payment
```

## 🌱 Seed Data
The product service auto-seeds **16 products** across 5 categories:
- **Electronics**: iPhone 15 Pro Max, Samsung S24 Ultra, Sony WH-1000XM5, MacBook Pro M3, iPad Pro, Dell XPS 15
- **Fashion**: Levi's 501, Nike Air Max 270, Adidas Ultraboost, Zara Blazer
- **Home & Kitchen**: Instant Pot, Dyson V15, Breville Barista Express
- **Sports**: Yonex Tennis Racket, Fitbit Charge 6
- **Books**: Atomic Habits, Clean Code

## 🔧 Tech Stack
- **Spring Boot 3.2** — Core framework
- **Spring Cloud 2023** — Microservices toolkit
- **Netflix Eureka** — Service discovery
- **Spring Cloud Gateway** — API Gateway (reactive)
- **OpenFeign** — Inter-service communication
- **Spring Security + JWT** — Authentication
- **Spring Data JPA + MySQL** — Persistence
- **Docker + Kubernetes** — Containerization & orchestration
- **Maven** — Build tool


## Notes
- Passwords and keys in the config files are local demo values only.
- `frontend/SpringCart.jsx` is a standalone React UI component.

## Author
**Bhavana** · [GitHub](https://github.com/Bhavanasuryan) · [LinkedIn](https://linkedin.com/in/bhavanasuryan)
