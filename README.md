📄 DB 테이블 생성

```
-- 사원 관련
emp
CREATE TABLE emp(
   eidx number(5) primary key, -- 사원번호
   id VARCHAR2(100) UNIQUE, -- 아이디
   pw VARCHAR2(100), -- 비밀번호
   name VARCHAR2(50), -- 이름
   grade VARCHAR2(50), -- 직급
   tel VARCHAR2(100) UNIQUE, -- 전화번호
   addr VARCHAR2(100), -- 주소
   role VARCHAR2(50), -- 직책
   deptno NUMBER(5), -- 부서번호
   email VARCHAR2(100), -- 이메일
   myphoto VARCHAR2(100), -- 프로필 사진
   myself VARCHAR2(3000), -- 자기소개
   estatus VARCHAR2(50) -- 대기/승인 상태
)
1. 최초 회원 가입 후 - 관리자 부여(무조건 테이블 드롭 시 한번 수행)
UPDATE emp SET estatus='승인', role ='1' WHERE id = '최초 회원 가입한 아이디';

dept
CREATE TABLE dept(
   deptno number(5), -- 부서번호
   dname varchar2(50) -- 부서 이름
)
INSERT INTO dept VALUES(0, '부서없음');
INSERT INTO dept VALUES(1, '인사');
INSERT INTO dept VALUES(2, '회계');
INSERT INTO dept VALUES(3, '재무');
INSERT INTO dept VALUES(4, '영업');

-- 게시판 
board_comment -- 댓글
create table board_comment(
    commidx number(5) primary key, -- 댓글번호
    bridx number(5), -- 게시글 번호
    content varchar2(3000), --  댓글 내용
    writer varchar2(100), -- 작성자
    writedate date, -- 작성일
    ref number(5), -- 
    lev number(5), -- 
    step number(5) -- 순번
)
board_reply -- 게시글
CREATE TABLE board_reply(
   bnum number(5), -- 게시판 번호
   bridx number(5) primary key, -- 게시글 번호
   title varchar2(100), -- 게시글 제목
   content varchar2(3000), -- 게시글 내용
   writer varchar2(100), -- 게시글 작성자
   writedate date -- 게시글 작성일
   readnum number(5), -- 조회 수
   fname varchar2(100) -- 파일 이름
)
board -- 게시판
CREATE TABLE board(
   bnum number(5) primary key, -- 게시판 번호
   bname varchar2(50) -- 게시판 이름
)
INSERT INTO board VALUES(1, '자유');
INSERT INTO board VALUES(2, '공지사항');
INSERT INTO board VALUES(3, '자료실');
INSERT INTO board VALUES(4, '결재요청');

-- 메일
mail
create table mail(
   mail_idx number(5) primary key, -- 메일 번호
   receiverno number(5), -- 받은 사람 사원번호(eidx)
   mtitle varchar2(100), -- 메일 제목
   mcontent varchar2(3000), -- 메일 내용
   senderno number(5), -- 보낸 사람 사원번호(eidx)
   mwritedate date, -- 메일 작성일
   mfname varchar2(100), --메일 첨부 파일
   receiver_delete varchar2(50), -- 받은 메일 삭제 상태
   sender_delete varchar2(50), -- 보낸 메일 삭제 상태
   mstatus varchar2(50)
)
-- 근태
worktime
create table worktime(
    eidx number(5), -- 사원번호
    intime date, -- 출근 시간
    outtime date, -- 퇴근 시간
    constraint worktime_fk foreign key(eidx) references emp (eidx) on delete cascade -- 외래키 제약
    )
-- 결재 
pay -- 결재 테이블
create table pay(
   pidx number(5) primary key, -- bridx 참조
   rqnum number(5), -- 결재 요청자
   rpnum number(5), -- 결재 승인자
   pstatus varchar2(50), -- 결재 상태
   pdate date,
  rnum number(5) -- 보고서 번호
)
vacation -- 휴가 신청서
create table vacation(
 rnum number(5), -- 보고서 번호
 bnum number(5), -- 게시판 번호
 bridx number(5), -- 게시글 번호
 eidx number(5), -- 사원 번호
 writedate date, -- 휴가 신청서 작성일
 title varchar2(100), -- 제목
 type varchar2(50), -- 휴가 종류(ex. 연차/경조사 etc..)
 stadate date, -- 휴가 시작일
 enddate date, -- 휴가 종료일
 content varchar2(3000) -- 내용
)
draftproposal -- 기안 품의서
create table draftproposal(
 rnum number(5), -- 보고서 번호
 bnum number(5), -- 게시판 번호
 bridx number(5), -- 게시글 번호
 eidx number(5), -- 사원 번호
 writedate date, -- 기안 품의서 작성일
 title varchar2(100), -- 제목
 content varchar2(3000) -- 내용
)
expenses
create table expenses(
 rnum number(5), -- 보고서 번호
 bnum number(5), -- 게시판 번호
 bridx number(5), -- 게시글 번호
 eidx number(5), -- 사원 번호
 writedate date, -- 지출 결의서 작성일
 title varchar2(100), -- 제목
 item varchar2(100), -- 구매 품목
 price varchar2(100), -- 구매 품목 가격
 content varchar2(3000) -- 내용
)
report
create table report(
   rnum number(5), -- 보고서 번호
   rname varchar2(50) -- 보고서 이름
)
INSERT INTO report VALUES(1, '휴가신청서');
INSERT INTO report VALUES(2, '기안품의서');
INSERT INTO report VALUES(3, '지출결의서');
calendar -- 달력 테이블
create table calendar(
   cidx number(5),
   eidx number(5), -- 사원번호
   cdate date, -- 할일 날짜
   ctitle varchar2(50), -- 할일 제목
   bcontent varchar2(50) -- 할일 내용
)
-- 채팅
chat
create table chat(
   cfrom varchar2(1000), -- 발신자
   cto varchar2(1000), -- 채팅 수신자
   content varchar2(3000), -- 채팅 내용
   ctime date, -- 채팅 시간
   cread varchar2(1000) -- 읽음(no/yes)
)

-- 회의실 예약 테이블  
create table booking(
    bkidx number(5) primary key,
    eidx number(5),
    start_time date,
    end_time date,
    purpose varchar2(100),
    mrname varchar2(50),
    mrstatus varchar2(50)
  
    constraint fk_eidx foreign key(eidx)references emp(eidx)
)

create table log(
   id varchar2(1000),
   url varchar2(1000),
   time date,
   act varchar2(1000)
)



desc booking
-- sequence 모음 
create sequence board_reply_bridx -- 게시글 순서
create sequence emp_eidx -- 사원번호 순서
create sequence mail_idx -- 메일 번호 순서
create sequence calendar_cidx -- 달력 순서
create sequence board_comment_commidx -- 댓글 순서
create sequence bk_bkidx -- 회의실 예약 순서
```
