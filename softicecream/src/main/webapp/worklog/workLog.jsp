<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:useBean id="wdto" class="com.softicecream.worklog.WorkLogDTO" scope="session" />
<jsp:useBean id="wdao" class="com.softicecream.worklog.WorkLogDAO" scope="session" />
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Soft Ice Cream</title>
</head>
<body>
<form name="workIn" action="workIn_ok.jsp">
<div>
<input type="submit" value="출근">
</div>
</form>
<form name="workOut" action="workOut_ok.jsp">
<div>
<%
String id = (String) session.getAttribute("id");

%>
<input type="submit" value="퇴근">
</div>
</form>
</body>
</html>