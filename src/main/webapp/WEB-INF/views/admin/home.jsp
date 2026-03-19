<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<%@include file="/common/taglib.jsp" %>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<!-- <title>Trang chủ</title> -->

</head>
<body>

<div class="main-content">
    <script type="text/javascript">
    				try{ace.settings.check('main-container' , 'fixed')}catch(e){}
    </script>
    <div class="main-content-inner">
        <div class="breadcrumbs ace-save-state" id="breadcrumbs">
            <ul class="breadcrumb">
                <li>
                    <i class="ace-icon fa fa-home home-icon"></i>
                    <a href="#">Trang chủ</a>
                </li>
            </ul><!-- /.breadcrumb -->
        </div>
        <div class="page-content">
            <div class="row" >
                <div class="col-xs-12">

                </div>
            </div>
        </div>
    </div>


</div><!-- /.main-content -->


	<script type="text/javascript">
            function showAlertBeforeDelete(callback) {
                swal({
                    title: "Xác nhận xóa",
                    text: "Bạn có chắc chắn xóa những dòng đã chọn",
                    type: "warning",
                    showCancelButton: true,
                    confirmButtonText: "Xác nhận",
                    cancelButtonText: "Hủy bỏ",
                    confirmButtonClass: "btn btn-success",
                    cancelButtonClass: "btn btn-danger"
                }).then(function (res) {
                    if(res.value){
                        callback();
                    }else if(res.dismiss == 'cancel'){
                        console.log('cancel');
                    }
                });
            }
    	</script>
</body>
</html>