-- PROYEK: Retail Sales Dashboard
-- DESKRIPSI: Ekstraksi, agregasi, dan analisis data transaksi penjualan ritel

use retail_sales;

-- EXPLORATORY DATA ANALYSIS (EDA) DASAR
-- Tujuan: Mengintip struktur data awal dan memastikan ketersediaan kolom

select top 10 * from customers;
select top 10 * from orders;
select top 10 * from products;

-- METRIK UTAMA (KPI)
-- Tujuan: Menghitung total revenue, total order, total customer, dan total quantity terjual

--total revenue
select sum(o.quantity * p.price) as total_revenue
    from orders o
    join products p 
        on o.product_id = p.product_id;

--total order
select count(order_id) as total_orders from orders;

--total customer
select count(customer_id) as total_customers from customers;

--total quantity terjual
select sum(quantity) as total_quantity_sold from orders;

-- ANALISIS PERFORMA KATEGORI
-- Tujuan: Mengetahui kategori produk mana yang menghasilkan omzet terbesar
select p.category, sum(o.quantity * p.price) as category_revenue
    from orders o
    join products p 
        on o.product_id = p.product_id
    group by p.category;

-- ANALISIS DEMOGRAFI & WILAYAH PELANGGAN
-- Tujuan: Menganalisis persebaran kota yang paling aktif bertransaksi
select c.city, count(o.order_id) as total_orders
    from customers c
    join orders o 
        on c.customer_id = o.customer_id
    group by c.city
    order by total_orders desc;

-- ANALISIS METODE PEMBAYARAN
-- Tujuan: Mengetahui preferensi cara bayar pelanggan untuk strategi promosi
select payment_method, count(order_id) as total_orders
    from orders
    group by payment_method
    order by total_orders desc;

-- ANALISIS DISTRIBUSI USIA
-- Tujuan: Memahami kelompok usia mayoritas pelanggan yang berbelanja
select age, count(customer_id) as total_customers
    from customers
    group by age
    order by total_customers desc;

-- Top 5 Pelanggan dengan Pengeluaran Tertinggi
-- Tujuan: Menemukan pelanggan bernilai tinggi untuk penargetan loyalitas
WITH CustomerSpending AS (
    SELECT 
        c.customer_id,
        c.city,
        SUM(o.quantity * p.price) AS total_spent
    FROM customers c
    JOIN orders o 
        ON c.customer_id = o.customer_id
    JOIN products p 
        ON o.product_id = p.product_id
    GROUP BY 
        c.customer_id, 
        c.city
)
SELECT TOP 5 
    customer_id, 
    city, 
    total_spent
FROM CustomerSpending
ORDER BY total_spent DESC;