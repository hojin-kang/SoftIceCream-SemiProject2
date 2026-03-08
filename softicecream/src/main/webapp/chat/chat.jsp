<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.util.*" %>
<%@page import="com.softicecream.chat.*" %>
<jsp:useBean id="chatdao" class="com.softicecream.chat.ChatDAO" scope="session"></jsp:useBean>
<%
String id=(String)session.getAttribute("id");
String link=chatdao.getLink();
String click=chatdao.getClick();
String cto=request.getParameter("cto");

%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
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
<style>
 /* ===== 전체 기본 스타일 ===== */
body {
    margin: 0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background-color: #f0f2f5;
    color: #333;
}

a {
    text-decoration: none;
    color: inherit;
}

/* ===== 채팅 아이콘 ===== */
.img {
    position: fixed;
    bottom: 20px;
    right: 20px;
    z-index: 9999;
    display: flex;
    flex-direction: column;
    align-items: center;
}

.chat_img {
    width: 60px;
    height: 60px;
    cursor: pointer;
    border-radius: 50%;
    box-shadow: 0 6px 12px rgba(0,0,0,0.2);
    transition: transform 0.2s ease, box-shadow 0.2s ease;
}

.chat_img:hover {
    transform: scale(1.1);
    box-shadow: 0 8px 16px rgba(0,0,0,0.3);
}

.img span {
    margin-top: 5px;
    font-size: 12px;
    font-weight: bold;
    color: #fff;
    background-color: #ff4757;
    padding: 4px 10px;
    border-radius: 12px;
    box-shadow: 0 2px 4px rgba(0,0,0,0.2);
}

/* ===== 채팅창 공통 ===== */
.chat_main, .chat_main_serch {
    position: fixed;
    bottom: 20px;
    right: 20px;
    z-index: 9999;
    background-color: #ffffff;
    width: 360px;
    height: 500px; 
    padding: 12px;
    border-radius: 20px;
    box-shadow: 0 12px 24px rgba(0,0,0,0.15);
    display: flex;
    flex-direction: column;
    overflow: hidden; 
    transition: all 0.3s ease;
}

/* ===== 닫기 버튼 ===== */
.div_x {
    display: flex;
    justify-content: flex-end;
    margin-bottom: 8px;
}
.back{
      margin-right:7px;
      font-size: 18px;
    font-weight: bold;
    color: #888;
   }
.back a:hover {
    color: #ff4757;
}
.x a {
    font-size: 18px;
    font-weight: bold;
    color: #888;
    transition: color 0.2s ease;
}

.x a:hover {
    color: #ff4757;
}

/* ===== 검색 버튼 ===== */
.div_add {
    display: flex;
    justify-content: flex-end;
    margin-bottom: 12px;
}

.add [type="button"] {
    background-color: #1e90ff;
    color: #fff;
    border: none;
    padding: 6px 14px;
    border-radius: 14px;
    cursor: pointer;
    font-weight: bold;
    transition: background-color 0.2s ease;
}

.add [type="button"]:hover {
    background-color: #1c7ed6;
}

/* ===== 채팅 로그 ===== */
.chat_log {
    flex: 1;
    display: flex;
    flex-direction: column;
    overflow-y: auto; 
    padding-right: 5px;
    margin-bottom: 10px;
}

.log {
    display: flex;
    align-items: center;
    padding: 8px 10px;
    margin-bottom: 8px;
    border-radius: 14px;
    background-color: #f7f7f7;
    transition: background-color 0.2s ease;
}

.log:hover {
    background-color: #e9ecef;
}
.serch_img{
    width: 40px;
    height: 40px;
    border-radius: 50%;
    background-color: #adb5bd;
    display: inline-block;
    text-align: center;
    line-height: 40px;
    font-weight: bold;
    margin-right: 10px;
}
.log_img {
    width: 40px;
    height: 40px;
    border-radius: 50%;
    background-color: #adb5bd;
    display: inline-block;
    text-align: center;
    line-height: 40px;
    font-weight: bold;
    margin-right: 10px;
}

