<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<jsp:useBean id="edao" class="com.softicecream.emp.EmployeeDAO"></jsp:useBean>
    
<%
	String id = request.getParameter("id");
	String newPw = request.getParameter("newPw");
	String newPwCheck = request.getParameter("newPwCheck");
	
	if(!newPw.equals(newPwCheck)){
		%>
		<script>
			window.alert('비밀번호가 일치하지 않습니다.');
			location.href='reset-password-step2.jsp';
		</script>
		<%
	}else{
		int count = edao.ResetPasswordStep2(newPw, id);
		if(count>0){
			%>
			<script>
				window.alert('비밀번호가 재생성 되었습니다.');
				location.href='login.jsp';
			</script>
			<%
		}else{
			%>
			<script>
				window.alert('비밀번호 재생성 실패');
				location.href='reset-password-step2.jsp';
			</script>
			<%
		}
	}
	session.invalidate();

%>