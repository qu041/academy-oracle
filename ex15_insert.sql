--ex15_insert.sql

/*
    insert 문
    - DML
    - 테이블에 데이터를 추가하는 명령어
    
    - insert into 테이블명 (컬럼 리스트) values (값 리스트);
    - *** 컬럼의 개수와 값의 개수는 일치해야 한다.
    - *** 컬럼의 순서와 값의 순서는 일치해야 한다.
    


*/

drop table tblMemo;
create table tblMemo (
    seq number constraint tblMemo_seq_pk primary key,
    name varchar2(30) default '익명',
    memo varchar2(1000),
    regdate date default sysdate not null
);

drop sequence seqMemo;
create  sequence seqMemo;

--1. 표준
-- 원본 테이블의 정의된 컬럼 순서대로 컬럼리스트와 값리스트를 작성
-- 대부분 이 방식을 사용
insert into tblMemo (seq, name, memo, regdate)
            values(seqMemo.nextVal,'홍길동', '메모입니다.', sysdate);

select * FROM tblMemo;

--2. 컬럼 리스트의 순서는 원본 테이블과 무관하다.
-- 컬럼 리스트와 값 리스트의 순서만 동일하면 된다.
insert into tblMemo (regdate, seq, name, memo)
            values(sysdate, seqMemo.nextVal,'홍길동', '메모입니다.');
            
--3.SQL 오류: ORA-00913: 값의 수가 너무 많습니다 
insert into tblMemo (seq, memo, regdate)
            values(seqMemo.nextVal,'홍길동', '메모입니다.', sysdate);
            
select * from tblMemo;

--4.ORA-00947: 값의 수가 충분하지 않습니다
insert into tblMemo (seq, name, memo, regdate)
            values(seqMemo.nextVal, '메모입니다.', sysdate);

select * FROM tblMemo;

--5. null 컬럼 조작.(name, memo) > null을 넣는 방법
--  a. null 상수 사용.
--  b. 컬럼 생략.
insert into tblMemo (seq, name, memo, regdate)
            values(seqMemo.nextVal,'홍길동', null, sysdate);

insert into tblMemo (seq, name, regdate)
            values(seqMemo.nextVal,'홍길동', sysdate);

select * FROM tblMemo;

--6. default 조작 > 기본값을 넣는 방법.
--  a. 컬럼 생략
--  b. null 상수
--  c. default 상수.> default
insert into tblMemo (seq, memo, regdate)
            values(seqMemo.nextVal, '메모입니다.', sysdate);

select * FROM tblMemo;

insert into tblMemo (seq, name, memo, regdate)
            values(seqMemo.nextVal,default, '메모입니다.', sysdate); 
-------------------------------------------------------------------------6번까지 중요함.            
--7. 단축 표현
--  a. 컬럼 리스트를 생략할 수 있다.
--  b. 컬럼리스트를 생략하면, 테이블 원본 컬럼 순새도로 값 리스트를 생성해야 한다.
--  c. null 컬럼 생략 불가능 / 명시적으로만 사용가능
--  d. default 컬럼 생략 불가능
insert into tblMemo values(seqMemo.nextval,'아무개','메모',default);
                
select * from tblMemo;                

insert into tblMemo(seq, name, memo, regdate)
                values(seqMemo.nextval,'아무개','메모',default);  
                
insert into tblMemo values(seqMemo.nextval,'아무개',default);                

insert into tblMemo values(seqMemo.nextval,'아무개',default);            

--8.테이블 복사
-- tblMemo 테이블 > 복사 > 새 테이블 생성(tblMemoCopy)
-- 1. 디벨로퍼 툴 사용 -익스포트(csv등등) 후 새로운 테이블에 임포트
-- 2. insert into > insert into tblMemoCopy select * from tblMemo; --sub query
-- 3. insert into > insert into tblMemoCopy select * from tblMemo where name = '홍길동';

create table tblMemoCopy (
    seq number constraint tblMemoCopy_seq_pk primary key,
    name varchar2(30) default '익명',
    memo varchar2(1000),
    regdate date default sysdate not null
);

select * from tblMemoCopy;
delete from tblmemocopy;

insert into tblMemoCopy select * from tblMemo;

--9. 제약사항 제외한 복사.
--tblMemo 테이블 > 복사 > 새 테이블 생성(tblMemoCopy)
--데이터만 복사(O) , 구조도 복사 (O)
--제약사항은 복사가 안된다(***)
--더미 데이터용 > 임시용 + 테스트용
drop table tblMemoCopy;

create table tblMemoCopy
as 
select * from tblMemo
where name = '홍길동';

insert into tblmemocopy values (1, '하하하', '메모',sysdate);