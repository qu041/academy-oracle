-- ex06_column.sql

-- 컬럼 리스트에서 할 수 있는 행동
-- SELECT 컬럼리스트

-- 컬럼명
select name, jikwi, buseo from tblInsa;

-- 연산
select name || '님', sudang * 2 from tblInsa;

-- 상수
select name, 100 from tblInsa;
select 100 from tblInsa;

/*
    Java Stream > list.stream().distinct().forEach();
    
    distinct
    - 컬럼 리스트에서 사용
    - 중복값 제거
    - 레코드의 중복값을 제거(특정 컬럼 X)
*/

--tblCountry. 어떤 대륙들이 있습니까?
select unique continent from tblCountry; --엑셀 
select DISTINCT continent from tblcountry; --중복값 제거

--tblinsa. 어떤 부서들이 있어?
select distinct buseo from tblInsa;
select distinct jikwi from tblInsa;
select distinct city from tblInsa;

select distinct buseo, name from tblinsa;

select distinct buseo, jikwi from tblinsa;

/*
    SQL > 제어문 없음
    
    case문
    - 대부분의 절에서 사용
    - 조건문 역할 > 컬럼값 조작
    - 조건 만족 > then 값을 반환
    - 조건 불만족 > null 반환(***)
  
    
    언어
    1. C 계열 언어 > 컴파일
    2. Basic 계열 언어 > 인터프리터 > 스크립트
    
*/

select
    last || first as name,
    gender,
    case 
        -- when 조건 then 값
        when gender = 'm' then '남자'
        when gender = 'f' then '여자'
    end as genderName,
    case gender
        when 'm' then '남자'
        when 'f' then '여자'
    end as genderName2
from tblComedian;


select
    name, continent,
    case
        when continent = 'AS' then '아시아'
        when continent = 'EU' then '유럽'
        when continent = 'AF' then '아프리카'
        --else '기타'
        --else continent
        --else name
    end as continentName
from tblCountry;

select
    first || last as name,
    weight,
    case
        when weight > 90 then '과체중'
        when weight > 50 then '정상체중'
        else '저체중'
    end state,
    case
        when weight >= 50 and weight <= 90 then '정상체중'
        else '주의체중'
    end state2,
    case
        when weight between 50 and 90 then '정상체중'
        else '주의체중'
    end state2
from tblComedian;

-- 사원, 대리 > 현장직
-- 과장, 부장 > 관리직
select
    name, jikwi,
    case
        when jikwi = '사원' or jikwi = '대리' then '현장직'
    end
from tblInsa;





