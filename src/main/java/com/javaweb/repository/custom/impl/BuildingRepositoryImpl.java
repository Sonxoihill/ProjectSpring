package com.javaweb.repository.custom.impl;

import com.javaweb.builder.BuildingSearchBuilder;
import com.javaweb.entity.BuildingEntity;
import com.javaweb.repository.custom.BuildingRepositoryCustom;
import org.springframework.stereotype.Repository;

import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import java.lang.reflect.Field;
import java.util.List;
import java.util.stream.Collectors;

@Repository
public class BuildingRepositoryImpl implements BuildingRepositoryCustom {

    @PersistenceContext
    private EntityManager entityManager;

    private void joinTable(BuildingSearchBuilder builder, StringBuilder sql) {
        if (builder.getStaffId() != null) {
            sql.append(" INNER JOIN assignmentbuilding ab ON b.id = ab.buildingid ");
        }

        if (builder.getTypeCode() != null && !builder.getTypeCode().isEmpty()) {
            sql.append(" INNER JOIN buildingrenttype brt ON b.id = brt.buildingid ");
            sql.append(" INNER JOIN renttype rt ON brt.renttypeid = rt.id ");
        }
    }

    private void queryNormal(BuildingSearchBuilder builder, StringBuilder where) {
        try {
            Field[] fields = BuildingSearchBuilder.class.getDeclaredFields();

            for (Field field : fields) {
                field.setAccessible(true);
                String fieldName = field.getName();

                if (!fieldName.equals("staffId")
                        && !fieldName.equals("typeCode")
                        && !fieldName.startsWith("area")
                        && !fieldName.startsWith("rentPrice")
                        && !fieldName.equals("page")
                        && !fieldName.equals("limit")) {

                    Object value = field.get(builder);

                    if (value != null) {
                        if (value instanceof Number) {
                            where.append(" AND b." + fieldName + " = " + value);
                        } else if (value instanceof String && !((String) value).isEmpty()) {
                            where.append(" AND b." + fieldName + " LIKE '%" + value + "%'");
                        }
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private void querySpecial(BuildingSearchBuilder builder, StringBuilder where) {

        // staff
        if (builder.getStaffId() != null) {
            where.append(" AND ab.staffid = " + builder.getStaffId());
        }

        // area
        if (builder.getAreaFrom() != null || builder.getAreaTo() != null) {
            where.append(" AND EXISTS (SELECT * FROM rentarea r WHERE r.buildingid = b.id ");

            if (builder.getAreaFrom() != null) {
                where.append(" AND r.value >= " + builder.getAreaFrom());
            }
            if (builder.getAreaTo() != null) {
                where.append(" AND r.value <= " + builder.getAreaTo());
            }

            where.append(" ) ");
        }

        // rent price
        if (builder.getRentPriceFrom() != null) {
            where.append(" AND b.rentprice >= " + builder.getRentPriceFrom());
        }
        if (builder.getRentPriceTo() != null) {
            where.append(" AND b.rentprice <= " + builder.getRentPriceTo());
        }

        // type
        if (builder.getTypeCode() != null && !builder.getTypeCode().isEmpty()) {
            where.append(" AND (");
            String typeQuery = builder.getTypeCode().stream()
                    .map(type -> "rt.code LIKE '%" + type + "%'")
                    .collect(Collectors.joining(" OR "));
            where.append(typeQuery);
            where.append(")");
        }
    }

    @Override
    public List<BuildingEntity> findAll(BuildingSearchBuilder builder) {

        StringBuilder sql = new StringBuilder("SELECT DISTINCT b.* FROM building b ");

        joinTable(builder, sql);

        StringBuilder where = new StringBuilder(" WHERE 1=1 ");
        queryNormal(builder, where);
        querySpecial(builder, where);

        sql.append(where);

        if (builder.getPage() != null && builder.getLimit() != null) {
            int offset = (builder.getPage() - 1) * builder.getLimit();
            sql.append(" LIMIT " + builder.getLimit());
            sql.append(" OFFSET " + offset);
        }

        Query query = entityManager.createNativeQuery(sql.toString(), BuildingEntity.class);

        return query.getResultList();
    }
}