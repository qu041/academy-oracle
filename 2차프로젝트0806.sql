select * from vwadmintostudentlist;
select * from tblopencourse;

INSERT INTO tblCourseStudentMapping VALUES (seqCourseStudentMapping.nextval, 311, 7, 1);
INSERT INTO tblCourseStudentMapping VALUES (seqCourseStudentMapping.nextval, 312, 7, 2);
INSERT INTO tblCourseStudentMapping VALUES (seqCourseStudentMapping.nextval, 313, 7, 3);
INSERT INTO tblCourseStudentMapping VALUES (seqCourseStudentMapping.nextval, 314, 7, 4);
INSERT INTO tblCourseStudentMapping VALUES (seqCourseStudentMapping.nextval, 315, 7, 5);
INSERT INTO tblCourseStudentMapping VALUES (seqCourseStudentMapping.nextval, 316, 7, 6);
INSERT INTO tblCourseStudentMapping VALUES (seqCourseStudentMapping.nextval, 317, 7, 7);
INSERT INTO tblCourseStudentMapping VALUES (seqCourseStudentMapping.nextval, 318, 7, 8);
INSERT INTO tblCourseStudentMapping VALUES (seqCourseStudentMapping.nextval, 319, 7, 9);
INSERT INTO tblCourseStudentMapping VALUES (seqCourseStudentMapping.nextval, 320, 7, 10);

select * from tblcoursestudentmapping;
/
DECLARE
  v_existingCount NUMBER;
BEGIN
  FOR day_offset IN 0 .. (TO_DATE('2025-06-20', 'YYYY-MM-DD') - TO_DATE('2025-01-01', 'YYYY-MM-DD')) LOOP
    DECLARE
      v_date DATE := TO_DATE('2025-01-01', 'YYYY-MM-DD') + day_offset;
      v_holidayCount NUMBER := 0;
    BEGIN
      -- 공휴일 여부 확인
      SELECT COUNT(*) INTO v_holidayCount
      FROM tblHoliday
      WHERE holidayDate = v_date;

      -- 평일이면서 공휴일이 아닌 경우만 처리
      IF TO_CHAR(v_date, 'D', 'NLS_DATE_LANGUAGE=ENGLISH') BETWEEN '2' AND '6'
         AND v_holidayCount = 0
      THEN
        FOR student_id IN 311 .. 320 LOOP

          -- 기존 출결 여부 확인
          SELECT COUNT(*) INTO v_existingCount
          FROM tblDayAttendanceLog
          WHERE studentNum = student_id
            AND checkInDate = v_date;

          -- 출결 기록 없으면 INSERT
          IF v_existingCount = 0 THEN
            INSERT INTO tblDayAttendanceLog (
              dayAttendanceLogNum,
              studentNum,
              checkInDate,
              checkInTime,
              checkOutTime
            ) VALUES (
              seqDayAttendanceLog.NEXTVAL,
              student_id,
              v_date,
              NULL,
              NULL
            );
          END IF;

        END LOOP;
      END IF;
    END;
  END LOOP;

  
END;
/

SELECT * FROM tblDayAttendanceLog;


rollback;

commit;

BEGIN
  FOR rec IN (
    SELECT dayAttendanceLogNum, checkInDate
    FROM tblDayAttendanceLog
    WHERE studentNum BETWEEN 311 AND 320
      AND checkInDate BETWEEN TO_DATE('2025-01-01', 'YYYY-MM-DD') AND TO_DATE('2025-06-20', 'YYYY-MM-DD')
      AND TO_CHAR(checkInDate, 'D', 'NLS_DATE_LANGUAGE=ENGLISH') BETWEEN '2' AND '6'
      AND checkInDate NOT IN (
        SELECT holidayDate FROM tblHoliday
      )
  ) LOOP
    DECLARE
      v_checkInTime  DATE;
      v_checkOutTime DATE;
      v_checkInOffset  NUMBER;
      v_checkOutOffset NUMBER;
    BEGIN
      -- 분 단위 오프셋 계산 (1분 = 1 / (24 * 60))
      v_checkInOffset := (8 * 60 + 40 + DBMS_RANDOM.VALUE(0, 40)) / (24 * 60);  -- 08:40 ~ 09:20
      v_checkOutOffset := (17 * 60 + 40 + DBMS_RANDOM.VALUE(0, 30)) / (24 * 60); -- 17:40 ~ 18:10

      -- 날짜 + 시간 합산
      v_checkInTime := rec.checkInDate + v_checkInOffset;
      v_checkOutTime := rec.checkInDate + v_checkOutOffset;

      UPDATE tblDayAttendanceLog
      SET checkInTime = v_checkInTime,
          checkOutTime = v_checkOutTime
      WHERE dayAttendanceLogNum = rec.dayAttendanceLogNum;
    END;
  END LOOP;

 
END;
/
SELECT * FROM tblDayAttendanceLog;
SELECT
  dayAttendanceLogNum,
  studentNum,
  TO_CHAR(checkInDate, 'YYYY-MM-DD') AS checkInDate,
  TO_CHAR(checkInTime, 'YYYY-MM-DD HH24:MI:SS') AS checkInTime,
  TO_CHAR(checkOutTime, 'YYYY-MM-DD HH24:MI:SS') AS checkOutTime
FROM tblDayAttendanceLog;


rollback;
commit;
