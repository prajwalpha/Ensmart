<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Smartfidashboard.aspx.cs" Inherits="Smartfi.Smartfidashboard" %>



<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <link rel="apple-touch-icon" sizes="76x76" href="img/sidebar/smartfilogo.jfif" />
    <link rel="icon" type="image/png" href="img/sidebar/smartfilogo.jfif" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1" />
    <title>Smartfi</title>
    <meta content='width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=0'
        name='viewport' />
    <meta name="viewport" content="width=device-width" />
    <link href="css/bootstrap/bootstrap.min.css" rel="stylesheet" type="text/css" />
    <link href="css/bootstrap/daterangepicker.css" rel="stylesheet" type="text/css" />
    <link href="css/bootstrap/bootstrap-material-datetimepicker.css" rel="stylesheet"
        type="text/css" />
    <link href="css/bootstrap/bootstrap-timepicker.css" rel="stylesheet" type="text/css" />
    <link href="css/material/material-dashboard.css" rel="stylesheet" type="text/css" />
    <link href="css/font-awesome.min.css" rel="stylesheet" type="text/css" />
    <link href="css/roboto.css?family=Roboto:300,400,500,700|Material+Icons" rel="stylesheet"
        type="text/css" />
    <link rel="stylesheet" type="text/css" href="https://fonts.googleapis.com/css?family=Roboto:300,400,500,700|Material+Icons" />
    <link href="css/bootstrap/bootstarp-multiselect.css" rel="stylesheet" type="text/css" />
    <link href="css/material/ensmartcust.css" rel="stylesheet" type="text/css" />
    <link href="css/loading.css" rel="stylesheet" type="text/css" />
    <link href="css/sweetalert.min.css" rel="stylesheet" type="text/css" />
    <link href="css/bootstrap/bootstrap-select2.css" rel="stylesheet" type="text/css" />
    <link href="css/tooltip.css" rel="stylesheet" type="text/css" />
    <script src="js/jquery-3.2.1.min.js" type="text/javascript"></script>
    <script src="js/highcharts/highcharts.js" type="text/javascript"></script>
    <script src="js/highcharts/highcharts-more.js" type="text/javascript"></script>
    <script src="js/highcharts/exporting.js" type="text/javascript"></script>
    <script src="js/highcharts/highcharts-3d.js" type="text/javascript"></script>
    <script src="js/highcharts/heatmap.js" type="text/javascript"></script>
    <script src="js/highcharts/tilemap.js" type="text/javascript"></script>
    <script src="js/bootstrap/moment-with-locales.min.js" type="text/javascript"></script>
    <script src="js/bootstrap/bootstrap-material-datetimepicker.js" type="text/javascript"></script>
    <script src="js/bootstrap/bootstrap-multiselect.js" type="text/javascript"></script>
    <script src="js/sweetalert.min.js" type="text/javascript"></script>
    <script src="js/bootstrap/bootstrap-timepicker.min.js" type="text/javascript"></script>
    <script src="js/sortedtable.js" type="text/javascript"></script>
    <script src="js/bootstrap/bootstrap-select2.js" type="text/javascript"></script>
    <script src="js/tooltip.js" type="text/javascript"></script>
    <!--Css-->
   
   
</head>
<body class="bootstrap-collapse perfect-scrollbar-on sidebar-mini" onload="Alarms_Occured();">
<!-- loading starts here -->
<div id='loadingmsg' style="line-height:0px" class="hide">
        <div class="cube-wrapper">
                       
                <img src="img/sidebar/smartfitra.gif" / style=" width:100px; height:100px;">
           
            <span class="loading" data-name="Loading">Smartifying</span>
        </div>
    </div>
    <div id='loadingover' class="hide">
    </div>
<!--/. Loading ends here -->
    <div class="wrapper">
        <app-navbar-cmp>
  <nav class="navbar navbar-dashboard-fixed" style="background-color:#eee;">
    <div class="container-fluid">
        <div class="navbar-minimize">
            <button class="btn btn-round btn-white btn-fill btn-just-icon hide" id="minimizeSidebar">
                <i class="material-icons visible-on-sidebar-regular">more_vert</i>
            </button>
             <button class="btn btn-round btn-white btn-fill btn-just-icon" id="maximizeSidebar">
                <i class="material-icons visible-on-sidebar-mini">view_list</i>
            </button>
        </div>
        <div class="navbar-header">
            <button class="navbar-toggle" type="button" id="btnmaximizesidebar">
                <span class="sr-only">Toggle navigation</span>
                <span class="icon-bar"></span>
                <span class="icon-bar"></span>
                <span class="icon-bar"></span>
            </button>
            <a id="para_header" class="navbar-brand" href="#">Dashboard</a>

        </div>
        <div class="collapse navbar-collapse">
            <!----><div>
                <ul class="nav navbar-nav navbar-right">
                    <li class="hide">
                        <a class="dropdown-toggle" data-toggle="dropdown" href="#pablo">
                            <i class="material-icons">dashboard</i>
                            <p class="hidden-lg hidden-md">Dashboard</p>
                        </a>
                    </li>
                    
                      <li class="dropdown">
                           <a class="dropdown-toggle" data-toggle="dropdown" href="">
                               
                                <i class="material-icons">notifications</i>
                                    <span class="notification"></span>
                                      <p class="hidden-lg hidden-md">
                                       Notifications
                                    <b class="caret"></b>
                                </p>
                                <div class="ripple-container"></div>
                            </a>
                            <ul id="notification_dropdown" class="dropdown-menu" style="height:inherit; overflow:inherit;">
                                <li id="li_notify_one" class="hide">
                                    <a><span id="notification_feederone"></span> @ <span id="notification_logtimeone"></span></a>
                                </li>
                                <li id="li_notify_two" class="hide">
                                    <a><span id="notification_feedertwo"></span> @ <span id="notification_logtimetwo"></span></a>
                                </li>
                                <li id="li_notify_three" class="hide">
                                    <a><span id="notification_feederthree"></span> @ <span id="notification_logtimethree"></span></a>
                                </li>
                                <li id="li_notify_four" class="hide">
                                    <a><span id="notification_feederfour"></span> @ <span id="notification_logtimefour"></span></a>
                                </li>
                                <li id="li_notify_five" class="hide">
                                    <a><span id="notification_feederfive"></span> @ <span id="notification_logtimefive"></span></a>
                                </li>
                                <li id="li_notify_divider" class="divider hide"></li>
                                <li id="li_notify_six" class="hide">
                                    <a id="notification_minmax" href="#divAlarmsMinmax"> See More...</a>
                                </li>
                            </ul>
                        </li>
                   
                   <li class="dropdown dropdown-with-icons">
                        <a class="dropdown-toggle" data-toggle="dropdown" href="#">
                            <i class="material-icons">person</i>
                            <p class="hidden-lg hidden-md">Profile</p>
                        </a>

                        <ul class="dropdown-menu dropdown-with-icons" style="height:inherit; overflow:inherit;">
                            <li>
                            <a id="attrProfileclick" class="text-danger" href="#divCustomerProfile">
                                    <i class="material-icons">system_update</i>
                                    Profile
                                </a>
                           </li>
                             <li>
                            <a id="attrget_app" runat="server" class="text-danger" href=""  onclick="ReportFor()">
                                    <i class="material-icons">get_app</i>
                                    Download Report
                                </a>
                           </li>
                          <li>
                            <a class="text-danger" href="SmartAuth.aspx">
                                    <i class="material-icons">exit_to_app</i>
                                    Sign out
                                </a>
                           </li>
                        </ul>
                    </li>
                    <li class="separator hidden-lg hidden-md"></li>
                </ul>

               
                 
                 <img id="imglivepathCust" src=""  style=" align-content:center; width:200px;height:60px; padding-left:-20px;border-radius: 32%;"/>
             <%--  <form class="navbar-form navbar-center" >
                    
                </form>--%>
                <form class="navbar-form navbar-right" >
                   
                 
                  
                  <div id="div_param_feeder" class="hide" style="width:500px; float:right; height:50px; margin-top:-9px; text-align:right;">
                  <select name="Feeders" id="ddlhistorianfeeders" multiple="multiple" class="dropdown-toggle" placeholder="Select Feeder" style="color:#000;">
	            	  
	            </select>

                 <select name="Feeders" id="ddlhistorianparams" multiple="multiple" class="dropdown-toggle" placeholder="Select Params" style="color:#000">
	            	 
	            </select>
                </div>
                 <select id="ddldashboard_feders" class="dropdown-toggle btn btn-primary btn-round btn-block" style="padding:10px;">
                 </select>

                </form>

            </div>
        </div>
        
    </div>
</nav>
</app-navbar-cmp>
        <div class="sidebar" data-active-color="white" data-background-color="blue" data-image="img/sidebar/sidebar.png">
            <app-sidebar-cmp>

        <div class="logo">
            <div class="logo-normal">
                <a class="simple-text" href="#" style="font-size:26px;">
                Smartfi
                
                </a>
                <small style="font-size:12px; color:#fff; position:absolute; bottom:0; right:80px;">Sense</small>
            </div>
            <div class="logo-img">
                <img src="img/sidebar/smartfitra.gif">
            </div>         
        </div>
        <div class="sidebar-wrapper ps-container ps-theme-default">
        <div class="user">
                <div class="photo">
                        <img id="img_customerprofile_sidebanner" src="">
                    </div>
                    <div class="info">
                        <a id="attrCustomerProfile" href="#divCustomerProfile">
                            <span id="span_customerprofile_username">
                                Customer Profile
                            </span>
                        </a>
                    </div>
            </div>
            <!-- sidebar menu content starts here -->
            <div id="divSideMenuBar" class="nav-container">
                <ul class="nav">
                  <li routerlinkactive="active" class="active">
                    <a data-toggle="collapse" id="attrDashboard" href="#liDashboard" aria-expanded="true">
                            <i _ngcontent="" class="material-icons" style="">aspect_ratio</i>
                            <p>Dashboard<b class="caret"></b></p>
                        </a>
                        <div class="collapse in" aria-expanded="true" id="liDashboard">
                            <ul class="nav">
                                <li id="lidb1" routerlinkactive="active" class="active">
                                    <a id="attr_ceodashboard" href="#smartdivMonitorBoard" class="nav-link js-scroll-trigger">
                                        <span class="sidebar-mini">  <i class="material-icons">cast_connected</i></span>
                                        <span class="sidebar-normal">Monitor</span>
                                    </a>
                                </li><li id="lidb2" routerlinkactive="active">
                                    <a id="attr_cfodashboard" href="#smartdivAnalyzeBoard" class="nav-link js-scroll-trigger">
                                        <span class="sidebar-mini"><i class="material-icons">view_day</i></span>
                                        <span class="sidebar-normal">Analyze</span>
                                    </a>
                                </li><li id="lidb3" routerlinkactive="active">
                                    <a id="attr_forecast" href="#divForecast">
                                        <span class="sidebar-mini"><i class="material-icons">lightbulb_outline</i></span>
                                        <span class="sidebar-normal">Load</span>
                                    </a>
                                </li>
                              
                                
                            </ul>
                        </div>
                    </li>
                    <li routerlinkactive="active">
                        <a data-toggle="collapse" id="attrRealtime" href="#liRealtime">
                            <i class="material-icons">timer</i>
                            <p>Watch Live<b class="caret"></b></p>
                        </a>
                        <div class="collapse" id="liRealtime">
                            <ul class="nav">
                                <!----><li id="lirealtime1" routerlinkactive="active">
                                    <a id="attr_realtime_matrix" href="#divMatrix">
                                        <span class="sidebar-mini"><i class="material-icons">reorder</i></span>
                                        <span class="sidebar-normal">Structure View</span>
                                    </a>
                                </li>
                                <li id="lirealtime2" routerlinkactive="active">
                                    <a id="attr_realtime_scadalive" href="#divScadaLive">
                                        <span class="sidebar-mini"><i class="material-icons">ondemand_video</i></span>
                                        <span class="sidebar-normal">Data Live</span>
                                    </a>
                                </li><li id="lirealtime3" routerlinkactive="active">
                                    <a id="attr_realtime_lcdview" href="#divLCD
                                        ">
                                        <span class="sidebar-mini"><i class="material-icons">perm_device_information</i></span>
                                        <span class="sidebar-normal">Device View</span>
                                    </a>
                                </li>
                               <%-- <li id="lirealtime4" routerlinkactive="hide">
                                    <a id="attr_realtime_minmax" href="#divAlarmsMinmax">
                                        <span class="sidebar-mini">AL</span>
                                        <span class="sidebar-normal">Alarm</span>
                                    </a>
                                </li>--%>
                            </ul>
                        </div>
                    </li>

                    <li routerlinkactive="active">
                    <a data-toggle="collapse" id="attrHistorian" href="#liHistorian">
                            <i class="material-icons">grid_on</i>
                            <p>History Report</p>
                        </a>
                    </li><li routerlinkactive="active">
                    <a id="attrReports" data-toggle="collapse" href="#liReports">
                            <i class="material-icons">description</i>
                            <p>Energy Report</p>
                        </a>
                    </li>
                   <%-- <li routerlinkactive="active">
                    <a id="attrAlarms" data-toggle="collapse" href="#liAlarms">
                            <i class="material-icons">add_alert</i>
                            <p>Alarms</p>
                        </a>
                    </li>--%>
                </ul>
            </div>
            <!-- sidebar menu content ends here -->
        <div class="ps-scrollbar-x-rail" style="left: 0px; bottom: 0px;"><div class="ps-scrollbar-x" tabindex="0" style="left: 0px; width: 0px;"></div></div><div class="ps-scrollbar-y-rail" style="top: 0px; right: 0px;"><div class="ps-scrollbar-y" tabindex="0" style="top: 0px; height: 0px;"></div></div></div>
</app-sidebar-cmp>
        </div>
        <div class="main-panel ps-container ps-theme-default ps-active-y">
            <router-outlet></router-outlet>
            <app-dashboard>
<form id="form1" runat="server">
<!-- application main content starts here -->
    <div class="main-content">
    <div class="container-fluid">
