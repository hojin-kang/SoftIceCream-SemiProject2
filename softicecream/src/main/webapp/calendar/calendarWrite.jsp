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
<style>
body {
    font-family: 'Arial', sans-serif;
    background-color: #f9f9f9;
    margin: 0;
    padding: 0;
    display: flex;
    justify-content: center;
    align-items: flex-start;
    min-height: 100vh;
}

/* 카드 컨테이너 */
.calendar-card {
    background-color: #fff;
    width: 450px;
    margin-top: 60px;
    padding: 30px 20px;
    border-radius: 12px;
    box-shadow: 0 6px 20px rgba(0,0,0,0.1);
    box-sizing: border-box;
}

/* 카드 헤더 */
.card-header {
    font-size: 24px;
    font-weight: bold;
    margin-bottom: 20px;
    text-align: center;
    color: #333;
    border-bottom: 2px solid #f0f0f5;
    padding-bottom: 10px;
}

/* 제목 input 고정 */
.input-title {
    width: 100%;
    height: 40px; 
    padding: 0 12px;
    font-size: 16px;
    border-radius: 6px;
    border: 1px solid #ccc;
    margin-bottom: 20px;
    outline: none;
    box-sizing: border-box;
    transition: all 0.3s ease;
}

.input-title:focus {
    border-color: #7abaff;
    box-shadow: 0 0 5px rgba(122, 186, 255, 0.5);
}

/* 내용 textarea 고정 */
.textarea-content {
    width: 100%;
    height: 200px;
    padding: 12px;
    font-size: 16px;
    border-radius: 8px;
    border: 1px solid #ccc;
    resize: none; 
    outline: none;
    transition: all 0.3s ease;
    margin-bottom: 25px;
    box-sizing: border-box;
}

.textarea-content:focus {
    border-color: #7abaff;
    box-shadow: 0 0 5px rgba(122, 186, 255, 0.5);
}

/* 등록 버튼 */
.submit-btn {
    width: 100%;
    padding: 12px 0;
    font-size: 16px;
    font-weight: bold;
    color: white;
    background-color: #2f3a56;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    transition: all 0.3s ease;
}

.submit-btn:hover {
    background-color: #5a9bd4;
}
</style>

</head>
<body>

<%
   String cdate=request.getParameter("cdate");
   if(cdate==null||cdate.equals("")){
%>
<script>
    window.alert('날짜를 정확히 입력해주세요');
    location.href='calendar.jsp';
</script>
<%
      return;
   }
%>

<main>
    <form name="cal" action="calendarWrite_ok.jsp">
        <input type="hidden" name="date" value="<%=cdate%>">
        <div class="calendar-card">
            <div class="card-header">일정 등록</div>
            <input type="text" name="ctitle" placeholder="제목을 입력하세요" class="input-title">
            <textarea name="bcontent" placeholder="내용을 입력해주세요" class="textarea-content"></textarea>
            <input type="submit" value="등록" class="submit-btn">
        </div>
    </form>
</main>

</body>
</html>
