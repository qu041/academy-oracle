CREATE TABLE tblHoliday (
    holidayNum     NUMBER PRIMARY KEY,
    holidayDate  DATE        NOT NULL,
    holidayName   VARCHAR2(100) NOT NULL
);

CREATE SEQUENCE seqHoliday
  START WITH 1
  INCREMENT BY 1
  NOCACHE;
  
TRUNCATE TABLE tblHoliday;
DELETE FROM tblHoliday;
select * from tblholiday;

drop table tblholiday;

INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2024-01-01', 'YYYY-MM-DD'), '새해첫날');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2024-02-09', 'YYYY-MM-DD'), '설날 연휴');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2024-02-10', 'YYYY-MM-DD'), '설날');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2024-02-11', 'YYYY-MM-DD'), '설날 연휴');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2024-02-12', 'YYYY-MM-DD'), '설날 연휴');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2024-03-01', 'YYYY-MM-DD'), '삼일절');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2024-04-10', 'YYYY-MM-DD'), '국회의원선거일');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2024-05-01', 'YYYY-MM-DD'), '노동절');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2024-05-05', 'YYYY-MM-DD'), '어린이날');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2024-05-06', 'YYYY-MM-DD'), '쉬는 날 어린이날');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2024-05-15', 'YYYY-MM-DD'), '부처님오신날');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2024-06-06', 'YYYY-MM-DD'), '현충일');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2024-08-15', 'YYYY-MM-DD'), '광복절');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2024-09-17', 'YYYY-MM-DD'), '추석');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2024-09-18', 'YYYY-MM-DD'), '추석 연휴');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2024-10-01', 'YYYY-MM-DD'), '국군의날');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2024-10-03', 'YYYY-MM-DD'), '개천절');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2024-10-09', 'YYYY-MM-DD'), '한글날');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2024-12-25', 'YYYY-MM-DD'), '크리스마스');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2025-01-01', 'YYYY-MM-DD'), '새해첫날');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2025-01-27', 'YYYY-MM-DD'), '설날 연휴');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2025-01-28', 'YYYY-MM-DD'), '설날 연휴');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2025-01-29', 'YYYY-MM-DD'), '설날');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2025-01-30', 'YYYY-MM-DD'), '설날 연휴');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2025-03-01', 'YYYY-MM-DD'), '삼일절');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2025-03-03', 'YYYY-MM-DD'), '쉬는 날 삼일절');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2025-05-01', 'YYYY-MM-DD'), '노동절');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2025-05-05', 'YYYY-MM-DD'), '어린이날');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2025-05-05', 'YYYY-MM-DD'), '부처님오신날');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2025-05-06', 'YYYY-MM-DD'), '쉬는 날 어린이날');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2025-06-03', 'YYYY-MM-DD'), '대통령 선거');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2025-06-06', 'YYYY-MM-DD'), '현충일');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2025-08-15', 'YYYY-MM-DD'), '광복절');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2025-10-03', 'YYYY-MM-DD'), '개천절');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2025-10-05', 'YYYY-MM-DD'), '추석 연휴');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2025-10-06', 'YYYY-MM-DD'), '추석');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2025-10-07', 'YYYY-MM-DD'), '추석 연휴');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2025-10-08', 'YYYY-MM-DD'), '쉬는 날 추석 연휴');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2025-10-09', 'YYYY-MM-DD'), '한글날');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2025-12-25', 'YYYY-MM-DD'), '크리스마스');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2026-01-01', 'YYYY-MM-DD'), '새해첫날');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2026-02-16', 'YYYY-MM-DD'), '설날 연휴');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2026-02-17', 'YYYY-MM-DD'), '설날');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2026-02-18', 'YYYY-MM-DD'), '설날 연휴');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2026-03-01', 'YYYY-MM-DD'), '삼일절');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2026-03-02', 'YYYY-MM-DD'), '쉬는 날 삼일절');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2026-05-01', 'YYYY-MM-DD'), '노동절');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2026-05-05', 'YYYY-MM-DD'), '어린이날');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2026-05-24', 'YYYY-MM-DD'), '부처님오신날');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2026-05-25', 'YYYY-MM-DD'), '쉬는 날 부처님오신날');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2026-06-03', 'YYYY-MM-DD'), '지방선거일');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2026-06-06', 'YYYY-MM-DD'), '현충일');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2026-08-15', 'YYYY-MM-DD'), '광복절');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2026-08-17', 'YYYY-MM-DD'), '쉬는 날 광복절');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2026-09-24', 'YYYY-MM-DD'), '추석 연휴');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2026-09-25', 'YYYY-MM-DD'), '추석');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2026-09-26', 'YYYY-MM-DD'), '추석 연휴');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2026-10-03', 'YYYY-MM-DD'), '개천절');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2026-10-05', 'YYYY-MM-DD'), '쉬는 날 개천절');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2026-10-09', 'YYYY-MM-DD'), '한글날');
INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2026-12-25', 'YYYY-MM-DD'), '크리스마스');