.log_name {
    font-weight: 600;
    margin-right: 5px;
}

.log_id {
    font-size: 12px;
    color: #868e96;
}

.log_noread {
    background-color: #ff6b6b;
    color: #fff;
    padding: 2px 8px;
    border-radius: 12px;
    font-size: 12px;
    margin-left: auto;
}

/* ===== 채팅 메시지 ===== */
.chat_log .you, .chat_log .me {
    max-width: 80%;
    margin-bottom: 10px;
    padding: 10px 14px;
    border-radius: 20px;
    position: relative;
    word-wrap: break-word;
    font-size: 14px;
}

.chat_log .you {
    background-color: #d0ebff;
    align-self: flex-start;
}
.you .id{
   color: gray;
   font-size:10px;
   margin-left:3px; 
}   
.you_img {
  
  border-radius:50%;
  width: 30px;
   height: 30px;
}
.chat_log .me {
    background-color: #ffeaa7;
    align-self: flex-end;
}

.chat_log .me .time {
    font-size: 10px;
    color: #868e96;
    margin-top: 4px;
    display: block;
    text-align: right;
}
.chat_log .you .time {
    font-size: 10px;
    color: #868e96;
    margin-top: 4px;
    display: block;
    text-align: left;
}

/* ===== 메시지 입력 ===== */
.chat_text {
    margin-top: 5px;
}

.chat_text form {
    display: flex;
    gap: 6px;
}

.chat_text textarea {
    flex: 1;
    border-radius: 18px;
    border: 1px solid #ced4da;
    padding: 10px 12px;
    resize: none;
    font-size: 14px;
    height: 50px;
}

.chat_text [type="submit"] {
    background-color: #1e90ff;
    color: white;
    border: none;
    padding: 0 16px;
    border-radius: 14px;
    cursor: pointer;
    font-weight: bold;
    transition: background-color 0.2s ease;
}

.chat_text [type="submit"]:hover {
    background-color: #1c7ed6;
}

/* ===== 검색창 ===== */
.chat_main_serch {
    width: 400px;
}

.serch input[type="search"] {
    width: 70%;
    padding: 6px 12px;
    border-radius: 20px;
    border: 1px solid #ced4da;
}

.serch input[type="submit"] {
    border-radius: 14px;
    border: none;
    padding: 6px 14px;
    background-color: #1e90ff;
    color: white;
    font-weight: bold;
    cursor: pointer;
}

.serch_all {
    overflow-y: auto;
    max-height: 350px;
    margin-top: 10px;
}

.serch_all table {
    width: 100%;
    border-collapse: collapse;
}

.serch_all th, .serch_all td {
    padding: 8px;
    text-align: center;
    border-bottom: 1px solid #eee;
}

.serch_all th {
    background-color: #f7f7f7;
    font-weight: 600;
}

.row_click:hover {
    background-color: #f1f3f5;
    cursor: pointer;
}

/* ===== 검색 결과 ===== */
.after_serch_ok {
    background-color: #f7f7f7;
    padding: 8px 10px;
    border-radius: 14px;
    margin-bottom: 6px;
    display: flex;
    align-items: center;
    justify-content: space-between;
}

.after_serch_ok a {
    display: flex;
    align-items: center;
    gap: 10px;
}

.after_serch_ok .serch_img {
    width: 40px;
    height: 40px;
    border-radius: 50%;
    background-color: #adb5bd;
    display: inline-block;
    text-align: center;
    line-height: 40px;
}

.sendname {
    font-weight: bold;
    text-align: center;
    padding: 6px 0;
    border-bottom: 1px solid #e9ecef;
    margin-bottom: 10px;
}
.chat_date{
   text-align: center;
   border-radius:15px;
   background-color: #ccc;
   color: white;
   margin:7px auto !important;
   width: 70%;
     
   }
</style>

