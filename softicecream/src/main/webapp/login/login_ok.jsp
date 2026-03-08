<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:useBean id="edto" class="com.softicecream.emp.EmployeeDTO"/>
<jsp:useBean id="edao" class="com.softicecream.emp.EmployeeDAO"></jsp:useBean>
<%
   String id = request.getParameter("id");
   String pw = request.getParameter("pw");
   String rememberId = request.getParameter("rememberId"); // 1
   
   if(rememberId == null){
      Cookie ck = new Cookie("rememberId", id);
      ck.setMaxAge(0);
      response.addCookie(ck);
   }else if(rememberId.equals("1")){
      Cookie ck = new Cookie("rememberId", id);
      ck.setMaxAge(60*60*24*30);
      response.addCookie(ck);
   }
   
    edto = edao.getName(id);
   session.setAttribute("userName", edto.getName());
   session.setAttribute("dname", edto.getDname());
   
   Boolean sw2= edao.roleCheck(id, pw);
   Boolean sw = edao.loginCheck(id, pw);
   String msg = sw?""+edto.getName()+"님 환영합니다.": sw2? "승인 대기중 상태 입니다.":"아이디 또는 비밀번호가 잘못 입력 되었습니다.";
   if(sw){
      session.setAttribute("id", id);
      %>
      <script>
      window.alert('<%=msg %>');
      location.href='/softicecream/main.jsp';
      </script>
      <%
   }else{
      %>        
      <script>
      window.alert('<%=msg %>');
      location.href='login.jsp';
      </script>
      <%
   }
%>