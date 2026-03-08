<%@page import="com.softicecream.bbs.BbsDTO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:useBean id="bdao" class="com.softicecream.bbs.BbsDAO"></jsp:useBean>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Soft Ice Cream</title>
<style>
/* ===== 전체 레이아웃 ===== */
main {
    display: flex;
}
section {
    width: 800px;
    margin: 0 auto;
}

/* ===== 제목 ===== */
h2 {
    text-align: center;
    font-size: 24px;
    font-weight: 700;
    margin-bottom: 25px;
    color: #333;
}

/* ===== 문서 카드 ===== */
form article {
    background: #ffffff;
    border: 1px solid #e5e5e5;
    box-shadow: 0 1px 3px rgba(0,0,0,0.05);
    border-radius: 10px;
    padding: 25px;
}

#table1 {
    width: 100%;
    border-collapse: collapse;
    font-size: 14px;
}

/* ===== 테이블 헤더 ===== */
th {
    background-color: #f7f7f7;
    padding: 12px 10px;
    font-size: 14px;
    width: 120px;
    border: 1px solid #e5e5e5;
    text-align: center;
}

/* ===== 테이블 데이터 ===== */
td {
    border: 1px solid #e5e5e5;
    padding: 10px;
    background: #fff;
    font-size: 14px;
}

/* ===== 제출 버튼 ===== */
input[type="button"] {
    padding: 9px 18px;
    background: #4A90E2;
    color: white;
    border: none;
    border-radius: 6px;
    font-size: 14px;
    cursor: pointer;
}

input[type="button"]:hover {
    background: #3b78c3;
}

/* ===== 결재라인 테이블 ===== */
#table2div {
	margin-left: auto;
	width: 285px;
    background: #ffffff;
    border: 1px solid #e5e5e5;
    box-shadow: 0 1px 3px rgba(0,0,0,0.05);
    border-radius: 10px;
    padding: 10px;
}

#table2{
	width: 260px;
	margin-left: auto;
}

.td_2 {
	text-align: center;
}

</style>
<script src="https://kit.fontawesome.com/3f5acacf0e.js"
	crossorigin="anonymous"></script>
<link rel="stylesheet" type="text/css"
	href="/softicecream/css/mainLayout.css">
</head>
<%
int bridx_s=Integer.parseInt(request.getParameter("bridx"));
BbsDTO dto=bdao.bbs_Vac_Content(bridx_s);

int rnum=0;
BbsDTO dto2 = bdao.apprLoad(bridx_s);

String grade="";

switch(Integer.parseInt(dto.getGrade())){
case 1:grade="부장";break;
case 2:grade="차장";break;
case 3:grade="과장";break;
case 4:grade="대리";break;
case 5:grade="주임";break;
case 6:grade="신입";break;
}
%>
<body>
<!--  Header -->
<%@include file="../header.jsp"%>

<div class="mainLayout">
	<!-- Aside -->
	<%@include file="../aside.jsp"%>
	<!-- Main -->
	<main>
		<section>
		   <div id="table2div">
			<table cellspacing="0" id="table2">
				<tr>
					<th>요청자</th>
					<th>결재자</th>
					<th>결재상태</th>
				</tr>
				<tr>
					<td class="td_2"><%=dto.getName()%></td>
					<td class="td_2">
					<%if(dto2!=null){
						%><%=dto2.getName() %><%
					}
					%>
					</td>
					<td class="td_2" rowspan="2"><%=dto.getPstatus() %></td>
				</tr>
				<tr>
					<td style="font-size:13px" class="td_2"><%=dto.getWritedate()%></td>
					<td style="font-size:13px" class="td_2">
					<%if(dto2!=null){
						%><%=dto2.getPdate() %><%
					}
					%>
					</td>
				</tr>
			</table>
			</div>
		   <h2>휴 가 신 청 서</h2>
		   <form name="vacation_read">
		   <article>
		      <table cellspacing="0" id="table1">
		         <tr>
		            <th>제목</th>
		            <td colspan="4"><%=dto.getTitle() %></td>
		         </tr>
		         <tr>
		            <th>부서</th>
		            <td colspan="4"><%=dto.getDname() %></td>
		         </tr>
		         <tr>
		            <th>성명</th>
		            <td colspan="4"><%=dto.getName() %></td>
		         </tr>
		         <tr>
		            <th>직급</th>
		            <td colspan="4"><%=grade %></td>
		         </tr>
		         <tr>
		            <th>휴가종류</th>
		            <%
		            String ch1="";
		            String ch2="";
		            String ch3="";
		            String ch4="";
		            
		            if(dto.getType().equals("연/월차")){
		               ch1="checked";
		            }else if(dto.getType().equals("경조사")){
		               ch2="checked";
		            }else if(dto.getType().equals("병가")){
		               ch3="checked";
		            }else if(dto.getType().equals("기타")){
		               ch4="checked";
		            }
		            %>
		            <th colspan="4">
		               <input type="radio" name="type" value="연/월차" <%=ch1 %> disabled>연/월차&nbsp;&nbsp;&nbsp;&nbsp;
		               <input type="radio" name="type" value="경조사" <%=ch2 %> disabled>경조사&nbsp;&nbsp;&nbsp;&nbsp;
		               <input type="radio" name="type" value="병가" <%=ch3 %> disabled>병가&nbsp;&nbsp;&nbsp;&nbsp;
		               <input type="radio" name="type" value="기타" <%=ch4 %> disabled>기타
		            </th>
		            
		         </tr>
		         <tr>
		            <th rowspan="2">기간</th>
		            <td colspan="2"><%=dto.getStadate() %></td>
		            <td rowspan="2" colspan="2"></td>
		         </tr>
		         <tr>      
		            <td colspan="2"><%=dto.getEnddate() %></td>
		         </tr>
		         <tr>
		            <th>휴가 사유</th>
		            <td colspan="4"><%=dto.getContent() %></td>
		         </tr>
		         <tr>
		            <td colspan="5" height="290px">위의 사유로 휴가를 신청하오니 재가바랍니다.</td>
		         </tr>
		         <tr>
		            <td colspan="5" align="right">
		            <%
					if(roleopen){
						if(dto2==null){
							rnum = Integer.parseInt(request.getParameter("rnum"));
						%>
						<input type="button" value="승인" id="vac_appr_bt">
						<%
						}
					}else{
						if(dto.getPstatus().equals("대기")){
							rnum = Integer.parseInt(request.getParameter("rnum"));
						%>
						<input type="button" value="상신취소" id="vac_del_bt">
						<%
						}
					}
					%>
		            </td>
		         </tr>
		      </table>
		   </article>
		   </form>
		</section>
	</main>
	</div>
	<%@include file="/footer.jsp" %>
<script>
const vac_appr_bt=document.getElementById('vac_appr_bt');
if(vac_appr_bt){
	vac_appr_bt.addEventListener('click',function(){
		location.href='bbsForm_appr.jsp?bridx='+<%=bridx_s%>+'&rnum='+<%=rnum%>;
	})
}

const vac_del_bt=document.getElementById('vac_del_bt');
if(vac_del_bt){
	vac_del_bt.addEventListener('click',function(){
		location.href='bbsForm_del.jsp?bridx='+<%=bridx_s%>+'&rnum='+<%=rnum%>;
	})
}
</script>
</body>
</html>