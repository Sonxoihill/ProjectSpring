<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@include file="/common/taglib.jsp" %>
<c:url var="buildingListURL" value="/admin/building-list"/>
<c:url var="buildingAPI" value="/api/building"/>
<html>
<head>
    <title>Danh sách tòa nhà</title>
</head>
<body>
<div class="main-content">
    <div class="main-content-inner">
        <div class="breadcrumbs" id="breadcrumbs">
            <script type="text/javascript">
                try {
                    ace.settings.check('breadcrumbs', 'fixed')
                } catch (e) {
                }
            </script>

            <ul class="breadcrumb">
                <li>
                    <i class="ace-icon fa fa-home home-icon"></i>
                    <a href="#">Trang chủ</a>
                </li>
                <li class="active">Quản lý tòa nhà</li>
            </ul><!-- /.breadcrumb -->

        </div>

        <div class="page-content">


            <div class="row">
                <div class="col-xs-12">
                    <div class="widget-box ui-sortable-handle">
                        <div class="widget-header">
                            <h5 class="widget-title">Tìm Kiếm</h5>

                            <div class="widget-toolbar">

                                <a href="#" data-action="collapse">
                                    <i class="ace-icon fa fa-chevron-up"></i>
                                </a>


                            </div>
                        </div>

                        <div class="widget-body"
                             style="display: block; font-family: 'Times New Roman', Times, serif; font-weight: bold;">
                            <div class="widget-main">
                                <form:form id="listForm" modelAttribute="modelSearch" action="${buildingListURL}"
                                           method="GET">
                                    <div class="row">
                                        <div class="form-group">
                                            <div class="col-xs-12">
                                                <div class="col-xs-6">
                                                    <label class="name">Tên tòa nhà</label>
                                                        <%--														<input type="text" class="form-control" id="name" name="name" value="${modelSearch.name}">--%>
                                                    <form:input class="form-control" path="name"/>
                                                </div>
                                                <div class="col-xs-6">
                                                    <label class="name">Diện tích sàn</label>
                                                        <%--														<input type="number" class="form-control" name="floorArea" value="${modelSearch.floorArea}">--%>
                                                    <form:input class="form-control" path="floorArea"/>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <div class="col-xs-12">
                                                <div class="col-xs-2">
                                                    <label class="name">Quận Hiện có</label>
                                                    <form:select class="form-control" path="district">
                                                        <form:option value="">---Chọn quận---</form:option>
                                                        <form:options items="${listType}"/>
                                                    </form:select>
                                                </div>
                                                <div class="col-xs-5">
                                                    <label class="name">Phường</label>
                                                        <%--														<input type="text" class="form-control" name="ward" value="${modelSearch.ward}">--%>
                                                    <form:input class="form-control" path="ward"/>
                                                </div>
                                                <div class="col-xs-5">
                                                    <label class="name">Đường</label>
                                                        <%--														<input type="text" class="form-control" name="street" value="${modelSearch.street}">--%>
                                                    <form:input class="form-control" path="street"/>

                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <div class="col-xs-12">
                                                <div class="col-xs-4">
                                                    <label class="name">Số tầng hầm</label>
                                                        <%--														<input type="number" class="form-control" name="numberOfBasements" value="">--%>
                                                    <form:input class="form-control" path="numberOfBasement"/>
                                                </div>
                                                <div class="col-xs-4">
                                                    <label class="name">Hướng</label>
                                                        <%--														<input type="text" class="form-control" name="direction" value="">--%>
                                                    <form:input class="form-control" path="direction"/>
                                                </div>
                                                <div class="col-xs-4">
                                                    <label class="name">Hạng</label>
                                                        <%--														<input type="number" class="form-control" name="level" value="">--%>
                                                    <form:input class="form-control" path="level"/>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <div class="col-xs-12">
                                                <div class="col-xs-3">
                                                    <label class="name">Diện tích từ</label>
                                                        <%--														<input type="number" class="form-control" name="areaFrom" value="${modelSearch.areaFrom}">--%>
                                                    <form:input class="form-control" path="areaFrom"/>
                                                </div>
                                                <div class="col-xs-3">
                                                    <label class="name">Diện tích đến</label>
                                                        <%--														<input type="number" class="form-control" name="areaTo" value="${modelSearch.areaTo}">--%>
                                                    <form:input class="form-control" path="areaTo"/>
                                                </div>
                                                <div class="col-xs-3">
                                                    <label class="name">Giá thuê từ</label>
                                                        <%--														<input type="number" class="form-control" name="rentPriceFrom" value="">--%>
                                                    <form:input class="form-control" path="rentPriceFrom"/>
                                                </div>
                                                <div class="col-xs-3">
                                                    <label class="name">Giá thuê đến</label>
                                                        <%--														<input type="number" class="form-control" name="rentPriceTo" value="">--%>
                                                    <form:input class="form-control" path="rentPriceTo"/>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <div class="col-xs-12">
                                                <div class="col-xs-4">
                                                    <label class="name">Tên quản lý</label>
                                                        <%--														<input type="text" class="form-control" name="managerName" value="">--%>
                                                    <form:input class="form-control" path="managerName"/>
                                                </div>
                                                <div class="col-xs-4">
                                                    <label class="name">Điện thoại quản lý</label>
                                                        <%--														<input type="text" class="form-control" name="managerPhone" value="">--%>
                                                    <form:input class="form-control" path="managerPhone"/>
                                                </div>
                                                <div class="col-xs-2">
                                                    <label class="name">Chọn nhân viên phụ trách</label>
                                                    <form:select class="form-control" path="staffId">
                                                        <form:option value="">---Chọn nhân viên---</form:option>
                                                        <form:options items="${listStaffs}"/>
                                                    </form:select>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <div class="col-xs-12" style="margin-top: 6px">
                                                <div class="col-xs-12 checkbox-inline-group">
                                                    <form:checkboxes items="${typeCodes}" path="typeCode"
                                                                     element="span"/>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <div class="col-xs-12" style="margin-top: 15px;">
                                                <div class="col-xs-6">
                                                    <button class="btn btn-danger" type="button" id="btnSearchBuilding"><i
                                                            class="fa fa-search"></i>Tìm
                                                        kiếm
                                                    </button>
                                                </div>
                                            </div>
                                        </div>
                                        <form:hidden path="page"/>
                                        <form:hidden path="limit"/>
                                    </div>
                                </form:form>
                            </div>
                        </div>
                    </div>
                    <div style="justify-content: flex-end; display: flex; margin-top: 10px;">
                        <a href="/admin/building-edit">
                            <button class="btn btn-primary" title="Thêm tòa nhà"><i class="fa fa-plus"></i> Thêm mới
                            </button>
                        </a>
                        <button class="btn btn-warning" title="Xóa tòa nhà" id="btnDeleteBuilding"><i
                                class="fa fa-file-excel-o"></i> Xóa
                        </button>
                    </div>
                </div>
            </div>

            <!-- Bảng danh sách tòa nhà sẽ hiển thị ở đây -->

            <div class="row" style="margin-top: 25px; font-family: 'Times New Roman', Times, serif;">
                <div class="col-xs-12">
                    <table id="tableList" style="margin: 3em 0 1.5em;"
                           class="table table-striped table-bordered table-hover">
                        <thead>
                        <tr>
                            <th class="center">
                                <label class="pos-rel">
                                    <input type="checkbox" class="ace" name="checkList" value="">
                                    <span class="lbl"></span>
                                </label>
                            </th>
                            <th>Tên tòa nhà</th>
                            <th>Địa chỉ</th>
                            <th>Số tầng hầm</th>
                            <th>Tên quản lý</th>
                            <th>Số điện thoại</th>
                            <th>Diện tích sàn</th>
                            <th>Diện tích trống</th>
                            <th>Diện tích thuê</th>
                            <th>Phí môi giới</th>
                            <th>Thao tác</th>
                        </tr>
                        </thead>

                        <tbody>
                        <c:forEach var="item" items="${buildingList}">
                            <tr>
                                <td class="center">
                                    <label class="pos-rel">
                                        <input type="checkbox" class="ace" name="checkList" value="${item.id}">
                                        <span class="lbl"></span>
                                    </label>
                                </td>

                                <td>${item.name}</td>
                                <td>${item.address}</td>
                                <td>${item.numberOfBasement}</td>
                                <td>${item.managerPhone}</td>
                                <td>${item.managerName}</td>
                                <td>${item.floorArea}</td>
                                <td>${item.emptyArea}</td>
                                <td>${item.rentArea}</td>
                                <td>${item.brokerageFee}</td>
                                <td>
                                    <div class="hidden-sm hidden-xs btn-group">
                                        <button class="btn btn-xs btn-success" title="Giao tòa nhà"
                                                onclick="assignmentBuilding(${item.id})">
                                            <i class="ace-icon glyphicon glyphicon-list"></i>
                                        </button>
                                        <a href="/admin/building-edit-${item.id}" title="Sửa tòa nhà"
                                           class="btn btn-xs btn-info">
                                            <i class="ace-icon fa fa-pencil bigger-120"></i>
                                        </a>

                                        <button class="btn btn-xs btn-danger" title="Xóa tòa nhà"
                                                onclick="deleteBuilding(${item.id})">
                                            <i class="ace-icon fa fa-trash-o bigger-120"></i>
                                        </button>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div><!-- /.span -->
            </div>
            <div style="justify-content: center; display: flex; margin-top: 10px;">
                <button onclick="changePage(1)">1</button>
                <button onclick="changePage(2)">2</button>
                <button onclick="changePage(3)">3</button>
            </div>
        </div><!-- /.page-content -->
    </div>
