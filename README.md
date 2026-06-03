# Sales Performance Dashboard Analysis

Project portofolio data analyst untuk menganalisis performa penjualan menggunakan Superstore Sales Dataset. Fokus analisis adalah memahami kontribusi revenue dan profit berdasarkan waktu, kategori produk, wilayah, customer segment, dan produk.

## Tujuan Analisis

1. Mengetahui bulan dengan penjualan tertinggi.
2. Mengidentifikasi kategori dan produk dengan revenue terbesar.
3. Membandingkan performa wilayah berdasarkan revenue, profit, dan margin.
4. Menemukan produk dengan sales tinggi tetapi profit rendah atau negatif.
5. Memberikan rekomendasi strategi untuk meningkatkan profitabilitas.

## Tools

- Python
- Jupyter Notebook
- pandas
- numpy
- matplotlib
- seaborn
- SQL

## Dataset

Dataset yang digunakan adalah **Superstore Sales Dataset**.

Letakkan file dataset mentah di:

```text
data/raw/superstore.csv
```

Setelah notebook dijalankan, data bersih akan disimpan ke:

```text
data/processed/superstore_cleaned.csv
```

## Struktur Project

```text
.
|-- README.md
|-- requirements.txt
|-- data/
|   |-- raw/
|   `-- processed/
|-- notebooks/
|-- sql/
|-- reports/
`-- assets/
```

## Metodologi

1. Data understanding
2. Data cleaning
3. Feature engineering
4. KPI summary
5. Monthly sales and profit trend
6. Category and sub-category analysis
7. Regional performance analysis
8. Customer segment analysis
9. Product performance analysis
10. Revenue vs profit comparison
11. Business recommendations

## Output

- Notebook Python: `notebooks/01_sales_performance_analysis.ipynb`
- Executed notebook: `notebooks/01_sales_performance_analysis_executed.ipynb`
- SQL queries: `sql/sales_performance_queries.sql`
- Insight report: `reports/sales_performance_insight_summary.md`

## KPI Utama

| Metric | Value |
|---|---:|
| Total Revenue | $2,297,200.86 |
| Total Profit | $286,397.02 |
| Overall Profit Margin | 12.47% |
| Total Orders | 5,009 |
| Total Customers | 793 |
| Average Order Value | $458.61 |

## Key Insights

- **Technology** menjadi kategori terkuat dengan revenue **$836,154.03**, profit **$145,454.95**, dan margin **17.40%**.
- **West** adalah wilayah dengan performa terbaik: revenue **$725,457.82**, profit **$108,418.45**, dan margin **14.94%**.
- **Consumer** menghasilkan revenue segment terbesar, tetapi **Home Office** memiliki margin profit tertinggi sebesar **14.03%**.
- Bulan revenue tertinggi adalah **November 2017**, sedangkan bulan profit tertinggi adalah **Desember 2016**.
- Terdapat **125 produk** dengan sales tinggi tetapi profit nol atau negatif, sehingga perlu evaluasi discount dan pricing.

## Visual Preview

### Monthly Revenue and Profit Trend

![Monthly Revenue and Profit Trend](assets/monthly_revenue_profit_trend.png)

### Revenue by Category

![Revenue by Category](assets/category_revenue.png)

### Profit by Region

![Profit by Region](assets/region_profit.png)

### Revenue vs Profit by Product

![Revenue vs Profit by Product](assets/revenue_vs_profit_products.png)

## Rekomendasi Bisnis

1. Prioritaskan promosi pada produk Technology dengan margin sehat.
2. Evaluasi produk high-sales-low-profit, terutama yang memiliki discount tinggi.
3. Gunakan wilayah West sebagai benchmark strategi penjualan untuk wilayah lain.
4. Pertahankan volume dari Consumer sambil meningkatkan campaign selektif untuk Home Office.
5. Monitor revenue dan profit secara bersamaan agar pertumbuhan sales tidak mengorbankan profitabilitas.

## Cara Menjalankan

Install dependency:

```bash
pip install -r requirements.txt
```

Jalankan notebook:

```bash
jupyter notebook notebooks/01_sales_performance_analysis.ipynb
```

## Status

Analisis sudah dijalankan menggunakan Superstore Sales Dataset. Processed dataset, executed notebook, SQL query, dan insight report sudah tersedia secara lokal.
