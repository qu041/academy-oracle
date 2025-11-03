-- ex21_join.sql

/*
    가장 화려하고 많이 쓰는 기술.
    
    관계형 데이터베이스 시스템이 지양하는 것들!?
    - 테이블을 다시 수정해서 고쳐야 할 것들 > 테이블의 구조적인 문제로 인해 발생하는 요소
    
    1. 테이블에 기본키(PK)가 없는 상태. > 데이터 조작 불가능(레코드 식별 불가능)
    2. null이 많은 상태의 테이블 > 공간 낭비 + SQL 작업불편
    3. 하나의 속성값이 원자값이 아닌 상태 > 더 이상 쪼개지지 않는 값을 넣어야 한다.
    4. 데이터가 중복되는 상태 > 데이터 관리 불편(일관성 저하) > 하나의 테이블에 중복되는 데이터들이 반복될때




*/
create table tblNote (
    name varchar2(30) not null,
    content varchar2(1000) not null,
    regdate date default sysdate not null
    );

select * from tblNote;
    
insert into tblNote values ('홍길동', '자바정리', default);
insert into tblNote values ('아무개', '오라클정리', default);
insert into tblNote values ('강아지', '자료구조정리', default);
insert into tblNote values ('홍길동', '알고리즘 정리', default);
insert into tblNote values ('강아지', '자바정리', default);


delete from tblnote where name = '강아지';
delete from tblnote where name = '홍길동';
delete from tblnote where content = '자바정리' and name = '홍길동';


select * from tblNote;

create table tblUser (
    id varchar2(30) primary key,
    nmae varchar2(30) not null,
    hobby1 varchar2(50),
    hobby2 varchar2(50),
    hobby3 varchar2(50)
    
    );

drop table tbluser;
select * from tbluser;

insert into tblUser values ('hong', '홍길동', '운동',null,null);
insert into tblUser values ('test','테스트', '여행',null,null);
insert into tblUser values ('dog','강아지', null,null,null);
insert into tblUser values ('cat','고양이', '운동','독서','코딩');
    
update tbluser set hobby = '독서하기' where id = 'cat';

--쇼핑몰 판매 테이블
create table tblShop (
    seq number primary key,
    id varchar2(30) not null,
    name varchar2(30) not null,
    tel varchar2(15) not null,
    item varchar2(50) not null,
    qty number not null,
    regdate date default sysdate not null
);

insert into tblshop values(1,'hong','홍길동','010-2333-3333','마우스','1',default);
insert into tblshop values(3,'hong','홍길동','010-2333-3333','마우스','1',default);
insert into tblshop values(2,'test','테스트','010-3333-2333','키보드','1',default);

select * from tblshop;

--직원정보
--직원(번호,직원명,급여,거주지,담당프로젝트)
create table tblStaff(
    seq number primary key,
    name varchar2(30) not null,
    salary number not null,
    address varchar2(300) not null
    --project varchar2(300)
);

insert into tblStaff (seq, name, salary, address, project)
    values(1,'홍길동',300,'서울시','홍콩 수출');
insert into tblStaff values(2,'아무개',250,'인천시','TV 광고');
insert into tblStaff values(3,'하하하',350,'의정부시','매출 분석');

-- '홍길동'에게 담당 프로젝트를 1개 추가 > '고객 관리' 
--1	홍길동	300	서울시	홍콩 수출,고객 관리
--2	아무개	250	인천시	TV 광고
--3	하하하	350	의정부시	매출 분석
--
--1	홍길동	300	서울시	홍콩 수출
--1	홍길동	300	서울시	고객 관리
--2	아무개	250	인천시	TV 광고
--3	하하하	350	의정부시	매출 분석

drop table tblStaff;
select * from tblStaff;

drop table tblProject;
create table tblProject (
    seq number primary key,
    project varchar2(300) not null,
    staff_seq number not null
);

insert into tblStaff values(1,'홍길동',300,'서울시');
insert into tblStaff values(2,'아무개',250,'인천시');
insert into tblStaff values(3,'하하하',350,'의정부시');
insert into tblStaff values(4,'호호호',250,'서울시');


insert into tblproject values (1, '홍콩 수출', 1);
insert into tblproject values (2, 'TV  광고', 2);
insert into tblproject values (3, '매출 분석', 3);
insert into tblproject values (4, '고객 관리', 1);
insert into tblproject values (5, '대리점 분양', 2);


