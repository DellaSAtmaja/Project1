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
- SQL queries: `sql/sales_performance_queries.sql`
- Insight report: `reports/sales_performance_insight_summary.md`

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

Struktur project dan template analisis sudah disiapkan. Analisis final dan insight numerik membutuhkan file dataset `data/raw/superstore.csv`.
