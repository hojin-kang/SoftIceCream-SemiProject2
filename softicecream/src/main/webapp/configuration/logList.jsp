<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="com.softicecream.chat.*" %>
<%@ page import="java.util.*"%>
<%@ page import="com.softicecream.log.*" %>

<jsp:useBean id="chatdao" class="com.softicecream.chat.ChatDAO" scope="session"/>
<jsp:useBean id="ldao" class="com.softicecream.log.LogDAO" scope="application"/>

<%
String ename=request.getParameter("ename");
if(ename==null || ename.equals("")) ename="no";

String id=request.getParameter("id");
if(id==null) id="";

String avrop=request.getParameter("avrop");
if(avrop==null || avrop.equals("")) avrop="url";

ldao.setEname(ename);
ldao.setId(id);
ldao.setAvrop(avrop);
%>

<style>

.log-container {
    width: 100%;
    display: flex;
    flex-direction: column;
    gap: 25px;
}


.log-top {
    display: flex;
    gap: 20px;
    width: 100%;
}


.log-user-box {
    flex: 1;
    background: #fff;
    border-radius: 12px;
    padding: 20px;
    box-shadow: 0 3px 8px rgba(0,0,0,0.05);
}

.log-title {
    font-size: 20px;
    font-weight: 700;
    margin-bottom: 15px;
    color: #2b2d42;
    text-align: center;
}

.log-user-box input[type="text"] {
    padding: 8px 12px;
    border: 1px solid #ced4da;
    border-radius: 6px;
    width: 160px;
}

.log-user-box input[type="submit"] {
    padding: 8px 14px;
    background: #2b4cc2;
    color: white;
    border: none;
    border-radius: 6px;
    cursor: pointer;
}
.log-user-box input[type="submit"]:hover {
    background: #2442a3;
}

.log-user-table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 15px;
}

.log-user-table th {
    background: #e9ecf5;
    padding: 10px;
}

.log-user-table td {
    padding: 10px;
    border-bottom: 1px solid #f1f1f1;
}

.log-user-table tr:hover {
    background: #f3f6ff;
    cursor: pointer;
}

.serch_img {
    width: 38px;
    height: 38px;
    border-radius: 50%;
    object-fit: cover;
}


.log-box {
    flex: 2;
    background: #fff;
    border-radius: 12px;
    padding: 20px;
    box-shadow: 0 3px 8px rgba(0,0,0,0.05);
}

.log-box table {
    width: 100%;
    border-collapse: collapse;
}

.log-box th {
    background: #e9ecf5;
    padding: 12px;
}

.log-box td {
    padding: 12px;
    border-bottom: 1px solid #eee;
}


.log-avg-box {
    background: #fff;
    border-radius: 12px;
    padding: 20px;
    box-shadow: 0 3px 8px rgba(0,0,0,0.05);
}

.log-avg-buttons span {
    border: 1px solid #ced4da;
    padding: 7px 12px;
    border-radius: 6px;
    cursor: pointer;
    display: inline-block;
    background: #f8f9fa;
    margin-right: 8px;
}
.log-avg-buttons span:hover {
    background: #e7edff;
}

