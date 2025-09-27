his repository contains a **full-featured relational database** for an E-Commerce Store implemented in **MySQL**.

Enhancements included:
- Multi-warehouse inventory
- Product variants (size/color)
- Coupons/discounts
- Multiple payments per order
- Sample seed data for testing

## Tables & Relationships

- `customers` → users of the store
- `addresses` → customer addresses (one-to-many)
- `suppliers` → product suppliers
- `categories` → product categories (hierarchical)
- `products` → catalog items
- `product_variants` → size/color variants per product
- `product_categories` → many-to-many product-category
- `warehouses` → storage locations
- `inventory` → quantity per product per warehouse
- `coupons` → optional discounts
- `orders` → customer orders
- `order_items` → products in orders (variants included)
- `payments` → multiple payments allowed per order
- `reviews` → customer product reviews

## Getting Started


