SELECT * FROM TBLOUTSTANDINGSTUDENTLIST;
select * from tblholiday;
UPDATE tblOutstandingStudentList
SET rewardDate = TO_DATE('2025-08-01', 'YYYY-MM-DD')
WHERE outstandingStudentListNum = 1;

UPDATE tblOutstandingStudentList
SET rewardDate = TO_DATE('2025-08-02', 'YYYY-MM-DD')
WHERE outstandingStudentListNum = 2;

UPDATE tblOutstandingStudentList
SET rewardDate = TO_DATE('2025-08-03', 'YYYY-MM-DD')
WHERE outstandingStudentListNum = 3;

commit;

select * from tbldayattendancelog;