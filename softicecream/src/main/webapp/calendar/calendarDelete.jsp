<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <jsp:useBean id="dao" class="com.softicecream.calendar.calendarDAO" scope="session"></jsp:useBean>
    <jsp:useBean id="ldao" class="com.softicecream.log.LogDAO" scope="application"></jsp:useBean>
<%
ldao.setAct("캘린더삭제");
String cidx_s[]=request.getParameterValues("del");
if(cidx_s==null||cidx_s.length==0){
   %>
   <script>
      window.alert('삭제할 데이터가 없습니다');
      location.href='../main.jsp?year=<%=dao.getYear()%>&month=<%=dao.getMonth()%>&date=<%=dao.getDate()%>';
   </script>
   <%
   return;
}
for(int i=0;i<cidx_s.length;i++){
   int count=dao.calendarDelete(Integer.parseInt(cidx_s[i]));
}

%>
<script>
   location.href='../main.jsp?year=<%=dao.getYear()%>&month=<%=dao.getMonth()%>&date=<%=dao.getDate()%>';
</script>