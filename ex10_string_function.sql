--ex10_string_function.sql

/*
    문자열 함수
    
    메서드 -> 문자열.test()
      SQL  -> test(문자열)
    
    대소문자 변환
    - upper(), lower(), initcap()
    - varchar2 upper(컬럼명)
    - varchar2 lower(컬럼명)
    - varchar2 initcap(컬럼명)


*/
select 
    'aBcDeF',
    upper('aBcDeF'),
    lower('aBcDeF'),
    initcap('aBcDeF')
from dual;

--이름(first_name)에 'an' 포함된 직원? > 대소문자 구분X

select
    first_name
from 
    employees
where 
    lower(first_name) like '%an%';
    
/*
    문자열 추출 함수
    -substr()
    -varchar2 substr(컬럼명, 시작위치, 가져올 문자개수)
    -varchar2 substr(컬럼명, 시작위치) --끝까지
*/
select
 name,
 substr(name,2,3),
 substr(name,2), --끝까지
 substr(name,-1) --끝에서부터 한글자
 from
 tblcountry;
 
 --871212-1123456
 select
    name, ssn,
    substr(ssn,1,2) as 생년,
    substr(ssn,3,2) as 생월,
    substr(ssn,8,1) as 성별
from tblinsa;

--tblinsa > 60명 > 김,이박정최씨 > 각각 몇명?

select * from tblinsa
where substr(name,1,1) = '김';
select * from tblinsa
where substr(name,1,1) = '이';
select * from tblinsa
where substr(name,1,1) = '박';
select * from tblinsa
where substr(name,1,1) = '정';
select * from tblinsa
where substr(name,1,1) = '최';

select
    count(case
        when substr(name,1,1) = '김' then 1
    end) as 김,
    count(case
        when substr(name,1,1) = '이' then 1
    end) as 이,
    count(case
        when substr(name,1,1) = '박' then 1
    end) as 박,
    count(case
        when substr(name,1,1) = '정' then 1
    end) as 정,
     count(case
        when substr(name,1,1) not in ('김','이','박','정') then 1
    end) as 나머지
from tblinsa;

/*
    문자열 길이
    -length()
    -number length(컬럼명)

*/

select name, length(name) from tblcountry;

--함수들이 여러 절에서 사용되는 모습
--1. 컬럼 리스트에서 사용
select name, length(name) from tblcountry;
--2. 조건절에서 사용
select name, length(name) from tblcountry
    where length(name) = 2;
--3. 정렬에서 사용
select name, length(name) as 길이 from tblcountry
 order by 길이 asc;
 
select name, length(name) as 길이      --2 allias
from tblcountry                        --1
order by 길이 asc;                     --3 

select name, length(name) as 길이      --3 allias
from tblcountry                        --1
where 길이 = 2;                     --2 **실행순서 때문에 이해 못 함.

/*
    문자열 검색
    -instr()
    -검색어의 위치를 반환
    -number instr(컬럼명, 검색어)
    -number instr(컬럼명, 검색어, 시작위치)    
    -number instr(컬럼명, 검색어, 시작위치, -1) // lastIndexOf()
    -못찾으면 0 반환 (최저인덱스가 1이라서! 자바는 -1 반환)
*/
select
    '안녕하세요. 홍길동님',
    instr('안녕하세요. 홍길동님', '홍길동')  as r1,
    instr('안녕하세요. 홍길동님', '아무개')  as r2,
    instr('안녕하세요. 홍길동님 홍길동님', '홍길동')  as r3,
    instr('안녕하세요. 홍길동님 홍길동님', '홍길동',11)  as r4,
    instr('안녕하세요. 홍길동님 홍길동님', '홍길동',-1)  as r5,
    instr('안녕하세요. 홍길동님 홍길동님', '홍길동' ,instr('안녕하세요. 홍길동님 홍길동님', '홍길동')+1)  as r6   
from dual;

/*
    패딩 --공백 또는 문자로 너비 삽입
    - lpad(), rpad()
    - left padding, right padding
    - varchar2 lpad(컬럼명, 개수, 문자)
    - varchar2 rpad(컬럼명, 개수, 문자)
    
*/
select
    'a',
    lpad('a', 5),   --a', %5s
    lpad('a', 5, '0'), --%05s
    lpad('a', 5, 'b'), --%05s
    rpad('a', 5),   --a', %5s
    rpad('a', 5, '0'), --%05s
    rpad('a', 5, 'b') --%05s
from dual;

/*
    공백제거
    -trim(), ltrim(), rtrim()
    -varchar2 trim(컬럼명)
    -varchar2 ltrim(컬럼명)
    -varchar2 rtrim(컬럼명)
*/
select
    trim('       하나    둘   셋     넷     다섯      '),
    ltrim('       하나    둘   셋     넷     다섯      '),
    rtrim('       하나    둘   셋     넷     다섯      ')
from dual;

/*
    문자열 치환
    -replace()
    -varchar2 replace(컬럼명, 찾을 문자열, 바꿀 문자열)
    
    -regexp_replace(): 정규 표현식 지원
*/
select
    replace('홍길동', '홍', '김'),
    replace('홍길동', '최', '김'),
    replace('홍길홍', '홍길홍', '김김동')
from dual;

select
    name, tel,
    regexp_replace(name, '김[가-힣]{2}','김00'),
    regexp_replace(name, '([가-힣])[가-힣]{2}','\100'),
    regexp_replace(tel, '(\d{3})-(\d{4})-(\d{4})','\1-****-\3')   
from
    tblinsa;
    
/*
    String[] split() 없음
    
    문자열 치환
    -decode()
    -replace() 유사
    -varchar2 decode(컬럼명, 찾을 문자열, 바꿀 문자열)
    -varchar2 decode(컬럼명, 찾을 문자열, 바꿀 문자열, 찾을 문자열, 바꿀 문자열)
    -varchar2 decode(컬럼명, 찾을 문자열, 바꿀 문자열[, 찾을 문자열, 바꿀 문자열] * n)
    -치환 실패시 null을 반환 > replace는 원본을 반환 (차이점)
*/

select
    gender,
    case
        when gender = 'm' then '남자'
        when gender = 'f' then '여자'
    end as g1,
    replace(replace(gender, 'm','남자'), 'f','여자') as g2,
    decode(gender,'m','남자','f','여자') as g3
from
    tblcomedian;
    
-- tblComedian. 남자수?, 여자수?
select
    count(case
        when gender = 'm' then 1
    end) as m1,
    count(case
        when gender = 'f' then 1
    end) as f1,
    count(decode(gender,'m',1)) as m2,
    count(decode(gender,'f',1)) as f2
from tblcomedian;
    

