--use w3resource
--go

--1. From the following table, write a SQL query to find those employees who receive a higher salary than 
--the employee with ID 163. Return first name, last name.

--select 
--	FIRST_NAME, 
--	LAST_NAME 
--from employees
--where SALARY > (
--					select SALARY from employees
--					where EMPLOYEE_ID = 163
--				)


--2. From the following table, write a SQL query to find out which employees have the same designation
--as the employee whose ID is 169. Return first name, last name, department ID and job ID.

--select 
--	FIRST_NAME,
--	LAST_NAME,
--	DEPARTMENT_ID,
--	JOB_ID
--from employees
--where JOB_ID = (
--					select JOB_ID 
--					from employees 
--					where EMPLOYEE_ID = 169
--				)


--3. From the following table, write a SQL query to find those employees whose salary 
--matches the lowest salary of any of the departments. Return first name, last name and department ID.

--select 
--	FIRST_NAME,
--	LAST_NAME,
--	DEPARTMENT_ID
--from employees
--where SALARY = ANY(
--					select MIN(SALARY) 
--					from employees 
--					group by DEPARTMENT_ID
--				 )

--4.  From the following table, write a SQL query to find those employees who earn more than the average salary.
--Return employee ID, first name, last name.

--select 
--	EMPLOYEE_ID,
--	FIRST_NAME,
--	LAST_NAME
--from employees
--where SALARY > (
--					select AVG(SALARY) from employees
--				)

--5. From the following table, write a SQL query to find those employees who report to that manager whose 
--first name is ‘Payam’. Return first name, last name, employee ID and salary.

--select 
--	FIRST_NAME,
--	LAST_NAME, 
--	EMPLOYEE_ID,
--	SALARY
--from employees
--where MANAGER_ID = (
--						select EMPLOYEE_ID 
--						from employees 
--						where FIRST_NAME = 'Payam'
--					)

--6.  From the following tables, write a SQL query to find all those employees who work in the Finance 
--department. Return department ID, name (first), job ID and department name.


--select	
--		DEPARTMENT_ID, 
--		FIRST_NAME, JOB_ID, 
--		(select department_name 
--		from Departments
--		where department_id = A.DEPARTMENT_ID ) department 
--from employees as A
--where DEPARTMENT_ID = (
--						select department_id 
--						from Departments 
--						where department_name = 'Finance'
--					   )


--7. From the following table, write a SQL query to find the employee whose salary is 3000 and reporting 
--person’s ID is 121. Return all fields.

--select * from employees
--where SALARY = 3000 and MANAGER_ID = 121

--8. From the following table, write a SQL query to find those employees whose ID matches any of the 
--numbers 134, 159 and 183. Return all the fields. 

--select * from employees
--where EMPLOYEE_ID in (134, 159, 183)

--9. From the following table, write a SQL query to find those employees whose salary is in the range of 1000,
--and 3000 (Begin and end values have included.). Return all the fields.

--select * from employees
--where SALARY between 1000 and 3000


--10. From the following table and write a SQL query to find those employees whose salary falls within 
--the range of the smallest salary and 2500. Return all the fields.

--select * from employees
--where SALARY between (select MIN(SALARY) from employees) and 2500

--11. From the following tables, write a SQL query to find those employees who do not work in the 
--departments where managers’ IDs are between 100 and 200 (Begin and end values are included.). 
--Return all the fields of the employeess.

--select * 
--from employees 
--where DEPARTMENT_ID NOT IN (
--								select DEPARTMENT_ID 
--								from Departments 
--								where manager_id 
--								between 100 and 200
--							)


--12. From the following table, write a SQL query to find those employees who get second-highest salary. 
--Return all the fields of the employees.

--select * from employees
--where SALARY = (
--					select MAX(SALARY) 
--					from employees
--					where SALARY < (
--										select MAX(SALARY) 
--										from employees
--									)
--				)

--13.From the following tables, write a SQL query to find those employees who work in the same department 
--as ‘Clara’. Exclude all those records where first name is ‘Clara’. 
--Return first name, last name and hire date.

--select * from employees
--where DEPARTMENT_ID = (
--						select DEPARTMENT_ID
--						from employees 
--						where FIRST_NAME = 'Clara'
--					) and FIRST_NAME <> 'Clara'

