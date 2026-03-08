<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 <%@page import="com.oreilly.servlet.multipart.DefaultFileRenamePolicy"%>
<%@page import="com.oreilly.servlet.*" %>   
<jsp:useBean id="bdto" class="com.softicecream.notice.NoticeDTO"></jsp:useBean>
<jsp:setProperty property="*" name="bdto"/>
<jsp:useBean id="bdao" class="com.softicecream.notice.NoticeDAO" scope="session"></jsp:useBean>
<jsp:useBean id="ldao" class="com.softicecream.log.LogDAO" scope="application"></jsp:useBean>
<%
ldao.setAct("공지사항업로드");
String savepath = request.getRealPath("/images/");
System.out.println(savepath);
int size = 20971520;
MultipartRequest mr = new MultipartRequest(request, savepath, size, "utf-8", new DefaultFileRenamePolicy());

bdto.setFname(mr.getFilesystemName("imgUpload"));

String boardSelect = mr.getParameter("boardSelect");
String title = mr.getParameter("title");
String content = mr.getParameter("content");
String writer=mr.getParameter("writer");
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

int count=bdao.noticeAdd(bdto);
String msg=count>0?"공지사항 등록완료":"공지사항 등록실패";
%>
<script>
   window.alert('<%=msg%>');
   location.href='noticeList.jsp';
</script>