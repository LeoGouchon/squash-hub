package com.leogouchon.squashhub.squash_match_service.repository.projection;

public interface ScoreDistributionProjection {
    int getCount();

    int getWinScore();

    int getLoseScore();
}
