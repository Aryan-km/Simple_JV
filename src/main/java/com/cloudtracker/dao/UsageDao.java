package com.cloudtracker.dao;

import com.cloudtracker.config.DatabaseConfig;
import com.cloudtracker.model.UsageRecord;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UsageDao {

    public void save(UsageRecord r) {
        String sql = "INSERT INTO usage_records(user_id, provider, service, hours, cost_per_hour, total_cost, usage_date) VALUES (?,?,?,?,?,?,?)";


        try (Connection c = DatabaseConfig.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setInt(1, r.getUserId());
            ps.setString(2, r.getCloudProvider());
            ps.setString(3, r.getServiceName());
            ps.setDouble(4, r.getHoursUsed());
            ps.setDouble(5, r.getCostPerHour());
            ps.setDouble(6, r.getTotalCost());
            ps.setDate(7, Date.valueOf(r.getUsageDate()));
            ps.executeUpdate();
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    public List<UsageRecord> findByUser(int userId) {
        List<UsageRecord> list = new ArrayList<>();
        String sql = "SELECT * FROM usage_records WHERE user_id=?";


        try (Connection c = DatabaseConfig.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                UsageRecord r = new UsageRecord();
                r.setCloudProvider(rs.getString("provider"));
                r.setServiceName(rs.getString("service"));
                r.setTotalCost(rs.getDouble("total_cost"));
                list.add(r);
            }
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
        return list;
    }
}
