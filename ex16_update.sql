--ex16_update.sql
/*
    update 문
    -DML
    -원하는 행의 원하는 컬럼값을 수정하는 명령어
    
    update 테이블명 set 컬럼명=값, 컬럼명=값[, 컬럼명=값] *N [where 절]
    

*/
-- 트랜잭션 처리(작업전에 롤백처리가능)*******
commit; --git도 있음.
rollback;

select * from tblcountry;

--대한민국: 서울 > 세종
update tblcountry set capital='세종'; -- 이렇게하면 컬럼값 다바뀜.

update tblcountry set capital='세종' where name = '대한민국'; --PK컬럼을 where절에 적는게 좋음

update tblcountry set
            capital ='제주',
            population = 5000,
            area =20
                where name ='대한민국';
                
-- AS > 인구수 10% 증가

--대한민국 5000
update tblCountry set
        population = population * 1.1
        where continent = 'AS';
        
select * from tblcountry;        




select * from tblCountry;