--14. From the following tables, write a SQL query to find those employees who work in a department where
--the employee’s first name contains the letter 'T'. Return employee ID, first name and last name.

--select 
--	EMPLOYEE_ID, 
--	FIRST_NAME, 
--	LAST_NAME 
--from employees
--where exists (select * from employees where FIRST_NAME like '%T%')

--15. From the following tables, write a SQL query to find those employees who earn more than the average 
--salary and work in the same department as an employee whose first name contains the letter 'J'.
--Return employee ID, first name and salary.

--select 
--	EMPLOYEE_ID, 
--	FIRST_NAME, 
--	SALARY 
--from employees as A
--where SALARY > (
--					select AVG(SALARY) from employees
--					where DEPARTMENT_ID = A.DEPARTMENT_ID
--) and DEPARTMENT_ID in (
--							select distinct DEPARTMENT_ID 
--							from employees
--							where FIRST_NAME like '%J%' 
--						)

--16. From the following table, write a SQL query to find those employees whose department is located at
--‘Toronto’. Return first name, last name, employee ID, job ID.

--select 
--	A.FIRST_NAME, 
--	A.LAST_NAME, 
--	A.EMPLOYEE_ID,
--	A.JOB_ID
--from employees as A
--join Departments as B on A.DEPARTMENT_ID = B.department_id
--join Locations as C on C.LOCATION_ID = B.location_id
--where C.CITY = 'Toronto'

--select 
--		FIRST_NAME, 
--		LAST_NAME, 
--		EMPLOYEE_ID, 
--		JOB_ID 
--from employees
--where DEPARTMENT_ID = (
--						select department_id from Departments
--						where location_id = (
--												select location_id from Locations
--												where CITY = 'Toronto'
--											)
--)

--17. From the following table, write a SQL query to find those employees whose salary is lower 
--than that of employees whose job title is ‘MK_MAN’. Return employee ID, first name, last name, job ID.


--select 
--	EMPLOYEE_ID,
--	FIRST_NAME,
--	LAST_NAME,
--	JOB_ID
--from employees
--where SALARY < (
--					select SALARY 
--					from employees 
--					where JOB_ID = 'MK_MAN'
--				)


--18.  From the following table, write a SQL query to find those employees whose salary is lower than 
--that of employees whose job title is "MK_MAN". Exclude employees of Job title ‘MK_MAN’. 
--Return employee ID, first name, last name, job ID.

--select 
--		EMPLOYEE_ID
--		FIRST_NAME,
--		LAST_NAME,
--		JOB_ID
--from employees
--where SALARY < (
--					select SALARY from employees
--					where JOB_ID = 'MK_MAN'
--				) and JOB_ID <> 'MK_MAN'

--19. From the following table, write a SQL query to find those employees whose salary exceeds the salary 
--of all those employees whose job title is "PU_MAN". Exclude job title ‘PU_MAN’. 
--Return employee ID, first name, last name, job ID.

--select 
--	EMPLOYEE_ID, 
--	FIRST_NAME, 
--	LAST_NAME, 
--	JOB_ID 
--from employees
--where SALARY > (
--	select MAX(salary) from employees
--	where JOB_ID = 'PU_MAN'
--) and JOB_ID <> 'PU_MAN'


--20. From the following table, write a SQL query to find those employees whose salaries are higher
--than the average for all departments. Return employee ID, first name, last name, job ID.


--select 
--	EMPLOYEE_ID, 
--	FIRST_NAME, 
--	LAST_NAME, 
--	JOB_ID 
--from employees
--where SALARY > (
--				select AVG(salary) from employees
--				)

--21. From the following table, write a SQL query to check whether there are any employees with
--salaries exceeding 3700. Return first name, last name and department ID.

--select * from employees
--where exists (select SALARY from employees where SALARY > 3700)

--22. From the following table, write a SQL query to calculate total salary of the departments where at 
--least one employee works. Return department ID, total salary.

--select distinct department_id, (
--									select SUM(SALARY) 
--									from employees 
--									where A.DEPARTMENT_ID = DEPARTMENT_ID
--								) as total_salary 
--from employees as A

--23. Write a query to display the employee id, name ( first name and last name ) and the job id column 
--with a modified title SALESMAN for those employees whose job title is ST_MAN and DEVELOPER for
--whose job title is IT_PROG.

