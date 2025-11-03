--ex07_order.sql

/*
    [WITH <Sub Query>] 
    SELECT [all|distinct] column_list 
    FROM table_name 
    [WHERE search_condition]
    [GROUP BY group_by_expression]
    [HAVING search_condition]
    [ORDER BY order_expression [ASC|DESC]];
    
    관계대수 > 연산자 > 프로젝션(SELECT column_list)
                      > 셀렉션(WHERE search_condition)
    
    
    SELECT column_list -- 원하는 컬럼을 지정 > 해당 컬럼만 가져와라
    FROM table_name    -- 데이터 소스. 어떤 테이블로부터 데이터를 가져와라
    WHERE search_condition --조건 지정 > 원하는 행만 가져와라
    ORDER BY order_expression --레코드 정렬 > 정렬 기준(컬럼)
    
    각 절의 순서(***)
    3.SELECT
    1.FROM
    2.WHERE
    4.ORDER BY
    
    ORDER BY 절
    - ORDER BY 컬럼명
    - ORDER BY 컬럼명 ASC
    - ORDER BY 컬럼명 DESC
    
    테이블에 저장된 데이터는 정렬 상태를 알 수 없다. > 오라클 맘대로..
     
*/
select * from tblInsa;
select * from tblInsa order by name ASC;
select * from tblInsa order by name desc;
select * from tblinsa order by jikwi asc; --1차정렬
select * from tblinsa order by jikwi asc, buseo desc; --2차정렬
select * from tblinsa order by jikwi asc, buseo desc, basicpay asc; --3차정렬

-- 비교연산 > 숫자, 문자, 날짜 > 정렬 가능
select * from tblInsa order by basicpay ASC; --숫자
select * from tblInsa order by name ASC;    --문자
select * from tblInsa order by IBSADATE ASC; --날짜


-- SELECT절의 컬럼 인덱스를 사용해서 정렬 가능
-- 첨자가 1부터 시작
select
    name, buseo, jikwi
from tblinsa
    order by 2 asc; --buseo > 2 //컬럼인덱스로 정렬 가능
    
select * from tblinsa order by basicpay desc;
select * from tblinsa order by basicpay + sudang desc;

--직위순으로 정렬 : 부장(4), 과장(3), 대리(2), 사원(1)
select
    name, jikwi
from tblinsa
    order by jikwi asc;

select --2
    name, jikwi,
    case
    when jikwi = '부장' then 4
    when jikwi = '과장' then 3
    when jikwi = '대리' then 2
    when jikwi = '사원' then 1
    end as jikwiseq
from tblinsa --1
    order by jikwiseq asc;--3
    

select --2
    name, jikwi
    
from tblinsa --1
    order by case
    when jikwi = '부장' then 4
    when jikwi = '과장' then 3
    when jikwi = '대리' then 2
    when jikwi = '사원' then 1
    end asc;--3      
    
-- tblinsa. 남자> 여자순으로.. 컬럼(이름 주민번호,부서)

select
    name, ssn, buseo
    
from tblinsa
    order by case
    when ssn like '%-1%' then 1
    when ssn like '%-2%' then 2
    end asc;
    