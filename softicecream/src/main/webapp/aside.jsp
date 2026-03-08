<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<jsp:useBean id="adao" class="com.softicecream.bbs.BbsDAO"></jsp:useBean>
<jsp:useBean id="edao3" class="com.softicecream.emp.EmployeeDAO" />
<aside>
	<div id="asideMenu">
		<ul class="faq-container">
			<!-- 홈 -->
			<li class="faq">
				<div class="mainquestion">
					<img src="/softicecream/logoImg/home.png" alt="홈 로고">
					<h3 class="maintitle">
						<a href="/softicecream/main.jsp">Home</a>
					</h3>
				</div>
			</li>

			<!-- 게시판 -->
			<li class="faq">
				<div class="mainquestion">
					<img src="/softicecream/logoImg/board.png" alt="게시판 로고">
					<h3 class="maintitle">게시판</h3>
				</div>

				<div class="mainanswer">
					<div>
						<a href="/softicecream/freeBoard/freeBoard.jsp">자유 게시판</a>
					</div>
					<div>
						<a href="/softicecream/databoard/dataBoard.jsp">자료 게시판</a>
					</div>
					<div>
						<a href="/softicecream/noticeBoard/noticeList.jsp">공지 게시판</a>
					</div>
				</div>

				<button class="selectBtn">
					<span class="mainicon open">+</span> <span class="mainicon close">-</span>
				</button>
			</li>

			<!-- 조직도 -->
			<li class="faq">
				<div class="mainquestion">
					<img src="/softicecream/logoImg/role.png" alt="조직도 로고">
					<h3 class="maintitle">
						<a href="/softicecream/roleTree/roleTree.jsp">조직도</a>
					</h3>
				</div>
			</li>

			<!-- 메일함 -->
			<li class="faq">
				<div class="mainquestion">
					<img src="/softicecream/logoImg/email.png" alt="이메일 로고">
					<h3 class="maintitle">메일</h3>
				</div>

				<div class="mainanswer">
					<div>
						<a href="/softicecream/mail/mail.jsp">받은 메일함</a>
					</div>
					<div>
						<a href="/softicecream/mail/mailSent.jsp">보낸 메일함</a>
					</div>
					<div>
						<a href="/softicecream/mail/mailWrite.jsp">메일쓰기</a>
					</div>
				</div>

				<button class="selectBtn">
					<span class="mainicon open">+</span> <span class="mainicon close">-</span>
				</button>
			</li>

			<!-- 결재승인 -->
			<li class="faq">
				<div class="mainquestion">
					<img src="/softicecream/logoImg/pay.png" alt="결재상신 로고">
					<h3 class="maintitle">
						<%
						boolean roleopen = adao.userRoleLoad((String) session.getAttribute("id"));

						if (roleopen) {

							int payApprCount = adao.payApprCount((String) session.getAttribute("id"));
						%>
						<a href="/softicecream/bbs/payList.jsp">결재 승인(<%=payApprCount%>)
						</a>
						<%
						} else {

						int requestcount = adao.payRequestCount((String) session.getAttribute("id"));
						%>
						<a href="/softicecream/bbs/bbsList.jsp">결재 상신(<%=requestcount%>)
						</a>
						<%
						}
						%>
					</h3>
				</div>
			</li>
			<!-- 회의실 -->
			<li class="faq">
				<div class="mainquestion">
					<img src="/softicecream/logoImg/meeting.png" alt="회의실 로고">
					<h3 class="maintitle">
						<a href="/softicecream/meetingRoom/meetingRoomStatus.jsp">회의실 예약</a>
					</h3>
				</div>
			</li>
			<!-- 환경설정 -->
            <%boolean result3 = edao3.roleCheck((String)session.getAttribute("id")); 
            if(result3){
            %>
            <li class="faq">
            <div class="mainquestion">
            	<img src="/softicecream/logoImg/configuration.png" alt="환경설정 로고">
               <h3 class="maintitle"><a href="/softicecream/configuration/admin.jsp">환경설정</a></h3>
            </div></li>
            <%} %>

		</ul>
	</div>
</aside>
<script>   
const btns = document.querySelectorAll(".selectBtn");
const titles = document.querySelectorAll(".maintitle");

btns.forEach((btn) => {
  btn.addEventListener("click", () => closeOrOpen(btn.parentNode));
});

titles.forEach((title) => {
  title.addEventListener("click", (e) => {
      const faqItem = title.closest(".faq");
      closeOrOpen(faqItem);
  });
});

function closeOrOpen(faqItem) {
  const isActive = faqItem.classList.contains("active");
  removeActiveClasses();

  if (!isActive) {
    faqItem.classList.add("active");
  }
}

function removeActiveClasses() {
  btns.forEach((btn) => {
    btn.parentNode.classList.remove("active");
  });
}
</script>