</div><!-- /.main-content -->

<a href="#" id="btn-scroll-up" class="btn-scroll-up btn btn-sm btn-inverse">
    <i class="ace-icon fa fa-angle-double-up icon-only bigger-110"></i>
</a>

<div class="modal fade" id="assignmentBuildingModal" role="dialog"
     style="font-family: 'Times New Roman', Times, serif;">
    <div class="modal-dialog">

        <!-- Modal content-->
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal">&times;</button>
                <h4 class="modal-title">Danh sách nhân viên</h4>
            </div>
            <div class="modal-body">
                <table class="table table-striped table-bordered table-hover text-center" id="staffList">
                    <thead>
                        <tr>
                            <th class="text-center">Chọn</th>
                            <th class="text-center">Tên Nhân Viên</th>
                        </tr>
                    </thead>

                    <tbody>

                    </tbody>
                </table>
                <input type="hidden" name="buildingId" id="buildingId" value="">
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-default" id="btnassignmentBuilding">Giao tòa nhà</button>
                <button type="button" class="btn btn-default" data-dismiss="modal">Đóng</button>
            </div>
        </div>

    </div>
</div>
<script>
    function assignmentBuilding(buildingId) {
        $('#assignmentBuildingModal').modal();
        loadStaff(buildingId);
        $('#buildingId').val(buildingId);
    }

    function loadStaff(buildingId) {
        $.ajax({
            url: "${buildingAPI}/" + buildingId + '/staffs',
            type: "GET",
            // data: JSON.stringify(data),
            dataType: "JSON",
            // contentType: "application/json",
            success: function (response) {
                var row = '';
                $.each(response.data, function(index, item){
                    row += '<tr>';
                    row += '<td class="text-center"><input type="checkbox" value=' + item.staffId + ' id=checkbox_' +  item.staffId + '" class = check-box-element" ' + item.checked + '/></td>';
                    row += '<td class="text-center">' + item.fullName + '</td>';
                    row += '</tr>';
                });
                $('#staffList tbody').html(row);
                console.info("Success!");
            },
            error: function (response) {
                console.log("Failed!");
                window.location.href="<c:url value="/admin/building-list?message=error"/>"
                console.log(response);
            }
        });
    }

    $('#btnassignmentBuilding').click(function (e) {
        e.preventDefault();
        var data = {};
        data['buildingId'] = $('#buildingId').val();
        var staffs = $('#staffList').find('tbody input[type="checkbox"]:checked').map(function () {
            return $(this).val();
        }).get();
        data['staffs'] = staffs;
        if(data['staffs'] != ''){
            assignment(data);
        }
        console.log(data);
    });

    function assignment(data){
        $.ajax({
            url: "${buildingAPI}/" + 'assignment',
            type: "POST",
            data: JSON.stringify(data),
            dataType: "JSON",
            contentType: "application/json",
            success: function (response) {
                console.info("Success!");
                $('#assignmentBuildingModal').modal('hide');
                alert("Giao tòa nhà thành công!");
            },
            error: function (response) {
                console.info("Failed!");
                window.location.href="<c:url value="/admin/building-list?message=error"/>"
                console.log(response);
            }
        });
    }


    $('#btnSearchBuilding').click(function (e) {
        e.preventDefault();
        $('input[name="page"]').val(1);
        $('#listForm').submit();
    });

    function deleteBuilding(id) {
        if (confirm("Bạn có chắc muốn xóa tòa nhà này không?")) {
            var buildingId = [id];
            deleteBuildings(buildingId);
        }
    }

    $('#btnDeleteBuilding').click(function (e) {
        e.preventDefault();
        var buildingIds = $('#tableList').find('tbody input[type="checkbox"]:checked').map(function () {
            return $(this).val();
        }).get();
        if (buildingIds.length === 0) {
            alert("Bạn chưa chọn tòa nhà nào!");
            return;
        }

        if (confirm("Bạn có chắc muốn xóa các tòa nhà đã chọn không?")) {
            deleteBuildings(buildingIds);
        }
    });

    function deleteBuildings(data) {
        $.ajax({
            type: "DELETE",
            url: "${buildingAPI}",
            data: JSON.stringify(data),
            // dataType: "JSON",
            contentType: "application/json",
            success: function (respond) {
                console.log("Success!");
                data.forEach(function (id) {
                    $('input[value="' + id + '"]').closest('tr').remove();
                });
            },
            error: function (respond) {
                console.log("Failed!");
                console.log(respond);
            }
        });
    }

    function changePage(page) {
        $('input[name="page"]').val(page);

        if (!$('input[name="limit"]').val()) {
            $('input[name="limit"]').val(5);
        }

        $('#listForm').submit();
    }


</script>

</body>
</html>