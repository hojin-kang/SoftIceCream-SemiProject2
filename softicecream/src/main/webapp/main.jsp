	<%@ page language="java" contentType="text/html; charset=UTF-8"
		pageEncoding="UTF-8"%>
	<%@page import="java.util.*"%>
	<%@page import="java.sql.*"%>
	<%@page import="com.softicecream.notice.*"%>
	<%@page import="com.softicecream.calendar.*"%>
	<%@page import="com.softicecream.mail.*"%>
	<%@page import="com.softicecream.worklog.*"%>
	<%@page import="java.text.DecimalFormat"%>
	<%@page import="java.io.File"%>
	<%@page import="java.sql.Date"%>
	<%@page import="com.softicecream.meetingroom.*"%>
	<jsp:useBean id="dao" class="com.softicecream.calendar.calendarDAO"
		scope="session"></jsp:useBean>
	<jsp:useBean id="ndao" class="com.softicecream.notice.NoticeDAO"></jsp:useBean>
	<jsp:useBean id="wdao" class="com.softicecream.worklog.WorkLogDAO"></jsp:useBean>
	<jsp:useBean id="mdao" class="com.softicecream.mail.MailDAO"></jsp:useBean>
	<jsp:useBean id="chatdao" class="com.softicecream.chat.ChatDAO"
		scope="session"></jsp:useBean>
	<jsp:useBean id="mrdto"
		class="com.softicecream.meetingroom.MeetingRoomDTO"></jsp:useBean>
	<jsp:useBean id="mrdao"
		class="com.softicecream.meetingroom.MeetingRoomDAO"></jsp:useBean>
	<%
	// 호진형 채팅 
	String link = request.getParameter("link");
	String click = request.getParameter("click");
	if (link == null || link.equals("")) {
		link = request.getRequestURI();
	}
	if (click == null || link.equals("")) {
		click = "no";
	}
	chatdao.setLink(link);
	chatdao.setClick(click);
	
	// 호진형 캘린더
	String year_s = request.getParameter("year");
	String month_s = request.getParameter("month");
	String date_s = request.getParameter("date");
	int year = 0;
	int month = 0;
	int date = 0;
	if (year_s == null || year_s.equals("") || month_s == null || month_s.equals("") || date_s == null
			|| date_s.equals("")) {
		Calendar now = Calendar.getInstance();
		year = now.get(Calendar.YEAR);
		month = now.get(Calendar.MONTH) + 1;
		date = now.get(Calendar.DATE);
	
	} else {
		year = Integer.parseInt(year_s);
		month = Integer.parseInt(month_s);
		date = Integer.parseInt(date_s);
	}
	
	int start = dao.monStart(year, month);
	int day = dao.getDay(year, month);
	
	String cdate = "" + year + "-" + month + "-" + date;
	dao.setCp(cdate);
	dao.setYear(year);
	dao.setMonth(month);
	dao.setDate(date);
	%>
	<!DOCTYPE html>
	<html>
	<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	
	<!-- SEO -->
	<title>Soft Ice Cream</title>
	<meta name="description" content="Semi Project2" />
	<meta name="author" content="JunBeom" />
	<link rel="shortcut icon"
		href="/softicecream/logoImg/softicecreamfavicon-removebg.png"
		type="image/x-icon" />
	
	<!-- OG (Open Graph Data)-->
	<meta property="og:title" content="준범의 포트폴리오" />
	<meta property="og:type" content="website" />
	<meta property="og:image"
		content="/softicecream/logoImg/softicecreamfavicon-removebg.png" />
	
	<!-- CSS -->
	<link rel="stylesheet" type="text/css"
		href="/softicecream/css/mainLayout.css">
	</head>
	<body>
		<!--  Header -->
		<%@include file="../header.jsp"%>

		<div class="mainLayout">
			<!-- Aside -->
			<%@include file="../aside.jsp"%>
					<!-- Main -->
			<main>
				<!-- Dashboard -->
				<div class="dashboard">
					<!-- HRM -->
					<section class="HRM">
						<div class="HRM__today-1">
							<div class="HRM__head">
								<h3 id="HRM__today__title">오늘의 근무 기록</h3>
							</div>
							<%
							ArrayList<WorkLogDTO> result = wdao.workTime(id);
		
							if (wdao.workTimeCheck(id)) {
							%>
							<form name="workOut" action="/softicecream/worklog/workOut_ok.jsp"
								onsubmit="return outWorkCheck()">
								<input type="submit" value="퇴근체크" id="HRM__today__output">
							</form>
							<%
							} else {
							%>
							<form name="workIn" action="/softicecream/worklog/workIn_ok.jsp">
								<input type="submit" value="출근체크" id="HRM__today__input">
							</form>
							<%
							}
							%>
						</div>
						<%
						WorkLogDTO todayWork = wdao.todayWorkTime(id);
						if (todayWork == null) {
						%>
						<div class="HRM__today-2">
							<div class="workGroup">
								<h4 class="WorkTime">출근시간</h4>
								<h4 class="WorkTime__t">기록없음</h4>
							</div>
							<div class="workGroup">
								<h4 class="WorkTime">퇴근시간</h4>
								<h4 class="WorkTime__t">기록없음</h4>
							</div>
							<br>
						</div>
						<%
						} else {
						String time = todayWork.getOuttime();
						time = (time == null ? "기록없음" : todayWork.getOuttime());
						%>
						<div class="HRM__today-2">
							<div class="workGroup">
								<h4 class="WorkTime">출근시간</h4>
								<h4 class="WorkTime__t"><%=todayWork.getIntime()%></h4>
							</div>
							<div class="workGroup">
								<h4 class="WorkTime">퇴근시간</h4>
								<h4 class="WorkTime__t"><%=time%></h4>
							</div>
						</div>
						<%
						}
						%>
						<div class="HRM__ThisWeek" id="HRM__ThisWeek">
							<h3>금주의 근태 기록</h3>
							<input type="button" value="+" id="ThisWeekBtn" class="plusBtn">
						</div>
						<div class="HRM_week" id="HRM_week">
							<table>
								<thead>
									<tr>
										<th>날짜</th>
										<th>출근</th>
										<th>퇴근</th>
										<th>근태기록</th>
									</tr>
								</thead>
								<tbody>
									<%
									for (WorkLogDTO wdto : result) {
									%>
									<tr>
										<%
										if (wdto.getIntimedate() == null) {
										%>
										<td>기록없음</td>
										<%
										} else {
										%>
										<td><%=wdto.getIntimedate()%></td>
										<%
										}
										%>
										<%
										if (wdto.getIntime() == null) {
										%>
										<td>기록없음</td>
										<%
										} else {
										%>
										<td><%=wdto.getIntime()%></td>
										<%
										}
										%>
										<%
										if (wdto.getOuttime() == null) {
										%>
										<td>기록없음</td>
										<%
										} else {
										%>
										<td><%=wdto.getOuttime()%></td>
										<%
										}
										%>
										<td>정상근무</td>
									</tr>
									<%
									}
									%>
								</tbody>
							</table>
						</div>
					</section>
					<!-- NoticeBoard -->
					<section class="noticeBoard">
						<form name="noticeForm"
							action="/softicecream/noticeBoard/noticeList.jsp">
							<div class="noticeBoard__head">
								<h3>공지사항</h3>
								<input type="submit" value="+" id="plusBtn" class="plusBtn">
							</div>
							<%
							ArrayList<NoticeDTO> top3 = ndao.noticeTopThree();
							for (int i = 0; i < top3.size(); i++) {
							%>
							<div class="noticeContent">
								<span class="notice-text">[공지]</span> <a
									href="/softicecream/noticeBoard/noticeContent.jsp?bridx=<%=top3.get(i).getBridx()%>"><%=top3.get(i).getTitle()%></a>
								<p><%=top3.get(i).getWritedate()%></p>
							</div>
							<%
							}
							%>
						</form>
					</section>
					<!-- Calendar -->
					<section class="calendar">
						<div class="calendar__head">
							<h3>Calendar</h3>
							<!-- 캘린더 버튼 -->
							<form name="cal" action="main.jsp">
								<!-- 년도/월 선택 영역 -->
								<div class="calendar__controls">
		
									<!-- 년도 -->
									<details class="cal-dropdown">
										<summary>
											<span><%=year%></span>
										</summary>
										<ul>
											<%
											for (int i = 2020; i <= 2030; i++) {
											%>
											<li><a href="main.jsp?year=<%=i%>&month=<%=month%>&date=1"><%=i%></a>
											</li>
											<%
											}
											%>
										</ul>
									</details>
		
									<!-- 월 -->
									<details class="cal-dropdown">
										<summary>
											<span><%=month%></span>
										</summary>
										<ul>
											<%
											for (int i = 1; i <= 12; i++) {
											%>
											<li><a href="main.jsp?year=<%=year%>&month=<%=i%>&date=1"><%=i%></a>
											</li>
											<%
											}
											%>
										</ul>
									</details>
		
								</div>
								<div class="calender__main">
									<table cellspacing="0px">
										<caption>
											<%=year%>년
											<%=month%>월
											<%=date%>일
										</caption>
										<thead>
											<tr>
												<th style="color: red;">일</th>
												<th>월</th>
												<th>화</th>
												<th>수</th>
												<th>목</th>
												<th>금</th>
												<th style="color: blue;">토</th>
											</tr>
										</thead>
										<%
										int oneline = 0;
										int s = 1;
										int tr = 0;
										int daycount = 0;
		
										for (int i = start; i < day + start + start - (start == 7 ? 7 : 0); i++) {
											oneline++;
											if (tr == 1) {
										%>
										<tr>
											<%
											}
		
											if (start == 0) {
											start = 7;
											}
											if (s <= start) {
		
											s++;
											tr++;
											if (oneline != 1) {
											%>
											<td></td>
											<%
											}
		
											//continue;
											} else {
											daycount++;
											tr++;
											%>
											<td valign="top"><a
												href="main.jsp?year=<%=year%>&month=<%=month%>&date=<%=daycount%>">
													<span style="font-size: 15px;"><%=daycount%></span>
													<div style="margin-bottom: 0px; font-size: 10px;">
														<%
														String dcount_s = "" + year + "-" + month + "-" + daycount;
														Date dcount = Date.valueOf(dcount_s);
														int dcount_i = dao.calendarCount(dcount, id);
														if (dcount_i > 0) {
														%>
														일정:<%=dcount_i%>개
														<%
														}
														%>
													</div>
											</a></td>
											<%
											}
											if (tr % 8 == 0) {
											%>
										</tr>
										<%
										tr = 1;
										}
										}
										%>
									</table>
								</div>
							</form>
						</div>
					</section>
					<!-- Task -->
					<section class="task">
						<div class="task__container">
							<div class="task_head">
								<h3>Task</h3>
								<input class="plusBtn" type="button" value="+" onclick="window.open('calendar/calendarWrite.jsp?cdate=<%=cdate%>','popup','width=600,height=500,left=600,top=350');">
							</div>
		
							<!-- 삭제 버튼을 테이블 위로 -->
							<form name="cdelete" action="calendar/calendarDelete.jsp"
								id="delete_form">
								<input type="submit" value="삭제" id="delete_btn">
							</form>
							<%    Date sdate=Date.valueOf(cdate);
        							 int count=dao.calendarCount(sdate,id);         
         							if(count>3){
     						 %>               
       							  <a href="calendar/calendarList.jsp?sdate=<%=sdate%>&id=<%=id%>"><span id="task_add">더보기</span></a>      
       						  <%   
        							 }
        					 %>
		
							<!-- Task Table -->
							<form name="cdeleteList" action="calendar/calendarDelete.jsp">
								<table id="task_table">
									<%
									sdate = Date.valueOf(cdate);
									ArrayList<calendarDTO> carr = dao.calendarList(sdate, id);
									if (carr == null || carr.size() == 0) {
									%>
									<tr>
										<td>일정이 없습니다</td>
									</tr>
									<%
									} else {
									for (int i = 0; i < carr.size(); i++) {
										calendarDTO dto = carr.get(i);
									%>
									<tr id="task_td">
										<td align="left"><input type="checkbox" name="del"
											value="<%=dto.getCidx()%>" form="delete_form"> <a
											href="#"
											onclick="window.open('calendar/calendarContent.jsp?cidx=<%=dto.getCidx()%>','task','width=500,height=600')">
												<%=dto.getCtitle()%>
										</a></td>
									</tr>
									<%
									}
									}
									%>
								</table>
							</form>
						</div>
					</section>
					<!-- Mail -->
					<section class="mail">
						<form name="mailForm" action="/softicecream/mail/mailWrite.jsp">
							<div class="mail__head">
								<h3>Mail</h3>
							</div>
							<div class="mail__inputbox">
								<input type="submit" name="mail_writer" value="메일쓰기">
							</div>
							<div class="mail__middle">
								<div class="mail__middle__head">
									<%
									String h = request.getRealPath("/");
									File f = new File(h + "mail/userfolder/");
									DriveSize ds = new DriveSize();
									long size = ds.DriveSizeOfuseSize(f);
									if (!f.exists()) {
										f.mkdir();
									}
		
									DecimalFormat df = new DecimalFormat();
		
									df.applyPattern("0.###");
									%>
									<div class="mail__middle__head">
										<h3 class="mail__middle__head__title">메일 사용량</h3>
										<div class="mail__usage">
											<h3 id="GBnum"><%=df.format((double) size / 1024 / 1024 / 1024)%>GB
											</h3>
											<h3 id="GBtext">/무제한</h3>
										</div>
									</div>
								</div>
								<meter min="0" max="100"
									value="<%=df.format((double) size / 1024 / 1024 / 1024)%>"></meter>
							</div>
							<div class="mail__table">
								<%
								int mstatusCount = mdao.mstatusCnt(id);
								session.setAttribute("ms", mstatusCount);
								%>
								<div class="mail__receiverno">
									<h3>받은 메일</h3>
									&nbsp;&nbsp;&nbsp;
									<h3 style="color: #ff3b30;"><%=mstatusCount%>개
									</h3>
								</div>
								<table>
									<thead>
										<tr>
											<th class="mail__table__title">제목</th>
											<th>보낸 사람</th>
											<th>받은 날짜</th>
										</tr>
									</thead>
									<tbody>
										<%
										ArrayList<MailDTO> marr = mdao.mlistTop2(id);
										if (marr == null || marr.size() == 0) {
										%>
										<tr>
											<td colspan="3" style="font-size: 20px;">받은 메일이 없습니다.</td>
										</tr>
										<%
										} else {
										for (int i = 0; i < marr.size(); i++) {
										%>
										<tr>
											<td><%=marr.get(i).getMtitle()%></td>
											<td><%=marr.get(i).getName()%></td>
											<td><%=marr.get(i).getMwritedate()%></td>
										</tr>
										<%
										}
										}
										%>
									</tbody>
								</table>
							</div>
						</form>
					</section>
					<!-- 회의실 -->
					<%
						ArrayList<MeetingRoomDTO> arr = mrdao.bookingSel();
						MeetingRoomDTO dto1 = new MeetingRoomDTO(); 
						MeetingRoomDTO dto2 = new MeetingRoomDTO(); 
						MeetingRoomDTO dto3 = new MeetingRoomDTO(); 
						MeetingRoomDTO dto4 = new MeetingRoomDTO();
						
						for(int i=0; i<arr.size(); i++){
							if(i == 0){
								dto1 = arr.get(i);
							}else if(i == 1){
								dto2 = arr.get(i);
							}else if(i == 2){
								dto3 = arr.get(i);
							}else if(i == 3){
								dto4 = arr.get(i);
							}
						}
					%>
					<section class="MeetingRoom">
						<div class="MeetingRoom__head">
		                  <h3>Meeting Room</h3>
		                  <input type="button" value="예약하기" id="meetingRoomBtn" onclick="openReservePopup()">
		               </div>
							<div class="MeetingRoom__body">
								<%
								if(dto1 == null){
									%>
									<div class="room">
										<label>A Room</label>
										<P>예약가능</P>
									</div>
									<%
								}else{
									%>
									<div class="room" style="background-color:#D3D3D3">
									<label><%=dto1.getMrname() %> Room</label>
									<p>사용중</p>
									<small><%=dto1.getStart_time().substring(11,16) %>~<%=dto1.getEnd_time().substring(11,16) %> </small>
									<small>[<%=dto1.getDname() %>] <%=dto1.getName() %></small>
									</div>
									<%
										
								}
								%>
								<%
								if(dto2 == null){
									%>
									<div class="room">
										<label>B Room</label>
										<P>예약가능</P>
									</div>
									<%
								}else{
									%>
									<div class="room" style="background-color:#D3D3D3">
									<label><%=dto2.getMrname() %> Room</label>
									<p>사용중</p>
									<small><%=dto2.getStart_time().substring(11,16) %>~<%=dto2.getEnd_time().substring(11,16) %> </small>
									<small>[<%=dto2.getDname() %>] <%=dto2.getName() %></small>
									</div>
									<%
										
								}
								%>
								<%
								if(dto3 == null){
									%>
									<div class="room">
										<label>C Room</label>
										<P>예약가능</P>
									</div>
									<%
								}else{
									%>
									<div class="room" style="background-color:#D3D3D3;">
									<label><%=dto3.getMrname() %> Room</label>
									<p>사용중</p>
									<small><%=dto3.getStart_time().substring(11,16) %>~<%=dto3.getEnd_time().substring(11,16) %> </small>
									<small>[<%=dto3.getDname() %>] <%=dto3.getName() %></small>
									</div>
									<%
										
								}
								%>
								<%
								if(dto4 == null){
									%>
									<div class="room">
										<label>D Room</label>
										<P>예약가능</P>
									</div>
									<%
								}else{
									%>
									<div class="room" style="background-color:#D3D3D3;">
									<label><%=dto4.getMrname() %> Room</label>
									<p>사용중</p>
									<small><%=dto4.getStart_time().substring(11,16) %>~<%=dto4.getEnd_time().substring(11,16) %> </small>
									<small>[<%=dto4.getDname() %>] <%=dto4.getName() %></small>
									</div>
									<%
										
								}
								%>
							</div>
					</section>
				</div>
			</main>
		</div>
		<%@include file="/footer.jsp" %>
		<jsp:include page="chat/chat.jsp" />
	</body>
	<script>
		// 주호 담당 근태 관련 스크립트
		var outPutBtn = document.getElementById('HRM__today__output');
		let outPutBtnCheck = false;
	
		outPutBtn.addEventListener('click', function() {
			outPutBtnCheck = window.confirm('정말 퇴근 하시겠습니까?');
		});
		function outWorkCheck() {
			if (outPutBtnCheck) {
				window.alert('오늘 하루 고생하셨습니다.');
				return true;
			} else {
				window.alert('퇴근 처리 되지 않았습니다.');
				return false;
			}
		}
		document.getElementById('ThisWeekBtn').addEventListener('click',
				function() {
					location.href = "/softicecream/worklog/workList.jsp";
					/**
					const para =document.createElement("table")
					para.innerHTML="<tbody><tr><td>1</td><td>2</td><td>3</td><td>4</td></tr></tbody>";
					document.getElementById("HRM_week").appendChild(para);
					 **/
				})
	
		// 현빈누나 수정
		function openReservePopup() {
	       window.open('/softicecream/meetingRoom/meetingRoom.jsp','reservePopup','width=800,height=560');
	   }
	</script>
	</html>