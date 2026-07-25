# High-Performance Banking Data Warehouse & ETL Automation (SCD Type 2 & Partitioning)

🚀 **مشروع هندسة بيانات متكامل يحاكي الأنظمة المليونية للبنوك والمؤسسات الكبرى لإدارة وتتبع البيانات وضبط الأداء.**

---

## 📌 عن المشروع (Project Overview)
الهدف من هذا المشروع هو بناء بنية تحتية لمستودع بيانات (DWH Architecture) قادرة على استقبال ملايين السجلات يومياً مع الحفاظ على **التتبع التاريخي الكامل لتغيرات العملاء** دون التأثير على سرعة الاستعلامات والتقارير التشغيلية.

## 🛠️ التقنيات المستخدمة (Tech Stack)
* **Database Engine:** SQL Server (SSMS)
* **ETL Automation:** SQL Server Integration Services (SSIS)
* **Performance Tuning:** Table Partitioning & Aligned Covering Indexes

---

## 🏗️ التصميم الهندسي للمشروع (Architecture Details)

### 1. أتمتة البيانات والتتبع التاريخي (SSIS & SCD Type 2)
تم بناء خط أنابيب بيانات (ETL Pipeline) يسحب البيانات من نظام العمليات الحية (**OLTP**) ويقوم بضخها في مستودع البيانات (**DWH**).
* تم تطبيق **SCD Type 2** لمراقبة حقل درجة مخاطر العملاء (`RiskRating`).
* عند تغير الحالة (مثلاً من `Low` إلى `High`)، تقوم الحزمة تلقائياً بإغلاق السجل القديم عبر حقل `ValidTo` وفتح سجل جديد بـ `ValidFrom` جديد لضمان حفظ الأرشيف التاريخي بدقة متناهية.

### 2. التجزئة الفيزيائية للأداء (Table Partitioning)
بسبب النمو المتسارع لجدول الحقائق (`Fact_Transactions`)، تم فصل البيانات في الخلفية فيزيائياً بناءً على السنوات باستخدام:
* `Partition Function`: لتحديد القواعد المنطقية للسنوات.
* `Partition Scheme`: لتوزيع الأقسام فيزيائياً على السيرفر.

### 3. تحسين أداء الاستعلامات (Performance Tuning)
* تم دمج ومحاذاة الفهارس العنقودية وغير العنقودية (**Aligned Clustered & Non-Clustered Indexes**) مع مخطط التجزئة.
* تطبيق الـ **Covering Index** مع خاصية `INCLUDE` لضمان قراءة الاستعلامات من صفحات الاندكس مباشرة.
* **النتيجة بالأرقام:** تفعيل خاصية الـ `Partition Elimination` لتقل الـ Scan Count إلى **1 فقط**، وتقليص القراءات المنطقية (`Logical Reads`) بنسبة تتجاوز **44%**، لتصبح سرعة استجابة الاستعلام **7 ملي ثانية فقط!**

---

## 📂 هيكل المجلدات (Repository Structure)
* `01-Database-Scripts/`: يحتوي على أكواد SQL لإنشاء الجداول والتجزئة والاندكسات.
* `02-SSIS-Packages/`: يحتوي على حزم الـ SSIS المصممة لإدارة الـ ETL والـ SCD.

---

## 📊 إثباتات الأداء (Screenshots & Metrics)
*(قم بوضع صور مقارنة الـ Logical Reads وصورة الـ SSIS Package هنا داخل المجلد وربطها)*



---

# High-Performance Banking Data Warehouse & ETL Automation (SCD Type 2 & Partitioning)

🚀 **An enterprise-grade data engineering project simulating high-volume banking systems to manage historical tracking, optimize query execution, and automate ETL workflows.**

---

## 📌 Project Overview

The core objective of this project is to architect a robust Data Warehouse (DWH) infrastructure capable of ingesting millions of daily records while maintaining **complete historical tracking of dimension changes**—all without compromising read performance or operational reporting speeds.

## 🛠️ Tech Stack

* **Database Engine:** SQL Server (SSMS)
* **ETL Automation:** SQL Server Integration Services (SSIS)
* **Performance Tuning:** Table Partitioning & Aligned Covering Indexes

---

## 🏗️ Technical Architecture Details

### 1. Automated ETL & Historical Tracking (SSIS & SCD Type 2)

Engineered an automated ETL pipeline to extract data from operational source systems (**OLTP**) and load it into the **DWH**.

* Implemented **Slowly Changing Dimension (SCD) Type 2** to track updates in customer risk profiles (`RiskRating`).
* Upon attribute updates (e.g., status shift from `Low` to `High`), the pipeline automatically expires the active record via `ValidTo` and inserts a new version with an updated `ValidFrom`, preserving audit trails.

### 2. Physical Data Distribution (Table Partitioning)

To handle the rapid volume growth of the fact table (`Fact_Transactions`), physical data storage was partitioned by transaction year:

* **Partition Function:** Defines boundary conditions by calendar year.
* **Partition Scheme:** Maps logical partitions onto underlying physical storage configurations.

### 3. Advanced Query Optimization & Performance Tuning

* Created **Aligned Clustered and Non-Clustered Indexes** mapped directly to the physical partition scheme.
* Implemented a **Covering Index** leveraging the `INCLUDE` clause to satisfy analytical payloads straight from leaf nodes, completely eliminating `Key/RID Lookups`.
* **Benchmarking Results:** Triggered **Partition Elimination** to isolate target data segments, dropping the Scan Count to **1**, reducing Logical Reads by **>44%**, and cutting execution time down to **7 milliseconds**.

---

## 📂 Repository Structure

* `01-Database-Scripts/`: Contains DDL scripts for table schemas, partitioning, and indexing strategies.
* `02-SSIS-Packages/`: Contains SSIS packages managing ETL workflows and SCD Type 2 logic.

---

## 📊 Performance Metrics & Verification

*(Include execution plans, SSIS pipeline diagrams, and Logical Read comparison metrics here)*