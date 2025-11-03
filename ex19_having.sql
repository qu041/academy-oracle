--ex19_having.sql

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
    GROUP BY group_by_expression -- 그룹을 나눈다.
    HAVING search_condition   -- 조건 지정 > 원하는 그룹만 가져와라 
    ORDER BY order_expression --레코드 정렬 > 정렬 기준(컬럼)
    
    각 절의 순서(***)
    5.SELECT
    1.FROM
    2.WHERE
    3.GROUP BY
    4.HAVING
    6.ORDER BY
    
    HAVING 절
    -그룹에 대한 조건 (LIKE WHERE)
    -

*/

select                        --3. 그룹별 통계값을 구한다.  
    buseo,
    count(*),
    round(avg(basicpay))
from tblinsa                  --1. 60명의 데이터를 가져온다.
    group by buseo;           --2. 60명을 대상으로 부서별 그룹을 나눈다.


select                        --4. 그룹별 통계값을 구한다.  
    buseo,
    count(*),
    round(avg(basicpay))
from tblinsa                  --1. 60명의 데이터를 가져온다.
    where basicpay >= 1500000 --2. 150만원 이상인 사람만.
    group by buseo;           --3. 60명을 대상으로 부서별 그룹을 나눈다.
    


select                        --4. 그룹별 통계값을 구한다.  
    buseo,
    count(*),                   
    round(avg(basicpay))
from tblinsa                  --1. 60명의 데이터를 가져온다.
    group by buseo            --2. 60명을 대상으로 부서별 그룹을 나눈다.
    having avg(basicpay) >= 1500000; --3. 각 그룹별 평균급여가 150만원이상
    
    
select                        --4. 그룹별 통계값을 구한다.  
    buseo,
    count(*),                   
    round(avg(basicpay))
from tblinsa                  
    where basicpay >= 1500000  -- 개인에 대한 질문
    group by buseo            
    having avg(basicpay) >= 2200000; --집단에 대한 질문 
    
--각 부서별 과장 + 부장의 인원수가 3명 이상인 부서들(개인에대한질문 where)

select
    buseo,
    count(*)
from tblinsa
    where jikwi in('과장','부장') --개인~@@!!
    group by buseo
    having count(*) >= 3;       --그룹~!!
    
-------------------------------------------------------------------필수

/*
    rollup()
    - group by의 집계 결과를 좀 더 자세하게 반환.
    - 요약정리(총합계 및 평균 및 등등..)
    - 다중그룹에서 중간정산 및 총정리..
    - 1차그룹에대한 중간정산만 해줌

*/

select
    buseo,jikwi,
    count(*),
    sum(basicpay),
    round(avg(basicpay)),
    max(basicpay),
    min(basicpay)
from tblinsa
    group by rollup(buseo,jikwi);
    
/*
    cube()
     - group by의 집계 결과를 좀 더 자세하게 반환.
     - 1,2,...차등의 중간정산을 해줌.
     - rollup보다 자세함.

*/

select
    buseo,jikwi,
    count(*),
    sum(basicpay),
    round(avg(basicpay)),
    max(basicpay),
    min(basicpay)
from tblinsa
    group by cube(buseo,jikwi);
    
select * from tblzoo; --동물
select * from traffic_accident; --사고
select * from tblAddressBook; --주소록