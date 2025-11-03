-- ex25_pseudo.sql
/*
    의사 컬럼, Pseudo column
    - 실제 컬럼이 아닌데 컬럼처럼 행동하는 객체

    rownum
    - 행번호
    - 시퀀스 객체 상관(X)
    - 테이블 내의 레코드의 번호를 가져오는 컬럼 역할
    - 오라클 전용 <-> 

*/
select 
    name, buseo, -- 일반컬럼(속성) > 레코드(객체)에 따라 서로 다른 값을 가진다.
    100, -- 상수 > 모든 레코드가 동일한 값을 가진다.
    length(name), -- 함수 > 레코드(객체)에 따라 서로 다른 값을 가진다.
    rownum --의사컬럼
from tblInsa;

select name, buseo, jikwi, rownum from tblInsa where rownum <= 5;

select name, buseo, jikwi, rownum from tblInsa where rownum = 5;
select name, buseo, jikwi, rownum from tblInsa where rownum >= 6 and rownum <=10;

-- *** 1. rownum은 from절이 호출될 때 계산되는 값이다.
-- *** 2. where절에 의해서 결과셋에 변화가 발생할 때마다(***) rownum은 다시 계산된다.

select name, buseo, rownum  --2. 이미 만들어진 rownum 읽기 > 여기서 생성(계산) X
from tblinsa;  --1. 호출 > rownum 계산 + 각 레코드에 할당

select name, buseo, rownum  --3. 소비(읽기)
from tblinsa                --1. 할당
where rownum =1;            --2. 조건

--1이 포함 안되면 안뜨는 이유.
select name, buseo, rownum  --3. 소비(읽기)
from tblinsa                --1. 할당
where rownum =3;            --2. 조건 > where절 조회시? 내부적으로 rownum 1이 사라지면서 2 > 1로 재계산됨.(쉬프트발생)
                                        --where절이 찾을때 만족하지 않은 애들을 자체적으로 삭제하는 기전이 있기 때문에.
                                        --1뿐만 아니라 앞에 범위를 다 포함해야됨.

--1이 포함 안되면 안뜨는 이유.
select name, buseo, rownum  --3. 소비(읽기)
from tblinsa                --1. 할당
where rownum <=3;            --2. 조건

--서브쿼리 + rownum > 위에 문제를 해결함 (자바의 재귀메서드랑 비슷)

--급여가 5~10등까지 가져오시오.
select name, basicpay, rownum from tblinsa
order by basicpay desc;

--from절마다 rownum 생김. >where절에선 rnum2 모름..
select name, basicpay, rownum as rnum2, rnum1
from 
(select name, basicpay, rownum as rnum1 from tblInsa
order by basicpay desc)
    where rownum <= 3;

--서브쿼리 두번 (첫번째 서브쿼리- 오더바이(첫번째는 안써도됨) / 두번째 서브쿼리 - 내가 원하는 순서고정 (상수로 사용가능))   
select name, basicpay, rownum, rnum2,rnum1 from 
(select name, basicpay, rownum as rnum2, rnum1
from 
(select name, basicpay, rownum as rnum1 from tblInsa
order by basicpay desc))
where rnum2 between 5 and 10;   

--순서를 따지는 쿼리를 작성!!
--1. 가장 안쪽의 서브쿼리를 작성한다. > 원하는 정렬을 한다.(***)
select * from tblinsa order by sudang desc;

--2. 원하는 정렬 상태가 된 테이블 > 행번호를 할당한다 (***)
select a.*, rownum as rnum from    
    (select * from tblinsa order by sudang desc) a;
    
--3. 업무에 맞는 쿼리 작성 > 메인 쿼리.   
select * from
(select a.*, rownum as rnum from    
    (select * from tblinsa order by sudang desc) a)
    --where rnum = 1;
    --where rnum = 5;
    where rnum between 6 and 8;

--페이징(끊어보기) > 10명씩
select * from
(select a.*, rownum as rnum from    
    (select * from tblinsa order by sudang desc) a)
    where rnum between 1 and 10;

--뷰 생성하기    
create or replace view vwSudang
as
select * from
(select a.*, rownum as rnum from    
    (select * from tblinsa order by sudang desc) a);

--뷰에 where절 사용 > 뷰 안에 where절 사용안됨. > 뷰 먼저 만들고 그다음에 사용 > 게시판 만드는 원리
select * from vwSudang where rnum between 1 and 10;
select * from vwSudang where rnum between 11 and 20;
