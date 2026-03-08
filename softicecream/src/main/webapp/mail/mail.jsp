<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.*"%>
<%@ page import="com.softicecream.mail.*"%>
<jsp:useBean id="mdao" class="com.softicecream.mail.MailDAO"></jsp:useBean>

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
<link rel="stylesheet" type="text/css"
	href="/softicecream/css/mainLayout.css">
<link rel="stylesheet" type="text/css"
	href="/softicecream/css/board.css">
</head>
<body>
	<!--  Header -->
	<%@include file="../header.jsp"%>

	<div class="mainLayout">
		<!-- Aside -->
		<%@include file="../aside.jsp"%>
		<!-- Main -->
		<main>
	<%
	// 검색 키워드 가져오기 (이거 나중에 ㄱㄱ)
		String searchKeyword = request.getParameter("searchKeyword");
		if (searchKeyword == null || searchKeyword.equals("")){
			searchKeyword = "";
		}
		
		String so = request.getParameter("searchOption");
		if(so == null || so.equals("")){
			so = "";
		}
		
		
	int receiverno = edao.getSenderEidx(id);
	/* == 페이징 로직 == */
	// 1. receiverno (받는 사람) / 현재 로그인된 사용자의 메일 총 개수 가져오기 
	int totalCnt = mdao.mailTotalCnt(receiverno, so, searchKeyword);

	// 2. 사용자의 현재 위치 가져오기
	String cp_s = request.getParameter("page");
	if (cp_s == null || cp_s.equals("")) {
		cp_s = "1";
	}
	int cp = Integer.parseInt(cp_s);

	// 3. 보여줄 리스트 수, 페이지 수 고정하기
	int listSize = 10;
	int pageSize = 5;

	// 4. 사용자의 현재위치 그룹 잡기
	int userGroup = cp / pageSize;
	if (cp % pageSize == 0) {
		userGroup--;
	}

	// 5. 보여줄 페이지 그룹 잡기
	int totalGroup = (totalCnt / listSize) + 1;
	if (totalCnt % listSize == 0) {
		totalGroup--;
	}

	// 6. 사용자의 현재 위치에 따른 그룹을 묶었다면 1, 6, 11로 시작값 세팅하기
	int startPage = (userGroup * pageSize) + 1;

	// 7. endPage 구하기
	int endPage = (startPage + pageSize) - 1;
	
	/*===============(읽음, 안읽음) 상태값 가져오기 ===============*/
	/* 제목 클릭 시 상태 수정 관련 (받은메일 --)*/
	int mscnt = mdao.mstatusCnt(id);
	int mstatusCount = (int) session.getAttribute("ms");
	%>
		<section class="receivedMail">
				<div class="receivedMail__header">
					<div class="receivedMail__title">Mail</div>
				</div>
				<div class="mail__center">
					<div class="mailHeader">

						<div class="leftGroup">
							<h2>받은 메일함</h2>
							<p class="unread">
								안 읽은 메일: <strong><%=mscnt%></strong>
							</p>
						</div>

						<div class="mailDW">
							<div class="deleteArea">
								<button type="button" name="delCheck" onclick="delSel()">삭제하기</button>
							</div>
							<div class="receivedMail__actions">
								<button type="button" onclick="location.href='/softicecream/mail/mailWrite.jsp'">메일쓰기</button>
							</div>
						</div>
					</div>
				</div>
				<table>
					<thead>
						<tr>
							<th><input type="checkbox" name="check" onclick="allSel()"></th>
							<th>번호</th>
							<th>보낸사람</th>
							<th id="title">제목</th>
							<th>받은날짜</th>
						</tr>
					</thead>
					<tbody>
					<input type="checkbox" name="ckb" value="" style="display:none">
						<%
							ArrayList<MailDTO> arr = mdao.mailList(receiverno, cp, listSize, so, searchKeyword);

							if (arr == null || arr.size() == 0) {
								%>
								<tr>
									<td colspan="5">받은 메일이 없습니다.</td>
								</tr>
									<%
							} else {
							for (int i = 0; i < arr.size(); i++) {
								if (arr.get(i).getMstatus().equals("안읽음")) {
									%>
									<tr>
										<td style="color: black; font-weight: bold;"><input
											type="checkbox" name="ckb" value="<%=arr.get(i).getMailidx()%>"></td>
										<td style="color: black; font-weight: bold;"><%=arr.get(i).getMailidx()%></td>
										<td style="color: black; font-weight: bold;"><%=arr.get(i).getName()%></td>
										<td style="color: black; font-weight: bold;"><a
											href="mailContent.jsp?mailIdx=<%=arr.get(i).getMailidx()%>"><%=arr.get(i).getMtitle()%></a></td>
										<td style="color: black; font-weight: bold;"><%=arr.get(i).getMwritedate()%></td>
									</tr>
									<%
								} else {
									%>
									<tr>
										<td><input type="checkbox" name="ckb"
											value="<%=arr.get(i).getMailidx()%>"></td>
										<td><%=arr.get(i).getMailidx()%></td>
										<td><%=arr.get(i).getName()%></td>
										<td><a
											href="mailContent.jsp?mailIdx=<%=arr.get(i).getMailidx()%>"><%=arr.get(i).getMtitle()%></a></td>
										<td><%=arr.get(i).getMwritedate()%></td>
									</tr>
									<%
								}
							}
						}
						%>
					</tbody>
				</table>
				<div class="mailFooter">

					<div class="Paging">
						<%
						if (startPage != 1) {
							%>
							<a href="mail.jsp?page=<%=startPage - 1%>&searchKeyword=<%=searchKeyword%>&searchOption=<%=so%>">◀</a>
							<%
						}
						for (int i = startPage; i <= endPage; i++) {
							if (i > totalGroup) {
								break;
							}
							%>
							<a href="mail.jsp?page=<%=i%>&searchKeyword=<%=searchKeyword%>&searchOption=<%=so%>"><%=i%></a>
							<%
							}
						if (endPage < totalGroup) {
							%>
							<a href="mail.jsp?page=<%=endPage + 1%>&searchKeyword=<%=searchKeyword%>&searchOption=<%=so%>">▶</a>
							<%
						}
						%>
					</div>
						<form action="mail.jsp">
							<div class="searchWrapper">
								<select name="searchOption">
									<option value="mtitle">제목</option>
									<option value="name">작성자</option>
								</select>
								<input type="text" name="searchKeyword" placeholder="검색어를 입력하세요." class="searchInput">
								<input type="submit" name="searchBtn" value="검색" class="searchButton">
							</div>
						</form>
				</div>
		</section>
	</main>
	</div>
	<%@include file="/footer.jsp"%>
</body>
<script>
	function allSel() {
		if (document.fm.check.checked == true) {
			show(true);
		} else {
			show(false)
		}

	}

	function show(val) {
		for (let i = 0; i < document.fm.ckb.length; i++) {
			document.fm.ckb[i].checked = val;
		}
	}

	function delSel() {
		var del = window.confirm('메일을 정말 삭제하시겠습니까?');

		if (del == true) {
			let delList = [];

			// 체크된 value만 배열에 저장
			for (let i = 0; i < document.fm.ckb.length; i++) {
				if (document.fm.ckb[i].checked == true) {
					delList.push(document.fm.ckb[i].value);
				}
			}

			// 아무것도 체크 안 했을 경우
			if (delList.length == 0) {
				window.alert('삭제할 메일을 선택하세요');
				return;
			}

			let qs = delList.join(",");

			location.href = 'mailReceiverDelete_ok.jsp?delete=' + qs;
		}

	}

	// 검색창 변경 관련
	function searchSel() {
		var result = document.fm.searchKeyword.value;
		location.href = 'mail.jsp?searchId=' + result;

	}
</script>
</html>