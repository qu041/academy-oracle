-- ex03_select.sql

-- SQL Developer > 워크시트 (*.sql)
-- 대부분 > 스크립트(*.sql)

/*
    SELECT문
    - DML, DQL
    - SQL은 SELECT로 시작해서 SELECT로 끝난다.
    - 데이터베이스의 특정 테이블로부터 원하는 데이터를 가져오는 명령어
    
    [WITH <Sub Query>] 
    SELECT column_list 
    FROM table_name 
    [WHERE search_condition]
    [GROUP BY group_by_expression]
    [HAVING search_condition]
    [ORDER BY order_expression [ASC|DESC]];

    SELECT column_list -- 원하는 컬럼을 지정 > 해당 컬럼만 가져와라.
    FROM table_name    -- 데이터 소스. 어떤 테이블로부터 데이터를 가져와라.
    
    각 절의 순서(***********************************)
    2. SELECT
    1. FROM
    
    

*/

select *      --2 {* : all}
from tblType; --1

-- hr > 샘플 데이터
select * from tabs; -- tabs > tables의 줄임말 / 시스템 테이블
desc employees; -- 테이블 구조를 보여주는 명령어.

select * from employees; --절을 분리하는 방식

select * 
from employees;
    
select * 
    from employees;
    
select 
    * 
from 
    employees;   

select first_name from employees;

select * from employees;   --직원 테이블
select * from departments; --부서 테이블
select * from jobs;        --직무 테이블
select * from job_history; --이력 테이블
select * from locations;   --부서 > 위치 테이블
select * from countries;   --국가 테이블
select * from regions;     --대륙 테이블

select * from tblCountry; --14
select * from tblcomedian; --10
select * from tbldiary; --10
select * from tblinsa; --60
select * from tblmen; --10
select * from tblwomen; --10
select * from tbltodo;  --20
select * from tblhousekeeping --20

select * -- 모든 컬럼을 가져옴
from tblCountry;

-- 관계대수> 프로젝션(Projection)
select capital -- 단일컬럼
from tblcountry;

select capital, name -- 다중컬럼 > select절의 컬럼 순서는 마음대로 가져오면 됨.
from tblcountry;

desc tblCountry;

select name, length(name) -- 같은 컬럼 여러번 가져오기 보통 가공을 함.
from tblCountry;

--select 질의 > 결과반환 > 항상 테이블 형태 > 결과 테이블(Result Table), 결과셋(ResultSet)

-- 에러
select * from tblCountr; --ORA-00942: 테이블 또는 뷰가 존재하지 않습니다

select nam from tblcountry; --ORA-00904: "NAM": 부적합한 식별자