<!-- div main content starts here -->
    <div class="tab-content">

    <!-- hiddenfields -->
    <asp:HiddenField ID="hdnCustomerID" runat="server" />
        <asp:HiddenField ID="hdnCustomerDB" runat="server" />
        <asp:HiddenField ID="hdnCstEBUnitrate" runat="server" />
        <asp:HiddenField ID="hdnCstDGUnitrate" runat="server" />
        <asp:HiddenField ID="hdnUpldtime" runat="server" />
        <asp:HiddenField ID="hdnBillingcycledate" runat="server" />
        <asp:HiddenField ID="hdnCstName" runat="server" />
        <asp:HiddenField ID="hdnFeedersID" runat="server" />
        <asp:HiddenField ID="hdnFeedersName" runat="server" />
        <asp:HiddenField ID="hdntrinityfeeders" runat="server" />
        <asp:HiddenField ID="hdnFederEnable" runat="server" />
        <asp:HiddenField ID="hdnReporteneble" runat="server" />
        <asp:HiddenField ID="hdnFederLongitude" runat="server" />
        <asp:HiddenField ID="hdnFederLattitude" runat="server" />
        <asp:HiddenField ID="hdnParameterID" runat="server" />
        <asp:HiddenField ID="hdnParamName" runat="server" />
        <asp:HiddenField ID="hdnparamKMG" runat="server" />
        <asp:HiddenField ID="hdnparamDecimals" runat="server" />
        <asp:HiddenField ID="hdnParamAlias" runat="server" />
        <asp:HiddenField ID="hdnGroupIDs" runat="server" />        
        <asp:HiddenField ID="hdnGroupNames" runat="server" />        
        <asp:HiddenField ID="hdnMeterSanctionDemand" runat="server" />        
        <asp:HiddenField ID="hdn_selected_tab" runat="server" />        
        <asp:HiddenField ID="hdnWebbased" runat="server" />        
        <asp:HiddenField ID="hdnselectedfederforstrup" runat="server" />        
        <asp:HiddenField ID="hdnhistoriantable" runat="server" />        
        <asp:HiddenField ID="hdnminmaxtable" runat="server" /> 
        <asp:HiddenField ID="hdnreportstable" runat="server" />        
        <asp:HiddenField ID="hdnCurrencyType" runat="server" />  
        <asp:HiddenField ID="hdnCurrencyType_tooltip" runat="server" />
        <asp:HiddenField ID="hdnFile" runat="server" />
       
    <!--/.hiddenfields-->

     <!-- customer profile content starts here -->
        <div id="divCustomerProfile" class="tab-pane fade in">
        <div class="row" style="padding-top:70px;">
        <div class="col-md-10" style="display:block; margin:0 auto; float:none;">
                    <div class="card">
                        <div class="card-header card-header-icon" data-background-color="rose">
                            <i class="material-icons">perm_identity</i>
                        </div>
                        <div class="card-content">
                            <form novalidate="" class="ng-untouched ng-pristine ng-valid">
                                <div class="row">
                            
                                </div>
                                <div style="position: absolute; top:10px; right:15px;">
                                    <input id="btnmodal_changepassword" type="button" value="Change Password" data-toggle="modal" data-target="#modal_ChangePassword" class="btn btn-sm btn-rose" />
                                </div>

                                <!-- change password modal starts here -->
               <div id="modal_ChangePassword" class="modal fade" role="dialog">
                    <div class="modal-dialog">
            
                    <!-- Modal content starts here-->
                    <div class="modal-content card">
                        <button type="button" class="close" style="font-size: 22px; font-weight: 700; position: absolute;
                            top: -22px; right: -25px; background-color: #f00; color: #fff; border-radius: 100%;
                            height: 24px; width: 24px;" data-dismiss="modal">
                            &times;
                        </button>
                        <div class="card-header card-header-text" data-background-color="orange">
                            <i class="material-icons">lock</i>
                        </div>
                        <!-- modal body starts here -->
                        <div class="modal-body card-content">
                            <div class="row">
                                <div class="col-md-10 col-sm-offset-1">
                                        <div class="form-group label-floating">
                                        <label class="control-label"><i class="fa fa-building-o"></i> Customer Name</label>
                                            <input id="txtchangepwd_customername" class="form-control" disabled value=" " type="text"/>
                                        </div>
                                    </div>
                                <div class="col-md-10 col-sm-offset-1">
                                        <div class="form-group label-floating">
                                        <label class="control-label"><i class="fa fa-user-o"></i> User Name</label>
                                            <input id="txtchangepwd_username" class="form-control" disabled value=" " type="text"/>
                                        </div>
                                    </div>
                                <div class="col-md-10 col-sm-offset-1">
                                        <div class="form-group label-floating is-empty">
                                            <label class="control-label"><i class="fa fa-unlock"></i> Current Password</label>
                                            <input id="txtchangepwd_currentpassword" class="form-control" value="" type="password" />
                                        </div>
                                </div>
                                <div class="col-md-10 col-sm-offset-1">
                                        <div class="form-group label-floating is-empty">
                                            <label class="control-label"><i class="fa fa-unlock-alt"></i> New Password</label>
                                            <input id="txtchangepwd_newpassword" class="form-control" value="" type="password" />
                                        </div>
                                </div>
                                <div class="col-md-10 col-sm-offset-1">
                                        <div class="form-group label-floating is-empty">
                                            <label class="control-label"><i class="fa fa-unlock-alt"></i> Confirm Password</label>
                                            <input id="txtchangepwd_confirmpassword" class="form-control" value="" type="password"/>
                                            <span id="span_pwdverify" class="text-danger hide">Password doesn't match.</span>
                                        </div>
                                </div>

                            </div>
                        </div>
                        <!--/. modal body ends here -->
                        <div class="footer text-right" style="padding: 0 30px;">
                            <input id="btnChangePassword" disabled="true" type="button" class="btn btn-sm btn-raised btn-rose" value="Save" />
                        </div>
                    </div>
                    <!--/. Modal content ends here-->
                  </div>
               </div>
                                <!--/. change password modal ends here -->

                                    <div class="row">
                                        <div class="col-md-4  wizard-card">
                                            <div class="picture-container">
                                                <div class="picture ">
                                                    <img class="picture-src" id="wizardPicturePreview" src="" title="">
                                                    <input id="wizard_picture" type="file" onchange="encodeImageFileAsURL();"/>
                                                </div>
                                                <h6>Change Picture</h6>
                                            </div>
                                        </div>
                                        <div class="col-md-7">
                                            <div class="input-group">
                                                <span class="input-group-addon">
                                                    <i class="material-icons">store_mall_directory</i>
                                                </span>
                                                <div class="form-group label-floating">
                                                    <input id="txtCustProf_CompanyName" class="form-control" value="Company Name"  type="text" style="font-family:Roboto; font-weight:300;"/>
                                                </div>
                                            </div>
                                            <div class="input-group">
                                                <span class="input-group-addon">
                                                    <i class="material-icons"><i class="fa fa-user"></i></i>
                                                </span>
                                                <div class="form-group label-floating">
                                                    <input id="txtCustProf_USerName" class="form-control" value="username"  type="text" style="font-family:Roboto; font-weight:300;"/>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
            
                                <div class="row">
                                    <div class="col-md-10 col-sm-offset-1">
                                        <div class="form-group label-floating is-empty">
                                            <label class="control-label"><i class="fa fa-address-card"></i> Customer Address</label>
                                            <input id="txtCustProf_CustomerAddress" class="form-control" value="" type="text"/>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-md-10 col-sm-offset-1">
                                        <div class="form-group label-floating is-empty">
                                            <label class="control-label"><i class="fa fa-envelope"></i> Email</label>
                                            <input id="txtCustProf_EmailID" class="form-control" disabled value="" type="text"/>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-md-10 col-sm-offset-1">
                                        <div class="form-group label-floating is-empty">
                                            <label class="control-label"><i class="fa fa-mobile"></i> Mobile Number</label>
                                            <input id="txtCustProf_MobileNumber" class="form-control" disabled value="" type="text"/>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                       <div class="col-md-5 col-sm-offset-1">
                                            <div class="form-group label-floating is-empty">
                                            <label class="control-label"><i class="fa fa-calendar"></i> Installed On</label>
                                            <input id="txtCustProf_InstalledOn" class="form-control" disabled value="" type="text"/>
                                        </div>
                                       </div>
                                       <div class="col-md-5">
                                            <div class="form-group label-floating is-empty">
                                            <label class="control-label"><i class="fa fa-calendar"></i> Expired On</label>
                                            <input id="txtCustProf_ExpiredOn" class="form-control" disabled value="" type="text"/>
                                        </div>
                                       </div>
                                </div>
                                <div class="row hide">
                                       <div class="col-md-5 col-sm-offset-1">
                                            <div class="form-group label-floating is-empty">
                                            <label class="control-label"><i class="fa fa-map-marker"></i> Latitude</label>
                                            <input id="txtCustProf_Latitude" class="form-control" disabled value="" type="text"/>
                                        </div>
                                       </div>
                                       <div class="col-md-5">
                                            <div class="form-group label-floating is-empty">
                                            <label class="control-label"><i class="fa fa-map-marker"></i> Longitude</label>
                                            <input id="txtCustProf_Longitude" class="form-control" disabled value="" type="text"/>
                                        </div>
                                       </div>
                                </div>
                            
                                <div class="row hide">
                                       <div class="col-md-2 col-sm-offset-1">
                                            <div class="form-group label-floating is-empty">
                                            <label class="control-label"><i class="fa fa-bolt"></i> kWh Unit Rate</label>
                                            <input id="txtCustProf_kwhUnitRate" class="form-control" value="" type="text"/>
                                        </div>
                                       </div>
                                       <div class="col-md-2">
                                            <div class="form-group label-floating is-empty">
                                            <label class="control-label"><i class="fa fa-sun-o"></i> DG Unit Rate</label>
                                            <input id="txtCustProf_DGunitRate" class="form-control" value="" type="text"/>
                                        </div>
                                       </div>
                                        <div class="col-md-3">
                                            <div class="form-group label-floating is-empty">
                                            <label class="control-label"><i class="fa fa-calendar-o"></i> Billing Cycle Date</label>
                                            <input id="txtCustProf_BillingCycleDate" class="form-control" value="" type="text"/>
                                        </div>
                                       </div>
                                       <div class="col-md-3">
                                            <div class="form-group label-floating is-empty">
                                            <label class="control-label"><i class="fa fa-calendar-o"></i> Billing Starting Time</label>
                                            <input id="txtCustProf_BillingStartingTime" class="form-control" value="" type="text"/>
                                        </div>
                                       </div>
                                </div>
                                <div class="row">
                                    <div class="col-md-10 col-sm-offset-1 text-right">
                                        <input id="btnCustProf_Update" type="button" value="Update" class="btn btn-rose" />
                                        <input type="hidden" class="hide" id="txt_img_binarydata" />
                                    </div>
                                </div>
                                <div class="clearfix"></div>
                            </form>
                        </div>
                    </div>
                </div>

        <div class="col-md-10" style="display:block; margin:0 auto; float:none;">
                    <div class="card">
                        <div class="card-header card-header-icon" data-background-color="rose">
                            <i class="material-icons">assignment</i>                    
                        </div>
                                        
                        <div class="card-content">
                                <h4 class="card-title">Meter Details</h4>
                            <div class="table-responsive">
                                <table id="table_feederdetails" class="table">
                                <thead>
                                    <tr>
                                       <th>Feeder ID</th>
                                       <th>Gateway ID</th>
                                       <th>Feeder Name</th>
                                    </tr>
                                </thead>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
        </div>
        </div>
        <!--/. customer profile content ends here -->


     <!--- div dashboard content starts here -->
    <div id="MainDashboard" class="tab-pane fade in active">

    <!-- Smart Monitor Dashboard content starts here -->
     <section class="tab-pane active" id="smartdivMonitorBoard"  style="padding-top:70px;">
        <div class="row">
            <h4>Live Monitor</h4>
                <div class="col-lg-3 col-md-6 col-sm-6">
                    <div class="card card-stats">
                        <div class="card-header" data-background-color="orange">
                            <i class="material-icons">flash_on</i>
                        </div>
                        <div class="card-content">
                          
                            <label class="card-title" id="CEODB_lbl_todayconsumption" runat="server" style="font-size:16px;">--</label>
                          <p class="category" style="font-size:10px; font-weight:bold; color:black;">Today's Consumption</p>
                        </div>
                        <div class="card-footer">
                            <div class="stats" onmouseover="tooltip.pop(this, '#divtodayconsumption_getinfo');">
                                <i class="material-icons text-danger">info</i>
                                <a  href="#">Consumption Info...</a>
                            </div>
                        </div>
                    </div>
                </div>
                    <div style="display: none;">
                       <div id="divtodayconsumption_getinfo" style="width: 240px;">
                            <div style="width:240px; text-align:center; background-color:#f9f9f9; margin-bottom:4px;">
                                <h4 style="padding:0; margin:0; ">Today's Consumption</h4>
                            </div>
                           <div style="width: 90px; text-align: right; float: left; background:#fff;">
                               <label style="color: #000;">
                                   Starts From :</label>
                           </div>
                           <div style="width: 150px; float: right; background:#fff;">
                               <label id="lbl_todayconsumption_from" style="color: #000; font-weight: 300;">
                                   </label>
                           </div>
                           <br />
                           <div style="width: 90px; text-align: right; float: left; background:#fff;">
                               <label style="color: #000;">
                                   To :</label>
                           </div>
                           <div style="width: 150px; float: right; background:#fff;">
                               <label id="lbl_todayconsumption_to" style="color: #000; font-weight: 300;">
                                    </label>
                           </div>
                       </div>
                  </div>
                <div class="col-lg-3 col-md-6 col-sm-6">
                    <div class="card card-stats">
                        <div class="card-header" data-background-color="red">
                           <i class="fa fa-money" style="font-size:30px;"></i>
                        </div>
                        <div class="card-content">
                           
                            <label class="card-title" id="CEODB_lbl_todayconsumptioncost" runat="server" style="font-size:16px;">--</label>
                       <p class="category"  style="font-size:10px;font-weight:bold; color:black;">Today's Cost</p>
                            </div>
                        <div class="card-footer">
                            <div class="stats" onmouseover="tooltip.pop(this, '#divtodayconsumption_cost_getinfo');">
                                <i class="material-icons">info</i> <a href="#">Cost Info...</a>
                            </div>
                        </div>
                    </div>
                </div>
                <div style="display: none;">
                       <div id="divtodayconsumption_cost_getinfo" style="width: 240px;">
                            <div style="width:240px; text-align:center; background-color:#f9f9f9; margin-bottom:4px;">
                                <h4 style="padding:0; margin:0;">Today's Consumption Cost</h4>
                            </div>
                           <div style="width: 100px; text-align: right; float: left; background:#fff;">
                               <label style="color: #000;">
                                   consumption </label>
                           </div>
                           <div style="width: 40px; text-align: center; float: left; background:#fff;">
                               <label style="color: #000;">
                                    X </label>
                           </div>
                           <div style="width: 100px; text-align: left; float: left; background:#fff;">
                               <label style="color: #000;">
                                   unit cost</label>
                           </div>
                           <br />
                            <div style="width: 100px; text-align: right; float: left; background:#fff;">
                               <label id="lbl_todayconsumption_value" style="color: #000;">
                                     </label>
                           </div>
                           <div style="width: 40px; text-align: center; float: left; background:#fff;">
                               <label style="color: #000;">
                                    X </label>
                           </div>
                           <div style="width: 100px; text-align: left; float: left; background:#fff;">
                               <label id="lbl_todayconsumption_cost" style="color: #000;">
                                    </label>
                           </div>
                       </div>
                  </div>
                <div class="col-lg-3 col-md-6 col-sm-6">
                    <div class="card card-stats">
                        <div class="card-header" data-background-color="green">
                            <i class="material-icons">brightness_5</i>
                        </div>
                        <div class="card-content">
                            
                             <label class="card-title" id="CEODB_lbl_todaygeneration" runat="server" style="font-size:16px;">--</label>
                        <p class="category" style="font-size:10px;font-weight:bold; color:black;">Today's Generation</p>
                        </div>
                        <div class="card-footer">
                            <div class="stats" onmouseover="tooltip.pop(this, '#divtodaygeneration_getinfo');">
                                <i class="material-icons text-danger">info</i>
                                <a href="#">Generation Info...</a>
                            </div>
                        </div>
                    </div>
                </div>
                <div style="display: none;">
                       <div id="divtodaygeneration_getinfo" style="width: 240px;">
                            <div style="width:240px; text-align:center; background-color:#f9f9f9; margin-bottom:4px;">
                                <h4 style="padding:0; margin:0;">Today's Generation</h4>
                            </div>
                           <div style="width: 90px; text-align: right; float: left; background:#fff;">
                               <label style="color: #000;">
                                   Starts From :</label>
                           </div>
                           <div style="width: 150px; float: right; background:#fff;">
                               <label id="lbl_todaygeneration_from" style="color: #000; font-weight: 300;">
                                    </label>
                           </div>
                           <br />
                           <div style="width: 90px; text-align: right; float: left; background:#fff;">
                               <label style="color: #000;">
                                   To :</label>
                           </div>
                           <div style="width: 150px; float: right; background:#fff;">
                               <label id="lbl_todaygeneration_to" style="color: #000; font-weight: 300;">
                                    </label>
                           </div>
                       </div>
                  </div>
                <div class="col-lg-3 col-md-6 col-sm-6">
                    <div class="card card-stats">
                        <div class="card-header" data-background-color="blue">
                            <i class="fa fa-money" style="font-size:30px;"></i>
                        </div>
                        <div class="card-content">
                           
                            <label class="card-title" id="CEODB_lbl_todaygenerationcost" runat="server" style="font-size:16px;">--</label>
                       <p class="category" style="font-size:10px;font-weight:bold; color:black;">Today's Cost</p>
                            </div>
                         <div class="card-footer">
                            <div class="stats" onmouseover="tooltip.pop(this, '#divtodaygenerationCost_getinfo');">
                                <i class="material-icons">info</i> 
                                <a href="#">Cost Info...</a>
                            </div>
                        </div>
                    </div>
                </div>
                <div style="display: none;">
                       <div id="divtodaygenerationCost_getinfo" style="width: 240px;">
                            <div style="width:240px; text-align:center; background-color:#f9f9f9; margin-bottom:4px;">
                                <h4 style="padding:0; margin:0;">Today'S Generation Cost</h4>
                            </div>
                           <div style="width: 100px; text-align: right; float: left; background:#fff;">
                               <label style="color: #000;">
                                   consumption </label>
                           </div>
                           <div style="width: 40px; text-align: center; float: left; background:#fff;">
                               <label style="color: #000;">
                                    X </label>
                           </div>
                           <div style="width: 100px; text-align: left; float: left; background:#fff;">
                               <label style="color: #000;">
                                   unit cost</label>
                           </div>
                           <br />
                            <div style="width: 100px; text-align: right; float: left; background:#fff;">
                               <label id="lbl_todaygeneration_value" style="color: #000;">
                                     </label>
                           </div>
                           <div style="width: 40px; text-align: center; float: left; background:#fff;">
                               <label style="color: #000;">
                                    X </label>
                           </div>
                           <div style="width: 100px; text-align: left; float: left; background:#fff;">
                               <label id="lbl_todaygeneration_cost" style="color: #000;">
                                    </label>
                           </div>
                       </div>
                  </div>
            </div>

        <div class="row" style="margin-bottom:1%;">
            <div class="col-md-9 text-left">
                <input type="button" id="btn_dbManualRefresh" class="btn btn-success" value="Refresh" />
            </div>
            <div class="col-md-3 text-right" style="padding-top:16px;">
                <div _ngcontent-c1="" class="togglebutton">
                            <label _ngcontent-c1="">
                                <input id="chkRefreshSettings_AutoManual" _ngcontent-c1="" checked="" type="checkbox"/> 
                                <span id="lblRefreshSettings_Manual" style="font-size:16px;">Manual Refresh</span>
                            </label>
                   </div>
                
            </div>
        </div>

        <div class="row">
            <div class="col-md-6">
                <div class="card card-chart">
                    <div class="card-header dbchart" data-background-color="black" data-header-animation="false" style="min-height:40vh; background-color:#fff;">
                        <div class="ct-chart" id="dailySalesChart">
                            <div id="CEODashboard_ChartOne" style="min-width: 100%; height: 39vh; margin: 0 auto; border-radius:7px;"></div>
                        </div>
                    </div>
                    <div class="card-content">
                        <h4 class="card-title">Current Month Energy</h4>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="card card-chart">
                    <div class="card-header dbchart" data-background-color="black" data-header-animation="false" style="min-height:40vh; background-color:#fff;">
                        <div class="ct-chart" id="completedTasksChart">
                            <div id="CEODashboard_ChartTwo" style="min-width: 100%; height: 39vh; margin: 0 auto; border-radius:7px;"></div>
                        </div>
                    </div>
                    <div class="card-content">
                        <h4 class="card-title">Today's Group Chart</h4>
                    </div>
                </div>
            </div>
        </div>

        <div class="row">
        <div class="col-md-6">
                <div class="card card-chart">
                    <div class="card-header dbchart" data-background-color="black" data-header-animation="false" style="min-height:40vh; background-color:#fff;">
                        <div class="ct-chart" id="websiteViewsChart">
                            <div id="CEODashboard_ChartThree" style="min-width: 100%; height: 39vh; margin: 0 auto; border-radius:7px;"></div>
                        </div>
                    </div>
                    <div class="card-content">
                    <div class="row">
                    <div class="col-md-7">
                        <label class="card-title" style="font-weight:lighter; font-size:18px; padding-top:15px;">Benchmark for Current Month</label>
                        </div>
                        <div class="col-md-3" >
                         <div class="form-group label-floating is-focused" style="padding:0; margin:8px 13px 8px 8px;">
                                <input id="benchmarkvalue_thre" class="form-control" type="text" value="100" style="text-align:center;"/>
                            </div>
                        </div>
                        <div class="col-md-2">
                        <select id="ddlbenchmark_paramslst" class="dropdown-toggle btn btn-primary btn-round" runat="server" style="padding:10px; float:right; width:80px;">
                             <option Value="22">V</option>
                             <option Value="25">I</option>
                             <option Value="1">kW</option>
                             <option Value="13">kVA</option>
                             <option Value="9">P.F</option>
                        </select>
                        </div>
                       </div>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="card card-chart">
                    <div class="card-header dbchart" data-background-color="black" data-header-animation="false" style="min-height:40vh; background-color:#fff;">
                        <div class="ct-chart" id="Div1">
                            <div id="CEODashboard_ChartFour" style="min-width: 100%; height: 39vh; margin: 0 auto; border-radius:7px;"></div>
                        </div>
                    </div>
                    <div class="card-content" style="padding-bottom:25px;">
                        <h4 style="padding-top:15px;" class="card-title">Energy Vs Cost Current Month kWh</h4>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!--/. CEO Dashboard content ends here -->

    <!-- CFO Dashboard content starts here -->
    <section class="tab-pane" id="smartdivAnalyzeBoard"  style="min-height:90vh; padding-top:70px;">
    <div class="row">
        <div class="col-md-6">
                <h4>Analyze Dashboard</h4>
         </div>
         <div class="col-md-6 text-right">
                <div _ngcontent-c1="" class="togglebutton">
                            <label _ngcontent-c1="">
                                <input id="chkimportexport" _ngcontent-c1="" checked="" type="checkbox"/> <span id="lblimportexportbutton" style="font-size:16px;">Consumption</span>
                            </label>
                        </div>
         </div>
   </div>

            <div class="row">
                <div class="col-md-8">
                <div class="card">
                    <div class="card-header card-header-icon" data-background-color="blue">
                        <i class="material-icons">timeline</i>
                    </div>
                    <div class="card-content">
                        <label  id="lbldashboardtitle" runat="server" class="card-title" style="font-size:16px">
                        </label>
                    <select id="ddlParamlistforcfo" runat="server" class="dropdown-toggle btn btn-primary btn-round" style="padding:10px; float:right; min-width:100px; margin-top:-7px;">
                                <option Value="1">W</option>
                                <option Value="9">P.F</option>
                                <option Value="13">VA</option>
                                <option Value="25">Amps</option>
                                <option Value="21">VLN</option>                                
                    </select>
                    </div>
                    
                    <div class="col-md-12">

                        <div style="padding:15px 4px;">
                         <div class="card-header dbchart" data-background-color="black" data-header-animation="false" style="min-height:40vh; background-color:#fff;">
                            <div class="ct-chart" id="Div2">
                                <div id="CFODashboard_MainChart" style="min-width: 100%; height: 44vh; margin: 0 auto; border-radius:7px;"></div>
                            </div>
                         </div>
                       </div>
                     </div>
                </div>
            </div>
            <!-- CFO/Import div starts here -->
            <div class="col-md-2 importdiv">
                <ul class="timeline timeline-simple">
                    <li class="timeline-inverted">
                        <div class="timeline-badge danger">
                            <i class="material-icons">today</i>
                        </div>
                        <div class="timeline-panel">
                            <div class="timeline-heading">
                                <span class="label label-danger">Today</span>
                            </div>
                            <div class="timeline-body">
                                 <h4 id="CFODB_h_todayCost" runat="server"></h4>
                            <h4 class="text-success"><i id="id_i_tday_import" class="icon-green fa fa-caret-up"></i>
                                <label id="CFODB_h_todayPercentage" style="color:black; font-weight:bold;" runat="server" /></h4>
                            </div>
                        </div>
                    </li>
                    <li class="timeline-inverted">
                        <div class="timeline-badge info">
                            <i class="material-icons">date_range</i>
                        </div>
                        <div class="timeline-panel">
                            <div class="timeline-heading">
                                <span class="label label-info">This Month</span>
                            </div>
                            <div class="timeline-body">
                                 <h4 id="CFODB_h_ThisMonth" runat="server"></h4>
                            <h4 class="text-success"><i id="id_i_this_mnth_import" class="icon-green fa fa-caret-up"></i>
                                 <label id="CFODB_h_ThisMonthPercentage" style="color:black; font-weight:bold;" runat="server"/></h4>
                            </div>
                        </div>
                    </li>
                </ul>
            </div>
            <div class="col-md-2 importdiv">
                <ul class="timeline timeline-simple">
                    <li class="timeline-inverted">
                        <div class="timeline-badge success">
                            <i class="material-icons">today</i>
                        </div>
                        <div class="timeline-panel">
                            <div class="timeline-heading">
                                <span class="label label-success">Yesterday</span>
                            </div>
                            <div class="timeline-body">
                                 <h4 id="CFODB_h_Yesterday" runat="server"></h4>
                            <h4 class="text-success"><i id="id_i_yestdy_import" class="icon-green fa fa-caret-up"></i>
                                 <label id="CFODB_h_YesterdayPercentage" style="color:black; font-weight:bold;" runat="server"/></h4>
                            </div>
                        </div>
                    </li>
                     <li class="timeline-inverted">
                        <div class="timeline-badge primary">
                            <i class="material-icons">date_range</i>
                        </div>
                        <div class="timeline-panel">
                            <div class="timeline-heading">
                                <span class="label label-primary">Last Month</span>
                            </div>
                            <div class="timeline-body">
                                 <h4 id="CFODB_h_LastMonth" runat="server"></h4>
                            <h4 class="text-success"><i id="id_i_lst_mnth_import" class="icon-green fa fa-caret-up"></i>
                                <label id="CFODB_h_LastMonthPercentage" style="color:black; font-weight:bold;" runat="server"/></h4>
                            </div>
                        </div>
                    </li>
                </ul>
            </div>
            <!--/. CFO/Import div ends here -->
              <!--- CFO/Export div starts here -->  
               <div class="col-md-2 exportdiv hide">
                <ul class="timeline timeline-simple">
                    <li class="timeline-inverted">
                        <div class="timeline-badge danger">
                            <i class="material-icons">today</i>
                        </div>
                        <div class="timeline-panel">
                            <div class="timeline-heading">
                                <span class="label label-danger">Today</span>
                            </div>
                            <div class="timeline-body">
                                 <h4 id="CFODB_h_todayCost_exp" runat="server"></h4>
                            <h4 class="text-success"><i id="id_i_tday_export" class="icon-green fa fa-caret-up"></i>
                                <label id="CFODB_h_todayPercentage_exp" runat="server" /></h4>
                            </div>
                        </div>
                    </li>
                    <li class="timeline-inverted">
                        <div class="timeline-badge info">
                            <i class="material-icons">date_range</i>
                        </div>
                        <div class="timeline-panel">
                            <div class="timeline-heading">
                                <span class="label label-info">This Month</span>
                            </div>
                            <div class="timeline-body">
                                 <h4 id="CFODB_h_ThisMonth_exp" runat="server"></h4>
                            <h4 class="text-success"><i id="id_i_ths_mnth_export" class="icon-green fa fa-caret-up"></i>
                                 <label id="CFODB_h_ThisMonthPercentage_exp" runat="server"/></h4>
                            </div>
                        </div>
                    </li>
                </ul>
               </div>

                <div class="col-md-2 exportdiv hide">
                <ul class="timeline timeline-simple">
                    <li class="timeline-inverted">
                        <div class="timeline-badge success">
                            <i class="material-icons">today</i>
                        </div>
                        <div class="timeline-panel">
                            <div class="timeline-heading">
                                <span class="label label-success">Yesterday</span>
                            </div>
                            <div class="timeline-body">
                                 <h4 id="CFODB_h_Yesterday_exp" runat="server"></h4>
                            <h4 class="text-success"><i id="id_i_ystd_export" class="icon-green fa fa-caret-up"></i>
                                 <label id="CFODB_h_YesterdayPercentage_exp" runat="server"/></h4>
                            </div>
                        </div>
                    </li>
                     <li class="timeline-inverted">
                        <div class="timeline-badge primary">
                            <i class="material-icons">date_range</i>
                        </div>
                        <div class="timeline-panel">
                            <div class="timeline-heading">
                                <span class="label label-primary">Last Month</span>
                            </div>
                            <div class="timeline-body">
                                 <h4 id="CFODB_h_LastMonth_exp" runat="server"></h4>
                            <h4 class="text-success"><i id="id_i_lst_mnth" class="icon-green fa fa-caret-up"></i>
                                <label id="CFODB_h_LastMonthPercentage_exp" runat="server"/></h4>
                            </div>
                        </div>
                    </li>
                </ul>
                </div>
             <!-- /. CFO/Export div ends here -->
            </div>
            <div class="row">
            <div class="col-md-4">
                 <div class="card card-chart" data-count="12">
                    <div class="card-header" data-background-color="green" data-header-animation="false">
                        <div class="ct-chart">
                            <div id="CFODashboard_ChartOne" style="min-width: 100%; height: 32vh; margin: 0 auto; border-radius:7px;"></div>
                        </div>
                    </div>
                    <div class="card-content">
                        <div class="card-actions">
                            <button class="btn btn-danger btn-simple fix-broken-card" type="button">
                                <i class="material-icons">build</i> Fix Header!
                            </button>
                            <button class="btn btn-info btn-simple" data-placement="bottom" rel="tooltip" title="" type="button" data-original-title="Refresh">
                                <i class="material-icons">refresh</i>
                            </button>
                            <button class="btn btn-default btn-simple" data-placement="bottom" rel="tooltip" title="" type="button" data-original-title="Change Date">
                                <i class="material-icons">edit</i>
                            </button>
                        </div>
                        <h4 class="card-title">Hz.(Frequency)</h4>
                        <p class="category">
                            For every minute of a Today.</p>
                    </div>
                </div>
              </div>

            <div class="col-md-4">
                <div class="card card-chart" data-count="7">
                    <div class="card-header animated" data-background-color="orange" data-header-animation="false">
                        <div class="ct-chart">
                            <div id="CFODashboard_ChartTwo" style="min-width: 100%; height: 32vh; margin: 0 auto; border-radius:7px;"></div>
                        </div>
                    </div>
                    <div class="card-content">
                        <h4 class="card-title">Consumption Energy</h4>
                        <p class="category">
                             Total hours of a Today.</p>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card card-chart" data-count="17">
                    <div class="card-header" data-background-color="red" data-header-animation="false">
                        <div class="ct-chart">
                            <div id="CFODashboard_ChartThree" style="min-width: 100%; height: 32vh; margin: 0 auto; border-radius:7px;"></div>
                        </div>
                    </div>
                    <div class="card-content">
                        <h4 class="card-title">Generation Energy</h4>
                        <p class="category">
                            Total hours of a Today.</p>
                    </div>
                </div>
            </div>
            </div>
    </section>
    <!--/. CFO Dashboard content ends here -->

    <!-- Forecast content starts here -->
   <section class="tab-pane" id="divForecast" style="min-height:90vh; padding-top:70px;">
   
   <div class="row">

     <!-- forecast settings starts here -->
       <div id="divmodal_forecastsettings" class="modal fade" role="dialog">
                        <div class="modal-dialog">
                            <!-- Modal content starts here-->
                            <div class="modal-content card" style="min-height:50vh;">
                                <button type="button" class="close" style="font-size: 22px; font-weight: 700; position: absolute;
                                    top: -22px; right: -25px; background-color: #f00; color: #fff; border-radius: 100%;
                                    height: 24px; width: 24px;" data-dismiss="modal">
                                    &times;
                                </button>
                                <div class="card-header card-header-text" data-background-color="orange">
                                    <i style="font-size:22px;" class="fa fa-cogs"></i>
                                </div>
                                <!-- modal body starts here -->
                                <div class="modal-body card-content">
                                    <div class="table-responsive">
                                      <table id="table_forecastsettings" class="table">
                                        <thead>
                                            <tr>
                                                <th>Feeder ID</th>
                                                <th>Feeder Name</th>
                                                <th>Sanction Demand</th>
                                            </tr>
                                        </thead>
                                    </table>
                                  </div>
                                  <div class="row text-right">
                                  <input type="button" id="btnSave_forecastsettings" class="btn btn-sm btn-rose btn-raised" value="Save" />
                                  </div>
                                </div>
                            </div>
                            <!--/. Modal content ends here-->
                        </div>
                    </div>
       <!--/. forecast settings ends here -->

   <div class="row">
   <div class="col-md-6">
   <h4>Live Load(Active Power - kW)</h4></div>
   <div class="col-md-6 text-right">
  <div style="position:absolute; right:60px; top:-5px;">
       <%-- <i id="i_forecastsettings_modal"  style="cursor:pointer; float:right; font-size:22px; margin-top:18px; margin-left:8px;" data-target="#divmodal_forecastsettings" 
                                                                 data-toggle="modal" class="fa fa-cogs"></i>--%>
         <select id="ddlselectforcastFeeders" class="dropdown-toggle btn btn-primary btn-round" runat="server"
                 style=" padding:8px; float:right; width:180px; text-align:center;"></select>
                        </div>
   </div>
   </div>
   <div id="divForecast_One" class="col-md-3">
        <div class="alert-info alert col-forecast">
               <label id="lblForecast_FeederName_One">--</label>
                <div>
                    <label id="lblForecast_FirstValue_one" style="font-weight:bold; font-size:22px;">--</label><br />
                   
                </div>              
        </div>
   </div>
   <div  id="divForecast_Two" class="col-md-3">
        <div class="alert-info alert col-forecast">
               <label id="lblForecast_FeederName_Two">-</label>
                <div>
                    <label id="lblForecast_FirstValue_two" style="font-weight:bold; font-size:22px;">--</label><br />
                   
                </div>              
        </div>
   </div>
   <div  id="divForecast_Three" class="col-md-3">
        <div class="alert-info alert col-forecast">
               <label id="lblForecast_FeederName_Three">--</label>
                <div>
                    <label id="lblForecast_FirstValue_three" style="font-weight:bold; font-size:22px;">--</label><br />
                   
                </div>              
        </div>
   </div>
   <div  id="divForecast_Four" class="col-md-3">
        <div class="alert-info alert col-forecast">
               <label id="lblForecast_FeederName_Four">--</label>
                <div>
                    <label id="lblForecast_FirstValue_four" style="font-weight:bold; font-size:22px;">--</label><br />
                    
                </div>              
        </div>
   </div>
   </div>
   <div class="row">
    <div  id="divForecast_Five" class="col-md-3">
        <div class="alert-info alert col-forecast">
               <label id="lblForecast_FeederName_Five">--</label>
                <div>
                    <label id="lblForecast_FirstValue_five" style="font-weight:bold; font-size:22px;">--</label><br />
                   
                </div>              
        </div>
   </div>
   <div  id="divForecast_Six" class="col-md-3">
        <div class="alert-info alert col-forecast">
               <label id="lblForecast_FeederName_Six">--</label>
                <div>
                    <label id="lblForecast_FirstValue_six" style="font-weight:bold; font-size:22px;">--</label><br />
                   
                </div>              
        </div>
   </div>
   <div  id="divForecast_Seven" class="col-md-3">
        <div class="alert-info alert col-forecast">
               <label id="lblForecast_FeederName_Seven">--</label>
                <div>
                    <label id="lblForecast_FirstValue_seven" style="font-weight:bold; font-size:22px;">--</label><br />
                    
                </div>              
        </div>
   </div>
   <div  id="divForecast_Eight" class="col-md-3">
        <div class="alert-info alert col-forecast">
               <label id="lblForecast_FeederName_Eight">--</label>
                <div>
                    <label id="lblForecast_FirstValue_eight" style="font-weight:bold; font-size:22px;">--</label><br />
                   
                </div>              
        </div>
   </div>
   </div>
   <div class="row">
    <div  id="divForecast_Nine" class="col-md-3">
        <div class="alert-info alert col-forecast">
               <label id="lblForecast_FeederName_Nine">--</label>
                <div>
                    <label id="lblForecast_FirstValue_nine" style="font-weight:bold; font-size:22px;">--</label><br />
                   
                </div>              
        </div>
   </div>
   <div  id="divForecast_Ten" class="col-md-3">
        <div class="alert-info alert col-forecast">
               <label id="lblForecast_FeederName_Ten">--</label>
                <div>
                    <label id="lblForecast_FirstValue_ten" style="font-weight:bold; font-size:22px;">--</label><br />
                   
                </div>              
        </div>
   </div>
   <div  id="divForecast_Eleven" class="col-md-3">
        <div class="alert-info alert col-forecast">
               <label id="lblForecast_FeederName_Eleven">--</label>
                <div>
                    <label id="lblForecast_FirstValue_eleven"style="font-weight:bold; font-size:22px;">--</label><br />
                    
                </div>              
        </div>
   </div>
   <div  id="divForecast_Twelve" class="col-md-3">
        <div class="alert-info alert col-forecast">
               <label id="lblForecast_FeederName_Twelve">--</label>
                <div>
                    <label id="lblForecast_FirstValue_twelve"style="font-weight:bold; font-size:22px;">--</label><br />
                    
                </div>              
        </div>
   </div>
   </div>
   <div class="row">
    <div  id="divForecast_Thirteen" class="col-md-3">
        <div class="alert-info alert col-forecast">
               <label id="lblForecast_FeederName_Thirteen">--</label>
                <div>
                    <label id="lblForecast_FirstValue_thirteen" style="font-weight:bold; font-size:22px;">--</label><br />
                   
                </div>              
        </div>
   </div>
   <div  id="divForecast_Fourteen" class="col-md-3">
        <div class="alert-info alert col-forecast">
               <label id="lblForecast_FeederName_Fourteen">--</label>
                <div>
                    <label id="lblForecast_FirstValue_fourteen" style="font-weight:bold; font-size:22px;">--</label><br />
                    
                </div>              
        </div>
   </div>
   <div  id="divForecast_Fifteen" class="col-md-3">
        <div class="alert-info alert col-forecast">
               <label id="lblForecast_FeederName_Fifteen">--</label>
                <div>
                    <label id="lblForecast_FirstValue_fifteen"style="font-weight:bold; font-size:22px;">--</label><br />
                    
                </div>              
        </div>
   </div>
   <div  id="divForecast_Sixteen" class="col-md-3">
        <div class="alert-info alert col-forecast">
               <label id="lblForecast_FeederName_Sixteen">--</label>
                <div>
                    <label id="lblForecast_FirstValue_sixteen" style="font-weight:bold; font-size:22px;">--</label><br />
                    
                </div>              
        </div>
   </div>
   </div>
   </section>
   <!--/. Forecast content ends here -->

   
  
    </div>
     <!--/. div dashboard content ends here -->

      <!--- div Realtime content starts here -->
    <div id="MainRealtime" class="tab-pane fade in">
    <!-- Matrix content starts here -->
    <section class="tab-pane" id="divMatrix" style="min-height:90vh; padding-top:70px;">
    <div class="row">
    <div class="col-md-12">
        <div class="card">
            <div class="card-header card-header-icon" data-background-color="rose">
                <i class="material-icons">assignment</i>
            </div>
            <div class="card-content">
                <h4 class="card-title">
                    Matrix</h4>
                <h6 class="card-title">
                    Legend: Green-Online, Grey-Off , Red-Offline, Orange-Noload </h6>
                <div class="content table-responsive"> 
                    <table id="tblmatrixdashboard"class="fixed-header-column table">
                    </table>
              </div>
            </div>
        </div>
    </div>
