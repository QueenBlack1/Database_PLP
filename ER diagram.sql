// E-Commerce Store Database ER Diagram

Table customers {
  customer_id bigint [pk]
  first_name varchar
  last_name varchar
  email varchar [unique]
  phone varchar
  created_at timestamp
  updated_at timestamp
}

Table addresses {
  address_id bigint [pk]
  customer_id bigint [ref: > customers.customer_id]
  label varchar
  line1 varchar
  line2 varchar
  city varchar
  state varchar
  postal_code varchar
  country varchar
  is_primary boolean
  created_at timestamp
}

Table suppliers {
  supplier_id bigint [pk]
  name varchar
  contact_email varchar
  phone varchar
  created_at timestamp
}

Table categories {
  category_id int [pk]
  name varchar [unique]
  parent_id int [ref: > categories.category_id]
  description text
}

Table products {
  product_id bigint [pk]
  sku varchar [unique]
  name varchar
  description text
  price decimal
  active boolean
  supplier_id bigint [ref: > suppliers.supplier_id]
  created_at timestamp
  updated_at timestamp
}

Table product_variants {
  variant_id bigint [pk]
  product_id bigint [ref: > products.product_id]
  variant_name varchar
  price decimal
  stock_quantity int
}

Table product_categories {
  product_id bigint [ref: > products.product_id]
  category_id int [ref: > categories.category_id]
  [pk, unique: product_id, category_id]
}

Table warehouses {
  warehouse_id bigint [pk]
  name varchar
  location varchar
  created_at timestamp
}

Table inventory {
  inventory_id bigint [pk]
  product_id bigint [ref: > products.product_id]
  warehouse_id bigint [ref: > warehouses.warehouse_id]
  quantity int
  last_restocked timestamp
}

Table coupons {
  coupon_id bigint [pk]
  code varchar [unique]
  discount_type enum
  discount_value decimal
  active boolean
  expires_at timestamp
}

Table orders {
  order_id bigint [pk]
  customer_id bigint [ref: > customers.customer_id]
  shipping_address_id bigint [ref: > addresses.address_id]
  billing_address_id bigint [ref: > addresses.address_id]
  coupon_id bigint [ref: > coupons.coupon_id]
  order_total decimal
  order_status enum
  placed_at timestamp
  updated_at timestamp
}

Table order_items {
  order_item_id bigint [pk]
  order_id bigint [ref: > orders.order_id]
  product_id bigint [ref: > products.product_id]
  variant_id bigint [ref: > product_variants.variant_id]
  unit_price decimal
  quantity int
  line_total decimal
}

Table payments {
  payment_id bigint [pk]
  order_id bigint [ref: > orders.order_id]
  amount decimal
  payment_method enum
  payment_status enum
  paid_at timestamp
  created_at timestamp
}

Table reviews {
  review_id bigint [pk]
  product_id bigint [ref: > products.product_id]
  customer_id bigint [ref: > customers.customer_id]
  rating tinyint
  title varchar
  body text
  created_at timestamp
}

// Relationships
Ref: product_variants.product_id > products.product_id
Ref: product_categories.product_id > products.product_id
Ref: product_categories.category_id > categories.category_id
Ref: inventory.product_id > products.product_id
Ref: inventory.warehouse_id > warehouses.warehouse_id
Ref: orders.customer_id > customers.customer_id
Ref: orders.shipping_address_id > addresses.address_id
Ref: orders.billing_address_id > addresses.address_id
Ref: orders.coupon_id > coupons.coupon_id
Ref: order_items.order_id > orders.order_id
Ref: order_items.product_id > products.product_id
Ref: order_items.variant_id > product_variants.variant_id
Ref: payments.order_id > orders.order_id
Ref: reviews.product_id > products.product_id
Ref: reviews.customer_id > customers.customer_id
