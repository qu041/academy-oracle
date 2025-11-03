-- ex05_where.sql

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
    
    각 절의 순서(***)
    3.SELECT
    1.FROM
    2.WHERE
    
    
    
    
*/

SELECT
    *
FROM
    tblCountry
where
    continent = 'AS';

SELECT
    *
FROM
    tblCountry
where
    continent <> 'AS'; -- !=,^=가능
    
SELECT
    *
FROM
    tblCountry
where
    population >= 5000;
    
SELECT
    *
FROM
    tblCountry
where
    continent = 'AS' or continent = 'AF'; --데이터는 대소문자 구분 필수
    
select
    *
FROM
    tblcomedian
where
    weight >= 60 and height < 170;


select
    *
FROM
    tblcomedian
where
    weight <= 70 and gender = 'f';


select
    *
FROM
    tblinsa
where
    buseo = '개발부' and  basicpay >= 1500000;
    
select
    *
FROM
    tblinsa
where
    buseo = '개발부' and (BASICPAY + SUDANG) >= 2000000;   
    
/*
    between (연산자)
        - where절에서 사용 > 조건으로 사용
        - 컬럼명 between 최솟값 and 최댓값
        - 범위비교
        - 가독성을 향상을 위해 만들어짐
        - 최솟값, 최댓값 모두 포함 (자바였으면 최댓값은 미포함임)

*/

select
    *
FROM
    tblinsa
where
   basicpay between 1020000 and 1100000;
   --1000000 <= basicpay and basicpay <=1200000;
    
/*
    SQL에서의 비교 연산
    1.숫자형
    2.문자형(문자 코드)
    3.날짜시간형


*/       
--숫자형
select
    *
FROM
    tblinsa
where
   basicpay between 1020000 and 1100000; 
   
select
*
from
tblinsa
where
name >= '이순신';


select
*
from
employees
where
first_name between 'J' and 'L';

desc tblinsa;
select * from tblinsa where ibsadate >= '2010-11-29'; --날짜 리터럴
select * from tblinsa where ibsadate between '2010-01-01' and '2010-12-31';


/*
    in(연산자)
    - where절에서 사용 > 조건으로 사용
    - 열거형 비교
    - 컬럼명 in (값, 값, 값..)
*/

--tblinsa. 개발부 + 총무부 + 홍보부

select * from tblInsa where buseo = '개발부' or buseo ='총무부' or buseo = '홍보부';

select * from tblinsa where buseo in ('개발부', '홍보부', '총무부');

-- 서울 or 인천
-- 과장 or 부장
-- 급여(250~300)

select * from tblinsa 
    where city in ('서울','인천')
        and jikwi in ('부장', '과장')
        and basicpay between 2500000 and 3000000;
        
/*
    like (연산자) --절은 아님..!!
    - where절에서 사용 > 조건으로 사용
    - 패턴 비교
    - 컬럼명 like '패턴 문자열'
    - 정규 표현식의 초간단 버젼! 유치원생<<<<<<<<<<<<<<대학생 차이
    
    패턴 문자열 구성요소
    1. _ : 임의의 문자 한개 (=정규표현식 .)
    2. %: 임의의 문자 n개 0~무한대(=정규표현식 .*)
    
*/
 --직원명:김00
 select name from tblinsa;
 select name from tblinsa where name like '김__';
 
select * from employees where first_name like 'S%';
select name from tblinsa where name like '김%';  
select name from tblinsa where name like '%이';
select name from tblinsa where name like '%정%';                    

select * from tblinsa where ssn like '%-1%';

/*
    RDBMS에서의 null
    -컬럼값이 비어있는 상태
    -null 상수 제공
    -대부분의 언어는 null은 연산의 대상이 될 수 없다.
    
    null 비교
        -where절에서 사용
        -컬럼명 is null
        -컬럼명 is not null

*/

select * from tblCountry;

-- 인구수가 미기재된 나라?
select * from tblCountry where population is null ; --null은 연산이 안되기 때문에 '=' 사용불가
select * from tblCountry where population is not null ;

--tblinsa. 연락처가 없는 직원
select * from tblinsa where tel is null;
select * from tblinsa where tel is not null;

--tbltodo.
select * from tbltodo;

select * from tbltodo where completedate is not null;

--도서관 > 대여 테이블(컬럼: 대여날짜, 반납날짜)
--아직 반납을 안한 사람?
select * from 대여 where 반납날짜 is null;

--반납완료
select * from 대여 where 반납날짜 is not null;


