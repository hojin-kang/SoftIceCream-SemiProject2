<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%request.setCharacterEncoding("utf-8"); %>
<jsp:useBean id="edto" class="com.softicecream.emp.EmployeeDTO"/>
<jsp:setProperty property="*" name="edto"/>
<jsp:useBean id="edao" class="com.softicecream.emp.EmployeeDAO"/>
<%
int result=edao.InsertEmployee(edto);
String msg = result>0?"회원가입 성공":"회원가입 실패";
%>
<script>
window.alert('<%=msg%>');
location.href='/softicecream/login/login.jsp';
</script>