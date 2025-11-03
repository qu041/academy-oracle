-- ex27_with.sql

/*
    [WITH <Sub Query>] --***
    SELECT [all|distinct] column_list 
    FROM table_name 
    [WHERE search_condition]
    [JOIN] --***
    [GROUP BY group_by_expression]
    [HAVING search_condition]
    [ORDER BY order_expression [ASC|DESC]];
    
    관계대수 > 연산자 > 프로젝션(SELECT column_list)
                      > 셀렉션(WHERE search_condition)
    
    WITH <Sub Query>   -- 인라인뷰에 잠시 이름을 붙인다.
    SELECT column_list -- 원하는 컬럼을 지정 > 해당 컬럼만 가져와라
    FROM table_name    -- 데이터 소스. 어떤 테이블로부터 데이터를 가져와라
    WHERE search_condition --조건 지정 > 원하는 행만 가져와라
    GROUP BY group_by_expression -- 그룹을 나눈다.
    HAVING search_condition   -- 조건 지정 > 원하는 그룹만 가져와라 
    ORDER BY order_expression --레코드 정렬 > 정렬 기준(컬럼)
    
    각 절의 순서(***)
    0.WITH 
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

select a.* from(select name, buseo, jikwi from tblinsa where city = '서울') a;

with seoul as (select name, buseo, jikwi from tblinsa where city = '서울')
select * from seoul;

--tblMen. 몸무게(90이하) + tblwomen.몸무게(60초과) > join
select * from(
select name, age, couple from tblmen 
where weight <=90) a
inner JOIN(
select name, age, couple from tblwomen 
where weight > 60) b
    on a.couple = b.name;
    
with a as (select name, age, couple from tblmen where weight <=90),
     b as (select name, age, couple from tblwomen where weight >60)
select * from a
    inner join b
    on a.couple = b.name;
    

with a as (select
                name, buseo, basicpay,
                rank() over(partition by buseo order by basicpay desc) as rnum
                from tblinsa)
select * from a where rnum = 1;