commit;

INSERT INTO tblLocker VALUES (1, 1);
INSERT INTO tblLocker VALUES (2, 1);
INSERT INTO tblLocker VALUES (3, 1);
INSERT INTO tblLocker VALUES (4, 1);
INSERT INTO tblLocker VALUES (5, 1);
INSERT INTO tblLocker VALUES (6, 1);
INSERT INTO tblLocker VALUES (7, 1);
INSERT INTO tblLocker VALUES (8, 1);
INSERT INTO tblLocker VALUES (9, 1);
INSERT INTO tblLocker VALUES (10, 1);
INSERT INTO tblLocker VALUES (11, 1);
INSERT INTO tblLocker VALUES (12, 1);
INSERT INTO tblLocker VALUES (13, 1);
INSERT INTO tblLocker VALUES (14, 1);
INSERT INTO tblLocker VALUES (15, 1);
INSERT INTO tblLocker VALUES (16, 1);
INSERT INTO tblLocker VALUES (17, 1);
INSERT INTO tblLocker VALUES (18, 1);
INSERT INTO tblLocker VALUES (19, 1);
INSERT INTO tblLocker VALUES (20, 1);
INSERT INTO tblLocker VALUES (21, 1);
INSERT INTO tblLocker VALUES (22, 1);
INSERT INTO tblLocker VALUES (23, 1);
INSERT INTO tblLocker VALUES (24, 1);
INSERT INTO tblLocker VALUES (25, 1);
INSERT INTO tblLocker VALUES (26, 1);
INSERT INTO tblLocker VALUES (27, 1);
INSERT INTO tblLocker VALUES (28, 1);
INSERT INTO tblLocker VALUES (29, 1);
INSERT INTO tblLocker VALUES (30, 1);
INSERT INTO tblLocker VALUES (31, 2);
INSERT INTO tblLocker VALUES (32, 2);
INSERT INTO tblLocker VALUES (33, 2);
INSERT INTO tblLocker VALUES (34, 2);
INSERT INTO tblLocker VALUES (35, 2);
INSERT INTO tblLocker VALUES (36, 2);
INSERT INTO tblLocker VALUES (37, 2);
INSERT INTO tblLocker VALUES (38, 2);
INSERT INTO tblLocker VALUES (39, 2);
INSERT INTO tblLocker VALUES (40, 2);
INSERT INTO tblLocker VALUES (41, 2);
INSERT INTO tblLocker VALUES (42, 2);
INSERT INTO tblLocker VALUES (43, 2);
INSERT INTO tblLocker VALUES (44, 2);
INSERT INTO tblLocker VALUES (45, 2);
INSERT INTO tblLocker VALUES (46, 2);
INSERT INTO tblLocker VALUES (47, 2);
INSERT INTO tblLocker VALUES (48, 2);
INSERT INTO tblLocker VALUES (49, 2);
INSERT INTO tblLocker VALUES (50, 2);
INSERT INTO tblLocker VALUES (51, 2);
INSERT INTO tblLocker VALUES (52, 2);
INSERT INTO tblLocker VALUES (53, 2);
INSERT INTO tblLocker VALUES (54, 2);
INSERT INTO tblLocker VALUES (55, 2);
INSERT INTO tblLocker VALUES (56, 2);
INSERT INTO tblLocker VALUES (57, 2);
INSERT INTO tblLocker VALUES (58, 2);
INSERT INTO tblLocker VALUES (59, 2);
INSERT INTO tblLocker VALUES (60, 2);
INSERT INTO tblLocker VALUES (61, 3);
INSERT INTO tblLocker VALUES (62, 3);
INSERT INTO tblLocker VALUES (63, 3);
INSERT INTO tblLocker VALUES (64, 3);
INSERT INTO tblLocker VALUES (65, 3);
INSERT INTO tblLocker VALUES (66, 3);
INSERT INTO tblLocker VALUES (67, 3);
INSERT INTO tblLocker VALUES (68, 3);
INSERT INTO tblLocker VALUES (69, 3);
INSERT INTO tblLocker VALUES (70, 3);
INSERT INTO tblLocker VALUES (71, 3);
INSERT INTO tblLocker VALUES (72, 3);
INSERT INTO tblLocker VALUES (73, 3);
INSERT INTO tblLocker VALUES (74, 3);
INSERT INTO tblLocker VALUES (75, 3);
INSERT INTO tblLocker VALUES (76, 3);
INSERT INTO tblLocker VALUES (77, 3);
INSERT INTO tblLocker VALUES (78, 3);
INSERT INTO tblLocker VALUES (79, 3);
INSERT INTO tblLocker VALUES (80, 3);
INSERT INTO tblLocker VALUES (81, 3);
INSERT INTO tblLocker VALUES (82, 3);
INSERT INTO tblLocker VALUES (83, 3);
INSERT INTO tblLocker VALUES (84, 3);
INSERT INTO tblLocker VALUES (85, 3);
INSERT INTO tblLocker VALUES (86, 3);
INSERT INTO tblLocker VALUES (87, 3);
INSERT INTO tblLocker VALUES (88, 3);
INSERT INTO tblLocker VALUES (89, 3);
INSERT INTO tblLocker VALUES (90, 3);
INSERT INTO tblLocker VALUES (91, 4);
INSERT INTO tblLocker VALUES (92, 4);
INSERT INTO tblLocker VALUES (93, 4);
INSERT INTO tblLocker VALUES (94, 4);
INSERT INTO tblLocker VALUES (95, 4);
INSERT INTO tblLocker VALUES (96, 4);
INSERT INTO tblLocker VALUES (97, 4);
INSERT INTO tblLocker VALUES (98, 4);
INSERT INTO tblLocker VALUES (99, 4);
INSERT INTO tblLocker VALUES (100, 4);
INSERT INTO tblLocker VALUES (101, 4);
INSERT INTO tblLocker VALUES (102, 4);
INSERT INTO tblLocker VALUES (103, 4);
INSERT INTO tblLocker VALUES (104, 4);
INSERT INTO tblLocker VALUES (105, 4);
INSERT INTO tblLocker VALUES (106, 4);
INSERT INTO tblLocker VALUES (107, 4);
INSERT INTO tblLocker VALUES (108, 4);
INSERT INTO tblLocker VALUES (109, 4);
INSERT INTO tblLocker VALUES (110, 4);
INSERT INTO tblLocker VALUES (111, 4);
INSERT INTO tblLocker VALUES (112, 4);
INSERT INTO tblLocker VALUES (113, 4);
INSERT INTO tblLocker VALUES (114, 4);
INSERT INTO tblLocker VALUES (115, 4);
INSERT INTO tblLocker VALUES (116, 4);
INSERT INTO tblLocker VALUES (117, 5);
INSERT INTO tblLocker VALUES (118, 5);
INSERT INTO tblLocker VALUES (119, 5);
INSERT INTO tblLocker VALUES (120, 5);
INSERT INTO tblLocker VALUES (121, 5);
INSERT INTO tblLocker VALUES (122, 5);
INSERT INTO tblLocker VALUES (123, 5);
INSERT INTO tblLocker VALUES (124, 5);
INSERT INTO tblLocker VALUES (125, 5);
INSERT INTO tblLocker VALUES (126, 5);
INSERT INTO tblLocker VALUES (127, 5);
INSERT INTO tblLocker VALUES (128, 5);
INSERT INTO tblLocker VALUES (129, 5);
INSERT INTO tblLocker VALUES (130, 5);
INSERT INTO tblLocker VALUES (131, 5);
INSERT INTO tblLocker VALUES (132, 5);
INSERT INTO tblLocker VALUES (133, 5);
INSERT INTO tblLocker VALUES (134, 5);
INSERT INTO tblLocker VALUES (135, 5);
INSERT INTO tblLocker VALUES (136, 5);
INSERT INTO tblLocker VALUES (137, 5);
INSERT INTO tblLocker VALUES (138, 5);
INSERT INTO tblLocker VALUES (139, 5);
INSERT INTO tblLocker VALUES (140, 5);
INSERT INTO tblLocker VALUES (141, 5);
INSERT INTO tblLocker VALUES (142, 5);
INSERT INTO tblLocker VALUES (143, 6);
INSERT INTO tblLocker VALUES (144, 6);
INSERT INTO tblLocker VALUES (145, 6);
INSERT INTO tblLocker VALUES (146, 6);
INSERT INTO tblLocker VALUES (147, 6);
INSERT INTO tblLocker VALUES (148, 6);
INSERT INTO tblLocker VALUES (149, 6);
INSERT INTO tblLocker VALUES (150, 6);
INSERT INTO tblLocker VALUES (151, 6);
INSERT INTO tblLocker VALUES (152, 6);
INSERT INTO tblLocker VALUES (153, 6);
INSERT INTO tblLocker VALUES (154, 6);
INSERT INTO tblLocker VALUES (155, 6);
INSERT INTO tblLocker VALUES (156, 6);
INSERT INTO tblLocker VALUES (157, 6);
INSERT INTO tblLocker VALUES (158, 6);
INSERT INTO tblLocker VALUES (159, 6);
INSERT INTO tblLocker VALUES (160, 6);
INSERT INTO tblLocker VALUES (161, 6);
INSERT INTO tblLocker VALUES (162, 6);
INSERT INTO tblLocker VALUES (163, 6);
INSERT INTO tblLocker VALUES (164, 6);
INSERT INTO tblLocker VALUES (165, 6);
INSERT INTO tblLocker VALUES (166, 6);
INSERT INTO tblLocker VALUES (167, 6);
INSERT INTO tblLocker VALUES (168, 6);

