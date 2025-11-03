CREATE TABLE tblWrittenExamResult (
	writtenExamResultNum	         number	          NOT NULL PRIMARY KEY,
	studentNum	                   number		NOT NULL,
	writtenExamScore	         number		NOT NULL,
	examInfoNum                      number	          NOT NULL,
	CONSTRAINT FK_tblStudent_TO_tblWrittenExamResult_1 FOREIGN KEY (studentNum) REFERENCES tblStudent (studentNum),
	CONSTRAINT FK_tblExamInfo_TO_tblWrittenExamResult_1 FOREIGN KEY (examInfoNum) REFERENCES tblExamInfo (examInfoNum)
);


CREATE TABLE tblExamInfo (
	examInfoNum	      number           NOT NULL PRIMARY KEY,
	examDate	      date	       NOT NULL,
	examType	      varchar(10)	       NOT NULL,
	examSheetNum      number	       NOT NULL,
	CONSTRAINT FK_tblExamSheet_TO_tblExamInfo_1 FOREIGN KEY (examSheetNum) REFERENCES tblExamSheet (examSheetNum)
);


CREATE TABLE tblPracticalExamResult (
	practicalExamResultNum	number		NOT NULL PRIMARY KEY,
	studentNum	                    number 	NOT NULL,
	practicalExamScore	          number	          NOT NULL,
	examInfoNum	                    number		NOT NULL,
	CONSTRAINT FK_tblStudent_TO_tblPracticalExamResult_1 FOREIGN KEY (studentNum) REFERENCES tblStudent (studentNum),
	CONSTRAINT FK_tblExamInfo_TO_tblPracticalExamResult_1 FOREIGN KEY (examInfoNum) REFERENCES tblExamInfo (examInfoNum)
);

CREATE TABLE tblExamSheet (
	examSheetNum      number		NOT NULL PRIMARY KEY,
	subjectNum	      number		NOT NULL,
	CONSTRAINT FK_tblSubject_TO_tblExamSheet_1 FOREIGN KEY (subjectNum) REFERENCES tblSubject (subjectNum)
);

CREATE TABLE tblExamQuestionLink (
	examQuestionLinkNum	      number		NOT NULL PRIMARY KEY,
	examSheetNum	                number		NULL,
	questionBankNum	      number		NOT NULL,
	CONSTRAINT FK_tblExamSheet_TO_tblExamQuestionLink_1 FOREIGN KEY (examSheetNum) REFERENCES tblExamSheet (examSheetNum),
	CONSTRAINT FK_tblQuestionBank_TO_tblExamQuestionLink_1 FOREIGN KEY (questionBankNum) REFERENCES tblQuestionBank (questionBankNum)
);

CREATE TABLE tblStudentTotalScore (
	studentTotalScoreNum	number		NOT NULL PRIMARY KEY,
	studentNum	          number		NOT NULL,
	attendanceTotalScore	number		NOT NULL,
	writingTotalScore     	number		NULL,
	praticalTotalScore	number		NULL,
	CONSTRAINT FK_tblStudent_TO_tblStudentTotalScore_1 FOREIGN KEY (studentNum) REFERENCES tblStudent (studentNum)
);

CREATE TABLE tblExamConversionRatio (
	attendanceRatio          number		NOT NULL,
	practicalExamRatio	number		NULL,
	writingExamRatio   	number		NULL
);

CREATE TABLE tblReviewRecord (
	reviewRecordNum    number		NOT NULL PRIMARY KEY,
	studentNum	       number		NOT NULL,
	starPoint	       number		NOT NULL,
	reviewContent	    varchar2(1000)	NOT NULL,
	reviewEnroll	         date	          NOT NULL,
	CONSTRAINT FK_tblStudent_TO_tblReviewRecord_1 FOREIGN KEY (studentNum) REFERENCES tblStudent (studentNum)
);

ALTER TABLE tblreviewrecord ADD (openCourseNum NUMBER NOT NULL);
ALTER TABLE tblreviewrecord ADD CONSTRAINT FK_tblOpenCourse_TO_tblreviewrecord FOREIGN KEY (openCourseNum) REFERENCES tblOpenCourse (openCourseNum);


