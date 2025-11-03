--입실시간 인서트
UPDATE tblDayAttendanceLog
SET checkInTime = SYSDATE
WHERE studentNum = :학생번호
  AND checkInDate = TRUNC(SYSDATE);
  
--퇴실시간 인서트
UPDATE tblDayAttendanceLog
SET checkOutTime = SYSDATE
WHERE studentNum = :학생번호
  AND checkInDate = TRUNC(SYSDATE);

--교육생 뷰
CREATE OR REPLACE VIEW vwStudentAttendance AS
SELECT
    s.studentNum                          AS 학생번호,
    a.applicantName                       AS 학생명,  -- 학생명: tblApplicant에서 가져옴
    s.checkInDate                         AS 수강날짜,
    TO_CHAR(s.checkInTime, 'HH24:MI:SS')  AS 입실시간,
    TO_CHAR(s.checkOutTime, 'HH24:MI:SS') AS 퇴실시간,
    c.attendanceCategory                  AS 출결상태,
    at.attendanceScore                    AS 출결점수
FROM
    tblDayAttendanceLog s

    -- student 테이블 조인 (학생 번호 연결용)
    JOIN tblStudent st
        ON s.studentNum = st.studentNum

    -- applicant 테이블 조인 
    JOIN tblApplicant a
        ON st.studentNum = a.applicantNum

    -- 출결점수 LEFT JOIN (채점 안 된 경우 포함)
    LEFT OUTER JOIN tblAttendanceScore at
        ON s.dayAttendanceLogNum = at.dayAttendanceLogNum

    -- 출결카테고리 LEFT JOIN (출결유형 미지정 대비)
    LEFT OUTER JOIN tblAttendanceCategory c
        ON at.attendanceCategoryNum = c.attendanceCategoryNum;



--1.전체
select *
from vwstudentattendance
where 학생번호 = 1
order by 수강날짜 asc;

--2.월별
select *
from vwstudentattendance
where 학생번호 = 1
  and to_char(수강날짜, 'yyyy-mm') = '2025-08'
    order by 수강날짜 asc;

--3.일별
select *
from vwstudentattendance
where 학생번호 = 1
  and 수강날짜 = to_date('2025-08-05', 'yyyy-mm-dd');
  
--교사 출결 뷰
CREATE OR REPLACE VIEW vwTeacherAttendance AS
SELECT
    t.teacherName            AS 교사명,
    s.studentNum             AS 학생번호,
    a.applicantName          AS 학생명,
    TO_CHAR(s.checkInDate, 'YYYY-MM-DD')  AS 수업날짜,
    TO_CHAR(s.checkInTime, 'HH24:MI:SS')  AS 입실시간,
    TO_CHAR(s.checkOutTime, 'HH24:MI:SS') AS 퇴실시간,
    c.attendanceCategory     AS 출결상태,
    ats.attendanceScore      AS 출결배점
FROM
    tblTeacher t

    INNER JOIN tblOpenCourse o
        ON t.teacherNum = o.teacherNum
       AND TRUNC(SYSDATE) BETWEEN o.openCourseStartDate AND o.openCourseEndDate

    INNER JOIN tblCourseStudentMapping m
        ON o.openCourseNum = m.openCourseNum

    INNER JOIN tblDayAttendanceLog s
        ON m.studentNum = s.studentNum

    INNER JOIN tblStudent stu
        ON s.studentNum = stu.studentNum

    INNER JOIN tblApplicant a
        ON stu.studentNum = a.applicantNum  -- 수강생번호 = 지원자번호 (PK = FK)

    LEFT OUTER JOIN tblAttendanceScore ats
        ON s.dayAttendanceLogNum = ats.dayAttendanceLogNum

    LEFT OUTER JOIN tblAttendanceCategory c
        ON ats.attendanceCategoryNum = c.attendanceCategoryNum;
        
--2.교사기준 전체 조회
select *
from vwteacherattendance
where 교사명 = '박세인';

--3.월별 조회
select *
from vwteacherattendance
where 교사명 = '박세인'
  and to_char(수업날짜, 'yyyy-mm') = '2025-08';

--4.일별 조회
select *
from vwteacherattendance
where 교사명 = '박세인'
  and 수업날짜 = to_date('2025-08-05', 'yyyy-mm-dd');

--5.학생별 조회
select *
from vwteacherattendance
where 교사명 = '박세인'
  and 학생번호 = 4; 

commit;