select * from tblstaff;
select * from tblproject;

delete from tblstaff;
delete from tblproject;


-- 'TV 광고' 담당자?
select * from tblProject where project = 'TV  광고';
select * from tblstaff where seq = 2;

--서브쿼리
select * from tblProject where project = 'TV  광고';
select * from tblstaff where seq = (select staff_seq from tblProject where project = 'TV  광고');

-- A. 신입 사원 입사 > 신규 프로젝트 배정
-- A1. 신입 사원 추가(O) > 
insert into tblStaff values(4,'호호호',250,'성남시');

-- A2. 신규 프로젝트 배정(O)
insert into tblproject values (6, '자재 매입', 4);
select * from tblstaff where seq = (select staff_seq from tblProject where project = '자재 매입');

-- A3. 신규 프로젝트 add2 (O) -> 5번 직원 없는데도 추가됨;;;;
insert into tblproject values (7, '고객 유치', 5);
select * from tblstaff where seq = (select staff_seq from tblProject where project = '고객 유치');

-- B. '홍길동' 퇴사
-- B.1 '홍길동' 삭제 >> 담당 프로젝트가 있는데 삭제가 됨..ㅋㅋ
DELETE FROM TBLSTAFF WHERE SEQ = 1;
select * from tblstaff where seq = (select staff_seq from tblProject where project = '홍콩 수출');

-- B.2 '홍길동' 삭제 전 > 업무 인수 인계(위임)
update tblproject set staff_seq = 2 where staff_seq = 1;

-- B.3 '홍길동' 삭제 > 2 > 3 순으로 하는게 맞음.
delete from tblstaff where seq =1;

--foreign Key
create table tblProject (--자식 테이블
    seq number primary key,
    project varchar2(300) not null,
    staff_seq number not null references tblstaff(seq)
);

create table tblStaff( --부모테이블
    seq number primary key,
    name varchar2(30) not null,
    salary number not null,
    address varchar2(300) not null
    --project varchar2(300)
);

--ORA-02291: 무결성 제약조건(HR.SYS_C007481)이 위배되었습니다- 부모 키가 없습니다
insert into tblproject values (7, '고객 유치', 5);

--ORA-02292: 무결성 제약조건(HR.SYS_C007481)이 위배되었습니다- 자식 레코드가 발견되었습니다
delete from tblstaff where seq =1;


select * from tblCustomer;
select * from tblsales;

/*

    join, 조인
    - (서로 관계를 맺고) 2개(1개) 이상의 테이블을 대상 > select > 1개읠 결과셋

    조인의 종류p208 꼭 읽어보기! - 표준 SQL
    1. 크로스 조인, cross join
    2. 내부(단순) 조인,  inner join(***)
    3. 외부 조인, outer join(***)
    4. 셀프 조인, self join
    5. 전체 외부 조인, full outer join
    
    조인 > 관계 대수 > 연산자 중 하나
    - 테이블을 대상으로 하는 연산자
    - 테이블 + 테이블
    - 테이블 - 테이블
    - 테이블 * 테이블 = 조인(곱하기 연산자)
    
    
*/

/* 

    1. 크로스 조인, cross join
    - 카티션 곱, 데카르트 곱
    - A 테이블 * B 테이블 = 1개의 테이블
    - 쓸모 없다. > 가치 있는 행과 가치 없는 행이 뒤섞여있음..
    - 대량의 더미 데이터 생성용


*/
select * from tblCustomer; --고객3명
select * from tblsales; -- 판매 9건

--크로스 조인 27개(3*9)
select * from tblCustomer cross join tblsales; --ANSI-SQL 표현!(현업에선 오라클 아닌 db를 쓸 확률이 높음)
select * from tblCustomer, tblsales; --오라클 표현!

/*
    2. 내부(단순) 조인, inner join
    - 크로스 조인에서 유효한 레코드만 추출한 조인
    
    SELECT 컬럼리스트 FROM 테이블A INNER JOIN 테이블B;
    
    select 컬럼리스트 from 테이블A inner join 테이블B on 테이블A.PK = 테이블B.Fk;
*/
select * from tblCustomer inner join tblsales 
                            on tblCustomer.seq = tblSales.cseq; --ANSI SQL 표현

--ORA-00918: 열의 정의가 애매합니다
select tblsales.seq from tblCustomer inner join tblsales 
                            on tblCustomer.seq = tblSales.cseq; --ANSI SQL 표현

