<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:useBean id="chatdto" class="com.softicecream.chat.ChatDTO"></jsp:useBean>
<jsp:setProperty property="*" name="chatdto"/>
<jsp:useBean id="chatdao" class="com.softicecream.chat.ChatDAO" scope="session"></jsp:useBean>
<%
int count=chatdao.chatWrite(chatdto);
if(count<0){
   %>
   <script>
      window.alert('전송실패 ㅠㅠ');
      location.href='<%=chatdao.getLink()%>'+'?click='+'<%=chatdao.getClick()%>'+'&cto='+'<%=chatdto.getCto()%>';
   </script>
   <%   
}else{
   %>
   <script>      
      location.href='<%=chatdao.getLink()%>'+'?click='+'<%=chatdao.getClick()%>'+'&cto='+'<%=chatdto.getCto()%>';
   </script>
   <%
}
%>