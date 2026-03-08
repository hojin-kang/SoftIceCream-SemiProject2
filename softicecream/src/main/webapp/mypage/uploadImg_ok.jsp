<%@ page import="com.oreilly.servlet.MultipartRequest"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:useBean id="edao" class="com.softicecream.emp.EmployeeDAO"/>
<jsp:useBean id="ldao" class="com.softicecream.log.LogDAO" scope="application"></jsp:useBean>
<%
ldao.setAct("프로필업로드");
String savePath = request.getRealPath("/images/");
int maxSize=1024*1024*20;
MultipartRequest mr =  new MultipartRequest(request, savePath, maxSize, "utf-8");
String fileName=mr.getFilesystemName("upload");
int result=edao.updateImg(fileName, (String)session.getAttribute("id"));

String msg = result>0? "프로필 업로드":"프로필 업로드 실패";
%>
<script>
window.alert('<%=msg%>');
opener.location.reload();
window.self.close();
</script>