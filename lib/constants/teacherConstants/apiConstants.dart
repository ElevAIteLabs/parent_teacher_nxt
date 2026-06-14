// const String apiBaseUrl = 'https://test.estudent.tech/api/';
// const String apiBaseUrl = 'https://app.estudent.tech/api/';
// const String apiBaseUrl = 'https://app.nxtschools.com/api/';
// const String apiBaseUrl = 'http://192.168.6.253/Nxt_backend/api/';
const String apiBaseUrl = 'https://app.nxtschools.com/api/';

// Base URL for api/v1/... routes (api.nxtschools.com backend)
// const String newApiBaseUrl = 'http://192.168.6.253/Nxt_backend/';
// const String newApiBaseUrl = 'http://192.168.6.253/api.nxtschools.com/';
const String newApiBaseUrl = 'https://api.nxtschools.com/';
//Teacher Login Apis

const String SEND_OTP = 'teacher/send-otp';
const String VERIFY_OTP = 'teacher/verify-otp';
const String  CHECK_API = 'teacher/check?auth_code=';
const String SIGNUP_FORM = 'teacher/signup';
const String LOG_OUT = 'teacher/logout?auth_code=';
const String NOTIFICATIONS = 'teacher/my-notification?auth_code=';
const String NOTIFICATIONSDETAILS = 'leave-management/leave-detail?auth_code=';
const String NOTIFICATIONSDETAILSNOTICE = 'teacher/notice-details?auth_code=';

//Teacher Profile Apis

const String UPDATE_PROFILE = 'teacher/update-profile?auth_code=';
const String PROFILE = 'teacher/teacher-profile?auth_code=';
const String STUDENT_PROFILE = 'teacher/student-details-by-id?auth_code=';

//Teacher Timetable Apis
const String TIMETABLE = 'teacher/time-table?auth_code=';
const String CLASS_WISE_TIMETABLE = 'teacher/class-wise-time-table?auth_code=';
const String NEXT_CLASS = 'teacher/next-class?auth_code=';

// Child Assessment

const String CHILD_A_STUDENT_LIST = "child-assessment/teacher-has-student?auth_code=";

//markSheetApis
const String MARKSHEET = "exam-management/teacher-class?auth_code=";
const String SECTION = "exam-management/teacher-sections?auth_code=";
const String EXAM_TYPE = "exam-management/exams?auth_code=";
const String EXAM_SUBJECT = "exam-management/subjects?auth_code=";
const String STUDENT_LIST = "exam-management/students?auth_code=";
const String MARK_ABSENT = "exam-management/mark-absent?auth_code=";
const String MARK_PERCENT = "exam-management/update-marks?auth_code=";
const String SUBMIT_MARKSHEET = "exam-management/update-grade-and-answersheet?auth_code=";
const String UPDATE_MARK = "exam-management/update-marks-sheet?auth_code=";
// Teacher library books Api
const String TEACHER_LIBRARY_BOOKS = 'library-management/issue-books-details?auth_code=';

//Attendence Apis

const String START_CLASS = 'teacher/student-class-attendance-start?auth_code=';
const String STUDENT_CLASS_ATTENDENCE_LIST = 'teacher/student-class-attendance-list?auth_code=';
const String TEACHER_CLASS_SECTION = 'teacher/class-and-section?auth_code=';
const String TEACHER_SUBMIT_ATTENDENCE = 'teacher/submit-day-attendance?auth_code=';
const String CLASS_WISE_ATTENDANCE = 'teacher/class-wise-attendance?auth_code=';
const String SUBJECTS_LIST_BY_SECTION_ID = 'teacher/get-subjects-by-section-id?auth_code=';
const String TYPES_OF_LEAVES = 'leave-management/get-leave-types?auth_code=';
const String LEAVE_HISTORY = 'leave-management/get-leave-history?auth_code=';
const String APPLY_LEAVE = 'leave-management/apply-for-leave?auth_code=';
const String REAPPLY_LEAVE = 'leave-management/edit-leave?auth_code=';
const String CANCEL_LEAVE = 'leave-management/cancel-leave?auth_code=';

//leave report apis

const String ALL_LEAVE_REQUESTS = 'teacher/leave-requests?auth_code=';
const String REJECT_LEAVE_REQUEST = 'teacher/reject-leave-request?auth_code=';
const String ACCEPT_LEAVE_REQUEST = 'teacher/accept-leave-request?auth_code=';

//dairy apis
const String WRITE_DAIRY = 'teacher/write-dairy?auth_code=';
const String CHECK_DAIRY = 'teacher/check-dairy?auth_code=';
const String LIST_DAIRY = 'teacher/dairy-list?auth_code=';
const String CLASS_WISE_DAIRY_LIST = 'teacher/class-wise-dairy?auth_code=';
const String STUDENT_LIST_CLASS_BY_SECTION = 'teacher/student-list-by-class-and-section?auth_code=';

// notice board apis

const String NOTICE_BOARD = 'teacher/notice-board?auth_code=';

// birthday api
const String TODAY_BIRTHDAYS = 'teacher/today-birthdays?auth_code=';
const String CLASS_WISE_BITHDAYS = 'teacher/today-birthdays-class-wise?auth_code=';
//special days
const String SPECIAL_DAYS = 'teacher/special-days?auth_code=';

//assignment api
const String ASSIGNMENT_LIST = 'teacher/list-assessment?auth_code=';
const String CLASS_WISE_ASSIGNMENT_LIST = 'teacher/class-wise-assignment?auth_code=';
const String WRITE_ASSIGNMENT = 'teacher/write-assessment?auth_code=';
const String CHECK_ASSIGNMENT = 'teacher/check-assessment?auth_code=';
const String CHECK_ASSIGNMENT_MERIT = 'child-assessment/get-student-merits?auth_code=';
const String UPDATE_MARIT = "child-assessment/update-student-merits?auth_code=";
const String CHECK_ASSESMENT_STUUDENT_DATA = 'child-assessment/get-student-merit-details?auth_code=';
const String CHECK_ASSESSMENT_SUBJECT_DATA = 'child-assessment/exam-list?auth_code=';
const String CHECK_ASSESSMENT_UPDATED_DATA = 'child-assessment/check-marks?auth_code=';

//notice api
const String WRITE_NOTICE = 'teacher/write-notice?auth_code=';

//student search api
const String STUDENT_SEARCH = 'teacher/student-search?auth_code=';
const String MARK_ATTENDANCE = 'teacher/mark-attendance?auth_code=';
const String CLOCK_OUT = 'teacher/check-out?auth_code=';
const String EXAMS = 'teacher/exams?auth_code=';
const String UPLOAD_MARK_SHEET = 'teacher/upload-mark-sheet?auth_code=';
const String STUDENT_LIST_BY_CLASS = 'teacher/student-list-by-classwise?auth_code=';
const String EXAM_RESULT_BY_STUDENT_ID = 'teacher/exam-result-by-student-id?auth_code=';

// payroll

const String PAYROLL = 'teacher/teacher-payroll-details?auth_code=';

//clear notification 

const String CLEAR_NOTIFICATION = 'teacher/clear-notifications?auth_code=';
const String ALL_NOTICES = 'teacher/all-notices?auth_code=';


 const String REGISTER_STUDENT = 'api/v1/teacher/register-student';
 const String VERIFY_STUDENT = 'api/v1/teacher/verify-student';