</head>
<body>
<main>
<section>
<!-- 시작아이콘 -->
<article class="1">
<%
if(click.equals("no")){
   int nocount=chatdao.noReadCount(id);
%>
<div class="img">
<a href="<%=link %>?click=on"><img class="chat_img" src="/softicecream/logoImg/message.png"></a>
<br><span>새 메세지:<%=nocount %>개</span>
</div>

<!-- 채팅 아이콘 눌렀을 때 -->

<%}
if(click.equals("on")){ %>
   <div class="chat_main">   
      <div class="div_x">
      <span class="back"><a href="<%=link%>?click=no">←</a></span><span class="x"><a href="<%=link%>?click=no">X</a></span>
      </div>
      <div class="div_add">   
      <span class="add"><input type="button" id="add" value="검색"></span>
      </div>
      <div class="main_log">
         <%
            ArrayList<ChatDTO> arr=chatdao.mainLog(id);
            if(arr==null||arr.size()==0){
               %>
               <div class="chatlog_no">아직 대화내용이 없습니다!</div>
               
               <%
            }else{
               for(int i=0;i<arr.size();i++){
                  ChatDTO dto=arr.get(i);
                  
                  %>
                  <div class="log">
                        
                     <a href="/softicecream/chat/chatUpdate.jsp?click=write&cto=<%=dto.getCfrom()%>">
                     <span class="log_img"><img  class="log_img" src="<%=dto.getMyphoto() %>"></span><!-- 프로필 이미지영역 -->
                     <span class="log_name"><%=dto.getEname() %></span>
                     <span class="log_id">[<%=dto.getCfrom()%>]</span>   
                     <%if(dto.getNoread()!=0){ %>
                     <span class="log_noread"><%=dto.getNoread() %></span>
                     <%} %>
                     </a>
                                       
                  </div>
                  <%
               
            }
            %>   
      </div>
   </div>   
   <%} 
   }%>
   
</article>

<!-- 검색 아이콘 눌렀을 때 -->

   <%      
      if(click.equals("add")){
      %>
      
   <article>
   <div class="chat_main_serch">
      
      <div class="div_x">
      <span class="back"><a href="<%=link%>?click=on">←</a></span><span class="x"><a href="<%=link%>?click=no">X</a></span>
      </div>
      
      <div class="serch">
      <h4>사원검색</h4>
         <form name="serch" action="<%=link%>">
         <input type="hidden" name="click" value="serch">         
         <span ><input type="search" name="ctoname"></span>
         <span class="serch_go"><input type="submit" value="검색"></span>
         </form>
   </div>
   <div class="serch_all">
   <table>
   <thead>
   <tr>
      <th>프로필</th>
      <th>사원 ID</th>
      <th>사원 이름</th>
      <th>직급</th>
      <th>부서명</th>
   </tr>
   </thead>
   <tbody>
      <%
      ArrayList<ChatDTO> arr=chatdao.serchAll();
      if(arr==null||arr.size()==0){
         %>
         <tr>
         <td>검색 결과가 없습니다</td>
         </tr>
         <%
      }else{
         for(int i=0;i<arr.size();i++){
            ChatDTO dto=arr.get(i);
            if(!dto.getCto().equals(id)){
            %>                              
            <tr onclick="location.href='<%=link%>?click=write&cto=<%=dto.getCto()%>'" class="row_click">            
               <td><img  class="serch_img" src="<%=dto.getMyphoto() %>"></td>
               <td><%=dto.getCto()%></td>
               <td><%=dto.getEname() %></td>
               <td><%=dto.getGrade() %></td>
               <td><%=dto.getDname() %></td>
            </tr>                     
            <%
            }
         }
         }
   %>
   </tbody>
   </table>
   </div>
</div>   
</article>      
      <%}%>
   

