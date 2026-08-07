const REFRESH_HOUR_UTC = 7;

export const getNextRefreshDateUtc = (fromDate: Date) => {
  const nextRefreshDate = new Date(fromDate);
  nextRefreshDate.setUTCHours(REFRESH_HOUR_UTC, 0, 0, 0);

  if (nextRefreshDate <= fromDate) {
    nextRefreshDate.setUTCDate(nextRefreshDate.getUTCDate() + 1);
  }

  return nextRefreshDate;
};

export const isCacheValidForCurrentRefreshWindow = (
  fetchedAt: Date,
  now: Date = new Date(),
) => {
  return now < getNextRefreshDateUtc(fetchedAt);
};

export const getRemainingSecondsUntilNextRefresh = (now: Date = new Date()) => {
  return Math.max(0, (getNextRefreshDateUtc(now).getTime() - now.getTime()) / 1000);
};
