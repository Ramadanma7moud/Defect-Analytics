create database DefectAnalysis;
use DefectAnalysis;

-- اجمالي عدد  العيوب و اجمالي و متوسط تكلفة الاصلاح
select 
    Count(defect_id) as total_defect,
	sum(repair_cost) as total_repair_cost,
	avg(repair_cost) as avg_repair_cost
	from defects_data;

-- تحليل العيوب حسب النوع
select 
    defect_type,
	count(defect_id) as defect_count,
	round(avg(repair_cost),2) as avg_cost
from defects_data
group by defect_type
order by defect_count desc;

-- تحليل العيوب حسب درجه الخطوره و الموقع
select
    defect_location,
	severity,
	count(defect_id) as defect_count,
	sum(repair_cost) as total_cost
from defects_data
group by defect_location, severity
order by defect_location, total_cost desc;