select * from tbllocker;

commit;

DROP TABLE tblcourseSubjectMapping CASCADE CONSTRAINTS;

CREATE TABLE tblCourseSubjectMapping (
	courseSubjectMappingNum	number		NOT NULL PRIMARY KEY,
	openCourseNum	          number		NOT NULL,
	textBookNum	                    number		NOT NULL,
	subjectNum	                    number		NOT NULL,
    subjectOrder                  number       not null,
	courseSubjectStartDate	              date		  NULL,
    courseSubjectEndDate                date           Null,
	CONSTRAINT FK_tblOpenCourse_TO_tblCourseSubjectMapping_1 FOREIGN KEY (openCourseNum) REFERENCES tblOpenCourse (openCourseNum),
	CONSTRAINT FK_tblTextBook_TO_tblCourseSubjectMapping_1 FOREIGN KEY (textBookNum) REFERENCES tblTextBook (textBookNum),
	CONSTRAINT FK_tblSubject_TO_tblCourseSubjectMapping_1 FOREIGN KEY (subjectNum) REFERENCES tblSubject (subjectNum)
);
DROP SEQUENCE seqOpenCourse;
CREATE SEQUENCE seqOpenCourse
START WITH 1
INCREMENT BY 1
NOCACHE;

SET DEFINE OFF;
INSERT INTO tblOpenCourse VALUES (seqopencourse.nextval, 1, 1, 'Java & Spring 기반 백엔드 개발자 양성과정', TO_DATE('2025-08-01', 'YYYY-MM-DD') ,NULL);
INSERT INTO tblOpenCourse VALUES (seqopencourse.nextval, 2, 2, 'Java & Spring 기반 백엔드 개발자 양성과정', TO_DATE('2025-08-01', 'YYYY-MM-DD') ,NULL);
INSERT INTO tblOpenCourse VALUES (seqopencourse.nextval, 3, 3, 'Python 기반 AI 데이터 분석 전문가 과정', TO_DATE('2025-08-01', 'YYYY-MM-DD') ,NULL);
INSERT INTO tblOpenCourse VALUES (seqopencourse.nextval, 4, 4, 'React & Node.js 풀스택 웹개발 마스터 과정', TO_DATE('2025-08-01', 'YYYY-MM-DD') ,NULL);
INSERT INTO tblOpenCourse VALUES (seqopencourse.nextval, 5, 5, 'Docker & AWS 클라우드 DevOps 엔지니어 과정', TO_DATE('2025-08-01', 'YYYY-MM-DD') ,NULL);
INSERT INTO tblOpenCourse VALUES (seqopencourse.nextval, 6, 6, 'Docker & AWS 클라우드 DevOps 엔지니어 과정', TO_DATE('2025-08-01', 'YYYY-MM-DD') ,NULL);
INSERT INTO tblOpenCourse VALUES (seqopencourse.nextval, 1, 1, 'Java & Spring 기반 백엔드 개발자 양성과정', TO_DATE('2025-01-01', 'YYYY-MM-DD') ,NULL);

