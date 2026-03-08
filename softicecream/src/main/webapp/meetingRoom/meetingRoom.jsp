<%@ page language="java" contentType="text/html; charset=UTF-8"
   pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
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
<link rel="stylesheet" type="text/css"
   href="/softicecream/css/mainLayout.css">
<style>
/* ===================== 전체 컨테이너 ====================== */
.meetingRoomReserve {
    width: 100%;
    max-width: 900px;
    margin: 0 auto;
    padding: 30px 20px;
    font-family: "Noto Sans KR", sans-serif;
}

/* ===================== 카드 전체 ====================== */
.reserveCard {
    background: #ffffff;
    border-radius: 12px;
    padding: 35px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.08);
    border: 1px solid #e5e5e5;
}

/* 제목 */
.reserveCard h2 {
    font-size: 26px;
    font-weight: 700;
    padding-bottom: 18px;
    margin-bottom: 30px;
    border-bottom: 1px solid #e5e5e5;
}

/* ===================== 폼 한 줄 ====================== */
.formRow {
    display: flex;
    align-items: center;
    margin-bottom: 22px;
}

/* 라벨 */
.formRow label {
    width: 140px;
    font-size: 15px;
    font-weight: 600;
    color: #444;
    text-align: right;
    margin-right: 18px;
}

/* 인풋 + 셀렉트 공통 */
.formRow input[type=text],
.formRow input[type=date],
.formRow select {
    width: 100%;
    max-width: 500px;
    padding: 11px 13px;
    border: 1px solid #ccc;
    border-radius: 6px;
    font-size: 15px;
    background: #fff;
    outline: none;
}



/* 등록 버튼 */
.submitBox {
    margin-top: 35px;
    text-align: center;
}

.submitBox input[type=submit] {
    padding: 12px 30px;
    background-color: #2f3a56;
    color: #fff;
    border: none;
    border-radius: 6px;
    font-size: 16px;
    font-weight: 600;
    cursor: pointer;
    transition: 0.2s;
}

.submitBox input[type=submit]:hover {
    background:#242d44; 
}

</style>
</head>
<%
String mrname = (String)session.getAttribute("userName");
%>
<body>
   <main>
      <section class="meetingRoomReserve">
      <div class="reserveCard">
         <form name="meetingRoomForm" action="meetingRoom_ok.jsp">
            <h2>회의실 예약</h2>
            <div class="formRow">
               <label>회의 날짜</label> 
               <input type="date" name="reserveDate">
   
               <label>시작 시간</label> 
               <select name="startTime" id="startTime">
                  <option value="09:00">09:00</option>
                  <option value="10:00">10:00</option>
                  <option value="11:00">11:00</option>
                  <option value="12:00">12:00</option>
                  <option value="13:00">13:00</option>
                  <option value="14:00">14:00</option>
                  <option value="15:00">15:00</option>
                  <option value="16:00">16:00</option>
                  <option value="17:00">17:00</option>
               </select> 
               <label>종료 시간</label> 
               <select name="endTime" id="endTime">
                  <option value="10:00">10:00</option>
                  <option value="11:00">11:00</option>
                  <option value="12:00">12:00</option>
                  <option value="13:00">13:00</option>
                  <option value="14:00">14:00</option>
                  <option value="15:00">15:00</option>
                  <option value="16:00">16:00</option>
                  <option value="17:00">17:00</option>
                  <option value="18:00">18:00</option>
               </select>
            </div>
            <div class="formRow">
               <label>회의실 선택</label>
               <select name="roomSel">
                  <option value="A">A</option>
                  <option value="B">B</option>
                  <option value="C">C</option>
                  <option value="D">D</option>
               </select>
            </div>
            <div class="formRow">
               <label>예약자 성함</label>
               <input type="text" name="mrname" value="<%=mrname%>" readonly>
            </div>
            <div class="formRow">
               <label>예약 목적</label>
               <input type="text" name="purpose">
            </div>
            <div class="submitBox">
               <input type="submit" name="roomreserve" value="예약하기">
            </div>
         </form>
      </div>
      </section>
   </main>
</body>
</html>