</div>
    </section>
    <!--/. Matrix content ends here -->

   <!-- Scada live dashboard starts here -->
   <section class="tab-pane" id="divScadaLive" style="min-height:90vh; padding-top:70px;">
   <h4>Data Live</h4>
    <div class="row">
    <div class="col-md-7">
    <div class="row" style="padding:0 7px;">
        <div class="card">
            <div class="card-header card-header-icon" data-background-color="red">
                <i class="material-icons">assignment</i>
            </div>
            <div class="card-content">
                <h4 class="card-title">
                    Basic</h4>
                <div class="content table-responsive">
                    <table class="table table-striped">
                        <thead class="text-primary">
                            <tr>
                                <th>
                                </th>
                                <th>
                                    Average
                                </th>
                                <th>
                                    L1(R)
                                </th>
                                <th>
                                    L2(Y)
                                </th>
                                <th>
                                    L3(B)
                                </th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td style="width:200px;">
                                Voltage LL-VLL
                                </td>
                                <td id="lblvllavg">
                                   --
                                </td>
                                <td id="lblvllrphase">
                                    --
                                </td>
                                <td id="lblvllyphase">
                                    --
                                </td>
                                <td id="lblvllbphase">
                                    --
                                </td>
                            </tr>
                            <tr>
                                <td>Voltage LN-VLN</td>
                                <td id="lblvlnavg">
                                    --
                                </td>
                                <td id="lblvlnrphase">
                                    --
                                </td>
                                <td id="lblvlnyphase">
                                    --
                                </td>
                                <td id="lblvlnbphase">
                                    --
                                </td>
                            </tr>
                            <tr>
                                <td>Current [Amps]</td>
                                <td id="lblampsavg">
                                    --
                                </td>
                                <td id="lblampsrphase">
                                    --
                                </td>
                                <td id="lblampsyphase">
                                    --
                                </td>
                                <td id="lblampsbphase">
                                    --
                                </td>
                            </tr>
                            <tr>
                                <td>Power Factor</td>
                                <td id="lblpfavg">
                                    --
                                </td>
                                <td id="lblpfrphase">
                                    --
                                </td>
                                <td id="lblpfyphase">
                                    --
                                </td>
                                <td id="lblpfbphase">
                                    --
                                </td>
                            </tr>
                            <tr>
                                <td>Frequency[Hz]</td>
                                <td id="lblHzavg">
                                    --
                                </td>
                                <td>
                                    
                                </td>
                                <td>
                                    
                                </td>
                                <td>
                                    
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
    <div class="row" style="padding:0 7px;">
        <div class="card">
            <div class="card-header card-header-icon" data-background-color="rose">
                <i class="material-icons">assignment</i>
            </div>
            <div class="card-content">
                <h4 class="card-title">
                    Power</h4>
                <div class="content table-responsive">
                    <table class="table table-striped">
                        <thead class="text-primary">
                            <tr>
                                <th>
                                </th>
                                <th>
                                    Total
                                </th>
                                <th>
                                    L1(R)
                                </th>
                                <th>
                                    L2(Y)
                                </th>
                                <th>
                                    L3(B)
                                </th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td style="width:200px;">
                                Active Power[kW]
                                </td>
                                <td id="lblactivepowerkw">
                                    --
                                </td>
                                <td id="lblactivepowerkwrphase">
                                    --
                                </td>
                                <td id="lblactivepowerkwyphase">
                                    --
                                </td>
                                <td id="lblactivepowerkwbphase">
                                    --
                                </td>
                            </tr>
                            <tr>
                                <td>Reactive Power[kVAr]</td>
                                <td id="lblactivepowerkvar">
                                    --
                                </td>
                                <td id="lblactivepowerkvarrphase">
                                    --
                                </td>
                                <td id="lblactivepowerkvaryphase">
                                    --
                                </td>
                                <td id="lblactivepowerkvarbphase">
                                    --
                                </td>
                            </tr>
                            <tr>
                                <td>Apparent Power[kVA]</td>
                                <td id="lblactivepowerkva">
                                    --
                                </td>
                                <td id="lblactivepowerkvarphase">
                                    --
                                </td>
                                <td id="lblactivepowerkvayphase">
                                    --
                                </td>
                                <td id="lblactivepowerkvabphase">
                                    --
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
    </div>
    <div class="col-md-5">
      <div class="row" style="padding:0 7px;">
        <div class="card">
            <div class="card-header card-header-icon" data-background-color="blue">
                <i class="material-icons">assignment</i>
            </div>
            <div class="card-content">
                <h4 class="card-title">
                    Energy</h4>
                <div class="content table-responsive">
                    <table class="table table-striped">
                        <thead class="text-primary">
                            <tr>
                                <th>
                                </th>
                                <th>
                                    Import
                                </th>
                                <th>
                                   Export
                                </th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td style="width:200px;">
                               Active Energy [kWh]
                                </td>
                                <td id="lblactivenergyimport">
                                    --
                                </td>
                                <td id="lblactivenergyexport">
                                    --
                                </td>
                            </tr>
                            <tr>
                                <td>Apparent Energy [kVAh]</td>
                                 <td id="lblactivenergykvahimport">
                                    --
                                </td>
                                <td id="lblactivenergykvahexport">
                                    --
                                </td>
                            </tr>
                            <tr>
                                <td>Reactive Energy Ind.[kVArh]</td>
                                <td id="lblactivenergykvarhimport">
                                    --
                                </td>
                                <td id="lblactivenergykvarhexport">
                                    --
                                </td>
                            </tr>
                            <tr>
                                <td>Reactive Energy Cap.[kVArh]</td>
                                <td id="lblactivenergykvarhcapimport">
                                    --
                                </td>
                                <td id="lblactivenergykvarhcapexport">
                                    --                                   
                                </td>
                            </tr>
                            <tr>
                                <td>Ampere Hours</td>
                                <td id="lblamperehoursimport">
                                    --
                                </td>
                                <td id="lblamperehoursexport">
                                    --
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <div class="row" style="padding:0 7px;">
        <div class="card">
            <div class="card-header card-header-icon" data-background-color="green">
                <i class="material-icons">assignment</i>
            </div>
            <div class="card-content">
                <h4 class="card-title">
                    Demand</h4>
                <div class="content table-responsive">
                    <table class="table table-striped">
                        <thead class="text-primary">
                            <tr>
                                <th>
                                </th>
                                <th>
                                    Import
                                </th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td style="width:200px;">
                                 Rising
                                </td>
                                <td id="lblrising">
                                    --
                                </td>
                            </tr>
                            <tr>
                                <td>Forecast</td>
                                <td id="lblforecast">
                                    --
                                </td>
                            </tr>
                            <tr>
                                <td>Maximum</td>
                                <td id="lblmaximum">
                                    --
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
    </div>
