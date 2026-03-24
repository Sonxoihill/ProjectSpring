package com.javaweb.service.impl;

import com.javaweb.builder.BuildingSearchBuilder;
import com.javaweb.entity.BuildingEntity;
import com.javaweb.entity.UserEntity;
import com.javaweb.model.dto.AssignmentBuildingDTO;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.model.response.BuildingSearchResponse;
import com.javaweb.model.response.ResponseDTO;
import com.javaweb.model.response.StaffResponseDTO;
import com.javaweb.repository.BuildingRepository;
import com.javaweb.repository.UserRepository;
import com.javaweb.service.BuildingService;
import org.modelmapper.ModelMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.List;

@Service
public class BuildingServiceImpl implements BuildingService {
    @Autowired
    private BuildingRepository buildingRepository;

    @Autowired
    private ModelMapper modelMapper;

    @Autowired
    private UserRepository userRepository;

    @Transactional
    public BuildingDTO saveOrUpdate(BuildingDTO buildingDTO) {
        BuildingEntity buildingEntity;
        if(buildingDTO.getId() != null) {
            buildingEntity = buildingRepository.findById(buildingDTO.getId())
                    .orElseThrow(() -> new RuntimeException("Khong tim thay toa nha thoa man"));

            modelMapper.map(buildingDTO, buildingEntity);
        } else {
            buildingEntity = modelMapper.map(buildingDTO, BuildingEntity.class);
        }

        if(buildingDTO.getTypeCode() != null) {
            buildingEntity.setTypeCode(String.join(",", buildingDTO.getTypeCode()));
        }

        BuildingEntity saveBuilding =  buildingRepository.save(buildingEntity);
        return modelMapper.map(saveBuilding, BuildingDTO.class);
    }

    @Override
    public List<BuildingSearchResponse> findAll(BuildingSearchRequest request) {

//        if (request.getPage() == null) {
//            request.setPage(1);
//        }
        if (request.getLimit() == null) {
            request.setLimit(5);
        }
        BuildingSearchBuilder builder = new BuildingSearchBuilder.Builder()
                .setName(request.getName())
                .setDistrict(request.getDistrict())
                .setWard(request.getWard())
                .setStreet(request.getStreet())
                .setNumberOfBasement(request.getNumberOfBasement())
                .setFloorArea(request.getFloorArea())
                .setDirection(request.getDirection())
                .setLevel(request.getLevel())
                .setManagerName(request.getManagerName())
                .setManagerPhone(request.getManagerPhone())
                .setStaffId(request.getStaffId())
                .setAreaFrom(request.getAreaFrom())
                .setAreaTo(request.getAreaTo())
                .setRentPriceFrom(request.getRentPriceFrom())
                .setRentPriceTo(request.getRentPriceTo())
                .setTypeCode(request.getTypeCode())
                .setPage(request.getPage())
                .setLimit(request.getLimit())
                .build();

        List<BuildingEntity> buildingEntities = buildingRepository.findAll(builder);
        List<BuildingSearchResponse> result = new ArrayList<>();

        for(BuildingEntity item : buildingEntities) {
            BuildingSearchResponse res =  modelMapper.map(item, BuildingSearchResponse.class);
            res.setAddress(item.getStreet() + ", " + item.getWard());
            result.add(res);
        }
        return result;
    }

    @Override
    public BuildingDTO findById(Long Id) {
        BuildingEntity entity = buildingRepository.findById(Id)
                .orElseThrow(() -> new RuntimeException("Khong tim thay toa nha thoa man"));
        BuildingDTO dto =  modelMapper.map(entity, BuildingDTO.class);

        if(entity.getTypeCode() != null){
            dto.setTypeCode(List.of(entity.getTypeCode().split(",")));
        }

        return dto;
    }

    @Override
    public void updateAssignmentBuilding(AssignmentBuildingDTO dto) {
        Long buildingId = dto.getBuildingId();
        List<Long> staffIds = dto.getStaffs();

        BuildingEntity building = buildingRepository.findById(buildingId).get();

        building.getUserEntities().clear();

        for(Long staffId : staffIds) {
            UserEntity userEntity = userRepository.findById(staffId).get();
            building.getUserEntities().add(userEntity);
        }

        buildingRepository.save(building);
    }

    @Override
    public void deleteBuilding(List<Long> ids) {
        for(Long id : ids) {
            BuildingEntity building = buildingRepository.findById(id)
                    .orElseThrow(() -> new RuntimeException("Khong tim thay toa nha thoa man"));

            building.getUserEntities().clear();
            buildingRepository.delete(building);
        }
    }

    @Override
    public ResponseDTO listStaffs(Long buildingId) {
        BuildingEntity building = buildingRepository.findById(buildingId).get();
        List<UserEntity> staffs = userRepository.findByStatusAndRoles_Code(1, "STAFF");
        List<UserEntity> staffAssignment = building.getUserEntities();
        List<StaffResponseDTO> staffResponseDTOS = new ArrayList<>();
        ResponseDTO responseDTO = new ResponseDTO();
        for(UserEntity it : staffs) {
            StaffResponseDTO staffResponseDTO = new StaffResponseDTO();
            staffResponseDTO.setFullName(it.getFullName());
            staffResponseDTO.setStaffId(it.getId());
            if(staffAssignment.contains(it)){
                staffResponseDTO.setChecked("checked");
            }
            else {
                staffResponseDTO.setChecked("");
            }
            staffResponseDTOS.add(staffResponseDTO);
        }

        responseDTO.setData(staffResponseDTOS);
        responseDTO.setMessage("success");
        return responseDTO;
    }
}
