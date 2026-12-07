SET NOCOUNT ON;

declare @v_tbl_emps table
(emp_id varchar(15) not null);

INSERT INTO @v_tbl_emps (emp_id)
VALUES 
 ('407054')
,('314364')
,('427042')
,('302976')
,('334197')
,('403690')
,('432566')
,('432148')
,('225384')
,('424506')


select count(*) as cnt from @v_tbl_emps;
/*
select *
from @v_tbl_emps assocs
left join DBShrpn..employee emp ON
assocs.emp_id = emp.emp_id
*/
/*
select pmt.*
from @v_tbl_emps assocs
left join DBShrpy..emp_pmt pmt ON
assocs.emp_id = pmt.emp_id
*/

/*
delete from DBShrpn..employee
where emp_id in (select emp_id from @v_tbl_emps)
*/

select *
from DBShrpn..employee
where emp_id in (select emp_id from @v_tbl_emps)
