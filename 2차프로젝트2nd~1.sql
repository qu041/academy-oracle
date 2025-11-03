create sequence seqAttendanceScore;
create sequence seqReviewBoard;
create sequence seqQnAdeleteLog;
create sequence seqCourseStudentMapping;
create sequence seqCourseSubjectMapping;
create sequence seqOutstandingStudentList;
create sequence seqReviewRecord;
create sequence seqJobPlacement;
create sequence seqStudentCompletionStatus;
create sequence seqWrittenExamResult;
create sequence seqStudentTotalScore;
create sequence seqPracticalExamResult;
create sequence seqQnaAndCounselBoard;
create sequence seqBookReceipt;
create sequence seqDayAttendanceLog;
create sequence seqStudent;
create sequence seqExamQuestionLink;
create sequence seqTeacherSubject;
create sequence seqPassedStudent;
create sequence seqOpenCourse;
create sequence seqLocker;
create sequence seqExamInfo;
create sequence seqQnaAnswer;
create sequence seqInterviewedStudent;
create sequence seqClassroom;
create sequence seqExamSheet;
create sequence seqExamConversionRatio;
create sequence seqTeacher;
create sequence seqAnswerStatus;
create sequence seqAdmin;
create sequence seqCourseApplicationRecord;
create sequence seqApplicant;
create sequence seqQuestionBank;
create sequence seqReward;
create sequence seqTextBook;
create sequence seqAttendanceCategory;
create sequence seqCompletionStatus;
create sequence seqSubject;
CREATE SEQUENCE seqHoliday
  START WITH 1
  INCREMENT BY 1
  NOCACHE;

drop sequence seqAttendanceScore;
drop sequence seqReviewBoard;
drop sequence seqQnAdeleteLog;
drop sequence seqCourseStudentMapping;
drop sequence seqCourseSubjectMapping;
drop sequence seqOutstandingStudentList;
drop sequence seqReviewRecord;
drop sequence seqJobPlacement;
drop sequence seqStudentCompletionStatus;
drop sequence seqWrittenExamResult;
drop sequence seqStudentTotalScore;
drop sequence seqPracticalExamResult;
drop sequence seqQnaAndCounselBoard;
drop sequence seqBookReceipt;
drop sequence seqDayAttendanceLog;
drop sequence seqStudent;
drop sequence seqExamQuestionLink;
drop sequence seqTeacherSubject;
drop sequence seqPassedStudent;
drop sequence seqOpenCourse;
drop sequence seqLocker;
drop sequence seqExamInfo;
drop sequence seqQnaAnswer;
drop sequence seqInterviewedStudent;
drop sequence seqClassroom;
drop sequence seqExamSheet;
drop sequence seqExamConversionRatio;
drop sequence seqTeacher;
drop sequence seqAnswerStatus;
drop sequence seqAdmin;
drop sequence seqCourseApplicationRecord;
drop sequence seqApplicant;
drop sequence seqQuestionBank;
drop sequence seqReward;
drop sequence seqTextBook;
drop sequence seqAttendanceCategory;
drop sequence seqCompletionStatus;
drop sequence seqSubject;

drop sequence seqAttendanceScore;
create sequence seqAttendanceScore;

drop sequence seqDayAttendanceLog;
create sequence seqDayAttendanceLog;

drop table tblDayAttendanceLog;
drop table tblAttendanceScore;

CREATE TABLE tblDayAttendanceLog (
	dayAttendanceLogNum   number	NOT NULL PRIMARY KEY,
	studentNum	             number	NOT NULL,
          checkInDate                  date            NOT NULL,
	checkInTime	             date		NULL,
	checkOutTime	             date		NULL,
	CONSTRAINT FK_tblStudent_TO_tblDayAttendanceLog_1 FOREIGN KEY (studentNum) REFERENCES tblStudent (studentNum)
);

CREATE TABLE tblAttendanceScore (
	attendanceScoreNum	       number		NOT NULL PRIMARY KEY,
	attendanceScore	                 number		NOT NULL,
	dayAttendanceLogNum       number		NOT NULL,
	attendanceCategoryNum	       number		NOT NULL,
	CONSTRAINT FK_tblDayAttendanceLog_TO_tblAttendanceScore_1 FOREIGN KEY (dayAttendanceLogNum) REFERENCES tblDayAttendanceLog (dayAttendanceLogNum),
	CONSTRAINT FK_tblAttendanceCategory_TO_tblAttendanceScore_1 FOREIGN KEY (attendanceCategoryNum) REFERENCES tblAttendanceCategory (attendanceCategoryNum)
);

