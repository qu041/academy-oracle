-- ex23_union.sql
/*
    관계 대수 연산
    
    1. 셀렉션 > 원하는 행을 추출 > select ..where
    2. 프로젝션 > 원하는 컬럼을 추출 > select column_list
    3. 조인 > 테이블 x 테이블
    4. 합집합(union), 차집합(minus), 교집합(intersect)
    
    합집합(union)
    -테이블 + 테이블
    
    

*/
--합집합(union) --조인과 유니온의 차이는??
select * from tblMen;
select * from tblWomen;

select * from tblMen m full outer join tblWomen w on m.name=w.couple; --조인 (관계성으로 합치기)`
select * from tblWomen;

select * from tblMen union select * from tblWomen; --유니온 (단순 합치기)

select * from tblInsa --스키마가 다르면 안됨! (스키마랑 컬럼 등등 정의 다시 확인하기)
union
select * from tblTodo;

--쇼핑몰 > 구매 이력 --데이터양,속도를 고려하여 기간 및 원하는 분류로 쪼개놓았다가 필요할때 유니온으로 합침.
select * from 구매2025;
select * from 구매2024;
select * from 구매2023;

select * from 구매2025
union
select * from 구매2024
union
select * from 구매2023;

-- 회사  > 게시판 > 부서별 게시판
select * from 영업부게시판;
select * from 총무부게시판;
select * from 개발부게시판;

--사장님 > 모든 게시물
select * from 영업부게시판
union
select * from 총무부게시판
union
select * from 개발부게시판;

--야구선수 > 공격수, 수비수
select * from 공격수;
select * from 수비수;

select 컬럼리스트 from 공격수
union
select 컬럼리스트 from 수비수;

--유니온 테스트 
create table tblAAA (
    name varchar2(30) not null,
    color varchar2(30) not null
    );
    
create table tblBBB (
    name varchar2(30) not null,
    color varchar2(30) not null
    );

insert into tblAAA values ('강아지', '검정');
insert into tblAAA values ('고양이', '노랑');
insert into tblAAA values ('토끼', '갈색');
insert into tblAAA values ('거북이', '녹색');
insert into tblAAA values ('강아지', '회색');

insert into tblBBB values ('강아지', '검정');
insert into tblBBB values ('고양이', '노랑');
insert into tblBBB values ('호랑이', '주황');
insert into tblBBB values ('사자', '회색');
insert into tblBBB values ('고양이', '검정');

commit;    

--union >  수학의집합 > 교집합 중복제거
select * from tblAAA --5개
union
select * from tblBBB; --5개 > 결과 8개 (교집합은 필터링 ㄷㄷ)

--union all > 중복 허용
select * from tblAAA --5개
union all               -- 중복값도 모두 표현
select * from tblBBB; --5개 

--차집합(앞에 둔 집합에만 존재하는 값)
select * from tblAAA --5개
minus               
select * from tblBBB; --5개 
    
select * from tblBBB --5개
minus               
select * from tblAAA; --5개 

--교집합
select * from tblAAA --5개
intersect             
select * from tblBBB; --5개 
