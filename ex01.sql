-- ex01.sql

--(단일라인 주석) 21c - aws에 올리기 힘듬.18c,12c,11g)

/*
다중라인 주석 / 자바랑 똑같음.
*/
/*
--다운로드--
1. Oracle Database Server
	Version - 18c XE
	-데이터베이스

2. SQL Developer
	-데이터베이스 클라이언트 도구
	-Windows 64-bit with JDK 17 included
	
3. eXERD
	-모델링 도구
	-선생님 파일 다운로드
*/

/*
    자바 응용 프로그램 > 목적? > 데이터 관리 (대부분의 프로그램들)
    1. 파일 시스템(입출력)
    2. 관계형 데이터베이스(Relational Database, RDB) > 종착점.
            - 데이터 > 표 저장(ex 스프레드 시트)            
            - 자바로 치면 객체 - 멤버변수
            - 헤더 -> 스키마..?
    3. 관계형 데이터베이스 시스템(Relational Database management System, RDBMS)
    
    -DB, RDB, DBMS, RDBMS > 오라클(정확히는 RDBMS) , MySQL, Amazon Aurora,MariaDB
    -자바,오라클 궁합이 잘맞음 (오라클 -유료버젼) (MySQL : 무료버젼_유튜브 등)
     
     UI없이 동작하는 프로그램
     - 윈도우즈 > 서비스
     - 리눅스 > 데몬(deamon)
     
     오라클 제품 버젼
     - Oracle 1.0 ~ 11g, 12c, 18c, 21c...
     오라클 제품 종류
     - Oracle Enterprise > 상업용 > 라이센스 유료
     - Oracle Exprss Edition(XE) > 개인용, 소형기업 > 라이센스 완전무료
     
     
     오라클 설치
     - setup.exe 실행
     - java1234
     - 설치완료
     오라클 동작 확인법
     1. 작업 관리자 > 서비스
        - OracleServiceXE > 오라클(***)
        - OracleOraDB18Home1TNSListener > 클라이언트 접속 서비스
        
    2. Win+R -> services.msc - 서비스 창.
    
    3. 터미널 -> cmd -> net start
                     -> net stop 서비스명
                     - net stop OracleServiceXE (중지)
                     - net start OracleServiceXE (시작)
    
    
    관리자계정
    -SYS, SYSTEM, PDB1ADMIN
   
    오라클 서버 접속하기
     - 준비물 > 클라이언트 프로그램
        -SQL Developer
        -SQL*Plus > 콘솔 프로그램 > cmd >sqlplus
                        -사용자명 입력:system (대소문자 상관x)
                        -비밀번호 : java1234
                    -접속 해제 > exit ,disconnect(disconn) <-> connect(conn)
                    -터미널 > sqlplus
                        -사용자명: sys (x)
                        - pw : java1234
                        
                        -C:\Users\user>sqlplus / as sysdba
                        
                        C:\app\user\product\18.0.0\dbhomeXE\network\admin 
                        포트번호 1521로 통일.
                        실행부분 드래그후 CTRL + 엔터
                        
        계정 생성하기(일반 사용자)
        -create user 유저명 identified by 비밀번호;
        
        계정 삭제하기
        - drop user 유저명;
        
        계정(= 스키마)
        - 모든 자원(테이블, 기타등등)은 계정에 종속 된다.
        
        학습용 계정
        - scott(tiger), hr(hr) 계정 두개
        -
            
*/
ALTER SESSION SET "_oracle_script"=true; -- c##hong으로 안쓰게 해줌
create user hong IDENTIFIED BY java1234;

GRANT CREATE session to hong; --로그인 권한 주기.

show user; --hr 로그인 확인 스키마에서 알아서 권한 등등 다줌

select * from tabs; 
/*
COUNTRIES
REGIONS
LOCATIONS
DEPARTMENTS
JOBS
EMPLOYEES
JOB_HISTORY
*/

/*

    관계형 데이터베이스 시스템과의 대화
    - SQL 사용
    
    SQL, Structured Query Language
    - 구조화된 질의 언어
    
    
    SQL 사용 계층
    1. 데이터베이스 관리자, DBA
        -SQL의 모든것
    2. 데이터베이스 개발자
        -SQL의 모든것
    ---------------------------------------
    3. 응용 프로그램 개발자(= 자바 개발자)
        -모든 것  or 일부 내용만(도구로서의 사용)
        
        
      SQL
      - 관계형 데이터베이스 조작 언어
      
      1. SQL과 RDBMS는 서로 독립적으로 생성/관리된다.
            -모든 데이터베이스에서 공통으로 사용하기 위해 만든 언어
            -오라클이라는 회사에서 자신의 DB를 조작하기 위해서 SQL 도입(사용)
            
      2. 표준 SQL, ANSI-SQL
            -모든 DBMS에서 적용 가능한 SQL
        
      3. 제조사별(DBMS) SQL
            -특정 DB에서 적용 가능한 SQL
            -확장된 문법
            -Oracle > PL/SQL
            -MS-SQL > T-SQL
            
      오라클 = ANSI-SQL + PL/SQL
      수업중 진도 = ANSI-SQL(60%) + PL/SQL(30%) + DB 설계(10%)
      
      ANSI-SQL
      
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
        
      2. DML
        -Data Manipulation Language
        -데이터 조작어
        -데이터를 추가/수정/삭제/조회하는 명령어
        -CRUD
        -사용 빈도가 가장 높음
        a. select : 조회(읽기) > R *******
        b. insert : 추가 > C
        c. update : 수정 > U
        d. delete : 삭제 > D
        
        -데이터베이스 관리자
        -데이터베이스 개발자
        -프로그래머(******************)
        
      3. DCL (수업 비중이 제일 낮음)
        -Data Control Language
        -데이터 제어어
        -계정 관리, 보안 관리, 트랜잭션 처리 등...
        a. commit
        b. rollback
        c. grant
        d. revoke
        
      4. DQL
        -Data Query Language
        -DML 중 select문을 따로 부르는 표현
        
      5. TCL
        -TranSaction Control Language
        -DCL 중 commit/rollback문을 따로 부르는 표현
        
    오라클 인코딩
    - 1.0 ~ 8 : EUC-KR
    - 9i ~ 현재 : UTF-8
    
    SQL > 대소문자를 구분하지 않는다.
    - 키워드(파란색): 대문자
    - 식별자(검은색): 소문자

*/

select sysdate from dual;
select sysdate FROM dual;
