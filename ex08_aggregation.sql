--ex08_aggregation_function.sql

/*

    자바의 메서드
    - 객체가 소유한 함수를 메서드라고 한다.
    
    함수, Function
    1. 내장 함수(Built-in Function)
    2. 사용자 정의 함수(User Function) > ANSI-SQL(X), PL/SQL(O)
    
    집계 함수, Aggregation Function
    - Java Stream > count(), sum(), avg(),max(),min()
    - 아주 쉬움 > 나중에 하는 수업과 결합 > 꽤 어려워짐.
    
    1.count()
    2.sum()
    3.avg()
    4.max()
    5.min()
    
    1.count()
    - 결과 테이블의 레코드 수를 반환한다.
    - number count(컬럼명)
    - null 값은 제외한다.(***)
    - *(와일드카드)를 넣으면 모든행 갯수 계산    

*/
--1.count()
select * from tblCountry;
select count(*) from tblCountry;
select count(*) from tblinsa ;
select count(name) from tblcountry ;
select count(population) from tblcountry ; --null값은 못 센다.

-- 연락처가 있는 직원수?
select count(tel) from tblinsa;
select count(tel) from tblinsa where tel is not null;

--연락처가 없는 직원수?
select count(*) - count(tel) from tblinsa; --
select count(*) from tblinsa where tel is null;

--tblinsa. 어떤 부서가 있나요? > 부서가 몇개?
select count(distinct buseo) from tblinsa;

--tblComedian. 남자수?여자수?
select * from tblComedian;

select * from tblcomedian where gender = 'm'; --남자8
select * from tblcomedian where gender = 'f'; --여자 2

-- *********외워!! 자주사용하는 패턴
--남자수와 여자수를 1개의 테이블로 가져오시오.
select
    count(case
        when gender = 'm' then '남자'
    end) as 남자수,
    count(case
        when gender = 'f' then '여자'
    end) as 여자수
from tblcomedian;

--tblinsa. 기획부,총무부,개발부 각각 몇명?

select count(*) from tblinsa where buseo = '기획부';
select count(*) from tblinsa where buseo = '총무부';
select count(*) from tblinsa where buseo = '개발부';

select
    count(case
        when buseo ='기획부' then 1
    end) as 기획부,
    count(case
        when buseo ='총무부' then 1
    end) as 총무부,
    count(case
        when buseo ='개발부' then 1
    end) as 개발부,
    count(case
        when buseo not in ('기획부','총무부','개발부') then 1
    end) as 나머지
from tblinsa;

/*
    2.sum()
    - 해당 컬럼의 합을 구한다.
    - number sum(컬럼명)
    - 숫자형 컬럼에만 적용 가능
*/

select sum(population), sum(area) from tblcountry;
select sum(name) from tblcountry; --ORA-01722: 수치가 부적합합니다
select sum(ibsadate) from tblinsa;  --ORA-00932: 일관성 없는 데이터 유형: NUMBER이(가) 필요하지만 DATE임

--tblInsa. 급여 지출
select
    sum(basicpay) as 지출급여합,
    sum(sudang) as 수당의합,
    sum(basicpay + sudang) as 총지출
    from tblinsa;

/*
    3. avg()
    - 해당 컬럼의 평균값을 반환한다.
    -number avg(컬럼명)
    -숫자형 컬럼에만 적용 가능
    

*/

--tblinsa. 평균 급여?
select sum(basicpay) / count(*)from tblinsa;
select avg(basicpay) from tblinsa;
--tblCountry./  평균 연구수?
select sum(population) / 14 from tblcountry;
select avg(population)  from tblcountry;

-- 회사 > 성과급 지급 > 출처 > 1팀의 공로
-- 1. 균등 지급 > 총지급액 / 모든직원수 = sum() / count(*)
-- 2. 차등 지급 > 총지급앱 / 1팀직원수 = sum() / count(1팀) = avg()

select avg(name) from tblinsa;
select avg(ibsadate) from tblinsa;

/*
    4.max()
    - object max(컬럼명)
    - 최대값 반환
    
    5.min()
    - object min(컬럼명)
    - 최솟값 반환
    
    -숫자형, 문자형, 날짜형 모두 적용 가능
*/

select max(basicpay), min(basicpay) from tblinsa;
select max(name), min(name) from tblinsa;
select max(ibsadate), min(ibsadate) from tblinsa;

select
    count(*) as 직원수,
    sum(basicpay) as 총급여합,
    avg(basicpay) as 평균급여,
    max(basicpay) as 최고급여,
    min(basicpay) as 최저급여
from
    tblinsa;
    
-- 집계 함수 사용시 주의점!!!!!! --초반에 잘 틀림!
--1.ORA-00937: 단일 그룹의 그룹 함수가 아닙니다.
--         : "not a single-group group function"
--컬럼 리스트에서는 집계함수와 일반컴럼을 동시에 사용할 수 없다.

-- 요구사항] 직원들의 이름과 전체 직원수를 가져오시오.
select name, count(*) from tblinsa;
select name from tblinsa;
select count(*) from tblinsa;


--2.ORA-00934: 그룹 함수는 허가되지 않습니다
--           : "group function is not allowed here"
-- where절에서는 집계 함수를 사용할 수 없다.(where절은 개개인에 대한 특성만 조작)

--요구사항] 평균 급여보다 더 많이 받는 직원
select avg(basicpay) from tblinsa;

select * from tblinsa where basicpay >= 1556526.66666666666666666666666666666667;
select * from tblinsa where basicpay >= avg(basicpay); --group function is not allowed here"


    
