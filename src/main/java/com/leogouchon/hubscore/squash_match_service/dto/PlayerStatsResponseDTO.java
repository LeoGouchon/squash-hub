package com.leogouchon.squashhub.squash_match_service.dto;

import com.leogouchon.squashhub.player_service.entity.Players;

import java.util.List;

public record PlayerStatsResponseDTO(
        Players player,
        int totalMatches,
        int wins,
        int losses,
        double averageOpponentLostScore,
        double averagePlayerLostScore,
        int closeWonCount,
        int closeLostCount,
        int stompWonCount,
        int stompLostCount,
        List<StatsAgainstOpponentDTO> statsAgainstOpponents,
        List<YearlyPlayerStatsDTO> yearlyStats
) {
}