</div>
   </section>
   <!--/. Scada live dashboard ends here -->

      <!-- LCD view starts here -->
      <section class="tab-pane" id="divLCD" style="min-height:90vh; padding-top:70px;">
        <div class="row">
            <div class="col-md-4">
                <h4>Device View</h4>
                <h6 class="card-title">
                    Legend: Green-Online, Grey-Off, Red-Offlin, Orange-Noload. </h6>
            </div>
            <div class="col-md-8 text-right">
            <select id="ddl_ensmart_lcd_params" runat="server" class="dropdown-toggle btn btn-primary btn-round" style="padding:10px; min-width:100px;">
                                <option Value="1">W</option>
                                <option Value="2">P.F</option>
                                <option Value="3">VA</option>
                                <option Value="4">Amps</option>
                                <option Value="5">VLN</option>                                
                                <option Value="6">Wh Imp.</option>                                
                    </select>
                  <select id="ddl_ensmart_lcd_feders" class="dropdown-toggle btn btn-primary btn-round" runat="server" style="padding:10px; width:180px;">
                       </select>
            </div>
       </div>
        <div class="row">
        <!-- lcd one starts here-->
        <div id="divLCD_One" class="col-md-3">
         <div class="container-mon">
                <div class="screen monitor offline">
                    <div class="content-monitor" style="border-radius:10px;">
                    <label id="LCDlbl_Feeder_One">--</label>
                    <table class="table lcdtable">
                    <tbody>
                        <tr>
                            <td><label id="LCDlblOne_Param_One">--</label></td>
                            <td><label id="LCDlblOne_ParamValue_One">--</label></td>
                        </tr>
                        <tr>
                            <td><label id="LCDlblOne_Param_Two">--</label></td>
                            <td><label id="LCDlblOne_ParamValue_Two">--</label></td>
                        </tr>
                        <tr>
                            <td><label id="LCDlblOne_Param_Three">--</label></td>
                            <td><label id="LCDlblOne_ParamValue_Three">--</label></td>
                        </tr>
                        <tr>
                            <td><label id="LCDlblOne_Param_Four">--</label></td>
                            <td><label id="LCDlblOne_ParamValue_Four">--</label></td>
                        </tr>
                    </tbody>
                    </table>
                    </div>
                </div>  
            </div>
        </div>
        <!--/.lcd div one ends here-->
        <!-- lcd two starts here-->
        <div id="divLCD_Two" class="col-md-3">
         <div class="container-mon">
                <div class="screen monitor offline">
                    <div class="content-monitor" style="border-radius:10px;">
                    <label id="LCDlbl_Feeder_Two">--</label>
                    <table class="table lcdtable">
                    <tbody>
                        <tr>
                            <td><label id="LCDlblTwo_Param_One">--</label></td>
                            <td><label id="LCDlblTwo_ParamValue_One">--</label></td>
                        </tr>
                        <tr>
                            <td><label id="LCDlblTwo_Param_Two">--</label></td>
                            <td><label id="LCDlblTwo_ParamValue_Two">--</label></td>
                        </tr>
                        <tr>
                            <td><label id="LCDlblTwo_Param_Three">--</label></td>
                            <td><label id="LCDlblTwo_ParamValue_Three">--</label></td>
                        </tr>
                        <tr>
                            <td><label id="LCDlblTwo_Param_Four">--</label></td>
                            <td><label id="LCDlblTwo_ParamValue_Four">--</label></td>
                        </tr>
                    </tbody>
                    </table>
                    </div>
                </div>  
            </div>
        </div>
        <!--/. lcd two ends here-->
        <!-- lcd three starts here-->
        <div id="divLCD_Three" class="col-md-3">
         <div class="container-mon">
                <div class="screen monitor online">
                    <div class="content-monitor">
                    <label id="LCDlbl_Feeder_Three">--</label>
                    <table class="table lcdtable">
                    <tbody>
                        <tr>
                            <td><label id="LCDlblThree_Param_One">--</label></td>
                            <td><label id="LCDlblThree_ParamValue_One">-</label></td>
                        </tr>
                        <tr>
                            <td><label id="LCDlblThree_Param_Two">--</label></td>
                            <td><label id="LCDlblThree_ParamValue_Two">--</label></td>
                        </tr>
                        <tr>
                            <td><label id="LCDlblThree_Param_Three">--</label></td>
                            <td><label id="LCDlblThree_ParamValue_Three">--</label></td>
                        </tr>
                        <tr>
                            <td><label id="LCDlblThree_Param_Four">--</label></td>
                            <td><label id="LCDlblThree_ParamValue_Four">--</label></td>
                        </tr>
                    </tbody>
                    </table>
                    </div>
                </div>  
            </div>
        </div>
        <!--/. lcd three ends here-->
        <!-- lcd four starts here-->
        <div id="divLCD_Four" class="col-md-3">
         <div class="container-mon">
                <div class="screen monitor online">
                    <div class="content-monitor">
                    <label id="LCDlbl_Feeder_Four">--</label>
                    <table class="table lcdtable">
                    <tbody>
                        <tr>
                            <td><label id="LCDlblFour_Param_One">--</label></td>
                            <td><label id="LCDlblFour_ParamValue_One">--</label></td>
                        </tr>
                        <tr>
                            <td><label id="LCDlblFour_Param_Two">--</label></td>
                            <td><label id="LCDlblFour_ParamValue_Two">--</label></td>
                        </tr>
                        <tr>
                            <td><label id="LCDlblFour_Param_Three">--</label></td>
                            <td><label id="LCDlblFour_ParamValue_Three">--</label></td>
                        </tr>
                        <tr>
                            <td><label id="LCDlblFour_Param_Four">--</label></td>
                            <td><label id="LCDlblFour_ParamValue_Four">--</label></td>
                        </tr>
                    </tbody>
                    </table>
                    </div>
                </div>  
            </div>
        </div>
        <!--/. lcd four ends here-->
        </div>
        <div class="row">
        <!-- lcd five starts here-->
        <div id="divLCD_Five" class="col-md-3">
         <div class="container-mon">
                <div class="screen monitor offline">
                    <div class="content-monitor">
                    <label id="LCDlbl_Feeder_Five">--</label>
                    <table class="table lcdtable">
                    <tbody>
                        <tr>
                            <td><label id="LCDlblFive_Param_One">--</label></td>
                            <td><label id="LCDlblFive_ParamValue_One">--</label></td>
                        </tr>
                        <tr>
                            <td><label id="LCDlblFive_Param_Two">--</label></td>
                            <td><label id="LCDlblFive_ParamValue_Two">--</label></td>
                        </tr>
                        <tr>
                            <td><label id="LCDlblFive_Param_Three">--</label></td>
                            <td><label id="LCDlblFive_ParamValue_Three">--</label></td>
                        </tr>
                        <tr>
                            <td><label id="LCDlblFive_Param_Four">--</label></td>
                            <td><label id="LCDlblFive_ParamValue_Four">--</label></td>
                        </tr>
                    </tbody>
                    </table>
                    </div>
                </div>  
            </div>
        </div>
        <!--/. lcd five ends here-->
        <!-- lcd six starts here-->
        <div id="divLCD_Six" class="col-md-3">
         <div class="container-mon">
                <div class="screen monitor offline">
                    <div class="content-monitor">
                    <label id="LCDlbl_Feeder_Six">--</label>
                    <table class="table lcdtable">
                    <tbody>
                        <tr>
                            <td><label id="LCDlblSix_Param_One">--</label></td>
                            <td><label id="LCDlblSix_ParamValue_One">--</label></td>
                        </tr>
                        <tr>
                            <td><label id="LCDlblSix_Param_Two">--</label></td>
                            <td><label id="LCDlblSix_ParamValue_Two">--</label></td>
                        </tr>
                        <tr>
                            <td><label id="LCDlblSix_Param_Three">--</label></td>
                            <td><label id="LCDlblSix_ParamValue_Three">--</label></td>
                        </tr>
                        <tr>
                            <td><label id="LCDlblSix_Param_Four">--</label></td>
                            <td><label id="LCDlblSix_ParamValue_Four">--</label></td>
                        </tr>
                    </tbody>
                    </table>
                    </div>
                </div>  
            </div>
        </div>
        <!--/. lcd six ends here-->
        <!-- lcd seven starts here-->
        <div id="divLCD_Seven" class="col-md-3">
         <div class="container-mon">
                <div class="screen monitor online">
                    <div class="content-monitor">
                    <label id="LCDlbl_Feeder_Seven">--</label>
                    <table class="table lcdtable">
                    <tbody>
                        <tr>
                            <td><label id="LCDlblSeven_Param_One">--</label></td>
                            <td><label id="LCDlblSeven_ParamValue_One">--</label></td>
                        </tr>
                        <tr>
                            <td><label id="LCDlblSeven_Param_Two">--</label></td>
                            <td><label id="LCDlblSeven_ParamValue_Two">--</label></td>
                        </tr>
                        <tr>
                            <td><label id="LCDlblSeven_Param_Three">--</label></td>
                            <td><label id="LCDlblSeven_ParamValue_Three">--</label></td>
                        </tr>
                        <tr>
                            <td><label id="LCDlblSeven_Param_Four">--</label></td>
                            <td><label id="LCDlblSeven_ParamValue_Four">--</label></td>
                        </tr>
                    </tbody>
                    </table>
                    </div>
                </div>  
            </div>
        </div>
        <!--/. lcd seven ends here-->
        <!-- lcd one eight here-->
        <div id="divLCD_Eight" class="col-md-3">
         <div class="container-mon">
                <div class="screen monitor online">
                    <div class="content-monitor">
                    <label id="LCDlbl_Feeder_Eight">--</label>
                    <table class="table lcdtable">
                    <tbody>
                        <tr>
                            <td><label id="LCDlblEight_Param_One">--</label></td>
                            <td><label id="LCDlblEight_ParamValue_One">--</label></td>
                        </tr>
                        <tr>
                            <td><label id="LCDlblEight_Param_Two">--</label></td>
                            <td><label id="LCDlblEight_ParamValue_Two">--</label></td>
                        </tr>
                        <tr>
                            <td><label id="LCDlblEight_Param_Three">--</label></td>
                            <td><label id="LCDlblEight_ParamValue_Three">--</label></td>
                        </tr>
                        <tr>
                            <td><label id="LCDlblEight_Param_Four">--</label></td>
                            <td><label id="LCDlblEight_ParamValue_Four">--</label></td>
                        </tr>
                    </tbody>
                    </table>
                    </div>
                </div>  
            </div>
        </div>
        <!--/. lcd eight ends here-->
        </div>
        </section>
      <!--/. LCD view ends here -->

       <!-- Alarms/Minmax table starts here -->
      <section class="tab-pane hide" id="divAlarmsMinmax" style="min-height:90vh; padding-top:70px;">
          <div class="row">
          <div class="col-md-12">
              <div class="card">
             <div class="card-header card-header-icon" data-background-color="rose">
                 <i class="material-icons">notifications</i>
             </div>
             <div class="card-content">
                <h4 class="card-title">
                    Alarm</h4>
                <div class="content table-responsive"> 
                    <table id="divAlarmsMinmax_Table"class="table">
                    </table>
              </div>
            </div>
              </div>
        </div>
          </div>
      </section>
      <!--/. Alarms/Minmax table ends here -->

      </div>
    <!---/. div Realtime content ends here -->


     <!-- div historian content starts here -->
    <div id ="MainHistorian" class="tab-pane fade in">
     <!-- LCD view starts here -->
      <section class="tab-pane" id="divHist" style="min-height:90vh; padding-top:70px;">
        <div class="row">
    <div class="col-md-12" style="padding-top: 0; padding-bottom: 0; margin-top: 0; margin-bottom: 0;">
     <div class="card" style="margin:10px 0;">
     <div class="card-content" style="padding:10px 0;">
        <div class="col-md-2 hide" style="padding-right: 40px;">
            <div class="form-control-wrapper">
                <input type="text" id="historian_fromdate" class="form-control floating-label" placeholder="From Date Time">
            </div>
        </div>
        <div class="col-md-2 hide" style="padding-right: 40px;">
            <div class="form-control-wrapper">
                <input type="text" id="historian_todate" class="form-control floating-label" placeholder="To Date Time">
            </div>
        </div>
        <div class="col-md-3" style="padding-right: 40px;">
            <div class="form-control-wrapper">
            <i id="focus_dtp_historian" class="material-icons" style="position:absolute; cursor:pointer; right:15px; bottom:15px;">date_range</i>
            <input type="text" class="form-control floating-label" id="dtp_historian" placeholder="Select Date Range:"/>
            </div>
        </div>
        <div class="col-md-8">
        <div class="col-md-1" style="padding-top:20px;">
        <input type="button" class="btn btn-success btn-round btn-fab btn-fab-mini material-icons" value="&#xe037;" id="btnGenerate_Historian"/>
   </div>
        <div class="col-md-3">
            <div class="form-control-wrapper">
                <select class="form-control floating-label" id="ddlhistorianparamvsfeeder" placeholder="Type">
                    <option Value="0">Feeder Vs Parameter</option>
                    <option Value="1">Parameter Vs Feeder</option>
                </select>            
                </div>
            </div>

            <div class="col-md-3">
                <div class="form-control-wrapper">
                    <select class="form-control floating-label" id="ddltypeofcharthistorian" placeholder="Select">
                    <option Value="0">Line chart</option>
                    <option Value="1">Column Chart</option>
                    <option Value="2">Area Chart</option>
                </select>
                </div>
            </div>


            <div class="col-md-3">
                <div class="form-control-wrapper">
                    <select class="form-control floating-label" id="ddltypeofcharthistorianOrdr" placeholder="Order">
                    <option Value="0">Ascending</option>
                    <option Value="1">Descending</option>                   
                </select>
                </div>
            </div>

             <div class="col-md-1" style="padding-top:20px;">
            <input type="button" class="btn btn-default btn-round btn-fab btn-fab-mini material-icons" value="&#xe8ad;" id="btnhistorianprint"/>
                </div>
                <div class="col-md-1" style="padding-top:20px;">
            <input type="button" class="btn btn-success btn-round btn-fab btn-fab-mini material-icons" value="&#xe3e0;" id="btnhistorian_exportto_excel" onclick="fnHistorian()"/>
                </div>
        </div>
        </div>
     </div>
    </div>
    <div class="col-md-12" style="padding-top: 0; padding-bottom: 0; margin-top: 0; margin-bottom: 0;">
        <div class="card" style="margin:10px 0;">
            <div class="card-content" style="min-height: 62vh;">
                <ul class="nav nav-pills nav-pills-warning">
                    <li class="active"><a id="historiantab1" data-toggle="tab" href="#historianChart">Chart</a>
                    </li>
                    <li class=""><a id="historiantab2" data-toggle="tab" href="#historianTable">Table</a>
                    </li>
                   <%-- <li class=""><a id="historiantab3" data-toggle="tab" href="#historianMinmax">Minmax</a>
                    </li>--%>
                    <li class=" pull-right"><label id="lblHistoryNote" style=" font-weight:bold; color:mediumseagreen;  font-style:italic;">Note: Parameter's Should not be greater than 20 and Meter's is one </label></li>
                </ul>
                <div class="tab-content">
                    <div class="tab-pane active" id="historianChart">
                        <div class="row">
                            <div class="col-md-12">
                                <div id="HistorianChartOne" style="min-width: 100%; height: 52vh; margin: 0 auto;
                                    border-radius: 7px;">
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="tab-pane" id="historianTable">
                    <div class="row">
                        <div class="content table-responsive">
                        <table  id="tblhistoriandiv" class="fixed-header-column-one table" >
                         </table>
                          </div>
                      </div>
                    </div>
                    <div class="tab-pane" id="historianMinmax">
                         <div class="content table-responsive"> 
                    <table id="tablehistorianminmax"class="fixed-header-column table">
                        <thead>
                            <tr>
                                <th>
                                    Parameter
                                </th>
                                <th>
                                    Max. Value
                                </th>
                                <th>
                                    Max. Time
                                </th>
                                <th>
                                    Min. Value
                                </th>
                                <th>
                                    Min. Time
                                </th>
                                <th>
                                    Live. Value
                                </th>
                                <th>
                                    Last Updated. Time
                                </th>                                
                            </tr>
                        </thead>
                        
                    </table>
                    </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
        </section>
    </div>
    <!--/. div historian content ends here -->

     <!-- div reports content starts here -->
    <div id ="MainReports" class="tab-pane fade in">
     <!-- LCD view starts here -->
      <section class="tab-pane" id="divReports" style="min-height:90vh; padding-top:70px;">
        <div class="row">
    <div class="col-md-12" style="padding-top: 0; padding-bottom: 0; margin-top: 0; margin-bottom: 0;">
    <div id="divReportTabs" class="tab-content">
    <!-- Log book hourly tab control starts here -->
    <div id="LogReportHourly" class="tab-pane active">
     <div class="card" style="margin:10px 0;">
     <div class="card-content" style="padding:10px 0;">
        <div class="col-md-2 hide" style="padding-right: 40px;">
            <div class="form-control-wrapper">
                <input type="text" id="dtpfrom_logbook_hourly" class="form-control floating-label" placeholder="From Date Time">
            </div>
        </div>
        <div class="col-md-2 hide" style="padding-right: 40px;">
            <div class="form-control-wrapper">
                <input type="text" id="dtpto_logbook_hourly" class="form-control floating-label" placeholder="To Date Time">
            </div>
        </div>
        <div class="col-md-3" style="padding-right: 40px;">
            <div class="form-control-wrapper">
            <i id="focus_dtp_reports" class="material-icons" style="position:absolute; cursor:pointer; right:15px; bottom:15px;">date_range</i>
            <input type="text" class="form-control floating-label" id="dtp_report_fromtodate" placeholder="Select Date Range:"/>
            </div>
        </div>
        <div class="col-md-8">
        <div class="col-md-1" style="padding-top:20px;">
            <input type="button" class="btn btn-success btn-round btn-fab btn-fab-mini material-icons" value="&#xe037;" id="btnReport_Generate"/>
         </div>
        <div class="col-md-3" id="divreportParameter">
            <div class="form-control-wrapper">
                <select class="form-control floating-label" id="ddlReports_Parameter" placeholder="Select">
                   <option Value="30">Wh-Imp</option>
                                <option Value="31">VAh-Imp</option>
                                <option Value="32">VArh I Imp.</option>
                                <option Value="33">VArh C Imp.</option>
                                <option Value="34">Wh Exp.</option>
                                <option Value="35">VAh Ex.</option>
                                <option Value="36">VArh I Exp.</option>
                                <option Value="37">VArh C Exp.</option>
                </select>
                </div>
            </div>
            <div class="col-md-3 hide" id="divreport_Minutewise">
            <div class="form-control-wrapper">
                <select class="form-control floating-label" id="ddlminutewiseType" placeholder="Select">
                    <option value="0">15-Minutes</option>
                    <option value="1">30-Minutes</option>
                    <option value="2">01-Hour</option>
                </select>
                </div>
            </div>

             <div class="col-md-3">
                <div class="form-control-wrapper">
                    <select class="form-control floating-label" id="ddltypeofchartreport" placeholder="Select">
                    <option Value="0">Line chart</option>
                    <option Value="1">Column Chart</option>
                    <option Value="2">Area Chart</option>
                </select>
                </div>
            </div>

        
                <div class="col-md-1" style="padding-top:20px;">
            <input type="button" class="btn btn-success btn-round btn-fab btn-fab-mini material-icons" value="&#xe3e0;" id="btnexcelexportreports" onclick="regularReport()"/>
                </div>

                 <div class="col-md-1 hide" id="shiftdivcontent" style="padding-top:20px;">
                    <input type="button" data-target="#modal_shifttime" data-toggle="modal" class="btn btn-success btn-round btn-fab btn-fab-mini material-icons" value="&#xe916;" id="btnShift_modal" />
                </div>

            <div id="ReportsName" class="dropdown hide" style="width:222px; float:right;">
                                    <button style="min-width:220px;"  id="btnreportsdropdownmenu" class="dropdown-toggle btn btn-primary btn-round btn-block" data-toggle="dropdown" href="#" aria-expanded="false">Select Report
                                        <b  class="caret"></b>
                                    <div class="ripple-container"></div></button>
                                    <ul id="uldropdownreports" class="dropdown-menu dropdown-menu-left" style="height:430px;">
                                     <li class="divider"></li>
                                    <!-- Logbook report control ends here -->    
                                    <!-- Energy report control starts here -->
                                    
                                        <li class="dropdown-header">Energy Reports</li>
                                         <li class="divider"></li>
                                        <li id="liEnergyReport_Daily">
                                            <a id="attrEnergyReport_Daily">Monthly- Day wise</a>
                                        </li>
                                        <li id="liEnergyReport_Monthly">
                                            <a id="attrEnergyReport_Monthly">Yearly-Month wise</a>
                                        </li>
                                        <li id="liEnergyReport_MinutesHourReport">
                                            <a id="attrEnergyReport_MinutesHourReport">15/30/60 Minutes</a>
                                        </li>
                                        <li id="liEnergyReport_Shift">
                                            <a id="attrEnergyReport_Shift">Shift</a>
                                        </li>
                                        <li id="liEnergyReport_Group">
                                            <a id="attrEnergyReport_Group">Group</a>
                                        </li>
                                       <%-- <li id="liEnergyReport_FeederComparision">
                                            <a id="attrEnergyReport_FeederComparision">Feeder Comparision</a>
                                        </li>--%>
                                        <li id="liEnergyReport_EBDG">
                                            <a id="attrEnergyReport_EBDG">EB/DG</a>
                                        </li>
                                   <%-- <li class="divider"></li>--%>
                                    <!-- Energy report control ends here -->  
                                    <!-- Analysis report control starts here -->
                                    
                                        <%--<li class="dropdown-header">Alarms</li>
                                         <li class="divider"></li>
                                        <li id="liAnalysisReport_Alarms">
                                            <a id="attrAnalysisReport_Alarms">Alarms</a>
                                        </li>--%>
                                    <!-- Analysis report control ends here -->  
                                    </ul>
                                </div>

        </div>
        <!-- shift time modal control starts here -->
        <div id="modal_shifttime" class="modal fade" role="dialog">
              <div class="modal-dialog modal-sm">
            
                <!-- Modal content starts here-->
                <div class="modal-content card">
                    <button type="button" class="close" style="font-size:22px; font-weight:700; position:absolute; top:-22px; right:-25px; 
                               background-color:#f00; color:#fff; border-radius:100%; height:24px; width:24px;" data-dismiss="modal">&times;</button>
                   <div class="card-header card-header-text" data-background-color="orange">
                                           <i class="material-icons">date_range</i>
                                       </div>
                                    <!-- modal body starts here -->
                                        <div class="modal-body card-content">
                                            <div class="row">
                                                <div class="col-md-6 text-center">
                                                    <select id="ddlshifttime_one" class="form-control floating-label" placeholder="Shift 1 From:">
                                                         <option value="1">00:00</option>
                                                         <option value="2">00:30</option>
                                                         <option value="3">01:00</option>
                                                         <option value="4">01:30</option>
                                                         <option value="5">02:00</option>
                                                         <option value="6">02:30</option>
                                                         <option value="7">03:00</option>
                                                         <option value="8">03:30</option>
                                                         <option value="9">04:00</option>
                                                         <option value="10">04:30</option>
                                                         <option value="11">05:00</option>
                                                         <option value="12">05:30</option>
                                                         <option value="13">06:00</option>
                                                         <option value="14">06:30</option>
                                                         <option value="15">07:00</option>
                                                         <option value="16">07:30</option>
                                                         <option value="17">08:00</option>
                                                         <option value="18">08:30</option>
                                                         <option value="19">09:00</option>
                                                         <option value="20">09:30</option>
                                                         <option value="21">10:00</option>
                                                         <option value="22">10:30</option>
                                                         <option value="23">11:00</option>
                                                         <option value="24">11:30</option>
                                                         <option value="25">12:00</option>
                                                         <option value="26">12:30</option>
                                                         <option value="27">13:00</option>
                                                         <option value="28">13:30</option>
                                                         <option value="29">14:00</option>
                                                         <option value="30">14:30</option>
                                                         <option value="31">15:00</option>
                                                         <option value="32">15:30</option>
                                                         <option value="33">16:00</option>
                                                         <option value="34">16:30</option>
                                                         <option value="35">17:00</option>
                                                         <option value="36">17:30</option>
                                                         <option value="37">18:00</option>
                                                         <option value="38">18:30</option>
                                                         <option value="39">19:00</option>
                                                         <option value="40">19:30</option>
                                                         <option value="41">20:00</option>
                                                         <option value="42">20:30</option>
                                                         <option value="43">21:00</option>
                                                         <option value="44">21:30</option>
                                                         <option value="45">22:00</option>
                                                         <option value="46">22:30</option>
                                                         <option value="47">23:00</option>
                                                         <option value="48">23:30</option>
                                                    </select>
                                                </div>
                                                <div class="col-md-6 text-center">
                                                    <select id="ddlshifttime_two" class="form-control floating-label" placeholder="Shift 1 To:">
                                                         <option value="1">00:00</option>
                                                         <option value="2">00:30</option>
                                                         <option value="3">01:00</option>
                                                         <option value="4">01:30</option>
                                                         <option value="5">02:00</option>
                                                         <option value="6">02:30</option>
                                                         <option value="7">03:00</option>
                                                         <option value="8">03:30</option>
                                                         <option value="9">04:00</option>
                                                         <option value="10">04:30</option>
                                                         <option value="11">05:00</option>
                                                         <option value="12">05:30</option>
                                                         <option value="13">06:00</option>
                                                         <option value="14">06:30</option>
                                                         <option value="15">07:00</option>
                                                         <option value="16">07:30</option>
                                                         <option value="17">08:00</option>
                                                         <option value="18">08:30</option>
                                                         <option value="19">09:00</option>
                                                         <option value="20">09:30</option>
                                                         <option value="21">10:00</option>
                                                         <option value="22">10:30</option>
                                                         <option value="23">11:00</option>
                                                         <option value="24">11:30</option>
                                                         <option value="25">12:00</option>
                                                         <option value="26">12:30</option>
                                                         <option value="27">13:00</option>
                                                         <option value="28">13:30</option>
                                                         <option value="29">14:00</option>
                                                         <option value="30">14:30</option>
                                                         <option value="31">15:00</option>
                                                         <option value="32">15:30</option>
                                                         <option value="33">16:00</option>
                                                         <option value="34">16:30</option>
                                                         <option value="35">17:00</option>
                                                         <option value="36">17:30</option>
                                                         <option value="37">18:00</option>
                                                         <option value="38">18:30</option>
                                                         <option value="39">19:00</option>
                                                         <option value="40">19:30</option>
                                                         <option value="41">20:00</option>
                                                         <option value="42">20:30</option>
                                                         <option value="43">21:00</option>
                                                         <option value="44">21:30</option>
                                                         <option value="45">22:00</option>
                                                         <option value="46">22:30</option>
                                                         <option value="47">23:00</option>
                                                         <option value="48">23:30</option>
                                                    </select>
                                                </div>
                                            </div>
                                             <div class="row">
                                                <div class="col-md-6 text-center">
                                                    <select id="ddlshifttime_three" class="form-control floating-label" disabled placeholder="Shift 2 From:">
                                                         <option value="1">00:00</option>
                                                         <option value="2">00:30</option>
                                                         <option value="3">01:00</option>
                                                         <option value="4">01:30</option>
                                                         <option value="5">02:00</option>
                                                         <option value="6">02:30</option>
                                                         <option value="7">03:00</option>
                                                         <option value="8">03:30</option>
                                                         <option value="9">04:00</option>
                                                         <option value="10">04:30</option>
                                                         <option value="11">05:00</option>
                                                         <option value="12">05:30</option>
                                                         <option value="13">06:00</option>
                                                         <option value="14">06:30</option>
                                                         <option value="15">07:00</option>
                                                         <option value="16">07:30</option>
                                                         <option value="17">08:00</option>
                                                         <option value="18">08:30</option>
                                                         <option value="19">09:00</option>
                                                         <option value="20">09:30</option>
                                                         <option value="21">10:00</option>
                                                         <option value="22">10:30</option>
                                                         <option value="23">11:00</option>
                                                         <option value="24">11:30</option>
                                                         <option value="25">12:00</option>
                                                         <option value="26">12:30</option>
                                                         <option value="27">13:00</option>
                                                         <option value="28">13:30</option>
                                                         <option value="29">14:00</option>
                                                         <option value="30">14:30</option>
                                                         <option value="31">15:00</option>
                                                         <option value="32">15:30</option>
                                                         <option value="33">16:00</option>
                                                         <option value="34">16:30</option>
                                                         <option value="35">17:00</option>
                                                         <option value="36">17:30</option>
                                                         <option value="37">18:00</option>
                                                         <option value="38">18:30</option>
                                                         <option value="39">19:00</option>
                                                         <option value="40">19:30</option>
                                                         <option value="41">20:00</option>
                                                         <option value="42">20:30</option>
                                                         <option value="43">21:00</option>
                                                         <option value="44">21:30</option>
                                                         <option value="45">22:00</option>
                                                         <option value="46">22:30</option>
                                                         <option value="47">23:00</option>
                                                         <option value="48">23:30</option>
                                                    </select>
                                                </div>
                                                <div class="col-md-6 text-center">
                                                    <select id="ddlshifttime_four" class="form-control floating-label" placeholder="Shift 2 To:">
                                                         <option value="1">00:00</option>
                                                         <option value="2">00:30</option>
                                                         <option value="3">01:00</option>
                                                         <option value="4">01:30</option>
                                                         <option value="5">02:00</option>
                                                         <option value="6">02:30</option>
                                                         <option value="7">03:00</option>
                                                         <option value="8">03:30</option>
                                                         <option value="9">04:00</option>
                                                         <option value="10">04:30</option>
                                                         <option value="11">05:00</option>
                                                         <option value="12">05:30</option>
                                                         <option value="13">06:00</option>
                                                         <option value="14">06:30</option>
                                                         <option value="15">07:00</option>
                                                         <option value="16">07:30</option>
                                                         <option value="17">08:00</option>
                                                         <option value="18">08:30</option>
                                                         <option value="19">09:00</option>
                                                         <option value="20">09:30</option>
                                                         <option value="21">10:00</option>
                                                         <option value="22">10:30</option>
                                                         <option value="23">11:00</option>
                                                         <option value="24">11:30</option>
                                                         <option value="25">12:00</option>
                                                         <option value="26">12:30</option>
                                                         <option value="27">13:00</option>
                                                         <option value="28">13:30</option>
                                                         <option value="29">14:00</option>
                                                         <option value="30">14:30</option>
                                                         <option value="31">15:00</option>
                                                         <option value="32">15:30</option>
                                                         <option value="33">16:00</option>
                                                         <option value="34">16:30</option>
                                                         <option value="35">17:00</option>
                                                         <option value="36">17:30</option>
                                                         <option value="37">18:00</option>
                                                         <option value="38">18:30</option>
                                                         <option value="39">19:00</option>
                                                         <option value="40">19:30</option>
                                                         <option value="41">20:00</option>
                                                         <option value="42">20:30</option>
                                                         <option value="43">21:00</option>
                                                         <option value="44">21:30</option>
                                                         <option value="45">22:00</option>
                                                         <option value="46">22:30</option>
                                                         <option value="47">23:00</option>
                                                         <option value="48">23:30</option>
                                                    </select>
                                                </div>
                                            </div>
                                             <div class="row">
                                                <div class="col-md-6 text-center">
                                                    <select id="ddlshifttime_five" class="form-control floating-label" disabled placeholder="Shift 3 From:">
                                                         <option value="1">00:00</option>
                                                         <option value="2">00:30</option>
                                                         <option value="3">01:00</option>
                                                         <option value="4">01:30</option>
                                                         <option value="5">02:00</option>
                                                         <option value="6">02:30</option>
                                                         <option value="7">03:00</option>
                                                         <option value="8">03:30</option>
                                                         <option value="9">04:00</option>
                                                         <option value="10">04:30</option>
                                                         <option value="11">05:00</option>
                                                         <option value="12">05:30</option>
                                                         <option value="13">06:00</option>
                                                         <option value="14">06:30</option>
                                                         <option value="15">07:00</option>
                                                         <option value="16">07:30</option>
                                                         <option value="17">08:00</option>
                                                         <option value="18">08:30</option>
                                                         <option value="19">09:00</option>
                                                         <option value="20">09:30</option>
                                                         <option value="21">10:00</option>
                                                         <option value="22">10:30</option>
                                                         <option value="23">11:00</option>
                                                         <option value="24">11:30</option>
                                                         <option value="25">12:00</option>
                                                         <option value="26">12:30</option>
                                                         <option value="27">13:00</option>
                                                         <option value="28">13:30</option>
                                                         <option value="29">14:00</option>
                                                         <option value="30">14:30</option>
                                                         <option value="31">15:00</option>
                                                         <option value="32">15:30</option>
                                                         <option value="33">16:00</option>
                                                         <option value="34">16:30</option>
                                                         <option value="35">17:00</option>
                                                         <option value="36">17:30</option>
                                                         <option value="37">18:00</option>
                                                         <option value="38">18:30</option>
                                                         <option value="39">19:00</option>
                                                         <option value="40">19:30</option>
                                                         <option value="41">20:00</option>
                                                         <option value="42">20:30</option>
                                                         <option value="43">21:00</option>
                                                         <option value="44">21:30</option>
                                                         <option value="45">22:00</option>
                                                         <option value="46">22:30</option>
                                                         <option value="47">23:00</option>
                                                         <option value="48">23:30</option>
                                                    </select>
                                                </div>
                                                <div class="col-md-6 text-center">
                                                    <select id="ddlshifttime_six" class="form-control floating-label" disabled placeholder="Shift 3 To:">
                                                         <option value="1">00:00</option>
                                                         <option value="2">00:30</option>
                                                         <option value="3">01:00</option>
                                                         <option value="4">01:30</option>
                                                         <option value="5">02:00</option>
                                                         <option value="6">02:30</option>
                                                         <option value="7">03:00</option>
                                                         <option value="8">03:30</option>
                                                         <option value="9">04:00</option>
                                                         <option value="10">04:30</option>
                                                         <option value="11">05:00</option>
                                                         <option value="12">05:30</option>
                                                         <option value="13">06:00</option>
                                                         <option value="14">06:30</option>
                                                         <option value="15">07:00</option>
                                                         <option value="16">07:30</option>
                                                         <option value="17">08:00</option>
                                                         <option value="18">08:30</option>
                                                         <option value="19">09:00</option>
                                                         <option value="20">09:30</option>
                                                         <option value="21">10:00</option>
                                                         <option value="22">10:30</option>
                                                         <option value="23">11:00</option>
                                                         <option value="24">11:30</option>
                                                         <option value="25">12:00</option>
                                                         <option value="26">12:30</option>
                                                         <option value="27">13:00</option>
                                                         <option value="28">13:30</option>
                                                         <option value="29">14:00</option>
                                                         <option value="30">14:30</option>
                                                         <option value="31">15:00</option>
                                                         <option value="32">15:30</option>
                                                         <option value="33">16:00</option>
                                                         <option value="34">16:30</option>
                                                         <option value="35">17:00</option>
                                                         <option value="36">17:30</option>
                                                         <option value="37">18:00</option>
                                                         <option value="38">18:30</option>
                                                         <option value="39">19:00</option>
                                                         <option value="40">19:30</option>
                                                         <option value="41">20:00</option>
                                                         <option value="42">20:30</option>
                                                         <option value="43">21:00</option>
                                                         <option value="44">21:30</option>
                                                         <option value="45">22:00</option>
                                                         <option value="46">22:30</option>
                                                         <option value="47">23:00</option>
                                                         <option value="48">23:30</option>
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                    <!--/. modal body ends here -->
                       <div class="footer text-right" style="padding:0 30px;">
                             <input id="btnSetShiftTime" type="button" class="btn btn-sm btn-raised btn-success" value="Set"/>
                       </div>
                   </div>
                <!--/. Modal content ends here-->
              </div>
            </div>
        <!--/. shift time modal control ends here -->
        </div>
     </div>
    </div>
    <!--/. Log Book hourly tab control ends here -->
    </div>
    </div>
    <div class="col-md-12" style="padding-top: 0; padding-bottom: 0; margin-top: 0; margin-bottom: 0;">
        <div class="card" style="margin:10px 0;">
            <div class="card-content" style="min-height: 62vh;">
                <ul class="nav nav-pills nav-pills-warning">
                    <li class="active"><a id="attrreportchart" data-toggle="tab" href="#ReportChart">Chart</a>
                    </li>
                    <li class=""><a id="attrreporttable" data-toggle="tab" href="#ReportTable">Table</a>
                    </li>
                </ul>
                <div class="tab-content">
                    <div class="tab-pane active" id="ReportChart">
                        <div class="row">
                            <div class="col-md-12">
                                <div id="chartreport" style="min-width: 100%; height: 52vh; margin: 0 auto;
                                    border-radius: 7px;">
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="tab-pane" id="ReportTable">
                    <div class="row">
                        <div class="content table-responsive">
                        <table class="table" id="tablereport">
                          </table>
                          </div>
                      </div>
                    </div>
                    <div class="tab-pane" id="Div6">
                        Minmax
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
        </section>
    </div>
    <!--/. div reports content ends here -->


     <!-- Alarms SMS/Reports content starts here -->
    <div id="MainSMSAlarms" class="tab-pane fade in">
        <section class="tab-pane" id="sectionAlarms" style="min-height:90vh; padding-top:70px;">
        <div class="row">
            <div class="col-md-12">
           
                <div class="card">
                    <div class="card-header card-header-icon" data-background-color="rose">
                        <i class="material-icons">assignment</i>                    
                    </div>
                                        
                    <div class="card-content">
                            <h4 class="card-title">Alarms</h4>
                        <div class="table-responsive">
                            <table id="table_alarmsSMS" class="table">
                            <thead>
                                <tr>
                                   <th class="hide">SMS ID</th>
                                   <th>SMS Name</th>
                                   <th>Description</th>
                                   <th>Last Sent Time</th>
                                   <th>Mobile Number</th>
                                   <th>Actions</th>
                                </tr>
                            </thead>
                            </table>
                        </div>
                    </div>
                </div>
                 <div style="position:absolute; right:40px; top:0;">
                         <button id="btnadd_smsalerts" type="button" class="btn btn-raised btn-round btn-info" data-toggle="modal" data-target="#SMSModal"><i class="material-icons" style="font-size:18px;">add</i> Add</button>
                    </div>
            </div>
           

            <!-- Modal -->
            <div id="SMSModal" class="modal fade" role="dialog">
              <div class="modal-dialog modal-lg">
            
                <!-- Modal content starts here-->
                <div class="modal-content card">
     <button type="button" class="close" style="font-size:22px; font-weight:700; position:absolute; top:-22px; right:-25px; 
                background-color:#f00; color:#fff; border-radius:100%; height:24px; width:24px;" data-dismiss="modal">&times;</button>
    <div class="card-header card-header-text" data-background-color="orange">
                            <i class="material-icons">email</i>
                        </div>
     <!-- modal body starts here -->
         <div class="modal-body card-content">
         
               <div style="padding:5px 30px;">
                <div class="row">
                    <div class="col-md-4 pull-left">
                      <div class="form-control-wrapper">
                        <select class="form-control floating-label" id="select_SMSAlarms" placeholder="Alarm Type:">
                                 <option value="1">Daily Consumption</option>
                                 <option value="2">Monthly Consumption</option>
                                 <option value="3">Realtime</option>
                        </select>
                      </div>
                    </div>
                    <div id="divSMS_MonthlyOne" class="col-md-3 pull-right" style="padding-right: 40px;">
                        <div class="form-control-wrapper">
                            <input type="text" id="dtpalarms_smsstartingat" class="form-control floating-label" placeholder="SMS Starting at:">
                        </div>
                    </div>
                     <div id="divSMS_MonthlyTwo" class="col-md-3 pull-right" style="padding-right: 40px;">
                        <div class="form-control-wrapper">
                            <input type="text" id="dtpalarms_datastartingat" class="form-control floating-label" placeholder="Data Starting at:">
                        </div>
                    </div>
                </div>

                <div class="row">
                <div class="col-md-2" style="padding-top:20px;">
                    <div class="checkbox form-horizontal-checkbox">
                                        <label>
                                            <input id="chkSMS_Enable" name="optionsCheckboxes" type="checkbox"><span class="checkbox-material"></span> SMS
                                        </label>
                                    </div>
                </div>
                <div class="col-md-10">
                    <div class="form-group label-floating is-empty">
                                <label class="control-label">Mobile Number(Seperated by Commas)</label>
                                <input id="txtSMS_mobilenumbers" class="form-control">
                            </div>
                </div>
                </div>


                <div class="row">
                <div class="col-md-2" style="padding-top:20px;">
                    <div class="checkbox form-horizontal-checkbox">
                                        <label>
                                            <input id="chkSMS_EmailEnable" name="optionsCheckboxes" type="checkbox"><span class="checkbox-material"></span> Email
                                        </label>
                                    </div>
                </div>
                <div class="col-md-10 pull-right">
                    <div class="form-group label-floating is-empty">
                                <label class="control-label">To (Seperated by Commas)</label>
                                <input id="txtSMS_tomailaddress" class="form-control" type="text">
                            </div>
                </div>
                
                <div class="col-md-10 pull-right">
                    <div class="form-group label-floating is-empty">
                      <label class="control-label">CC (Seperated by Commas)</label>
                                <input id="txtSMS_ccmailaddress" class="form-control" type="text">
                            </div>
                </div>
                </div>


                <div class="row hide" id="divSMS_realtimecontent">
                    <div class="col-md-4">
                      <div class="form-control-wrapper">
                        <select id="ddlSMS_FeederSelect" class="form-control floating-label" placeholder="Select Feeder:">
                        </select>
                      </div>
                    </div>
                    <div class="col-md-4">
                      <div class="form-control-wrapper">
                        <select id="ddlSMS_ParameterSelect" class="form-control floating-label" placeholder="Select Parameter:">
                         </select>
                      </div>
                    </div>

                    <div class="col-md-2">
                      <div class="form-control-wrapper">
                        <select class="form-control floating-label" id="ddlSMS_ParamConsumValue" placeholder="Type">
                                 <option selected="selected" value="greaterthan">></option>
                                 <option value="lessthan"><</option>
                        </select>
                      </div>
                    </div>
                    <div class="col-md-2">
                         <div class="form-group label-floating">
                                <label class="control-label">Value:</label>
                                <input id="txtSMS_ParamConsumText" value="100" class="form-control" type="number">
                            </div>
                    </div>
                </div>

                <!--- Hidden Variables of SMS alerts --->
                <div class="hide">
                
                </div>
                <!--- Hidden variables of SMS alerts --->
           </div>
      </div>
     <!--/. modal body ends here -->
        <div class="footer text-right" style="padding:0 30px;">
            <input id="btnSaveAlerts_EmailSMS" type="button" class="btn btn-raised btn-success" value="Save"/>
            <input type="button" class="btn btn-raised btn-danger" value="Cancel" data-dismiss="modal"/>
            <label id="lblSMSAlerts_SaveUpdate" class="hide">Insert</label>
            <input type="text" id="txt_SMSAlerts_smsid" value="" class="hide"/>
        </div>
    </div>
                <!--/. Modal content ends here-->
              </div>
            </div>
        </div>
        </section>
    </div>
    <!--/. Alarms SMS/Report content ends here -->
     </div>
    <!--/. div main content ends here -->
    </div>
   </div>
