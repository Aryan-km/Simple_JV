package com.cloudtracker.service;

import com.cloudtracker.dao.UsageDao;
import com.cloudtracker.model.UsageRecord;

import java.util.List;

public class DashboardService {

    private final UsageDao dao = new UsageDao();

    public List<UsageRecord> getUsageSummary(int userId) {
        return dao.findByUser(userId);
    }
}
