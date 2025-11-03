--ex13_ddl.sql

/*
    -----------------------------
    수업
    1. 초반 DML (ex01 ~ ex12) 7월 14일~7월 17일
    2. DDL > 테이블(구조) 7월 17일~
    3. 후반 DML
    ------------------------------ ANSI-SQL p.29
    4. 데이터 설계(모델링)
    5. 간단한 프로젝트(팀 프로젝트): 1일
    ------------------------------
    6. PL/SQL
    ------------------------------PL/SQL
    7. DB 프로젝트(팀 프로젝트): 2주


*/

/*
        
        1. DDL
        - Data Definition Language
        - 데이터 정의어(선언) ex)자바 - 클래스선언, 메서드선언
        - 구조를 생성/관리하는 명령어
        - 데이터베이스 객체(테이블, 뷰, 사용자, 인덱스 등)를
            생성/수정/삭제하는 명령어
        a.create: 생성
        b.drop: 삭제
        c.alter: 수정
            -데이터베이스 관리자
            -데이터베이스 개발자
            -프로그래머(일부)
            
        테이블 생성하기 > 테이블 구조(스키마) > 컬럼 정의하기
            > 컬럼의 이름, 자료형, 제약사항 정의
       
       create로 생성하는 모든것 > 데이터베이스 오브젝트     
              --user,...      
        create table 테이블명 (
            컬럼 정의,
            컬럼명 자료형(길이) null 제약사항(***)
        );
        
        제약사항, Constraint --책 14장 내용
        - 데이터베이스 무결성을 보장하기 위한 장치
        - 해당 컬럼에 들어갈 데이터(값)에 대한 조건(***)
            1. 조건을 만족하면 > 저장
            2. 조건 불만족하면 > 에러 발생
            
       1. NOT NULL
            - 해당 컬럼이 반드시 값을 가져야 한다.
            - 해당 컬럼에 값이 없으면 에러 발생.
            - 필수값 설정.(Required)
            
       2. PRIMARY KEY
            -기본키
            -테이블의 행을 구분하기 위한 제약 사항
            -유일하다(UNIQUE) + 필수(NOT NULL)
            
            
       3. FOREIGN KEY
            -다음에
       
       4. UNIQUE
            -primary key 의 조건 중 하나
            -유일하다. 레코드간의 중복값을 가질 수 없다.
            -null은 가질 수 있다. > 식별자가 될 수 없다.
            ex) 초등학교 학급
                - 학생(번호pk,  이름nn, 직책unique)
                    1.홍길동,반장
                    2.아무개, null
                    3.하하하, 부반장
                    4.강아지, null
       
       5. CHECK
            -사용자 정의형 / 일당백 ㄷㄷ
            -where절 조건> 컬럼의 제약사항으로 적용.
            
       
       [6. DEFAULT]
            -기본값 설정
            -insert/update 작업 시 > 컬럼에 값을 안넣으면 null 대신에
                                     미리 설정한 값을 대입.
        
               
*/

--메모 테이블
create table tblMemo (
        --컬럼명 자료형(길이) null 제약사항
    seq number(3) null,
    name varchar2(30) null,
    memo varchar2(1000) null,
    regdate date null --null > 자동
        
        
); 


select * from tblmemo;

