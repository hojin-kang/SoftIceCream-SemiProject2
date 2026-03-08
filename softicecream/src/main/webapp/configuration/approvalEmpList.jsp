<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.softicecream.emp.EmployeeDTO"%>
<%@ page import="java.util.*"%>
<jsp:useBean id="edao" class="com.softicecream.emp.EmployeeDAO" />

<style>
#updateBtn {
    padding: 10px 22px !important;
    background: #2b4cc2 !important;
    border: none !important;
    border-radius: 10px !important;
    color: white !important;
    font-size: 15px !important;
    font-weight: 600 !important;
    cursor: pointer !important;

    box-shadow: 0 4px 10px rgba(0,0,0,0.15) !important;
    transition: 0.25s ease !important;

    display: inline-block !important;
}

#updateBtn:hover {
    background: #1f38a3 !important;
    transform: translateY(-3px) !important;
    box-shadow: 0 10px 20px rgba(0,0,0,0.2) !important;
}

#updateBtn:active {
    transform: translateY(0) !important;
    box-shadow: 0 4px 10px rgba(0,0,0,0.15) !important;
}
/* ========== 수정하기 버튼 영역 ========== */
.update-btn-wrapper {
    width: 100%;
    display: flex;
    justify-content: flex-end;
    margin-top: 18px;
    margin-bottom: 25px;
}

.approval-emp-wrapper {
    font-family: "Pretendard", "Inter", sans-serif;
    padding: 15px 15px 40px 15px;
    width: 100%;
    box-sizing: border-box;
    color: #333;
}

/* ========== 테이블 공통 ========== */
.approval-emp-wrapper table {
    width: 100%;
    border-collapse: collapse;
    background: white;
    border-radius: 10px;
    overflow: hidden;
    box-shadow: 0 2px 12px rgba(0,0,0,0.08);
    font-size: 14px;
}

.approval-emp-wrapper th {
    background: #2f3a56; 
    color: white;
    padding: 12px;
    text-align: center;
    font-weight: 600;
}

.approval-emp-wrapper td {
    padding: 12px;
    border-bottom: 1px solid #eee;
    text-align: center;
}

.approval-emp-wrapper tr:hover {
    background: #eef3ff;
}

/* ========== 버튼 ========== */
.approval-emp-wrapper button,
.approval-emp-wrapper input[type=submit] {
    padding: 8px 14px;
    background: #2f3a56;
    color: white;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    font-size: 14px;
    transition: 0.15s;
    box-shadow: 0 2px 6px rgba(0,0,0,0.1);
}

.approval-emp-wrapper button:hover {
    background: #0064cf;
}

/* ========== select ========== */
.approval-emp-wrapper select {
    padding: 6px 8px;
    border-radius: 6px;
    border: 1px solid #bbb;
    font-size: 13px;
}

/* ========== 검색 영역 ========== */
.approval-emp-wrapper #searchList {
    margin: 18px 0 8px 0;
}

.approval-emp-wrapper #searchList input[type=text] {
    padding: 8px 12px;
    border-radius: 6px;
    border: 1px solid #ccc;
    width: 180px;
}
.approval-emp-wrapper #searchList input[type=text]:focus {
    border-color: #007bff;
}

/* 검색 테이블 */
.approval-emp-wrapper .searchListContent {
    margin-top: 12px;
}

/* ========== 페이징 ========== */
.approval-emp-wrapper .pagination {
    margin-top: 20px;
    text-align: center;
    width: 100%;
}

.approval-emp-wrapper .pagination a {
    display: inline-block;
    margin: 4px 6px;  
    padding: 7px 13px;
    border-radius: 6px;
    border: 1px solid #ccc;
    text-decoration: none;
    color: #333;
    font-size: 13px;
    background: white;
    transition: 0.2s;
}

.approval-emp-wrapper .pagination a:hover {
    background: #007bff;
    color: white;
    border-color: #007bff;
}

/* 현재 선택된 페이지 */
.approval-emp-wrapper .pagination .active-page {
    background: #007bff;
    color: white !important;
    border-color: #007bff;
    font-weight: 700;
    box-shadow: 0 2px 6px rgba(0,0,0,0.15);
}
</style>
<%
String id = session.getAttribute("id").toString();

int allTotalCnt = edao.empAllListCnt(id);
int listSize = 10;
int pageSize = 5;
String allCurrentPage_s = (String) request.getParameter("allCurrentPage");
if(allCurrentPage_s == null || allCurrentPage_s == ""){
	allCurrentPage_s ="1";
}
String currentPage_s = request.getParameter("currentPage");
if(currentPage_s == null || currentPage_s.equals("")){
		currentPage_s="1";
}
int currentPage = Integer.parseInt(currentPage_s);
String input = (String) request.getParameter("input");
if(input == null){
	input = "name";
}

