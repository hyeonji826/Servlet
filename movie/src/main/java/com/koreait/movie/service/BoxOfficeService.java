package com.koreait.movie.service;

import com.koreait.movie.dto.BoxOfficeDTO;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.apache.http.HttpEntity;
import org.apache.http.client.methods.CloseableHttpResponse;
import org.apache.http.client.methods.HttpGet;
import org.apache.http.impl.client.CloseableHttpClient;
import org.apache.http.impl.client.HttpClients;
import org.apache.http.util.EntityUtils;

import java.util.ArrayList;
import java.util.List;

public class BoxOfficeService {

    private static final String API_KEY = "5a86f47b354bcc06eb698f405fc9694c";

    private static final String API_URL = "http://www.kobis.or.kr/kobisopenapi/webservice/rest/boxoffice/searchDailyBoxOfficeList.json";

    public List<BoxOfficeDTO> getBoxOfficeList(String targetDt, String movieCd, String repNationCd, String itemPerPage) {
        List<BoxOfficeDTO> boxOfficeList = new ArrayList<>();

        try {
            String url = buildApiUrl(targetDt, movieCd, repNationCd, itemPerPage);
            System.out.println("API 호출 URL: " + url);

            CloseableHttpClient httpClient = HttpClients.createDefault();
            HttpGet httpGet = new HttpGet(url);

            CloseableHttpResponse response = httpClient.execute(httpGet);
            HttpEntity entity = response.getEntity();

            if (entity != null) {
                String jsonResponse = EntityUtils.toString(entity, "UTF-8");
                System.out.println("API 응답: " + jsonResponse);

                // JSON 파싱
                boxOfficeList = parseJsonResponse(jsonResponse);
            }

            response.close();
            httpClient.close();

        } catch (Exception e) {
            System.err.println("API 호출 중 오류 발생: " + e.getMessage());
            e.printStackTrace();

            // 오류 발생시 더미 데이터 반환
            boxOfficeList = getDummyData(Integer.parseInt(itemPerPage));
        }

        return boxOfficeList;
    }

    private String buildApiUrl(String targetDt, String movieCd, String repNationCd, String itemPerPage) {
        StringBuilder url = new StringBuilder(API_URL);
        url.append("?key=").append(API_KEY);
        url.append("&targetDt=").append(targetDt);
        url.append("&itemPerPage=").append(itemPerPage);

        if (movieCd != null && !movieCd.trim().isEmpty()) {
            url.append("&movieCd=").append(movieCd);
        }

        if (repNationCd != null && !repNationCd.trim().isEmpty()) {
            url.append("&repNationCd=").append(repNationCd);
        }

        return url.toString();
    }


    private List<BoxOfficeDTO> parseJsonResponse(String jsonResponse) {
        List<BoxOfficeDTO> list = new ArrayList<>();

        try {
            ObjectMapper mapper = new ObjectMapper();
            JsonNode root = mapper.readTree(jsonResponse);
            JsonNode boxOfficeResult = root.path("boxOfficeResult");
            JsonNode dailyBoxOfficeList = boxOfficeResult.path("dailyBoxOfficeList");

            for (JsonNode movie : dailyBoxOfficeList) {
                BoxOfficeDTO dto = new BoxOfficeDTO();
                dto.setRank(movie.path("rank").asText());
                dto.setMovieNm(movie.path("movieNm").asText());
                dto.setAudiAcc(movie.path("audiAcc").asText());
                dto.setRankInten(movie.path("rankInten").asText());

                list.add(dto);
            }

        } catch (Exception e) {
            System.err.println("JSON 파싱 오류: " + e.getMessage());
        }

        return list;
    }


    private List<BoxOfficeDTO> getDummyData(int itemPerPage) {
        List<BoxOfficeDTO> list = new ArrayList<>();

        String[][] dummyData = {
                {"1", "아바타: 물의 길", "12345678", "0"},
                {"2", "탑건: 매버릭", "8765432", "1"},
                {"3", "블랙 팬서: 와칸다 포에버", "6543210", "-1"},
                {"4", "미니언즈 2", "4321098", "2"},
                {"5", "닥터 스트레인지 2", "3210987", "-2"},
                {"6", "토르: 러브 앤 썬더", "2109876", "1"},
                {"7", "쥬라기 월드: 도미니언", "1987654", "-1"},
                {"8", "스파이더맨: 노 웨이 홈", "1876543", "0"},
                {"9", "배트맨", "1765432", "3"},
                {"10", "소닉 더 헤지혹 2", "1654321", "-2"}
        };

        for (int i = 0; i < Math.min(itemPerPage, dummyData.length); i++) {
            list.add(new BoxOfficeDTO(
                    dummyData[i][0],
                    dummyData[i][1],
                    dummyData[i][2],
                    dummyData[i][3]
            ));
        }

        return list;
    }
}