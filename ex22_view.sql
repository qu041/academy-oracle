-- ex22_view.sql

/*
    view, 뷰
    - 데이터베이스 오브젝트 > DB에 영구적으로 저장.
    - 가상 테이블, 뷰 테이블 등...
    - select의 결과를 저장한 복사본
    - SQL(select)을 저장하는 객체(*******)
    - 익명뷰 :1회용 저장X ,이름없어서, 서브쿼리
    - 실명뷰 :저장 가능, 이름있음
    
    사용목적
    1. 자주 사용하는 쿼리 저장
    2. 복잡하고 긴 쿼리 저장.
    3. 저장 객체 > 같이 데이터베이스 사용자끼리 공유 가능 > 재사용 or 협업
    4. 권한 통제에 사용 > 보안
    
    create [or replace] view 뷰이름
    as --연결부, 헤더와 본문을 연결해줌 (as, is)
    select 문;

*/
create or replace view vwInsa
as
select * from tblinsa;

select * from vwInsa; --tblInsa 테이블의 복사본


--자주 사용하는 쿼리 축약
create or replace view 영업부
as
select 
    num, name, jikwi, basicpay
from tblinsa
    where buseo = '영업부';
    
select * from 영업부;




-- 비디오 대여점 사장님 > 날마다 수도없이 하는 업무
-- 회원, 비디오, 언제 대여, 반납, 연체, 연체료....

create or replace view vwCheck
as
select
    m.name as 회원명,
    v.name as 비디오명,
    r.rentdate as 렌탈일,
    r.retdate as 반납일,
    g.period as 대여기간,
    r.rentdate + g.period as 반납예정일,
    round(sysdate - (r.rentdate + g.period)) as 연체일,
    round((sysdate - (r.rentdate + g.period)) * (g.price * 0.1)) as 연체료
from tblmember m
    inner join tblrent r
        on m.seq = r.member
            inner join tblVideo v
                on v.seq = r.video
                    inner join tblGenre g
                        on g.seq = v.genre;
                        
select * from vwCheck;

create table tblTemp
as
select * from tblInsa;


-- 서울 직원 뷰
create or replace view vwSeoul
as
select  * from tblTemp where city = '서울'; --뷰 생성 시점 >20명

select * from vwSeoul; --20명

--원본테이블 조작(tblTemp)
update tblTemp set city = '제주' where num in (1001,1005,1008);\

select * from vwSeoul; --17명 갱신됨.

--신입사원 > 업무 > 연락처를 확인 > 문자발송!!
select * from tblinsa;

create table tblMessage
as
select name, buseo, jikwi, tel from tblinsa;

select * from tblMessage; --테이블별 권한 조정 가능.(컬럼별 권한은 수정 못함)
                          --단순 복사본은 안좋은 선택임, 뷰를 만들어서 배포.
                          
create or replace view vwMessage
as
select name, buseo, jikwi, tel from tblinsa;

select * from vwMessage;  --뷰만 읽을 권한을 줄 수 있음!! (컬럼을 보여주지 않기 위해)

-- view 사용시 주의점!@!@!@!@!@!@!@!@!
-- 1.select > 실행O > view는 읽기전용 테이블
-- 2.insert > 실행O > 절대 사용금지!!
-- 3.update > 실행O > 절대 사용금지!!
-- 4.delete > 실행O > 절대 사용금지!!
--프로젝트시 뷰를 잘 만들어 놓으면 편함.


-- 단순 뷰 > 뷰의 select가 1개의 테이블로 구성
create or replace view vwTodo
as
select * from tblTodo;

select * from vwTodo;
insert into vwTodo values (21, '뷰 만들기', sysdate, null);
update vwTodo set completedate = sysdate where seq = 21;
delete vwTodo where seq = 21;


-- 복합뷰 > 뷰의 select가 2개의 테이블로 구성
select * from vwCheck;
insert into vwCheck () -- 복합뷰는 인서트,업데이트,딜리트가 안됨 > 근데 사용자는 복합뷰인지 단순뷰인지 알 수가 없기 때문에 둘다 안 씀.!!