CREATE TABLE tblJobPlacement (
	jobPlacementNum	  number		NOT NULL PRIMARY KEY,
	studentNum	            number		NOT NULL,
	EmploymentState	  varchar2(20)   	NOT NULL,
	insuranceDate	            date		          NULL,
	CONSTRAINT FK_tblStudent_TO_tblJobPlacement_1 FOREIGN KEY (studentNum) REFERENCES tblStudent (studentNum)
);


CREATE TABLE tblBookReceipt (
	bookReceiptNum        number		NOT NULL PRIMARY KEY,
	openCourseNum        number		NOT NULL,
	studentNum	         number		NOT NULL,
	textBookNum	         number		NOT NULL,
	receiptStatus	   varchar2(20)            NOT NULL,
	CONSTRAINT FK_tblOpenCourse_TO_tblBookReceipt_1 FOREIGN KEY (openCourseNum) REFERENCES tblOpenCourse (openCourseNum),
	CONSTRAINT FK_tblStudent_TO_tblBookReceipt_1 FOREIGN KEY (studentNum) REFERENCES tblStudent (studentNum),
	CONSTRAINT FK_tblTextBook_TO_tblBookReceipt_1 FOREIGN KEY (textBookNum) REFERENCES tblTextBook (textBookNum)
);

CREATE TABLE tblStudent (
	studentNum	           number		NOT NULL      PRIMARY KEY,
	passedStudentNum	number		          NOT NULL,
	studentId	         varchar2(50)		NOT NULL      UNIQUE,
	studentPw	         varchar2(50)		NOT NULL,
	CONSTRAINT FK_tblPassedStudent_TO_tblStudent_1 FOREIGN KEY (passedStudentNum) REFERENCES tblPassedStudent (passedStudentNum)
);

CREATE TABLE tblApplicant (
	applicantNum	  number		NOT NULL PRIMARY KEY,
	applicantName 	  varchar2(30)		NOT NULL,
	applicantSsn	  varchar2(30)		NOT NULL,
	applicantTel	  varchar2(30)		NOT NULL
);

CREATE TABLE tblTeacher (
	teacherNum	      number		NOT NULL      PRIMARY KEY,
	teacherName	varchar2(20)		NOT NULL,
	teacherSsn	varchar2(50)		NOT NULL      UNIQUE,
	teacherTel	varchar2(50)		NOT NULL,
	teacherId	varchar2(30)		NOT NULL      UNIQUE,
	teacherPw	      number		NOT NULL,
	teacherSalary	      number		NOT NULL
);

CREATE TABLE tblAdmin (
	adminNum	      number		NOT NULL       PRIMARY KEY,
	adminName	varchar2(20)		NOT NULL,
	adminSsn	varchar2(30)		NOT NULL       UNIQUE,
	adminId	varchar2(50)		NOT NULL       UNIQUE,
	adminPw	varchar2(50)		NOT NULL,
	adminSalary          number		NOT NULL
);

CREATE TABLE tblClassroom (
	classroomNum	number		NOT NULL PRIMARY KEY,
	classroomName	varchar2(30)		NOT NULL,
	classroomCapacity	number		NOT NULL
);


CREATE TABLE tblTextBook (
	textBookNum	     number	     NOT NULL PRIMARY KEY,
	textBookName	     varchar2(50)     NOT NULL,
          textBookPublisher   varchar2(50)     NOT NULL,
	textBookPrice	     number	     NOT NULL
);

CREATE TABLE tblSubject (
	subjectNum	      number		NOT NULL       PRIMARY KEY,
	subjectName	      varchar2(30)	NOT NULL       UNIQUE,
	subjectType	      varchar2(10)	NOT NULL,
	subjectDuration	      number	          NOT NULL
);

CREATE TABLE tblQuestionBank (
	questionBankNum	     number		NOT NULL PRIMARY KEY,
	examQuestion	      varchar2(1000)		NOT NULL,
	examAnswer	      varchar2(1000)		NOT NULL
);

CREATE TABLE tblReward (
	rewardNum	      number		NOT NULL         PRIMARY KEY,
	rewardItem	varchar2(50)		NOT NULL         UNIQUE,
	itemPrice	      number		NOT NULL,
	rewardType	varchar2(10)		NOT NULL
);

