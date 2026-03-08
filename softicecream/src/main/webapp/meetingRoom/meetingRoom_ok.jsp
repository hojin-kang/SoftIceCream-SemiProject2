<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.*"%>
<%@ page import="com.softicecream.meetingroom.*"%>
<jsp:useBean id="edao" class="com.softicecream.emp.EmployeeDAO"></jsp:useBean>
<jsp:useBean id="mrdto"
	class="com.softicecream.meetingroom.MeetingRoomDTO"></jsp:useBean>
<jsp:useBean id="mrdao"
	class="com.softicecream.meetingroom.MeetingRoomDAO"></jsp:useBean>
<%
String reserveDate = request.getParameter("reserveDate");
String startTime = request.getParameter("startTime");
String endTime = request.getParameter("endTime");


String startDateTime = reserveDate + " " + startTime;
String endDateTime = reserveDate + " " + endTime;


String purpose = request.getParameter("purpose");
String roomsel = request.getParameter("roomSel");

String id = (String) session.getAttribute("id");
int eidx = edao.getSenderEidx(id);

mrdto.setEidx(eidx);
mrdto.setPurpose(purpose);
mrdto.setMrname(roomsel);

int result = 0;
boolean sw = mrdao.bookingTime(startDateTime, endDateTime, roomsel);
if(sw){
	%>
	<script>
		window.alert('이미 예약된 회의실 입니다.');
		location.href = '../main.jsp';
		window.self.close();
	</script>
	<%
	return;
}else{
	result = mrdao.bookingAdd(mrdto, startDateTime, endDateTime);
}

if (result > 0) {
%>
<script>
	window.alert('회의실 예약 성공');
	opener.window.location.reload();
	location.href = '../main.jsp';
	window.self.close();
</script>
<%
} 
%>
