--ex32_index.sql

/*
    인덱스, Index
    - 검색을 빠른 속도로 하기 위해 사용하는 도구
    
    데이터베이스 데이터 검색
    - 실제 DB(HDD) > 레코드의 순서가 사용자가 예상하는 순서가 아니다.
        > DBMS가 자체적으로 정렬 + 저장(인서트 순서대로 저장안함;;)
    - 어떤 데이터를 검색 > 처음 ~ 끝까지 차례대로 검색 > table full scan
    - 특정 컬럼 선택 > 별도의 테이블에 복사 > 미리 정렬 >> 인덱스
    - 검색 > 인덱스 대상 > 결과 참조 > 실제 테이블
    --색인 만들어서 시간 재기! (훨씬 빠름)
    
    자동으로 인덱스가 걸리는 컬럼
    1. primary key
    2. unique
*/

--name으로 검색 > name 인덱스 > 

select count(*) from tblAddressBook; --2000
select * from tblAddressBook; --2000

create table tblindex
as
select * from tbladdressbook;

insert into tblindex select * from tblindex;

select * from tblindex;
select count(*) from tblindex; --16384000

--시간 확인
set timing on;

--인덱스 없이 검색 > 경과 시간: 00:00:03.409
select count(*) from tblIndex where name = '최민기';

--인덱스 생성
create index idxName
    on tblIndex(name);
    
drop index idxName;   

--인덱스 사용 검색 >  경과 시간: 00:00:00.013
select count(*) from tblIndex where name = '최민기';

select * from table(dbms_xplan.display_cursor(sql_id=>'null', format=>'ALLSTATS LAST'));

select /*+ index(tblIndex idxName) */
    count(*) from tblIndex where name = '최민기';
    
select * from tblinsa where num = 1010;
select * from tblinsa where name = '김종서';

select * from tbladdressbook where seq = 1250;
select * from tbladdressbook where name = '조윤호';

--------------------------------------------------------------------

/*
    인덱스 종류
    1. 고유 인덱스  
        - PK, UQ
        - 색인의 값이 중복 불가능
    
    2. 비고유 인덱스
        - 일반 컬럼
        - 색인의 값이 중복 가능
        
        
    3. 단일 인덱스
        - 컬럼 1개를 대상으로 만드는 인덱스
        -idxhometown,idxjob
    
    4. 복합 인덱스
        - 컬럼 N개를 대상으로 만드는 인덱스
        -idxhometownjob
    5. 함수 기반 인덱스
        - 
            
*/
--경과 시간: 00:00:03.697 인덱스X
select count(*) from tblindex where hometown ='서울';

create index idxHometown on tblindex(hometown);

--경과 시간: 00:00:01.242 인덱스 O
select /*+ index(tblIndex idxhometown) */
    count(*) from tblIndex where hometown = '서울';

--경과 시간: 00:00:15.242
select /*+ index(tblIndex idxhometown) */
    count(*) from tblIndex where hometown = '서울' and job = '학생';
    
create index idxJob on tblindex(job);
--경과 시간: 00:00:01.762
select /*+ index_combine(tblIndex idxhometown idxJob) */
    count(*) from tblIndex where hometown = '서울' and job = '학생';

create index idxHometownJob on tblindex(hometown,job);
--경과 시간: 00:00:00.263
select /*+ index(tblIndex idxhometownJob) */
    count(*) from tblIndex where hometown = '서울' and job = '학생';
    
-- 함수 기반 인덱스
--경과 시간: 00:00:05.520
select 
    count(*) from tblIndex where substr(email, instr(email,'@')) = '@naver.com';
    
create index idxEmail on tblIndex(substr(email, instr(email,'@'))); 
--경과 시간: 00:00:00.615
select /*+ index(tblindex idxemail) */
    count(*) from tblIndex where substr(email, instr(email,'@')) = '@naver.com';

/*
   인덱스를 사용해야 하는 상황
    1. 테이블에 레코드가 많을 때
    2. where절에서 사용하는 횟수가 많은 컬럼에 적용(*****)
    3. 인덱스 손익분기점 > 검색 결과가 원본 테이블의 10~15% 이하인 경우 가치가 있다고 판단)
    4. null을 포함한 컬럼 > 인덱스에는 null 제외
   
   인덱스를 사용하지 말아야 하는 상황
    1. 테이블에 레코드가 적을 때(풀 스캔과 차이가 거의 없음)
    2. 인덱스 손익분기점 > 검색 결과가 원본 테이블의 15% 이상인 경우 가치가 없다고 판단)
    3. 해당 테이블이 삽입, 수정, 삭제가 빈번할 경우(*******) / 모든 판단이 애매함 현장에서 경험으로...
    
    프로젝트 맨 마지막 > 부하가 걸리는 작업 선별 > 조인이 들어가면 부하가 많이 걸림  시간 찍어보기 set timing on; f5 --조인시 외래키에 인덱스를 걸면됨.
*/ 
