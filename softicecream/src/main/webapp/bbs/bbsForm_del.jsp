<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:useBean id="bdao" class="com.softicecream.bbs.BbsDAO"></jsp:useBean>
<% 
int bridx_s = Integer.parseInt(request.getParameter("bridx"));
int rnum = Integer.parseInt(request.getParameter("rnum"));
int result = 0;

switch(rnum){
case 1:result=bdao.bbs_Vac_Delete(bridx_s);break;
case 2:result=bdao.bbs_Dra_Delete(bridx_s);break;
case 3:result=bdao.bbs_Exp_Delete(bridx_s);break;
}

String msg=result>0?"결재 상신이 취소되었습니다":"상신취소 실패";
%>
<script>
window.alert('<%=msg%>');
location.href='bbsList.jsp';
</script>