select * from tblopencourse;
commit;

UPDATE tblOpenCourse SET openCourseStartDate = TO_DATE('2025-06-09', 'YYYY-MM-DD') WHERE openCourseNum = 1;
UPDATE tblOpenCourse SET openCourseStartDate = TO_DATE('2025-05-09', 'YYYY-MM-DD') WHERE openCourseNum = 2;
UPDATE tblOpenCourse SET openCourseStartDate = TO_DATE('2025-05-01', 'YYYY-MM-DD') WHERE openCourseNum = 3;
UPDATE tblOpenCourse SET openCourseStartDate = TO_DATE('2025-04-01', 'YYYY-MM-DD') WHERE openCourseNum = 4;
UPDATE tblOpenCourse SET openCourseStartDate = TO_DATE('2025-03-10', 'YYYY-MM-DD') WHERE openCourseNum = 5;
UPDATE tblOpenCourse SET openCourseStartDate = TO_DATE('2025-04-21', 'YYYY-MM-DD') WHERE openCourseNum = 6;

commit;
DROP SEQUENCE seqCourseSubjectMapping;
CREATE SEQUENCE seqCourseSubjectMapping
START WITH 1
INCREMENT BY 1
NOCACHE;

INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 1, 1, 1, 1, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 1, 2, 2, 2, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 1, 6, 6, 3, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 1, 16, 16, 4, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 1, 12, 12, 5, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 1, 3, 3, 6, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 1, 4, 4, 7, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 1, 9, 9, 8, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 1, 19, 19, 9, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 1, 5, 5, 10, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 2, 1, 1, 1, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 2, 2, 2, 2, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 2, 6, 6, 3, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 2, 16, 16, 4, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 2, 12, 12, 5, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 2, 3, 3, 6, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 2, 4, 4, 7, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 2, 9, 9, 8, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 2, 19, 19, 9, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 2, 5, 5, 10, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 3, 15, 15, 1, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 3, 16, 16, 2, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 3, 10, 10, 3, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 3, 12, 12, 4, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 3, 3, 3, 5, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 3, 4, 4, 6, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 3, 17, 17, 7, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 3, 18, 18, 8, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 3, 5, 5, 9, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 3, 9, 9, 10, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 4, 6, 6, 1, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 4, 8, 8, 2, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 4, 3, 3, 3, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 4, 4, 4, 4, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 4, 1, 1, 5, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 4, 19, 19, 6, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 4, 2, 2, 7, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 4, 5, 5, 8, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 4, 18, 18, 9, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 4, 10, 10, 10, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 5, 7, 7, 1, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 5, 13, 13, 2, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 5, 14, 14, 3, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 5, 20, 20, 4, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 5, 6, 6, 5, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 5, 8, 8, 6, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 5, 1, 1, 7, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 5, 2, 2, 8, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 5, 12, 12, 9, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 5, 3, 3, 10, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 6, 7, 7, 1, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 6, 13, 13, 2, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 6, 14, 14, 3, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 6, 20, 20, 4, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 6, 6, 6, 5, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 6, 8, 8, 6, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 6, 1, 1, 7, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 6, 2, 2, 8, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 6, 12, 12, 9, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 6, 3, 3, 10, NULL, NULL);
INSERT INTo tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 7, 1, 1, 1, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 7, 2, 2, 2, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 7, 6, 6, 3, NULL, NULL);
INSERT INTO tblCoursesubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 7, 16, 16, 4, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 7, 12, 12, 5, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 7, 3, 3, 6, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 7, 4, 4, 7, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 7, 9, 9, 8, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 7, 19, 19, 9, NULL, NULL);
INSERT INTO tblCourseSubjectMapping VALUES (seqCourseSubjectMapping.NEXTVAL, 7, 5, 5, 10, NULL, NULL);