CREATE OR REPLACE PROCEDURE procChangeToRecognizedAttendance (
    p_student IN NUMBER,
    p_date    IN DATE
)
IS
    v_lognum NUMBER;
    v_score  NUMBER;
    v_day    DATE := TRUNC(p_date);
BEGIN
    -- 1. 출결일지 조회
    SELECT dayAttendanceLogNum
    INTO v_lognum
    FROM tblDayAttendanceLog
    WHERE studentNum = p_student
      AND checkInDate = v_day;

    -- 2. 입퇴실 시간 고정값으로 수정
    UPDATE tblDayAttendanceLog
    SET checkInTime  = TO_DATE(v_day || ' 08:08:00', 'YYYY-MM-DD HH24:MI:SS'),
        checkOutTime = TO_DATE(v_day || ' 18:18:00', 'YYYY-MM-DD HH24:MI:SS')
    WHERE dayAttendanceLogNum = v_lognum;

    -- 3. 인정출석 점수 조회
    SELECT attendanceWeight
    INTO v_score
    FROM tblAttendanceCategory
    WHERE attendanceCategoryNum = 4;

    -- 4. 기존 출결 점수 삭제 후 삽입
    DELETE FROM tblAttendanceScore
    WHERE dayAttendanceLogNum = v_lognum;

    INSERT INTO tblAttendanceScore (
        attendanceScoreNum,
        attendanceScore,
        dayAttendanceLogNum,
        attendanceCategoryNum
    ) VALUES (
        seqAttendanceScore.NEXTVAL,
        v_score,
        v_lognum,
        4
    );

    COMMIT;

    DBMS_OUTPUT.put_line(' 인정출석으로 수정 완료 (학생번호: ' || p_student || ', 날짜: ' || TO_CHAR(v_day, 'YYYY-MM-DD') || ')');

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.put_line(' 출결일지 없음 (학생번호: ' || p_student || ', 날짜: ' || TO_CHAR(v_day, 'YYYY-MM-DD') || ')');
    WHEN OTHERS THEN
        DBMS_OUTPUT.put_line(' 오류 발생: ' || SQLERRM);
END;
/

BEGIN
  procChangeToRecognizedAttendance(4, TO_DATE('2025-08-07', 'YYYY-MM-DD'));
END;
/

commit;

select * from tblattendanceScore;
  
--출결점수 삽입
CREATE OR REPLACE PROCEDURE procInsertAttendanceScore IS
  v_today DATE := TRUNC(SYSDATE);
  v_holidayCount NUMBER;
BEGIN
  -- 1. 공휴일 여부 확인
  SELECT COUNT(*) INTO v_holidayCount
  FROM tblHoliday
  WHERE holidayDate = v_today;

  -- 2. 주말 or 공휴일이면 실행하지 않음
  IF TO_CHAR(v_today, 'DY', 'NLS_DATE_LANGUAGE=ENGLISH') IN ('SAT', 'SUN')
     OR v_holidayCount > 0
  THEN
    RETURN;  -- 오늘은 수업 없는 날이므로 종료
  END IF;

  -- 3. 출결 기록 중 오늘 입퇴실 기록이 있고 점수 미부여된 대상 처리
  FOR rec IN (
    SELECT d.dayAttendanceLogNum,
           d.checkInTime,
           d.checkOutTime
    FROM tblDayAttendanceLog d
    WHERE NOT EXISTS (
      SELECT 1
      FROM tblAttendanceScore s
      WHERE s.dayAttendanceLogNum = d.dayAttendanceLogNum
    )
    AND d.checkInTime IS NOT NULL
    AND d.checkOutTime IS NOT NULL
    AND TRUNC(d.checkInTime) = v_today
  ) LOOP
    DECLARE
      v_minutes       NUMBER;
      v_categoryNum   NUMBER;
      v_score         NUMBER;
    BEGIN
      -- 입퇴실 간 차이 (분)
      v_minutes := (rec.checkOutTime - rec.checkInTime) * 24 * 60;

      -- 4. 출결 상태 분류
      IF TO_CHAR(rec.checkInTime, 'HH24:MI') = '08:08'
         AND TO_CHAR(rec.checkOutTime, 'HH24:MI') = '18:18'
      THEN
        v_categoryNum := 4;  -- 인정 출석

      ELSIF v_minutes < 240 THEN
        v_categoryNum := 2;  -- 결석

      ELSIF TO_NUMBER(TO_CHAR(rec.checkOutTime, 'HH24MI')) < 1750 THEN
        v_categoryNum := 3;  -- 조퇴

      ELSIF TO_NUMBER(TO_CHAR(rec.checkInTime, 'HH24MI')) > 900 THEN
        v_categoryNum := 5;  -- 지각

      ELSE
        v_categoryNum := 1;  -- 정상 출석
      END IF;

      -- 5. 출결 배점 조회 (예외 방지 포함)
      BEGIN
        SELECT attendanceWeight
        INTO v_score
        FROM tblAttendanceCategory
        WHERE attendanceCategoryNum = v_categoryNum;
      EXCEPTION
        WHEN NO_DATA_FOUND THEN
          v_score := 0;
      END;

      -- 6. 점수 입력
      INSERT INTO tblAttendanceScore (
        attendanceScoreNum,
        attendanceScore,
        dayAttendanceLogNum,
        attendanceCategoryNum
      ) VALUES (
        seqAttendanceScore.NEXTVAL,
        v_score,
        rec.dayAttendanceLogNum,
        v_categoryNum
      );
    END;
  END LOOP;

  
