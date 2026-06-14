import 'package:NXT_School_managment_teacher_parent/api_services/userApi.dart';
import 'package:NXT_School_managment_teacher_parent/constants/constants.dart';
import 'package:NXT_School_managment_teacher_parent/constants/imageConstant.dart';
import 'package:NXT_School_managment_teacher_parent/globalFuctions/globalFunctions.dart';
import 'package:NXT_School_managment_teacher_parent/responsive.dart';
import 'package:NXT_School_managment_teacher_parent/views/assessments/assessments.dart';
import 'package:NXT_School_managment_teacher_parent/views/dairy/dairyPage.dart';
import 'package:NXT_School_managment_teacher_parent/views/homePage/components/noticeBoard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:sizer/sizer.dart';

class ParentSearch extends StatefulWidget {
  const ParentSearch({Key? key, this.studntDetails}) : super(key: key);
  final studntDetails;

  @override
  State<ParentSearch> createState() => _ParentSearchState();
}

class _ParentSearchState extends State<ParentSearch>
    with SingleTickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  late TabController _tabController;

  List _allNotices = [];
  List _allAssignments = [];
  List _allDiary = [];

  List _filteredNotices = [];
  List _filteredAssignments = [];
  List _filteredDiary = [];

  bool _isLoading = true;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadAll();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadAll() async {
    setState(() => _isLoading = true);
    final studentId = widget.studntDetails?['student_id']?.toString() ?? '';
    final results = await Future.wait<dynamic>([
      UserAPI().getNoticeBoardDetails(context, studentId),
      UserAPI().getUpcomingAssessmentList(context, studentId),
      UserAPI().getUpcomingDairy(context, studentId),
    ]);

    final noticeRes = results[0];
    final assignRes = results[1];
    final dairyRes = results[2];

    setState(() {
      _allNotices =
          (noticeRes != null && noticeRes['status'] == 'OK') ? noticeRes['details'] ?? [] : [];
      _allAssignments =
          (assignRes != null && assignRes['status'] == 'OK') ? assignRes['details'] ?? [] : [];
      _allDiary =
          (dairyRes != null && dairyRes['status'] == 'OK') ? dairyRes['details'] ?? [] : [];
      _isLoading = false;
      _applyFilter(_query);
    });
  }

  void _applyFilter(String query) {
    final q = query.toLowerCase();
    setState(() {
      _query = q;
      if (q.isEmpty) {
        _filteredNotices = List.from(_allNotices);
        _filteredAssignments = List.from(_allAssignments);
        _filteredDiary = List.from(_allDiary);
      } else {
        _filteredNotices = _allNotices.where((n) {
          final title = (n['title'] ?? '').toString().toLowerCase();
          final desc = (n['description'] ?? '').toString().toLowerCase();
          return title.contains(q) || desc.contains(q);
        }).toList();

        _filteredAssignments = _allAssignments.where((a) {
          final details = a['assignment_details'] ?? {};
          final subject = (details['subject_name'] ?? '').toString().toLowerCase();
          final assessment = (details['assessment'] ?? '').toString().toLowerCase();
          return subject.contains(q) || assessment.contains(q);
        }).toList();

        _filteredDiary = _allDiary.where((d) {
          final details = d['student_dairy_details'] ?? {};
          final subject = (details['subject'] ?? '').toString().toLowerCase();
          final dairy = (details['dairy'] ?? '').toString().toLowerCase();
          return subject.contains(q) || dairy.contains(q);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tBackgraundColor,
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        backgroundColor: tWhite,
        automaticallyImplyLeading: false,
        leading: GestureDetector(
          onTap: () => Estu.navigateBack(context),
          child: Container(
            margin: EdgeInsets.all(12),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(4)),
            child: Image.asset(Images.ARROWLEFT, color: tPrimaryColor, scale: 4),
          ),
        ),
        title: Text(
          'Search',
          style: GoogleFonts.nunito(
            color: tBlack,
            fontSize: isTab(context) ? 10.sp : 14.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          labelColor: tPrimaryColor,
          unselectedLabelColor: tGray,
          indicatorColor: tPrimaryColor,
          labelStyle: GoogleFonts.nunito(
            fontWeight: FontWeight.w600,
            fontSize: isTab(context) ? 8.sp : 10.sp,
          ),
          tabs: const [
            Tab(text: 'Notices'),
            Tab(text: 'Assignments'),
            Tab(text: 'Diary'),
          ],
        ),
      ),
      body: _isLoading
          ? Center(child: SpinKitThreeBounce(color: tPrimaryColor, size: 30))
          : Column(
              children: [
                _buildSearchBar(),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _buildNoticeList(),
                      _buildAssignmentList(),
                      _buildDiaryList(),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        color: tWhite,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: TextFormField(
        controller: _searchController,
        onChanged: _applyFilter,
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: tWhite,
          isDense: true,
          hintText: 'Search notices, assignments, diary...',
          hintStyle: TextStyle(fontSize: isTab(context) ? 9.sp : 11.sp, color: tGray),
          prefixIcon: Padding(
            padding: EdgeInsets.all(10),
            child: Image.asset(Images.SEARCH_ICON, scale: 3),
          ),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: Icon(Icons.clear, color: tGray, size: 20),
                  onPressed: () {
                    _searchController.clear();
                    _applyFilter('');
                  },
                )
              : null,
        ),
      ),
    );
  }

  Widget _buildNoticeList() {
    if (_filteredNotices.isEmpty) return _emptyState();
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      itemCount: _filteredNotices.length,
      itemBuilder: (context, index) {
        final item = _filteredNotices[index];
        return GestureDetector(
          onTap: () => Estu.navigateTo(
              context, NoticeBoardPage(studntDetails: widget.studntDetails)),
          child: _buildCard(
            icon: Icons.announcement_outlined,
            iconColor: tredcolor,
            title: item['title']?.toString() ?? '',
            subtitle: item['description']?.toString() ?? '',
          ),
        );
      },
    );
  }

  Widget _buildAssignmentList() {
    if (_filteredAssignments.isEmpty) return _emptyState();
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      itemCount: _filteredAssignments.length,
      itemBuilder: (context, index) {
        final item = _filteredAssignments[index];
        final details = item['assignment_details'] ?? {};
        return GestureDetector(
          onTap: () => Estu.navigateTo(
              context, Assessments(studntDetails: widget.studntDetails)),
          child: _buildCard(
            icon: Icons.assignment_outlined,
            iconColor: tblue,
            title: details['subject_name']?.toString() ?? '',
            subtitle: details['assessment']?.toString() ?? '',
          ),
        );
      },
    );
  }

  Widget _buildDiaryList() {
    if (_filteredDiary.isEmpty) return _emptyState();
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      itemCount: _filteredDiary.length,
      itemBuilder: (context, index) {
        final item = _filteredDiary[index];
        final details = item['student_dairy_details'] ?? {};
        return GestureDetector(
          onTap: () => Estu.navigateTo(
              context, DairyPage(studntDetails: widget.studntDetails)),
          child: _buildCard(
            icon: Icons.book_outlined,
            iconColor: tYellow,
            title: details['subject']?.toString() ?? '',
            subtitle: details['dairy']?.toString() ?? '',
          ),
        );
      },
    );
  }

  Widget _buildCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: tWhite,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.nunito(
                    color: tBlack,
                    fontSize: isTab(context) ? 9.sp : 12.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (subtitle.isNotEmpty) ...[
                  SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: GoogleFonts.nunito(
                      color: tGray,
                      fontSize: isTab(context) ? 8.sp : 10.sp,
                      fontWeight: FontWeight.w400,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios, color: tGray, size: 14),
        ],
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(Images.NO_DATA_LOTTIE, width: 200),
          Text(
            _query.isEmpty ? 'No data available' : 'No results for "$_query"',
            style: GoogleFonts.nunito(
              color: tGray,
              fontSize: isTab(context) ? 9.sp : 12.sp,
            ),
          ),
        ],
      ),
    );
  }
}
