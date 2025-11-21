package kr.or.ddit.admin.adminMember.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.PostMapping;

import kr.or.ddit.admin.adminMember.mapper.IAdminMemberMapper;
import kr.or.ddit.vo.MemberVO;

@Service
@Transactional
public class AdminMemberServiceImpl implements IAdminMemberService {

	@Autowired
	private IAdminMemberMapper mapper;
    private boolean notBlank(String s){ return s != null && !s.isBlank(); } //  공백제거

    @Override
    public List<MemberVO> selectMemberList(Map<String, Object> params) {
        if (params == null) params = new HashMap<>();
        String ty = params.get("userTy") == null ? "" : params.get("userTy").toString();

        // 약사 탭이면 조인 쿼리 사용
        if ("pharm".equals(ty)) {
            return mapper.selectPharmList(params);
        }
        if("admin".equals(ty)) {
        	return mapper.selectAdminList(params);
        }
        // 그 외(user/admin)는 기존 리스트
        return mapper.selectMemberList(params);
    }
    
    @Override
    public int countMemberList(Map<String, Object> params) {
        if (params == null) params = new HashMap<>();
        String ty = params.get("userTy") == null ? "" : params.get("userTy").toString();

        if ("pharm".equals(ty)) {
            return mapper.countPharmList(params);
        }
        if ("admin".equals(ty)) {
            return mapper.countAdminList(params);
        }
        return mapper.countMemberList(params);
    }


	@Override
	public MemberVO selectMemberByNo(int userNo) {
		return mapper.selectMemberByNo(userNo);
	}


    @Override
    public void savePharm(MemberVO vo) {
        // 약사 탭이면 조인 쿼리 사용
    	
        mapper.updateBcncBasic(vo);
        mapper.updateMemberForPharm(vo);
        if (vo.getBcncNo() > 0) {
            List<Integer> list = vo.getCtgryNos() != null ? vo.getCtgryNos() : List.of();
            saveBcncCategories(vo.getBcncNo(), list);
        }
    }
	
	@Override
	public Map<String, Integer> countByUserTy() {
	    List<Map<String, Object>> rows = mapper.countByUserTy(); // 한 행만 반환됨
	    Map<String, Integer> out = new HashMap<>();

	    // 결과가 없으면 빈 맵
	    Map<String, Object> r = (rows != null && !rows.isEmpty()) ? rows.get(0) : Map.of();

	    String[] keys = {
	        "user", "pharm", "admin",
	        "userUse", "userStop", "userOut",
	        "pharmUse", "pharmStop", "pharmOut",
	        "adminUse", "adminStop", "adminOut"
	    };

	    for (String k : keys) {
	        out.put(k, toInt(r.get(k))); // null/BigDecimal 안전 변환
	    }
	    return out;
	}

	private int toInt(Object v) {
	    if (v == null) return 0;
	    if (v instanceof Number n) return n.intValue(); // Oracle -> BigDecimal 대응
	    String s = v.toString().trim();
	    if (s.isEmpty()) return 0;
	    try { return Integer.parseInt(s); } catch (NumberFormatException e) { return 0; }
	}
	
	@Override
    public MemberVO getPharmDetailByUserNo(int userNo) {
        return mapper.selectPharmDetailByUserNo(userNo);
    }

	// Service
	@Override
	public void saveBcncCategories(int bcncNo, List<Integer> ctgryNos){
	    if (ctgryNos == null) ctgryNos = List.of();
	    if (ctgryNos.size() > 5) throw new IllegalArgumentException("카테고리는 최대 5개");

	    mapper.deleteCtgrySetupByBcncNo(bcncNo);
	    if (!ctgryNos.isEmpty()) {
	        mapper.insertCtgrySetupBatch(bcncNo, ctgryNos);
	    }
	}

	public List<MemberVO> getCategoriesForBcnc(int bcncNo){
	    return mapper.selectCategoriesForBcnc(bcncNo);
	}


	@Override
	public void saveUser(MemberVO vo) {
		  mapper.updateMemberForPharm(vo);
	}

	
	public MemberVO getAdminDetailByUserNo(int userNo){
	    return mapper.selectAdminDetailByUserNo(userNo);
	}

	@Override
    public void updateAdmin(MemberVO vo) {
        // 1) MBER: 보낸 값만 SET (동적 SET)
        mapper.updateAdminMember(vo);

        // 2) EMP_INFO: 부서/입사일 전달 시에만 갱신
        if (vo.getDeptNo() != null || notBlank(vo.getEcnyDe())) {
            mapper.updateEmpInfo(vo);
        }
    }
	
    @Override
    public void retireAdmin(int userNo, String retireDe) {
        MemberVO vo = new MemberVO();
        vo.setUserNo(userNo);
        vo.setRetireDe(retireDe);
        mapper.retireAdmin(vo); // EMP_INFO만
    }


	
	@Override
	 public List<Map<String,Object>> selectDeptAll(){
		return mapper.selectDeptAll();
	}

	// AdminMemberServiceImpl.java (추가)
	
	@Override
	
	public void upsertBsnTimeBatch(int bcncNo, List<MemberVO> times) {
	    if (times == null || times.isEmpty()) return;
	    mapper.upsertBsnTimeBatch(bcncNo, times);
	}

	@Override
	public List<MemberVO> getBsnTimes(int bcncNo) {
	    return mapper.selectBsnTimeByBcncNo(bcncNo);
	}

	@Override
	public void createAdmin(MemberVO vo) {
	    if (vo.getUserSttus() == null) vo.setUserSttus("사용");

	    mapper.insertAdmin(vo);          // userNo 생성 + MBER 삽입
	    mapper.upsertEmpInfo(vo);        // 부서/입사일 입력(또는 insertEmpInfo)
	    mapper.upsertAdminAuthorFixed(vo.getUserNo()); // ROLE_ADMIN 부여
	}


	@Override
	public List<MemberVO.PointDtl> getPointDtls(int bcncNo, int page, int size){
	    int offset = (page - 1) * size;
	    return mapper.selectPointDtls(bcncNo, offset, size);
	}

	@Override
	public int countPointDtls(int bcncNo){
	    return mapper.countPointDtls(bcncNo);
	}

	
}