select * from tblsubject;
select * from tblopencourse;
select * from tblCourseSubjectMapping;
delete from tblcoursestudentmapping;
drop sequence seqCourseStudentMapping;
create sequence seqCourseStudentMapping;
delete from tblbookreceipt;
drop sequence seqBookReceipt;
create sequence seqBookReceipt;
delete from tblopencourse;
delete from tblCourseSubjectMapping;
commit;
-- 30일짜리 과목들을 20일로 변경
UPDATE tblSubject
SET subjectDuration = 20
WHERE subjectDuration = 30;

-- 15일짜리 과목들을 10일로 변경
UPDATE tblSubject
SET subjectDuration = 10
WHERE subjectDuration = 15;


SELECT getEndDate(TO_DATE('2025-06-09', 'YYYY-MM-DD'), 30) FROM dual;

-- 1. 날짜 계산 함수 (주말 + 공휴일 제외)
CREATE OR REPLACE FUNCTION getEndDate(p_startDate DATE, p_days NUMBER)
RETURN DATE
IS
  v_count NUMBER := 0;
  v_date  DATE := p_startDate;
  v_isHoliday NUMBER;
BEGIN
  WHILE v_count < p_days LOOP
    SELECT COUNT(*) INTO v_isHoliday
    FROM tblHoliday
    WHERE holidayDate = v_date;

    IF TO_CHAR(v_date, 'DY', 'NLS_DATE_LANGUAGE=ENGLISH') NOT IN ('SAT', 'SUN')
       AND v_isHoliday = 0
    THEN
      v_count := v_count + 1;
    END IF;

    v_date := v_date + 1;
  END LOOP;
  RETURN v_date;
