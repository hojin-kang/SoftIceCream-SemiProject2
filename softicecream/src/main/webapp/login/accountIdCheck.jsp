<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:useBean id="edao" class="com.softicecream.emp.EmployeeDAO" />
<%
String id = request.getParameter("id");
String name = request.getParameter("name");
boolean result=edao.registerIdCheck(id);
String msg = result?"아이디 중복 사용불가": "아이디 사용가능 (이메일 자동 생성)";
if(!result){
%>
<script>
window.alert('<%=msg%>');
location.href='account.jsp?id=<%=id%>&name=<%=name%>';
</script>
<%}else{%>
   <script>
window.alert('<%=msg%>');
location.href='account.jsp';
</script>
<%} %>
