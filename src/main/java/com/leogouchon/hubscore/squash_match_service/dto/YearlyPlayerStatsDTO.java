package com.leogouchon.squashhub.squash_match_service.dto;


import java.util.List;

public record YearlyPlayerStatsDTO(
        int year,
        int totalMatches,
        int wins,
        int losses,
        double averageOpponentLostScore,
        double averagePlayerLostScore,
        int closeWonCount,
        int closeLostCount,
        int stompWonCount,
        int stompLostCount,
        List<StatsAgainstOpponentDTO> statsAgainstOpponents
) {
}
