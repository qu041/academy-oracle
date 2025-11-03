--ex09_number.sql

/*
     숫자 함수
        -Math.xxx()
        
    round()
    -반올림 함수
    -number round(컬럼명): 정수 반환
    -number round(컬럼명, 소수이하 자릿수): 정수/실수 반환 // 자바 - 오버로딩
    
    floor()
    -절삭함수
    -무조건 내림함수
    -자신과 인접한 가장 가까운 최저 정수를 반환
    -number floor(컬럼명): 정수 반환.
    
    ceil()
    -무조건 올림 함수
    -number ceil(컬럼명) : 정수 반환
    
    mod()
    -나머지 함수
    -number mod(피제수, 제수)



*/
select name, 3.14 from tblinsa;
desc dual;
select * from dual; --시스템 테이블 > 1행 1열짜리 테이블 > 오라클이 제공해주는 테이블



--특정 테이블과 무관한 어떤 계산된 값을 만들어 내거나
--혹은 테스트용으로 많이 사용하는 테이블
--오라클에만 존재하는 테이블
SELECT round(3.14,1) from dual; 
select round(3.14); --다른 dbms들은 from절 생략 가능!

select 
    round(3.14),
    round(3.54),
    round(3.34567,1),   --3.3
    round(3.34567,2),   --3.35
    round(3.34567,3),   --3.346
    round(3.34567,4),   --3.3457
    round(3.34567,5),   --3.34567
    round(3.34567,0)    --3
from 
    dual;
    
select
    avg(basicpay)
from 
tblinsa;

--floor()
select
    floor(3.45),
    floor(3.56),
    floor(3.78)
from dual;

--ceil()
select
    ceil(3.45),
    ceil(3.56),
    ceil(3.78)
from dual;

select
    floor(3.999999999999),
    ceil(3.000000000001)
from dual;

--mod()
select 
    10 / 3,
    floor(10/3) as 몫,
    mod(10,3) as 나머지
from dual;

--round(),  floor(), ceil(), mod()

select 
    abs(10) as 절대값, 
    power(2,2) as 제곱,
    sqrt(4) as 제곱근
from dual;