CREATE TABLE tblQnaAndCounselBoard (
	qnaAndCounselBoard	      number		NOT NULL PRIMARY KEY,
	studentNum	                number		NOT NULL,
	AnswerStatusNum	      number		NOT NULL,
	QnATitle	        varchar2(30)		NOT NULL,
	QnAContent	        varchar2(4000)		NOT NULL,
	QnAEnroll	               date		NOT NULL,
	CONSTRAINT FK_tblStudent_TO_tblQnaAndCounselBoard_1 FOREIGN KEY (studentNum) REFERENCES tblStudent (studentNum),
	CONSTRAINT FK_tblQnaAnswer_TO_tblQnaAndCounselBoard_1 FOREIGN KEY (qnaAnswerNum) REFERENCES tblQnaAnswer (qnaAnswerNum),
	CONSTRAINT FK_tblAnswerStatus_TO_tblQnaAndCounselBoard_1 FOREIGN KEY (AnswerStatusNum) REFERENCES tblAnswerStatus (AnswerStatusNum)
);

CREATE TABLE tblQnAdeleteLog (
	qnadeleteLogNum	      number		NOT NULL PRIMARY KEY,
	adminNum	                number		NOT NULL,
	qnaAndCounselBoard	      number		NOT NULL,
          QnATitle	           varchar2(30)		NOT NULL,
	QnAContent	           varchar2(4000)		NOT NULL,
	QnAEnroll	               date		NOT NULL,
	deleteTime	               date		NOT NULL,
	CONSTRAINT FK_tblAdmin_TO_tblQnAdeleteLog_1 FOREIGN KEY (adminNum) REFERENCES tblAdmin (adminNum)
	);

CREATE TABLE tblQnaAnswer (
	qnaAnswerNum	        NUMBER	            NOT NULL PRIMARY KEY,
	answerContent	        VARCHAR2(1000)	    NOT NULL,
	answerDate	            DATE	            NOT NULL,
	teacherNum	            NUMBER	            NOT NULL,
	qnaAndCounselBoardNum	NUMBER	            NOT NULL,
	CONSTRAINT FK_tblTeacher_TO_tblQnaAnswer_1 
        FOREIGN KEY (teacherNum) 
        REFERENCES tblTeacher (teacherNum),
	CONSTRAINT FK_tblQnaAndCounselBoard_TO_tblQnaAnswer 
        FOREIGN KEY (qnaAndCounselBoardNum) 
        REFERENCES tblQnaAndCounselBoard (qnaAndCounselBoard)
);



CREATE TABLE tblOpenCourse (
	openCourseNum	        number		NOT NULL PRIMARY KEY,
	classroomNum	                  number		NOT NULL,
	teacherNum	                  number		NOT NULL,
	openCourseName	varchar2(200)		NOT NULL,
	openCourseStartDate	          date		NULL,
	openCourseEndDate	          date		NULL,
	CONSTRAINT FK_tblClassroom_TO_tblOpenCourse_1 FOREIGN KEY (classroomNum) REFERENCES tblClassroom (classroomNum),
	CONSTRAINT FK_tblTeacher_TO_tblOpenCourse_1 FOREIGN KEY (teacherNum) REFERENCES tblTeacher (teacherNum)
);



CREATE TABLE tblCourseSubjectMapping (
	courseSubjectMappingNum	number		NOT NULL PRIMARY KEY,
	openCourseNum	          number		NOT NULL,
	textBookNum	                    number		NOT NULL,
	subjectNum	                    number		NOT NULL,
 	subjectOrder	                    number		NOT NULL,
	courseSubjectStartDate	              date		NULL,
          courseSubjectEndDate                date           Null,
	CONSTRAINT FK_tblOpenCourse_TO_tblCourseSubjectMapping_1 FOREIGN KEY (openCourseNum) REFERENCES tblOpenCourse (openCourseNum),
	CONSTRAINT FK_tblTextBook_TO_tblCourseSubjectMapping_1 FOREIGN KEY (textBookNum) REFERENCES tblTextBook (textBookNum),
	CONSTRAINT FK_tblSubject_TO_tblCourseSubjectMapping_1 FOREIGN KEY (subjectNum) REFERENCES tblSubject (subjectNum)
);