END;
/

-- 1.수정 주말/공휴일 고려 없이 날짜만 단순히 더함
CREATE OR REPLACE FUNCTION getEndDate(p_startDate DATE, p_days NUMBER)
RETURN DATE
IS
BEGIN
  RETURN p_startDate + (p_days - 1);
END;
/

-- 2. 전체 과정 반복해서 업데이트하는 PL/SQL 블록
DECLARE
  v_courseNum     tblOpenCourse.openCourseNum%TYPE;
  v_startDate     DATE;
  v_currentDate   DATE;
  v_endDate       DATE;
  v_lastEndDate   DATE;
  v_duration      NUMBER;
BEGIN
  FOR course_rec IN (
    SELECT openCourseNum, openCourseStartDate
    FROM tblOpenCourse
    WHERE openCourseStartDate IS NOT NULL
  ) LOOP

    v_courseNum := course_rec.openCourseNum;
    v_startDate := course_rec.openCourseStartDate;
    v_currentDate := v_startDate;

    -- 각 과정의 과목 반복
    FOR rec IN (
      SELECT courseSubjectMappingNum, subjectNum
      FROM tblCourseSubjectMapping
      WHERE openCourseNum = v_courseNum
      ORDER BY subjectOrder
    ) LOOP
      -- 과목별 수업일수 가져오기
      SELECT subjectDuration INTO v_duration
      FROM tblSubject
      WHERE subjectNum = rec.subjectNum;

      -- 과목 종료일 계산
      v_endDate := getEndDate(v_currentDate, v_duration);

      -- 과목 일정 업데이트
      UPDATE tblCourseSubjectMapping
      SET courseSubjectStartDate = v_currentDate,
          courseSubjectEndDate = v_endDate
      WHERE courseSubjectMappingNum = rec.courseSubjectMappingNum;

      v_currentDate := v_endDate;      -- 다음 과목의 시작일 갱신
      v_lastEndDate := v_endDate;      -- 마지막 종료일 백업
    END LOOP;

    -- 과정 종료일 업데이트
    UPDATE tblOpenCourse
    SET openCourseEndDate = v_lastEndDate
    WHERE openCourseNum = v_courseNum;
  END LOOP;

  COMMIT;