--select 
--		EMPLOYEE_ID,
--		FIRST_NAME,
--		LAST_NAME,
--		JOB_ID,
--			case
--			when JOB_ID = 'ST_MAN' then 'SALESMAN'
--			when JOB_ID = 'IT_PROG' then 'DEVELOPER'
--			else JOB_ID 
--			end as job_title
--from employees

--24. Write a query to display the employee id, name ( first name and last name ), salary and the SalaryStatus 
--column with a title HIGH and LOW respectively for those employees whose salary is more than and less than 
--the average salary of all employees.

--SELECT 
--	EMPLOYEE_ID,
--	FIRST_NAME,
--	LAST_NAME,
--	SALARY,
--	case 
--	when SALARY > (select AVG(SALARY) from employees) then 'HIGH'
--	else 'LOW'
--	end as SalaryStatus
--FROM employees

--25. Write a query to display the employee id, name ( first name and last name ), SalaryDrawn, AvgCompare 
--(salary - the average salary of all employees) and the SalaryStatus column with a title HIGH and 
--LOW respectively for those employees whose salary is more than and less than the average salary of all 
--employees

--select 
--	EMPLOYEE_ID,
--	FIRST_NAME,
--	LAST_NAME,
--	SALARY,
--	SALARY -(select AVG(SALARY) from employees)  as AvgCompare,
--	case 
--	when SALARY > (select AVG(SALARY) from employees) then 'HIGH'
--	else 'LOW'
--	end as SalaryStatus
--from employees

--26.  From the following table, write a SQL query to find all those departments where at least one 
--employee is employed. Return department name.

--SELECT DISTINCT 
--				(
--					SELECT DEPARTMENT_NAME 
--					FROM Departments 
--					WHERE A.DEPARTMENT_ID = DEPARTMENT_ID
--				) 
--FROM employees AS a

--27. From the following tables, write a SQL query to find employees who work in departments located 
--in the United Kingdom. Return first name.

--select first_name from employees
--where DEPARTMENT_ID in (
--						select department_id 
--						from Departments
--						where location_id in (
--												select location_id from Locations
--												where COUNTRY_ID = (
--																	select country_id from countries
--																	where country_name = 'United Kingdom'
--																	)
--												)
--						)


--28. From the following table, write a SQL query to find out which employees are earning more than the 
--average salary and who work in any of the IT departments. Return last name.

--select 
--	last_name 
--from employees
--where SALARY > (
--					select AVG(SALARY)
--					from employees
--				) 
--and DEPARTMENT_ID in (
--						select DEPARTMENT_ID 
--						from Departments 
--						where department_name = 'IT'
--					 )


--29. From the following table, write a SQL query to find all those employees who earn more than an employee 
--whose last name is 'Ozer'. Sort the result in ascending order by last name. Return first name, 
--last name and salary.


--select 
--	FIRST_NAME,
--	LAST_NAME,
--	SALARY
--from employees
--where SALARY > (
--					select salary from employees
--					where LAST_NAME = 'Ozer'
--				)
--order by LAST_NAME asc


--30. From the following tables, write a SQL query find the employees who report to a manager 
--based in the United States. Return first name, last name.

--select 
--	FIRST_NAME, 
--	LAST_NAME 
--from employees
--where MANAGER_ID in (
--						select manager_id 
--						from Departments
--						where location_id in (
--												select location_id from Locations
--												where COUNTRY_ID = 'US'
--											  )
--					)

--31. From the following tables, write a SQL query to find those employees whose salaries 
--exceed 50% of their department's total salary bill. Return first name, last name.

--select 
--	FIRST_NAME, 
--	LAST_NAME 
--from employees as A
--where SALARY > (select SUM(SALARY) / 2 from employees where A.DEPARTMENT_ID = DEPARTMENT_ID)

--32. From the following tables, write a SQL query to find those employees who are managers.
--Return all the fields of employees table.

--select distinct * from employees 
--where EMPLOYEE_ID in (
--						select distinct 
--						MANAGER_ID 
--						from employees 
--						where MANAGER_ID is not null
--					)


--33. From the following table, write a SQL query to find those employees who manage a department. 
--Return all the fields of employees table.

--select * from employees
--where EMPLOYEE_ID in (select manager_id from Departments)