CREATE TABLE tblCourseStudentMapping (
	courseStudentMappingNum	number		NOT NULL PRIMARY KEY,
	studentNum	                    number		NOT NULL,
	openCourseNum	          number		NOT NULL,
	lockerNum	                    number		NOT NULL,
	CONSTRAINT FK_tblStudent_TO_tblCourseStudentMapping_1 FOREIGN KEY (studentNum) REFERENCES tblStudent (studentNum),
	CONSTRAINT FK_tblOpenCourse_TO_tblCourseStudentMapping_1 FOREIGN KEY (openCourseNum) REFERENCES tblOpenCourse (openCourseNum),
	CONSTRAINT FK_tblLocker_TO_tblCourseStudentMapping_1 FOREIGN KEY (lockerNum) REFERENCES tblLocker (lockerNum)
);

CREATE TABLE tblTeacherSubject (
	teacherSubjectNum	number		NOT NULL PRIMARY KEY,
	teacherNum	          number		NOT NULL,
	subjectNum	          number		NOT NULL,
	CONSTRAINT FK_tblTeacher_TO_tblTeacherSubject_1 FOREIGN KEY (teacherNum) REFERENCES tblTeacher (teacherNum),
	CONSTRAINT FK_tblSubject_TO_tblTeacherSubject_1 FOREIGN KEY (subjectNum) REFERENCES tblSubject (subjectNum)
);

CREATE TABLE tblPassedStudent (
	passedStudentNum	          number		NOT NULL PRIMARY KEY,
	interviewedStudentNum	number		NOT NULL,
	CONSTRAINT FK_tblInterviewedStudent_TO_tblPassedStudent_1 FOREIGN KEY (interviewedStudentNum) REFERENCES tblInterviewedStudent (interviewedStudentNum)
);

CREATE TABLE tblInterviewedStudent (
	interviewedStudentNum	number		      NOT NULL PRIMARY KEY,
	applicantNum	                    number		      NOT NULL,
	passStatus	                 varchar2(20)	      NOT NULL,
	CONSTRAINT FK_tblApplicant_TO_tblInterviewedStudent_1 FOREIGN KEY (applicantNum) REFERENCES tblApplicant (applicantNum)
);

CREATE TABLE tblCourseApplicationRecord (
	courseApplicationRecordtNum	number		NOT NULL PRIMARY KEY,
	applicantNum	                     number	NOT NULL,
	courseApplicationDate	           date		NOT NULL,
	CONSTRAINT FK_tblApplicant_TO_tblCourseApplicationRecord_1 FOREIGN KEY (applicantNum) REFERENCES tblApplicant (applicantNum)
);


CREATE TABLE tblAttendanceCategory (
	attendanceCategoryNum	number		   NOT NULL PRIMARY KEY,
	attendanceCategory	            varchar2(20)	   NOT NULL,
	attendanceWeight	            number           NOT NULL
);


CREATE TABLE tblAttendanceScore (
	attendanceScoreNum	       number		NOT NULL PRIMARY KEY,
	attendanceScore	                 number		NOT NULL,
	dayAttendanceLogNum       number		NOT NULL,
	attendanceCategoryNum	       number		NOT NULL,
	CONSTRAINT FK_tblDayAttendanceLog_TO_tblAttendanceScore_1 FOREIGN KEY (dayAttendanceLogNum) REFERENCES tblDayAttendanceLog (dayAttendanceLogNum),
	CONSTRAINT FK_tblAttendanceCategory_TO_tblAttendanceScore_1 FOREIGN KEY (attendanceCategoryNum) REFERENCES tblAttendanceCategory (attendanceCategoryNum)
);


CREATE TABLE tblDayAttendanceLog (
	dayAttendanceLogNum   number	NOT NULL PRIMARY KEY,
	studentNum	             number	NOT NULL,
	checkInTime	             date		NULL,
	checkOutTime	             date		NULL,
	CONSTRAINT FK_tblStudent_TO_tblDayAttendanceLog_1 FOREIGN KEY (studentNum) REFERENCES tblStudent (studentNum)
);