select * from tblCustomer, tblsales where tblCustomer.seq = tblsales.cseq; --오라클표현

--테이블 엘리아스
select s.seq,
        c.seq,
        c.name
from tblCustomer c
    inner join tblsales s
            on c.seq = s.cseq; --ANSI SQL 표현
        
-- 고객 테이블 + 판매테이블
 -- > 어떤 고객(c.name)이 어떤 물건(s.item)을 몇 개(s.qty)를 샀는지 확인하는 테이블?

--1.이너조인 방법 
select 
    c.name as 고객명,
    s.item as 상품명,
    s.qty as 수량
from tblCustomer c --부모 >자식순으로 적는게 코드읽기 좋음
    inner join tblsales s 
        on c.seq = s.cseq;
        
--2.서브쿼리방법
 select 
    item as 상품명,
    qty as 수량,
    (select name from tblCustomer where seq = tblsales.cseq)
 from tblsales;
 

--비디오 + 장르
select *

from tblGenre g
    inner join tblvideo v
        on g.seq = v.genre;

--비디오 + 장르 + 대여
select *

from tblGenre g
    inner join tblvideo v
        on g.seq = v.genre
            inner join tblRent r
            on v.seq = r.video;
            
--비디오 + 장르 + 대여 + 회원
select 
    m.name,
    v.name,
    r.rentdate,
    g.price

from tblGenre g
    inner join tblvideo v
        on g.seq = v.genre
            inner join tblRent r
            on v.seq = r.video
            inner join tblMember m
            on m.seq = r.member;             
        
--hr.employees
select
    *
from employees e
    inner join departments d
        on d.department_id = e.department_id
            inner join locations l
            on l.location_id = d.location_id
                inner join countries c
                    on c.country_id = l.country_id
                    inner join regions r
                    on r.region_id = c.region_id
                    inner join jobs j
                    on j.job_id = e.job_id;
                    
/*
    3. 외부 조인, outer join
    - 내부 조인의 반댓말 절대 아님.
    - 내부 조인 결과 + a
    - 자식레코드의 행 갯수랑 같음. (자식은 부모를 참조해서 모든 히스토리가 있음.)
    
    select 컬럼리스트 from 테이블A
        (left|right) outer join  테이블B
            ON

*/
 
select * from tblcustomer; --3명
select * from tblsales; --9건

insert into tblcustomer values (4,'강아지','010-2222-3333','서울시');
insert into tblcustomer values (5,'고양이','010-2222-3333','서울시');

select * from tblcustomer c
        inner join tblsales s
            on c.seq = s.cseq;
            
--.외부조인
select * from tblcustomer c
        left outer join tblsales s -- 부모테이블이 왼쪽에 있음 
        --right outer join tblsales s        --자식테이블 참조라 이너조인이랑 백퍼센트 동일.
            on c.seq = s.cseq;
            
-- 내부조인
 --> 물건을 한번이라도 구매한 이력이 있는 고객의 정보와 구매 내역을 가져오시오.
select * from tblcustomer c
        inner join tblsales s
            on c.seq = s.cseq;
            
-- 외부조인
 --> 모든 고객의 정보를 가져오시오.
 --> 단 구매이력이 있다면 그것도 가져와라.
select * from tblcustomer c
        left outer join tblsales s -- 부모테이블이 왼쪽에 있음 
        --right outer join tblsales s        --자식테이블 참조라 이너조인이랑 백퍼센트 동일.
            on c.seq = s.cseq;
            
--내부조인 > 프로젝트를 최소 한건 이상 담당하고 있는 직원 + 프로젝트정보
 select * from tblstaff s
    inner join tblproject p
        on s.seq = p.staff_seq;
        
--외부조인 > 담당 프로젝트의 유무와 상관없이 모든 직원 + 프로젝트 정보
select * from tblstaff s
    left outer join tblproject p
        on s.seq = p.staff_seq;
        
--비디오 + 대여  > 대여가 한번이라도 발생했던 비디오 + 대여기록 이너조인
select * from tblVideo v
    inner join tblRent r
    on v.seq = r.video;
    
--비디오 + 대여  > 대여와 무관 비디오 + 대여기록 아우터조인
select * from tblVideo v
    left outer join tblRent r
    on v.seq = r.video;
    
--회원 + 대여 > 대여를 최소 1회 이상 했던 회원 + 대여기록 이너조인
select * from tblmember m
    inner join tblRent r
    on m.seq = r.member;
    