<!--/. application main content ends here -->
</form>
</app-dashboard>
            <!---->
            <div>
                <app-footer-cmp><footer class="footer">
    <div class="container-fluid">
      <p class="copyright pull-right" style="margin: 0; padding: 0; color:#00BCD4;">
                        ©
            2019
           
                        <a href="http://www.smartfi.com/" style="color:orangered;">Smartfi</a>. All rights reserved.
       
                    </p>
    </div>
</footer>
 <app-fixedplugin _nghost-c0="">
<div _ngcontent-c0="" class="fixed-plugin">
    <div _ngcontent-c0="" class="dropdown show-dropdown">
        <a _ngcontent-c0="" data-toggle="dropdown" href="#" aria-expanded="false">
            <i _ngcontent-c0="" class="fa fa-cog fa-2x"> </i>
        </a>
        <ul _ngcontent-c0="" class="dropdown-menu" style="height:440px; overflow:hidden;">
            <li _ngcontent-c0="" class="header-title"> Sidebar Filters</li>
            <li _ngcontent-c0="" class="adjustments-line">
                <a _ngcontent-c0="" class="switch-trigger active-color" href="javascript:void(0)">
                    <div _ngcontent-c0="" class="badge-colors text-center">
                        <span _ngcontent-c0="" class="badge filter badge-purple" data-color="purple"></span>
                        <span _ngcontent-c0="" class="badge filter badge-blue active" data-color="blue"></span>
                        <span _ngcontent-c0="" class="badge filter badge-green" data-color="green"></span>
                        <span _ngcontent-c0="" class="badge filter badge-orange" data-color="orange"></span>
                        <span _ngcontent-c0="" class="badge filter badge-red" data-color="red"></span>
                        <span _ngcontent-c0="" class="badge filter badge-white " data-color="white"></span>
                        <span _ngcontent-c0="" class="badge filter badge-rose" data-color="rose"></span>
                    </div>
                    <div _ngcontent-c0="" class="clearfix"></div>
                </a>
            </li>
            <li _ngcontent-c0="" class="header-title">Sidebar Background</li>
            <li _ngcontent-c0="" class="adjustments-line">
                <a _ngcontent-c0="" class="switch-trigger background-color" href="javascript:void(0)">
                    <div id="changesidebarbkg" _ngcontent-c0="" class="text-center">
                        <span _ngcontent-c0="" class="badge filter badge-white active" data-color="white"></span>
                        <span _ngcontent-c0="" class="badge filter badge-black" data-color="black"></span>
                        <span _ngcontent-c0="" class="badge filter badge-red " data-color="red"></span>
                    </div>
                    <div _ngcontent-c0="" class="clearfix"></div>
                <div class="ripple-container"></div></a>
            </li>
            <li _ngcontent-c0="" class="adjustments-line">
                <a _ngcontent-c0="" class="switch-trigger" href="javascript:void(0)">
                    <p _ngcontent-c0="">Sidebar Mini</p>
                    <div _ngcontent-c0="" class="togglebutton switch-sidebar-mini">
                        <label _ngcontent-c0="">
                            <input _ngcontent-c0="" unchecked="" type="checkbox">
                        </label>
                    </div>
                    <div _ngcontent-c0="" class="clearfix"></div>
                </a>
            </li>
            <li _ngcontent-c0="" class="adjustments-line">
                <a _ngcontent-c0="" class="switch-trigger" href="javascript:void(0)">
                    <p _ngcontent-c0="">Sidebar Image</p>
                    <div _ngcontent-c0="" class="togglebutton switch-sidebar-image">
                        <label _ngcontent-c0="">
                            <input _ngcontent-c0="" checked="" type="checkbox">
                        </label>
                    </div>
                    <div _ngcontent-c0="" class="clearfix"></div>
                </a>
            </li>
            <li _ngcontent-c0="" class="header-title">Images</li>
            <li _ngcontent-c0="" class="active">
                <a _ngcontent-c0="" class="img-holder switch-trigger" href="javascript:void(0)">
                    <img _ngcontent-c0="" alt="" src="img/sidebar/sidebar-1.jpg">
                </a>
            </li>
            <li _ngcontent-c0="">
                <a _ngcontent-c0="" class="img-holder switch-trigger" href="javascript:void(0)">
                    <img _ngcontent-c0="" alt="" src="img/sidebar/sidebar-2.jpg">
                </a>
            </li>
            <li _ngcontent-c0="">
                <a _ngcontent-c0="" class="img-holder switch-trigger" href="javascript:void(0)">
                    <img _ngcontent-c0="" alt="" src="img/sidebar/sidebar-3.jpg">
                </a>
            </li>
            <li _ngcontent-c0="">
                <a _ngcontent-c0="" class="img-holder switch-trigger" href="javascript:void(0)">
                    <img _ngcontent-c0="" alt="" src="img/sidebar/sidebar-4.jpg">
                </a>
            </li>
        </ul>
    </div>
</div>
</app-fixedplugin>
</app-footer-cmp>
            </div>
            <div class="ps-scrollbar-x-rail" style="left: 0px; bottom: 0px;">
                <div class="ps-scrollbar-x" tabindex="0" style="left: 0px; width: 0px;">
                </div>
            </div>
            <div class="ps-scrollbar-y-rail" style="top: 0px; height: 636px; right: 0px;">
                <div class="ps-scrollbar-y" tabindex="0" style="top: 0px; height: 291px;">
                </div>
            </div>
        </div>
    </div>
