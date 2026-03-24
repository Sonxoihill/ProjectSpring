<%@ page contentType="text/html;charset=UTF-8" %>
<%@include file="/common/taglib.jsp"%>
<c:url var="buildingAPI" value="/api/building"/>
<html>
<head>
    <title>Thêm tòa nhà</title>
</head>
<body>
		<div class="main-content">
			<div class="main-content-inner">
				<div class="breadcrumbs" id="breadcrumbs">
					<script type="text/javascript">
						try { ace.settings.check('breadcrumbs', 'fixed') } catch (e) { }
					</script>

					<ul class="breadcrumb">
						<li>
							<i class="ace-icon fa fa-home home-icon"></i>
							<a href="#">Trang chủ</a>
						</li>
						<li class="active">Chỉnh sửa tòa nhà</li>
					</ul><!-- /.breadcrumb -->
				</div>

				<div class="page-content" style="margin-bottom: 50px">
					<div class="row" style="font-family: 'Times New Roman', Times, serif;">
						<form:form modelAttribute="buildingEdit" id="listForm" method="GET">
							<div class="col-xs-12">
								<form class="form-horizontal" role="form">
									<div class="form-group">
										<label class="col-xs-3">Tên tòa nhà</label>
										<div class="col-xs-9">
											<form:input class="form-control" path="name"/>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3">Quận Hiện có</label>
										<div class="col-xs-3">
											<form:select class="form-control" path="district">
                                                <form:option value="">---Chọn quận---</form:option>
                                                <form:options items="${listType}"/>
                                            </form:select>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3">Phường</label>
										<div class="col-xs-9">
<%--											<input class="form-control" type="text" id="ward" name="ward">--%>
											<form:input class="form-control" path="ward"/>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3">Đường</label>
										<div class="col-xs-9">
<%--											<input class="form-control" type="text" id="street" name="street">--%>
											<form:input class="form-control" path="street"/>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3">Kết cấu</label>
										<div class="col-xs-9">
											<input class="form-control" type="text" id="structure" name="structure" value="">
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3">Số tầng hầm</label>
										<div class="col-xs-9">
<%--											<input class="form-control" type="number" id="numberofbasement" name="numberofbasement">--%>
											<form:input class="form-control" path="numberOfBasement"/>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3">Diện tích sàn</label>
										<div class="col-xs-9">
<%--											<input class="form-control" type="number" id="floorarea" name="floorarea">--%>
											<form:input class="form-control" path="floorArea"/>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3">Hướng</label>
										<div class="col-xs-9">
<%--											<input class="form-control" type="text" id="direction" name="direction">--%>
											<form:input class="form-control" path="direction"/>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3">Hạng</label>
										<div class="col-xs-9">
<%--											<input class="form-control" type="number" id="level" name="level">--%>
											<form:input class="form-control" path="level"/>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3">Diện tích thuê</label>
										<div class="col-xs-9">
<%--											<input class="form-control" type="text" id="rentarea" name="rentarea">--%>
											<form:input class="form-control" path="rentArea"/>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3">Giá thuê</label>
										<div class="col-xs-9">
<%--											<input class="form-control" type="number" id="rentprice" name="rentprice">--%>
											<form:input class="form-control" path="rentPrice"/>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3">Mô tả giá</label>
										<div class="col-xs-9">
<%--											<input class="form-control" type="text" id="rentpricedescription" name="rentpricedescription">--%>
											<form:input class="form-control" path="rentPriceDescription"/>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3">Phí dịch vụ</label>
										<div class="col-xs-9">
<%--											<input class="form-control" type="number" id="servicefee" name="servicefee">--%>
											<form:input class="form-control" path="serviceFee"/>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3">Phí ô tô</label>
										<div class="col-xs-9">
<%--											<input class="form-control" type="number" id="carfee" name="carfee">--%>
                                            <form:input class="form-control" path="carFee"/>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3">Phí mô tô</label>
										<div class="col-xs-9">
<%--											<input class="form-control" type="number" id="motorbikefee" name="motorbikefee">--%>
											<form:input class="form-control" path="motorFee"/>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3">Phí ngoài giờ</label>
										<div class="col-xs-9">
<%--											<input class="form-control" type="number" id="overtimefee" name="overtimefee">--%>
											<form:input class="form-control" path="overtimeFee"/>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3">Tiền điện</label>
										<div class="col-xs-9">
