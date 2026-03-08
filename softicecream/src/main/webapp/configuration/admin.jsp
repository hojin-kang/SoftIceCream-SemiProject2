<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<!-- SEO -->
	<title>Soft Ice Cream 관리자 페이지</title>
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
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

html, body {
    width: 100%;
    height: 100%;
    overflow: hidden;
    font-family: "Pretendard", Arial, sans-serif;
    background: #e9edf3;
}


main {
    display: flex;
    width: 100%;
    height: 100%;
}


aside {
    width: 18%;
    min-width: 210px;
    background: #1d1f26;
    color: white;
    padding: 25px;
    overflow-y: auto;
    border-right: 1px solid #0f1014;
}

aside dl dt {
    font-size: 17px;
    font-weight: bold;
    margin-top: 20px;
    margin-bottom: 10px;
    opacity: 0.9;
}

aside dl dd {
    margin-left: 10px;
    margin-bottom: 8px;
}

aside a {
    color: #dcdcdc;
    text-decoration: none;
    transition: 0.2s;
    display: block;
    padding: 5px 3px;
    border-radius: 6px;
}

aside a:hover {
    background: #2e3340;
    color: white;
}

/* 아래 링크 */
.asideFooter {
    margin-top: 40px;
    text-align: center;
}


section {
    flex-grow: 1;
    padding: 25px 35px;
    overflow-y: auto;
    background: #f5f7fb;
}

/* 제목 스타일 */
section h1 {
    text-align: center;
    margin-bottom: 30px;
    font-size: 30px;
    font-weight: 700;
    color: #2b2d42;
    padding-bottom: 10px;
    border-bottom: 3px solid #2b4cc2;
    width: 100%;
}


table {
    width: 100%;
    border-collapse: collapse;
    background: white;
    border-radius: 10px;
    overflow: hidden;
    box-shadow: 0 3px 10px rgba(0,0,0,0.07);
}

table th {
    background: #2b4cc2;
    color: white;
    padding: 14px;
    text-align: center;
    font-size: 13px;
    white-space:nowrap;
}

table td {
    padding: 12px;
    border-bottom: 1px solid #e1e1e1;
    text-align: center;
    font-size: 11px;
        white-space:nowrap;
}

table tr:hover td {
    background: #f7faff;
}


.pagination {
    margin-top: 15px;
    text-align: center;
}

.pagination a {
    display: inline-block;
    padding: 7px 12px;
    margin: 0 4px;
    border-radius: 6px;
    border: 1px solid #bfc6d4;
    background: white;
    color: #333;
    text-decoration: none;
    transition: 0.2s;
    font-size: 14px;
}

.pagination a:hover {
    background: #e8ecf7;
    border-color: #2b4cc2;
}

.pagination .active {
    background: #2b4cc2;
    color: white;
    border-color: #1f38a3;
}
</style>

</head>
<body>

<main>

    <aside>
        <dl>
            <dt>사원 관리</dt>
            <dd><a href="#">사원 목록</a></dd>
            <dd><a href="admin.jsp?pageInfo=3">사원 승인/직급 변경</a></dd>
        </dl>

        <dl>
            <dt>접속 로그</dt>
            <dd><a href="#">검색</a></dd>
            <dd><a href="admin.jsp?pageInfo=7">사원별 접속 IP</a></dd>
        </dl>

        <hr style="border-color:#333; margin:20px 0;">

        <div class="asideFooter">
            <a href="/softicecream/main.jsp">메인 페이지로</a>
        </div>
    </aside>

    <section>
        <h1>관리자 페이지</h1>

        <%
        if (request.getParameter("pageInfo") != null) {
            if(request.getParameter("pageInfo").equals("3")){%>
                <%@include file="/configuration/approvalEmpList.jsp"%>
            <%}  else if(request.getParameter("pageInfo").equals("7")) { %>
                <%@include file="/configuration/logList.jsp"%>
            <%}
        }
        %>

    </section>

</main>

</body>
</html>