String search = (String) request.getParameter("search");
if(search == null ||search.equals("")){
	search = "";
}
int allCurrentPage = Integer.parseInt(allCurrentPage_s);
int allTotalPage = (int) Math.ceil((double)allTotalCnt/listSize);
int allUserGroup = allCurrentPage/pageSize;
if(allCurrentPage%pageSize == 0){
	allUserGroup--;
}
%>
<div class="approval-emp-wrapper">
<article>
	<form id="adminUpdate" action="approvalEmpUpdate_ok.jsp">
	
		<div>
			<table border="1" cellspacing="0">
				<tr>
					<th>일괄선택<input type="checkbox" id="selectAll"></th>
					<th>번호</th>
					<th>아이디</th>
					<th>이름</th>
					<th>전화번호</th>
					<th>주소</th>
					<th>이메일</th>
					<th>부서</th>
					<th>직책</th>
					<th>직급</th>
					<th>승인/대기</th>
				</tr>
				<%
				ArrayList<EmployeeDTO> result = edao.getEmpList(id, allCurrentPage, listSize);
				for (int i = 0; i < result.size(); i++) {
				%>
				<tr>
					<td>
					<input type="checkbox" name="updateCheck">
					<input name="eidx" type="hidden" value="<%=result.get(i).getEidx() %>">
					</td>
					<td ><%=result.get(i).getEidx()%></td>
					<td><%=result.get(i).getId()%></td>
					<td><%=result.get(i).getName()%></td>
					<td><%=result.get(i).getTel()%></td>
					<td><%=result.get(i).getAddr()%></td>
					<td><%=result.get(i).getEmail()%></td>
					<td>
					<select name="deptno">
					<option value="0"<%=result.get(i).getDeptno() == 0? "selected":"" %>>부서없음</option>
					<option value="1"<%=result.get(i).getDeptno() == 1? "selected":"" %>>인사</option>
					<option value="2"<%=result.get(i).getDeptno() == 2? "selected":"" %>>회계</option>
					<option value="3"<%=result.get(i).getDeptno() == 3? "selected":"" %>>재무</option>
					<option value="4"<%=result.get(i).getDeptno() == 4? "selected":"" %>>영업</option>			
					</select>
					</td>
					<td>
					<select name="role">
					<option value="0" <%=result.get(i).getRole().equals("0")? "selected":"" %>>할당없음</option>
					<option value="1" <%=result.get(i).getRole().equals("1")? "selected":"" %>>관리자</option>
					<option value="2" <%=result.get(i).getRole().equals("2")? "selected":"" %>>팀장</option>
					<option value="3" <%=result.get(i).getRole().equals("3")? "selected":"" %>>팀원</option>		
					</select>
					</td>
					<td>
					<select name="grade">
					<option value="1" <%=result.get(i).getGrade().equals("1")? "selected":"" %>>부장</option>
					<option value="2" <%=result.get(i).getGrade().equals("2")? "selected":"" %>>차장</option>
					<option value="3" <%=result.get(i).getGrade().equals("3")? "selected":"" %>>과장</option>		
					<option value="4" <%=result.get(i).getGrade().equals("4")? "selected":"" %>>대리</option>		
					<option value="5" <%=result.get(i).getGrade().equals("5")? "selected":"" %>>주임</option>		
					<option value="6" <%=result.get(i).getGrade().equals("6")? "selected":"" %>>신입</option>		
					</select>
					</td>
					<td >
					<select name="estatus">
					<option value="대기"<%=result.get(i).getEstatus().equals("대기")? "selected":""%>>대기
					<option value="승인"<%=result.get(i).getEstatus().equals("승인")? "selected":""%>>승인
					</select></td>
				</tr>
				<%}%>
			</table>
			<!-- 오른쪽 정렬된 수정 버튼 -->
<div class="update-btn-wrapper">
    <button type="submit" id="updateBtn">수정하기</button>
</div>
<div class="pagination">
    <% if(allUserGroup != 0){ %>
        <a href="admin.jsp?pageInfo=3&input=<%=input%>&search=<%=search%>&currentPage=<%=currentPage%>&allCurrentPage=<%=allUserGroup*pageSize-pageSize+1%>">&lt;&lt;</a>
    <% } %>

 <% 
        for(int i = allUserGroup*pageSize+1; i < allUserGroup*pageSize+6; i++){
            if(i > allTotalPage) break;

            String activeClass = (i == allCurrentPage) ? "active-page" : "";
    %>
        <a class="<%=activeClass%>"
           href="admin.jsp?pageInfo=3&input=<%=input%>&search=<%=search%>&currentPage=<%=currentPage%>&allCurrentPage=<%=i%>">
           <%=i%>
        </a>
    <% } %>

    <% if(allTotalPage >= (allUserGroup*pageSize)+1+pageSize){ %>
        <a href="admin.jsp?pageInfo=3&input=<%=input%>&search=<%=search%>&currentPage=<%=currentPage%>&allCurrentPage=<%=allUserGroup*pageSize+pageSize+1%>">&gt;&gt;</a>
    <% } %>