<!-- 검색했을때 -->
<%
if(click.equals("serch")){
%>
   <article class="2">
   <div class="chat_main">
<div class="div_x">
<span class="back"><a href="<%=link%>?click=on">←</a></span><span class="x"><a href="<%=link%>?click=no">X</a></span></div>
   <h4>검색결과</h4>
   <div class="after_serch">
<%   
   String ctoname=request.getParameter("ctoname");
   ArrayList<ChatDTO> arr=chatdao.serch(ctoname);
   if(arr==null||arr.size()==0){
      %>
      <div class="after_serch_no">검색 결과가 없습니다</div>
      
      <%
   }else{
      for(int i=0;i<arr.size();i++){
         ChatDTO dto=arr.get(i);
         if(!dto.getCto().equals(id)){
         %>
         <div class="after_serch_ok">
         <a href="<%=link%>?click=write&cto=<%=dto.getCto()%>">
            <span ><img  class="serch_img" src="<%=dto.getMyphoto() %>"></span>
            <span class="serch_name"><%=dto.getEname() %></span>
            <span class="serch_id">[<%=dto.getCto()%>]</span>
            <span class="serch_dname"><%=dto.getDname()%></span>                        
         </a>   
         </div>
         <%
         }
      }
   }
%>
</div>
</div>
</article>
   
<%} %>

<!-- 글쓰기&대화내용 -->
<%
if(click.equals("write")){
   ArrayList<ChatDTO> arr=chatdao.chatLog(id, cto);
   String chatname="";
   for(int i=0;i<arr.size();i++){
      ChatDTO dto=arr.get(i);
      if(dto.getCfrom().equals(cto)){
         chatname=dto.getEname();
         break;
      }   
   }
   %>
   <article class="3">
      <div class="chat_main">
      <div class="div_x">
      <span class="back"><a href="<%=link%>?click=on">←</a></span><span class="x"><a href="<%=link%>?click=no">X</a></span></div>
      <div class="sendname"><%=chatname %></div>
         <div class="chat_log">
         
            <%
            
            if(arr==null||arr.size()==0){
               %>
               <div class="chatlog_no">아직 대화내용이 없습니다!</div>
               
               <%
            }else{
               String date1="";
               for(int i=0;i<arr.size();i++){
                  ChatDTO dto=arr.get(i);
                  if(i==0){
                     date1=dto.getTime().substring(0,10);
                     %>
                     <div class="chat_date"><%=dto.getTime().substring(0,10) %>일</div>
                     <%
                  }
                  
                  if(!dto.getTime().substring(0,10).equals(date1)){
                     date1=dto.getTime().substring(0,10);
                     %>
                     <div class="chat_date"><%=dto.getTime().substring(0,10) %>일</div>
                     <%
                  }
                  
                  if(!id.equals(dto.getCfrom())){
                  %>
                  <div class="you">
                  
                  <div class="you_header">
                     <span ><img  class="you_img" src="<%=dto.getMyphoto() %>"></span>
                     <span class="name"><%=dto.getEname()%></span>
                     <span class="id">[<%=dto.getCfrom()%>]</span>
                  </div>   
                  <div class="you_content">
                     <span class="content"><%=dto.getContent() %></span>            
                     <br>
                     <span class="time"><%=dto.getTime() %>분</span>
                  </div>                        
                  </div>
                  <%
                  }else{
                     %>                     
                        <div class="me">
                        <span class="content"><%=dto.getContent() %></span>            
                        <br>
                        <span class="time"><%=dto.getTime() %>분</span>
                                             
                     </div>
                     <%
                  }
               }
            }
            %>
         </div>
         
         <div class="chat_text">
            <form name="chat_text" action="/softicecream/chat/chatWrite_ok.jsp">
               <input type="hidden" name="cfrom" value="<%=id%>">
               <input type="hidden" name="cto" value="<%=cto%>">
               <textarea name="content" placeholder="메세지를 입력하세요" required></textarea>
               <input type="submit" value="전송">         
            </form>
         </div>
      </div>
   </article>   
   <%
}
%>

</section>
</main>
<script>
window.onload = function () {
    const chatLog = document.querySelector(".chat_log");
    if (chatLog) {
        chatLog.scrollTop = chatLog.scrollHeight;
    }
};
</script>
</body>
<script>
var add=document.getElementById('add');
add.onclick=function(){
   location.href='<%=link%>'+'?click=add';
}
</script>






</html>