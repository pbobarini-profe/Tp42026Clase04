<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="Tp42026Clase04.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:ListBox ID="ListBox1" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="Username" DataValueField="Id" Height="119px" OnSelectedIndexChanged="ListBox1_SelectedIndexChanged" Width="235px"></asp:ListBox>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:conexion %>" DeleteCommand="DELETE FROM [Usuarios] WHERE [Id] = @Id" InsertCommand="INSERT INTO [Usuarios] ([Username], [Password], [IdUsuarioTipo]) VALUES (@Username, @Password, @IdUsuarioTipo)" ProviderName="<%$ ConnectionStrings:conexion.ProviderName %>" SelectCommand="SELECT * FROM [Usuarios]" UpdateCommand="UPDATE [Usuarios] SET [Username] = @Username, [Password] = @Password, [IdUsuarioTipo] = @IdUsuarioTipo WHERE [Id] = @Id">
                <DeleteParameters>
                    <asp:Parameter Name="Id" Type="Int32" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:ControlParameter ControlID="TextBox1" Name="Username" PropertyName="Text" Type="String" />
                    <asp:ControlParameter ControlID="TextBox2" Name="Password" PropertyName="Text" Type="String" />
                    <asp:ControlParameter ControlID="DropDownList1" Name="IdUsuarioTipo" PropertyName="SelectedValue" Type="Int32" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:ControlParameter ControlID="TextBox1" Name="Username" PropertyName="Text" Type="String" />
                    <asp:ControlParameter ControlID="TextBox2" Name="Password" PropertyName="Text" Type="String" />
                    <asp:ControlParameter ControlID="DropDownList1" Name="IdUsuarioTipo" PropertyName="SelectedValue" Type="Int32" />
                    <asp:ControlParameter ControlID="ListBox1" Name="Id" PropertyName="SelectedValue" Type="Int32" />
                </UpdateParameters>
            </asp:SqlDataSource>
            <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:conexion %>" SelectCommand="SELECT * FROM [UsuarioTipos]"></asp:SqlDataSource>
            <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:conexion %>" SelectCommand="SELECT * FROM [Usuarios] WHERE ([Id] = @Id)">
                <SelectParameters>
                    <asp:ControlParameter ControlID="ListBox1" Name="Id" PropertyName="SelectedValue" Type="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>
            <asp:SqlDataSource ID="SqlDataSource4" runat="server" ConnectionString="<%$ ConnectionStrings:conexion %>" DeleteCommand="DELETE FROM [Usuarios] WHERE [Id] = @Id" InsertCommand="INSERT INTO [Usuarios] ([Username], [Password], [IdUsuarioTipo]) VALUES (@Username, @Password, @IdUsuarioTipo)" SelectCommand="SELECT * FROM [Usuarios]" UpdateCommand="UPDATE [Usuarios] SET [Username] = @Username, [Password] = @Password, [IdUsuarioTipo] = @IdUsuarioTipo WHERE [Id] = @Id">
                <DeleteParameters>
                    <asp:Parameter Name="Id" Type="Int32" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="Username" Type="String" />
                    <asp:Parameter Name="Password" Type="String" />
                    <asp:Parameter Name="IdUsuarioTipo" Type="Int32" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="Username" Type="String" />
                    <asp:Parameter Name="Password" Type="String" />
                    <asp:Parameter Name="IdUsuarioTipo" Type="Int32" />
                    <asp:Parameter Name="Id" Type="Int32" />
                </UpdateParameters>
            </asp:SqlDataSource>
            <br />
            <asp:Label ID="Label1" runat="server" ForeColor="#993333"></asp:Label>
            <br />
            <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
            <br />
            <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
            <br />
            <asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="SqlDataSource2" DataTextField="Descripcion" DataValueField="Id" Height="16px" Width="194px">
            </asp:DropDownList>
            <br />
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Create" />
            <asp:Button ID="Button2" runat="server" OnClick="Button2_Click" Text="Update" />
            <asp:Button ID="Button3" runat="server" OnClick="Button3_Click" Text="Delete" OnClientClick="return confirmDelete();" />
        </div>
    </form>
    <script>
        function confirmDelete() {
            confirm("¿Está seguro de que desea eliminar este usuario?");
        }</script>
</body>
</html>