--insert into tblMemo (seq, name, memo, regdate) values (1,'홍길동','메모입니다.',to_char('2025-07-17 15:33:40', 'yyyy-mm-dd hh24:mi:ss');

insert into tblMemo (seq, name, memo, regdate) values (1,'홍길동','메모입니다.',sysdate);

insert into tblMemo (seq, name, memo, regdate) values (2,'아무개','테스트입니다.',sysdate);

insert into tblMemo (seq, name, memo, regdate) values (3,'홍길동','테스트입니다.3',null);

insert into tblMemo (seq, name, memo, regdate) values (4,'홍길동',null,null);

--메모 테이블
drop table tblMemo;

create table tblMemo (
    seq number(3) not null,         --메모번호(NN)
    name varchar2(30) null,         --작성자
    memo varchar2(1000) not null,   --메모(NN)
    regdate date null               --작성날짜
);

desc tblMemo;

insert into tblMemo (seq, name, memo, regdate) 
        values (1, '홍길동', '메모입니다.', sysdate);

-- SQL 오류: ORA-01400: NULL을 ("HR"."TBLMEMO"."MEMO") 안에 삽입할 수 없습니다
insert into tblMemo (seq, name, memo, regdate) 
        values (2, '홍길동', null, sysdate);

insert into tblMemo (seq, name, memo, regdate) 
        values (2, '홍길동', '', sysdate); --빈문자열도 null로 취급한다.

--메모 테이블
drop table tblMemo;

--ORA-02260: 테이블에는 하나의 기본 키만 가질 수 있습니다.
create table tblMemo (
    seq number(3) PRIMARY KEY,         --메모번호(PK)
    name varchar2(30) null,         --작성자
    memo varchar2(1000) not null,   --메모(NN)
    regdate date null               --작성날짜
);

insert into tblMemo (seq, name, memo, regdate) 
        values (1, '홍길동', '메모입니다.', sysdate);
--ORA-00001: 무결성 제약 조건(HR.SYS_C007402)에 위배됩니다
--UNIQUE constraint violated
insert into tblMemo (seq, name, memo, regdate) 
        values (1, '아무개', '메모입니다.', sysdate);
        
insert into tblMemo (seq, name, memo, regdate) 
        values (2, '홍길동', '메모입니다.', sysdate);        

--SQL 오류: ORA-01400: NULL을 ("HR"."TBLMEMO"."SEQ") 안에 삽입할 수 없습니다
insert into tblMemo (seq, name, memo, regdate) 
        values (null, '홍길동', '메모입니다.', sysdate);
        
        
--메모 테이블
drop table tblMemo;


create table tblMemo (
    seq number(3) primary key,         --메모번호(PK)
    name varchar2(30) unique,         --작성자(uq)
    memo varchar2(1000) not null,   --메모(NN)
    regdate date null               --작성날짜
); 

insert into tblMemo (seq, name, memo, regdate) 
        values (1, '홍길동', '메모입니다.', sysdate);
        
insert into tblMemo (seq, name, memo, regdate) 
        values (2, '아무개', '메모입니다.', sysdate);
--ORA-00001: 무결성 제약 조건(HR.SYS_C007405)에 위배됩니다        
insert into tblMemo (seq, name, memo, regdate) 
        values (3, '홍길동', '메모입니다.', sysdate);

        
--메모 테이블
drop table tblMemo;


create table tblMemo (
    seq number(3) primary key,         --메모번호(PK)
    name varchar2(30),         --작성자(uq)
    memo varchar2(1000) not null,   --메모(NN)
    regdate date null,               --작성날짜
    
    
    --중요도 1(중요) 2(보통) 3(안중요)
    --where priority >= 1 and priority <= 3
    -- priority number(1) check (priority >= 1 and priority <= 3)
    priority number(1) check (priority between 1 and 3),
    
    --카테고리(할일, 공부, 약속)
    --category varchar2(10) check (category = '할일' or category = '공부' or category = '약속')
    category varchar2(10) check (category in ('할일','공부','약속'))
);        

insert into tblMemo (seq, name, memo, regdate, priority, category) 
        values (1, '홍길동', '메모입니다.', sysdate,1,'할일');

insert into tblMemo (seq, name, memo, regdate, priority, category) 
        values (2, '홍길동', '메모입니다.', sysdate,2,'약속');
        
--ORA-02290: 체크 제약조건(HR.SYS_C007412)이 위배되었습니다        
insert into tblMemo (seq, name, memo, regdate, priority, category) 
        values (3, '홍길동', '메모입니다.', sysdate,5,'약속');
--ORA-02290: 체크 제약조건(HR.SYS_C007413)이 위배되었습니다        
insert into tblMemo (seq, name, memo, regdate, priority, category) 
        values (3, '홍길동', '메모입니다.', sysdate,3,'여행');  
        
        
--메모 테이블
drop table tblMemo;


create table tblMemo (
    seq number(3) primary key,        --메모번호(PK)
    name varchar2(30) default '익명',           --작성자(uq)
    memo varchar2(1000) not null,     --메모(NN)
    regdate date default sysdate                 --작성날짜
);         

insert into tblMemo (seq, name, memo, regdate) 
        values (1, '홍길동', '메모입니다.', sysdate);
        
insert into tblMemo (seq, name, memo, regdate) 
        values (2, '홍길동', '메모입니다.', null);

insert into tblMemo (seq, name, memo) -- regdate > default 동작방법
        values (3, '홍길동', '메모입니다.');
        
insert into tblMemo (seq, memo) 
        values (4, '메모입니다.'); 
        
select * from tblMemo;


/*
    제약 사항 만드는 방법
    
    1. 컬럼 수준에서 만드는 방법(반드시 붙여야 오류잡을수 있음)
        -아까 수업했던 방식
        -컬럼을 선언할 때 제약 사항도 같이 선언하는 방법
    
    2. 테이블 수준에서 만드는 방법
        -컬럼 선언과 제약 사항 선언을 분리해서 선언하는 방법
        -코드 관리가 수월해짐.
    
    3. 외부에서 만드는 방법
        -테이블 수정 명령어 > alter table

*/

--메모 테이블
drop table tblMemo;


create table tblMemo (
    seq number(3) constraint tblmemo_seq_pk primary key,        --메모번호(PK)
    name varchar2(30) default '익명',           --작성자(uq)
    memo varchar2(1000) not null,     --메모(NN)
    regdate date default sysdate                 --작성날짜
);         

insert into tblMemo (seq, name, memo, regdate) 
        values (1, '홍길동', '메모입니다.', sysdate);

--ORA-00001: 무결성 제약 조건(HR.TBLMEMO_SEQ_PK)에 위배됩니다      
insert into tblMemo (seq, name, memo, regdate) 
        values (1, '홍길동', '메모입니다.', sysdate);
        
        
--메모 테이블
drop table tblMemo;


create table tblMemo (
    seq number(3),        --메모번호(PK)
    name varchar2(30),           --작성자(uq)
    memo varchar2(1000) not null,     --메모(NN), not null은 컬럼수준에서만 가능!!
    regdate date,               --작성날짜
    --테이블 수준에서 제약사항 만들기!
    constraint tblmemo_seq_pk primary key(seq),
    constraint tblmemo_name_uq unique(name),
    constraint tblmemo_memo_ck check(length(memo) >= 10)

);         
        
        