</body>
<script src="js/bootstrap/bootstrap.min.js" type="text/javascript"></script>
<script src="js/bootstrap/moment.min.js" type="text/javascript"></script>
<script src="js/bootstrap/daterangepicker.js" type="text/javascript"></script>
<script src="js/material/material.min.js" type="text/javascript"></script>
<script src="js/chartist/chartist.js" type="text/javascript"></script>
<script src="js/material/perfect-scrollbar.min.js" type="text/javascript"></script>
<script src="js/bootstrap/bootstrapnotify.js" type="text/javascript"></script>
<script src="js/material/material-dashboard.js" type="text/javascript"></script>
<script type="text/javascript">
    //------------local storage sidebarsettings ------//
    var activebadgecolor = localStorage.getItem('badgeactivecolor');
    var sidebarbkgcolor = localStorage.getItem('sidebarbackgroundcolor');
    var sidebarministatus = localStorage.getItem('sidebarmini');
    var enablesidebarimage = localStorage.getItem('enabledisablesidebarimage');
    var sidebarimgurl = localStorage.getItem('sidebarImageurl');

    if (activebadgecolor === null) {
        activebadgecolor = 'white';
        $('.sidebar').attr('data-active-color', activebadgecolor);
    }
    else if (activebadgecolor !== null) {
        $('.sidebar').attr('data-active-color', activebadgecolor);
    }

    if (sidebarbkgcolor === null) {
        sidebarbkgcolor = 'red';
        $('.sidebar').attr('data-background-color', sidebarbkgcolor);
    }
    else if (sidebarbkgcolor !== null) {
        $('.sidebar').attr('data-background-color', sidebarbkgcolor);
    }


    if (sidebarministatus == "sidebar-mini") {
        $('body').addClass('sidebar-mini');
        $('#minimizeSidebar').addClass('hide');
        $('#maximizeSidebar').removeClass('hide');
        $('.switch-sidebar-mini input').prop('checked', true);
        $('.fixed-header-column, .fixed-header').css('width', '86vw');
        $('.fixed-header-column > thead, .fixed-header > thead').css('width', '86vw');
        $('.fixed-header-column > tbody, .fixed-header > tbody').css('width', '86vw');
        $('.fixed-header-column-one').css('width', '86vw');
        $('.fixed-header-column-one > thead').css('width', '86vw');
        $('.fixed-header-column-one > tbody').css('width', '86vw');
    }
    else if (sidebarministatus == "sidebar-mini-notactive") {
        $('body').removeClass('sidebar-mini');
        $('#minimizeSidebar').removeClass('hide');
        $('#maximizeSidebar').addClass('hide');
        $('.switch-sidebar-mini input').prop('checked', false);
        $('.fixed-header-column, .fixed-header').css('width', '73vw');
        $('.fixed-header-column > thead, .fixed-header > thead').css('width', '73vw');
        $('.fixed-header-column > tbody, .fixed-header > tbody').css('width', '73vw');
        $('.fixed-header-column-one').css('width', '73vw');
        $('.fixed-header-column-one > thead').css('width', '73vw');
        $('.fixed-header-column-one > tbody').css('width', '73vw');
    }

    if (enablesidebarimage == "false") {
        //data-image="img/sidebar/sidebar-3.jpg"
        var removeimgurl = "";
        $('.sidebar').attr('data-image', removeimgurl);
        $('.sidebar-background').css('background-image', 'url(' + removeimgurl + ')');
    }
    else if (enablesidebarimage == "true") {

        if (sidebarimgurl === null) {
            sidebarimgurl = 'img/sidebar/sidebar-1.jpg';
            $('.sidebar').attr('data-image', sidebarimgurl);
            $('.sidebar-background').css('background-image', 'url(' + sidebarimgurl + ')');
        }
        else if (sidebarimgurl !== null) {
            $('.sidebar').attr('data-image', sidebarimgurl);
            $('.sidebar-background').css('background-image', 'url(' + sidebarimgurl + ')');
        }
    }
    //------------/. local storage sidebasettings-----//

    $('#minimizeSidebar').on('click', function (e) {
        $('body').addClass('sidebar-mini');
        $('#minimizeSidebar').addClass('hide');
        $('#maximizeSidebar').removeClass('hide');
        $('.switch-sidebar-mini input').prop('checked', true);
        $('.fixed-header-column, .fixed-header').css('width', '86vw');
        $('.fixed-header-column > thead, .fixed-header > thead').css('width', '86vw');
        $('.fixed-header-column > tbody, .fixed-header > tbody').css('width', '86vw');
        $('.fixed-header-column-one').css('width', '86vw');
        $('.fixed-header-column-one > thead').css('width', '86vw');
        $('.fixed-header-column-one > tbody').css('width', '86vw');
        var sidebarmini = 'sidebar-mini';
        localStorage.setItem('sidebarmini', sidebarmini);
        e.stopPropagation();
        //--charts reflow
        setInterval(function () {
            if ($('#MainDashboard').hasClass('active')) {
                $('#CEODashboard_ChartOne').highcharts().reflow();
                $('#CEODashboard_ChartTwo').highcharts().reflow();
                $('#CEODashboard_ChartThree').highcharts().reflow();
                $('#CEODashboard_ChartFour').highcharts().reflow();
                $('#CFODashboard_MainChart').highcharts().reflow();
                $('#CFODashboard_ChartOne').highcharts().reflow();
                $('#CFODashboard_ChartTwo').highcharts().reflow();
                $('#CFODashboard_ChartThree').highcharts().reflow();
                $('#divHoneycomb_Chart').highcharts().reflow();
            }
            else if ($('#MainHistorian').hasClass('active')) {
                $('#HistorianChartOne').highcharts().reflow();
            }
            else if ($('#MainReports').hasClass('active')) {
                $('#chartreport').highcharts().reflow();
            }
            else if ($('#analysiswindow_One').hasClass('active')) {
                $('#divChartAnalysis_SingleWindow').highcharts().reflow();
            }
            else if ($('#analysiswindow_Four').hasClass('active')) {
                $('#div_analysis_fourwindow_chartone').highcharts().reflow();
                $('#div_analysis_fourwindow_charttwo').highcharts().reflow();
                $('#div_analysis_fourwindow_chartthree').highcharts().reflow();
                $('#div_analysis_fourwindow_chartfour').highcharts().reflow();
            }
            else if ($('#analysiswindow_Eight').hasClass('active')) {
                $('#div_analysis_eightwindow_chartone').highcharts().reflow();
                $('#div_analysis_eightwindow_charttwo').highcharts().reflow();
                $('#div_analysis_eightwindow_chartthree').highcharts().reflow();
                $('#div_analysis_eightwindow_chartfour').highcharts().reflow();
                $('#div_analysis_eightwindow_chartfive').highcharts().reflow();
                $('#div_analysis_eightwindow_chartsix').highcharts().reflow();
                $('#div_analysis_eightwindow_chartseven').highcharts().reflow();
                $('#div_analysis_eightwindow_charteight').highcharts().reflow();
            }
        }, 700);
        //--/.charts reflow
    });
    $('#maximizeSidebar').on('click', function (e) {
        $('body').removeClass('sidebar-mini');
        $('#minimizeSidebar').removeClass('hide');
        $('#maximizeSidebar').addClass('hide');
        $('.switch-sidebar-mini input').prop('checked', false);
        $('.fixed-header-column, .fixed-header').css('width', '73vw');
        $('.fixed-header-column > thead, .fixed-header > thead').css('width', '73vw');
        $('.fixed-header-column > tbody, .fixed-header > tbody').css('width', '73vw');
        $('.fixed-header-column-one').css('width', '73vw');
        $('.fixed-header-column-one > thead').css('width', '73vw');
        $('.fixed-header-column-one > tbody').css('width', '73vw');
        var sidebarmini = 'sidebar-mini-notactive';
        localStorage.setItem('sidebarmini', sidebarmini);
        e.stopPropagation();
        //--charts reflow
        setInterval(function () {
            if ($('#MainDashboard').hasClass('active')) {
                $('#CEODashboard_ChartOne').highcharts().reflow();
                $('#CEODashboard_ChartTwo').highcharts().reflow();
                $('#CEODashboard_ChartThree').highcharts().reflow();
                $('#CEODashboard_ChartFour').highcharts().reflow();
                $('#CFODashboard_MainChart').highcharts().reflow();
                $('#CFODashboard_ChartOne').highcharts().reflow();
                $('#CFODashboard_ChartTwo').highcharts().reflow();
                $('#CFODashboard_ChartThree').highcharts().reflow();
                $('#divHoneycomb_Chart').highcharts().reflow();
            }
            else if ($('#MainHistorian').hasClass('active')) {
                $('#HistorianChartOne').highcharts().reflow();
            }
            else if ($('#MainReports').hasClass('active')) {
                $('#chartreport').highcharts().reflow();
            }
            else if ($('#analysiswindow_One').hasClass('active')) {
                $('#divChartAnalysis_SingleWindow').highcharts().reflow();
            }
            else if ($('#analysiswindow_Four').hasClass('active')) {
                $('#div_analysis_fourwindow_chartone').highcharts().reflow();
                $('#div_analysis_fourwindow_charttwo').highcharts().reflow();
                $('#div_analysis_fourwindow_chartthree').highcharts().reflow();
                $('#div_analysis_fourwindow_chartfour').highcharts().reflow();
            }
            else if ($('#analysiswindow_Eight').hasClass('active')) {
                $('#div_analysis_eightwindow_chartone').highcharts().reflow();
                $('#div_analysis_eightwindow_charttwo').highcharts().reflow();
                $('#div_analysis_eightwindow_chartthree').highcharts().reflow();
                $('#div_analysis_eightwindow_chartfour').highcharts().reflow();
                $('#div_analysis_eightwindow_chartfive').highcharts().reflow();
                $('#div_analysis_eightwindow_chartsix').highcharts().reflow();
                $('#div_analysis_eightwindow_chartseven').highcharts().reflow();
                $('#div_analysis_eightwindow_charteight').highcharts().reflow();
            }
        }, 700);
        //--/.charts reflow
    });

    $(document).ready(function () {
        $('.badge-colors span').click(function () {
            var activecolor = $(this).data('color');
            $('.badge-colors span').removeClass('active');
            $('.sidebar').attr('data-active-color', activecolor);
            localStorage.setItem('badgeactivecolor', activecolor);
        });

        $('#changesidebarbkg span').click(function () {
            var backgroundcolor = $(this).data('color');
            $('#changesidebarbkg span').removeClass('active');
            $('.sidebar').attr('data-background-color', backgroundcolor);
            localStorage.setItem('sidebarbackgroundcolor', backgroundcolor);
        });

        $('.switch-sidebar-mini input').click(function () {
            var ischecked = $(this).is(':checked');
            if (ischecked) {
                $('body').addClass('sidebar-mini');
                $('#minimizeSidebar').addClass('hide');
                $('#maximizeSidebar').removeClass('hide');
                $('.fixed-header-column, .fixed-header').css('width', '86vw');
                $('.fixed-header-column > thead, .fixed-header > thead').css('width', '86vw');
                $('.fixed-header-column > tbody, .fixed-header > tbody').css('width', '86vw');
                $('.fixed-header-column-one').css('width', '86vw');
                $('.fixed-header-column-one > thead').css('width', '86vw');
                $('.fixed-header-column-one > tbody').css('width', '86vw');
                var sidebarmini = 'sidebar-mini';
                localStorage.setItem('sidebarmini', sidebarmini);

                //--charts reflow
                setInterval(function () {
                    if ($('#MainDashboard').hasClass('active')) {
                        $('#CEODashboard_ChartOne').highcharts().reflow();
                        $('#CEODashboard_ChartTwo').highcharts().reflow();
                        $('#CEODashboard_ChartThree').highcharts().reflow();
                        $('#CEODashboard_ChartFour').highcharts().reflow();
                        $('#CFODashboard_MainChart').highcharts().reflow();
                        $('#CFODashboard_ChartOne').highcharts().reflow();
                        $('#CFODashboard_ChartTwo').highcharts().reflow();
                        $('#CFODashboard_ChartThree').highcharts().reflow();
                        $('#divHoneycomb_Chart').highcharts().reflow();
                    }
                    else if ($('#MainHistorian').hasClass('active')) {
                        $('#HistorianChartOne').highcharts().reflow();
                    }
                    else if ($('#MainReports').hasClass('active')) {
                        $('#chartreport').highcharts().reflow();
                    }
                    else if ($('#analysiswindow_One').hasClass('active')) {
                        $('#divChartAnalysis_SingleWindow').highcharts().reflow();
                    }
                    else if ($('#analysiswindow_Four').hasClass('active')) {
                        $('#div_analysis_fourwindow_chartone').highcharts().reflow();
                        $('#div_analysis_fourwindow_charttwo').highcharts().reflow();
                        $('#div_analysis_fourwindow_chartthree').highcharts().reflow();
                        $('#div_analysis_fourwindow_chartfour').highcharts().reflow();
                    }
                    else if ($('#analysiswindow_Eight').hasClass('active')) {
                        $('#div_analysis_eightwindow_chartone').highcharts().reflow();
                        $('#div_analysis_eightwindow_charttwo').highcharts().reflow();
                        $('#div_analysis_eightwindow_chartthree').highcharts().reflow();
                        $('#div_analysis_eightwindow_chartfour').highcharts().reflow();
                        $('#div_analysis_eightwindow_chartfive').highcharts().reflow();
                        $('#div_analysis_eightwindow_chartsix').highcharts().reflow();
                        $('#div_analysis_eightwindow_chartseven').highcharts().reflow();
                        $('#div_analysis_eightwindow_charteight').highcharts().reflow();
                    }
                }, 700);
                //--/.charts reflow

            }
            else if (!ischecked) {
                $('body').removeClass('sidebar-mini');
                $('#minimizeSidebar').removeClass('hide');
                $('#maximizeSidebar').addClass('hide');
                $('.fixed-header-column, .fixed-header').css('width', '73vw');
                $('.fixed-header-column > thead, .fixed-header > thead').css('width', '73vw');
                $('.fixed-header-column > tbody, .fixed-header > tbody').css('width', '73vw');
                $('.fixed-header-column-one').css('width', '73vw');
                $('.fixed-header-column-one > thead').css('width', '73vw');
                $('.fixed-header-column-one > tbody').css('width', '73vw');
                var sidebarmini = 'sidebar-mini-notactive';
                localStorage.setItem('sidebarmini', sidebarmini);

                //--charts reflow
                setInterval(function () {
                    if ($('#MainDashboard').hasClass('active')) {
                        $('#CEODashboard_ChartOne').highcharts().reflow();
                        $('#CEODashboard_ChartTwo').highcharts().reflow();
                        $('#CEODashboard_ChartThree').highcharts().reflow();
                        $('#CEODashboard_ChartFour').highcharts().reflow();
                        $('#CFODashboard_MainChart').highcharts().reflow();
                        $('#CFODashboard_ChartOne').highcharts().reflow();
                        $('#CFODashboard_ChartTwo').highcharts().reflow();
                        $('#CFODashboard_ChartThree').highcharts().reflow();
                        $('#divHoneycomb_Chart').highcharts().reflow();
                    }
                    else if ($('#MainHistorian').hasClass('active')) {
                        $('#HistorianChartOne').highcharts().reflow();
                    }
                    else if ($('#MainReports').hasClass('active')) {
                        $('#chartreport').highcharts().reflow();
                    }
                    else if ($('#analysiswindow_One').hasClass('active')) {
                        $('#divChartAnalysis_SingleWindow').highcharts().reflow();
                    }
                    else if ($('#analysiswindow_Four').hasClass('active')) {
                        $('#div_analysis_fourwindow_chartone').highcharts().reflow();
                        $('#div_analysis_fourwindow_charttwo').highcharts().reflow();
                        $('#div_analysis_fourwindow_chartthree').highcharts().reflow();
                        $('#div_analysis_fourwindow_chartfour').highcharts().reflow();
                    }
                    else if ($('#analysiswindow_Eight').hasClass('active')) {
                        $('#div_analysis_eightwindow_chartone').highcharts().reflow();
                        $('#div_analysis_eightwindow_charttwo').highcharts().reflow();
                        $('#div_analysis_eightwindow_chartthree').highcharts().reflow();
                        $('#div_analysis_eightwindow_chartfour').highcharts().reflow();
                        $('#div_analysis_eightwindow_chartfive').highcharts().reflow();
                        $('#div_analysis_eightwindow_chartsix').highcharts().reflow();
                        $('#div_analysis_eightwindow_chartseven').highcharts().reflow();
                        $('#div_analysis_eightwindow_charteight').highcharts().reflow();
                    }
                }, 700);
                //--/.charts reflow
            }
        });


        $('.switch-sidebar-image input').click(function () {
            var ischecked = $(this).is(':checked');
            // var imgurl = $('.sidebar').data('image');
            var imgurl = localStorage.getItem('sidebarImageurl');
            localStorage.setItem('enabledisablesidebarimage', ischecked);
            console.log(imgurl);
            var removeimgurl = '';
            if (!ischecked) {
                //data-image="img/sidebar/sidebar-3.jpg"
                $('.sidebar').attr('data-image', removeimgurl);
                $('.sidebar-background').css('background-image', 'url(' + removeimgurl + ')');
            }
            else if (ischecked) {
                if (imgurl === null) {
                    imgurl = 'img/sidebar/sidebar-1.jpg';
                    $('.sidebar').attr('data-image', imgurl);
                    $('.sidebar-background').css('background-image', 'url(' + imgurl + ')');
                }
                else if (imgurl !== null) {
                    $('.sidebar').attr('data-image', imgurl);
                    $('.sidebar-background').css('background-image', 'url(' + imgurl + ')');
                }
            }
        });

        $('.img-holder').click(function () {
            var sourceimg = $("img", $(this)).attr("src");
            var removeimgurl = '';
            $('.sidebar').attr('data-image', removeimgurl);
            $('.sidebar-background').css('background-image', 'url(' + removeimgurl + ')');
            $('.sidebar').attr('data-image', sourceimg);
            $('.sidebar-background').css('background-image', 'url(' + sourceimg + ')');
            localStorage.setItem('sidebarImageurl', sourceimg);
        });
    });

    $(function () {

        $('.nav li').click(function () {
            $(this).addClass('active').siblings().removeClass('active');
        });
    })

    $(document).ready(function () {

        $("#attr_ceodashboard").click(function () {
            $('#hdn_selected_tab').val("attr_ceodashboard");
            $('#ddldashboard_feders').removeClass('hide');
        });
        $("#attr_cfodashboard").click(function () {
            $('#hdn_selected_tab').val("attr_cfodashboard");
            $('#ddldashboard_feders').removeClass('hide');
        });
        $("#attr_forecast").click(function () {
            $('#hdn_selected_tab').val("attr_forecast");
            $('#ddldashboard_feders').addClass('hide');
        });
        $("#attr_aerialmap").click(function () {
            $('#hdn_selected_tab').val("attr_aerialmap");
            $('#ddldashboard_feders').removeClass('hide');
        });
        $("#attr_distributionloss").click(function () {
            $('#hdn_selected_tab').val("attr_distributionloss");
            $('#ddldashboard_feders').addClass('hide');
        });
        $("#attr_realtime_matrix").click(function () {
            $('#hdn_selected_tab').val("attr_realtime_matrix");
            $('#ddldashboard_feders').addClass('hide');
        });
        $("#attr_realtime_scadalive").click(function () {
            $('#hdn_selected_tab').val("attr_realtime_scadalive");
            $('#ddldashboard_feders').removeClass('hide');

            ensmart_scadalive_matrix();
        });
        $("#attr_realtime_lcdview").click(function () {
            $('#hdn_selected_tab').val("attr_realtime_lcdview");
            $('#ddldashboard_feders').addClass('hide');
        });

        $("#attrCustomerProfile").click(function () {
            $('#MainDashboard').removeClass('active');
            $('#MainRealtime').removeClass('active');
            $('#MainHistorian').removeClass('active');
            $('#MainSMSAlarms').removeClass('active');
            $('#divCustomerProfile').addClass('active');
            $('#MainReports').removeClass('active');
            $('#MainAnalysisWindow').removeClass('active');
            $('#MainAnalysis_Hookview').removeClass('active');
            $('#attrDashboard, #attrRealtime').addClass('collapsed');
            $('#liDashboard, #liRealtime').removeClass('in');
            $('#liDashboard .nav li, #liRealtime .nav li').siblings().removeClass('active');
            $('#para_header').text('Customer Profile');
            $('.ps-scrollbar-y-rail').css('top', '60px');
            $('.ps-scrollbar-y-rail > ps-scrollbar-y').css('top', '6px');
            $('#ReportsName').addClass('hide');
            $('#ddldashboard_feders').addClass('hide');
            $('#div_param_feeder').addClass('hide');
            document.querySelector('.main-panel').scrollTop = 0;
        });

        $("#attrProfileclick").click(function () {
            $('#MainDashboard').removeClass('active');
            $('#MainRealtime').removeClass('active');
            $('#MainHistorian').removeClass('active');
            $('#MainSMSAlarms').removeClass('active');
            $('#divCustomerProfile').addClass('active');
            $('#MainReports').removeClass('active');
            $('#MainAnalysisWindow').removeClass('active');
            $('#MainAnalysis_Hookview').removeClass('active');
            $('#attrDashboard, #attrRealtime').addClass('collapsed');
            $('#liDashboard, #liRealtime').removeClass('in');
            $('#liDashboard .nav li, #liRealtime .nav li').siblings().removeClass('active');
            $('#para_header').text('Customer Profile');
            $('.ps-scrollbar-y-rail').css('top', '60px');
            $('.ps-scrollbar-y-rail > ps-scrollbar-y').css('top', '6px');
            $('#ReportsName').addClass('hide');
            $('#ddldashboard_feders').addClass('hide');
            $('#div_param_feeder').addClass('hide');
            document.querySelector('.main-panel').scrollTop = 0;
        });

        $("#attrDashboard").click(function () {
            $('#divCustomerProfile').removeClass('active');
            $('#MainRealtime').removeClass('active');
            $('#MainDashboard').addClass('active');
            $('#MainReports').removeClass('active');
            $('#MainHistorian').removeClass('active');
            $('#MainSMSAlarms').removeClass('active');
            $('#MainAnalysisWindow').removeClass('active');
            $('#MainAnalysis_Hookview').removeClass('active');
            $('#liRealtime .nav li').siblings().removeClass('active');
            $('#liRealtime').removeClass('in');
            $('#attrRealtime').addClass('collapsed');
            $('#para_header').text('Dashboard');
            $('.ps-scrollbar-y-rail').css('top', "0px");
            $('#ReportsName').addClass('hide');
            $('#ddldashboard_feders').removeClass('hide');
            $('#div_param_feeder').addClass('hide');
            document.querySelector('.main-panel').scrollTop = 0;
        });
        $("#attrRealtime").click(function () {
            $('#divCustomerProfile').removeClass('active');
            $('#MainDashboard').removeClass('active');
            $('#MainHistorian').removeClass('active');
            $('#MainReports').removeClass('active');
            $('#MainRealtime').addClass('active');
            $('#attrDashboard').addClass('collapsed');
            $('#MainSMSAlarms').removeClass('active');
            $('#MainAnalysisWindow').removeClass('active');
            $('#MainAnalysis_Hookview').removeClass('active');
            $('#liDashboard').removeClass('in');
            $('#liDashboard .nav li').siblings().removeClass('active');
            $('#para_header').text('Realtime');
            $('.ps-scrollbar-y-rail').css('top', "0px");
            $('#ReportsName').addClass('hide');
            $('#ddldashboard_feders').addClass('hide');
            $('#div_param_feeder').addClass('hide');
            ensmart_realtimematrix();
            ensmart_scadalive_matrix();
            drawensmart_lcd_realtime();

            $('#hdn_selected_tab').val("attrRealtime");
            document.querySelector('.main-panel').scrollTop = 0;
            setInterval(function () {
                if ($('body').hasClass('sidebar-mini')) {
                    $('.fixed-header-column, .fixed-header').css('width', '86vw');
                    $('.fixed-header-column > thead, .fixed-header > thead').css('width', '86vw');
                    $('.fixed-header-column > tbody, .fixed-header > tbody').css('width', '86vw');
                }
                else {
                    $('.fixed-header-column, .fixed-header').css('width', '73vw');
                    $('.fixed-header-column > thead, .fixed-header > thead').css('width', '73vw');
                    $('.fixed-header-column > tbody, .fixed-header > tbody').css('width', '73vw');
                }
            }, 700);
        }); //attrHistorian
        $("#attrHistorian").click(function () {
            $('#divCustomerProfile').removeClass('active');
            $('#MainDashboard').removeClass('active');
            $('#MainRealtime').removeClass('active');
            $('#MainReports').removeClass('active');
            $('#MainHistorian').addClass('active');
            $('#MainSMSAlarms').removeClass('active');
            $('#MainAnalysisWindow').removeClass('active');
            $('#MainAnalysis_Hookview').removeClass('active');
            $('#attrDashboard, #attrRealtime').addClass('collapsed');
            $('#liDashboard, #liRealtime').removeClass('in');
            $('#liDashboard .nav li, #liRealtime .nav li').siblings().removeClass('active');
            $('#para_header').text('Historian');
            $('.ps-scrollbar-y-rail').css('top', '60px');
            $('.ps-scrollbar-y-rail > ps-scrollbar-y').css('top', '6px');
            $('#ReportsName').addClass('hide');
            $('#ddldashboard_feders').addClass('hide');
            $('#div_param_feeder').removeClass('hide');
            $('#ddlhistorianparams').parent('span').removeClass('hide');
            document.querySelector('.main-panel').scrollTop = 0;
            setInterval(function () {
                if ($('body').hasClass('sidebar-mini')) {
                    $('.fixed-header-column, .fixed-header').css('width', '86vw');
                    $('.fixed-header-column > thead, .fixed-header > thead').css('width', '86vw');
                    $('.fixed-header-column > tbody, .fixed-header > tbody').css('width', '86vw');
                    $('.fixed-header-column-one').css('width', '86vw');
                    $('.fixed-header-column-one > thead').css('width', '86vw');
                    $('.fixed-header-column-one > tbody').css('width', '86vw');
                }
                else {
                    $('.fixed-header-column, .fixed-header').css('width', '73vw');
                    $('.fixed-header-column > thead, .fixed-header > thead').css('width', '73vw');
                    $('.fixed-header-column > tbody, .fixed-header > tbody').css('width', '73vw');
                    $('.fixed-header-column-one').css('width', '73vw');
                    $('.fixed-header-column-one > thead').css('width', '73vw');
                    $('.fixed-header-column-one > tbody').css('width', '73vw');
                }
            }, 700);
        });
        $("#attrReports").click(function () {
            $('#divCustomerProfile').removeClass('active');
            $('#MainDashboard').removeClass('active');
            $('#MainRealtime').removeClass('active');
            $('#MainHistorian').removeClass('active');
            $('#MainReports').addClass('active');
            $('#MainSMSAlarms').removeClass('active');
            $('#MainAnalysisWindow').removeClass('active');
            $('#MainAnalysis_Hookview').removeClass('active');
            $('#attrDashboard, #attrRealtime').addClass('collapsed');
            $('#liDashboard, #liRealtime').removeClass('in');
            $('#liDashboard .nav li, #liRealtime .nav li').siblings().removeClass('active');
            $('#para_header').text('Reports');
            $('.ps-scrollbar-y-rail').css('top', '60px');
            $('.ps-scrollbar-y-rail > ps-scrollbar-y').css('top', '6px');
            $('#ReportsName').removeClass('hide');
            $('#ddldashboard_feders').addClass('hide');
            $('#div_param_feeder').removeClass('hide');
            $('#ddlhistorianparams').parent('span').addClass('hide');
            document.querySelector('.main-panel').scrollTop = 0;


            setInterval(function () {
                if ($('body').hasClass('sidebar-mini')) {
                    $('.fixed-header-column, .fixed-header').css('width', '86vw');
                    $('.fixed-header-column > thead, .fixed-header > thead').css('width', '86vw');
                    $('.fixed-header-column > tbody, .fixed-header > tbody').css('width', '86vw');
                    $('.fixed-header-column-one').css('width', '86vw');
                    $('.fixed-header-column-one > thead').css('width', '86vw');
                    $('.fixed-header-column-one > tbody').css('width', '86vw');
                }
                else {
                    $('.fixed-header-column, .fixed-header').css('width', '73vw');
                    $('.fixed-header-column > thead, .fixed-header > thead').css('width', '73vw');
                    $('.fixed-header-column > tbody, .fixed-header > tbody').css('width', '73vw');
                    $('.fixed-header-column-one').css('width', '73vw');
                    $('.fixed-header-column-one > thead').css('width', '73vw');
                    $('.fixed-header-column-one > tbody').css('width', '73vw');
                }
            }, 700);
        });

        $("#attrAlarms").click(function () {
            $('#divCustomerProfile').removeClass('active');
            $('#MainDashboard').removeClass('active');
            $('#MainRealtime').removeClass('active');
            $('#MainHistorian').removeClass('active');
            $('#MainSMSAlarms').addClass('active');
            $('#MainReports').removeClass('active');
            $('#MainAnalysisWindow').removeClass('active');
            $('#MainAnalysis_Hookview').removeClass('active');
            $('#attrDashboard, #attrRealtime').addClass('collapsed');
            $('#liDashboard, #liRealtime').removeClass('in');
            $('#liDashboard .nav li, #liRealtime .nav li').siblings().removeClass('active');
            $('#para_header').text('Alarms');
            $('.ps-scrollbar-y-rail').css('top', '60px');
            $('.ps-scrollbar-y-rail > ps-scrollbar-y').css('top', '6px');
            $('#ReportsName').addClass('hide');
            $('#ddldashboard_feders').addClass('hide');
            $('#div_param_feeder').addClass('hide');
            document.querySelector('.main-panel').scrollTop = 0;
        });

        $("#attrAnalysis").click(function () {
            $('#divCustomerProfile').removeClass('active');
            $('#MainDashboard').removeClass('active');
            $('#MainRealtime').removeClass('active');
            $('#MainHistorian').removeClass('active');
            $('#MainSMSAlarms').removeClass('active');
            $('#MainReports').removeClass('active');
            $('#MainAnalysisWindow').addClass('active');
            $('#MainAnalysis_Hookview').removeClass('active');
            $('#attrDashboard, #attrRealtime').addClass('collapsed');
            $('#liDashboard, #liRealtime').removeClass('in');
            $('#liDashboard .nav li, #liRealtime .nav li').siblings().removeClass('active');
            $('#para_header').text('Analysis');
            $('.ps-scrollbar-y-rail').css('top', '60px');
            $('.ps-scrollbar-y-rail > ps-scrollbar-y').css('top', '6px');
            $('#ReportsName').addClass('hide');
            $('#ddldashboard_feders').addClass('hide');
            $('#div_param_feeder').addClass('hide');
            document.querySelector('.main-panel').scrollTop = 0;
        });

        $("#attr_analysis_Window").click(function () {
            $('#divCustomerProfile').removeClass('active');
            $('#MainDashboard').removeClass('active');
            $('#MainRealtime').removeClass('active');
            $('#MainHistorian').removeClass('active');
            $('#MainSMSAlarms').removeClass('active');
            $('#MainReports').removeClass('active');
            $('#attrDashboard, #attrRealtime').addClass('collapsed');
            $('#liDashboard, #liRealtime').removeClass('in');
            $('#liDashboard .nav li, #liRealtime .nav li').siblings().removeClass('active');
            $('#para_header').text('Analysis');
            $('.ps-scrollbar-y-rail').css('top', '60px');
            $('.ps-scrollbar-y-rail > ps-scrollbar-y').css('top', '6px');
            $('#ReportsName').addClass('hide');
            $('#ddldashboard_feders').addClass('hide');
            $('#div_param_feeder').removeClass('hide');

            $('#MainAnalysisWindow').addClass('active');
            $('#MainAnalysis_Hookview').removeClass('active');
            $('#li_analysis1').addClass('active').siblings().removeClass('active');
            document.querySelector('.main-panel').scrollTop = 0;
        });

        $("#attr_analysis_Hookview").click(function () {
            $('#divCustomerProfile').removeClass('active');
            $('#MainDashboard').removeClass('active');
            $('#MainRealtime').removeClass('active');
            $('#MainHistorian').removeClass('active');
            $('#MainSMSAlarms').removeClass('active');
            $('#MainReports').removeClass('active');
            $('#attrDashboard, #attrRealtime').addClass('collapsed');
            $('#liDashboard, #liRealtime').removeClass('in');
            $('#liDashboard .nav li, #liRealtime .nav li').siblings().removeClass('active');
            $('#para_header').text('Analysis');
            $('.ps-scrollbar-y-rail').css('top', '60px');
            $('.ps-scrollbar-y-rail > ps-scrollbar-y').css('top', '6px');
            $('#ReportsName').addClass('hide');
            $('#ddldashboard_feders').removeClass('hide');
            $('#div_param_feeder').addClass('hide');

            $('#MainAnalysisWindow').removeClass('active');
            $('#MainAnalysis_Hookview').addClass('active');
            $('#li_analysis2').addClass('active').siblings().removeClass('active');
            document.querySelector('.main-panel').scrollTop = 0;
            $('#hdn_selected_tab').val("attr_analysis_Hookview");


        });

        //-- historian tab click event starts here --//
        $('#historiantab1').click(function () {
            $('#historianChart').addClass('active');
            $('#historianTable').removeClass('active');
            $('#historianMinmax').removeClass('active');
            $('#hdn_selected_tab').val("historianChart");
        });

        $('#historiantab2').click(function () {
            $('#historianChart').removeClass('active');
            $('#historianTable').addClass('active');
            $('#historianMinmax').removeClass('active');
            $('#hdn_selected_tab').val("historianTable");
        });

        $('#historiantab3').click(function () {
            $('#historianChart').removeClass('active');
            $('#historianTable').removeClass('active');
            $('#historianMinmax').addClass('active');
            $('#hdn_selected_tab').val("historianMinmax");
        });
        //-- historian tab click event ends here --//

        //-- analysis tab click event starts here --//
        $('#attrAnalysis_OneWindow').click(function () {
            $('#analysiswindow_One').addClass('active');
            $('#analysiswindow_Four').removeClass('active');
            $('#analysiswindow_Eight').removeClass('active');
        });

        $('#attrAnalysis_FourWindow').click(function () {
            $('#analysiswindow_One').removeClass('active');
            $('#analysiswindow_Four').addClass('active');
            $('#analysiswindow_Eight').removeClass('active');
        });

        $('#attrAnalysis_EightWindow').click(function () {
            $('#analysiswindow_One').removeClass('active');
            $('#analysiswindow_Four').removeClass('active');
            $('#analysiswindow_Eight').addClass('active');
        });
        //-- analysis tab click event ends here --//

        //-- Reports dropdown menu starts here --//
        $('#attrreportchart').click(function () {
            $('#ReportChart').addClass('active');
            $('#ReportTable').removeClass('active');
            //$('#attrreportchart').parent('li').addClass('active');
        });
        $('#attrreporttable').click(function () {
            $('#ReportChart').removeClass('active');
            $('#ReportTable').addClass('active');
            //$('#attrreportchart').parent('li').addClass('active');
        });

        //-------------
        $('#uldropdownreports.dropdown-menu a').click(function () {
            $('#btnreportsdropdownmenu').text($(this).text());
            $(this).addClass('active').siblings().removeClass('active');
        });
        $('#uldropdownreports li a').click(function () {
            $('#uldropdownreports li').addClass('active').siblings().removeClass('active');
            //var target = $('#uldropdownreports li a').attr('href');
            $('#hdn_selected_tab').val($(this).attr('id'));
        });
        //--------dropdown click event ----//
        $('#attrLogReportHourly').click(function () {
            $('#uldropdownreports #liLogReportHourly').addClass('active').siblings().removeClass('active');
            $('#divreportParameter').removeClass('hide');
            $('#divreport_Minutewise').addClass('hide');
            $('#ddlhistorianparams').parent('span').removeClass('hide');
            $('#hdn_selected_tab').val($(this).attr('id'));
            $('#shiftdivcontent').addClass('hide');
        });

        $('#attrLogReportMinutewiseParam').click(function () {
            $('#uldropdownreports #liLogReportMinutewiseParam').addClass('active').siblings().removeClass('active');
            $('#divreport_Minutewise').addClass('hide');
            $('#divreportParameter').addClass('hide');
            $('#ddlhistorianparams').parent('span').removeClass('hide');
            $('#hdn_selected_tab').val($(this).attr('id'));
            $('#shiftdivcontent').addClass('hide');
        });

        $('#attrLogReportMinutewiseFeeder').click(function () {
            $('#uldropdownreports #liLogReportMinutewiseFeeder').addClass('active').siblings().removeClass('active');
            $('#divreport_Minutewise').addClass('hide');
            $('#divreportParameter').addClass('hide');
            $('#ddlhistorianparams').parent('span').removeClass('hide');
            $('#hdn_selected_tab').val($(this).attr('id'));
            $('#shiftdivcontent').addClass('hide');
        });

        $('#attrEnergyReport_Daily').click(function () {
            $('#uldropdownreports #liEnergyReport_Daily').addClass('active').siblings().removeClass('active');
            $('#divreport_Minutewise').addClass('hide');
            $('#ddlhistorianparams').parent('span').addClass('hide');
            $('#divreportParameter').removeClass('hide');
            $('#hdn_selected_tab').val($(this).attr('id'));
            $('#shiftdivcontent').addClass('hide');
        });

        $('#attrEnergyReport_Monthly').click(function () {
            $('#uldropdownreports #liEnergyReport_Monthly').addClass('active').siblings().removeClass('active');
            $('#divreport_Minutewise').addClass('hide');
            $('#ddlhistorianparams').parent('span').addClass('hide');
            $('#divreportParameter').removeClass('hide');
            $('#hdn_selected_tab').val($(this).attr('id'));
            $('#shiftdivcontent').addClass('hide');
        });

        $('#attrEnergyReport_MinutesHourReport').click(function () {
            $('#uldropdownreports #liEnergyReport_MinutesHourReport').addClass('active').siblings().removeClass('active');
            $('#divreport_Minutewise').removeClass('hide');
            $('#divreportParameter').removeClass('hide');
            $('#ddlhistorianparams').parent('span').addClass('hide');
            $('#hdn_selected_tab').val($(this).attr('id'));
            $('#shiftdivcontent').addClass('hide');
        });

        $('#attrEnergyReport_Shift').click(function () {
            $('#uldropdownreports #liEnergyReport_Shift').addClass('active').siblings().removeClass('active');
            $('#divreport_Minutewise').addClass('hide');
            $('#divreportParameter').removeClass('hide');
            $('#ddlhistorianparams').parent('span').addClass('hide');
            $('#hdn_selected_tab').val($(this).attr('id'));
            $('#shiftdivcontent').removeClass('hide');
        });

        $('#attrEnergyReport_Group').click(function () {
            $('#uldropdownreports #liEnergyReport_Group').addClass('active').siblings().removeClass('active');
            $('#divreport_Minutewise').addClass('hide');
            $('#ddlhistorianparams').parent('span').addClass('hide');
            $('#divreportParameter').removeClass('hide');
            $('#hdn_selected_tab').val($(this).attr('id'));
            $('#shiftdivcontent').addClass('hide');
        });

        $('#attrEnergyReport_FeederComparision').click(function () {
            $('#uldropdownreports #liEnergyReport_FeederComparision').addClass('active').siblings().removeClass('active');
            $('#divreport_Minutewise').addClass('hide');
            $('#divreportParameter').removeClass('hide');
            $('#ddlhistorianparams').parent('span').addClass('hide');
            $('#hdn_selected_tab').val($(this).attr('id'));
            $('#shiftdivcontent').addClass('hide');
        });

        $('#attrEnergyReport_EBDG').click(function () {
            $('#uldropdownreports #liEnergyReport_EBDG').addClass('active').siblings().removeClass('active');
            $('#divreport_Minutewise').addClass('hide');
            $('#divreportParameter').removeClass('hide');
            $('#ddlhistorianparams').parent('span').addClass('hide');
            $('#hdn_selected_tab').val($(this).attr('id'));
            $('#shiftdivcontent').addClass('hide');
        });

        $('#attrAnalysisReport_Alarms').click(function () {
            $('#uldropdownreports #liAnalysisReport_Alarms').addClass('active').siblings().removeClass('active');
            $('#divreport_Minutewise').addClass('hide');
            $('#ddlhistorianparams').parent('span').addClass('hide');
            $('#divreportParameter').addClass('hide');
            $('#hdn_selected_tab').val($(this).attr('id'));
            $('#shiftdivcontent').addClass('hide');

        });
        //--------dropdown click event ----//
        //--/. Reports dropdown menu ends here --//
        //---- Import/Export toggle button starts here ---//
        $('#chkimportexport').click(function () {
            var ischecked = $(this).is(':checked');
            if (ischecked) {
                $('#lblimportexportbutton').text('Consumption');
                $('.importdiv').removeClass('hide');
                $('.exportdiv').addClass('hide');
            }
            else if (!ischecked) {
                $('#lblimportexportbutton').text('Generation');
                $('.importdiv').addClass('hide');
                $('.exportdiv').removeClass('hide');
            }
        });
        //---- /. Import/Export toggle button ends here ---//
    });
