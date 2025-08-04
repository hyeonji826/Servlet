package com.koreait.movie.controller;

import com.koreait.movie.dto.BoxOfficeDTO;
import com.koreait.movie.service.BoxOfficeService;
import com.koreait.movie.util.ValidationUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/boxoffice")
public class BoxOfficeServlet extends HttpServlet {

    private BoxOfficeService boxOfficeService;

    @Override
    public void init() throws ServletException {
        super.init();
        boxOfficeService = new BoxOfficeService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 초기 검색 페이지로 이동
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 한글 인코딩 설정
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");

        // 폼 데이터 받기
        String targetDt = request.getParameter("targetDt");
        String movieCd = request.getParameter("movieCd");
        String repNationCd = request.getParameter("repNationCd");
        String itemPerPage = request.getParameter("itemPerPage");

        System.out.println("받은 파라미터:");
        System.out.println("targetDt: " + targetDt);
        System.out.println("movieCd: " + movieCd);
        System.out.println("repNationCd: " + repNationCd);
        System.out.println("itemPerPage: " + itemPerPage);

        // 유효성 검사
        Map<String, String> errors = validateForm(targetDt, itemPerPage);

        if (!errors.isEmpty()) {
            // 에러가 있으면 폼으로 돌아가기
            request.setAttribute("errors", errors);
            request.setAttribute("targetDt", targetDt);
            request.setAttribute("movieCd", movieCd);
            request.setAttribute("repNationCd", repNationCd);
            request.setAttribute("itemPerPage", itemPerPage);
            request.getRequestDispatcher("/index.jsp").forward(request, response);
            return;
        }

        try {
            // 날짜 형식 변환 (YYYY-MM-DD -> YYYYMMDD)
            String apiDate = ValidationUtil.formatDateForApi(targetDt);

            // 박스오피스 데이터 조회
            List<BoxOfficeDTO> boxOfficeList = boxOfficeService.getBoxOfficeList(
                    apiDate, movieCd, repNationCd, itemPerPage
            );

            // 결과 페이지로 전달
            request.setAttribute("boxOfficeList", boxOfficeList);
            request.setAttribute("searchDate", targetDt);
            request.setAttribute("movieCd", movieCd);
            request.setAttribute("repNationCd", repNationCd);
            request.setAttribute("itemPerPage", itemPerPage);

            System.out.println("조회된 영화 수: " + boxOfficeList.size());

            request.getRequestDispatcher("/result.jsp").forward(request, response);

        } catch (Exception e) {
            System.err.println("박스오피스 조회 중 오류: " + e.getMessage());
            e.printStackTrace();

            // 에러 발생시 에러 메시지와 함께 폼으로 돌아가기
            errors.put("system", "시스템 오류가 발생했습니다. 잠시 후 다시 시도해주세요.");
            request.setAttribute("errors", errors);
            request.setAttribute("targetDt", targetDt);
            request.setAttribute("movieCd", movieCd);
            request.setAttribute("repNationCd", repNationCd);
            request.setAttribute("itemPerPage", itemPerPage);
            request.getRequestDispatcher("/index.jsp").forward(request, response);
        }
    }

    /**
     * 폼 유효성 검사
     */
    private Map<String, String> validateForm(String targetDt, String itemPerPage) {
        Map<String, String> errors = new HashMap<>();

        // 날짜 유효성 검사
        if (ValidationUtil.isEmpty(targetDt)) {
            errors.put("targetDt", "날짜는 필수 입력 항목입니다.");
        } else if (!ValidationUtil.isValidDate(targetDt)) {
            errors.put("targetDt", "날짜 형식이 올바르지 않습니다. (YYYY-MM-DD)");
        }

        // 출력 ROW 유효성 검사
        if (ValidationUtil.isEmpty(itemPerPage)) {
            errors.put("itemPerPage", "출력 ROW는 필수 입력 항목입니다.");
        } else if (!ValidationUtil.isValidItemPerPage(itemPerPage)) {
            errors.put("itemPerPage", "출력 ROW는 1 이상 10 이하의 정수여야 합니다.");
        }

        return errors;
    }
}