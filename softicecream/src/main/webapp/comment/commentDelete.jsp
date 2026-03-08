<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:useBean id="cdao" class="com.softicecream.comment.CommentDAO" scope="session"></jsp:useBean>
<%
String commidx_s=request.getParameter("commidx");
if(commidx_s==null||commidx_s.equals("")){
   commidx_s="0";
}
int commidx=Integer.parseInt(commidx_s);
int count=cdao.commentDelete(commidx);
if(count<0){
%>
<script>
   window.alert('댓글등록실패');
   location.href='/softicecream/noticeBoard/noticeContent.jsp?bridx='+'<%=cdao.getBridx()%>';
</script>
<%
}else{
   %>
   <script>
      location.href='/softicecream/noticeBoard/noticeContent.jsp?bridx='+'<%=cdao.getBridx()%>';
   </script>
   <%
}
%>