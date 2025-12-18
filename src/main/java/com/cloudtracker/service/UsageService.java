package com.cloudtracker.service;

import com.cloudtracker.dao.UsageDao;
import com.cloudtracker.model.UsageRecord;

public class UsageService {

    private final UsageDao dao = new UsageDao();

    public void addUsage(UsageRecord r) {
        r.setTotalCost(r.getHoursUsed() * r.getCostPerHour());
        dao.save(r);
    }
}