END;
/
--2.수정 전체 과정 반복 업데이트 프로시저
BEGIN
  FOR course_rec IN (
    SELECT openCourseNum, openCourseStartDate
    FROM tblOpenCourse
    WHERE openCourseStartDate IS NOT NULL
  ) LOOP
    DECLARE
      v_courseNum     tblOpenCourse.openCourseNum%TYPE := course_rec.openCourseNum;
      v_startDate     DATE := course_rec.openCourseStartDate;
      v_currentDate   DATE := course_rec.openCourseStartDate;
      v_endDate       DATE;
      v_lastEndDate   DATE;
      v_duration      NUMBER;
    BEGIN
      FOR rec IN (
        SELECT courseSubjectMappingNum, subjectNum
        FROM tblCourseSubjectMapping
        WHERE openCourseNum = v_courseNum
        ORDER BY subjectOrder
      ) LOOP
        SELECT subjectDuration INTO v_duration
        FROM tblSubject
        WHERE subjectNum = rec.subjectNum;

        v_endDate := getEndDate(v_currentDate, v_duration);

        UPDATE tblCourseSubjectMapping
        SET courseSubjectStartDate = v_currentDate,
            courseSubjectEndDate = v_endDate
        WHERE courseSubjectMappingNum = rec.courseSubjectMappingNum;

        v_currentDate := v_endDate + 1;  -- 다음 과목 시작일은 하루 뒤
        v_lastEndDate := v_endDate;
      END LOOP;

      -- 과정 종료일 갱신
      UPDATE tblOpenCourse
      SET openCourseEndDate = v_lastEndDate
      WHERE openCourseNum = v_courseNum;

    END;
  END LOOP;

  COMMIT;
END;
/


select * from tblsubject;
select * from tblopencourse;
select * from tblCourseSubjectMapping;

UPDATE tblSubject SET subjectDuration = 16 WHERE subjectNum = 1;
UPDATE tblSubject SET subjectDuration = 16 WHERE subjectNum = 2;
UPDATE tblSubject SET subjectDuration = 17 WHERE subjectNum = 3;
UPDATE tblSubject SET subjectDuration = 18 WHERE subjectNum = 4;
UPDATE tblSubject SET subjectDuration = 18 WHERE subjectNum = 5;
UPDATE tblSubject SET subjectDuration = 16 WHERE subjectNum = 6;
UPDATE tblSubject SET subjectDuration = 16 WHERE subjectNum = 7;
UPDATE tblSubject SET subjectDuration = 17 WHERE subjectNum = 8;
UPDATE tblSubject SET subjectDuration = 18 WHERE subjectNum = 9;
UPDATE tblSubject SET subjectDuration = 20 WHERE subjectNum = 10;
UPDATE tblSubject SET subjectDuration = 17 WHERE subjectNum = 12;
UPDATE tblSubject SET subjectDuration = 16 WHERE subjectNum = 13;
UPDATE tblSubject SET subjectDuration = 16 WHERE subjectNum = 14;
UPDATE tblSubject SET subjectDuration = 31 WHERE subjectNum = 15;
UPDATE tblSubject SET subjectDuration = 18 WHERE subjectNum = 16;
UPDATE tblSubject SET subjectDuration = 34 WHERE subjectNum = 17;
UPDATE tblSubject SET subjectDuration = 20 WHERE subjectNum = 18;
UPDATE tblSubject SET subjectDuration = 17 WHERE subjectNum = 19;
UPDATE tblSubject SET subjectDuration = 16 WHERE subjectNum = 20;
COMMIT;

INSERT INTO tblHoliday VALUES (seqHoliday.NEXTVAL, TO_DATE('2025-08-08', 'YYYY-MM-DD'), '학원창립일');

commit;
select * from tblcoursestudentmapping;

INSERT INTO tblAttendanceCategory VALUES (1, 출석, 0);
INSERT INTO tblAttendanceCategory VALUES (2, 결석, -1);
INSERT INTO tblAttendanceCategory VALUES (3, 조퇴, -0.25);
INSERT INTO tblAttendanceCategory VALUES (4, 출석인정, 0);
INSERT INTO tblAttendanceCategory VALUES (5, 지각, -0.25);

