<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
   
 <%request.setCharacterEncoding("utf-8"); %>

<jsp:useBean id="edao" class="com.softicecream.emp.EmployeeDAO"></jsp:useBean>

<%
	String name = request.getParameter("name");
	String tel = request.getParameter("tel");
	
	String id =	edao.findId(name, tel);
	session.setAttribute("id", id);
	
	if(id == null || id.equals("")){
		%>
		<script>
			window.alert('해당하는 ID가 없습니다.');
			location.href='findId.jsp';
		</script>		
		<%
	}else{
		%>
		<script>
			location.href='findId2.jsp';
		</script>
		<%
	}
%>