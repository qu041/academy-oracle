-- ex14_sequence

/*
    시퀀스, Sequence
    - DB Object(계정, 테이블, 제약사항, 시퀀스 등..)
    - DDL 사용
    - 오라클 전용 객체
    - 일련 번호를 생성하는 객체(***)
    - 주로 식별자를 만드는데 사용한다.
    
    시퀀스 객체 생성하기
    - create sequence 시퀀스명;
    
    시퀀스 객체 삭제하기
    - drop sequence 시퀀스명;
    
    시퀀스 객체 사용하기
    - 시퀀스명.nextVal > 호출 시 일련 번호 반환 (pop())
    - 시퀀스명.currVal > 마지막에 가져온 숫자 (peek())

*/

create sequence seqNum;

select seqNum.nextVal
from dual;

select * from tblMemo;

create sequence seqMemo;
drop sequence seqMemo;
create sequence seqMemo
                start with 5;

insert into tblMemo (seq, name, memo, regdate)
    values(seqMemo.nextVal, '홍길동','메모', sysdate);
    
delete from tblMemo;

--쇼핑몰 > 상품번호 > ABC001, BDF785, D934BD32

select 'ABC' || seqNum.nextVal from dual;
select 'ABC' || lpad(seqNum.nextVal,5,'0') from dual;

select seqNum.nextVal || ':' || seqMemo.nextVal from dual;

--로그인을 한 직후 최소 한번 이상 nextVal을 호출해야지만 currVal를 쓸 수 있다.
select seqNum.currVal from dual;

/*
    시퀀스 객체 생성하기
    1. create sequence 시퀀스명;
    
    2. create sequence 시퀀스명 increment by n --증감치 설정
                                start with n --시작값 설정
                                maxvalue n  --최댓값 설정
                                minvalue n  --최솟값 설정(음수 사용시)
                                cycle       --순환 유무,maxvalue 필수
                                cache n;    --임시저장
                                
*/
drop sequence seqTest; 
 
create sequence seqTest
                --increment by 10;
                --start with 10;
                --maxvalue 10
                --cycle
                cache 20;
                
                
                
select seqTest.nextVal from dual; --5 

-- win+ r service.msc

show user;


    