--ex33.sql

/*
    지금 하는 예제 테이블이 근태 관리의 일반 스키마가 아님.
    
    근태 관리
    - 근태 상태 관리(정상, 지각, 조퇴)
    - 2025년 6월 > 한달분 데이터(1~31일)
    - 출력 > 휴일인지 결석인지 공휴일인지 등등도 체크하고싶음.



*/
-- 근태 관리(출결)
create table tblDate (
    seq number primary key, 
    state varchar2(30) not null, 
    regdate date not null 
);
-- 6-1 일요일
insert into tblDate (seq, state, regdate) values (1, '정상', '2025-06-02');
--6-3 대통령선거
insert into tblDate (seq, state, regdate) values (2, '지각', '2025-06-04');
insert into tblDate (seq, state, regdate) values (3, '정상', '2025-06-05');
--6-6 현충일
--6-7 주말
--6-8 주말

insert into tblDate (seq, state, regdate) values (4, '지각', '2025-06-09');
insert into tblDate (seq, state, regdate) values (5, '정상', '2025-06-10');
insert into tblDate (seq, state, regdate) values (6, '정상', '2025-06-11');
insert into tblDate (seq, state, regdate) values (7, '조퇴', '2025-06-12');
insert into tblDate (seq, state, regdate) values (8, '정상', '2025-06-13');
--6-14 토요일
--6-15 일요일
insert into tblDate (seq, state, regdate) values (9, '정상', '2025-06-16');
insert into tblDate (seq, state, regdate) values (10, '정상', '2025-06-17');
--6-18 결석
insert into tblDate (seq, state, regdate) values (12, '지각', '2025-06-19');
insert into tblDate (seq, state, regdate) values (13, '정상', '2025-06-20');
--6-21 토요일
--6-22 일요일
--6-24 결석
insert into tblDate (seq, state, regdate) values (15, '정상', '2025-06-24');
insert into tblDate (seq, state, regdate) values (16, '지각', '2025-06-25');
insert into tblDate (seq, state, regdate) values (17, '지각', '2025-06-26');
insert into tblDate (seq, state, regdate) values (18, '정상', '2025-06-27');
--6-28 토
--6-29 일
insert into tblDate (seq, state, regdate) values (19, '정상', '2025-06-30');

select * from tblDate;
commit;

--근태조회
--6월1일~6월30일 모든날짜조회
--빠진날짜 메꾸기
--1. ansi sql
--2. pl/sq
--3. java
set serveroutput on;

--2. pl/sql
--sql만으로 해결(x) > 프로그래밍(o)
declare
    vdate date;
    vcnt number;
    vstate tbldate.state%type;
begin
    --날짜(date) 생성(2025년 6월1일 ~ 2025년 6월30일)
    
    --seed(2025년 6월 1일)
    vdate := to_date('2025-06-01');
    
   --dbms_output.put_line(vdate);
    --dbms_output.put_line(last_day(vdate));
    for i in 1..to_number(to_char(last_day(vdate), 'dd')) loop
       --dbms_output.put_line(i);
       --dbms_output.put_line(vdate); --출결날짜
       
       --해당 날짜(vdate)의 근태기록을 확인?
        select count(*) into vcnt from tblDate
            where to_char(regdate,'yyyy-mm-dd') = to_char(vdate,'yyyy-mm-dd');
       --dbms_output.put_line(vcnt);
        
        if vcnt > 0 then
            --정상 지각 조퇴)
            select state into vstate from tblDate
            where to_char(regdate,'yyyy-mm-dd') = to_char(vdate,'yyyy-mm-dd');
            dbms_output.put_line(vdate || ':' ||vstate);
            else
                --주말, 공휴일, 결석
                --dbms_output.put_line();
                dbms_output.put_line(vdate || ': 주말, 공휴일, 결석');
                if to_char(vdate,'dy') = '토' then
                    dbms_output.put_line(vdate || ': 토요일');
                elsif to_char(vdate,'dy') = '일' then
                    dbms_output.put_line(vdate || ': 일요일');
                else
                    dbms_output.put_line(vdate || ': 공휴일 or 결석');
                end if;
                    
            end if;
        
        
        
               
       vdate := vdate +1; --하루씩 증가
    end loop;
    
    --number(to_char(last_day(vdate), 'dd'));
end;
/

--1. ANSI-SQL(**************) = 빠진 날짜 메꾸기
-- 계층형 쿼리
-- ANSI SQL 루프존재X > 계층형 쿼리 사용 (부모 자식을 연결시켜주는

create or replace view vwdate
as
select
    to_date('2025-06-01') + level -1 as regdate
from dual
    --start with 루트조건
     connect by level <=30;

select * from vwdate; --6월 한달날짜 

select * from tblDate; --6월 근태기록

--select *
--from vwdate v
-- left outer join tbldate t
-- on to_char(v.regdate, 'yyyy-mm-dd') = to_char(t.regdate,'yyyy-mm-dd')
-- order by v.regdate asc;


select
    v.regdate,
    case
        when to_char(v.regdate, 'dy') = '토' then '토요일'
        when to_char(v.regdate, 'dy') = '일' then '일요일'
        else t.state
    end as state
from vwdate v
 left outer join tbldate t
 on to_char(v.regdate, 'yyyy-mm-dd') = to_char(t.regdate,'yyyy-mm-dd')
 order by v.regdate asc;
 
--공휴일 처리
create table tblHoliday (
    seq number primary key, --pk
    regdate date not null, --날짜
    name varchar2(30) not null --공휴일명
);

insert into tblHoliday values (1,'2025-06-03','대선');
insert into tblHoliday values (2,'2025-06-06','현충일');

select * from tblholiday;

select
    v.regdate,
    case
        when to_char(v.regdate, 'dy') = '토' then '토요일'
        when to_char(v.regdate, 'dy') = '일' then '일요일'
        when h.seq is not null then '공휴일'
        when h.seq is null and t.seq is null then '결석'
        else t.state
    end as state
from vwdate v
 left outer join tbldate t
    on to_char(v.regdate, 'yyyy-mm-dd') = to_char(t.regdate,'yyyy-mm-dd')
        left outer join tblHoliday h
            on to_char(v.regdate, 'yyyy-mm-dd') = to_char(h.regdate,'yyyy-mm-dd')
                order by v.regdate asc;
                
----금요일 오후 두시
