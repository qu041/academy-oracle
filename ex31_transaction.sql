--ex31_transaction.sql

/*
    트랜잭션, Transaction --면접에서 많이 물어봄.(데이터베이스 트랜잭션 처리 /오라클,자바따로)
    - 데이터를 조작하는 업무들의 시간적 단위
    - 1개 이상의 DML을 묶어 놓은 단위
    - ex) 은행
    
    트랜잭션 명령어(DCL > TCL)
    1. commit
        - 현재 트랜잭션의 상태를 실제 DB에 적용
    2. rollback
        - 현재 트랜잭션의 상태를 취소 처리.
    3. savepoint
        -
    



*/
create table tblTrans
as
select name, buseo, jikwi from tblinsa where city = '서울';

select * from tbltrans;

--우리가 하는 행동(SQL Query) > 반드시 시간순으로 기억(*******)

--로그인 직후(접속) > 트랜잭션이 시작됨.
--트랜잭션이 관리하는 명령어(SQL) > insert, update, delete < 오라클 서버에 반영이 안됨 > 현재 접속자 + 메모리상 적용 = 임시 적용
-- 

select * from tbltrans;

commit;

delete from tbltrans where name ='김말숙';

select * from tbltrans;

--김말숙 되살리기
rollback;

delete from tbltrans where name ='김말숙'; --트랜잭션에 추가

select * from tbltrans;

commit;

select * from tblTrans;

insert into tblTrans values ('호호호', '기획부', '사원');

update tbltrans set jikwi = '상무' where name = '홍길동';

delete from tbltrans where name = '박문수';

select * from tblTrans;

commit;

delete from tbltrans where name = '김미나';

select * from tbltrans;

/*
    트랜잭션이 언제 시작해서 ~ 언제 끝나는지?
    
    새로운 트랜잭션이 시작하는 시점
    1. 클라이언트 접속 직후
    2. commit 실행 직후
    3. rollback 실행 직후
    4. DDL 실행 직 후> 자동 commit   (create,alter,drop) 
    현재 트랜잭션이 종료되는 시점
    1. 클라이언트 접속 종료
        a. 정상종료
            - 현재 트랜잭션이 반영이 안된 작업이 남아있으면 > 질문?
            - 현재 트랜잭션이 반영이 모두 완료 > 아무일도 안 일어남.
        b. 비정상종료.
            -rollback
    2. commit 실행 직후
    3. rollback 실행 직후
    4. DDL 실행 직 후> 자동 commit    
*/

delete from tbltrans where name = '이재영';

select * from tbltrans;

commit;

create sequence seqInsa; --자동 커밋 실행

rollback;

select * from tbltrans;
----------------------------------------------------------

--클라이언트 툴 > 자동 커밋 기능(Auto commit)
--SQL Developer > off // 환경설정-데이터베이스-고급-자동커밋 설정
--DBeaver > on

--savepoint
commit;

select * from tblTrans;

insert into tbltrans values('후후후','기획부','사원');

savepoint a;

delete from tbltrans where name = '김인수';

savepoint b;

update tbltrans set jikwi = '이사' where name = '홍길동';

--현재
select * from tblTrans;
rollback to b;

select * from tblTrans;
rollback to a;
select * from tblTrans;
rollback to b; --a로 갔다가 b로 안가짐.