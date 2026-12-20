package com.sky.mapper;

import com.sky.entity.DishFlavor;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface DishFlavorsMapper {

    /**
     * 插入批量口味数据
     * @param flavors
     */
    public void insertBatch(List<DishFlavor> flavors);
}
