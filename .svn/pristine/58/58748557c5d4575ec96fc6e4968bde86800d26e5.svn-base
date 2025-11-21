package kr.or.ddit.pharmacist.pharmacistinquiry.service;

import java.io.File;
import java.util.List;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import kr.or.ddit.pharmacist.pharmacistinquiry.mapper.IPharmacistinquiryMapper;
import kr.or.ddit.pharmacist.pharmacistinquiry.vo.PharmacistinquiryVO;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.ProductFileVO;

@Service
public class PharmacistinquiryImpl implements IPharmacistinquiryService {

	@Autowired
	private IPharmacistinquiryMapper mapper;


	@Transactional
	@Override
	public void insert(PharmacistinquiryVO inquiryVO) {
		
		String uuid=UUID.randomUUID().toString();
		
		if(inquiryVO.getUpload()!=null) {
			MultipartFile file= inquiryVO.getUpload();
			mapper.insertBoard(inquiryVO);
			
			try {
				uploadFile(file,inquiryVO.getFileGroupNo(),uuid);
			} catch (Exception e) {
				e.printStackTrace();
			}
			
			String saveLocate = "D:/team3" + "/document/attachfile/pharmQuestion/";

			inquiryVO.setFileSavePath(saveLocate+inquiryVO.getFileGroupNo()+"/"+uuid+"_"+file.getOriginalFilename());
			inquiryVO.setFileNm("/document/attachfile/pharmQuestion/"+inquiryVO.getFileGroupNo()+"/"+uuid+"_"+file.getOriginalFilename());
			
			mapper.insertFileBoard(inquiryVO);
		}else {
			mapper.insertBoard(inquiryVO);
		}
	}
	
	// 파일 업로드 메소드
	private void uploadFile(MultipartFile file, int groupNo,String uuid) throws Exception {
		String saveLocate = "D:/team3" + "/document/attachfile/pharmQuestion/" + groupNo;
		
		File sFile = new File(saveLocate);
		if(!sFile.exists()) {
			sFile.mkdirs();
		}
		
		if(file != null && file.getSize() > 0) {
				String saveName = uuid;
				
				saveName += "_" + file.getOriginalFilename().replaceAll(" ", "_");
				
				String path = saveLocate + "/" + saveName;
				String fileName = "/document/attachfile/pharmQuestion/" + groupNo +"/"+ saveName;
				
				PharmacistinquiryVO productFileVO = new PharmacistinquiryVO();
				productFileVO.setFileGroupNo(groupNo);
				productFileVO.setFileSavePath(path);
				
				File destFile = new File(path);
				file.transferTo(destFile);
		}
		
	}

    public int selectTotalRecord(PaginationInfoVO<PharmacistinquiryVO> paging) {
        return mapper.selectTotalRecord(paging);
    }

    public List<PharmacistinquiryVO> selectInquiryList(PaginationInfoVO<PharmacistinquiryVO> paging) {
        return mapper.selectInquiryList(paging);
    }

	@Override
	public PharmacistinquiryVO detail(int bbsNo) {
		return mapper.detail(bbsNo);
	}


}
