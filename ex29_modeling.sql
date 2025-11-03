-- ex29_modeling.sql

/*
    데이터베이스 설계
    1. 요구사항 수집 및 분석
    2. 개념 데이터 모델링
    3. 논리 데이터 모델링
    4. 물리 데이터 모델링
    5. 정규화
    6. 데이터베이스 구축
    7. +a -- 프로젝트에서 하는 범위

    
    데이터 모델링
    - 요구 분석 기반 > 수집된 데이터 > 분석 > 저장 구조 > 도식화 > 산출물(ERD)
    - 데이터를 저장하기 위한 데이터 구조를 설계하는 작업.
    - ERD 만드는 작업.
    1. 개념 > 간단한 표현의 설계도 > 테이블명 + 컬럼명 + 관계 정도만 기술 --여기까지....
    2. 논리 > 관계형 데이터베이스 기본 설정 > 컬럼(자료형, 길이) + 도메인 + 키...
    3. 물리 > 물리적 식별자 + 실제 RDBMS에 맞는 세부 설정
    
    Relation        > 관계 > 테이블
    Relational      > 관계 > 테이블 간의 관계를 중요시 하는 데이터베이스
    Relationship    > 관계 > 테이블간의 관계
    
    1. ERD, Entity Relationship Diagram
    - 엔티티(테이블)간의 관계를 표현한 그림.
    - 데이터베이스 모델링 기법 중 하나
    - 손, 오피스, 전문툴(eXERD, ER-Win, 온라인 툴, ERD Cloud, dbdiagram.io)
    
    2. Entity, 엔티티
    - 다른 Entity와 분류(구분) 될 수 있고
      다른 Entity에 대해 정해진 관계를 맺을 수 있는 데이터 단위
    - 엔티티 = 릴레이션 = 테이블
                (튜플)  (레코드,행) = 인스턴스,객체 
        a. 학생 정보 관리
            - 정보 수집: 아이디, 학생명, 나이, 주소, 연락처 등..
            - 학생(아이디, 학생명, 나이, 주소, 연락처) 자바 > 맴버객체, 프로퍼티
        
        b. 강의실 정보 관리
            - 정보 수집: 강의실명, 크기, 인원, 용도 등...
            - 강의실(강의실명, 크기, 인원, 용도)
            
     3. Attribute, 특성
    - 엔티티를 구성하는 요소
    - 특성의 집합 = 엔티티
    - 컬럼
    
    4. Relationship
    - 엔티티와 엔티티간의 관계
    - 하나의 엔티티내의 속성과 또 다른 엔티티내의 속성간의 관계
    - 테이블.컬럼(PK) = 테이블.컬럼(FK)
    
    EDR > Entity, Attribute, Relationship 등 그리는 방법
    -피터첸 or IE
    피터첸
    
    1. Entity
    - 사각형
    - 이름을 작성
    - 엔티티명은 유일하게 작성
    
    2. Attribute
    - 원
    - 엔티티와 선으로 연결
    
    3. Relationship
    - 엔티티와 엔티티의 관계
    - 마름모
    
    관계 차수
    - IE(새발 표기법)
    1. 1:1
    2. 1:N
    3. N:N
    
    -----------------------------------------------------------------
    [비디오 대여점] > 모델링 산출물
    1. ERD(개념 모델링)
    2. 논리 다이어그램
    3. 물리 다이어그램
    
    1. draw.io > 개념 모델링, 엔티티(사각형), 속성(원형), 관계(마름모)
    
    2. eXERD > 논리 모델링 > 엔티티(속성) + 관계(***) + 도메인(예시 및 설명부분)
    
    3. eXERD > 물리 모델링 > 나머지 작업들(식별자, 자료형, 길이, 제약 등)
    
    
    ------------------------------------------------------------------
    
    모델링 작업 > ERD > 올바르게 작성? > 검증? > 정규화 > 안정성이 높아지고, 작업하기 편한 ERD가 됨.
    
    정규화, Normalization
    - 자료의 손실이나, 불필요한 정보를 없애고, 데이터의 일관성을 유지하며,
    데이터의 종속성을 최소화하기 위해 ERD를 수정하는 작업.
    - 우리가 만든 ERD > 비정형 상태, 비정규화 상태 > 정규화 상태
    - 제 1정규화 > 제 2정규화 > 제 3정규화 [ > 제 4정규화 > 제 5정규화]
    
    관계형 데이터베이스 시스템이 지향하는 데이터베이스 상태
    
    1. 최대한 null을 가지지 않는다.
    2. 중복값을 가지지 않는다.
    3. 원자값을 가진다.
    
    정규화 목적
    1. null 최대한 제거
    2. 중복값 제거
    3. 복합값 제거(하나, 둘, 셋)
    4. 자료의 삽입 이상, 갱신 이상, 삭제 이상 현상 제거
    
    함수 종속
    - 하나의 테이블내에서 컬럼끼리의 관계 표현
    - 정규화는 '부분 함수 종속'이나 '이행 함수 종속'을 제거하고,
      모든 컬럼의 관계를 '완성 함수 종속'으로 만드는 작업이다.
      
      1. 부분 함수 종속
      2. 이행 함수 종속
      3. 완전 함수 종속
      
      정규화
      - 1NF, 2NF, 3NF(Normal Form)
      
      제 1 정규화, 1NF
      - 모든 컬럼은 원자값을 가진다.
      - 여러개로 분리 가능한 값을 1개의 컬럼안에 넣지 말 것!!! (예시: '자바,오라클,JDBC,HTML..')
      - 1개 테이블 > (정규화) > 2개 이상의 테이블
      
      제 2 정규화, 2NF
      - 기본 키가 아닌 모든 컬럼은 기본키에 완전 함수 종속이어야 한다.
      - 부분 함수 종속 발견!! > 부분 함수 종속 배제!! > 테이블 분리
      - 복합키를 가지는 테이블에서만 발견된다. 
      - 복합키: 여러개의 컬럼을 연결해서 primary key를 만듬
            완전 함수 종속 - 두개의 컬럼 모두 만족함.
            부분 함수 종속 - 두개의 컬럼 중 하나만 만족함.
      - 1개 테이블 > (정규화) > 2개 이상의 테이블
      
      제 3 정규화, 3NF
      - 기본 키가 아닌 모든 컬럼은 기본키에 완전 함수 종속이어야 한다.
      - 이행 함수 종속 발견!! > 이행 함수 종속 배제!!
      - 컬럼이 PK에 종속된게 아니라 다른 컬럼에 종속되는 현상 > 이행 함수 종속
      - 1개 테이블 > (정규화) > 2개 이상의 테이블
      
     역정규화
     - 정규화 된 결과를 다시 원래대로 되돌리는 작업.
     - 현실적인 이유 때문에 운영 중에 발생 (비용 감당 등...)
     
     복합키(composite key)
              
      
                     
*/

