package com.leogouchon.squashhub.squash_match_service.repository.projection;

public interface YearlyOpponentStatsProjection extends OpponentStatsProjection {
    Integer getYear();
}
