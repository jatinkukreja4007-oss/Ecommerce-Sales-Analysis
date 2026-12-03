# E-commerce Sales Analysis - Key Insights

This file contains the key findings from analysing the sample e-commerce database using MySQL.

## 1. Total Revenue

- Total revenue from delivered orders: **21,121**
- Only delivered orders were considered.
- Cancelled and pending orders were excluded.

## 2. Top 5 Best-Selling Products

| Product | Quantity Sold |
|---|---:|
| Water Bottle | 8 |
| Notebook Set | 7 |
| Wireless Mouse | 4 |
| USB-C Hub | 4 |
| Keyboard | 3 |

- Water Bottle had the highest quantity sold.
- Notebook Set was the second best-selling product.

## 3. Revenue by Product Category

| Category | Total Revenue |
|---|---:|
| Electronics | 13,489 |
| Lifestyle | 3,192 |
| Home | 2,697 |
| Stationery | 1,743 |

- Electronics generated the highest revenue.
- Stationery generated the lowest revenue.

## 4. Monthly Revenue Trend

| Month | Revenue |
|---|---:|
| April 2024 | 7,639 |
| May 2024 | 13,482 |

- Revenue increased from April to May.
- May generated higher revenue than April.

## 5. Top 3 Customers by Spending

| Customer | Total Spending |
|---|---:|
| Diya Patel | 5,195 |
| Aarav Shah | 5,144 |
| Kabir Mehta | 3,598 |

- Diya Patel had the highest total spending.
- Aarav Shah was a close second.

## 6. Repeat Customers

| Customer | Delivered Orders |
|---|---:|
| Aarav Shah | 3 |
| Diya Patel | 2 |

- Two customers placed more than one delivered order.
- Aarav Shah had the highest number of delivered orders.

## 7. Products Never Sold in Delivered Orders

- The query returned no products.
- All six products appeared in at least one delivered order.
- Therefore, every product in this sample dataset had at least one delivered sale.

## Overall Conclusion

The analysis shows that Electronics generated the highest revenue, while Water Bottle had the highest quantity sold.

May recorded higher revenue than April. Aarav Shah and Diya Patel were the only repeat customers based on delivered orders.

This project helped practise SQL joins, aggregate functions, grouping, filtering, sorting, and handling NULL values to answer business questions.