<%--											<input class="form-control" type="number" id="electricityfee" name="electricityfee">--%>
											<form:input class="form-control" path="electricityFee"/>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3">Đặt cọc</label>
										<div class="col-xs-9">
<%--											<input class="form-control" type="number" id="deposit" name="deposit">--%>
											<form:input class="form-control" path="deposit"/>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3">Thanh toán</label>
										<div class="col-xs-9">
<%--											<input class="form-control" type="number" id="payment" name="payment">--%>
											<form:input class="form-control" path="payment"/>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3">Thời hạn thuê</label>
										<div class="col-xs-9">
<%--											<input class="form-control" type="number" id="renttime" name="renttime">--%>
											<form:input class="form-control" path="rentTime"/>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3">Thời gian trang trí</label>
										<div class="col-xs-9">
<%--											<input class="form-control" type="number" id="decorationtime" name="decorationtime">--%>
											<form:input class="form-control" path="decorationTime"/>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3">Tên quản lý</label>
										<div class="col-xs-9">
<%--											<input class="form-control" type="text" id="managername" name="managername">--%>
											<form:input class="form-control" path="managerName"/>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3">SĐT quản lý</label>
										<div class="col-xs-9">
<%--											<input class="form-control" type="text" id="managerphonenumber" name="managerphonenumber">--%>
											<form:input class="form-control" path="managerPhone"/>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3">Phí môi giới</label>
										<div class="col-xs-9">
<%--											<input class="form-control" type="number" id="brokeragefee" name="brokeragefee">--%>
											<form:input class="form-control" path="brokerageFee"/>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3">Loại tòa nhà</label>
										<div class="col-xs-9">
											 <form:checkboxes items="${typeCodes}" path="typeCode"/>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-3">Ghi chú</label>
										<div class="col-xs-9">
<%--											<input class="form-control" type="text" id="name" name="name">--%>
                                            <form:input class="form-control" path="note"/>
										</div>
									</div>

									<div class="form-group">
										<div class="col-xs-3"></div>
										<div class="col-xs-9">
											<c:if test="${not empty buildingEdit.id}">
												<button class="btn btn-primary" type="button" id="btnAddOrUpdateBuilding"><i class="fa fa-plus"></i> Cập nhật tòa nhà</button>
												<button class="btn btn-default" type="button" id="btnCancel"><i class="fa fa-undo"></i> Hủy thao tác</button
											</c:if>
											<c:if test="${empty buildingEdit.id}">
												<button class="btn btn-primary" type="button" id="btnAddOrUpdateBuilding"><i class="fa fa-plus"></i> Thêm tòa nhà</button>
												<button class="btn btn-default" type="button" id="btnCancel"><i class="fa fa-undo"></i> Hủy thao tác</button>
											</c:if>
										</div>
								</div>
								<form:hidden path="id" id="buildingId"/>
							</form>
						</div>
						</form:form>
					</div>
				</div><!-- /.page-content -->
			</div>
		</div><!-- /.main-content -->

        <script>
            $('#btnAddOrUpdateBuilding').click(function(){
                var data = {};
                var typeCode = [];
                var formData = $('#listForm').serializeArray();
                $.each(formData, function (i, v) {
                    if(v.name != 'typeCode') {
                        data["" + v.name + ""] = v.value;
                    } else {
                        typeCode.push(v.value);
                    }
                });
                data["typeCode"] = typeCode;
                if(typeCode != ''){
                    addOrUpdateBuilding(data);
                }
                else {
                    window.location.href="<c:url value="/admin/building-edit?typeCode=required"/>"
                }
            });

            function addOrUpdateBuilding(data){
                $.ajax({
                    type: "POST",
                    url: "${buildingAPI}",
                    data: JSON.stringify(data),
                    dataType: "json",
                    contentType: "application/json",
                    success: function (response) {
                        window.location.href = "/admin/building-list";
                    },
                    error: function (response) {
                        console.log("Error: ", response);
                    }
                });
            }

            function assignmentBuilding(buildingId) {
                $('#assignmentBuildingModal').modal();
                $('#buildingId').val();
            }

            $('#btnassignmentBuilding').click(function (e) {
                e.preventDefault();
                var data = {};
                data['buildingId'] = $('#buildingId').val();
                var staffs = $('#staffList').find('tbody input[type="checkbox"]:checked').map(function () {
                    return $(this).val();
                }).get();
                data['staffs'] = staffs;
                console.log("OK");
            });

            $('#btnCancel').click(function(){
                window.location.href="/admin/building-list";
            });
        </script>
</body>
</html>