<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:useBean id="bdao" class="com.softicecream.bbs.BbsDAO"></jsp:useBean>
<% 
int bridx_s = Integer.parseInt(request.getParameter("bridx"));

int result=bdao.payUpdate(bridx_s);

String msg=result>0?"승인이 완료되었습니다.":"승인처리 실패";

int rnum = Integer.parseInt(request.getParameter("rnum"));

switch(rnum){
case 1:%>
<script>
window.alert('<%=msg%>');
location.href='vacationForm_read.jsp?bridx='+<%=bridx_s%>;
</script>
<%
;break;
case 2:%>
<script>
window.alert('<%=msg%>');
location.href='draftProposalForm_read.jsp?bridx='+<%=bridx_s%>;
</script>
<%
;break;
case 3:%>
<script>
window.alert('<%=msg%>');
location.href='expensesForm_read.jsp?bridx='+<%=bridx_s%>;
</script>
<%
;break;
}
%>

