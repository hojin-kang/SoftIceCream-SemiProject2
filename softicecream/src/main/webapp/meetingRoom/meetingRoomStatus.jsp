<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<%@page import="com.softicecream.meetingroom.*"%>
<jsp:useBean id="mrdto"
	class="com.softicecream.meetingroom.MeetingRoomDTO"></jsp:useBean>
<jsp:useBean id="mrdao"
	class="com.softicecream.meetingroom.MeetingRoomDAO"></jsp:useBean>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>회의실 예약 현황</title>
<link rel="stylesheet" type="text/css"
	href="/softicecream/css/mainLayout.css">
</head>
<style>
.meeting-status {
    width: 100%;
    padding: 25px;
    box-sizing: border-box;
}

.meeting-status > h2 {
    font-size: 26px;
    font-weight: 700;
    margin-bottom: 25px;
    color: #333;
}



.room-wrap {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(270px, 1fr));
    gap: 25px;
}



.room-card {
    background: #ffffff;
    border-radius: 16px;
    padding: 20px;
    box-shadow: 0px 4px 12px rgba(0,0,0,0.08);
    transition: all .25s;
}

.room-card:hover {
    transform: translateY(-6px);
    box-shadow: 0px 10px 25px rgba(0,0,0,0.12);
}

.room-card > h3 {
    font-size: 20px;
    font-weight: 700;
    margin-bottom: 15px;
    color: #222;
}



.room-body {
    background: #f7f7f7;
    padding: 16px;
    border-radius: 12px;
}

/* 이미지 */
.room-body img {
    width: 100%;
    height: 150px;
    object-fit: contain;
    margin-bottom: 12px;
}



.room-info {
    background: #ffffff;
    padding: 10px 12px;
    border-radius: 10px;
    margin-bottom: 15px;
    display: flex;
    align-items: center;
    gap: 10px;
}

.room-info label {
    font-weight: 600;
    color: #333;
}

.room-info strong {
    font-size: 16px;
    color: #333;
}



.room-reserve {
    background: #ffffff;
    padding: 12px;
    border-radius: 10px;
}


.room-reserve .empty {
    padding: 8px 0;
    color: #777;
    font-size: 14px;
    text-align: center;
}


.reserve-item {
    margin-bottom: 12px;
    padding-bottom: 12px;
    border-bottom: 1px solid #e3e3e3;
}

.reserve-item:last-child {
    border-bottom: none;
}

.reserve-item label {
    display: inline-block;
    font-weight: 600;
    color: #444;
    width: 120px;   
}

.reserve-item p {
    display: inline-block;
    margin: 4px 0 6px 0;
    color: #333;
    font-size: 14px;
}

</style>
<body>
	<!--  Header -->
	<%@include file="../header.jsp"%>

	<div class="mainLayout">
		<!-- Aside -->
		<%@include file="../aside.jsp"%>
		<!-- Main -->
		<main>
	<section class="meeting-status">
    <h2>회의실 예약 현황</h2>

    <div class="room-wrap">

        <!-- A Room -->
        <div class="room-card">
            <h3>A Room</h3>
            <div class="room-body">
                <img src="/softicecream/logoImg/meetingA.png">

                <div class="room-info">
                    <label>수용 인원</label><strong>4</strong>
                </div>

                <div class="room-reserve">
                    <%
                    ArrayList<MeetingRoomDTO> Aarr = mrdao.AroomStatus();
                    if(Aarr == null || Aarr.size()==0){
                    %>
                        <p class="empty">회의실이 비어있습니다.</p>
                    <%
                    }
                    for(int i=0; i<Aarr.size(); i++){
                    %>
                        <div class="reserve-item">
                            <label>시작 시간</label><p><%=Aarr.get(i).getStart_time() %></p>
                            <label>종료 시간</label><p><%=Aarr.get(i).getEnd_time() %></p>
                            <label>예약자</label>
                            <p>[<%=Aarr.get(i).getDname() %>] <%=Aarr.get(i).getName() %></p>
                            <label>목적</label><p><%=Aarr.get(i).getPurpose() %></p>
                        </div>
                    <%
                    }
                    %>
                </div>
            </div>
        </div>

        <!-- B Room -->
        <div class="room-card">
            <h3>B Room</h3>
            <div class="room-body">
                <img src="/softicecream/logoImg/meetingB.png">
                <div class="room-info">
                    <label>수용 인원</label><strong>6</strong>
                </div>

                <div class="room-reserve">
                    <%
                    ArrayList<MeetingRoomDTO> Barr = mrdao.BroomStatus();
                    if(Barr == null || Barr.size()==0){
                    %>
                        <p class="empty">회의실이 비어있습니다.</p>
                    <%
                    }
                    for(int i=0; i<Barr.size(); i++){
                    %>
                        <div class="reserve-item">
                            <label>시작 시간</label><p><%=Barr.get(i).getStart_time() %></p>
                            <label>종료 시간</label><p><%=Barr.get(i).getEnd_time() %></p>
                            <label>예약자</label>
                            <p>[<%=Barr.get(i).getDname() %>] <%=Barr.get(i).getName() %></p>
                            <label>목적</label><p><%=Barr.get(i).getPurpose() %></p>
                        </div>
                    <%
                    }
                    %>
                </div>
            </div>
        </div>

        <!-- C Room -->
        <div class="room-card">
            <h3>C Room</h3>
            <div class="room-body">
                <img src="/softicecream/logoImg/meetingC.png">
                <div class="room-info">
                    <label>수용 인원</label><strong>3</strong>
                </div>

                <div class="room-reserve">
                    <%
                    ArrayList<MeetingRoomDTO> Carr = mrdao.CroomStatus();
                    if(Carr == null || Carr.size()==0){
                    %>
                        <p class="empty">회의실이 비어있습니다.</p>
                    <%
                    }
                    for(int i=0; i<Carr.size(); i++){
                    %>
                        <div class="reserve-item">
                            <label>시작 시간</label><p><%=Carr.get(i).getStart_time() %></p>
                            <label>종료 시간</label><p><%=Carr.get(i).getEnd_time() %></p>
                            <label>예약자</label>
                            <p>[<%=Carr.get(i).getDname() %>] <%=Carr.get(i).getName() %></p>
                            <label>목적</label><p><%=Carr.get(i).getPurpose() %></p>
                        </div>
                    <%
                    }
                    %>
                </div>
            </div>
        </div>

        <!-- D Room -->
        <div class="room-card">
            <h3>D Room</h3>
            <div class="room-body">
                <img src="/softicecream/logoImg/meetingD.png">
                <div class="room-info">
                    <label>수용 인원</label><strong>4</strong>
                </div>

                <div class="room-reserve">
                    <%
                    ArrayList<MeetingRoomDTO> Darr = mrdao.DroomStatus();
                    if(Darr == null || Darr.size()==0){
                    %>
                        <p class="empty">회의실이 비어있습니다.</p>
                    <%
                    }
                    for(int i=0; i<Darr.size(); i++){
                    %>
                        <div class="reserve-item">
                            <label>시작 시간</label><p><%=Darr.get(i).getStart_time() %></p>
                            <label>종료 시간</label><p><%=Darr.get(i).getEnd_time() %></p>
                            <label>예약자</label>
                            <p>[<%=Darr.get(i).getDname() %>] <%=Darr.get(i).getName() %></p>
                            <label>목적</label><p><%=Darr.get(i).getPurpose() %></p>
                        </div>
                    <%
                    }
                    %>
                </div>
            </div>
        </div>

    </div>
</section>
</main>
</div>
<%@include file="/footer.jsp" %>
</body>
</html>