package kr.or.ddit.vo;

import java.util.List;

import lombok.Data;

@Data
public class CreatePickupReqVO {
    private Integer bcncNo;          
    private String pickupTime;
    private List<PickUpItemReqVO> items;
}
