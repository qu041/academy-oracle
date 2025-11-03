--ex18_groupby.sql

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
    ORDER BY order_expression --레코드 정렬 > 정렬 기준(컬럼)
    
    각 절의 순서(***)
    4.SELECT
    1.FROM
    2.WHERE
    3.GROUP BY
    5.ORDER BY
    
    group by 절
    - 특정 기준으로 레코드들을 그룹으로 나눈다.(수단)
        > 각각의 그룹을 대상으로 집계 함수를 실행한다.
 
*/
--tblinsa. 부서별 평균 급여?
select round(avg(baiscpay)) from tblinsa;

select distinct buseo from tblinsa; --7개

select round(avg(basicpay)) from tblInsa where buseo = '총무부';
select round(avg(basicpay)) from tblInsa where buseo = '개발부';
select round(avg(basicpay)) from tblInsa where buseo = '영업부';
select round(avg(basicpay)) from tblInsa where buseo = '자재부';
select round(avg(basicpay)) from tblInsa where buseo = '기획부';
select round(avg(basicpay)) from tblInsa where buseo = '총무부';
select round(avg(basicpay)) from tblInsa where buseo = '홍보부';
select round(avg(basicpay)) from tblInsa where buseo = '인사부';

select
    buseo,
    round(avg(basicpay)) as "부서별 평균급여",
    count(*) as "부서별 인원 수",
    sum(basicpay) as "부서별 총 샐러리",
    max(basicpay) as "부서별 최고 급여",
    min(basicpay) as "부서별 최고 급여"
    
    from tblInsa
        group by buseo;
        
-- 남자수? 여자수? (최종정리)
select count(*) from tblComedian where gender = 'm';
select count(*) from tblComedian where gender = 'f';

select
    count(case
        when gender = 'm' then 1 
    end) as m,
    count(case
        when gender = 'f' then 1 
    end) as f

from tblcomedian;

select
    count(decode(gender,'m',1)) as m,
    count(decode(gender,'f',1)) as f
    
from tblcomedian;

select
    gender,
    count(*)
from tblcomedian
    group by gender;

select
    jikwi,
    count(*)
    from tblinsa
        group by jikwi;

select
    city,
    count(*)
    from tblinsa
        group by city
        order by count(*) desc;
        
--다중 그룹        
select
    buseo,jikwi,count(*)
from
    tblinsa
    group by buseo,jikwi
    order by buseo,
    CASE jikwi
        WHEN '사원' THEN 1
        WHEN '대리' THEN 2
        WHEN '과장' THEN 3
        WHEN '부장' THEN 4
        ELSE 5
    END;
    
--tblinsa. 급여별 그룹
--100만원 미만, 100만원이상 200만원미만, 200만원 이상

select
    (floor(basicpay / 1000000) + 1) * 100 || '만원 이하' as money,
    count(*)
from tblinsa
    group by floor(basicpay / 1000000);




select 
    (case
    when basicpay < 1000000 then 1
    when basicpay >= 1000000 or basicpay <2000000 then 2
    when basicpay >=2000000 then 3
    end) as 봉급별,
    count(*)

from tblinsa
group by 
    case
    when basicpay < 1000000 then 1
    when basicpay >= 1000000 or basicpay <2000000 then 2
    when basicpay >=2000000 then 3
    end;


--tblinsa 남자수? 여자수?
desc tblinsa;

select
    (case 
    substr(ssn,8,1)
    when '1' then '남자'
    when '3' then '남자'
    when '2' then '여자'
    when '4' then '여자'     
    end) as "성별",
    count(*) as "인원수"

from tblinsa
group by
    case 
    substr(ssn,8,1)
    when '1' then '남자'
    when '3' then '남자'
    when '2' then '여자'
    when '4' then '여자'     
    end;

--tbltodo. 완료?미완료?
select 
    (case
    when completedate is not null then '완료'
    when completedate is null then '미완료'
    end) as "완료여부",
count(*) as 합계
from tbltodo
group by case
    when completedate is not null then '완료'
    when completedate is null then '미완료'
    end;

--tblinsa. 과장+부장 몇명? 사원+대리 몇명?
select
    (case
    when jikwi in ('과장','부장') then '관리자'
    when jikwi in ('사원','대리') then '일반사원'
    end) as "구분",
    count(*) as 인원
    from tblinsa
    group by
    case
    when jikwi in ('과장','부장') then '관리자'
    when jikwi in ('사원','대리') then '일반사원'
    end;
    
    end
    