-- 학생, 과목, 수강
create table tblStudent (
    seq number primary key,
    name varchar2(100) not null
);

create table tblSubject (
    seq number primary key,
    name varchar2(100) not null
);

create table tblRegistration (
    student_seq number not null, --컬럼 수준에는 복합키 생성 불가능
    subject_seq number not null,
    score number not null,
    constraint tblregistration_pk primary key(student_seq, subject_seq),
    constraint tblregistration_student_fk 
        foreign key(student_seq) references tblStudent(seq),
    constraint tblregistration_subject_fk 
        foreign key(subject_seq) references tblSubject(seq) 
);

insert into tblStudent values (1, '홍길동');
insert into tblStudent values (2, '강아지');
insert into tblStudent values (3, '고양이');

insert into tblSubject values (1, '자바');
insert into tblSubject values (2, '오라클');
insert into tblSubject values (3, '스프링');


insert into tblRegistration values (1, 1, 0);
insert into tblRegistration values (1, 2, 0);
insert into tblRegistration values (1, 3, 0);
insert into tblRegistration values (2, 1, 0);
insert into tblRegistration values (2, 2, 0);
insert into tblRegistration values (3, 2, 0);
insert into tblRegistration values (3, 3, 0);


select * from tblRegistration;

-- 홍길동 + 자바 > 점수?

select seq from tblStudent where name = '홍길동';
select seq from tblSubject where name = '자바';

select * from tblRegistration
    where student_seq = (select seq from tblStudent where name = '홍길동')
        and subject_seq = (select seq from tblSubject where name = '자바');

select * from tblStudent st
    inner join tblRegistration r
        on st.seq = r.student_seq
            inner join tblSubject su
                on su.seq = r.subject_seq;
                
create table tblExtra (
    seq number primary key,
    student_seq number, --references tblregistration(student_seq),
    subject_seq number, --references tblregistration(subject_seq),
    regdate DATE,
    
    constraint tblextra_fk foreign key(student_seq, subject_seq)
        references tblregistration(student_seq, subject_seq)
);

insert into tblextra values(1, 1, 1, sysdate + 1);
insert into tblextra values(2, 1, 2, sysdate + 2);

--어떤 학생, 어떤 과목 > 보충수업?
select st.name, su.name, e.regdate from tblStudent st
    inner join tblRegistration r
        on st.seq = r.student_seq
            inner join tblSubject su
                on su.seq = r.subject_seq
                    inner join tblExtra e
                        on r.student_seq = e.student_seq
                            and r.subject_seq = e.subject_seq;
                            
                            
/*
    세미세미 프로젝트
    1. 사이트 분석 1~2시간 (너무 오래하면 안됨)
    2. 엔티티 추출(+속성) 
    3. 개념 모델링> 엔티티 구체화 + 관계형성
    4. 논리 다이어그램(************) >> 1일차 논리 진입하고 끝내야됨
    5. 물리 다이어그램 >>1일차 여기까지 하면 이상적인
    --------------------------------------------------
    6.DDL(테이블, 뷰)
    7.DML(데이터 + insert)
    --------------------------------------------------
    8.검증을 위한 질문 코드 짜기. 질문은 선생님이
    

*/