END;
/

BEGIN
  procInsertAttendanceScore;
END;
/

select * from tblattendanceScore;     

--등록
BEGIN
  DBMS_SCHEDULER.CREATE_JOB (
    job_name        => 'job_auto_attendance_score',
    job_type        => 'STORED_PROCEDURE',
    job_action      => 'prc_InsertAttendanceScore',
    start_date      => SYSTIMESTAMP,
    repeat_interval => 'FREQ=DAILY;BYHOUR=18;BYMINUTE=15',
    enabled         => TRUE,
    comments        => '출결 점수 자동 계산 (매일 18:15)'  --매니저님들이 지문찍으라는 최대시간
  );
END;
/

--일시정지
BEGIN
  DBMS_SCHEDULER.DISABLE('job_auto_attendance_score');
END;
/

--재활성화
BEGIN
  DBMS_SCHEDULER.ENABLE('job_auto_attendance_score');
END;
/

--삭제
BEGIN
  DBMS_SCHEDULER.DROP_JOB('job_auto_attendance_score');
END;
/

--상태확인
SELECT job_name, enabled, state, next_run_date
FROM user_scheduler_jobs
WHERE job_name = 'JOB_AUTO_ATTENDANCE_SCORE';

commit;

--관리자 출석조회 뷰
CREATE OR REPLACE VIEW vwAdminAttendanceLog AS
SELECT
  s.studentNum 학생번호,
  a.applicantName 학생명,
  oc.openCourseNum 강의번호,
  oc.openCourseName 강의명,
  dl.checkInDate 수업날짜, 
  TO_CHAR(dl.checkInTime, 'HH24:MI:SS') 입실시간,
  TO_CHAR(dl.checkOutTime, 'HH24:MI:SS') 퇴실시간,
  sc.attendanceCategoryNum 카테고리번호,
  ac.attendanceCategory 출결상태
FROM tblStudent s
JOIN tblApplicant a
  ON s.studentNum = a.applicantNum 
JOIN tblCourseStudentMapping csm
  ON s.studentNum = csm.studentNum
JOIN tblOpenCourse oc
  ON csm.openCourseNum = oc.openCourseNum
JOIN tblDayAttendanceLog dl
  ON s.studentNum = dl.studentNum
LEFT JOIN tblAttendanceScore sc
  ON dl.dayAttendanceLogNum = sc.dayAttendanceLogNum
LEFT JOIN tblAttendanceCategory ac
  ON sc.attendanceCategoryNum = ac.attendanceCategoryNum;


  
--1.전체 조회
SELECT * FROM vwAdminAttendanceLog;

--2. 일별조회
SELECT * FROM vwAdminAttendanceLog
WHERE 수업날짜 = TO_DATE('2025-08-05', 'YYYY-MM-DD');

--3.월별조회
SELECT * FROM vwAdminAttendanceLog
WHERE TO_CHAR(수업날짜, 'YYYY-MM') = '2025-08';

--4.특정과정조회
SELECT * FROM vwAdminAttendanceLog
WHERE 강의번호 = 1;

--5.특정학생조회
SELECT * FROM vwAdminAttendanceLog
WHERE 학생번호 = 1;

--출석율 100퍼센트인 학생 조회
CREATE OR REPLACE VIEW vwRecentPerfectAttendance AS
SELECT
  s.studentNum AS 학생번호,
  a.applicantName AS 학생명,  
  oc.openCourseNum AS 과정번호,
  oc.openCourseName AS 과정명,
  oc.openCourseEndDate AS 과정종료일,
  COUNT(dl.dayAttendanceLogNum) AS total_days,
  COUNT(CASE WHEN sc.attendanceCategoryNum IN (1, 4) THEN 1 END) AS present_days
