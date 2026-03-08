<%@page import="com.oreilly.servlet.multipart.DefaultFileRenamePolicy"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="com.oreilly.servlet.*"%>
<jsp:useBean id="ddto" class="com.softicecream.databoard.DataBoardReplyDTO"/>
<jsp:setProperty property="*" name="ddto"/>
<jsp:useBean id="ddao" class="com.softicecream.databoard.DataBoardReplyDAO"/>
<jsp:useBean id="ldao" class="com.softicecream.log.LogDAO" scope="application"></jsp:useBean>
<%
ldao.setAct("자료업로드");
// request, savepath, size, encoding, file 이름
int size=1024*1024*20;

//databoard/data 디렉터리 만들기!
MultipartRequest mr = new MultipartRequest(request, request.getRealPath("/databoard/data/"), size, "utf-8", new DefaultFileRenamePolicy());
ddto.setTitle(mr.getParameter("title"));
ddto.setContent(mr.getParameter("content"));
ddto.setWriter(mr.getParameter("writer"));
ddto.setFname(mr.getOriginalFileName("fname"));

int count=ddao.insertDataBoard(ddto);

String msg=count>0?"자료실 업로드 완료!":"자료실 업로드 실패!";
%>
<script>
window.alert('<%=msg%>');
location.href="dataBoard.jsp";

</script>