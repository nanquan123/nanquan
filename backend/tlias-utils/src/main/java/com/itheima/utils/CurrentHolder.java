package com.itheima.utils;

import java.util.HashSet;
import java.util.Set;

public class CurrentHolder {

    private static final ThreadLocal<Integer> CURRENT_LOCAL = new ThreadLocal<>();
    private static final ThreadLocal<String> CURRENT_LOCALNAME = new ThreadLocal<>();
    private static final ThreadLocal<Integer> CURRENT_JOB = new ThreadLocal<>();
    private static final ThreadLocal<Set<String>> CURRENT_ROLES = new ThreadLocal<>();
    private static final ThreadLocal<Set<String>> CURRENT_PERMISSIONS = new ThreadLocal<>();

    public static void setCurrentId(Integer employeeId) {
        CURRENT_LOCAL.set(employeeId);
    }
    public static void setCurrentName(String operateEmpName) {
        CURRENT_LOCALNAME.set(operateEmpName);
    }
    public static void setCurrentJob(Integer job) {
        CURRENT_JOB.set(job);
    }
    public static void setCurrentRoles(Set<String> roles) {
        CURRENT_ROLES.set(roles == null ? new HashSet<>() : roles);
    }
    public static void setCurrentPermissions(Set<String> permissions) {
        CURRENT_PERMISSIONS.set(permissions == null ? new HashSet<>() : permissions);
    }

    public static Integer getCurrentId() {
        return CURRENT_LOCAL.get();
    }
    public static String getCurrentNAME() {
        return CURRENT_LOCALNAME.get();
    }
    public static Integer getCurrentJob() {
        return CURRENT_JOB.get();
    }
    public static Set<String> getCurrentRoles() {
        Set<String> roles = CURRENT_ROLES.get();
        return roles == null ? new HashSet<>() : roles;
    }
    public static Set<String> getCurrentPermissions() {
        Set<String> permissions = CURRENT_PERMISSIONS.get();
        return permissions == null ? new HashSet<>() : permissions;
    }
    public static void remove() {
        CURRENT_LOCAL.remove();
    }
    public static void remove1() {
        CURRENT_LOCALNAME.remove();
    }
    public static void removeJob() {
        CURRENT_JOB.remove();
    }
    public static void removeRoles() {
        CURRENT_ROLES.remove();
    }
    public static void removePermissions() {
        CURRENT_PERMISSIONS.remove();
    }
}