</script>
<!-- Onscroll function starts here -->
<script type="text/javascript">

    //-- Dashboard starts --//
    $('#MainDashboard').on('wheel', function () {
        var windscroll = $(window).scrollTop();
        //alert(windscroll);
        $('section').each(function () {
            var sectionid = $(this).attr('id');
            if ($(this).offset().top + $(this).height() > windscroll) {

                if (sectionid == "smartdivMonitorBoard") {
                    $('#lidb1').addClass('active');
                    $('#lidb2, #lidb3, #lidb4, #lidb5').removeClass('active');
                    $('#ddldashboard_feders').removeClass('hide');
                    $('#hdn_selected_tab').val("attr_ceodashboard");
                }
                else if (sectionid == "smartdivAnalyzeBoard") {
                    $('#lidb2').addClass('active');
                    $('#lidb1, #lidb3, #lidb4, #lidb5').removeClass('active');
                    $('#ddldashboard_feders').removeClass('hide');
                    $('#hdn_selected_tab').val("attr_cfodashboard");
                }
                else if (sectionid == "divForecast") {
                    $('#lidb3').addClass('active');
                    $('#lidb2, #lidb1, #lidb4, #lidb5').removeClass('active');
                    $('#ddldashboard_feders').addClass('hide');
                    $('#hdn_selected_tab').val("attr_cfodashboard");
                }
                else if (sectionid == "divAerialMap") {
                    $('#lidb4').addClass('active');
                    $('#lidb2, #lidb3, #lidb1, #lidb5').removeClass('active');
                    $('#ddldashboard_feders').removeClass('hide');
                }
                else if (sectionid == "divHoneycombDistributionLoss") {
                    $('#lidb5').addClass('active');
                    $('#lidb2, #lidb3, #lidb1, #lidb4').removeClass('active');
                    $('#ddldashboard_feders').removeClass('hide');


                }

                return false;
            }
        });
    });
    //-- Dashboard ends --//
    //------------ Realtime starts----------------//
    $('#MainRealtime').on('wheel', function () {
        var windscroll = $(window).scrollTop();
        //alert(windscroll);
        $('section').each(function () {
            var sectionid = $(this).attr('id');
            if ($(this).offset().top + $(this).height() > windscroll) {

                if (sectionid == "divMatrix") {
                    $('#lirealtime1').addClass('active');
                    $('#lirealtime2, #lirealtime3, #lirealtime4').removeClass('active');
                    $('#ddldashboard_feders').addClass('hide');
                    ensmart_realtimematrix();
                }
                else if (sectionid == "divScadaLive") {
                    $('#lirealtime2').addClass('active');
                    $('#lirealtime1, #lirealtime3, #lirealtime4').removeClass('active');
                    $('#ddldashboard_feders').removeClass('hide');

                    ensmart_scadalive_matrix();
                }
                else if (sectionid == "divLCD") {
                    $('#lirealtime3').addClass('active');
                    $('#lirealtime2, #lirealtime1, #lirealtime4').removeClass('active');
                    $('#ddldashboard_feders').addClass('hide');
                    drawensmart_lcd_realtime();
                }
                else if (sectionid == "divAlarmsMinmax") {
                    $('#lirealtime4').addClass('active');
                    $('#lirealtime2, #lirealtime1, #lirealtime3').removeClass('active');
                    $('#ddldashboard_feders').addClass('hide');
                }
                $('#hdn_selected_tab').val(sectionid);
                return false;
            }
        });
    });
    //------------ Realtime ends----------------//
    //-------------------------------------------------------------------------//

    document.onkeydown = checkKey;
    function checkKey(e) {
        e = e || window.event;
        var windscroll = $(window).scrollTop();
        //--- Up arrow starts--//
        if (e.keyCode == '38') {
            $('section').each(function () {
                var sectionid = $(this).attr('id');
                if ($(this).offset().top + $(this).height() > windscroll) {

                    if (sectionid == "smartdivMonitorBoard") {
                        $('#lidb1').addClass('active');
                        $('#lidb2, #lidb3, #lidb4, #lidb5').removeClass('active');
                        $('#ddldashboard_feders').removeClass('hide');
                    }
                    else if (sectionid == "smartdivAnalyzeBoard") {
                        $('#lidb2').addClass('active');
                        $('#lidb1, #lidb3, #lidb4, #lidb5').removeClass('active');
                        $('#ddldashboard_feders').removeClass('hide');
                    }
                    else if (sectionid == "divForecast") {
                        $('#lidb3').addClass('active');
                        $('#lidb2, #lidb1, #lidb4, #lidb5').removeClass('active');
                        $('#ddldashboard_feders').addClass('hide');
                    }
                    else if (sectionid == "divAerialMap") {
                        $('#lidb4').addClass('active');
                        $('#lidb2, #lidb3, #lidb1, #lidb5').removeClass('active');
                        $('#ddldashboard_feders').removeClass('hide');
                    }
                    else if (sectionid == "divHoneycombDistributionLoss") {
                        $('#lidb5').addClass('active');
                        $('#lidb2, #lidb3, #lidb1, #lidb4').removeClass('active');
                        $('#ddldashboard_feders').removeClass('hide');

                    }
                    else if (sectionid == "divMatrix") {
                        $('#lirealtime1').addClass('active');
                        $('#lirealtime2, #lirealtime3, #lirealtime4').removeClass('active');
                        $('#ddldashboard_feders').addClass('hide');
                    }
                    else if (sectionid == "divScadaLive") {
                        $('#lirealtime2').addClass('active');
                        $('#lirealtime1, #lirealtime3, #lirealtime4').removeClass('active');
                        $('#ddldashboard_feders').removeClass('hide');
                    }
                    else if (sectionid == "divLCD") {
                        $('#lirealtime3').addClass('active');
                        $('#lirealtime2, #lirealtime1, #lirealtime4').removeClass('active');
                        $('#ddldashboard_feders').addClass('hide');
                    }
                    else if (sectionid == "divAlarmsMinmax") {
                        $('#lirealtime4').addClass('active');
                        $('#lirealtime2, #lirealtime1, #lirealtime3').removeClass('active');
                        $('#ddldashboard_feders').addClass('hide');
                    }
                    $('#hdn_selected_tab').val(sectionid);
                    return false;
                }
            });
        }
        //---/. Up arrow ends--//
        //-- Down arrow starts --//
        else if (e.keyCode == '40') {
            $('section').each(function () {
                var sectionid = $(this).attr('id');
                if ($(this).offset().top + $(this).height() > windscroll) {

                    if (sectionid == "smartdivMonitorBoard") {
                        $('#lidb1').addClass('active');
                        $('#lidb2, #lidb3, #lidb4, #lidb5').removeClass('active');
                        $('#ddldashboard_feders').removeClass('hide');
                    }
                    else if (sectionid == "smartdivAnalyzeBoard") {
                        $('#lidb2').addClass('active');
                        $('#lidb1, #lidb3, #lidb4, #lidb5').removeClass('active');
                        $('#ddldashboard_feders').removeClass('hide');
                    }
                    else if (sectionid == "divForecast") {
                        $('#lidb3').addClass('active');
                        $('#lidb2, #lidb1, #lidb4, #lidb5').removeClass('active');
                        $('#ddldashboard_feders').addClass('hide');
                    }
                    else if (sectionid == "divAerialMap") {
                        $('#lidb4').addClass('active');
                        $('#lidb2, #lidb3, #lidb1, #lidb5').removeClass('active');
                        $('#ddldashboard_feders').removeClass('hide');
                    }
                    else if (sectionid == "divHoneycombDistributionLoss") {
                        $('#lidb5').addClass('active');
                        $('#lidb2, #lidb3, #lidb1, #lidb4').removeClass('active');
                        $('#ddldashboard_feders').removeClass('hide');
                    }
                    else if (sectionid == "divMatrix") {
                        $('#lirealtime1').addClass('active');
                        $('#lirealtime2, #lirealtime3, #lirealtime4').removeClass('active');
                        $('#ddldashboard_feders').addClass('hide');
                    }
                    else if (sectionid == "divScadaLive") {
                        $('#lirealtime2').addClass('active');
                        $('#lirealtime1, #lirealtime3, #lirealtime4').removeClass('active');
                        $('#ddldashboard_feders').removeClass('hide');
                    }
                    else if (sectionid == "divLCD") {
                        $('#lirealtime3').addClass('active');
                        $('#lirealtime2, #lirealtime1, #lirealtime4').removeClass('active');
                        $('#ddldashboard_feders').addClass('hide');
                    }
                    else if (sectionid == "divAlarmsMinmax") {
                        $('#lirealtime4').addClass('active');
                        $('#lirealtime2, #lirealtime1, #lirealtime3').removeClass('active');
                        $('#ddldashboard_feders').addClass('hide');
                    }
                    $('#hdn_selected_tab').val(sectionid);
                    return false;
                }
            });
        }
        //--/. Down arrow ends --//
    }
    //-------------------------------------------------------------------------//
</script>
<!-- Onscroll function starts here -->
<!--- Date time picker starts here -->
<script type="text/javascript">
    $(document).ready(function () {
        $('#historian_fromdate').bootstrapMaterialDatePicker
            ({
                format: 'DD/MM/YYYY HH:mm'
            });
        $('#historian_todate').bootstrapMaterialDatePicker
            ({
                //format: 'dddd DD MMMM YYYY - HH:mm'
                format: 'DD/MM/YYYY HH:mm'
            });

        $('#dtpfrom_logbook_hourly').bootstrapMaterialDatePicker
            ({
                format: 'DD/MM/YYYY HH:mm'
            });
        $('#dtpto_logbook_hourly').bootstrapMaterialDatePicker
            ({
                //format: 'dddd DD MMMM YYYY - HH:mm'
                format: 'DD/MM/YYYY HH:mm'
            });

        //        $('#dtpalarms_datastartingat').bootstrapMaterialDatePicker
        //			({
        //			    format: 'HH:mm',
        //			    date: false
        //			});

        //        $('#dtpalarms_smsstartingat').bootstrapMaterialDatePicker
        //			({
        //			    format: 'HH:mm',
        //			    date: false
        //			});
        $('#dtpalarms_datastartingat').timepicker({
            showMeridian: false,
            defaultTime: '00:00',
            minuteStep: 30
        });
        $('#dtpalarms_smsstartingat').timepicker({
            showMeridian: false,
            defaultTime: '23:00',
            minuteStep: 30
        });

        $('#txtCustProf_BillingStartingTime').timepicker({
            showMeridian: false,
            defaultTime: '23:00',
            minuteStep: 30
        });
        //$.material.init()
    });
</script>
<script type="text/javascript">
    $('#focus_dtp_historian').click(function () {
        $('#dtp_historian').trigger('focus');
    });
    $('#focus_dtp_reports').click(function () {
        $('#dtp_report_fromtodate').trigger('focus');
    });
    $('#focus_dtp_analysiswindowone').click(function () {
        $('#dtp_report_analysiswindowone').trigger('focus');
    });
    $('#focus_dtp_analysiswindowfour').click(function () {
        $('#dtp_report_analysiswindowfour').trigger('focus');
    });
    $('#focus_dtp_analysiswindoweight').click(function () {
        $('#dtp_report_analysiswindoweight').trigger('focus');
    });
</script>
<script type="text/javascript">
    $(document).ready(function () {
        $('.configurator input, .configurator select').change(function () {
            updateConfig();
        });
        updateConfig();
        function updateConfig() {
            var options = {};
            options.timePicker = true;
            options.timePicker24Hour = true;
            options.ranges = {
                'Today': [moment().startOf('days'), moment().endOf('days')],
                'Yesterday': [moment().subtract(1, 'days').startOf('days'), moment().subtract(1, 'days').endOf('days')],
                'Last 7 Days': [moment().subtract(6, 'days').startOf('days'), moment().endOf('days')],
                'Last 30 Days': [moment().subtract(29, 'days').startOf('days'), moment().endOf('days')],
                'This Month': [moment().startOf('month'), moment().endOf('month')],
                'Last Month': [moment().subtract(1, 'month').startOf('month'), moment().subtract(1, 'month').endOf('month')]
            };

            options.locale = {
                format: 'DD/MM/YYYY HH:mm',
                separator: ' - ',
                applyLabel: 'Apply',
                cancelLabel: 'Cancel',
                fromLabel: 'From',
                toLabel: 'To',
                customRangeLabel: 'Custom',
                daysOfWeek: ['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa'],
                monthNames: ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'],
                firstDay: 1
            };
            //$('#dtp_historian').val("$('#demo').daterangepicker(" + JSON.stringify(options, null, ' ') + ", function(start, end, label) {\n \");\n});");
            $('#dtp_historian').daterangepicker(options, function (start, end, label) { });
            $('#dtp_report_fromtodate').daterangepicker(options, function (start, end, label) { });
            $('#dtp_report_analysiswindowone').daterangepicker(options, function (start, end, label) { });
            $('#dtp_report_analysiswindowfour').daterangepicker(options, function (start, end, label) { });
            $('#dtp_report_analysiswindoweight').daterangepicker(options, function (start, end, label) { });
        }

    });
</script>
<!--/. Date time picker ends here -->
<!-- multiselect starts here -->
<script type="text/javascript">
    $(function () {
        $('#ddlhistorianfeeders').multiselect({
            includeSelectAllOption: true
        });
        $('#ddlhistorianparams').multiselect({
            includeSelectAllOption: true
        });
    });
</script>
<!--/. multiselect ends here -->
<!-- SMS script starts here -->
<script type="text/javascript">
    $(document).ready(function () {
        $('#select_SMSAlarms').change(function () {
            var selectedvalue = $(this).val();
            if (selectedvalue == 1 || selectedvalue == 2) {
                $('#divSMS_realtimecontent').addClass('hide');
                $('#divSMS_MonthlyOne').removeClass('hide');
                $('#divSMS_MonthlyTwo').removeClass('hide');
            }
            else if (selectedvalue == 3) {
                $('#divSMS_realtimecontent').removeClass('hide');
                $('#divSMS_MonthlyOne').addClass('hide');
                $('#divSMS_MonthlyTwo').addClass('hide');
            }
        });

        $('#ddlhistorianparamvsfeeder').change(function () {
            var selectedvalue = $(this).val();
            if (selectedvalue == 0) {
                $('#lblHistoryNote').text("Note: Parameter's Should not be greater than 20 and Meter's is one");
            }
            else if (selectedvalue == 1) {
                $('#lblHistoryNote').text("Note: Meter's Should not be greater than 20 and Parameter's is one");
            }


        });
    });
