<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<jsp:useBean id="ndto" class="com.softicecream.notice.NoticeDTO"></jsp:useBean>
<jsp:setProperty property="*" name="ndto"/>
<jsp:useBean id="ndao" class="com.softicecream.notice.NoticeDAO" scope="session"></jsp:useBean>
<jsp:useBean id="ldao" class="com.softicecream.log.LogDAO" scope="application"></jsp:useBean>
<%
ldao.setAct("공지사항수정");
ldao.setAct("공지사항삭제");
String str = request.getParameter("update");

if(str.equals("수정")){
int bridx=ndto.getBridx();
int count=ndao.noticeUpdate(ndto, bridx);
String msg=count>0?"공지사항 수정완료":"공지사항 수정실패";
%>
   <script>
   const result = window.confirm('해당 게시글을 수정하시겠습니까?');
   if(result){
      window.alert('<%=msg %>');
      location.href='noticeList.jsp';
   }
   </script>
   <%
}else if(str.equals("삭제")){

   int bridx = ndto.getBridx();
   
   int count=ndao.noticeDelete(bridx);
   String msg =count > 0 ? "게시글 삭제 완료" : "게시글 삭제 실패";
   %>
   <script>
      const result = window.confirm('게시글을 삭제하시겠습니까?');
      if(result){
         window.alert('<%=msg %>');
         location.href='noticeList.jsp';
      }
   </script>
   <%
}
%>