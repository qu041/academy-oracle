-- ex04_operator.sql

/*

    연산자, Operator
    
    1. 산술 연산자
    - +,-,*,/
    - %(없음) > 함수로 제공 (mod())
    
    2. 문자열 연산자(concat)
    - +(X) > 연산자는 숫자만 가능함
    - || > 이게 더하기임...
    
    3. 비교 연산자
    - > , >= , <, <=
    - =(==), <>(!=) 오라클표현식(자바표현식)
    - 자료형엔 boolean이 없지만 > 논리값을 반환하긴함 > 명시적 결과 표현 불가능 > 조건으로만 사용가능
    - 컬럼 리스트에서 사용 불가
    - 조건절에서 사용가능
    
    4. 논리 연산자
    -  and(&&), or(||), not(!)
    - 컬럼 리스트에서 사용 불가
    - 조건절에서 사용가능
    
    5. 대입 연산자
    - = 
    - 컬럼 = 값을 넣을때 씀
    - update문에서 사용 
    - 복합 대입 연산자(+=,-+..) > 없음\
    
    6. 삼항 연산자
    - 없음
    - 제어문 없음.
    
    7. 증감 연산자
    - 없음
    
    8. SQL 연산자
    - 자바 > instanceof
    - SQL > in, between, like, is 등...
    
*/

select 
    population,
    area,
    population + area,
    population - area,
    population * area,
    population / area
from tblcountry;

select name + capital from tblCountry; --ORA-01722: 수치가 부적합합니다
select name || capital from tblCountry; --ORA-01722: 수치가 부적합합니다
select area || name from tblcountry;
select
    population > area  --비교연산자는 셀렉트절에 쓸 수 없다!!
from tblCountry;  

select *
from tblCountry
where population > area; --조건절에서만 비교연산자 사용가능!!

select *
from tblCountry
where area > 100 and area <500; --조건절에서 논리연산자도 사용가능!!

/* 
    컬럼의 별칭(Alias) > as
    -계산된 컬럼의 이름을 붙여줘야됨  > as 별칭
    -멀쩡한 컬럼도 변경 가능
    -"" > 모든 내용을 의미없게 만들어줌.
    -되도록이면 가공된 컬럼에만 사용!!
    -*** 결과셋의 컬럼명이 식별자로 적합하지 않을 때 > 적합한 식별자로 수정
    -*** 별칭을 생성하면 > 별칭이 컬럼명이 된다.(원래 컬럼명은 사용불가!!)

*/
select  -- 처음엔 * 대신 다 적는걸 추천. //가독성때문에..
    name as 이름,
    age - 1 as kage,
    height,
    weight as "select",
    couple as "여자 친구" --csv에서 봄.. "" 띄어쓰기 가능 
from tblMen;

/*
    테이블의 별칭
    - 편하게 코드 작성
    - 가독성 향상


*/
SELECT name, age, height from tblmen;  -- hr.이 생략되어 있으면 다른 권한자가 확인이 불가능 (어디에 속한 테이블인지 확인 불가능)

SELECT name, age, height from hr.tblmen; --다른 권한자가 확인 가능.(스키마 명시)

SELECT m.name, m.age, m.height 
from hr.tblmen m; -- 외자로 별칭을 바꿈 // 테이블 이름을 약식 형변환 가볍게 하기 위해//여기서만 바뀜.