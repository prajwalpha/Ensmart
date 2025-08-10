<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="datatracker.aspx.cs" Inherits="Smartfi.datatracker" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">  
    <asp:ScriptManager ID="ScriptManager1" runat="server">  
    </asp:ScriptManager>  
    <div> Select Device:
         <asp:DropDownList ID="ddllistofdevices" runat="server" OnSelectedIndexChanged="ddllistofdevices_SelectedIndexChanged"></asp:DropDownList>
        &nbsp;<asp:UpdatePanel ID="UpdatePanel1" runat="server">  
            <ContentTemplate>  

                Last Updated Time:  
                <asp:Label ID="Label2" runat="server" Text="Label" ForeColor="Red" Font-Bold="true"></asp:Label>  
                 <br /> 
                 <br /> 
                <asp:Label ID="Label3" runat="server" Text="Label" Font-Size="Smaller"></asp:Label>
                
               
                <asp:Timer ID="Timer1" runat="server" Interval="2000" OnTick="Timer1_Tick">  
                </asp:Timer>  
            </ContentTemplate>  
        </asp:UpdatePanel>  
    </div>  
    </form>  
</body>
</html>