--회원 + 대여 > 대여와 무관 회원 + 대여기록 아우터조인
select * from tblmember m
    left outer join tblRent r
    on m.seq = r.member;
    
--대여 기록이 있는 회원 이름 + 대여횟수? group by 써야됨.
select
    m.seq,
    m.name,
    count(*)

from tblmember m
    inner join tblrent r
    on m.seq = r.member
    group by m.seq, m.name;

--서브쿼리    
select
    m.seq,
    (select name from tblmember where seq =m.seq),
    count(*)

from tblmember m
    inner join tblrent r
    on m.seq = r.member
    group by m.seq;
    
--아우터 조인
select
    m.seq,
    (select name from tblMember where seq = m.seq),
    count(r.seq)
from tblMember m
    left outer join tblRent r
        on m.seq = r.member
            group by m.seq;


select
    *
from tblMember m
    left outer join tblRent r
        on m.seq = r.member;
    
/*
    내부 조인 + 셀프 조인
    외부 조인 + 셀프 조인
    
    4. 셀프 조인, self join
    - 1개의 테이블을 사용하는 조인
    - 테이블이 자기 스스로와 관계를 맺는 경우에 사용
*/    
--직원 테이블
create table tblSelf (
    seq number primary key,
    name varchar2(30) not null,
    department varchar2(50) not null,
    boss number null references tblSelf(seq) --상사번호(FK)
);

insert into tblSelf values (1,  '홍사장', '사장실', null);
insert into tblSelf values (2,  '김부장', '영업부', 1);
insert into tblSelf values (3,  '박과장', '영업부', 2);
insert into tblSelf values (4,  '최대리', '영업부', 3);
insert into tblSelf values (5,  '정사원', '영업부', 4);
insert into tblSelf values (6,  '이부장', '개발부', 1);
insert into tblSelf values (7,  '하과장', '개발부', 6);
insert into tblSelf values (8,  '신과장', '개발부', 6);
insert into tblSelf values (9,  '황대리', '개발부', 7);
insert into tblSelf values (10, '허사원', '개발부', 9);

--직원 명단을 가져오시오. 단 상사의 이름까지
--. 1.join
--. 2.sub query
--. 3.계층형 쿼리(오라클 전용)

--self join
select
    s2.name as 직원명,
    s2.department as 부서명,
    s1.name as 상사명
    from tblself s1 -- 상사 테이블
    inner join tblSelf s2 --직원테이블
    on s1.seq = s2.boss;

--self join  아우터
select
    s2.name as 직원명,
    s2.department as 부서명,
    s1.name as 상사명
    from tblself s1 -- 상사 테이블
    right outer join tblSelf s2 --직원테이블 --직원으로서 상사가 없는 홍사장을 가져와야되기 때문에 오른쪽 직원테이블 참조.
    on s1.seq = s2.boss;
    
select 
    name as 직원명,
    department as 부서명,
    boss,
    (select name from tblself where seq = a.boss)
    
from tblself a; -- 직원 테이블

/*
    5. 전체 외부 조인, full outer join
    - 서로 참조하고 있는 관계에서 사용
    - 테이블 A > 참조 > 테이블 B
    - 테이블 B > 참조 > 테이블 A
    - 결합이 강해서 작업하기 힘들어 사용 잘 안함.
       
*/    
select * from tblmen;
select * from tblwomen;

-- 커플인 남/녀를 가져오시오. 이너조인
select 
    m.name as 남자,
    w.name as 여자

from tblmen m
    inner join tblwomen w
        on m.name = w.couple;
        
-- 커플 + 남자 솔로들. 아우터 조인
select 
    m.name as 남자,
    w.name as 여자

from tblmen m
    left outer join tblwomen w
        on m.name = w.couple; 
        
-- 커플 + 여자 솔로들. 아우터 조인
select 
    m.name as 남자,
    w.name as 여자

from tblmen m
   right outer join tblwomen w
        on m.name = w.couple;
        
-- 커플 + 남자&여자 솔로들. 양방향(full) 아우터 조인
select 
    m.name as 남자,
    w.name as 여자

from tblmen m
   full outer join tblwomen w
        on m.name = w.couple;

set timing on;

select * from tblcustomer c
    inner join tblsales s
        on c.seq = s.cseq; --경과 시간: 00:00:00.072 / 경과 시간: 00:00:00.013 
        
create index idxsales on tblsales(cseq); --조인