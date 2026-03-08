<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<jsp:useBean id="bdto" class="com.softicecream.freeboard.FreeBoardDTO"></jsp:useBean>
<jsp:useBean id="bdao" class="com.softicecream.freeboard.FreeBoardDAO"></jsp:useBean>
<jsp:useBean id="ldao" class="com.softicecream.log.LogDAO" scope="application"></jsp:useBean>
<%
ldao.setAct("게시글수정");
ldao.setAct("게시글삭제");
String str = request.getParameter("update");

if(str.equals("수정")){
	String bridx_s = request.getParameter("idx");
	int bridx = Integer.parseInt(bridx_s);
	
	String content = request.getParameter("content");
	String fname = request.getParameter("fileUpload");
	String title = request.getParameter("title");
	String writer = request.getParameter("writer");

	int result = bdao.boardUpdate(bridx, content, fname, title, writer);
	String msg = result > 0 ? "게시글 수정 완료" : "게시글 수정 실패";
	%>
	<script>
	const result = window.confirm('해당 게시글을 수정하시겠습니까?');
	if(result){
		window.alert('<%=msg %>');
		location.href='freeBoard.jsp';
	}
	</script>
	<%
}else if(str.equals("삭제")){
	String bridx_s = request.getParameter("idx");

	int bridx = Integer.parseInt(bridx_s);
	
	int result = bdao.boardDelete(bridx);
	String msg = result > 0 ? "게시글 삭제 완료" : "게시글 삭제 실패";
	%>
	<script>
		const result = window.confirm('게시글을 삭제하시겠습니까?');
		if(result){
			window.alert('<%=msg %>');
			location.href='freeBoard.jsp';
		}
	</script>
	<%
}
%>
