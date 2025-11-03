select * from tblCompletionStatus;

select * from tbldayattendancelog;

commit;

select * from tbldayattendancelog;

DECLARE
  v_today DATE := TRUNC(SYSDATE);
  v_holidayCount NUMBER;

  -- 루프용 변수
  CURSOR cur_attendance IS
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
    AND d.checkOutTime IS NOT NULL;

  v_minutes       NUMBER;
  v_categoryNum   NUMBER;
  v_score         NUMBER;
BEGIN
  -- 공휴일 여부 확인 (오늘 기준이지만, 여기선 의미 없음. 전체 처리)
  SELECT COUNT(*) INTO v_holidayCount
  FROM tblHoliday
  WHERE holidayDate = v_today;

  -- 주말 or 공휴일이면 종료 (오늘만 처리할 때 사용하던 조건, 여기선 참고용)
  IF TO_CHAR(v_today, 'DY', 'NLS_DATE_LANGUAGE=ENGLISH') IN ('SAT', 'SUN')
     OR v_holidayCount > 0 THEN
    DBMS_OUTPUT.PUT_LINE('공휴일/주말이므로 종료');  -- 생략해도 무방
    NULL;
  END IF;

  -- 전체 미채점 출결기록 처리
  FOR rec IN cur_attendance LOOP
    BEGIN
      -- 1. 출결 시간 차 계산 (분)
      v_minutes := (rec.checkOutTime - rec.checkInTime) * 24 * 60;

      -- 2. 출결 상태 분류
      IF TO_CHAR(rec.checkInTime, 'HH24:MI') = '08:08'
         AND TO_CHAR(rec.checkOutTime, 'HH24:MI') = '18:18' THEN
        v_categoryNum := 4;  -- 출석 인정

      ELSIF v_minutes < 240 THEN
        v_categoryNum := 2;  -- 결석

      ELSIF TO_NUMBER(TO_CHAR(rec.checkOutTime, 'HH24MI')) < 1750 THEN
        v_categoryNum := 3;  -- 조퇴

      ELSIF TO_NUMBER(TO_CHAR(rec.checkInTime, 'HH24MI')) > 900 THEN
        v_categoryNum := 5;  -- 지각

      ELSE
        v_categoryNum := 1;  -- 정상
      END IF;

      -- 3. 출결 배점 조회
      BEGIN
        SELECT attendanceWeight
        INTO v_score
        FROM tblAttendanceCategory
        WHERE attendanceCategoryNum = v_categoryNum;
      EXCEPTION
        WHEN NO_DATA_FOUND THEN
          v_score := 0;
      END;

      -- 4. 점수 INSERT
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

  COMMIT;
  DBMS_OUTPUT.PUT_LINE('출결 점수 자동 입력 완료');
END;
/
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2024-01-01', 'YYYY-MM-DD'), '새해첫날');

select *  from tblattendancescore;
select *  from tblcourseapplicationrecord;

CREATE OR REPLACE PROCEDURE procCourseMonthlySchedule (
    p_openCourseNum IN NUMBER,
    p_year IN NUMBER,
    p_month IN NUMBER
)
IS
    -- 과정 정보 변수
    v_courseName       VARCHAR2(100);
    v_startDate        DATE;
    v_endDate          DATE;
    v_teacherName      VARCHAR2(100);
    v_classroomName    VARCHAR2(100);

    -- 날짜 커서용 변수
    v_day              DATE;
    v_subjectName      VARCHAR2(100);
    v_holidayName      VARCHAR2(100);
BEGIN
    -- 1. 과정 기본 정보 조회
    SELECT o.openCourseName,
           o.openCourseStartDate,
           o.openCourseEndDate,
           t.teacherName,
           c.classroomName
    INTO v_courseName, v_startDate, v_endDate, v_teacherName, v_classroomName
    FROM tblOpenCourse o
    JOIN tblTeacher t ON o.teacherNum = t.teacherNum
    JOIN tblClassroom c ON o.classroomNum = c.classroomNum
    WHERE o.openCourseNum = p_openCourseNum;

    -- 2. 과정 정보 출력
    DBMS_OUTPUT.PUT_LINE(' 과정명     : ' || v_courseName);
    DBMS_OUTPUT.PUT_LINE(' 과정 기간  : ' || TO_CHAR(v_startDate, 'YYYY-MM-DD') || ' ~ ' || TO_CHAR(v_endDate, 'YYYY-MM-DD'));
    DBMS_OUTPUT.PUT_LINE(' 강사명     : ' || v_teacherName);
    DBMS_OUTPUT.PUT_LINE(' 강의실     : ' || v_classroomName);
    DBMS_OUTPUT.PUT_LINE('=======================================');

    -- 3. 날짜 루프 (1~31일 시도)
    FOR i IN 1..31 LOOP
        BEGIN
            v_day := TO_DATE(p_year || '-' || p_month || '-' || i, 'YYYY-MM-DD');
        EXCEPTION
            WHEN OTHERS THEN
                EXIT;  -- 유효하지 않은 날짜 (예: 2월 30일)이면 종료
        END;

        IF v_day < v_startDate OR v_day > v_endDate THEN
            CONTINUE;
        END IF;

        -- 공휴일 조회
        BEGIN
            SELECT holidayName
            INTO v_holidayName
            FROM tblHoliday
            WHERE holidayDate = v_day;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                v_holidayName := NULL;
        END;

        -- 공휴일이면 과목 없음 처리
        IF v_holidayName IS NOT NULL THEN
            v_subjectName := NULL;

        ELSE
            -- 과목명 조회
            BEGIN
                SELECT s.subjectName
                INTO v_subjectName
                FROM tblCourseSubjectMapping m
                JOIN tblSubject s ON m.subjectNum = s.subjectNum
                WHERE m.openCourseNum = p_openCourseNum
                  AND v_day BETWEEN m.courseSubjectStartDate AND m.courseSubjectEndDate
                FETCH FIRST 1 ROWS ONLY;
            EXCEPTION
                WHEN NO_DATA_FOUND THEN
                    v_subjectName := NULL;
            END;
        END IF;

        -- 출력
        DBMS_OUTPUT.PUT_LINE(
            TO_CHAR(v_day, 'YYYY-MM-DD (DY)', 'NLS_DATE_LANGUAGE=KOREAN') ||
            ' | 과목: ' || NVL(v_subjectName, '-') ||
            ' | 공휴일: ' || NVL(v_holidayName, '-')
        );
    END LOOP;
