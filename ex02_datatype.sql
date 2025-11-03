--ex02_datatype.sql

/*
    관계형 데이터베이스
    - 변수(X) > SQL은 프로그래밍 언어가 아니다.
    - DB와 대화를 목적으로 하는 언어 > 대화형 언어
    - 자료형(O) >  데이터를 저장하는 규칙 > 테이블 정의할 때 사용 > 컬럼에 사용
    
    ANSI-SQL 자료형
    - 오라클 자료형(p.42)
    
    1. 숫자형
        - 정수/실수
        a. number
            - (유효자리)38자리까지 표현
            - 11234567890123456789012345678901234567890234567890000.....
            - 5~22byte
            - 1x10^130 ~ 9.9999 * 10^125
            - number: 정수 or 실수
            - number(precision) : 전체 자릿수 지정, 정수형만
            - number(precision, scale) : 전체 자릿수, 소수이하 자리수 > 정수형, 실수형
            
            
    2. 문자형 > varchar2
        - 문자 + 문자열
        - char VS nchar > n의 의미
        - char VS varchar > var의 의미
        a. char(속도)
            -고정 자릿수 문자열 > 공간(컬럼)의 크기가 불편
            -char(n): 최대 n자리의 문자열 / n(바이트)!!
                -최소 크기 : 1바이트
                -최대 크기 : 2000바이트
            -데이터 삽입 후 > 남은 공간을 공백으로 채운다.
            -고정 문자열 > 전화번호, 우편번호, 이름
            -손이 좀 감(trim) 써야될 수도
            -
            
        b. nchar
            - n: national > 오라클 인코딩과 상관없이 해당 컬럼을 UTF-16으로 동작
            - nchar(n): 최대 n자리 문자열, n(문자수)
                -최소 크기 : 1문자
                -최대 크기 : 1000문자
            
        c. varchar2 > variable charater(메모리가 줄음)
            -가변 자릿수 문자열 > 공간(컬럼)의 크기가 가변
            -varchar(n): 최대 n자리의 문자열 / n(바이트)!!
                 -최소 크기 : 1바이트
                 -최대 크기 : 4000바이트
            -데이터 삽입 후 > 남은 공간은 버린다.
            -가변 문자열 > 주소, 자기소개
            
        d. nvarchar2
             - n: national > 오라클 인코딩과 상관없이 해당 컬럼을 UTF-16으로 동작
             - nvarchar(n): 최대 n자리 문자열, n(문자수)
                -최소 크기 : 1문자
                -최대 크기 : 2000문자
        e. clob, nclob
            - 대용량 텍스트
            - 참조형에 가까워서 속도가 느림.
            - 최대 128TB
            - 
    
    3. 날짜/시간형
            a. date
                -년월일시분초
            b. timestamp
                -년월일시분초+밀리초+나노초
            c. interval
                -시간
                -틱값 저장용
            

    
    4. 이진 데이터형
        - 비 텍스트 데이터
        - 이미지, 영상, 음악, 실행파일, 압축 파일 등...
        - 잘 사용 안함
        ex) 게시판(첨부파일) > 첨부 파일명 > 문자열 저장
        a. blob (비롭)
            -최대 128TB
            
    결론
    1. 숫자 > number
    2. 문자열 > varchar2
    3. 날짜 > date
    
    
    
*/



/*
    DDL
    
    create table 테이블명 (
        컬럼 선언,
        컬럼 선언,
        컬럼 선언,
    )
*/

-- 오라클 수업: DB Object > 헝가리언 표기법
drop table tblType;

create table tblType (
    --num number
    --num number(3) -- -999 ~ 999
    --num number(4,2) -- -99.99 ~99.99
    --txt char(10) --10바이트 크기의 문자열 / 인코딩(UTF-8) > 영어 1byte 한글 3byte
    --txt varchar2(10)
    --txt1 char(10)
    --txt2 varchar2(10)
    txt nchar(10)
)

select * from tabs; --hr 소유한 테이블 목록
--select * from tblType; --hr 소유한 테이블 목록

-- 데이터 추가하기
-- insert into 테이블명 (컬럼명) values (값);
insert into tblType (num) values (100); --정수 리터럴
insert into tblType (num) values (3.14); --실수 리터럴 //반올림
insert into tblType (num) values (3.99); --실수 리터럴 //반올림
insert into tblType (num) values (123456789012345678901234567890123456789); --정수 리터럴
insert into tblType (num) values (1000); -- 조금이라도 다르면 안들어감.

insert into tblType (txt) values ('ABC'); --문자리터럴
insert into tblType (txt) values ('ABCDEFGHIJ');
--ORA-12899: "HR"."TBLTYPE"."TXT" 열에 대한 값이 너무 큼(실제: 11, 최대값: 10)
insert into tblType (txt) values ('ABCDEFGHIJK');
insert into tblType (txt) values ('홍길동'); --9byte
insert into tblType (txt) values ('홍길동님'); --12byte

insert into tbltype (txt1,txt2) values ('abcde', 'abcde')
--insert into tblType (txt) values ('ABCDEFGHIJK'); -- 내부적인체계가 다름

--insert into tblType (txt) values ('ABCDEFGHIJ');
--insert into tblType (txt) values ('홍길동님');
--insert into tblType (txt) values ('홍길동님가나다라마바사아');
-----데이터 가져오기;
--select * from tblType;








