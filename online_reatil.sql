--create database online_retail
--use online_retail
--SELECT count(distinct invoiceno) distinc_order,count(distinct description) products FROM OnlineRetail 
--where CustomerID is null;

--delete OnlineRetail where Description is null;
--alter table onlineretail drop column column9,column10,column11,column12,column13,column14
--update OnlineRetail
--set customerid=0
--where CustomerID is null;
--SELECT count(distinct customerid),count(invoiceno) FROM OnlineRetail 
--where lower(description) ='discount'and invoiceno like'c%';
--delete OnlineRetail 
--where quantity<0 and invoiceno not like'c%';
--delete OnlineRetail
--where CustomerID=0 ;
--SELECT count(distinct invoiceno),count(invoiceno) FROM OnlineRetail 
--where quantity <0 ;
--select count(distinct invoiceno),count(distinct description),count(*) from OnlineRetail 
--where unitprice<=0 and invoiceno not like'c%';
--delete OnlineRetail 
--where lower(stockcode) in('amazonfee','m','bank charges','s','dot','cruk','c2','d','post');
--alter table onlineretail add sales decimal(10,2)
--update onlineretail
--set sales=Quantity*UnitPrice
--where Quantity>0;
--select count (distinct invoiceno) orders,count (Description)products ,count (distinct CustomerID)customers,sum(sales) revenue from OnlineRetail 
--where Quantity>0;
--select count (distinct invoiceno) cancelledorders,count (Description)products ,count (distinct CustomerID)customers,sum(sales) revenue from OnlineRetail 
--where Quantity<0;
--select count (distinct invoiceno) cancelledorders,count (Description)products ,count (distinct CustomerID)customers,sum(sales) revenue from OnlineRetail 
--select top 10 country,sum(sales) revenue from OnlineRetail where Quantity>0 group by country order by revenue desc ;
--select * from OnlineRetail  order by InvoiceDate;
--create view cleanedretail as select invoiceno,stockcode,description,quantity,invoicedate,
--datepart(year,invoicedate) as year,datepart(month,invoicedate) as month,format(invoicedate,'yyyy-mm')as yearmonth,
--unitprice,sales,customerid,country from onlineretail
--where quantity>0
/*with customstate as (select customerid,min(invoicedate)firstpurchasedate,max(invoicedate)lastpurchasedate,count(distinct invoiceno)frequency,sum(sales)monetary
from cleanedretail 
group by customerid),
rfm_calc as(select * ,datediff(day,lastpurchasedate,'2011-12-9') as recency from customstate),
rfm_scores as(select *,
NTILE(5)over (order by recency desc)as r_score,
NTILE(5)over (order by frequency asc)as f_score,
NTILE(5)over (order by monetary asc)as m_score 
from rfm_calc)
select customerid,,firstpurchasedate,lastpurchasedate,frequency,monetary,recency,r_score,f_score,m_score,concat(r_score,f_score,m_score) as rfm_score,
case
when r_score=5 and f_score=5 and m_score=5 then 'Champions'
when r_score=5 and f_score>=4 and m_score>=3 then 'Loyal Customers'
when r_score=5 and f_score<=2 and m_score<=2 then 'New customer'
when r_score<=2 and f_score>=4 and m_score>=4 then 'At Risk'
when r_score<=2 and f_score>=3 and m_score>=3 then 'cant lose them'
when r_score<=2 and f_score=1 and m_score<=2 then 'hibernating'
when r_score>=4 and f_score=1 and m_score>=4 then 'Potential Loyalists'
when r_score>=3 and f_score<=2 and m_score<=2 then 'promising'
when f_score>=4 and m_score<=2 then 'need attention'
else 'others'
end as segment from rfm_scores order by r_score desc,f_score desc,m_score desc;*/
select distinct description,quantity,sales from cleanedretail 
where invoiceno in (select invoiceno from cleanedretail 
where description like '20 DOLLY PEGS RETROSPOT') order by sales desc ; 