--34.  From the following table, write a SQL query to search for employees who receive such a salary,
--which is the maximum salary for salaried employees, hired between January 1st, 2002 and December 31st, 2003.
--Return employee ID, first name, last name, salary, department name and city.


--select 
--	EMPLOYEE_ID, 
--	FIRST_NAME, 
--	LAST_NAME, 
--	SALARY,
--	(
--		select department_name 
--		from Departments 
--		where department_id = A.DEPARTMENT_ID
--	) as department_name,
--	(
--		select CITY 
--		from Locations 
--		where LOCATION_ID = (
--								select LOCATION_ID 
--								from Departments 
--								where department_id = A.DEPARTMENT_ID
--							)  
--	) as city
--from employees as A
--where SALARY  = (
--					select MAX(salary) 
--					from employees
--					where HIRE_DATE 
--					between '2002-01-01' and '2003-12-31'
--				)

--35. From the following tables, write a SQL query to find those departments that are located in
--the city of London. Return department ID, department name.

--select department_id, department_name from Departments
--where location_id in (	
--						select location_id from Locations
--						where CITY = 'London'
--					)

--36. From the following table, write a SQL query to find those employees who earn more than the average salary.
--Sort the result-set in descending order by salary. Return first name, last name, salary, and department ID.

--select 
--	FIRST_NAME,
--	LAST_NAME,
--	SALARY,
--	DEPARTMENT_ID
--from employees
--where SALARY > (select AVG(SALARY) from employees)
--order by SALARY desc

--37. From the following table, write a SQL query to find those employees who earn more than the maximum salary
--for a department of ID 40. Return first name, last name and department ID.

--select 
--	FIRST_NAME,
--	LAST_NAME,
--	DEPARTMENT_ID
--from employees
--where SALARY > (
--					select MAX(SALARY) from employees
--					where DEPARTMENT_ID = 40
--				)

--38. From the following table, write a SQL query to find departments for a particular location. 
--The location matches the location of the department of ID 30. Return department name and department ID.

--select 
--	department_name,
--	department_id
--from Departments
--where location_id in (
--					select location_id from Departments
--					where department_id = 30
--				)

--39.  From the following table, write a SQL query to find employees who work for the department in which 
--employee ID 201 is employed. Return first name, last name, salary, and department ID.

--select 
--	FIRST_NAME,
--	LAST_NAME,
--	SALARY,
--	DEPARTMENT_ID
--from employees
--where DEPARTMENT_ID = (select DEPARTMENT_ID from employees where EMPLOYEE_ID = 201)

--40. From the following table, write a SQL query to find those employees whose salary matches that of the 
--employee who works in department ID 40. Return first name, last name, salary, and department ID.

--select 
--	FIRST_NAME,
--	LAST_NAME,
--	SALARY,
--	DEPARTMENT_ID
--from employees
--where SALARY in (select SALARY from employees where DEPARTMENT_ID = 40)

--41.  From the following table, write a SQL query to find those employees who work in the department 
--'Marketing'. Return first name, last name and department ID.

--select 
--	FIRST_NAME,
--	LAST_NAME,
--	DEPARTMENT_ID
--from employees
--where DEPARTMENT_ID = (
--						select DEPARTMENT_ID
--						from Departments 
--						where department_name = 'Marketing'
--					)

--42. From the following table, write a SQL query to find those employees who earn more than the minimum
--salary of a department of ID 40. Return first name, last name, salary, and department ID.

--select 
--	FIRST_NAME,
--	LAST_NAME,
--	SALARY,
--	DEPARTMENT_ID
--from employees
--where SALARY > (
--					select MIN(SALARY) 
--					from employees 
--					where DEPARTMENT_ID = 40
--				)

--43. From the following table, write a SQL query to find those employees who joined after the employee 
--whose ID is 165. Return first name, last name and hire date.

--select 
--	FIRST_NAME,
--	LAST_NAME,
--	HIRE_DATE
--from employees
--where HIRE_DATE > (	
--					select HIRE_DATE 
--					from employees 
--					where EMPLOYEE_ID = 165
--				  )

--44. From the following table, write a SQL query to find those employees who earn less than the minimum 
--salary of a department of ID 70. Return first name, last name, salary, and department ID.

