create database fictionalMusic_DB;

use fictionalMusic_DB;

show tables;

show full tables;

select * from employee;

select * from invoice;

select * from employee order by HireDate asc limit 1;

select BillingCountry, count(InvoiceDate) as InvoiceCount from invoice group by Billingcountry order by InvoiceCount asc;

select * from invoice order by Total desc ;

select BillingCity , total from invoice order by Total desc limit 1;

select c.FirstName, c.LastName, i.BillingAddress, i.Total from customer c inner join invoice i on c.CustomerId=i.CustomerId order by i.Total desc limit 1;

select * from customer;

select * from invoiceline;

select * from genre;

select * from track;

select distinct c.FirstName, c.LastName, c.Email from customer as c 
join invoice as i on c.CustomerId = i.CustomerId
join invoiceLine as il on i.invoiceId=il.invoiceId
join Track as t  on t.trackId=il.trackId
join genre as g on g.genreId= t.genreId where g.name='Rock';


select * from artist;

select * from album;

select a.Name  as Name from artist as a join album as ab on a.ArtistId=ab.ArtistId
join track as t on ab.AlbumId=t.AlbumId
join genre as g on t.genreId=g.genreId where g.Name='Rock';

with averageTL as ( select avg(Milliseconds) as Average from track )

select * from averageTL;

select * from track; 

select Name from track t where t.milliseconds>(select avg(milliseconds) from track);

select * from track;

select * from album;

select * from artist;

select * from invoiceline;

with artistspent as (select a.artistId as ArtistId, a.Name as Name, sum(il.unitprice * il.quantity) as sumOfunitsQuantity , il.invoiceId as invoiceId from invoiceLine as il
join track as t on il.trackId=t.trackId
join album as al on t.albumId=al.albumId
join artist  as a on a.artistId=al.artistId
group by a.artistId, a.name, il.invoiceId)


select c.customerId, c.firstname, c.lastname, aspent.Name ,sum(aspent.sumOfunitsQuantity) as Total_spent from artistspent aspent 
join invoice i on i.invoiceId=aspent.invoiceId
join customer c on c.customerId=i.customerId
group by c.customerId,c.firstName,c.lastName, aspent.name
order by total_spent desc;

select * from genre;
select * from customer;
select * from invoice;

select c.CustomerId, c.City,round(sum(il.UnitPrice),2) as sumOfUnit from customer c
join invoice i on c.CustomerId = i.CustomerId
join invoiceLine il on i.InvoiceId = il.InvoiceId group by c.CustomerId, c.City; 