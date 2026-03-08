<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:useBean id="edto" class="com.softicecream.emp.EmployeeDTO"/>
<jsp:useBean id="edao" class="com.softicecream.emp.EmployeeDAO"/>
<jsp:useBean id="ldao" class="com.softicecream.log.LogDAO" scope="application"></jsp:useBean>
<%
ldao.setAct("자기소개수정");
String id = (String)session.getAttribute("id");
String name=request.getParameter("name");
String addr=request.getParameter("addr");
String tel=request.getParameter("tel");
String myself=request.getParameter("myself");

int result=edao.updateMyInfo(id, name, addr, tel, myself);
String msg = result>0?"수정완료": "수정실패";
%>
<script>
alert('<%=msg%>');
location.href='/softicecream/mypage/myPageUpdate.jsp';

</script>