</script>
<!-- SMS script ends here -->
<!-- Analysis Four window script starts here -->
<script type="text/javascript">
    $(document).ready(function () {
        $('#ddlFeedervsParam_FourWindow').change(function () {
            var selectedvalue = $(this).val();
            if (selectedvalue == 1) {
                $('.analysis-four-window-parameter, .analysis-four-window-feeder-A').addClass('hide');
                $('.analysis-four-window-feeder, .analysis-four-window-parameter-A').removeClass('hide');
            }
            else if (selectedvalue == 2) {
                $('.analysis-four-window-parameter, .analysis-four-window-feeder-A').removeClass('hide');
                $('.analysis-four-window-feeder, .analysis-four-window-parameter-A').addClass('hide');
            }
        });

        $('#ddlFeedervsParam_EightWindow').change(function () {
            var selectedvalue = $(this).val();
            if (selectedvalue == 1) {
                $('.analysis-eight-window-parameter, .analysis-eight-window-feeder-A').addClass('hide');
                $('.analysis-eight-window-feeder, .analysis-eight-window-parameter-A').removeClass('hide');
            }
            else if (selectedvalue == 2) {
                $('.analysis-eight-window-parameter, .analysis-eight-window-feeder-A').removeClass('hide');
                $('.analysis-eight-window-feeder, .analysis-eight-window-parameter-A').addClass('hide');
            }
        });
    });
</script>
<!--/. Analysis Four window script ends here -->
<!--- Mobile number and email --->
<script type="text/javascript">
    document.querySelector('#txtSMS_mobilenumbers').oninput = checkKey;
    function checkKey() {
        var clean = this.value.replace(/[^0-9,]/g, "");
        if (clean !== this.value) this.value = clean;
    }
</script>
<script type="text/javascript">
    function validateEmail(email) {
        var re = /^([\w-]+(?:\.[\w-]+)*)@((?:[\w-]+\.)*\w[\w-]{0,66})\.([a-z]{2,6}(?:\.[a-z]{2})?)$/i;
        return re.test(email);
    }
    (function ($) {
        $.fn.multipleInput = function () {
            return this.each(function () {
                // list of email addresses as unordered list
                $list = $('<ul id="ul_multipleemail"/>');
                // input
                var $input = $('<input type="email" id="email_search" class="email_search multiemail"/>').keyup(function (event) {
                    if (event.which == 13 || event.which == 32 || event.which == 188) {
                        if (event.which == 188) {
                            var val = $(this).val().slice(0, -1); // remove space/comma from value
                        }
                        else {
                            var val = $(this).val(); // key press is space or comma                        
                        }
                        if (validateEmail(val)) {
                            // append to list of emails with remove button
                            $list.append($('<li class="multipleInput-email"><span>' + val + '</span></li>')
                                .append($('<a href="#" class="multipleInput-close" title="Remove"><i class="fa fa-times"></i></a>')
                                    .click(function (e) {
                                        $(this).parent().remove();
                                        e.preventDefault();
                                    })
                                )
                            );
                            $(this).attr('placeholder', '');
                            // empty input
                            $(this).val('');
                        }
                        else {
                            swal({
                                title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Please enter valid email id</b>',
                                //text: 'Hi',
                                type: 'error',
                                allowOutsideClick: true,
                                html: true
                            });
                        }
                    }
                });
                // container div
                var $container = $('<div class="multipleInput-container" />').click(function () {
                    $input.focus();
                });
                // insert elements into DOM
                $container.append($list).append($input).insertAfter($(this));
                return $(this).hide();
            });
        };
    })(jQuery);
    //$('#.txtSMS_tomailaddress').multipleInput();
</script>
<!---/.Mobile Number and email --->
<!-- Distribution loss values script starts here -->
<script type="text/javascript">
    $(document).ready(
        function () {
            $("#ddldistrubutionloss_multifeeder").select2();
        });
</script>
<!--/. Distribution loss values script ends here -->

<!-- shift time script starts here -->
<script type="text/javascript">
    $(document).ready(function () {
        $('#ddlshifttime_one').change(function () {
            $('#ddlshifttime_six').val($(this).val());
        });
        $('#ddlshifttime_two').change(function () {
            $('#ddlshifttime_three').val($(this).val());
        });
        $('#ddlshifttime_four').change(function () {
            $('#ddlshifttime_five').val($(this).val());
        });
    });
</script>
<!--/. shift time script ends here -->

<!-- Alarms/minmax script starts here -->
<script type="text/javascript">
    $(document).ready(function () {
        $('#notification_minmax').click(function () {
            $('#MainDashboard').removeClass('active');
            $('#MainHistorian').removeClass('active');
            $('#MainReports').removeClass('active');
            $('#MainRealtime').addClass('active');
            $('#attrDashboard').addClass('collapsed');
            $('#MainSMSAlarms').removeClass('active');
            $('#MainAnalysisWindow').removeClass('active');
            $('#liDashboard').removeClass('in');
            $('#liDashboard .nav li').siblings().removeClass('active');
            $('#para_header').text('Realtime');
            $('.ps-scrollbar-y-rail').css('top', "0px");
            $('#ReportsName').addClass('hide');
            $('#ddldashboard_feders').addClass('hide');
            $('#div_param_feeder').addClass('hide');
            ensmart_realtimematrix();
            ensmart_scadalive_matrix();
            drawensmart_lcd_realtime();

            $('#hdn_selected_tab').val("attrRealtime");
            $('#attrRealtime').removeClass('collapsed');
            $('#liRealtime').addClass('in');
            $('#liRealtime .nav li').siblings().removeClass('active');
            $('#lirealtime4').addClass('active');
            //console.log(location.href);
            // var local = location.href + 'bdivAlarmsMinmax';
            // console.log(local);
            // window.location = local;
            $('#notification_minmax span').addClass('hide');
        });

    });
</script>
<!--/. Alarms/minmax script ends here -->
<!-- read image url script starts here -->
<script type="text/javascript">
    function readURL(input) {
        if (input.files && input.files[0]) {
            var reader = new FileReader();

            reader.onload = function (e) {
                $('#wizardPicturePreview').attr('src', e.target.result);
            }

            reader.readAsDataURL(input.files[0]);
        }
    }

    $("#wizard_picture").change(function () {
        readURL(this);
    });


    //--------img to binary data
    function encodeImageFileAsURL(cb) {
        return function () {
            var file = this.files[0];
            var reader = new FileReader();
            reader.onloadend = function () {
                cb(reader.result);
            }
            reader.readAsDataURL(file);
        }
    }

    $('#wizard_picture').change(encodeImageFileAsURL(function (base64Img) {
        // console.log(base64Img);
        $('#txt_img_binarydata').val(base64Img);
        $('#img_customerprofile_sidebanner').attr('src', base64Img);
        //console.log($('#txt_img_binarydata').val());
    }));

    var CustomerProfileData = [];
    CustomerProfileData[0] = $('#hdnCustomerID').val();
    var jsonData = JSON.stringify({ CustomerProfileData: CustomerProfileData });
    $('#loadingmsg, #loadingover').removeClass('hide');
    //---------ajax 
    $.ajax({
        type: "POST",
        contentType: "application/json; charset=utf-8",
        url: "WebFCMAPI/Smartloadinginfo.asmx/Select_CustomerData",
        data: jsonData,
        dataType: "json",
        success: function (result) {
            data = result.d;
            $('#img_customerprofile_sidebanner').attr('src', data[0].userimage);

            $('#span_customerprofile_username').text(data[0].username);
            var yourImg = document.getElementById('imglivepathCust');
            document.getElementById('imglivepathCust').src = "img/CustomerLogo/CustomerLogo/Customer" + $('#hdnCustomerID').val() + ".png";
            if ($('#hdnCustomerID').val() == 3) {
                if (yourImg && yourImg.style) {
                    yourImg.style.height = '62px';
                    yourImg.style.width = '400px';
                }
            }

        }
    });
    //---------ajax


    //--------/.img to binary data

    //-------password validate
    $(document).ready(function () {
        $("#txtchangepwd_newpassword").on("focusout", function (e) {
            if ($(this).val() != $("#txtchangepwd_confirmpassword").val()) {
                $("#txtchangepwd_confirmpassword").removeClass("valid").addClass("invalid");
            } else {
                $("#txtchangepwd_confirmpassword").removeClass("invalid").addClass("valid");
            }
        });

        $("#txtchangepwd_confirmpassword").on("keyup", function (e) {
            if ($("#txtchangepwd_newpassword").val() != $(this).val()) {
                $('#span_pwdverify').removeClass("hide");
                $('#btnChangePassword').attr('disabled', true);
            } else {
                $('#btnChangePassword').attr('disabled', false);
                $('#span_pwdverify').addClass("hide");
            }
        });
    });
    //-------password validate

</script>
<!--/. read image url script ends here -->
<!--tooltip datetime and cost -->
<script type ="text/javascript">
    $(document).ready(function () {
        $("#lbl_todayconsumption_from").text(moment().startOf('days').format('DD-MM-YYYY HH:mm'));
        $("#lbl_todayconsumption_to").text(moment().startOf().format('DD-MM-YYYY HH:mm'));
        $("#lbl_todaygeneration_from").html(moment().startOf('days').format('DD-MM-YYYY HH:mm'));
        $("#lbl_todaygeneration_to").html(moment().startOf().format('DD-MM-YYYY HH:mm'));

    });
</script>
<!--tooltip datetime and cost -->
<!-- calendar view button click starts here -->
<script type="text/javascript">
    function hookview_month() {
        var month = $('#lbl_cal_monthname').text();
        var enddate = $('#lbl_cal_monthname_endday').text();
        var current_month = moment().startOf('month').format('MMMM YYYY');
        var splitdate = [];
        splitdate = month.split('/');
        var mon_val = splitdate[1] - 1;
        var monthName = ["January", "Febraury", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"];
        var weekdays = ["Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"];
        $('#lbl_cal_monthname_two').text(monthName[mon_val] + ' ' + splitdate[0]);
        if ($('#lbl_cal_monthname_two').text() == current_month) {
            $('#btn_calview_nextmonth').attr('disabled', true);
        }
        else {
            $('#btn_calview_nextmonth').attr('disabled', false);
        }
        function daysInMonth(month, year) { return new Date(year, month, 0).getDate(); }
        var numberofdays = daysInMonth(splitdate[1], splitdate[0]);
        $('#txtnumberofdays').val(numberofdays);
        if (numberofdays == 30) {
            $('#div_cal_five').removeClass('hide');
            $('#div_cal_five > div:nth-child(3) > label, #div_cal_five > div:nth-child(3) > div').addClass('hide');
            $('#div_cal_five > div:nth-child(1) > label, #div_cal_five > div:nth-child(1) > div, #div_cal_five > div:nth-child(2) > label, #div_cal_five > div:nth-child(2) > div').removeClass('hide');
        }
        else if (numberofdays == 29) {
            $('#div_cal_five').removeClass('hide');
            $('#div_cal_five > div:nth-child(3) > label, #div_cal_five > div:nth-child(3) > div, #div_cal_five > div:nth-child(2) > label, #div_cal_five > div:nth-child(2) > div').addClass('hide');
            $('#div_cal_five > div:nth-child(1) > label, #div_cal_five > div:nth-child(1) > div').removeClass('hide');
        }
        else if (numberofdays == 28) {
            $('#div_cal_five > div:nth-child(1) > label, #div_cal_five > div:nth-child(1) > div, #div_cal_five > div:nth-child(2) > label, #div_cal_five > div:nth-child(2) > div, #div_cal_five > div:nth-child(3) > label, #div_cal_five > div:nth-child(3) > div').addClass('hide');
            $('#div_cal_five').addClass('hide');
        }
        else {
            $('#div_cal_five').removeClass('hide');
            $('#div_cal_five > div:nth-child(1) > label, #div_cal_five > div:nth-child(1) > div, #div_cal_five > div:nth-child(2) > label, #div_cal_five > div:nth-child(2) > div, #div_cal_five > div:nth-child(3) > label, #div_cal_five > div:nth-child(3) > div').removeClass('hide');
        }
        //-----days in week
        var day = new Date(splitdate[0] + "-" + splitdate[1] + "-01").getDay();
        if (day == 0) {
            $('#cal_weekday_one').text(weekdays[0]); $('#cal_weekday_two').text(weekdays[1]); $('#cal_weekday_three').text(weekdays[2]); $('#cal_weekday_four').text(weekdays[3]); $('#cal_weekday_five').text(weekdays[4]); $('#cal_weekday_six').text(weekdays[5]); $('#cal_weekday_seven').text(weekdays[6]);
            $('#div_week_days > div:nth-child(1), #div_cal_one > div:nth-child(1), #div_cal_two > div:nth-child(1),#div_cal_three > div:nth-child(1), #div_cal_four > div:nth-child(1), #div_cal_five > div:nth-child(1)').addClass('week-first-day').siblings().removeClass('week-first-day');
        }
        else if (day == 1) {
            $('#cal_weekday_one').text(weekdays[1]); $('#cal_weekday_two').text(weekdays[2]); $('#cal_weekday_three').text(weekdays[3]); $('#cal_weekday_four').text(weekdays[4]); $('#cal_weekday_five').text(weekdays[5]); $('#cal_weekday_six').text(weekdays[6]); $('#cal_weekday_seven').text(weekdays[0]);
            $('#div_week_days > div:nth-child(7), #div_cal_one > div:nth-child(7), #div_cal_two > div:nth-child(7),#div_cal_three > div:nth-child(7), #div_cal_four > div:nth-child(7), #div_cal_five > div:nth-child(7)').addClass('week-first-day').siblings().removeClass('week-first-day');
        }
        else if (day == 2) {
            $('#cal_weekday_one').text(weekdays[2]); $('#cal_weekday_two').text(weekdays[3]); $('#cal_weekday_three').text(weekdays[4]); $('#cal_weekday_four').text(weekdays[5]); $('#cal_weekday_five').text(weekdays[6]); $('#cal_weekday_six').text(weekdays[0]); $('#cal_weekday_seven').text(weekdays[1]);
            $('#div_week_days > div:nth-child(6), #div_cal_one > div:nth-child(6), #div_cal_two > div:nth-child(6),#div_cal_three > div:nth-child(6), #div_cal_four > div:nth-child(6), #div_cal_five > div:nth-child(6)').addClass('week-first-day').siblings().removeClass('week-first-day');
        }
        else if (day == 3) {
            $('#cal_weekday_one').text(weekdays[3]); $('#cal_weekday_two').text(weekdays[4]); $('#cal_weekday_three').text(weekdays[5]); $('#cal_weekday_four').text(weekdays[6]); $('#cal_weekday_five').text(weekdays[0]); $('#cal_weekday_six').text(weekdays[1]); $('#cal_weekday_seven').text(weekdays[2]);
            $('#div_week_days > div:nth-child(5), #div_cal_one > div:nth-child(5), #div_cal_two > div:nth-child(5),#div_cal_three > div:nth-child(5), #div_cal_four > div:nth-child(5), #div_cal_five > div:nth-child(5)').addClass('week-first-day').siblings().removeClass('week-first-day');
        }
        else if (day == 4) {
            $('#cal_weekday_one').text(weekdays[4]); $('#cal_weekday_two').text(weekdays[5]); $('#cal_weekday_three').text(weekdays[6]); $('#cal_weekday_four').text(weekdays[0]); $('#cal_weekday_five').text(weekdays[1]); $('#cal_weekday_six').text(weekdays[2]); $('#cal_weekday_seven').text(weekdays[3]);
            $('#div_week_days > div:nth-child(4), #div_cal_one > div:nth-child(4), #div_cal_two > div:nth-child(4),#div_cal_three > div:nth-child(4), #div_cal_four > div:nth-child(4), #div_cal_five > div:nth-child(4)').addClass('week-first-day').siblings().removeClass('week-first-day');
        }
        else if (day == 5) {
            $('#cal_weekday_one').text(weekdays[5]); $('#cal_weekday_two').text(weekdays[6]); $('#cal_weekday_three').text(weekdays[0]); $('#cal_weekday_four').text(weekdays[1]); $('#cal_weekday_five').text(weekdays[2]); $('#cal_weekday_six').text(weekdays[3]); $('#cal_weekday_seven').text(weekdays[4]);
            $('#div_week_days > div:nth-child(3), #div_cal_one > div:nth-child(3), #div_cal_two > div:nth-child(3),#div_cal_three > div:nth-child(3), #div_cal_four > div:nth-child(3), #div_cal_five > div:nth-child(3)').addClass('week-first-day').siblings().removeClass('week-first-day');
        }
        else if (day == 6) {
            $('#cal_weekday_one').text(weekdays[6]); $('#cal_weekday_two').text(weekdays[0]); $('#cal_weekday_three').text(weekdays[1]); $('#cal_weekday_four').text(weekdays[2]); $('#cal_weekday_five').text(weekdays[3]); $('#cal_weekday_six').text(weekdays[4]); $('#cal_weekday_seven').text(weekdays[5]);
            $('#div_week_days > div:nth-child(2), #div_cal_one > div:nth-child(2), #div_cal_two > div:nth-child(2),#div_cal_three > div:nth-child(2), #div_cal_four > div:nth-child(2), #div_cal_five > div:nth-child(2)').addClass('week-first-day').siblings().removeClass('week-first-day');
        }
        //-------/.days in week
    }

    $(document).ready(function () {
        $("#lbl_cal_monthname").html(formatDate(moment().startOf("month").valueOf()));
        hookview_month();
    });

    $(document).ready(function () {
        //--this month
        $('#btn_calview_thismonth').click(function () {
            hookview_month();
        });
        //--/. this month

        //-- previous month
        $('#btn_calview_previousmonth').click(function () {
            hookview_month();
        });
        //--/. previous month
        //-- next month
        $('#btn_calview_nextmonth').click(function () {
            hookview_month();
        });
        //--/. next month
    });
</script>
<!--/. calendar view button click ends here -->

<!-- chart full screen script starts here -->
<script type="text/javascript">
    $(document).ready(function () {
        $('.chart-full-screen').click(function () {
            $('div').removeClass('chart-label');
            var divid = $(this).attr('id');
            $('#hdn_divchartid').val(divid);
            $(this).parent('div').addClass('chart-label').siblings().removeClass('chart-label');
            var lblvalue = $('.chart-label > label:nth-child(1)').text();
            var lblid = $('.chart-label > label:nth-child(1)').attr('id');
            $('#hdn_labelid').val(lblid);
            $('#modal_chart_fullscreen').modal('show');
            var no_of_days = $('#txtnumberofdays').val();
            $('#lbl_fullscreen_date').text($('.chart-label > label:nth-child(1)').text());
            if (no_of_days == lblvalue) {
                $('#btn_fullscreen_right').attr('disabled', true);
            }
            else {
                $('#btn_fullscreen_right').attr('disabled', false);
            }
            if (lblvalue == 1) {
                $('#btn_fullscreen_left').attr('disabled', true);
            }
            else {
                $('#btn_fullscreen_left').attr('disabled', false);
            }
            var datafinder; var datafindere = [];
            datafinder = localStorage.getItem('data' + $('.chart-label > label:nth-child(1)').text());
            datafindere = JSON.parse(datafinder);
            fullscreenDrat(datafindere, localStorage.getItem('typeofprm'));


        });

        //-- btn left click
        $('#btn_fullscreen_left').click(function () {
            var hvlblids_one = 'lbl_date_';
            var hv_lblids_two = ['1', '2', '3', '4', '5', '6', '7', '8', '9', '10', '11', '12', '13', '14', '15', '16', '17', '18', '19', '20', '21', '22', '23', '24', '25', '26', '27', '28', '29', '30', '31'];
            var hvchartids_one = 'divCalendarchart_';
            var hv_chartids_two = ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten', 'eleven', 'twelve', 'thirteen', 'fourteen', 'fifteen', 'sixteen', 'seventeen', 'eighteen', 'nineteen', 'twenty', 'twentyone', 'twentytwo', 'twentythree', 'twentyfour', 'twentyfive', 'twentysix', 'twentyseven', 'twentyeight', 'twentynine', 'thirty', 'thirtyone'];
            var dates = $('#hdn_labelid').val().match(/\d+/);
            var previousdate = dates - 1;
            var prev = previousdate - 1;
            if (prev == '0') {
                $('#btn_fullscreen_left').attr('disabled', true);
                $('#btn_fullscreen_right').attr('disabled', false);
            }
            else {
                $('#btn_fullscreen_left').attr('disabled', false);
                $('#btn_fullscreen_right').attr('disabled', false);
            }
            var hvlblids = hvlblids_one + '' + hv_lblids_two[prev];
            var hvchartids = hvchartids_one + '' + hv_chartids_two[prev];
            $('#hdn_labelid').val(hvlblids);
            $('#hdn_divchartid').val(hvchartids);
            $('#lbl_fullscreen_date').text(previousdate);

            var datafinder; var datafindere = [];
            datafinder = localStorage.getItem('data' + previousdate);
            datafindere = JSON.parse(datafinder);
            fullscreenDrat(datafindere, localStorage.getItem('typeofprm'));


        });
        //--/.btn left click
        //-- btn right click
        $('#btn_fullscreen_right').click(function () {
            var hvlblids_one = 'lbl_date_';
            var hv_lblids_two = ['1', '2', '3', '4', '5', '6', '7', '8', '9', '10', '11', '12', '13', '14', '15', '16', '17', '18', '19', '20', '21', '22', '23', '24', '25', '26', '27', '28', '29', '30', '31'];
            var hvchartids_one = 'divCalendarchart_';
            var hv_chartids_two = ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten', 'eleven', 'twelve', 'thirteen', 'fourteen', 'fifteen', 'sixteen', 'seventeen', 'eighteen', 'nineteen', 'twenty', 'twentyone', 'twentytwo', 'twentythree', 'twentyfour', 'twentyfive', 'twentysix', 'twentyseven', 'twentyeight', 'twentynine', 'thirty', 'thirtyone'];
            var dates = $('#hdn_labelid').val().match(/\d+/);
            var addOne = 1;
            var nextdate = parseInt(dates[0]) + parseInt(addOne);
            var next = parseInt(nextdate) - parseInt(addOne);
            var no_of_days = $('#txtnumberofdays').val();
            if (no_of_days == nextdate) {
                $('#btn_fullscreen_left').attr('disabled', false);
                $('#btn_fullscreen_right').attr('disabled', true);
            }
            else if (no_of_days <= nextdate) {
                $('#btn_fullscreen_left').attr('disabled', false);
                $('#btn_fullscreen_right').attr('disabled', true);
            }
            else {
                $('#btn_fullscreen_left').attr('disabled', false);
                $('#btn_fullscreen_right').attr('disabled', false);
            }
            var hvlblids = hvlblids_one + '' + hv_lblids_two[next];
            var hvchartids = hvchartids_one + '' + hv_chartids_two[next];
            $('#hdn_labelid').val(hvlblids);
            $('#hdn_divchartid').val(hvchartids);
            $('#lbl_fullscreen_date').text(nextdate);

            var datafinder; var datafindere = [];
            datafinder = localStorage.getItem('data' + nextdate);
            datafindere = JSON.parse(datafinder);
            fullscreenDrat(datafindere, localStorage.getItem('typeofprm'));

        });
        //--/.btn right click
    });
</script>
<!--/. chart full screen script ends here -->

<script type="text/javascript">

    var setRefresh_AutoManual;

    function startAutoRefresh() {
        setRefresh_AutoManual = setInterval(function () {
          ensmartloading_dshbrd();
            //console.log("Automatic ");
      }, 60000);
    }

    function stopAutoRefresh() {
        //console.log("Manual");
        clearInterval(setRefresh_AutoManual);
    }

    $(document).ready(function () {

          //---- Auto/Manual refresh button starts here ---//
        $('#chkRefreshSettings_AutoManual').click(function () {
            var ischecked = $(this).is(':checked');
            if (ischecked) {
                $('#lblRefreshSettings_Manual').text('Manual Refresh');
                $('#btn_dbManualRefresh').removeClass('hide');
                stopAutoRefresh();
                //$('.importdiv').removeClass('hide');
                //$('.exportdiv').addClass('hide');
            }
            else if (!ischecked) {
                $('#lblRefreshSettings_Manual').text('Auto Refresh');
                startAutoRefresh();
                $('#btn_dbManualRefresh').addClass('hide');
                //$('.importdiv').addClass('hide');
                //$('.exportdiv').removeClass('hide');
            }
        });
        $('#btn_dbManualRefresh').click(function () {
                ensmartloading_dshbrd();
        });
        //---- /. Auto/Manual refresh button ends here ---//
    });

</script>
</html>
