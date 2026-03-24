package com.javaweb.builder;

import java.util.List;

public class BuildingSearchBuilder {
    private String name;
    private Long floorArea;
    private String district;
    private String ward;
    private String street;
    private Long numberOfBasement;
    private String direction;
    private Long level;
    private String managerName;
    private String managerPhone;

    private Long staffId;
    private Long areaFrom;
    private Long areaTo;
    private Long rentPriceFrom;
    private Long rentPriceTo;

    private List<String> typeCode;
    private Integer page;
    private Integer limit;

    public String getName() { return name; }
    public Long getFloorArea() { return floorArea; }
    public String getDistrict() { return district; }
    public String getWard() { return ward; }
    public String getStreet() { return street; }
    public Long getNumberOfBasement() { return numberOfBasement; }
    public String getDirection() { return direction; }
    public Long getLevel() { return level; }
    public String getManagerName() { return managerName; }
    public String getManagerPhone() { return managerPhone; }
    public Long getStaffId() { return staffId; }
    public Long getAreaFrom() { return areaFrom; }
    public Long getAreaTo() { return areaTo; }
    public Long getRentPriceFrom() { return rentPriceFrom; }
    public Long getRentPriceTo() { return rentPriceTo; }
    public List<String> getTypeCode() { return typeCode; }

    public Integer getPage() {
        return page;
    }

    public Integer getLimit() {
        return limit;
    }

    public static class Builder {
        private BuildingSearchBuilder result = new BuildingSearchBuilder();

        public Builder setName(String name) {
            result.name = name;
            return this;
        }

        public Builder setFloorArea(Long floorArea) {
            result.floorArea = floorArea;
            return this;
        }

        public Builder setDistrict(String district) {
            result.district = district;
            return this;
        }

        public Builder setWard(String ward) {
            result.ward = ward;
            return this;
        }

        public Builder setStreet(String street) {
            result.street = street;
            return this;
        }

        public Builder setNumberOfBasement(Long numberOfBasement) {
            result.numberOfBasement = numberOfBasement;
            return this;
        }

        public Builder setDirection(String direction) {
            result.direction = direction;
            return this;
        }

        public Builder setLevel(Long level) {
            result.level = level;
            return this;
        }

        public Builder setManagerName(String managerName) {
            result.managerName = managerName;
            return this;
        }

        public Builder setManagerPhone(String managerPhone) {
            result.managerPhone = managerPhone;
            return this;
        }

        public Builder setStaffId(Long staffId) {
            result.staffId = staffId;
            return this;
        }

        public Builder setAreaFrom(Long areaFrom) {
            result.areaFrom = areaFrom;
            return this;
        }

        public Builder setAreaTo(Long areaTo) {
            result.areaTo = areaTo;
            return this;
        }

        public Builder setRentPriceFrom(Long rentPriceFrom) {
            result.rentPriceFrom = rentPriceFrom;
            return this;
        }

        public Builder setRentPriceTo(Long rentPriceTo) {
            result.rentPriceTo = rentPriceTo;
            return this;
        }

        public Builder setTypeCode(List<String> typeCode) {
            result.typeCode = typeCode;
            return this;
        }

        public Builder setPage(Integer page) {
            result.page = page;
            return this;
        }

        public Builder setLimit(Integer limit) {
            result.limit = limit;
            return this;
        }

        public BuildingSearchBuilder build() {
            return result;
        }
    }
}
