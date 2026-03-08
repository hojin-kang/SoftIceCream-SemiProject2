<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:useBean id="cdto" class="com.softicecream.comment.CommentDTO"></jsp:useBean>
<jsp:setProperty property="*" name="cdto"/>
<jsp:useBean id="cdao" class="com.softicecream.comment.CommentDAO" scope="session"></jsp:useBean>
<jsp:useBean id="ldao" class="com.softicecream.log.LogDAO" scope="application"></jsp:useBean>

<%
ldao.setAct("답글업로드");
String readnum = request.getParameter("readnum");
if(readnum==null||readnum.equals("")){
	readnum="1";
}
int count=cdao.commentReAdd(cdto);
if(count<0){
%>
<script>
   window.alert('댓글등록실패');
   location.href='<%=cdao.getLink()%>'+'?bridx='+'<%=cdto.getBridx()%>'+'&readnum='+'<%=readnum%>';
</script>
<%
}else{
   %>
   <script>
      location.href='<%=cdao.getLink()%>'+'?bridx='+'<%=cdto.getBridx()%>'+'&readnum='+'<%=readnum%>';
   </script>
   <%
}
%>