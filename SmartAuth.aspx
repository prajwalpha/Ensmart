<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SmartAuth.aspx.cs" Inherits="Smartfi.SmartAuth" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta charset="utf-8" />
    <link rel="apple-touch-icon" sizes="76x76" href="img/sidebar/ensmartlogo.png" />
    <link rel="icon" type="image/png" href="img/sidebar/ensmartlogo.png" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1" />
    <title>ENSMART</title>
    <meta content='width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=0'
        name='viewport' />
    <meta name="viewport" content="width=device-width" />
    <script src="js/jquery-3.2.1.min.js" type="text/javascript"></script>
    <link href="css/bootstrap/bootstrap.min.css" rel="stylesheet" type="text/css" />
    <link href="css/sweetalert.min.css" rel="stylesheet" type="text/css" />
    <link href="css/material/material-dashboard.css" rel="stylesheet" type="text/css" />
    <link href="css/font-awesome.min.css" rel="stylesheet" type="text/css" />
    <link rel="stylesheet" type="text/css" href="https://fonts.googleapis.com/css?family=Roboto:300,400,500,700|Material+Icons" />
    <script src="js/sweetalert.min.js" type="text/javascript"></script>
    <script type="text/javascript">
        function ValidateUsername_Password() {
            swal({
                title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Please enter valid username/password.</b>',
                type: 'error',
                allowOutsideClick: true,
                html: true
            });
        }

        function ValidateUsername_Expiry() {
            swal({
                title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Login expired, Please contact Ensmart Team.</b>',
                type: 'error',
                allowOutsideClick: true,
                html: true
            });
        }
    </script>



</head>

<body class="bootstrap-collapse perfect-scrollbar-on">
    <div class="wrapper wrapper-full-page">
        <div class="full-page login-page" filter-color="black">
            <div class="content">
                <div class="container">
                    <div class="row">
                        <div class="col-md-3 col-sm-6 col-md-offset-0 col-sm-offset-3" style=" border-radius:20px;">
                            
                                                                      
                                
                            
                        </div>
                        <div class="col-md-4 col-sm-6 col-md-offset-5 col-sm-offset-3">
                            <form action="#" runat="server" method="#" novalidate="" class="ng-untouched ng-pristine ng-valid">
                                <div class="card card-login">
                                    <div class="card-header text-center"   data-background-color="blue" style=" border-radius:25px;  padding-bottom: 45px;">
                                         <img src="img/login/ensmartLogo.png"  style="width:200px; height:50px"/>
                                         
                                    </div>                                                                        
                                    <div class="card-content">

                                        <div class="input-group">
                                            <span class="input-group-addon"><i class="material-icons">email</i> </span>
                                            <div class="form-group label-floating is-empty">
                                                <input class="form-control" id="lblUserNameLogin" runat="server" type="text" placeholder="Username">
                                            </div>
                                        </div>
                                        <div class="input-group">
                                            <span class="input-group-addon"><i class="material-icons">lock_outline</i> </span>
                                            <div class="form-group label-floating is-empty">
                                                <input class="form-control" id="lblUserNamePasswrd" runat="server" type="password" placeholder="Password">
                                            </div>
                                        </div>
                                    </div>
                                    <div class="footer text-center">
                                        <asp:Button  ID="btnCorporateLogin" runat="server" class="btn btn-outline-neutral btn-round btn-lg" Text="Login" OnClick="btnClientLogin_Click" Style="  background-color:#00BCD4; font-size: 16px;"></asp:Button>
                                      </div>
                                    <div class="footer text-center">
                                        <label id="lblforCondtionLogin" runat="server" style="font-size: 16px; color: #eee; margin-top: -30px; margin-right: -85px; margin-bottom: 40px;"></label>
                                    </div>
                                </div>
                            </form>
                        </div>

                        
                    </div>
                </div>
            </div>
            <footer class="footer">
                <div class="container">
                    <p class="copyright pull-center" style="margin: 0; padding: 0; color:#00BCD4;">
                        ©
            2021
           
                        <a href="http://ensmarttechnologies.com/" style="color:orangered;">EnSmart</a>. All rights reserved.
       
                    </p>
                </div>
            </footer>
            <div class="full-page-background" style="background-image: url('img/sidebar/ensmartBackgrnd.jpg')">
            </div>
        </div>

    </div>
</body>
</html>