END;
/
SET SERVEROUTPUT ON;

BEGIN
  procCourseMonthlySchedule(1, 2025, 8);
END;
/

commit;


SELECT * FROM tblDayAttendanceLog
WHERE studentNum IN (311, 312);

UPDATE tblDayAttendanceLog
SET
  checkInTime  = checkInDate + INTERVAL '8' HOUR + INTERVAL '50' MINUTE,
  checkOutTime = checkInDate + INTERVAL '17' HOUR + INTERVAL '51' MINUTE
WHERE studentNum IN (311, 312);

commit;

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

-- 전체 종료된 과정 (한 달 제한 없음)
WHERE oc.openCourseEndDate < SYSDATE

GROUP BY
  s.studentNum, a.applicantName,
  oc.openCourseNum, oc.openCourseName, oc.openCourseEndDate

HAVING COUNT(dl.dayAttendanceLogNum) > 0
   AND COUNT(dl.dayAttendanceLogNum) = COUNT(CASE WHEN sc.attendanceCategoryNum IN (1, 4) THEN 1 END);


select * from VWRECENTPERFECTATTENDANCE;

DECLARE
  v_minutes       NUMBER;
  v_categoryNum   NUMBER;
  v_score         NUMBER;
BEGIN
  FOR rec IN (
    SELECT d.dayAttendanceLogNum,
           d.checkInTime,
           d.checkOutTime
    FROM tblDayAttendanceLog d
    WHERE d.checkInTime IS NOT NULL
      AND d.checkOutTime IS NOT NULL
  ) LOOP

    -- 출결 상태 분류
    v_minutes := (rec.checkOutTime - rec.checkInTime) * 24 * 60;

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

    -- 출결 배점 조회
    BEGIN
      SELECT attendanceWeight
      INTO v_score
      FROM tblAttendanceCategory
      WHERE attendanceCategoryNum = v_categoryNum;
    EXCEPTION
      WHEN NO_DATA_FOUND THEN
        v_score := 0;
    END;

    -- 기존 점수 삭제 (있든 없든 삭제 후 새로 삽입)
    DELETE FROM tblAttendanceScore
    WHERE dayAttendanceLogNum = rec.dayAttendanceLogNum;

    -- 점수 재삽입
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

  END LOOP;

  COMMIT;
END;
/

commit;

CREATE OR REPLACE VIEW vwAdminAttendanceLog AS
SELECT
  s.studentNum                      AS 학생번호,
  a.applicantName                   AS 학생명,
  oc.openCourseNum                  AS 강의번호,
  oc.openCourseName                 AS 강의명,
  dl.checkInDate                    AS 수업날짜, 
  TO_CHAR(dl.checkInTime, 'HH24:MI:SS') AS 입실시간,
  TO_CHAR(dl.checkOutTime, 'HH24:MI:SS') AS 퇴실시간,
  sc.attendanceCategoryNum          AS 카테고리번호,
  ac.attendanceCategory             AS 출결상태
FROM tblStudent s
INNER JOIN tblApplicant a
  ON s.studentNum = a.applicantNum
INNER JOIN tblCourseStudentMapping csm
  ON s.studentNum = csm.studentNum
INNER JOIN tblOpenCourse oc
  ON csm.openCourseNum = oc.openCourseNum
INNER JOIN tblDayAttendanceLog dl
  ON s.studentNum = dl.studentNum
LEFT OUTER JOIN tblAttendanceScore sc
  ON dl.dayAttendanceLogNum = sc.dayAttendanceLogNum
LEFT OUTER JOIN tblAttendanceCategory ac
  ON sc.attendanceCategoryNum = ac.attendanceCategoryNum;