</div>

		</div>
	</form>
</article>
<hr>
<%


String pageInfo_s  =request.getParameter("pageInfo");
int pageInfo=Integer.parseInt(pageInfo_s);


int totalCount = edao.empSearchCnt(id, input, search);
int totalPage = (int) Math.ceil((double)totalCount/listSize);
int userGroup = currentPage/pageSize;
if(currentPage%pageSize == 0){
	userGroup--;
}

ArrayList<EmployeeDTO> search_result = edao.empSearch(id, input, search, currentPage, listSize);
%>
<article>
<form name="searchArea" action="admin.jsp">
<div id="searchList">
<input type="hidden" name="pageInfo" value="3">
<select name="input">
<option value="name">이름
<option value="id">아이디
<option value="dname">부서
</select>
<input type="text" name="search">
<button type="submit">검색</button>
<div class="searchListContent">
<table>
<tr>
<th>사원번호</th>
<th>아이디</th>
<th>이름</th>
<th>전화번호</th>
<th>주소</th>
<th>이메일</th>
<th>부서</th>
<th>승인/대기</th>
</tr>
<%for(int i=0; i<search_result.size(); i++){%>
<tr>
	<td><%=search_result.get(i).getEidx()%></td>
	<td><%=search_result.get(i).getId()%></td>
	<td><%=search_result.get(i).getName()%></td>
	<td><%=search_result.get(i).getTel()%></td>
	<td><%=search_result.get(i).getAddr()%></td>
	<td><%=search_result.get(i).getEmail()%></td>
	<td><%=search_result.get(i).getDname() %></td>
	<td><%=search_result.get(i).getEstatus()%></td>
	</tr>
<%}%>
</table>
</div>
<div class="pagination">
    <% if(userGroup != 0){ %>
        <a href="admin.jsp?pageInfo=3&input=<%=input%>&search=<%=search%>&currentPage=<%=userGroup*pageSize-pageSize+1%>&allCurrentPage=<%=allCurrentPage%>">&lt;&lt;</a>
    <% } %>

        <% 
        for(int i = userGroup*pageSize+1; i < userGroup*pageSize+6; i++){
            if(i > totalPage) break;

            String activeClass = (i == currentPage) ? "active-page" : "";
    %>
        <a class="<%=activeClass%>"
           href="admin.jsp?pageInfo=3&input=<%=input%>&search=<%=search%>&currentPage=<%=i%>&allCurrentPage=<%=allCurrentPage%>">
           <%=i%>
        </a>
    <% } %>
	
    <% if(totalPage >= (userGroup*pageSize)+1+pageSize){ %>
        <a href="admin.jsp?pageInfo=3&input=<%=input%>&search=<%=search%>&currentPage=<%=userGroup*pageSize+pageSize+1%>&allCurrentPage=<%=allCurrentPage%>">&gt;&gt;</a>
    <% } %>
</div>

</div>
</form>
</article>
</div>
<script>
var checkboxes = document.getElementsByName('updateCheck');
var formSubmit = document.getElementById('adminUpdate');

// 일괄 선택
document.getElementById('selectAll').addEventListener('change', function(){
	if(document.getElementById('selectAll').checked==true)
	    for(var i = 0; i < checkboxes.length; i++){
			checkboxes[i].checked =true;
	    }
	else{
		    for(var i = 0; i < checkboxes.length; i++){
				checkboxes[i].checked =false;
		    }
	    }
})

// 수정된 항목만 수정하기 
formSubmit.addEventListener('submit', function(e){
    var eidxs = document.getElementsByName('eidx');
    var deptnos = document.getElementsByName('deptno');
    var roles = document.getElementsByName('role');
    var grades = document.getElementsByName('grade');
    var estatuses = document.getElementsByName('estatus');
    var hasChecked = false;
    for(var i = 0; i < checkboxes.length; i++){
		if(checkboxes[i].checked){
			hasChecked = true;
		}
    }
    
    if(!hasChecked){
    		e.preventDefault();
    		window.alert('수정할 항목 선택')
    		return;
    }
    
    for(var i = 0; i < checkboxes.length; i++){
    		if(!checkboxes[i].checked){
            eidxs[i].disabled = true;
            deptnos[i].disabled = true;
            roles[i].disabled = true;
            grades[i].disabled = true;
            estatuses[i].disabled = true;
        }
    }
});


</script>
