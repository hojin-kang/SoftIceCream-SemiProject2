<%@page import="com.softicecream.roletree.RoletreeDTO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<jsp:useBean id="rdao" class="com.softicecream.roletree.RoletreeDAO"></jsp:useBean>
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
<script src="https://kit.fontawesome.com/3f5acacf0e.js"
   crossorigin="anonymous"></script>
<link rel="stylesheet" type="text/css" href="/softicecream/css/mainLayout.css">
<style>

/* 중앙 게시판 영역 고정 너비로 통일 */
.roleTree {
   background: #fff;
   border-radius:10px;
    width: 1000px;
    margin: 0 auto;
    padding:10px;
   margin-top:8%;
}
/*바깥 테이블*/
.role_table1 {
    width: 1000px; 
    border-collapse: separate;
   border-spacing: 20px;
}
/*바깥 테이블-td1*/
.role_table1_td1{
   width: 300px; 
    height: 500px;
    border-radius: 8px;
    border: 1px solid #e9e9e9;
    
    vertical-align: top;
   text-align: left;
   padding: 10px;
}
/*바깥 테이블-td2*/
.role_table1_td2{
   width: 500px; 
    height: 500px;
    border-radius: 8px;
    border: 1px solid #e9e9e9;
    
    display: flex;
    justify-content: center; 
    align-items: center;     
  
}
/*인사정보 테이블*/
.role_table2 {
   width: 480px; 
   height: 480px;
    border-collapse: collapse;
}

.role_table2 td {
    border: 1px solid #e9e9e9;
}

/* 첫 줄의 위쪽 테두리 제거 */
.role_table2 tr:first-child td {
    border-top: none;
}

/* 마지막 줄의 아래쪽 테두리 제거 */
.role_table2 tr:last-child td {
    border-bottom: none;
}

/* 각 줄의 첫 번째 셀 왼쪽 테두리 제거 */
.role_table2 tr td:first-child {
    border-left: none;
}

/* 각 줄의 마지막 셀 오른쪽 테두리 제거 */
.role_table2 tr td:last-child {
    border-right: none;
}
.title_text{
   font-weight: bold;
   height: 50px;
}
.content_text{
   text-align: left;   
    padding: 5px;      
}


.role_ul{
   list-style-type:none;
   margin: 0;
   padding-left: 16px;
}
summary {
   list-style: none;
   display: block;
   margin: 0;
   margin-bottom: 4px;
   line-height: 1.4;
}
.role_li {
   margin: 0;
   padding: 2px 0;
   line-height: 1.4;
}

</style>
</head>
<body>
   <!--  Header -->
   <%@include file="../header.jsp"%>

   <div class="mainLayout">
      <!-- Aside -->
      <%@include file="../aside.jsp"%>
      <!-- Main -->
      <main>
   <section class="roleTree">
      <h2>조직도</h2>
      <article>
      <table class="role_table1">
         <tr>
            <td class="role_table1_td1">
            <details open="open">
              <summary><i class="fa-solid fa-folder-plus"></i>회사</summary>
              <ul class="role_ul">
              <%
               ArrayList<RoletreeDTO> arr=rdao.RoletreeList();
                 
                String grade="";
               for(int i=0;i<arr.size();i++){
                  int deptcount=rdao.empCount(arr.get(i).getDname());
               %>
                <li class="role_li">
                <details>
                <summary><i class="fa-solid fa-folder-plus"></i><%=arr.get(i).getDname() %>(<%=deptcount %>)</summary>
                <ul class="role_ul">
                <% 
                ArrayList<RoletreeDTO> arr2=rdao.empList(arr.get(i).getDname());
         
                for(int j=0;j<arr2.size();j++){
                   
                   switch(arr2.get(j).getGrade()){
                   case 1:grade="부장";break;
                   case 2:grade="차장";break;
                   case 3:grade="과장";break;
                   case 4:grade="대리";break;
                   case 5:grade="주임";break;
                   case 6:grade="신입";break;
                   }
                   %>
                   <li class="role_li">
                      <i class="fa-solid fa-user"></i>
                      <a href="roleTree.jsp?name=<%=arr2.get(j).getName() %>&eidx=<%=arr2.get(j).getEidx()%>"><%=arr2.get(j).getName()%> <%=grade %></a>
                   </li>
                   <%
                   }
                  %>
                </ul>
                </details>
                </li>
                <%
               }
                %> 
              </ul>
            </details>
            </td>
            <td class="role_table1_td2">
            <table class="role_table2">
            <%
            String name=request.getParameter("name");
            if(name==null||name.equals("")){
               %>
               <tr>
                  <td colspan="2" align="center">직원을 클릭하면 상세정보가 표시됩니다.</td>
               </tr>
               <%
            }else{
               String eidx_s = request.getParameter("eidx");
               int eidx = Integer.parseInt(eidx_s);
               ArrayList<RoletreeDTO> arr3=rdao.empInfo(name, eidx);
               
               for(int i=0;i<arr3.size();i++){
            %>
               <tr>
                  <td class="title_text">이름</td>
                  <td class="content_text"><%=arr3.get(i).getName()%></td>
                  <td width="200px" rowspan="4" align="center"><img width="180px" height="200px" src="/softicecream/images/<%=arr3.get(i).getMyphoto()%>"></td>
               </tr>
               <tr>
                  <td class="title_text">부서명</td>
                  <td class="content_text"><%=arr3.get(i).getDname()%></td>
               </tr>
               <tr>
                  <td class="title_text">직급</td>
                  <td class="content_text">
                  <%
                  switch(arr3.get(i).getGrade()){
                  case 1:out.print("부장");break;
                  case 2:out.print("차장");break;
                  case 3:out.print("과장");break;
                  case 4:out.print("대리");break;
                  case 5:out.print("주임");break;
                  case 6:out.print("신입");break;
                  }
                  %>
                  </td>
               </tr>
               <tr>
                  <td class="title_text">전화번호</td>
                  <td class="content_text"><%=arr3.get(i).getTel()%></td>
               </tr>
               <tr>
                  <td class="title_text">이메일</td>
                  <td class="content_text" colspan="2"><%=arr3.get(i).getEmail()%></td>
               </tr>
               <tr>
                  <td style="font-weight: bold">자기소개</td>
                  <td class="content_text" colspan="2">
                  <%
                  if(arr3.get(i).getMyself()==null){
                     %>등록된 자기소개가 없습니다.<%
                  }else{
                     %><%=arr3.get(i).getMyself()%><%
                  }
                  %>            
                  </td>
               </tr>
      <%
         }
               
      }
      %>
            </table>
            </td>
         </tr>
      </table>
      </article>
   </section>
</main>
</div>
<%@include file="/footer.jsp" %>
</body>
</html>