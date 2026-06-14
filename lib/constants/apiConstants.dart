//Base Url

// const String apiBaseUrl = 'https://test.estudent.tech/api/';
// const String apiBaseUrl = 'https://app.estudent.tech/api/';
// const String apiBaseUrl = 'http://10.113.210.196/Nxt_backend/api/';
// const String apiBaseUrl = 'http://192.168.6.253/Nxt_backend/api/';
const String apiBaseUrl = 'https://app.nxtschools.com/api/';

// Base URL for api/v1/... routes
// const String newApiBaseUrl = 'http://192.168.6.253/Nxt_backend/';
const String newApiBaseUrl = 'https://api.nxtschools.com/';

//Parent Apis
const String SEND_OTP = 'parent/send-otp';
const String VERIFY_OTP = 'parent/verify-otp';  
const String CHECK_API = 'parent/check?auth_code=';
const String SIGNUP_FORM = 'parent/add-user-detail?auth_code=';
const String UPDATE_PROFILE = 'parent/view-profile?auth_code=';
const String LOGOUT = 'parent/logout?auth_code=';
const String STUDENT_HOSTEL_DETAILS =
    'hostel-management/get-hostel-details?auth_code=';
const String STUDENT_LIBRARY_BOOKS_DETAILS =
    'library-management/parent-issue-books-details?auth_code=';
const String STUDENT_CERTIFICATES =
    'studentcertificates/generated-certificate-details?auth_code=';
const String BANNERS = 'store/banners?auth_code=';
const String UPDATE_LAT_LONG = 'bus-driver/update-lat-lng?auth_code=';
const String STUDENT_DETAILS = 'parent/student-details?auth_code=';
const String PARENT_STUDENT_DETAILS =
    'parent/get-parent-student-details?auth_code=';
const String GET_MESS = 'parent/mess-menu?auth_code=';
const String STUDENT_ATTENDANCE = 'parent/date-attandance?auth_code=';
// http://localhost/Estudent_backend/api/parent/date-attandance?auth_code=sJl5zhZ5xD3gFQfsmZwGX4aAXbrp0dp9
const String STUDENT_PROFILE = 'parent/student-profile?auth_code=';
const String PARENT_PROFILE = 'parent/parent-profile?auth_code=';

const String BUS_ROUTE = 'parent/bus-route?auth_code=';
const String BUS_DETAILS_BY_ID = 'parent/bus-details-by-id?auth_code=';
const String BUS_STUDENTS_ATTENDENCE =
    'parent/bus-student-attendance?auth_code=';
const String FEE_PAYMENT_HISTORY = 'parent/fee-payment-history?auth_code=';
const String FEE_PAYMENT_STRUCTURE = 'parent/fee-structure?auth_code=';

const String VIEW_DAIRY = 'parent/view-dairy?auth_code=';
// Time Table
const String TIME_TABLE = 'parent/student-class-time-table?auth_code=';

//Fee Details

const String FEE_DETAILS = 'parent/total-and-balance-fee?auth_code=';
const String FEE_TYPE = 'parent/fee-type?auth_code=';
const String PAY_FEE = 'parent/pay-fee?auth_code=';
const String PAY_NOW = 'parent/pay-now?auth_code=';
const String FEE_DOWNLOAD = 'parent/download-fee-recept?auth_code=';

//RazorPay
const String RAZORPAY_ORDER = 'parent/create-payment?auth_code=';
const String RAZORPAY_KEYS = 'parent/get-razorpay-keys?auth_code=';

//NOTIFICATIONS
const String NOTIFICATIONS = 'parent/my-notifications?auth_code=';
const String NOTIFICATIONSLEAVE = 'parent/leave-notice-details?auth_code=';
const String NOTIFICATIONSNOTICE = 'teacher/notice-details?auth_code=';
//  LEAVE REPORTS
const String LEAVE_TYPES = 'parent/leave-types?auth_code=';

const String CLASS_TEACHER = 'parent/get-class-teacher?auth_code=';
const String LEAVE_REQUEST = 'parent/leave-request?auth_code=';
const String LEAVE_REPORT = 'parent/leave-reports?auth_code=';

// ATTENDENCE
const String ATTENDANCE = 'parent/student-class-attendance-list?auth_code=';
// DAIRY
const String DAIRY = 'parent/dairy-list?auth_code=';
const String MARK_AS_READ = 'parent/mark-as-complete?auth_code=';

// Assignment
const String ASSIGNMENT_LIST = 'parent/assessment-list?auth_code=';
const String VIEW_ASSIGNMENT = 'parent/view-assessment?auth_code=';
const String MARK_AS_COMPLETE = 'parent/mark-as-complete-assessment?auth_code=';

//PayFee
const String FEE_PAY_NOW = 'parent/pay-now?auth_code=';
const String DOWNLOAD_FEE_PAY_RECEIPT = 'parent/download-fee-recept?auth_code=';

//Notice_board
const String NOTICE_BOARD = 'parent/notice-board?auth_code=';
const String UP_COMING_ASSESSMENT_LIST =
    'parent/upcoming-assessment-list?auth_code=';
const String UP_COMING_DAIRY = 'parent/upcoming-dairy-list?auth_code=';
const String SPECIAL_DAYS = 'parent/special-days?auth_code=';
const String EXAMS = 'parent/exam-result-by-student-id?auth_code=';
const String EXAM_MARKSHEET = 'parent/exam-marksheet?auth_code=';

// New API'S parent with new base url
const String FEE_STRUCTURE =
    'api/v1/parent/fee-structure';
const String FULL_PAYMENT =
    'api/v1/parent/full-payment';
const String CAPTURE_PAYMENT =
    'api/v1/parent/capture-payment';
const String PARTIAL_PAYMENT =
    'api/v1/parent/partial-payment';
    //NEW API
const String PARENT_EXAM_LIST =
    'parent/exam-list?auth_code=';

const String PARENT_EXAM_RESULTTABLE =
    'parent/exam-results?auth_code=';

// const String PARENT_EXAM_MARKSHEETDDOWNLOAD =
//     'http://10.113.210.196/Nxt_backend/site/generate-exam-wise-marksheet';
// const String PARENT_EXAM_MARKSHEETDDOWNLOAD =
//     'https://app.estudent.tech/site/generate-exam-wise-marksheet';
const String PARENT_EXAM_MARKSHEETDDOWNLOAD =
    'https://app.nxtschools.com/site/generate-exam-wise-marksheet';
const String APPTYPE_BANNERS =
    'api/v1/admin/events/app-banners';

const String ACTIVE_BANNERS =
    'management/get-active-banners';



    // Teacher exam management (PHP backend)
const String GET_MARKS_DIVISION =
 'exam-management/get-marks-devision?auth_code=';

const String UPDATE_MARKS =
    'exam-management/update-marks?auth_code=';

const String UPDATE_TOTAL_MARKS =
    'exam-management/submit?auth_code=';
  
// const String TEACHER_CHECK_OUT_TEST = 'teacher/check-out-test';
// const String TEACHER_CHECK_OUT_ANOTHER = 'teacher/check-out-another';
const String CLEAR_NOTIFICATION = 'parent/delete-notifications?auth_code=';
const String ALL_NOTICES = 'parent/all-notices?auth_code=';
const String REGISTER_STUDENT = 'api/v1/teacher/register-student';

 