/* meter 스타일 */
.log-avg-box meter {
    width: 400px;
    height: 15px;
}
.log-avg-box meter::-webkit-meter-bar {
    background: #e9ecef;
    border-radius: 8px;
}
.log-avg-box meter::-webkit-meter-optimum-value {
    background: linear-gradient(90deg, #4dabf7, #1c7ed6);
    border-radius: 8px;
}

.caption {
    font-weight: bold;
    text-align: center;
    margin-bottom: 10px;
}
</style>

<div class="log-container">


    <div class="log-top">

        <!-- 왼쪽 사용자 목록 -->
        <div class="log-user-box">

            <div class="log-title">사원 목록</div>

            <form action="admin.jsp">
                <input type="hidden" name="pageInfo" value="7">
                <input type="text" name="ename" placeholder="사원 검색">
                <input type="submit" value="검색">
                <% if(!ename.equals("no")) { %>
                    <a href="admin.jsp?pageInfo=7&ename=no">[뒤로]</a>
                <% } %>
            </form>

            <table class="log-user-table">
                <thead>
                <tr>
                    <th>프로필</th>
                    <th>ID</th>
                    <th>이름</th>
                    <th>직급</th>
                    <th>부서</th>
                </tr>
                </thead>

                <tbody>
                <%
                ArrayList<ChatDTO> arr =
                    ename.equals("no") ? chatdao.serchAll() : chatdao.serch(ename);

                if(arr == null || arr.size() == 0){ %>
                    <tr><td colspan="5" align="center">검색 결과가 없습니다</td></tr>
                <% } else {
                    for(ChatDTO dto : arr){ %>
                        <tr onclick="location.href='admin.jsp?pageInfo=7&ename=<%=dto.getEname()%>&id=<%=dto.getCto()%>'">
                            <td><img class="serch_img" src="<%=dto.getMyphoto()%>"></td>
                            <td><%=dto.getCto()%></td>
                            <td><%=dto.getEname()%></td>
                            <td><%=dto.getGrade()%></td>
                            <td><%=dto.getDname()%></td>
                        </tr>
                    <% }
                } %>
                </tbody>

            </table>
        </div>

        <!-- 오른쪽 활동 로그 -->
        <div class="log-box">

            <table>
                <caption class="caption">
                    <% if(ename.equals("no")) { %>
                        활동 기록
                    <% } else { %>
                        <%=ename%> 활동 기록
                    <% } %>
                </caption>

                <thead>
                <tr>
                    <th>ID</th><th>URL</th><th>시간</th><th>활동</th>
                </tr>
                </thead>

                <tbody>
                <%
                ArrayList<LogDTO> logArr = ldao.logView(id);
                if(logArr == null || logArr.size() == 0){ %>
                    <tr><td colspan="4" align="center">활동 기록이 없습니다</td></tr>
                <% } else {
                    for(LogDTO dto : logArr){ %>
                        <tr>
                            <td><%=dto.getId()%></td>
                            <td><%=dto.getUrl()%></td>
                            <td><%=dto.getTime_s()%></td>
                            <td><%=dto.getAct()%></td>
                        </tr>
                    <% }
                } %>
                </tbody>
            </table>
        </div>

    </div>

    <!-- ------------------------------------
        하단 평균 분석
    ------------------------------------- -->
    <div class="log-avg-box">

        <div class="log-avg-buttons">
            <a href="admin.jsp?pageInfo=7&ename=<%=ldao.getEname()%>&id=<%=ldao.getId()%>&avrop=url">
                <span>링크</span>
            </a>
            <a href="admin.jsp?pageInfo=7&ename=<%=ldao.getEname()%>&id=<%=ldao.getId()%>&avrop=time">
                <span>시간</span>
            </a>
            <a href="admin.jsp?pageInfo=7&ename=<%=ldao.getEname()%>&id=<%=ldao.getId()%>&avrop=act">
                <span>활동내용</span>
            </a>
        </div>

        <%
        ArrayList<LogDTO> avgarr = ldao.logAvr(avrop);

        if(avgarr == null || avgarr.size() == 0){
        %>
            활동 기록이 없습니다
        <%
        } else { %>

            <table>
            <%
            for(LogDTO dto : avgarr){
                int pc = dto.getCount() * 100 / ldao.getAvrcount();
            %>

                <tr>
                    <td><%=dto.getAct()%></td>
                    <td>
                        <meter min="0" max="<%=ldao.getAvrcount()%>" value="<%=dto.getCount()%>"></meter>
                    </td>
                    <td>(총 <%=dto.getCount()%>/<%=ldao.getAvrcount()%>회 | <%=pc%>%)</td>
                </tr>

            <% } %>
            </table>

        <% ldao.setAvrcount(0); } %>

    </div>

</div>
