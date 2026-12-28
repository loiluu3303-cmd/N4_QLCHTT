<%@ Page Title="Nhập hàng" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="NhapHang.aspx.cs" Inherits="QLCHTT_WebForms_Frontend.NhapHang" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-heading d-flex flex-wrap align-items-end justify-content-between gap-2 mb-3">
        <div>
            <h1 class="mb-1">Nhập hàng</h1>
            <p class="text-muted mb-0">Quản lý phiếu nhập kho, nhà cung cấp và chi tiết nhập hàng.</p>
        </div>
        <asp:Button ID="btnTaoMoi" runat="server" CssClass="btn btn-success" Text="+ Tạo phiếu nhập" OnClick="btnTaoMoi_Click" />
    </div>

    <div class="panel-card">
        <!-- Toolbar tìm kiếm -->
        <div class="toolbar d-flex flex-wrap gap-2 mb-3">
            <asp:TextBox ID="txtTuKhoa" runat="server" CssClass="form-control search-box" placeholder="Tìm kiếm theo mã phiếu, nhà cung cấp..." />
            <asp:Button ID="btnTimKiem" runat="server" CssClass="btn btn-outline-secondary" Text="Tìm kiếm" OnClick="btnTimKiem_Click" />
        </div>

        <!-- Form nhập liệu khớp PhieuNhapKho -->
        <div class="row g-3 mb-3">
            <div class="col-12 col-md-4">
                <label class="form-label" for="<%= txtMaPN.ClientID %>">Mã phiếu nhập</label>
                <asp:TextBox ID="txtMaPN" runat="server" CssClass="form-control" placeholder="Ví dụ: PN006" />
            </div>
            <div class="col-12 col-md-4">
                <label class="form-label" for="<%= txtNgayNhap.ClientID %>">Ngày nhập</label>
                <asp:TextBox ID="txtNgayNhap" runat="server" CssClass="form-control" TextMode="Date" />
            </div>
            <div class="col-12 col-md-4">
                <label class="form-label" for="<%= txtTongTien.ClientID %>">Tổng tiền (VNĐ)</label>
                <asp:TextBox ID="txtTongTien" runat="server" CssClass="form-control" TextMode="Number" Text="0" min="0" />
            </div>

            <div class="col-12 col-md-4">
                <label class="form-label" for="<%= ddlMaNCC.ClientID %>">Nhà cung cấp</label>
                <asp:DropDownList ID="ddlMaNCC" runat="server" CssClass="form-select" />
            </div>
            <div class="col-12 col-md-4">
                <label class="form-label" for="<%= ddlMaNV.ClientID %>">Nhân viên nhập</label>
                <asp:DropDownList ID="ddlMaNV" runat="server" CssClass="form-select" />
            </div>
            <div class="col-12 col-md-4">
                <label class="form-label" for="<%= ddlMaSP.ClientID %>">Sản phẩm</label>
                <asp:DropDownList ID="ddlMaSP" runat="server" CssClass="form-select" />
            </div>
        </div>

        <!-- Nút thao tác -->
        <div class="d-flex flex-wrap gap-2 mb-3">
            <asp:Button ID="btnLuu" runat="server" CssClass="btn btn-success" Text="Lưu phiếu nhập" OnClick="btnLuu_Click" />
            <asp:Button ID="btnLamMoi" runat="server" CssClass="btn btn-outline-secondary" Text="Làm mới" OnClick="btnLamMoi_Click" />
        </div>

        <!-- Thông báo -->
        <asp:Label ID="lblThongBao" runat="server" CssClass="db-message alert alert-info d-block" Visible="false" />

        <!-- Bảng dữ liệu -->
        <div class="table-responsive">
            <asp:GridView ID="gvData" runat="server" CssClass="table table-hover align-middle db-grid" GridLines="None"
                AutoGenerateColumns="true" EmptyDataText="Database chưa có dữ liệu cho mục này."
                EmptyDataRowStyle-CssClass="db-empty text-center py-4 text-muted" />
        </div>
        <div class="table-foot text-muted small mt-2">
            Dữ liệu trong bảng được đọc trực tiếp từ SQL Server database QLCHTT.
        </div>
    </div>
</asp:Content>
 
