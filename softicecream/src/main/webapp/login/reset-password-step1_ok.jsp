<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<jsp:useBean id="edao" class="com.softicecream.emp.EmployeeDAO"></jsp:useBean>
    
<%
	String id = request.getParameter("id");
	Boolean sw = edao.ResetPasswordStep1(id);
	
	session.setAttribute("step1Id", id);
	
	if(!sw){
		%>
		<script>
			window.alert('아이디가 존재하지 않습니다.');
			location.href='reset-password-step1.jsp';
		</script>
		<%
	}else{
		%>
		<script>
			location.href='reset-password-step2.jsp';
		</script>
		<%
	}
%>