CREATE TABLE tblStudentCompletionStatus (
	studentCompletionStatusNum	number	            NOT NULL PRIMARY KEY,
	studentNum	                     number            NOT NULL,
	completionStatusNum	           number	  NOT NULL,
	CONSTRAINT FK_tblStudent_TO_tblStudentCompletionStatus_1 FOREIGN KEY (studentNum) REFERENCES tblStudent (studentNum),
	CONSTRAINT FK_tblCompletionStatus_TO_tblStudentCompletionStatus_1 FOREIGN KEY (completionStatusNum) REFERENCES tblCompletionStatus (completionStatusNum)
);


CREATE TABLE tblCompletionStatus (
	completionStatusNum           	number		NOT NULL PRIMARY KEY,
	completionStatus	      varchar2(20)	NOT NULL
);

CREATE TABLE tblAnswerStatus (
	AnswerStatusNum	number		NOT NULL PRIMARY KEY,
	AnswerStatus	      varchar(20)		NOT NULL
);

CREATE TABLE tblLocker (
	lockerNum	         number		NOT NULL PRIMARY KEY,
	classroomNum	         number		NOT NULL,
	CONSTRAINT FK_tblClassroom_TO_tblLocker_1 FOREIGN KEY (classroomNum) REFERENCES tblClassroom (classroomNum)
);

CREATE TABLE tblHoliday (
    holidayNum     NUMBER PRIMARY KEY,
    holidayDate   DATE        NOT NULL,
    holidayName   VARCHAR2(100) NOT NULL
);


CREATE TABLE tblOutstandingStudentList (
    outstandingStudentListNum   NUMBER          NOT NULL PRIMARY KEY,
    studentNum                       NUMBER          NOT NULL,
    rewardNum                        NUMBER          NOT NULL,
    rewardDate                        DATE               NOT NULL,
    
    CONSTRAINT FK_OutstandingStudentList_TO_Student
        FOREIGN KEY (studentNum)
        REFERENCES tblStudent (studentNum),
        
    CONSTRAINT FK_OutstandingStudentList_TO_Reward
        FOREIGN KEY (rewardNum)
        REFERENCES tblReward (rewardNum)
);

CREATE TABLE tblTeacherSubject (
	teacherSubjectNum	NUMBER		NOT NULL PRIMARY KEY,
	teacherNum	        NUMBER		NOT NULL,
	subjectNum	        NUMBER		NOT NULL,
	CONSTRAINT FK_tblTeacher_TO_tblTeacherSubject_1 
        FOREIGN KEY (teacherNum) REFERENCES tblTeacher (teacherNum),
	CONSTRAINT FK_tblSubject_TO_tblTeacherSubject_1 
        FOREIGN KEY (subjectNum) REFERENCES tblSubject (subjectNum)
);
RENAME TBLQNACOUNSELBOARD TO tblqnaAndCounselBoard;
commit;

CREATE TABLE TBLQNACOUNSELBOARD (
    qnaAndCounselBoard     NUMBER         NOT NULL PRIMARY KEY,
    studentNum             NUMBER         NOT NULL,
    AnswerStatusNum        NUMBER         NOT NULL,
    QnATitle               VARCHAR2(30)   NOT NULL,
    QnAContent             VARCHAR2(4000) NOT NULL,
    QnAEnroll              DATE           NOT NULL,
    CONSTRAINT FK_TBLSTUDENT_TO_TBLQNACOUNSELBOARD_1 
        FOREIGN KEY (studentNum) REFERENCES TBLSTUDENT (studentNum),
    CONSTRAINT FK_TBLANSWERSTATUS_TO_TBLQNACOUNSELBOARD_1 
        FOREIGN KEY (AnswerStatusNum) REFERENCES TBLANSWERSTATUS (AnswerStatusNum)
);

CREATE TABLE TBLQNADELETELOG (
    qnadeleteLogNum         NUMBER         NOT NULL PRIMARY KEY,
    adminNum                NUMBER         NOT NULL,
    qnaAndCounselBoard      NUMBER         NOT NULL,
    QnATitle                VARCHAR2(30)   NOT NULL,
    QnAContent              VARCHAR2(4000) NOT NULL,
    QnAEnroll               DATE           NOT NULL,
    deleteTime              DATE           NOT NULL,
    CONSTRAINT FK_TBLADMIN_TO_TBLQNADELETELOG_1 
        FOREIGN KEY (adminNum) REFERENCES TBLADMIN (adminNum),
    CONSTRAINT FK_TBLQNACOUNSELBOARD_TO_TBLQNADELETELOG_1 
        FOREIGN KEY (qnaAndCounselBoard) REFERENCES TBLQNACOUNSELBOARD (qnaAndCounselBoard)
);