--select 
--	FIRST_NAME,
--	LAST_NAME,
--	SALARY,
--	DEPARTMENT_ID
--from employees
--where SALARY < (
--					select MIN(SALARY) 
--					from employees
--					where DEPARTMENT_ID = 70
--				)

--45. From the following table, write a SQL query to find those employees who earn less than the average 
--salary and work at the department where Laura (first name) is employed. Return first name, last name, 
--salary, and department ID.

--select 
--	FIRST_NAME,
--	LAST_NAME,
--	SALARY,
--	DEPARTMENT_ID
--from employees
--where SALARY < (
--					select AVG(SALARY) 
--					from employees 
--					where DEPARTMENT_ID = (
--												select DEPARTMENT_ID 
--												from employees 
--												where FIRST_NAME = 'Laura'
--										  )
--				)

--46. From the following tables, write a SQL query to find all employees whose department is located in London.
--Return first name, last name, salary, and department ID.

--select 
--	FIRST_NAME,
--	LAST_NAME,
--	SALARY,
--	DEPARTMENT_ID
--from employees
--where DEPARTMENT_ID = (
--						select DEPARTMENT_ID 
--						from Departments 
--						where location_id = (
--												select location_id 
--												from Locations 
--												where CITY = 'London'
--											)
--						)

--47. From the following tables, write a SQL query to find the city of the employee of ID 134. Return city.

--select CITY from Locations
--where LOCATION_ID = (
--						select LOCATION_ID from Departments
--						where department_id = (
--							select department_id from employees
--							where EMPLOYEE_ID = 134
--						)
--					)

--48. From the following tables, write a SQL query to find those departments where maximum salary is 
--7000 and above. The employees worked in those departments have already completed one or more jobs.
--Return all the fields of the departments.



--select *
--from Departments
--where DEPARTMENT_ID in (
--    select DEPARTMENT_ID
--    from employees
--    where SALARY >= 7000
--    and EMPLOYEE_ID in (
--        select EMPLOYEE_ID
--        from Job_history
--    )
--    group by DEPARTMENT_ID
--);


--49. From the following tables, write a SQL query to find those departments where the starting salary
--is at least 8000. Return all the fields of departments.

--select * from Departments
--where department_id in (
--							select department_id 
--							from employees 
--							group by department_id 
--							having MIN(SALARY) >= 8000
--						)

--50. From the following table, write a SQL query to find those managers who supervise four or more employees.
--Return manager name, department ID.


--select  B.FIRST_NAME, B.LAST_NAME, B.DEPARTMENT_ID
--from employees as A
--join employees as B on A.MANAGER_ID = B.EMPLOYEE_ID
--group by B.FIRST_NAME, B.LAST_NAME, B.DEPARTMENT_ID
--having COUNT(B.EMPLOYEE_ID) >= 4

--select 
--    FIRST_NAME,
--    LAST_NAME,
--    DEPARTMENT_ID
--from employees
--where EMPLOYEE_ID in (
--    select MANAGER_ID
--    from employees
--    group by MANAGER_ID
--    having COUNT(EMPLOYEE_ID) >= 4
--);

--51. From the following table, write a SQL query to find employees who have previously worked
--as 'Sales Representatives'. Return all the fields of jobs.

--select * from employees
--where EMPLOYEE_ID in (select EMPLOYEE_ID from JobHistory
--where JOB_ID = (
--					select JOB_ID from jobs
--					where JOB_TITLE = 'Sales Representative'
--			   ))

--52. From the following table, write a SQL query to find those employees who earn 
--the second-lowest salary of all the employees. Return all the fields of employees.


--select * from employees
--where SALARY = (
--					 select MIN(SALARY) from employees
--					 where SALARY > (select MIN(SALARY) from employees)
--				)


--53. From the following table, write a SQL query to find the departments managed by Susan.
--Return all the fields of departments.

--select * from Departments
--where department_id in (
--							select department_id from employees
--							where manager_id in (select manager_id from employees where FIRST_NAME = 'Susan')
--						)

--54. From the following table, write a SQL query to find those employees who earn the highest salary 
--in a department. Return department ID, employee name, and salary.

--select DEPARTMENT_ID, FIRST_NAME, SALARY from employees as A
--where SALARY in (select MAX(SALARY) from employees where DEPARTMENT_ID = A.DEPARTMENT_ID)


