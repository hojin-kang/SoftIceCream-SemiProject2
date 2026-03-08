<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:useBean id="bdao" class="com.softicecream.bbs.BbsDAO"></jsp:useBean>
<jsp:useBean id="ldao" class="com.softicecream.log.LogDAO" scope="application"></jsp:useBean>
<% 
ldao.setAct("지출결의서요청");
String title=request.getParameter("title");
String item=request.getParameter("item");
String price=request.getParameter("price");
String content=request.getParameter("content");
String id=(String)session.getAttribute("id");

int result=bdao.bbs_Exp_Write(id,title, item, price, content);

if(result>0){
   %>
   <script>
   window.alert('결재가 상신되었습니다.')
   location.href='bbsList.jsp';
   </script>
   <%
}else{
   %>
   <script>
   window.alert('결재상신 실패');
   location.href='bbsList.jsp';
   </script>
   <%
}
%>