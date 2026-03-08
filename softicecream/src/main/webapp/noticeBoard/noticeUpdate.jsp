<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="com.softicecream.notice.*" %>
    <jsp:useBean id="ndao" class="com.softicecream.notice.NoticeDAO" scope="session"></jsp:useBean>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	
	<!-- SEO -->
	<title>Soft Ice Cream</title>
	<meta name="description" content="Semi Project2" />
	<meta name="author" content="JunBeom" />
	<link rel="shortcut icon"
		href="/softicecream/logoImg/softicecreamfavicon-removebg.png"
		type="image/x-icon" />
	
	<!-- OG (Open Graph Data)-->
	<meta property="og:title" content="준범의 포트폴리오" />
	<meta property="og:type" content="website" />
	<meta property="og:image"
		content="/softicecream/logoImg/softicecreamfavicon-removebg.png" />
</head>
<%
   String bridx_s=request.getParameter("bridx");
   if(bridx_s==null||bridx_s.equals("")){
      bridx_s="0";
   }
   int bridx=Integer.parseInt(bridx_s);
   NoticeDTO dto=ndao.noticeContent(bridx);
   
   if(dto==null){
      %>
      <script>
      window.alert('잘못된 접근 또는 삭제된 게시글 입니다');
      location.href='noticeList.jsp';
      </script>
      <%
      return;
   }
%>
<body>
<main>
   <section>
      <article>
         <h2>공지사항 작성</h2>
         <form name="noticeUpdate" action="noticeUpdate_ok.jsp">
         <input type="hidden" name="bridx" value="<%=dto.getBridx()%>">
            <table>
               <tr>
                  <th>게시판:</th>   <td>공지사항</td>
                  <th>작성자:</th>   <td><input type="text" name="writer" value="<%=dto.getWriter() %>" readonly="readonly"></td>
               </tr>
               <tr>
                  <th>제목: </th>
                  <td colspan="1"><input type="text" name="title" value="<%=dto.getTitle() %>"></td>
               </tr>
               <tr>
                  <td colspan="2">
                     <input type="text" name="content" value="<%=dto.getContent()%>">
                  </td>
               </tr>
               <tr>
                  <td colspan="2" align="right"><input type="submit" value="수정하기"></td>
               </tr>
            </table>
         </form>
      </article>
   </section>
</main>
<%@include file="/footer.jsp" %>
</body>
</html>