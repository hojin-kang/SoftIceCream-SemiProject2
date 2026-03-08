<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="com.oreilly.servlet.multipart.DefaultFileRenamePolicy"%>
<%@page import="com.oreilly.servlet.*" %>
<jsp:useBean id="bdto" class="com.softicecream.freeboard.FreeBoardDTO"></jsp:useBean>
<jsp:useBean id="bdao" class="com.softicecream.freeboard.FreeBoardDAO"></jsp:useBean>
<jsp:useBean id="ldao" class="com.softicecream.log.LogDAO" scope="application"></jsp:useBean>
<%
ldao.setAct("게시글업로드");
//파일 관련 (MultipartRequest)
String savepath = request.getRealPath("/images/");
int size = 20971520;
MultipartRequest mr = new MultipartRequest(request, savepath, size, "utf-8", new DefaultFileRenamePolicy());

bdto.setFname(mr.getFilesystemName("imgUpload"));

// content 관련
String boardSelect = mr.getParameter("boardSelect");
String title = mr.getParameter("title");
String content = mr.getParameter("content");
String writer = mr.getParameter("writer");

if(boardSelect.equals("1")){
	bdto.setBnum(1);
}else if(boardSelect.equals("2")){
	bdto.setBnum(2);
}else if(boardSelect.equals("3")){
	bdto.setBnum(3);
}

bdto.setWriter(writer);
bdto.setTitle(title);
bdto.setContent(content);

int result = bdao.boardWriter(bdto);
String msg = result>0?"글쓰기 성공":"글쓰기 실패";
%>
<script>
	window.alert('<%=msg%>');
	location.href='freeBoard.jsp';
</script>