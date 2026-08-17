package com.leogouchon.squashhub.squash_match_service.repository.projection;

public interface YearlyPlayerStatsProjection extends PlayerStatsProjection {
    Integer getYear();
}