CREATE TABLE TBLOPENCOURSE (
    openCourseNum         NUMBER           NOT NULL PRIMARY KEY,
    classroomNum          NUMBER           NOT NULL,
    teacherNum            NUMBER           NOT NULL,
    openCourseName        VARCHAR2(200)    NOT NULL,
    openCourseStartDate   DATE             NULL,
    openCourseEndDate     DATE             NULL,
    CONSTRAINT FK_TBLCLASSROOM_TO_TBLOPENCOURSE_1 
        FOREIGN KEY (classroomNum) REFERENCES TBLCLASSROOM (classroomNum),
    CONSTRAINT FK_TBLTEACHER_TO_TBLOPENCOURSE_1 
        FOREIGN KEY (teacherNum) REFERENCES TBLTEACHER (teacherNum)
);

CREATE TABLE TBLCOURSESUBJECTMAPPING (
    courseSubjectMappingNum     NUMBER        NOT NULL PRIMARY KEY,
    openCourseNum               NUMBER        NOT NULL,
    textBookNum                 NUMBER        NOT NULL,
    subjectNum                  NUMBER        NOT NULL,
    subjectOrder                NUMBER        NOT NULL,
    courseSubjectStartDate      DATE          NULL,
    courseSubjectEndDate        DATE          NULL,
    CONSTRAINT FK_TBLOPENCOURSE_TO_TBLCOURSESUBJECTMAPPING_1 
        FOREIGN KEY (openCourseNum) REFERENCES TBLOPENCOURSE (openCourseNum),
    CONSTRAINT FK_TBLTEXTBOOK_TO_TBLCOURSESUBJECTMAPPING_1 
        FOREIGN KEY (textBookNum) REFERENCES TBLTEXTBOOK (textBookNum),
    CONSTRAINT FK_TBLSUBJECT_TO_TBLCOURSESUBJECTMAPPING_1 
        FOREIGN KEY (subjectNum) REFERENCES TBLSUBJECT (subjectNum)
);

CREATE TABLE TBLCOURSESTUDENTMAPPING (
    courseStudentMappingNum   NUMBER     NOT NULL PRIMARY KEY,
    studentNum                NUMBER     NOT NULL,
    openCourseNum             NUMBER     NOT NULL,
    lockerNum                 NUMBER     NOT NULL,
    CONSTRAINT FK_TBLSTUDENT_TO_TBLCOURSESTUDENTMAPPING_1 
        FOREIGN KEY (studentNum) REFERENCES TBLSTUDENT (studentNum),
    CONSTRAINT FK_TBLOPENCOURSE_TO_TBLCOURSESTUDENTMAPPING_1 
        FOREIGN KEY (openCourseNum) REFERENCES TBLOPENCOURSE (openCourseNum),
    CONSTRAINT FK_TBLLOCKER_TO_TBLCOURSESTUDENTMAPPING_1 
        FOREIGN KEY (lockerNum) REFERENCES TBLLOCKER (lockerNum)
);

CREATE TABLE tblBookReceipt (
	bookReceiptNum        number		NOT NULL PRIMARY KEY,
	openCourseNum        number		NOT NULL,
	studentNum	         number		NOT NULL,
	textBookNum	         number		NOT NULL,
	receiptStatus	   varchar2(20)            NOT NULL,
	CONSTRAINT FK_tblOpenCourse_TO_tblBookReceipt_1 FOREIGN KEY (openCourseNum) REFERENCES tblOpenCourse (openCourseNum),
	CONSTRAINT FK_tblStudent_TO_tblBookReceipt_1 FOREIGN KEY (studentNum) REFERENCES tblStudent (studentNum),
	CONSTRAINT FK_tblTextBook_TO_tblBookReceipt_1 FOREIGN KEY (textBookNum) REFERENCES tblTextBook (textBookNum)
);
select * from tblopencourse;

select * from tblattendancescore;

--tblAttendanceScore
--tblDayAttendanceLog
