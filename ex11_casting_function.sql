--ex11_casting_function.sql

/*
    형변환
    
    1. varchar2 to_char(숫자형): 숫자 > 문자
    2. varchar2 to_char(날짜형): 날짜 > 문자 **********
    3. number to_number(문자형): 문자 > 숫자 *
    4. data to_date(문자형)    : 문자 > 날짜 **********
    
    1. varchar2 to_char(숫자형 [, 형식 문자열]): 숫자 > 문자
    
    형식문자열 요소
    a. 9 : 숫자 1개를 문자 1개로 바꾸는 역할. 빈자리는 공백으로 치환 > %5d
    b. 0 : 숫자 1개를 문자 1개로 바꾸는 역할. 빈자리는 0으로 치환 > %05d
    c. $  :달러기호
    d. L  :지역통화기호
    e. .  :소수점
    f. ,  :천단위
    
*/
select
    basicpay as aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa1,
    to_char(basicpay) as aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa2    
from tblinsa;

select
    weight,
    to_char(weight),
    '@' || to_char(weight, '99999') || '@',
    '@' || to_char(weight, '00000') || '@',
    '@' || to_char(-weight, '99999') || '@',
    '@' || to_char(-weight, '00000') || '@',
    '@' || to_char(123456789, '00000000') || '@'
from tblcomedian;

select
    100,
    to_char(100,'$999'), --$100
    to_char(100,'999') || '달러', --$100
    to_char(100,'L999') --locale(지역통화기호) > W100   
from dual;

select
    3.14,
    to_char(3.14,'9.99'),
    to_char(3.14,'99.9'),
    to_char(3.15,'99.9'), --3.2
    to_char(1234567,'9,999,999') --1,234,567
    
from dual;

/*
    2. varchar2 to_char(날짜형 [, 형식 문자열]): 날짜 > 문자
    java calendar.*** 으로 썼음.
    형식 문자열 구성 요소
    a. yyyy
    b. yy
    c. month
    d. mon
    e. mm
    f. day
    g. dy
    h. ddd
    i. dd
    j. d
    k. hh
    l. hh24
    m. mi
    n. ss
    o. am(pm)

*/
select sysdate from dual; --25/07/17
select to_char(sysdate, 'yyyy') from dual; --2025 > 년(4자리)
select to_char(sysdate, 'yy') from dual;   --25 > 년(2자리)
select to_char(sysdate, 'month') from dual;--7월 > 월(풀네임), July
select to_char(sysdate, 'mon') from dual;  --7월 > 월(약어), Jul
select to_char(sysdate, 'mm') from dual;   --07 > 월(2자리)
select to_char(sysdate, 'day') from dual;  --목요일 > 요일(풀네임)
select to_char(sysdate, 'dy') from dual;   --목 > 요일(약어)
select to_char(sysdate, 'ddd') from dual;  --198 > 일(올해의 며칠)
select to_char(sysdate, 'dd') from dual;   --17 > 일(이번달의 며칠)
select to_char(sysdate, 'd') from dual;    --5 > 일(이번주의 며칠, 요일)
select to_char(sysdate, 'hh') from dual;   --11 > 시(12H)
select to_char(sysdate, 'hh24') from dual; --11 > 시(24H)
select to_char(sysdate, 'mi') from dual;   --30 > 분
select to_char(sysdate, 'ss') from dual;   --09 > 초
select to_char(sysdate, 'am') from dual;   --오전 > 오전/오후  
select to_char(sysdate, 'pm') from dual;   --오전 > 오전/오후

select
    sysdate, --25/07/17
    to_char(sysdate, 'yyyy-mm-dd'), --2025-07-17
    to_char(sysdate, 'hh24:mi:ss'), --11:32:14
    to_char(sysdate, 'yyyy-mm-dd hh24:mi:ss'), --2025-07-17 11:32:14
    to_char(sysdate, 'day am hh:mi:ss') --2025-07-17 11:32:14    
from dual;

--평일 입사 vs 휴일 입사 ㄷㄷ
select
    name, ibsadate,
    to_char(ibsadate,'yyyy-mm-dd') as 입사일,
    to_char(ibsadate, 'day') as 요일,
    case
        when to_char(ibsadate,'d') in ('1','7') then '휴일입사'
        else '평일입사'
    end
from tblinsa;

--요일별 입사 인원수? > 한개의 테이블
--select count(*) from tblinsa where to_char(ibsadate, 'd') = '1' 
--select count(*) from tblinsa where to_char(ibsadate, 'd') = '2' 
--select count(*) from tblinsa where to_char(ibsadate, 'd') = '3' 
--select count(*) from tblinsa where to_char(ibsadate, 'd') = '4' 
--select count(*) from tblinsa where to_char(ibsadate, 'd') = '5'
--select count(*) from tblinsa where to_char(ibsadate, 'd') = '6'
--select count(*) from tblinsa where to_char(ibsadate, 'd') = '7'

select   
     count(decode(to_char(ibsadate,'d'),'1',1)) as 일,
     count(decode(to_char(ibsadate,'d'),'2',1)) as 월,
     count(decode(to_char(ibsadate,'d'),'3',1)) as 화,
     count(decode(to_char(ibsadate,'d'),'4',1)) as 수,
     count(decode(to_char(ibsadate,'d'),'5',1)) as 목,
     count(decode(to_char(ibsadate,'d'),'6',1)) as 금,
     count(decode(to_char(ibsadate,'d'),'7',1)) as 토
from tblinsa;

--tblinsa. 2010년도 입사한 직원
select * from tblinsa
    where ibsadate >= '2010-01-01' and ibsadate < '2011-01-01'; --정답

select * from tblinsa
    where to_char(ibsadate, 'yyyy') = '2010';
    
select tblinsa.*, to_char(ibsadate, 'day') from tblinsa --와일드카드를 다른컬럼과 같이 쓸때는 어디에 속하는지 적어놔야됨.
 order by to_char(ibsadate, 'd') asc;
 
/*
    자바: 엄격한 문법(자료형)
    SQL : 느슨한 문법(자료형) -> 암시적형변환이 잘 일어남.
    
    3. number to_number(문자형): 문자>숫자
    
*/
select
    '123' * 2,           --문자에 *2 산술연산이 가능함 ㄷㄷ
    to_number('123') * 2 --숫자는 우측정렬 문자는 좌측정렬
from dual;

/*
    4. data to_date(문자형) : 문자 > 날짜

*/

select
    *
from tblinsa
    where ibsadate >= '2010-01-01'; --'2010-01-01' 문자열 리터럴임 날짜리터럴 아님;
    
select
    '2010-01-01',            --문자열
    to_date('2010-01-01'),    --형변환  -기본 날짜형식은 오라클이 형변환 알아서함
    to_date('2010-01-01 12:30:40','yyyy-mm-dd hh24:mi:ss'), --이런형식은 알려줘야됨.
    to_date('2010.01.01', 'yyyy.mm.dd')
from dual;

select * from tblinsa
    where ibsadate >= to_date('2010-01-01 00:00:00', 'yyyy-mm-dd hh24:mi:ss')
        and ibsadate <= to_date('2010-12-31 23:59:59', 'yyyy-mm-dd hh24:mi:ss');
        
