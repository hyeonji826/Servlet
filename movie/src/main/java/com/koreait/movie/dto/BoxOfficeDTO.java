package com.koreait.movie.dto;

public class BoxOfficeDTO {
    private String rank;
    private String movieNm;
    private String audiAcc;
    private String rankInten;

    public BoxOfficeDTO() {}

    public BoxOfficeDTO(String rank, String movieNm, String audiAcc, String rankInten) {
        this.rank = rank;
        this.movieNm = movieNm;
        this.audiAcc = audiAcc;
        this.rankInten = rankInten;
    }

    public String getRank() {
        return rank;
    }

    public void setRank(String rank) {
        this.rank = rank;
    }

    public String getMovieNm() {
        return movieNm;
    }

    public void setMovieNm(String movieNm) {
        this.movieNm = movieNm;
    }

    public String getAudiAcc() {
        return audiAcc;
    }

    public void setAudiAcc(String audiAcc) {
        this.audiAcc = audiAcc;
    }

    public String getRankInten() {
        return rankInten;
    }

    public void setRankInten(String rankInten) {
        this.rankInten = rankInten;
    }

    @Override
    public String toString() {
        return "BoxOfficeDTO{" +
                "rank='" + rank + '\'' +
                ", movieNm='" + movieNm + '\'' +
                ", audiAcc='" + audiAcc + '\'' +
                ", rankInten='" + rankInten + '\'' + '}';
    }
}