FROM tblStudent s

JOIN tblApplicant a
  ON s.studentNum = a.applicantNum  -- 이름 연결

JOIN tblCourseStudentMapping csm
  ON s.studentNum = csm.studentNum

JOIN tblOpenCourse oc
  ON csm.openCourseNum = oc.openCourseNum

JOIN tblDayAttendanceLog dl
  ON s.studentNum = dl.studentNum
  AND dl.checkInDate BETWEEN oc.openCourseStartDate AND oc.openCourseEndDate

LEFT JOIN tblAttendanceScore sc
  ON dl.dayAttendanceLogNum = sc.dayAttendanceLogNum

WHERE oc.openCourseEndDate < SYSDATE
  AND oc.openCourseEndDate >= ADD_MONTHS(SYSDATE, -1)

GROUP BY
  s.studentNum, a.applicantName,
  oc.openCourseNum, oc.openCourseName, oc.openCourseEndDate

HAVING COUNT(dl.dayAttendanceLogNum) > 0
   AND COUNT(dl.dayAttendanceLogNum) = COUNT(CASE WHEN sc.attendanceCategoryNum IN (1, 4) THEN 1 END);
   
SELECT * FROM vwRecentPerfectAttendance;

commit;

--날짜 지정한 주의 출결일지 만드는 프로시저(수동실행)
 CREATE OR REPLACE PROCEDURE procInsertAttendanceLogByWeek(p_target_date IN DATE) IS
    v_start  DATE;
    v_end    DATE;
    v_date   DATE;
    v_holidayCount NUMBER;
    v_existingCount NUMBER;
BEGIN
    -- ✅ 입력된 날짜 기준 그 주 월요일 계산
    v_start := TRUNC(p_target_date, 'D') 
               + CASE TO_CHAR(p_target_date, 'D') 
                 WHEN '1' THEN 1   -- 일
                 WHEN '2' THEN 0   -- 월
                 WHEN '3' THEN -1  -- 화
                 WHEN '4' THEN -2  -- 수
                 WHEN '5' THEN -3  -- 목
                 WHEN '6' THEN -4  -- 금
                 WHEN '7' THEN -5  -- 토
                 ELSE 0
                 END;

    v_end := v_start + 4;

    FOR c IN (
        SELECT openCourseNum, openCourseStartDate, openCourseEndDate
        FROM tblOpenCourse
        WHERE openCourseStartDate <= v_end
          AND openCourseEndDate >= v_start
    ) LOOP

        FOR i IN 0 .. 4 LOOP
            v_date := v_start + i;

            IF TO_CHAR(v_date, 'D', 'NLS_DATE_LANGUAGE=ENGLISH') BETWEEN '2' AND '6'
               AND v_date BETWEEN c.openCourseStartDate AND c.openCourseEndDate
            THEN
                SELECT COUNT(*) INTO v_holidayCount
                FROM tblHoliday
                WHERE holidayDate = v_date;

                IF v_holidayCount = 0 THEN
                    FOR s IN (
                        SELECT studentNum
                        FROM tblCourseStudentMapping
                        WHERE openCourseNum = c.openCourseNum
                    ) LOOP

                        SELECT COUNT(*) INTO v_existingCount
                        FROM tblDayAttendanceLog
                        WHERE studentNum = s.studentNum
                          AND checkInDate = v_date;

                        IF v_existingCount = 0 THEN
                            INSERT INTO tblDayAttendanceLog (
                                dayAttendanceLogNum,
                                studentNum,
                                checkInDate,
                                checkInTime,
                                checkOutTime
                            ) VALUES (
                                seqDayAttendanceLog.NEXTVAL,
                                s.studentNum,
                                v_date,
                                NULL,
                                NULL
                            );
                        END IF;

                    END LOOP;
                END IF;
            END IF;

        END LOOP;

    END LOOP;
commit;

END procInsertAttendanceLogByWeek;
/

-- 2025년 8월 11일 기준 주(8/11~8/15)에 대한 출결일지 생성
BEGIN
  procInsertAttendanceLogByWeek(TO_DATE('2025-08-11', 'YYYY-MM-DD'));
END;
/

select * from tbldayattendancelog;

rollback;


select * from tblstudenttotalscore;

select * from tbldayattendancelog;


