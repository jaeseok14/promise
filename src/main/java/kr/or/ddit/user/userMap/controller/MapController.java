// src/main/java/kr/or/ddit/user/userMap/controller/MapController.java
package kr.or.ddit.user.userMap.controller;

import java.util.List;

import org.springframework.web.bind.annotation.*;

import kr.or.ddit.user.userMap.service.MapService;
import kr.or.ddit.vo.MapVO;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@RestController
@CrossOrigin(origins = "*")
@RequestMapping("/api/react") // JWT 여부 무관, 공통 prefix
@RequiredArgsConstructor
public class MapController {

    private final MapService mapService;

    // 약국 목록(거리순) — 로그인 여부와 무관, centerLat/centerLng 기준
    @GetMapping("/map/all")
    public List<MapVO> all(
            @RequestParam(name = "centerLat", required = false) Double centerLat,
            @RequestParam(name = "centerLng", required = false) Double centerLng,
            @RequestParam(name = "limit",     required = false) Integer limit
    ){
        return mapService.findAllWithCoords(centerLat, centerLng, limit);
    }
    
    @GetMapping("/map/category")
    public List<MapVO> mapCategory(
    		@RequestParam(name = "centerLat", required = false) Double centerLat,
    		@RequestParam(name = "centerLng", required = false) Double centerLng,
    		@RequestParam(name = "limit",     required = false) Integer limit,
    		@RequestParam(name = "productNos",     required = false) List<Integer> productNos
    		){
    	
    	log.info("productNos:::"+productNos);
    	return mapService.findCategoryWithCoords(centerLat, centerLng, limit,productNos);
    }
    
    
    
    
}
