<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Smartfi.aspx.cs" Inherits="Smartfi.Smartfi" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <link rel="apple-touch-icon" sizes="76x76" href="img/sidebar/ensmartlogo.png" />
    <link rel="icon" type="image/png" href="img/sidebar/ensmartlogo.png" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1" />
    <title>EnSmart</title>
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
   
    <style type="text/css">
        select
        {
            -webkit-appearance: none;
            -moz-appearance: none;
            text-indent: 1px;
            text-overflow: '';
        }
        select::-ms-expand
        {
            display: none;
        }
        @font-face
        {
            font-family: 'Roboto';
            font-style: normal;
            font-weight: 300;
            src: local('Roboto Light'), local('Roboto-Light'), url(/css/font/roboto/roboto10.woff2) format('woff2');
            unicode-range: U+0400-045F, U+0490-0491, U+04B0-04B1, U+2116;
        }
        .checkbox-custom[type=checkbox]:before
        {
            background: #ff9800 url("img/checkbox/tick.png");
            background-size: 10px 6px;
            background-repeat: no-repeat;
            background-position: 0;
            position: absolute;
            left: 2px;
            z-index: 2;
            opacity: 0;
            width: 100%;
            height: 100%;
            color: #f6ac4f;
            margin: 0;
        }
        
        ul.multiselect-container.dropdown-menu
        {
            height: 300px;
            overflow-y: scroll;
        }
        .daterangepicker.dropdown-menu
        {
            height: auto;
            overflow-y: inherit;
        }
        #ulAnalysis > li i
        {
            font-size: 26px;
            padding: 0;
        }
        select option
        {
            background-color: #fff;
            color: #000;
            font-family: Roboto, "Helvetica Neue" , sans-serif;
            font-weight: 300;
        }
        .bootstrap-timepicker-widget.dropdown-menu.timepicker-orient-left.timepicker-orient-top.open
        {
            height: inherit;
            overflow-y: inherit;
        }
        
        .select2-search-choice-close
        {
            background: url('img/checkbox/select2.png') right top no-repeat;
        }
        
        @media only screen and (-webkit-min-device-pixel-ratio: 1.5), only screen and (min-resolution: 2dppx)
        {
            .select2-search input, .select2-search-choice-close, .select2-container .select2-choice abbr, .select2-container .select2-choice .select2-arrow b
            {
                background-image: url('img/checkbox/select2x2.png') !important;
            }
        
        }
        #div_week_days > .cal-view-days:last-child
        {
            border-right: 1px solid #aaa;
        }
        #div_cal_six > .cal-view-date
        {
            border-bottom: 1px solid #ccc;
            background-color:#fff9d5;
        }
        #div_cal_six > .cal-view-date > .lbl-cal-val
        {
            color: #6072ff;font-size:22px;font-weight:300; margin-top:5%; float:none; text-align:center;    
        }
        #div_cal_six > .cal-view-date:last-child
        {
            background:linear-gradient(#fff093, #eddc74);    
        }
        #div_cal_six > .cal-view-date:last-child > .lbl-cal-val
        {
            color: #39ca00;font-size:22px;font-weight:300; margin-top:5%; float:none; text-align:center;    
        }
        #div_cal_one > .cal-view-date:last-child, #div_cal_two > .cal-view-date:last-child, #div_cal_three > .cal-view-date:last-child, #div_cal_four > .cal-view-date:last-child, #div_cal_five > .cal-view-date:last-child, #div_cal_six > .cal-view-date:last-child
        {
            border-right: 1px solid #ccc;
            background-color:#fff9d5;
        }
        #div_cal_one > .cal-view-date:last-child > .lbl-date, #div_cal_two > .cal-view-date:last-child > .lbl-date, #div_cal_three > .cal-view-date:last-child > .lbl-date, 
        #div_cal_four > .cal-view-date:last-child > .lbl-date, #div_cal_five > .cal-view-date:last-child > .lbl-date
        {
            color: #6072ff; font-size:22px; font-weight:300; 
            margin-top:5%; float:none; text-align:center; 
        }
        .chart-full-screen
        {
            cursor:pointer;    
        }
        .lbl-cal-val
        {
            float:left;
        }
        .hookview-max
        {
            background-color:#fb404b;
            color:#fff; 
            padding:2px;
            border-radius:2px;
        }
        .hookview-min
        {
            background-color:#87cb16;
            color:#fff;    
            padding:2px;
            border-radius:2px;
        }
        .lbl-week-min
        {
            display:block;
        }
        .avg-min-max
        {
           margin:18% 0 0 0;
           padding-right:2%;
           min-width:100%; color:#000; text-align:right
        }
    </style>
    <!--/.CSS-->
    <script type="text/javascript">
        $(document).ready(function () {
            $('#loadingmsg, #loadingover').removeClass('hide');
            $('.fixed-header-column tbody').scroll(function (e) {
                $('.fixed-header-column thead').css("left", -$(".fixed-header-column tbody").scrollLeft());
                $('.fixed-header-column thead th:nth-child(1), .fixed-header-column thead th:nth-child(2)').css("left", $(".fixed-header-column tbody").scrollLeft());
                $('.fixed-header-column tbody td:nth-child(1), .fixed-header-column tbody td:nth-child(2)').css("left", $(".fixed-header-column tbody").scrollLeft());
            });
        });

        //----calendar
        var now, currentPeriod;
        function getWeekNumber(ts) {
            var d = new Date(ts);
            d.setHours(0, 0, 0);
            d.setDate(d.getDate() + 4 - (d.getDay() || 7));
            var yearStart = new Date(d.getFullYear(), 0, 1);
            return Math.ceil((((d - yearStart) / 86400000) + 1) / 7);
        }

        function pad(str) {
            return ("0" + str).slice(-2);
        }

        function formatDate(ts) {
            var td = new Date(parseInt(ts));
            return td.getFullYear() + "/" +
                pad(td.getMonth() + 1) + "/" +
                pad(td.getDate()) + " " +
                pad(td.getHours()) + ":" +
                pad(td.getMinutes());
        }

        function formatWDate(ts) {
            return getWeekNumber(ts) + "&nbsp;(" + formatDate(ts) + ")";
        }

        function showText() {
            var now = moment();
            var fromNow = moment($("#lbl_cal_monthname").text() + ":00");
            fromNow.hours(now.hours()).minutes(now.minutes()).seconds(now.seconds())
            var isNow = now.diff(fromNow) < 60000;
            var fromStartText = isNow ? "midnight today" : fromNow.fromNow();
            $("#fromStart").html(fromStartText);
            var fromEnd = moment($("#lbl_cal_monthname_endday").text() + ":00");
            isNow = now.diff(fromEnd) < 60000;
            var fromEndText = isNow ? "now" : fromEnd.fromNow();
            //$("#btn_calview_nextmonth").button((isNow) ? "disable" : "enable");
            if (isNow) {
                if (currentPeriod == "month") $("#btn_calview_thismonth").focus();
            }
        }

        function thisMonth() {
            $("#lbl_cal_monthname").html(formatDate(moment().startOf("month").valueOf()));
        }
        function thisWeek() {
            var now = moment(new Date());
            var mon = moment(new Date());
            mon.isoWeekday(1).startOf("day"); // destructive!
            $("#lbl_cal_monthname").html(formatDate(mon.valueOf()));
        }
        function today() {
            $("#lbl_cal_monthname").html(formatDate(moment().startOf("day").valueOf()));
        }
        function period(dir) {

            var start = moment($("#lbl_cal_monthname").text() + ":00");

            if (currentPeriod == "week") {
                start.isoWeekday(1).startOf("day");
            }

            var end = moment($("#lbl_cal_monthname_endday").text() + ":00");
            end.endOf("day");

            if (dir == -1) {
                start.subtract(1, currentPeriod).startOf(currentPeriod)
            }
            else {
                start.add(1, currentPeriod).startOf(currentPeriod);
            }
            end = moment(start).startOf("day");
            end.endOf(currentPeriod).endOf("day");
            if (end > now) end = moment();
            $("#lbl_cal_monthname").html(formatDate(start.valueOf()));
        }
        $(function () {
            currentPeriod = "week";
            thisWeek();
            showText();
            $(".period").on("click", function (e) {
                e.preventDefault();
                var $this = $(this);
                var id = this.id;
                switch (id) {
                    case "btn_calview_thismonth":
                        currentPeriod = "month";
                        thisMonth();
                        break;
                    case "btn_calview_nextmonth":
                        currentPeriod = "month";
                        period(1);
                        break;
                    case "btn_calview_previousmonth":
                        currentPeriod = "month";
                        period(-1);
                        break;
                }
                showText();
            });
        });
        //---calendar

        function regularReport() {         //exportToExcel


            var head1 = new Array();
            $("#tablereport tr th").each(function (index, value) {
                head1[index] = $(this).html();
            });

            var val1 = new Array();
            $("#tablereport tr td").each(function (index, value) {
                val1[index] = $(this).html();
            });

            try {

                var pData = [];

                pData[0] = "" + head1 + "";
                pData[1] = "" + val1 + "";
                pData[2] = "Regular_Report";
                pData[3] = $('#hdnCustomerID').val();
                pData[4] = $('#dtp_report_fromtodate').val();
                var e = document.getElementById("ddlReports_Parameter");
                var e1 = document.getElementById("ddlminutewiseType");
                pData[5] = e.options[e.selectedIndex].text;
                pData[6] = e1.options[e1.selectedIndex].text;
                var selected = $("#uldropdownreports li.active a").attr('id');
                pData[7] = selected;


                var jsonData = JSON.stringify({ pData: pData });

                $.ajax({
                    type: "POST",
                    url: "WebAPI/ReportExcelFile.asmx/ReportExcelFileOne",
                    data: jsonData,
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (r) {
                        var client = $('#hdnCustomerID').val();
                        window.open('DataWeb/Client' + client + '/Regular_Report.xlsx', 'Download');


                        swal({
                            title: 'Successfully Saved in Downloads Folder!',
                            allowOutsideClick: true,
                            html: true
                        },
                            function () {
                                $('#loadingmsg, #loadingover').addClass('hide');
                            });
                    }
                });


            }
            catch (err) {
                alert(err.message);
            }

        }
        function ReportFor() {
            var client = $('#hdnCustomerID').val();
            window.open('DataWeb/Client' + client + '/' + $('#hdnFile').val(), 'Download');

            swal({
                title: 'Successfully Saved in Downloads Folder!',
                allowOutsideClick: true,
                html: true
            },
                function () {
                    $('#loadingmsg, #loadingover').addClass('hide');
                });
        }

    </script>
    <!--CEO Dashboard Chart One Script starts here-->
    <script type="text/javascript">                        
        function funDashbrd(series1, data, titlsnm) {
            Highcharts.chart('CEODashboard_ChartOne', {
                chart: {
                    type: 'column',
                    backgroundColor: 'transparent'
                },
                title: {
                    text: ' ',
                    style: {
                        color: '#aaa',
                        fontFamily: 'Roboto',
                        fontWeight: '300'
                    }
                },
                exporting: { enabled: true },
                credits: { enabled: false },
                xAxis: {
                    allowDecimals: true,
                    lineColor: '#aaa',
                    tickColor: '#aaa',
                    labels: {
                        enabled: true,
                        formatter: function () {
                            return this.value;
                        },
                        style: {
                            color: '#aaa',
                            fontFamily: 'Roboto',
                            fontWeight: '300'
                        }
                    }
                },
                yAxis: {
                    title: {
                        text: ''
                    },
                    tickWidth: 2,
                    tickColor: '#aaa',
                    gridLineDashStyle: 'ShortDot',
                    gridLineColor: '#aaa',
                    lineColor: '#aaa',
                    lineWidth: 1,
                    labels: {
                        formatter: function () {
                            return this.value;
                        },
                        style: {
                            color: '#aaa',
                            fontFamily: 'Roboto',
                            fontWeight: '300'
                        }
                    },
                },
                tooltip: {
                    followPointer: true,
                    shared: true
                },
                plotOptions: {
                    area: {
                        pointStart: 01,
                        marker: {
                            enabled: false,
                            symbol: 'circle',
                            radius: 2,
                            states: {
                                hover: {
                                    enabled: true
                                }
                            }
                        }
                    }
                },
                legend: {
                    enabled: false
                },
                colors: ['#00bcd4'],
                series: series1
            });
        }
    </script>
    <!--/.CEO Dashboard Chart One Script starts here-->
    <!-- CEO Dashboard Chart Two script starts here-->
    <script type="text/javascript">
        function groupDashboard(series, titlename, Kmgtype) {

            Highcharts.chart('CEODashboard_ChartTwo', {
                chart: {
                    plotBackgroundColor: null,
                    plotBorderWidth: null,
                    plotShadow: false,
                    type: 'pie',
                    backgroundColor: 'transparent',
                    options3d: {
                        enabled: true,
                        alpha: 45,
                        beta: 0
                    }
                },
                title: {
                    text: ' '
                },
                credits: { enabled: false },
                exporting: { enabled: true },
                tooltip: {
                    pointFormat: '{series.name}: <b>{point.percentage:.1f}%</b>'
                },
                plotOptions: {
                    pie: {
                        allowPointSelect: true,
                        cursor: 'pointer',
                        depth: 40,
                        showInLegend: true,
                        dataLabels: {
                            enabled: false,
                            format: '{point.name}'
                        }
                    }
                },
                legend: {
                    enabled: true,
                    allowDecimals: true,
                    layout: 'vertical',
                    align: 'left',
                    color: '#aaa',
                    itemStyle: { fontFamily: 'Roboto', fontWeight: '300', 'font-size': '10px', color: '#aaa' },
                    verticalAlign: 'middle',
                    labelFormatter: function () {
                        return this.name + ': Units' + this.y + ' ' + Kmgtype;
                    }
                },
                //colors:['#5485BC', '#AA8C30', '#4caf50', '#981A37', '#FCB319','#86A033', '#614931', '#00526F', '#594266', '#cb6828', '#aaaaab', '#a89375'],

                colors: ['#00bcd4', '#F44336', '#4caf50', '#ff9800', '#9c27b0', '#17a886', '#b3b4b7', '#ec407a'],
                series: [{
                    type: 'pie',
                    name: 'Group',
                    data: series,
                    center: ['50%'],
                }]
            });
            $('#CEODashboard_ChartTwo').highcharts().reflow();
        }
    </script>
    <!--/.CEO Dashboard Chart Two script ends here-->
   
    
   
    <!-- CEO Dashboard chart three script starts here-->
    <script type="text/javascript">                        
        function funkwhvsCostDashbrdG(data1, data2, data3) {
            $('#CEODashboard_ChartFour').highcharts({
                chart: {
                    backgroundColor: 'transparent'
                },
                title: {
                    text: null,
                    style: {
                        color: '#aaa',
                        fontFamily: 'Roboto',
                        fontWeight: '300'
                    }
                },
                credits: { enabled: false },
                exporting: { enabled: true },
                plotOptions: {
                    column: {
                        pointPadding: 0.2,
                        borderWidth: 0
                    }
                },
                xAxis: {
                    gridLineWidth: 0,
                    labels: {
                        formatter: function () {
                            return data1[this.value];
                        },
                        rotation: -90,
                    },
                    style: {
                        fontFamily: 'Roboto',
                        fontWeight: '300'
                    }

                },
                yAxis: [{ // Primary yAxis
                    labels: {
                        style: {
                            color: '#aaa',
                            fontFamily: 'Roboto',
                            fontWeight: '300'
                        }
                    },
                    tickWidth: 2,
                    tickColor: '#aaa',
                    gridLineDashStyle: 'ShortDot',
                    gridLineColor: '#aaa',
                    lineColor: '#aaa',
                    lineWidth: 1,
                    title: {
                        text: '',
                        style: {
                            color: '#aaa',
                            fontFamily: 'Roboto',
                            fontWeight: '300'
                        }
                    },
                    opposite: true

                }, { // Secondary yAxis            
                    title: {
                        text: '',
                        style: {
                            color: Highcharts.getOptions().colors[0]
                        }
                    },
                    labels: {
                        format: '',
                        style: {
                            color: Highcharts.getOptions().colors[0]
                        }
                    }

                }],
                tooltip: {
                    followPointer: true,
                    shared: true
                },
                legend: {
                    enabled: false,
                    itemStyle: {
                        color: '#aaa',
                        fontFamily: 'Roboto',
                        fontWeight: '300'
                    }
                },
                colors: ['#00BCD4', '#F44336'],
                series: [{
                    name: 'Flowrate',
                    type: 'column',
                    yAxis: 1,
                    data: data2,
                    stack: data1,


                }, {
                    name: 'Totalizer',
                    type: 'spline',
                    data: data3,
                }]
            });

        }

        function funkwhvsCostDashbrd(series1, data, titlsnm) {
            Highcharts.chart('CEODashboard_ChartFour', {
                chart: {
                    type: 'spline',
                    backgroundColor: 'transparent'
                },
                title: {
                    text: ' ',
                    style: {
                        color: '#aaa',
                        fontFamily: 'Roboto',
                        fontWeight: '300'
                    }
                },
                exporting: { enabled: true },
                credits: { enabled: true },
                xAxis: {
                    allowDecimals: true,
                    lineColor: '#aaa',
                    tickColor: '#aaa',
                    labels: {
                        enabled: true,
                        formatter: function () {
                            return this.value;
                        },
                        style: {
                            color: '#aaa',
                            fontFamily: 'Roboto',
                            fontWeight: '300'
                        }
                    }
                },
                yAxis: {
                    title: {
                        text: ''
                    },
                    tickWidth: 2,
                    tickColor: '#aaa',
                    gridLineDashStyle: 'ShortDot',
                    gridLineColor: '#aaa',
                    lineColor: '#aaa',
                    lineWidth: 1,
                    labels: {
                        formatter: function () {
                            return this.value;
                        },
                        style: {
                            color: '#aaa',
                            fontFamily: 'Roboto',
                            fontWeight: '300'
                        }
                    },
                },
                tooltip: {
                    followPointer: true,
                    shared: true
                },
                plotOptions: {
                    area: {
                        pointStart: 01,
                        marker: {
                            enabled: false,
                            symbol: 'circle',
                            radius: 2,
                            states: {
                                hover: {
                                    enabled: true
                                }
                            }
                        }
                    }
                },
                legend: {
                    enabled: false
                },
                colors: ['#00bcd4', '#F44336'],
                series: series1
            });
        }
    </script>
    <!--/.CEO Dashboard chart three script ends here-->
    

    <script type="text/javascript">
        $(document).ready(function () {
            var GroupIDs = [];
            var CustomerID = $('#hdnCustomerID').val();
            GroupIDs[0] = CustomerID;
            var jsonData = JSON.stringify({ GroupIDs: GroupIDs });
            $.ajax({
                type: "POST",
                contentType: "application/json; charset=utf-8",
                url: "WebFCMAPI/smartfiFCMDevice.asmx/LoadFeederNameTemp",
                data: jsonData,
                dataType: "json",
                success: function (result) {
                    var n = 0, m = 0;
                    var totalfdrs;
                    var totalfdrsName;
                    var currentFeederID;
                    var Metersanctn, meterenable, metertrinity, meterreport, federlt, federlg;
                    var ddlforcast, lcdensmartSelectionS;
                    var feecount = 1, paracount = 0;
                    var cstdata_specif;
                    $.each(result.d, function (key, value) {
                        if (n < feecount) {
                            $('#ddldashboard_feders').append($("<option></option>").val(value.MeterID).html(value.MeterName));
                            $('#ddlhistorianfeeders').append($("<option></option>").val(value.MeterID).html(value.MeterName));
                            $('#ddlhistorianfeeders').multiselect('rebuild');
                            $('#ddldistrubutionloss_singlefeeder').append($("<option></option>").val(value.MeterID).html(value.MeterName));
                            $('#ddldistrubutionloss_multifeeder').append($("<option></option>").val(value.MeterID).html(value.MeterName));
                            $('#ddl_singlewindow_feeder').append($("<option></option>").val(value.MeterID).html(value.MeterName));
                            $('#ddlFeeders_FourWindow_Top').append($("<option></option>").val(value.MeterID).html(value.MeterName));
                            $('#ddl_fourwindow_feeder_one').append($("<option></option>").val(value.MeterID).html(value.MeterName));
                            $('#ddl_fourwindow_feeder_two').append($("<option></option>").val(value.MeterID).html(value.MeterName));
                            $('#ddl_fourwindow_feeder_three').append($("<option></option>").val(value.MeterID).html(value.MeterName));
                            $('#ddl_fourwindow_feeder_four').append($("<option></option>").val(value.MeterID).html(value.MeterName));
                            $('#ddl_eightwindow_feeder').append($("<option></option>").val(value.MeterID).html(value.MeterName));
                            $('#ddl_eightwindow_feeder_one').append($("<option></option>").val(value.MeterID).html(value.MeterName));
                            $('#ddl_eightwindow_feeder_two').append($("<option></option>").val(value.MeterID).html(value.MeterName));
                            $('#ddl_eightwindow_feeder_three').append($("<option></option>").val(value.MeterID).html(value.MeterName));
                            $('#ddl_eightwindow_feeder_four').append($("<option></option>").val(value.MeterID).html(value.MeterName));
                            $('#ddl_eightwindow_feeder_five').append($("<option></option>").val(value.MeterID).html(value.MeterName));
                            $('#ddl_eightwindow_feeder_six').append($("<option></option>").val(value.MeterID).html(value.MeterName));
                            $('#ddl_eightwindow_feeder_seven').append($("<option></option>").val(value.MeterID).html(value.MeterName));
                            $('#ddl_eightwindow_feeder_eight').append($("<option></option>").val(value.MeterID).html(value.MeterName));
                        }
                        if (n === 0) {
                            totalfdrs = value.MeterID;
                            currentFeederID = value.MeterID;
                            feecount = value.feecount;
                            paracount = value.parcount;
                            totalfdrsName = value.MeterName;
                            Metersanctn = value.MeterSection;
                            ddlforcast = value.forecastSelection;
                            meterenable = value.MeterNameMeteEnable;
                            metertrinity = value.MeterNameTrinity;
                            meterreport = value.MeterNameReportEnable;
                            lcdensmartSelectionS = value.lcdensmartSelection;
                            federlt = value.MeterLatttide;
                            federlg = value.MeterLongitude;
                            $('#hdnGroupIDs').val(value.GroupID);
                            $('#hdnGroupNames').val(value.GroupName);
                            cstdata_specif = value.CustData;
                        }
                        else if (n < feecount) {
                            totalfdrs += "," + value.MeterID;
                            totalfdrsName += "," + value.MeterName;
                            Metersanctn += "," + value.MeterSection;
                            meterenable += "," + value.MeterNameMeteEnable;
                            metertrinity += "," + value.MeterNameTrinity;
                            meterreport += "," + value.MeterNameReportEnable;
                            federlt += "," + value.MeterLatttide;
                            federlg += "," + value.MeterLongitude;
                        }
                        n++;
                    });
                    var listCnt = [];
                    listCnt = ddlforcast.split('!');
                    var listCnt1 = [];
                    listCnt1 = lcdensmartSelectionS.split('!');
                    $('#hdnMeterSanctionDemand').val(Metersanctn);
                    $('#hdnFeedersID').val(totalfdrs);
                    $('#hdnFeedersName').val(totalfdrsName);
                    $('#hdntrinityfeeders').val(metertrinity);
                    $('#hdnFederEnable').val(meterenable);
                    $('#hdnReporteneble').val(meterreport);
                    $('#hdnFederLongitude').val(federlt);
                    $('#hdnFederLattitude').val(federlg);
                    for (var i = 0; i < listCnt.length; i++) {
                        if (listCnt[0] === "0") {
                            var earrings = document.getElementById('ddlselectforcastFeeders');
                            earrings.style.visibility = 'hidden';
                        }
                        $('#ddlselectforcastFeeders').append($("<option></option>").val(i + 1).html(listCnt[i]));

                    }
                    for (var i = 0; i < listCnt1.length; i++) {
                        if (listCnt1[0] === "0") {
                            var earrings = document.getElementById('ddl_ensmart_lcd_feders');
                            earrings.style.visibility = 'hidden';
                        }
                        $('#ddl_ensmart_lcd_feders').append($("<option></option>").val(i + 1).html(listCnt1[i]));
                    }

                    $('#hdnselectedfederforstrup').val(currentFeederID);



                    var v = 0;
                    var paramID;
                    var paramName;
                    var paramKMG;
                    var paramDecimals;
                    var paramAlias;
                    var basicparameters = "FCM PARAMS";
                    var energyparameters = "ENERGY PARAMS";
                    var powerparameters = "POWER PARAMS";
                    var demandparameters = "DEMAND PARAMS";
                    var otherparameters = "OTHER PARAMS";
                    var $select = $('#ddlhistorianparams');
                    //var group1 = $('<optgroup label="' + energyparameters + '" />');
                    //var group2 = $('<optgroup label="' + powerparameters + '" />');
                    //var group3 = $('<optgroup label="' + demandparameters + '" />');
                    //                    var group4 = $('<optgroup label="' + otherparameters + '" />');
                    var group = $('<optgroup label="' + basicparameters + '" />');
                    var b = 1;
                    var nv = 0;
                    $.each(result.d, function (key, value) {
                        if (v >= feecount) {
                            $('#ddlParameters_FourWindow_Top').append($("<option></option>").val(value.ParamID).html(value.ParamName));
                            $('#ddl_fourwindow_parameter_one').append($("<option></option>").val(value.ParamID).html(value.ParamName));
                            $("#ddl_fourwindow_parameter_one").prop('selectedIndex', 0);
                            $('#ddl_fourwindow_parameter_two').append($("<option></option>").val(value.ParamID).html(value.ParamName));
                            $("#ddl_fourwindow_parameter_two").prop('selectedIndex', 1);
                            $('#ddl_fourwindow_parameter_three').append($("<option></option>").val(value.ParamID).html(value.ParamName));
                            $("#ddl_fourwindow_parameter_three").prop('selectedIndex', 2);
                            $('#ddl_fourwindow_parameter_four').append($("<option></option>").val(value.ParamID).html(value.ParamName));
                            $("#ddl_fourwindow_parameter_four").prop('selectedIndex', 3);
                            $('#ddl_singlewindow_parameter').append($("<option></option>").val(value.ParamID).html(value.ParamName));
                            $('#ddl_eightwindow_parameter').append($("<option></option>").val(value.ParamID).html(value.ParamName));
                            $('#ddl_eightwindow_parameter_one').append($("<option></option>").val(value.ParamID).html(value.ParamName));
                            $("#ddl_eightwindow_parameter_one").prop('selectedIndex', 0);
                            $('#ddl_eightwindow_parameter_two').append($("<option></option>").val(value.ParamID).html(value.ParamName));
                            $("#ddl_eightwindow_parameter_two").prop('selectedIndex', 1);
                            $('#ddl_eightwindow_parameter_three').append($("<option></option>").val(value.ParamID).html(value.ParamName));
                            $("#ddl_eightwindow_parameter_three").prop('selectedIndex', 2);
                            $('#ddl_eightwindow_parameter_four').append($("<option></option>").val(value.ParamID).html(value.ParamName));
                            $("#ddl_eightwindow_parameter_four").prop('selectedIndex', 3);
                            $('#ddl_eightwindow_parameter_five').append($("<option></option>").val(value.ParamID).html(value.ParamName));
                            $("#ddl_eightwindow_parameter_five").prop('selectedIndex', 4);
                            $('#ddl_eightwindow_parameter_six').append($("<option></option>").val(value.ParamID).html(value.ParamName));
                            $("#ddl_eightwindow_parameter_six").prop('selectedIndex', 5);
                            $('#ddl_eightwindow_parameter_seven').append($("<option></option>").val(value.ParamID).html(value.ParamName));
                            $("#ddl_eightwindow_parameter_seven").prop('selectedIndex', 6);
                            $('#ddl_eightwindow_parameter_eight').append($("<option></option>").val(value.ParamID).html(value.ParamName));
                            $("#ddl_eightwindow_parameter_eight").prop('selectedIndex', 7);


                            if (value.ParamID == 1) {
                                $('<option />').val(value.ParamID).html(value.ParamName).appendTo(group);
                            }
                            else if (value.ParamID == 6) {
                                $('<option />').val(value.ParamID).html(value.ParamName).appendTo(group);
                            }



                            b += 1;
                            if (nv === 0) {
                                paramID = value.ParamID;
                                paramName = value.ParamName;
                                paramKMG = value.ParamKMG;
                                paramDecimals = value.ParamDecimals;
                                paramAlias = value.ParamAlias;
                            }
                            else {
                                paramID += "," + value.ParamID;
                                paramName += "," + value.ParamName;
                                paramKMG += "," + value.ParamKMG;
                                paramDecimals += "," + value.ParamDecimals;
                                paramAlias += "," + value.ParamAlias;
                            }
                            nv++;
                        }
                        v++;
                    });
                    group.appendTo($select);

                    $('#ddlhistorianparams').multiselect('rebuild');

                    $('#hdnParameterID').val(paramID);
                    $('#hdnParamName').val(paramName);
                    $('#hdnparamKMG').val(paramKMG);
                    $('#hdnparamDecimals').val(paramDecimals);
                    $('#hdnParamAlias').val(paramAlias);

                    var listCnt = [];
                    listCnt = cstdata_specif.split('!');
                    $('#hdnCstName').val(listCnt[0]);
                    $('#hdnCustomerDB').val(listCnt[1]);
                    $('#hdnCstEBUnitrate').val(listCnt[2]);
                    $('#hdnCstDGUnitrate').val(listCnt[3]);
                    $('#hdnUpldtime').val(listCnt[5]);
                    $('#hdnBillingcycledate').val(listCnt[4]);
                    $('#hdnCurrencyType').val(listCnt[9]);
                    var currency;
                    currency = listCnt[9];
                    if (currency == "0") {
                        $('#hdnCurrencyType_tooltip').val('INR');
                    }
                    else if (currency == "1") {
                        $('#hdnCurrencyType_tooltip').val('AED');
                    }
                    else if (currency == "2") {
                        $('#hdnCurrencyType_tooltip').val('USD');
                    }
                    var ebcost = $('#hdnCstEBUnitrate').val() + ' ' + $('#hdnCurrencyType_tooltip').val();
                    var dgcost = $('#hdnCstDGUnitrate').val() + ' ' + $('#hdnCurrencyType_tooltip').val();
                    $("#lbl_todayconsumption_cost").text(ebcost);
                    $("#lbl_todaygeneration_cost").text(dgcost);

                    SmartfiLiveBoard();
                    var listFdrs = [];
                    listFdrs = totalfdrs.split(',');
                    if (listFdrs.length > 4) {
                        if (document.getElementById("ddlFeedervsParam_FourWindow").value == 1) {
                            $("#ddl_fourwindow_feeder_one").prop('selectedIndex', 0);
                            $("#ddl_fourwindow_feeder_two").prop('selectedIndex', 1);
                            $("#ddl_fourwindow_feeder_three").prop('selectedIndex', 2);
                            $("#ddl_fourwindow_feeder_four").prop('selectedIndex', 3);
                            document.getElementById("ddlParameters_FourWindow_Top").selectedIndex = 0;
                        }
                        else {
                            $("#ddl_fourwindow_parameter_one").prop('selectedIndex', 0);
                            $("#ddl_fourwindow_parameter_two").prop('selectedIndex', 1);
                            $("#ddl_fourwindow_parameter_three").prop('selectedIndex', 2);
                            $("#ddl_fourwindow_parameter_four").prop('selectedIndex', 3);
                            document.getElementById("ddlFeeders_FourWindow_Top").selectedIndex = 0;
                        }
                    }
                    else {

                        $("#ddl_fourwindow_parameter_one").prop('selectedIndex', 0);
                        $("#ddl_fourwindow_parameter_two").prop('selectedIndex', 1);
                        $("#ddl_fourwindow_parameter_three").prop('selectedIndex', 2);
                        $("#ddl_fourwindow_parameter_four").prop('selectedIndex', 3);
                        document.getElementById("ddlFeeders_FourWindow_Top").selectedIndex = 0;
                        document.getElementById("ddlFeedervsParam_FourWindow").selectedIndex = 0;
                        document.getElementById("ddlFeedervsParam_FourWindow").style.visibility = "hidden";
                        document.getElementById("ddl_fourwindow_feeder_one").style.visibility = "hidden";
                        document.getElementById("ddl_fourwindow_feeder_two").style.visibility = "hidden";
                        document.getElementById("ddl_fourwindow_feeder_three").style.visibility = "hidden";
                        document.getElementById("ddl_fourwindow_feeder_four").style.visibility = "hidden";
                        document.getElementById("ddlParameters_FourWindow_Top").style.visibility = "hidden";
                    }


                    if (listFdrs.length > 8) {
                        if (document.getElementById("ddlFeedervsParam_EightWindow").value == 1) {
                            $("#ddl_eightwindow_feeder_one").prop('selectedIndex', 0);
                            $("#ddl_eightwindow_feeder_two").prop('selectedIndex', 1);
                            $("#ddl_eightwindow_feeder_three").prop('selectedIndex', 2);
                            $("#ddl_eightwindow_feeder_four").prop('selectedIndex', 3);
                            $("#ddl_eightwindow_feeder_five").prop('selectedIndex', 4);
                            $("#ddl_eightwindow_feeder_six").prop('selectedIndex', 5);
                            $("#ddl_eightwindow_feeder_seven").prop('selectedIndex', 6);
                            $("#ddl_eightwindow_feeder_eight").prop('selectedIndex', 7);
                            document.getElementById("ddl_eightwindow_parameter").selectedIndex = 0;
                        }
                        else {
                            $("#ddl_eightwindow_parameter_one").prop('selectedIndex', 0);
                            $("#ddl_eightwindow_parameter_two").prop('selectedIndex', 1);
                            $("#ddl_eightwindow_parameter_three").prop('selectedIndex', 2);
                            $("#ddl_eightwindow_parameter_four").prop('selectedIndex', 3);
                            $("#ddl_eightwindow_parameter_five").prop('selectedIndex', 4);
                            $("#ddl_eightwindow_parameter_six").prop('selectedIndex', 5);
                            $("#ddl_eightwindow_parameter_seven").prop('selectedIndex', 6);
                            $("#ddl_eightwindow_parameter_eight").prop('selectedIndex', 7);
                            document.getElementById("ddl_eightwindow_feeder").selectedIndex = 0;
                        }
                    }
                    else {
                        $("#ddl_eightwindow_parameter_one").prop('selectedIndex', 0);
                        $("#ddl_eightwindow_parameter_two").prop('selectedIndex', 1);
                        $("#ddl_eightwindow_parameter_three").prop('selectedIndex', 2);
                        $("#ddl_eightwindow_parameter_four").prop('selectedIndex', 3);
                        $("#ddl_eightwindow_parameter_five").prop('selectedIndex', 4);
                        $("#ddl_eightwindow_parameter_six").prop('selectedIndex', 5);
                        $("#ddl_eightwindow_parameter_seven").prop('selectedIndex', 6);
                        $("#ddl_eightwindow_parameter_eight").prop('selectedIndex', 7);
                        document.getElementById("ddl_eightwindow_feeder").selectedIndex = 0;
                        document.getElementById("ddl_eightwindow_parameter").selectedIndex = 0;
                        document.getElementById("ddl_eightwindow_parameter").style.visibility = "hidden";
                        document.getElementById("ddl_eightwindow_feeder_one").style.visibility = "hidden";
                        document.getElementById("ddl_eightwindow_feeder_two").style.visibility = "hidden";
                        document.getElementById("ddl_eightwindow_feeder_three").style.visibility = "hidden";
                        document.getElementById("ddl_eightwindow_feeder_four").style.visibility = "hidden";
                        document.getElementById("ddl_eightwindow_feeder_five").style.visibility = "hidden";
                        document.getElementById("ddl_eightwindow_feeder_six").style.visibility = "hidden";
                        document.getElementById("ddl_eightwindow_feeder_seven").style.visibility = "hidden";
                        document.getElementById("ddl_eightwindow_feeder_eight").style.visibility = "hidden";
                        document.getElementById("ddl_eightwindow_parameter").style.visibility = "hidden";
                    }
                }
            });
        });
    </script>

    <script type="text/javascript">
        function drawSanctionDemandRealtime() {
            var pData = [];
            var e = document.getElementById("ddlselectforcastFeeders");
            pData[0] = $('#hdnMeterSanctionDemand').val();
            pData[1] = $('#hdnCustomerID').val();
            pData[2] = $('#hdnCustomerDB').val();
            pData[3] = $('#hdnFeedersID').val();
            pData[4] = $('#hdnFeedersName').val();
            pData[5] = $('#hdnParameterID').val();
            pData[6] = $('#hdnParamName').val();
            pData[7] = $('#hdnparamKMG').val();
            pData[8] = $('#hdnParamAlias').val();
            pData[9] = $('#hdnparamDecimals').val();
            pData[12] = $('#hdnUpldtime').val();

            pData[13] = e.options[e.selectedIndex].value;
            var jsonData = JSON.stringify({ pData: pData });
            $.ajax({
                type: "POST",
                url: "WebFCMAPI/smartfiFCM_realtime.asmx/get_sanction_demand",
                data: jsonData,
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (r) {
                    r = r.d;
                    $('#loadingmsg, #loadingover').addClass('hide');
                    var Names = [];
                    if (r.length > 0) {
                        for (var i in r) {
                            var serie = new Array(r[i].Name);
                            Names.push(serie);
                        }
                        if (Names.length === 0) {
                            $('#divForecast_One, #divForecast_Two, #divForecast_Three, #divForecast_Four, #divForecast_Five, #divForecast_Six, #divForecast_Seven, #divForecast_Eight, #divForecast_Nine, #divForecast_Ten ,#divForecast_Eleven , #divForecast_Twelve, #divForecast_Thirteen,#divForecast_Fourteen,#divForecast_Fifteen,#divForecast_Sixteen').addClass('hide');
                        }
                        else if (Names.length === 1) {
                            $('#divForecast_One').removeClass('hide');
                            $(' #divForecast_Two, #divForecast_Three, #divForecast_Four, #divForecast_Five, #divForecast_Six, #divForecast_Seven, #divForecast_Eight, #divForecast_Nine, #divForecast_Ten ,#divForecast_Eleven , #divForecast_Twelve, #divForecast_Thirteen,#divForecast_Fourteen,#divForecast_Fifteen,#divForecast_Sixteen').addClass('hide');
                        }
                        else if (Names.length === 2) {
                            $('#divForecast_One, #divForecast_Two').removeClass('hide');
                            $('#divForecast_Three, #divForecast_Four, #divForecast_Five, #divForecast_Six, #divForecast_Seven, #divForecast_Eight, #divForecast_Nine, #divForecast_Ten ,#divForecast_Eleven , #divForecast_Twelve, #divForecast_Thirteen,#divForecast_Fourteen,#divForecast_Fifteen,#divForecast_Sixteen').addClass('hide');
                        }
                        else if (Names.length === 3) {
                            $('#divForecast_One, #divForecast_Two, #divForecast_Three').removeClass('hide');
                            $('#divForecast_Four, #divForecast_Five, #divForecast_Six, #divForecast_Seven, #divForecast_Eight, #divForecast_Nine, #divForecast_Ten ,#divForecast_Eleven , #divForecast_Twelve, #divForecast_Thirteen,#divForecast_Fourteen,#divForecast_Fifteen,#divForecast_Sixteen').addClass('hide');
                        }
                        else if (Names.length === 4) {
                            $('#divForecast_One, #divForecast_Two, #divForecast_Three, #divForecast_Four').removeClass('hide');
                            $('#divForecast_Five, #divForecast_Six, #divForecast_Seven, #divForecast_Eight, #divForecast_Nine, #divForecast_Ten ,#divForecast_Eleven , #divForecast_Twelve, #divForecast_Thirteen,#divForecast_Fourteen,#divForecast_Fifteen,#divForecast_Sixteen').addClass('hide');
                        }
                        else if (Names.length === 5) {
                            $('#divForecast_One, #divForecast_Two, #divForecast_Three, #divForecast_Four, #divForecast_Five').removeClass('hide');
                            $('#divForecast_Six, #divForecast_Seven, #divForecast_Eight, #divForecast_Nine, #divForecast_Ten ,#divForecast_Eleven , #divForecast_Twelve, #divForecast_Thirteen,#divForecast_Fourteen,#divForecast_Fifteen,#divForecast_Sixteen').addClass('hide');
                        }
                        else if (Names.length === 6) {
                            $('#divForecast_One, #divForecast_Two, #divForecast_Three, #divForecast_Four, #divForecast_Five, #divForecast_Six').removeClass('hide');
                            $('#divForecast_Seven, #divForecast_Eight, #divForecast_Nine, #divForecast_Ten ,#divForecast_Eleven , #divForecast_Twelve, #divForecast_Thirteen,#divForecast_Fourteen,#divForecast_Fifteen,#divForecast_Sixteen').addClass('hide');
                        }
                        else if (Names.length === 7) {
                            $('#divForecast_One, #divForecast_Two, #divForecast_Three, #divForecast_Four, #divForecast_Five, #divForecast_Six, #divForecast_Seven').removeClass('hide');
                            $('#divForecast_Eight, #divForecast_Nine, #divForecast_Ten ,#divForecast_Eleven , #divForecast_Twelve, #divForecast_Thirteen,#divForecast_Fourteen,#divForecast_Fifteen,#divForecast_Sixteen').addClass('hide');
                        }
                        else if (Names.length === 8) {
                            $('#divForecast_One, #divForecast_Two, #divForecast_Three, #divForecast_Four, #divForecast_Five, #LCDdivSix, #divForecast_Seven, #LCDdivEight').removeClass('hide');
                            $('#divForecast_Nine, #divForecast_Ten ,#divForecast_Eleven , #divForecast_Twelve, #divForecast_Thirteen,#divForecast_Fourteen,#divForecast_Fifteen,#divForecast_Sixteen').addClass('hide');
                        }
                        else if (Names.length === 9) {
                            $('#divForecast_One, #divForecast_Two, #divForecast_Three, #divForecast_Four, #divForecast_Five, #LCDdivSix, #divForecast_Seven, #LCDdivEight, #LCDdivNine').removeClass('hide');
                            $('#divForecast_Ten ,#divForecast_Eleven , #divForecast_Twelve, #divForecast_Thirteen,#divForecast_Fourteen,#divForecast_Fifteen,#divForecast_Sixteen').addClass('hide');
                        }
                        else if (Names.length === 10) {
                            $('#divForecast_One, #divForecast_Two, #divForecast_Three, #divForecast_Four, #divForecast_Five, #LCDdivSix, #divForecast_Seven, #LCDdivEight, #LCDdivNine').removeClass('hide');
                            $('#divForecast_Eleven, #divForecast_Twelve, #divForecast_Thirteen,#divForecast_Fourteen,#divForecast_Fifteen,#divForecast_Sixteen').addClass('hide');
                        }
                        else if (Names.length === 11) {
                            $('#divForecast_One, #divForecast_Two, #divForecast_Three, #divForecast_Four, #divForecast_Five, #LCDdivSix, #divForecast_Seven, #LCDdivEight, #LCDdivNine').removeClass('hide');
                            $('#divForecast_Twelve, #divForecast_Thirteen,#divForecast_Fourteen,#divForecast_Fifteen,#divForecast_Sixteen').addClass('hide');
                        }
                        else if (Names.length === 12) {
                            $('#divForecast_One, #divForecast_Two, #divForecast_Three, #divForecast_Four, #divForecast_Five, #LCDdivSix, #divForecast_Seven, #LCDdivEight, #LCDdivNine').removeClass('hide');
                            $('#divForecast_Thirteen,#divForecast_Fourteen,#divForecast_Fifteen,#divForecast_Sixteen').addClass('hide');
                        }
                        else if (Names.length === 13) {
                            $('#divForecast_One, #divForecast_Two, #divForecast_Three, #divForecast_Four, #divForecast_Five, #LCDdivSix, #divForecast_Seven, #LCDdivEight, #LCDdivNine').removeClass('hide');
                            $('#divForecast_Fourteen,#divForecast_Fifteen,#divForecast_Sixteen').addClass('hide');
                        }
                        else if (Names.length === 14) {
                            $('#divForecast_One, #divForecast_Two, #divForecast_Three, #divForecast_Four, #divForecast_Five, #LCDdivSix, #divForecast_Seven, #LCDdivEight, #LCDdivNine').removeClass('hide');
                            $('#divForecast_Fifteen,#divForecast_Sixteen').addClass('hide');
                        }
                        else if (Names.length === 15) {
                            $('#divForecast_One, #divForecast_Two, #divForecast_Three, #divForecast_Four, #divForecast_Five, #divForecast_Six, #divForecast_Seven, #divForecast_Eight, #divForecast_Nine, #divForecast_Ten ,#divForecast_Eleven , #divForecast_Twelve, #divForecast_Thirteen,#divForecast_Fourteen,#divForecast_Fifteen,#divForecast_Sixteen').removeClass('hide');
                            $('#divForecast_Sixteen').addClass('hide');
                        }
                        else if (Names.length === 16) {
                            $('#divForecast_One, #divForecast_Two, #divForecast_Three, #divForecast_Four, #divForecast_Five, #divForecast_Six, #divForecast_Seven, #divForecast_Eight, #divForecast_Nine, #divForecast_Ten ,#divForecast_Eleven , #divForecast_Twelve, #divForecast_Thirteen,#divForecast_Fourteen,#divForecast_Fifteen,#divForecast_Sixteen').removeClass('hide');
                        }

                        for (var i in r) {
                            if (i == 0) {
                                if (r[i].intcolour === 1) {
                                    $('#divForecast_One > div.col-forecast').removeClass('alert-danger alert-grey alert-warning');
                                    $('#divForecast_One > div.col-forecast').addClass('alert-success');
                                }
                                else if (r[i].intcolour === 2) {
                                    $('#divForecast_One > div.col-forecast').removeClass('alert-danger alert-success alert-grey');
                                    $('#divForecast_One > div.col-forecast').addClass('alert-warning');
                                }
                                else if (r[i].intcolour === 3) {
                                    $('#divForecast_One > div.col-forecast').removeClass('alert-success alert-grey alert-warning');
                                    $('#divForecast_One > div.col-forecast').addClass('alert-danger');
                                }
                                else if (r[i].intcolour === 4) {
                                    $('#divForecast_One > div.col-forecast').removeClass('alert-danger alert-success alert-warning');
                                    $('#divForecast_One > div.col-forecast').addClass('alert-grey');
                                }
                                $('#lblForecast_FeederName_One').text(r[i].Name);
                                $('#lblForecast_FirstValue_one').text(r[i].Value);
                                $('#lblForecast_SecondValue_one').text(r[i].Value1);
                            }
                            else if (i == 1) {
                                if (r[i].intcolour === 1) {
                                    $('#divForecast_Two > div.col-forecast').removeClass('alert-danger alert-grey alert-warning');
                                    $('#divForecast_Two > div.col-forecast').addClass('alert-success');
                                }
                                else if (r[i].intcolour === 2) {
                                    $('#divForecast_Two > div.col-forecast').removeClass('alert-danger alert-success alert-grey');
                                    $('#divForecast_Two > div.col-forecast').addClass('alert-warning');
                                }
                                else if (r[i].intcolour === 3) {
                                    $('#divForecast_Two > div.col-forecast').removeClass('alert-success alert-grey alert-warning');
                                    $('#divForecast_Two > div.col-forecast').addClass('alert-danger');
                                }
                                else if (r[i].intcolour === 4) {
                                    $('#divForecast_One > div.col-forecast').removeClass('alert-danger alert-success alert-warning');
                                    $('#divForecast_One > div.col-forecast').addClass('alert-grey');
                                }
                                $('#lblForecast_FeederName_Two').text(r[i].Name);
                                $('#lblForecast_FirstValue_two').text(r[i].Value);
                                $('#lblForecast_SecondValue_two').text(r[i].Value1);
                            }
                            else if (i == 2) {
                                if (r[i].intcolour === 1) {
                                    $('#divForecast_Three > div.col-forecast').removeClass('alert-danger alert-grey alert-warning');
                                    $('#divForecast_Three > div.col-forecast').addClass('alert-success');
                                }
                                else if (r[i].intcolour === 2) {
                                    $('#divForecast_Three > div.col-forecast').removeClass('alert-danger alert-success alert-grey');
                                    $('#divForecast_Three > div.col-forecast').addClass('alert-warning');
                                }
                                else if (r[i].intcolour === 3) {
                                    $('#divForecast_Three > div.col-forecast').removeClass('alert-success alert-grey alert-warning');
                                    $('#divForecast_Three > div.col-forecast').addClass('alert-danger');
                                }
                                else if (r[i].intcolour === 4) {
                                    $('#divForecast_Three > div.col-forecast').removeClass('alert-danger alert-success alert-warning');
                                    $('#divForecast_Three > div.col-forecast').addClass('alert-grey');
                                }
                                $('#lblForecast_FeederName_Three').text(r[i].Name);
                                $('#lblForecast_FirstValue_three').text(r[i].Value);
                                $('#lblForecast_SecondValue_three').text(r[i].Value1);
                            }
                            else if (i == 3) {
                                if (r[i].intcolour === 1) {
                                    $('#divForecast_Four > div.col-forecast').removeClass('alert-danger alert-grey alert-warning');
                                    $('#divForecast_Four > div.col-forecast').addClass('alert-success');
                                }
                                else if (r[i].intcolour === 2) {
                                    $('#divForecast_Four > div.col-forecast').removeClass('alert-danger alert-success alert-grey');
                                    $('#divForecast_Four > div.col-forecast').addClass('alert-warning');
                                }
                                else if (r[i].intcolour === 3) {
                                    $('#divForecast_Four > div.col-forecast').removeClass('alert-success alert-grey alert-warning');
                                    $('#divForecast_Four > div.col-forecast').addClass('alert-danger');
                                }
                                else if (r[i].intcolour === 4) {
                                    $('#divForecast_Four > div.col-forecast').removeClass('alert-danger alert-success alert-warning');
                                    $('#divForecast_Four > div.col-forecast').addClass('alert-grey');
                                }
                                $('#lblForecast_FeederName_Four').text(r[i].Name);
                                $('#lblForecast_FirstValue_four').text(r[i].Value);
                                $('#lblForecast_SecondValue_four').text(r[i].Value1);
                            }
                            else if (i == 4) {
                                if (r[i].intcolour === 1) {
                                    $('#divForecast_Five > div.col-forecast').removeClass('alert-danger alert-grey alert-warning');
                                    $('#divForecast_Five > div.col-forecast').addClass('alert-success');
                                }
                                else if (r[i].intcolour === 2) {
                                    $('#divForecast_Five > div.col-forecast').removeClass('alert-danger alert-success alert-grey');
                                    $('#divForecast_Five > div.col-forecast').addClass('alert-warning');
                                }
                                else if (r[i].intcolour === 3) {
                                    $('#divForecast_Five > div.col-forecast').removeClass('alert-success alert-grey alert-warning');
                                    $('#divForecast_Five > div.col-forecast').addClass('alert-danger');
                                }
                                else if (r[i].intcolour === 4) {
                                    $('#divForecast_Five > div.col-forecast').removeClass('alert-danger alert-success alert-warning');
                                    $('#divForecast_Five > div.col-forecast').addClass('alert-grey');
                                }
                                $('#lblForecast_FeederName_Five').text(r[i].Name);
                                $('#lblForecast_FirstValue_five').text(r[i].Value);
                                $('#lblForecast_SecondValue_five').text(r[i].Value1);
                            }
                            else if (i == 5) {
                                if (r[i].intcolour === 1) {
                                    $('#divForecast_Six > div.col-forecast').removeClass('alert-danger alert-grey alert-warning');
                                    $('#divForecast_Six > div.col-forecast').addClass('alert-success');
                                }
                                else if (r[i].intcolour === 2) {
                                    $('#divForecast_Six > div.col-forecast').removeClass('alert-danger alert-success alert-grey');
                                    $('#divForecast_Six > div.col-forecast').addClass('alert-warning');
                                }
                                else if (r[i].intcolour === 3) {
                                    $('#divForecast_Six > div.col-forecast').removeClass('alert-success alert-grey alert-warning');
                                    $('#divForecast_Six > div.col-forecast').addClass('alert-danger');
                                }
                                else if (r[i].intcolour === 4) {
                                    $('#divForecast_Six > div.col-forecast').removeClass('alert-danger alert-success alert-warning');
                                    $('#divForecast_Six > div.col-forecast').addClass('alert-grey');
                                }
                                $('#lblForecast_FeederName_Six').text(r[i].Name);
                                $('#lblForecast_FirstValue_six').text(r[i].Value);
                                $('#lblForecast_SecondValue_six').text(r[i].Value1);
                            }
                            else if (i == 6) {
                                if (r[i].intcolour === 1) {
                                    $('#divForecast_Seven > div.col-forecast').removeClass('alert-danger alert-grey alert-warning');
                                    $('#divForecast_Seven > div.col-forecast').addClass('alert-success');
                                }
                                else if (r[i].intcolour === 2) {
                                    $('#divForecast_Seven > div.col-forecast').removeClass('alert-danger alert-success alert-grey');
                                    $('#divForecast_Seven > div.col-forecast').addClass('alert-warning');
                                }
                                else if (r[i].intcolour === 3) {
                                    $('#divForecast_Seven > div.col-forecast').removeClass('alert-success alert-grey alert-warning');
                                    $('#divForecast_Seven > div.col-forecast').addClass('alert-danger');
                                }
                                else if (r[i].intcolour === 4) {
                                    $('#divForecast_Seven > div.col-forecast').removeClass('alert-danger alert-success alert-warning');
                                    $('#divForecast_Seven > div.col-forecast').addClass('alert-grey');
                                }
                                $('#lblForecast_FeederName_Seven').text(r[i].Name);
                                $('#lblForecast_FirstValue_seven').text(r[i].Value);
                                $('#lblForecast_SecondValue_seven').text(r[i].Value1);
                            }
                            else if (i == 7) {
                                if (r[i].intcolour === 1) {
                                    $('#divForecast_Eight > div.col-forecast').removeClass('alert-danger alert-grey alert-warning');
                                    $('#divForecast_Eight > div.col-forecast').addClass('alert-success');
                                }
                                else if (r[i].intcolour === 2) {
                                    $('#divForecast_Eight > div.col-forecast').removeClass('alert-danger alert-success alert-grey');
                                    $('#divForecast_Eight > div.col-forecast').addClass('alert-warning');
                                }
                                else if (r[i].intcolour === 3) {
                                    $('#divForecast_Eight > div.col-forecast').removeClass('alert-success alert-grey alert-warning');
                                    $('#divForecast_Eight > div.col-forecast').addClass('alert-danger');
                                }
                                else if (r[i].intcolour === 4) {
                                    $('#divForecast_Eight > div.col-forecast').removeClass('alert-danger alert-success alert-warning');
                                    $('#divForecast_Eight > div.col-forecast').addClass('alert-grey');
                                }
                                $('#lblForecast_FeederName_Eight').text(r[i].Name);
                                $('#lblForecast_FirstValue_eight').text(r[i].Value);
                                $('#lblForecast_SecondValue_eight').text(r[i].Value1);
                            }
                            else if (i == 8) {
                                if (r[i].intcolour === 1) {
                                    $('#divForecast_Nine > div.col-forecast').removeClass('alert-danger alert-grey alert-warning');
                                    $('#divForecast_Nine > div.col-forecast').addClass('alert-success');
                                }
                                else if (r[i].intcolour === 2) {
                                    $('#divForecast_Nine > div.col-forecast').removeClass('alert-danger alert-success alert-grey');
                                    $('#divForecast_Nine > div.col-forecast').addClass('alert-warning');
                                }
                                else if (r[i].intcolour === 3) {
                                    $('#divForecast_Nine > div.col-forecast').removeClass('alert-success alert-grey alert-warning');
                                    $('#divForecast_Nine > div.col-forecast').addClass('alert-danger');
                                }
                                else if (r[i].intcolour === 4) {
                                    $('#divForecast_Nine > div.col-forecast').removeClass('alert-danger alert-success alert-warning');
                                    $('#divForecast_Nine > div.col-forecast').addClass('alert-grey');
                                }
                                $('#lblForecast_FeederName_Nine').text(r[i].Name);
                                $('#lblForecast_FirstValue_nine').text(r[i].Value);
                                $('#lblForecast_SecondValue_nine').text(r[i].Value1);
                            }
                            else if (i == 9) {
                                if (r[i].intcolour === 1) {
                                    $('#divForecast_Ten > div.col-forecast').removeClass('alert-danger alert-grey alert-warning');
                                    $('#divForecast_Ten > div.col-forecast').addClass('alert-success');
                                }
                                else if (r[i].intcolour === 2) {
                                    $('#divForecast_Ten > div.col-forecast').removeClass('alert-danger alert-success alert-grey');
                                    $('#divForecast_Ten > div.col-forecast').addClass('alert-warning');
                                }
                                else if (r[i].intcolour === 3) {
                                    $('#divForecast_Ten > div.col-forecast').removeClass('alert-success alert-grey alert-warning');
                                    $('#divForecast_Ten > div.col-forecast').addClass('alert-danger');
                                }
                                else if (r[i].intcolour === 4) {
                                    $('#divForecast_Ten > div.col-forecast').removeClass('alert-danger alert-success alert-warning');
                                    $('#divForecast_Ten > div.col-forecast').addClass('alert-grey');
                                }
                                $('#lblForecast_FeederName_Ten').text(r[i].Name);
                                $('#lblForecast_FirstValue_ten').text(r[i].Value);
                                $('#lblForecast_SecondValue_ten').text(r[i].Value1);
                            }
                            else if (i == 10) {
                                if (r[i].intcolour === 1) {
                                    $('#divForecast_Eleven > div.col-forecast').removeClass('alert-danger alert-grey alert-warning');
                                    $('#divForecast_Eleven > div.col-forecast').addClass('alert-success');
                                }
                                else if (r[i].intcolour === 2) {
                                    $('#divForecast_Eleven > div.col-forecast').removeClass('alert-danger alert-success alert-grey');
                                    $('#divForecast_Eleven > div.col-forecast').addClass('alert-warning');
                                }
                                else if (r[i].intcolour === 3) {
                                    $('#divForecast_Eleven > div.col-forecast').removeClass('alert-success alert-grey alert-warning');
                                    $('#divForecast_Eleven > div.col-forecast').addClass('alert-danger');
                                }
                                else if (r[i].intcolour === 4) {
                                    $('#divForecast_Eleven > div.col-forecast').removeClass('alert-danger alert-success alert-warning');
                                    $('#divForecast_Eleven > div.col-forecast').addClass('alert-grey');
                                }
                                $('#lblForecast_FeederName_Eleven').text(r[i].Name);
                                $('#lblForecast_FirstValue_eleven').text(r[i].Value);
                                $('#lblForecast_SecondValue_eleven').text(r[i].Value1);
                            }
                            else if (i == 11) {
                                if (r[i].intcolour === 1) {
                                    $('#divForecast_Twelve > div.col-forecast').removeClass('alert-danger alert-grey alert-warning');
                                    $('#divForecast_Twelve > div.col-forecast').addClass('alert-success');
                                }
                                else if (r[i].intcolour === 2) {
                                    $('#divForecast_Twelve > div.col-forecast').removeClass('alert-danger alert-success alert-grey');
                                    $('#divForecast_Twelve > div.col-forecast').addClass('alert-warning');
                                }
                                else if (r[i].intcolour === 3) {
                                    $('#divForecast_Twelve > div.col-forecast').removeClass('alert-success alert-grey alert-warning');
                                    $('#divForecast_Twelve > div.col-forecast').addClass('alert-danger');
                                }
                                else if (r[i].intcolour === 4) {
                                    $('#divForecast_Twelve > div.col-forecast').removeClass('alert-danger alert-success alert-warning');
                                    $('#divForecast_Twelve > div.col-forecast').addClass('alert-grey');
                                }
                                $('#lblForecast_FeederName_Twelve').text(r[i].Name);
                                $('#lblForecast_FirstValue_twelve').text(r[i].Value);
                                $('#lblForecast_SecondValue_twelve').text(r[i].Value1);
                            }
                            else if (i == 12) {
                                if (r[i].intcolour === 1) {
                                    $('#divForecast_Thirteen > div.col-forecast').removeClass('alert-danger alert-grey alert-warning');
                                    $('#divForecast_Thirteen > div.col-forecast').addClass('alert-success');
                                }
                                else if (r[i].intcolour === 2) {
                                    $('#divForecast_Thirteen > div.col-forecast').removeClass('alert-danger alert-success alert-grey');
                                    $('#divForecast_Thirteen > div.col-forecast').addClass('alert-warning');
                                }
                                else if (r[i].intcolour === 3) {
                                    $('#divForecast_Thirteen > div.col-forecast').removeClass('alert-success alert-grey alert-warning');
                                    $('#divForecast_Thirteen > div.col-forecast').addClass('alert-danger');
                                }
                                else if (r[i].intcolour === 4) {
                                    $('#divForecast_Thirteen > div.col-forecast').removeClass('alert-danger alert-success alert-warning');
                                    $('#divForecast_Thirteen > div.col-forecast').addClass('alert-grey');
                                }
                                $('#lblForecast_FeederName_Thirteen').text(r[i].Name);
                                $('#lblForecast_FirstValue_thirteen').text(r[i].Value);
                                $('#lblForecast_SecondValue_thirteen').text(r[i].Value1);
                            }
                            else if (i == 13) {
                                if (r[i].intcolour === 1) {
                                    $('#divForecast_Fourteen > div.col-forecast').removeClass('alert-danger alert-grey alert-warning');
                                    $('#divForecast_Fourteen > div.col-forecast').addClass('alert-success');
                                }
                                else if (r[i].intcolour === 2) {
                                    $('#divForecast_Fourteen > div.col-forecast').removeClass('alert-danger alert-success alert-grey');
                                    $('#divForecast_Fourteen > div.col-forecast').addClass('alert-warning');
                                }
                                else if (r[i].intcolour === 3) {
                                    $('#divForecast_Fourteen > div.col-forecast').removeClass('alert-success alert-grey alert-warning');
                                    $('#divForecast_Fourteen > div.col-forecast').addClass('alert-danger');
                                }
                                else if (r[i].intcolour === 4) {
                                    $('#divForecast_Fourteen > div.col-forecast').removeClass('alert-danger alert-success alert-warning');
                                    $('#divForecast_Fourteen > div.col-forecast').addClass('alert-grey');
                                }
                                $('#lblForecast_FeederName_Fourteen').text(r[i].Name);
                                $('#lblForecast_FirstValue_fourteen').text(r[i].Value);
                                $('#lblForecast_SecondValue_fourteen').text(r[i].Value1);
                            }
                            else if (i == 14) {
                                if (r[i].intcolour === 1) {
                                    $('#divForecast_Fifteen > div.col-forecast').removeClass('alert-danger alert-grey alert-warning');
                                    $('#divForecast_Fifteen > div.col-forecast').addClass('alert-success');
                                }
                                else if (r[i].intcolour === 2) {
                                    $('#divForecast_Fifteen > div.col-forecast').removeClass('alert-danger alert-success alert-grey');
                                    $('#divForecast_Fifteen > div.col-forecast').addClass('alert-warning');
                                }
                                else if (r[i].intcolour === 3) {
                                    $('#divForecast_Fifteen > div.col-forecast').removeClass('alert-success alert-grey alert-warning');
                                    $('#divForecast_Fifteen > div.col-forecast').addClass('alert-danger');
                                }
                                else if (r[i].intcolour === 4) {
                                    $('#divForecast_Fifteen > div.col-forecast').removeClass('alert-danger alert-success alert-warning');
                                    $('#divForecast_Fifteen > div.col-forecast').addClass('alert-grey');
                                }
                                $('#lblForecast_FeederName_Fifteen').text(r[i].Name);
                                $('#lblForecast_FirstValue_fifteen').text(r[i].Value);
                                $('#lblForecast_SecondValue_fifteen').text(r[i].Value1);
                            }
                            else if (i == 15) {
                                if (r[i].intcolour === 1) {
                                    $('#divForecast_Sixteen > div.col-forecast').removeClass('alert-danger alert-grey alert-warning');
                                    $('#divForecast_Sixteen > div.col-forecast').addClass('alert-success');
                                }
                                else if (r[i].intcolour === 2) {
                                    $('#divForecast_Sixteen > div.col-forecast').removeClass('alert-danger alert-success alert-grey');
                                    $('#divForecast_Sixteen > div.col-forecast').addClass('alert-warning');
                                }
                                else if (r[i].intcolour === 3) {
                                    $('#divForecast_Sixteen > div.col-forecast').removeClass('alert-success alert-grey alert-warning');
                                    $('#divForecast_Sixteen > div.col-forecast').addClass('alert-danger');
                                }
                                else if (r[i].intcolour === 4) {
                                    $('#divForecast_Sixteen > div.col-forecast').removeClass('alert-danger alert-success alert-warning');
                                    $('#divForecast_Sixteen > div.col-forecast').addClass('alert-grey');
                                }
                                $('#lblForecast_FeederName_Sixteen').text(r[i].Name);
                                $('#lblForecast_FirstValue_sixteen').text(r[i].Value);
                                $('#lblForecast_SecondValue_sixteen').text(r[i].Value1);
                            }

                        }


                    }
                    else {

                    }
                }
            });
        }
    </script>

    <script type="text/javascript">
        function drawensmart_lcd_realtime() {
            var pData = [];
            var e = document.getElementById("ddl_ensmart_lcd_feders");
            var e1 = document.getElementById("ddl_ensmart_lcd_params");
            pData[0] = $('#hdnMeterSanctionDemand').val();
            pData[1] = $('#hdnCustomerID').val();
            pData[2] = $('#hdnCustomerDB').val();
            pData[3] = $('#hdnFeedersID').val();
            pData[4] = $('#hdnFeedersName').val();
            pData[5] = $('#hdnParameterID').val();
            pData[6] = $('#hdnParamName').val();
            pData[7] = $('#hdnparamKMG').val();
            pData[8] = $('#hdnParamAlias').val();
            pData[9] = $('#hdnparamDecimals').val();
            pData[12] = $('#hdnUpldtime').val();
            pData[13] = e.options[e.selectedIndex].value;
            pData[14] = e1.options[e1.selectedIndex].value;
            var jsonData = JSON.stringify({ pData: pData });
            $.ajax({
                type: "POST",
                url: "WebFCMAPI/smartfiFCM_realtime.asmx/get_LCD_demand",
                data: jsonData,
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (r) {
                    r = r.d;
                    $('#loadingmsg, #loadingover').addClass('hide');
                    var MeterName = [];
                    var ParamName = [];
                    var Names = [];
                    var data = [];
                    var serprm = [];
                    var prNames;
                    var Myparamlst = "";
                    var presentDate;
                    var listData = [];
                    ParamName = Myparamlst.split(",");
                    prNames = r[0].prmName;
                    serprm = prNames.split(",");

                    presentDate = r[0].LastUpdate;
                    //$('#lbllcdlastupdatedat').text(presentDate);
                    if (r.length > 0) {
                        for (var i in r) {
                            var serie = new Array(r[i].Name);
                            Names.push(serie);
                        }
                        for (var i in r) {
                            var serie = new Array(r[i].Value);
                            data.push(serie);
                        }
                        for (var i = 0; i < serprm.length; i++) {
                            var serie = serprm[i];
                            listData.push(serie);
                        }
                        if (Names.length === 0) {
                            $('#divLCD_One, #divLCD_Two, #divLCD_Three, #divLCD_Four, #divLCD_Five, #divLCD_Six, #divLCD_Seven, #divLCD_Eight').addClass('hide');
                        }
                        else if (Names.length === 1) {
                            $('#divLCD_One').removeClass('hide');
                            $('#divLCD_Two, #divLCD_Three, #divLCD_Four, #divLCD_Five, #divLCD_Six, #divLCD_Seven, #divLCD_Eight').addClass('hide');
                        }
                        else if (Names.length === 2) {
                            $('#divLCD_One, #divLCD_Two').removeClass('hide');
                            $('#divLCD_Three, #divLCD_Four, #divLCD_Five, #divLCD_Six, #divLCD_Seven, #divLCD_Eight').addClass('hide');
                        }
                        else if (Names.length === 3) {
                            $('#divLCD_One, #divLCD_Two, #divLCD_Three').removeClass('hide');
                            $('#divLCD_Four, #divLCD_Five, #divLCD_Six, #divLCD_Seven, #divLCD_Eight').addClass('hide');
                        }
                        else if (Names.length === 4) {
                            $('#divLCD_One, #divLCD_Two, #divLCD_Three, #divLCD_Four').removeClass('hide');
                            $('#divLCD_Five, #divLCD_Six, #divLCD_Seven, #divLCD_Eight').addClass('hide');
                        }
                        else if (Names.length === 5) {
                            $('#divLCD_One, #divLCD_Two, #divLCD_Three, #divLCD_Four, #divLCD_Five').removeClass('hide');
                            $('#divLCD_Six, #divLCD_Seven, #divLCD_Eight').addClass('hide');
                        }
                        else if (Names.length === 6) {
                            $('#divLCD_One, #divLCD_Two, #divLCD_Three, #divLCD_Four, #divLCD_Five, #divLCD_Six').removeClass('hide');
                            $('#divLCD_Seven, #divLCD_Eight').addClass('hide');
                        }
                        else if (Names.length === 7) {
                            $('#divLCD_One, #divLCD_Two, #divLCD_Three, #divLCD_Four, #divLCD_Five, #divLCD_Six, #divLCD_Seven').removeClass('hide');
                            $('#divLCD_Eight').addClass('hide');
                        }
                        else if (Names.length === 8) {
                            $('#divLCD_One, #divLCD_Two, #divLCD_Three, #divLCD_Four, #divLCD_Five, #divLCD_Six, #divLCD_Seven, #divLCD_Eight').removeClass('hide');
                        }

                        var parSt = [];
                        var titlenma;
                        for (var i = 0; i < data.length; i++) {
                            var datast = "str ," + data[i];
                            ParamName = datast.split(',');
                            var s = "" + Names[i];
                            var lengtdh = s.length;
                            var length = 19;

                            if (lengtdh > 19) {
                                titlenma = s.substr(0, length);
                            }
                            else {
                                titlenma = Names[i];
                            }
                            if (i === 0) {
                                if (ParamName[2] === "Online") {
                                    $('#divLCD_One > div.container-mon > div.screen').removeClass('offline nocomm noload');
                                    $('#divLCD_One > div.container-mon > div.screen').addClass('online');
                                }
                                else if (ParamName[2] === "Offline") {
                                    $('#divLCD_One > div.container-mon > div.screen').removeClass('online nocomm noload');
                                    $('#divLCD_One > div.container-mon > div.screen').addClass('offline');
                                }
                                else if (ParamName[2] === "Noload") {
                                    $('#divLCD_One > div.container-mon > div.screen').removeClass('online nocomm offline');
                                    $('#divLCD_One > div.container-mon > div.screen').addClass('noload');
                                }
                                else if (ParamName[2] === "Off") {
                                    $('#divLCD_One > div.container-mon > div.screen').removeClass('online offline nocomm');
                                    $('#divLCD_One > div.container-mon > div.screen').addClass('nocomm');
                                }
                                $('#LCDlblOne_ParamValue_One').text(ParamName[3]);
                                $('#LCDlblOne_ParamValue_Two').text(ParamName[4]);
                                $('#LCDlblOne_ParamValue_Three').text(ParamName[5]);
                                $('#LCDlblOne_ParamValue_Four').text(ParamName[6]);
                                $('#LCDlblOne_Param_One').text(listData[2]);
                                $('#LCDlblOne_Param_Two').text(listData[3]);
                                $('#LCDlblOne_Param_Three').text(listData[4]);
                                $('#LCDlblOne_Param_Four').text(listData[5]);
                                $('#LCDlbl_Feeder_One').text(titlenma);
                            }
                            else if (i === 1) {
                                if (ParamName[2] === "Online") {
                                    $('#divLCD_Two > div.container-mon > div.screen').removeClass('offline nocomm noload');
                                    $('#divLCD_Two > div.container-mon > div.screen').addClass('online');
                                }
                                else if (ParamName[2] === "Offline") {
                                    $('#divLCD_Two > div.container-mon > div.screen').removeClass('online nocomm noload');
                                    $('#divLCD_Two > div.container-mon > div.screen').addClass('offline');
                                }
                                else if (ParamName[2] === "Noload") {
                                    $('#divLCD_Two > div.container-mon > div.screen').removeClass('online nocomm offline');
                                    $('#divLCD_Two > div.container-mon > div.screen').addClass('noload');
                                }
                                else if (ParamName[2] === "Off") {
                                    $('#divLCD_Two > div.container-mon > div.screen').removeClass('online offline nocomm');
                                    $('#divLCD_Two > div.container-mon > div.screen').addClass('nocomm');
                                }
                                $('#LCDlblTwo_ParamValue_One').text(ParamName[3]);
                                $('#LCDlblTwo_ParamValue_Two').text(ParamName[4]);
                                $('#LCDlblTwo_ParamValue_Three').text(ParamName[5]);
                                $('#LCDlblTwo_ParamValue_Four').text(ParamName[6]);
                                $('#LCDlblTwo_Param_One').text(listData[2]);
                                $('#LCDlblTwo_Param_Two').text(listData[3]);
                                $('#LCDlblTwo_Param_Three').text(listData[4]);
                                $('#LCDlblTwo_Param_Four').text(listData[5]);
                                $('#LCDlbl_Feeder_Two').text(titlenma);
                            }
                            else if (i === 2) {
                                if (ParamName[2] === "Online") {
                                    $('#divLCD_Three > div.container-mon > div.screen').removeClass('offline nocomm noload');
                                    $('#divLCD_Three > div.container-mon > div.screen').addClass('online');
                                }
                                else if (ParamName[2] === "Offline") {
                                    $('#divLCD_Three > div.container-mon > div.screen').removeClass('online nocomm noload');
                                    $('#divLCD_Three > div.container-mon > div.screen').addClass('offline');
                                }
                                else if (ParamName[2] === "Noload") {
                                    $('#divLCD_Three > div.container-mon > div.screen').removeClass('online nocomm offline');
                                    $('#divLCD_Three > div.container-mon > div.screen').addClass('noload');
                                }
                                else if (ParamName[2] === "Off") {
                                    $('#divLCD_Three > div.container-mon > div.screen').removeClass('online offline nocomm');
                                    $('#divLCD_Three > div.container-mon > div.screen').addClass('nocomm');
                                }
                                $('#LCDlblThree_ParamValue_One').text(ParamName[3]);
                                $('#LCDlblThree_ParamValue_Two').text(ParamName[4]);
                                $('#LCDlblThree_ParamValue_Three').text(ParamName[5]);
                                $('#LCDlblThree_ParamValue_Four').text(ParamName[6]);
                                $('#LCDlblThree_Param_One').text(listData[2]);
                                $('#LCDlblThree_Param_Two').text(listData[3]);
                                $('#LCDlblThree_Param_Three').text(listData[4]);
                                $('#LCDlblThree_Param_Four').text(listData[5]);
                                $('#LCDlbl_Feeder_Three').text(titlenma);
                            }
                            else if (i === 3) {
                                if (ParamName[2] === "Online") {
                                    $('#divLCD_Four > div.container-mon > div.screen').removeClass('offline nocomm noload');
                                    $('#divLCD_Four > div.container-mon > div.screen').addClass('online');
                                }
                                else if (ParamName[2] === "Offline") {
                                    $('#divLCD_Four > div.container-mon > div.screen').removeClass('online nocomm noload');
                                    $('#divLCD_Four > div.container-mon > div.screen').addClass('offline');
                                }
                                else if (ParamName[2] === "Noload") {
                                    $('#divLCD_Four > div.container-mon > div.screen').removeClass('online nocomm offline');
                                    $('#divLCD_Four > div.container-mon > div.screen').addClass('noload');
                                }
                                else if (ParamName[2] === "Off") {
                                    $('#divLCD_Four > div.container-mon > div.screen').removeClass('online offline nocomm');
                                    $('#divLCD_Four > div.container-mon > div.screen').addClass('nocomm');
                                }
                                $('#LCDlblFour_ParamValue_One').text(ParamName[3]);
                                $('#LCDlblFour_ParamValue_Two').text(ParamName[4]);
                                $('#LCDlblFour_ParamValue_Three').text(ParamName[5]);
                                $('#LCDlblFour_ParamValue_Four').text(ParamName[6]);
                                $('#LCDlblFour_Param_One').text(listData[2]);
                                $('#LCDlblFour_Param_Two').text(listData[3]);
                                $('#LCDlblFour_Param_Three').text(listData[4]);
                                $('#LCDlblFour_Param_Four').text(listData[5]);
                                $('#LCDlbl_Feeder_Four').text(titlenma);
                            }
                            else if (i === 4) {
                                if (ParamName[2] === "Online") {
                                    $('#divLCD_Five > div.container-mon > div.screen').removeClass('offline nocomm noload');
                                    $('#divLCD_Five > div.container-mon > div.screen').addClass('online');
                                }
                                else if (ParamName[2] === "Offline") {
                                    $('#divLCD_Five > div.container-mon > div.screen').removeClass('online nocomm noload');
                                    $('#divLCD_Five > div.container-mon > div.screen').addClass('offline');
                                }
                                else if (ParamName[2] === "Noload") {
                                    $('#divLCD_Five > div.container-mon > div.screen').removeClass('online nocomm offline');
                                    $('#divLCD_Five > div.container-mon > div.screen').addClass('noload');
                                }
                                else if (ParamName[2] === "Off") {
                                    $('#divLCD_Five > div.container-mon > div.screen').removeClass('online offline nocomm');
                                    $('#divLCD_Five > div.container-mon > div.screen').addClass('nocomm');
                                }
                                $('#LCDlblFive_ParamValue_One').text(ParamName[3]);
                                $('#LCDlblFive_ParamValue_Two').text(ParamName[4]);
                                $('#LCDlblFive_ParamValue_Three').text(ParamName[5]);
                                $('#LCDlblFive_ParamValue_Four').text(ParamName[6]);
                                $('#LCDlblFive_Param_One').text(listData[2]);
                                $('#LCDlblFive_Param_Two').text(listData[3]);
                                $('#LCDlblFive_Param_Three').text(listData[4]);
                                $('#LCDlblFive_Param_Four').text(listData[5]);
                                $('#LCDlbl_Feeder_Five').text(titlenma);
                            }
                            else if (i === 5) {
                                if (ParamName[2] === "Online") {
                                    $('#divLCD_Six > div.container-mon > div.screen').removeClass('offline nocomm noload');
                                    $('#divLCD_Six > div.container-mon > div.screen').addClass('online');
                                }
                                else if (ParamName[2] === "Offline") {
                                    $('#divLCD_Six > div.container-mon > div.screen').removeClass('online nocomm noload');
                                    $('#divLCD_Six > div.container-mon > div.screen').addClass('offline');
                                }
                                else if (ParamName[2] === "Noload") {
                                    $('#divLCD_Six > div.container-mon > div.screen').removeClass('online nocomm offline');
                                    $('#divLCD_Six > div.container-mon > div.screen').addClass('noload');
                                }
                                else if (ParamName[2] === "Off") {
                                    $('#divLCD_Six > div.container-mon > div.screen').removeClass('online offline nocomm');
                                    $('#divLCD_Six > div.container-mon > div.screen').addClass('nocomm');
                                }
                                $('#LCDlblSix_ParamValue_One').text(ParamName[3]);
                                $('#LCDlblSix_ParamValue_Two').text(ParamName[4]);
                                $('#LCDlblSix_ParamValue_Three').text(ParamName[5]);
                                $('#LCDlblSix_ParamValue_Four').text(ParamName[6]);
                                $('#LCDlblSix_Param_One').text(listData[2]);
                                $('#LCDlblSix_Param_Two').text(listData[3]);
                                $('#LCDlblSix_Param_Three').text(listData[4]);
                                $('#LCDlblSix_Param_Four').text(listData[5]);
                                $('#LCDlbl_Feeder_Six').text(titlenma);
                            }
                            else if (i === 6) {
                                if (ParamName[2] === "Online") {
                                    $('#divLCD_Seven > div.container-mon > div.screen').removeClass('offline nocomm noload');
                                    $('#divLCD_Seven > div.container-mon > div.screen').addClass('online');
                                }
                                else if (ParamName[2] === "Offline") {
                                    $('#divLCD_Seven > div.container-mon > div.screen').removeClass('online nocomm noload');
                                    $('#divLCD_Seven > div.container-mon > div.screen').addClass('offline');
                                }
                                else if (ParamName[2] === "Noload") {
                                    $('#divLCD_Seven > div.container-mon > div.screen').removeClass('online nocomm offline');
                                    $('#divLCD_Seven > div.container-mon > div.screen').addClass('noload');
                                }
                                else if (ParamName[2] === "Off") {
                                    $('#divLCD_Seven > div.container-mon > div.screen').removeClass('online offline nocomm');
                                    $('#divLCD_Seven > div.container-mon > div.screen').addClass('nocomm');
                                }
                                $('#LCDlblSeven_ParamValue_One').text(ParamName[3]);
                                $('#LCDlblSeven_ParamValue_Two').text(ParamName[4]);
                                $('#LCDlblSeven_ParamValue_Three').text(ParamName[5]);
                                $('#LCDlblSeven_ParamValue_Four').text(ParamName[6]);
                                $('#LCDlblSeven_Param_One').text(listData[2]);
                                $('#LCDlblSeven_Param_Two').text(listData[3]);
                                $('#LCDlblSeven_Param_Three').text(listData[4]);
                                $('#LCDlblSeven_Param_Four').text(listData[5]);
                                $('#LCDlbl_Feeder_Seven').text(titlenma);
                            }
                            else if (i === 7) {
                                if (ParamName[2] === "Online") {
                                    $('#divLCD_Eight > div.container-mon > div.screen').removeClass('offline nocomm noload');
                                    $('#divLCD_Eight > div.container-mon > div.screen').addClass('online');
                                }
                                else if (ParamName[2] === "Offline") {
                                    $('#divLCD_Eight > div.container-mon > div.screen').removeClass('online nocomm noload');
                                    $('#divLCD_Eight > div.container-mon > div.screen').addClass('offline');
                                }
                                else if (ParamName[2] === "Noload") {
                                    $('#divLCD_Eight > div.container-mon > div.screen').removeClass('online nocomm offline');
                                    $('#divLCD_Eight > div.container-mon > div.screen').addClass('noload');
                                }
                                else if (ParamName[2] === "Off") {
                                    $('#divLCD_Eight > div.container-mon > div.screen').removeClass('online offline nocomm');
                                    $('#divLCD_Eight > div.container-mon > div.screen').addClass('nocomm');
                                }
                                $('#LCDlblEight_ParamValue_One').text(ParamName[3]);
                                $('#LCDlblEight_ParamValue_Two').text(ParamName[4]);
                                $('#LCDlblEight_ParamValue_Three').text(ParamName[5]);
                                $('#LCDlblEight_ParamValue_Four').text(ParamName[6]);
                                $('#LCDlblEight_Param_One').text(listData[2]);
                                $('#LCDlblEight_Param_Two').text(listData[3]);
                                $('#LCDlblEight_Param_Three').text(listData[4]);
                                $('#LCDlblEight_Param_Four').text(listData[5]);
                                $('#LCDlbl_Feeder_Eight').text(titlenma);
                            }
                        }
                    }
                    else {

                    }
                }
            });
        }
    </script>

  
    <script type="text/javascript">
        function ensmart_realtimematrix() {
            var pData = [];
            pData[0] = $('#hdnMeterSanctionDemand').val();
            pData[1] = $('#hdnCustomerID').val();
            pData[2] = $('#hdnCustomerDB').val();
            pData[3] = $('#hdnFeedersID').val();
            pData[4] = $('#hdnFeedersName').val();
            pData[5] = $('#hdnParameterID').val();
            pData[6] = $('#hdnParamName').val();
            pData[7] = $('#hdnparamKMG').val();
            pData[8] = $('#hdnParamAlias').val();
            pData[9] = $('#hdnparamDecimals').val();
            pData[12] = $('#hdnUpldtime').val();
            var jsonData = JSON.stringify({ pData: pData });
            $.ajax({
                type: "POST",
                url: "WebFCMAPI/smartfiFCM_matrix.asmx/matrix_table",
                data: jsonData,
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (r) {
                    r = r.d;
                    var MeterName = [];
                    var ParamName = [];
                    var Names = [];
                    var data = [];
                    var serprm = [];
                    var prNames;
                    var Myparamlst = "";
                    var presentDate;
                    ParamName = Myparamlst.split(",");

                    if (r.length != 0) {
                        for (var i in r) {
                            var serie = new Array(r[i].Name);
                            Names.push(serie);
                        }
                        presentDate = r[0].LastUpdate;
                        prNames = r[0].prmName;
                        serprm = prNames.split(",");
                        for (var i in r) {
                            var serie = new Array(r[i].Value);
                            data.push(serie);
                        }
                        var listData = [];
                        for (var i = 0; i < serprm.length; i++) {
                            var serie = serprm[i];
                            listData.push(serie);
                        }

                    }
                    else {

                    }
                    if (r.length == 0) {
                        // $('#lblhistoriantableMeterName').text("No Logs Found");
                        var table = $("<table />");
                        var columnCount = 1;
                        //Add the header row.
                        var row = $(table[0].insertRow(-1));
                        for (var i = 0; i < 2; i++) {
                            var headerCell = $("<th />");
                            headerCell.html("No Data Found");
                            row.append(headerCell);
                        }
                        var dvTable = $("#tblmatrixdashboard");
                        dvTable.html("");
                        dvTable.append(table);
                    }
                    else {
                        var table = $("<table />");
                        //table[0].border = "1";
                        //table.addClass('fixed-header-column table');
                        var columnCount = listData.length;
                        var row = $(table[0].insertRow(-1));
                        for (var i = 0; i < columnCount; i++) {
                            var headerCell;
                            if (columnCount == (i - 1)) {
                                headerCell = $("<tr/><th/><thead/>");
                            }
                            else {
                                headerCell = $("<th />");
                            }

                            if (i == 2) {
                                headerCell.html(listData[i] + " [<b>m3/Hr </b>]");
                                row.append(headerCell);
                            }
                            else if (i == 3) {
                                headerCell.html(listData[i] + " [<b>m3</b>]");
                                row.append(headerCell);
                            }
                            else {
                                headerCell.html(listData[i]);
                                row.append(headerCell);
                            }
                        }
                        var parSt = [];
                        for (var i = 0; i < data.length; i++) {

                            row = $(table[0].insertRow(-1));
                            var datast = "str ," + data[i];
                            ParamName = datast.split(',');
                            var g = "";

                            if (i == 3) {
                                var rows = $(table[0].insertRow(-1));
                                for (var j = 0; j < columnCount; j++) {

                                    //if (i < 4) {
                                    //    if (j == 2) {
                                    //        g = "m3";
                                    //    }   
                                    //    else {
                                    //        g = "m3/Hr";
                                    //    }
                                    //}
                                    //else {
                                    //    if (j == 2) {
                                    //        g = "kg";
                                    //    }
                                    //    else {
                                    //        g = "kg/Hr";
                                    //    }                                       
                                    //}

                                    var cell;
                                    if (columnCount == (j - 1)) {
                                        cell = $("<tr /><td />");
                                    }
                                    else if (columnCount == (j - 1) && data.length == (i - 1)) {
                                        cell = $("</tr><td /><tbody/>");
                                    }
                                    else {
                                        cell = $("<td />");
                                    }
                                    if (j == 0) {
                                        cell.html("Steam Device");
                                        cell.css("font-size", "17px");
                                        cell.css("background-color", "#EDEAE9");
                                        //cell.css("font-weight", "bolder");                                        
                                        //cell.html("<font color=#00BCD4; font-size=16px;><b>Steam Status</b></font>");
                                    }
                                    else if (j == 1) {
                                        cell.html("Status");
                                        cell.css("font-size", "17px");
                                        //cell.css("font-weight", "bolder");
                                        cell.css("background-color", "#EDEAE9");
                                        //cell.html("<font color=#00BCD4; font-size=16px;><b>Steam Status</b></font>");
                                    }
                                    else if (j == 2) {
                                        cell.html("Flowrate [<b>Kg/Hr</b>]");
                                        cell.css("font-size", "17px");
                                        cell.css("background-color", "#EDEAE9");
                                        //cell.css("font-weight", "bolder");
                                        //cell.css("color", "#00BCD4"); 
                                        //cell.html("<font color=#00BCD4; font-size=16px;><b>Steam Status</b></font>");
                                    }
                                    else if (j == 3) {
                                        cell.html("Flowrate [<b>Kg</b>]");
                                        cell.css("font-size", "17px");
                                        cell.css("background-color", "#EDEAE9");
                                        //cell.css("color", "#00BCD4");
                                        //cell.html("<font color=#00BCD4; font-size=16px;><b>Steam Status</b></font>");
                                    }
                                    else {
                                        cell.html("Last Updated");
                                        cell.css("font-size", "17px");
                                        cell.css("background-color", "#EDEAE9");
                                    }

                                    rows.append(cell);
                                }
                            }
                            for (var j = 0; j < columnCount; j++) {
                                var cell;
                                if (columnCount == (j - 1)) {
                                    cell = $("<tr /><td />");
                                }
                                else if (columnCount == (j - 1) && data.length == (i - 1)) {
                                    cell = $("</tr><td /><tbody/>");
                                }
                                else {
                                    cell = $("<td />");
                                }
                                if (j === 0) {
                                    var s = "" + Names[i];
                                    var lengtdh = s.length;
                                    var length = 24;
                                    if (lengtdh > 24) {
                                        var trimmedString = s.substr(0, length);
                                        cell.html(trimmedString);
                                    }
                                    else {
                                        cell.html(Names[i]);
                                    }
                                    row.append(cell);
                                }
                                else {

                                    if (ParamName[j + 1] === "Online") {
                                        cell.html(ParamName[j + 1]);
                                        cell.css("background", "linear-gradient(60deg, #5EB562, #47A34B)");
                                        cell.css("font-weight", "bolder");
                                        cell.css("color", "white");
                                        row.append(cell);

                                    }
                                    else if (ParamName[j + 1] === "Offline") {
                                        cell.html(ParamName[j + 1]);
                                        cell.css("background", "linear-gradient(60deg, #ED4D4A, #E63D39)");
                                        cell.css("font-weight", "bolder");
                                        cell.css("color", "white");
                                        row.append(cell);

                                    }
                                    else if (ParamName[j + 1] === "Off") {
                                        cell.html(ParamName[j + 1]);
                                        cell.css("background", "linear-gradient(60deg, #aaaaaa, #bbbbbb)");
                                        cell.css("font-weight", "bolder");
                                        cell.css("color", "white");
                                        row.append(cell);

                                    }
                                    else if (ParamName[j + 1] === "Noload") {
                                        cell.html(ParamName[j + 1]);
                                        cell.css("background", "linear-gradient(60deg, #FEA320, #FB8F05)");
                                        cell.css("font-weight", "bolder");
                                        cell.css("color", "white");
                                        row.append(cell);
                                    }
                                    else {
                                        if (j == 3) {
                                            cell.html(ParamName[j + 1]);
                                        }
                                        else {
                                            cell.html(ParamName[j + 1]);
                                        }
                                        row.append(cell);
                                    }
                                }
                            }
                        }
                        var dtSl = table.html();
                        dtSl = dtSl.replace('<tbody><tr><th>  Instrument Name', '<table class="fixed-header-column table"><thead><tr><th>  Gas Device');
                        dtSl = dtSl.replace('Last Updated</th></tr>', 'Last Updated</th></tr></thead><tbody>');
                        var dvTable1 = $("#tblmatrixdashboard");
                        dvTable1.html("");
                        dvTable1.append(dtSl + "</table>");
                        $('.fixed-header-column tbody').scroll(function (e) {
                            $('.fixed-header-column thead').css("left", -$(".fixed-header-column tbody").scrollLeft());
                            $('.fixed-header-column thead th:nth-child(1), .fixed-header-column thead th:nth-child(2)').css("left", $(".fixed-header-column tbody").scrollLeft());
                            $('.fixed-header-column tbody td:nth-child(1), .fixed-header-column tbody td:nth-child(2)').css("left", $(".fixed-header-column tbody").scrollLeft());
                        });
                    }
                }
            });
        }

        function ensmart_realtimematrixSteamGas() {
            var pData = [];
            pData[0] = $('#hdnMeterSanctionDemand').val();
            pData[1] = $('#hdnCustomerID').val();
            pData[2] = $('#hdnCustomerDB').val();
            pData[3] = $('#hdnFeedersID').val();
            pData[4] = $('#hdnFeedersName').val();
            pData[5] = $('#hdnParameterID').val();
            pData[6] = $('#hdnParamName').val();
            pData[7] = $('#hdnparamKMG').val();
            pData[8] = $('#hdnParamAlias').val();
            pData[9] = $('#hdnparamDecimals').val();
            pData[12] = $('#hdnUpldtime').val();
            var jsonData = JSON.stringify({ pData: pData });
            $.ajax({
                type: "POST",
                url: "WebFCMAPI/smartfiFCM_matrix.asmx/matrix_tableAllData",
                data: jsonData,
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (r) {
                    r = r.d;
                    var MeterName = [];
                    var ParamName = [];
                    var Names = [];
                    var data = [];
                    var serprm = [];
                    var prNames;
                    var Myparamlst = "";
                    var presentDate;
                    ParamName = Myparamlst.split(",");

                    if (r.length != 0) {
                        for (var i in r) {
                            var serie = new Array(r[i].Name);
                            Names.push(serie);
                        }
                        presentDate = r[0].LastUpdate;
                        prNames = r[0].prmName;
                        serprm = prNames.split(",");
                        for (var i in r) {
                            var serie = new Array(r[i].Value);
                            data.push(serie);
                        }
                        var listData = [];
                        for (var i = 0; i < serprm.length; i++) {
                            var serie = serprm[i];
                            listData.push(serie);
                        }

                    }
                    else {

                    }
                    if (r.length == 0) {
                        // $('#lblhistoriantableMeterName').text("No Logs Found");
                        var table = $("<table />");
                        var columnCount = 1;
                        //Add the header row.
                        var row = $(table[0].insertRow(-1));
                        for (var i = 0; i < 2; i++) {
                            var headerCell = $("<th />");
                            headerCell.html("No Data Found");
                            row.append(headerCell);
                        }
                        var dvTable = $("#tblmatrixdashboardGas");
                        dvTable.html("");
                        dvTable.append(table);

                        var dvTable1 = $("#tblmatrixdashboardSteam");
                        dvTable1.html("");
                        dvTable1.append(table);
                    }
                    else {
                        var table = $("<table />");
                        var table1 = $("<table />");
                        //table[0].border = "1";
                        //table.addClass('fixed-header-column table');
                        var columnCount = listData.length;
                        var row = $(table[0].insertRow(-1));
                        var row1 = $(table1[0].insertRow(-1));
                        for (var i = 0; i < columnCount; i++) {
                            var headerCell;
                            var headerCell2;
                            if (columnCount == (i - 1)) {
                                headerCell = $("<tr/><th/><thead/>");
                                headerCell2 = $("<tr/><th/><thead/>");
                            }
                            else {
                                headerCell = $("<th />");
                                headerCell2 = $("<th />");
                            }
                            if (i == 2) {
                                headerCell.html(listData[i] + " [<b>m3/Hr </b>]");
                                row.append(headerCell);
                                headerCell2.html(listData[i] + " [<b>kg/Hr</b>]");
                                row1.append(headerCell2);
                            }
                            else if (i == 3) {
                                headerCell.html(listData[i] + " [<b>m3</b>]");
                                row.append(headerCell);
                                headerCell2.html(listData[i] + " [<b>kg</b>]");
                                row1.append(headerCell2);
                            }
                            else {
                                headerCell.html(listData[i]);
                                row.append(headerCell);
                                headerCell2.html(listData[i]);
                                row1.append(headerCell2);
                            }


                        }

                        var parSt = [];
                        for (var i = 0; i < data.length; i++) {
                            if (i < 4) {
                                row = $(table[0].insertRow(-1));
                            }
                            else {
                                row1 = $(table1[0].insertRow(-1));
                            }

                            var datast = "str ," + data[i];
                            ParamName = datast.split(',');
                            var g = "";


                            for (var j = 0; j < columnCount; j++) {
                                var cell;
                                if (columnCount == (j - 1)) {
                                    cell = $("<tr /><td />");
                                }
                                else if (columnCount == (j - 1) && data.length == (i - 1)) {
                                    cell = $("</tr><td /><tbody/>");
                                }
                                else {
                                    cell = $("<td />");
                                }
                                if (j === 0) {
                                    var s = "" + Names[i];
                                    var lengtdh = s.length;
                                    var length = 24;
                                    if (lengtdh > 24) {
                                        var trimmedString = s.substr(0, length);
                                        cell.html(trimmedString);
                                    }
                                    else {
                                        cell.html(Names[i]);
                                    }

                                    if (i < 4) {
                                        row.append(cell);
                                    }
                                    else {
                                        row1.append(cell);
                                    }
                                }
                                else {

                                    if (ParamName[j + 1] === "Online") {
                                        cell.html(ParamName[j + 1]);
                                        cell.css("background", "linear-gradient(60deg, #5EB562, #47A34B)");
                                        cell.css("font-weight", "bolder");
                                        cell.css("color", "white");
                                        if (i < 4) {
                                            row.append(cell);
                                        }
                                        else {
                                            row1.append(cell);
                                        }

                                    }
                                    else if (ParamName[j + 1] === "Offline") {
                                        cell.html(ParamName[j + 1]);
                                        cell.css("background", "linear-gradient(60deg, #ED4D4A, #E63D39)");
                                        cell.css("font-weight", "bolder");
                                        cell.css("color", "white");
                                        if (i < 4) {
                                            row.append(cell);
                                        }
                                        else {
                                            row1.append(cell);
                                        }

                                    }
                                    else if (ParamName[j + 1] === "Off") {
                                        cell.html(ParamName[j + 1]);
                                        cell.css("background", "linear-gradient(60deg, #aaaaaa, #bbbbbb)");
                                        cell.css("font-weight", "bolder");
                                        cell.css("color", "white");
                                        if (i < 4) {
                                            row.append(cell);
                                        }
                                        else {
                                            row1.append(cell);
                                        }

                                    }
                                    else if (ParamName[j + 1] === "Noload") {
                                        cell.html(ParamName[j + 1]);
                                        cell.css("background", "linear-gradient(60deg, #FEA320, #FB8F05)");
                                        cell.css("font-weight", "bolder");
                                        cell.css("color", "white");
                                        if (i < 4) {
                                            row.append(cell);
                                        }
                                        else {
                                            row1.append(cell);
                                        }
                                    }
                                    else {
                                        if (j == 3) {
                                            cell.html(ParamName[j + 1]);
                                        }
                                        else {
                                            cell.html(ParamName[j + 1]);
                                        }
                                        if (i < 4) {
                                            row.append(cell);
                                        }
                                        else {
                                            row1.append(cell);
                                        }
                                    }
                                }
                            }
                        }
                        var dtSl = table.html();

                        dtSl = dtSl.replace('<tbody><tr><th>  Instrument Name', '<table class="fixed-header-column table"><thead><tr><th>  Gas Device');
                        dtSl = dtSl.replace('Projected Totalizer</th></tr>', 'Projected Totalizer</th></tr></thead><tbody>');
                        var dvTable1 = $("#tblmatrixdashboardGas");
                        dvTable1.html("");
                        dvTable1.append(dtSl + "</table>");
                        $('.fixed-header-column tbody').scroll(function (e) {
                            $('.fixed-header-column thead').css("left", -$(".fixed-header-column tbody").scrollLeft());
                            $('.fixed-header-column thead th:nth-child(1), .fixed-header-column thead th:nth-child(2)').css("left", $(".fixed-header-column tbody").scrollLeft());
                            $('.fixed-header-column tbody td:nth-child(1), .fixed-header-column tbody td:nth-child(2)').css("left", $(".fixed-header-column tbody").scrollLeft());
                        });

                        var dtSl2 = table1.html();
                        dtSl2 = dtSl2.replace('<tbody><tr><th>  Instrument Name', '<table class="fixed-header-column table"><thead><tr><th>  Steam Device');
                        dtSl2 = dtSl2.replace('Projected Totalizer</th></tr>', 'Projected Totalizer</th></tr></thead><tbody>');
                        var dvTable2 = $("#tblmatrixdashboardSteam");
                        dvTable2.html("");
                        dvTable2.append(dtSl2 + "</table>");

                        $('.fixed-header-column tbody').scroll(function (e) {
                            $('.fixed-header-column thead').css("left", -$(".fixed-header-column tbody").scrollLeft());
                            $('.fixed-header-column thead th:nth-child(1), .fixed-header-column thead th:nth-child(2)').css("left", $(".fixed-header-column tbody").scrollLeft());
                            $('.fixed-header-column tbody td:nth-child(1), .fixed-header-column tbody td:nth-child(2)').css("left", $(".fixed-header-column tbody").scrollLeft());
                        });
                    }
                }
            });
        }
    </script>

   
    <script type="text/javascript">
        $(document).ready(function () {
            $("#ddlselectforcastFeeders").on('change', function (e) {
                $('#loadingmsg, #loadingover').removeClass('hide');

                var status = navigator.onLine;
                //--check
                if (status == true) {
                    drawSanctionDemandRealtime();
                    e.preventDefault();
                }
                else if (status == false) {
                    swal({
                        title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">There is no internet connection. Please try again later.</b>',
                        //text: 'Hi',
                        type: 'warning',
                        allowOutsideClick: true,
                        html: true
                    },
                        function () {
                            $('#loadingmsg, #loadingover').addClass('hide');
                        });
                }
                //--/.check
            });
        });
    </script>
    <script type="text/javascript">
        $(document).ready(function () {
            $("#ddl_ensmart_lcd_params").on('change', function (e) {
                $('#loadingmsg, #loadingover').removeClass('hide');

                var status = navigator.onLine;
                //--check
                if (status == true) {
                    drawensmart_lcd_realtime();
                    e.preventDefault();
                }
                else if (status == false) {
                    swal({
                        title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">There is no internet connection. Please try again later.</b>',
                        //text: 'Hi',
                        type: 'warning',
                        allowOutsideClick: true,
                        html: true
                    },
                        function () {
                            $('#loadingmsg, #loadingover').addClass('hide');
                        });
                }
                //--/.check

            });
        });
    </script>
    <script type="text/javascript">
        $(document).ready(function () {
            $("#ddl_ensmart_lcd_feders").on('change', function (e) {
                $('#loadingmsg, #loadingover').removeClass('hide');
                var status = navigator.onLine;
                //--check
                if (status == true) {
                    drawensmart_lcd_realtime();
                    e.preventDefault();
                }
                else if (status == false) {
                    swal({
                        title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">There is no internet connection. Please try again later.</b>',
                        //text: 'Hi',
                        type: 'warning',
                        allowOutsideClick: true,
                        html: true
                    },
                        function () {
                            $('#loadingmsg, #loadingover').addClass('hide');
                        });
                }
                //--/.check
            });
        });
    </script>
    <script type="text/javascript">
        $(document).ready(function () {
            $("#ddldashboard_feders").on('change', function (e) {
                var status = navigator.onLine;
                //--check
                if (status == true) {
                    var selectedtab = $('#hdn_selected_tab').val();
                    $('#loadingmsg, #loadingover').removeClass('hide');
                    if (selectedtab == "attr_ceodashboard" || selectedtab == "") {
                        SmartfiLiveTotalizer();
                        SmartfiLiveBoard();
                    }
                    else if (selectedtab == "smartdivAnalyzeBoard" || selectedtab == "attr_cfodashboard") {

                        //SmartfiLiveBoard();
                    }


                    e.preventDefault();
                }
                else if (status == false) {
                    swal({
                        title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">There is no internet connection. Please try again later.</b>',
                        //text: 'Hi',
                        type: 'warning',
                        allowOutsideClick: true,
                        html: true
                    },
                        function () {
                            $('#loadingmsg, #loadingover').addClass('hide');
                        });
                }
                //--/.check
            });
        });

    </script>
    <script type="text/javascript">
        function SmartfiLiveBoard() {

            var e = document.getElementById("ddldashboard_feders");

            var pData = [];
            pData[0] = e.options[e.selectedIndex].value;
            pData[1] = $('#hdnCustomerID').val();
            pData[2] = $('#hdnCustomerDB').val();
            pData[3] = $('#hdnFeedersID').val();
            pData[4] = $('#hdnFeedersName').val();
            pData[5] = $('#hdnParameterID').val();
            pData[6] = $('#hdnParamName').val();
            pData[7] = $('#hdnparamKMG').val();
            pData[8] = $('#hdnParamAlias').val();
            pData[9] = $('#hdnparamDecimals').val();
            pData[10] = $('#hdnCstEBUnitrate').val();
            pData[11] = $('#hdnCstDGUnitrate').val();
            pData[12] = $('#hdnUpldtime').val();
            pData[13] = $('#hdnBillingcycledate').val();
            pData[14] = $('#hdnGroupIDs').val();
            pData[15] = $('#hdnGroupNames').val();
            pData[16] = "";
            pData[17] = e.options[e.selectedIndex].value;
            pData[18] = "";
            pData[19] = $("#hdnCurrencyType").val();

            var jsonData = JSON.stringify({ pData: pData });
            $.ajax({
                type: "POST",
                url: "WebFCMAPI/smartfiFCM_dashboards.asmx/Smartfidashboard_onload",
                data: jsonData,
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (r) {
                    r = r.d;
                    $('#loadingmsg, #loadingover').addClass('hide');
                    if (r.length == 0) {
                        var ems = document.getElementById("ddldashboard_feders");
                        $('#<%=lbldashboardtitle.ClientID %>').html(ems.options[ems.selectedIndex].text + " --- (No Data Found Today)");
                        $('#CFODashboard_MainChart').highcharts().destroy();
                        $('#CFODashboard_ChartOne').highcharts().destroy();

                    }
                    var titles = r[0].lblGroupWise;
                    var Kmgtype = r[0].lblKwh;
                    var totalgrpcnt = r[0].totalcntgrp;
                    var data = [];
                    var data1 = [];
                    var dataN = [];
                    var series1 = [];
                    var dataTdayEB = [];
                    var dataTdayDG = [];
                    dataTdayDate = r[0].Datetime.split("!");
                    dataTdayEB = r[0].FCMValue.split("!");
                    var g = "";
                    var k = "";
                    if (e.options[e.selectedIndex].value < 4) {
                        g = "m3";
                        k = "m3/Hr";
                    }
                    else {
                        g = "kg";
                        k = "kg/Hr";
                    }
                    for (var i = 0; i < dataTdayEB.length; i++) {
                        if (i == 0) {
                            $('#<%=CEODB_lbl_todayconsumption.ClientID %>').html(dataTdayEB[i] + " " + g);

                            $('#<%=CEODB_lbl_todaygeneration.ClientID %>').html(dataTdayEB[i] + " " + g);
                            $("#lbl_todayconsumption_value").text(dataTdayEB[i]);
                            $('#lbl_todaygeneration_value').html(dataTdayEB[i]);
                        }
                        else if (i == 1) {
                            $('#<%=CEODB_lbl_todayconsumptioncost.ClientID %>').html(dataTdayEB[i] + " " + g);
                        }
                        else if (i == 2) {
                            $('#<%=CFODB_h_ThisMonth.ClientID %>').html(dataTdayEB[i]);
                        }
                        else if (i == 3) {
                            $('#<%=CFODB_h_LastMonth.ClientID %>').html(dataTdayEB[i]);
                            break;
                        }

                    }

                    for (var i = 0; i < totalgrpcnt; i++) {
                        var serie = new Array(r[i].Name, r[i].Value);
                        data.push(serie);

                    }
                    var kmgparamType = r[0].paramtype;
                    var kmgparamBenchType = r[0].paramtypek;
                    for (var i in r) {
                        var kwserie = new Array(r[i].Namekw, r[i].Valuekw);
                        var kwserieval = new Array(r[i].Namekw);
                        dataN.push(kwserieval);
                        data1.push(kwserie);

                    }
                    series1.push({
                        name: 'Totalizer',
                        data: data1
                    });




                    funDashbrd(series1, dataN, titles);

                    groupDashboard(data, titles, g);

                    SmartfiLiveTotalizer();

                    //drawSanctionDemandRealtime();

                }
            });

        }


        function SmartfiLiveTotalizer() {

            var e = document.getElementById("ddldashboard_feders");

            var pData = [];
            pData[0] = $('#hdnselectedfederforstrup').val();
            pData[1] = $('#hdnCustomerID').val();
            pData[2] = $('#hdnCustomerDB').val();
            pData[3] = $('#hdnFeedersID').val();
            pData[4] = $('#hdnFeedersName').val();
            pData[5] = $('#hdnParameterID').val();
            pData[6] = $('#hdnParamName').val();
            pData[7] = $('#hdnparamKMG').val();
            pData[8] = $('#hdnParamAlias').val();
            pData[9] = $('#hdnparamDecimals').val();
            pData[10] = $('#hdnCstEBUnitrate').val();
            pData[11] = $('#hdnCstDGUnitrate').val();
            pData[12] = $('#hdnUpldtime').val();
            pData[13] = $('#hdnBillingcycledate').val();
            pData[14] = $('#hdnGroupIDs').val();
            pData[15] = $('#hdnGroupNames').val();
            pData[16] = "";
            pData[17] = e.options[e.selectedIndex].value;
            pData[18] = "";
            pData[19] = $("#hdnCurrencyType").val();

            var jsonData = JSON.stringify({ pData: pData });
            $.ajax({
                type: "POST",
                url: "WebFCMAPI/smartfiFCM_dashboards.asmx/SmartLiveFlowrate",
                data: jsonData,
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (r) {

                    r = r.d;
                    $('#<%=CEODB_lbl_todaygeneration.ClientID %>').html("--");
                    $('#<%=Label1.ClientID %>').html("--");

                    var data1 = [];
                    var data2 = [];
                    var data3 = [];
                    var Hour = [];
                    var series1 = [];
                    var g = "";
                    var k = "";
                    if (e.options[e.selectedIndex].value < 4) {
                        g = "m3";
                        k = "m3/Hr";
                    }
                    else {
                        g = "kg";
                        k = "kg/Hr";
                    }
                    for (var i in r) {
                        var NameValue = new Array(r[i].NameValue, parseFloat(r[i].Totalizer));

                        var HourValue = new Array(r[i].NameHour);
                        var DataValue1 = new Array(r[i].NameValue);
                        var DataValue2 = new Array(r[i].NameValue, parseFloat(r[i].Flowrate));
                        data1.push(NameValue);
                        data2.push(DataValue1);
                        data3.push(DataValue2);
                        Hour.push(HourValue);

                        if (i == 0) {

                            $('#<%=CEODB_lbl_todaygeneration.ClientID %>').html(r[i].Flowrate + " " + k);
                            $('#<%=Label1.ClientID %>').html(r[i].Totalizer + " " + g);
                        }

                    }

                    series1.push({
                        name: 'Totalizer',
                        data: data1
                    });
                    series1.push({
                        name: 'Flowrate',
                        data: data3
                    });

                    //funkwhvsCostDashbrd(series1, data1, "Today Live Flowrate & Totalizer");

                    $('#CEODashboard_ChartFour').highcharts({
                        chart: {
                            type: 'spline',
                            backgroundColor: 'transparent',
                            animation: Highcharts.svg,
                            zoomType: 'x',
                            resetZoomButton: {
                                position: {
                                    align: 'right',
                                    x: 5,
                                    y: -5
                                }
                            }
                        },
                        credits: {
                            enabled: false
                        },
                        exporting: { enabled: true },
                        plotOptions: {
                            series: {
                                turboThreshold: 10000,
                                animation: {
                                    duration: 1200
                                },
                                shadow: false, dataLabels: { style: { textShadow: false } },
                                marker: {
                                    enabled: true,
                                    symbol: 'circle',
                                    radius: 0
                                }
                            }
                        },
                        title: {
                            text: '',
                            style: {
                                fontSize: '15px',
                                fontFamily: 'Roboto',
                                fontWeight: '300'
                            },
                        },
                        xAxis: [{
                            allowDecimals: true,
                            lineColor: '#aaa',
                            tickColor: '#aaa',
                            categories: Hour,
                            crosshair: true,
                        }],
                        yAxis: {
                            gridLineDashStyle: 'ShortDot',
                            gridLineColor: '#aaa',
                            gridLineWidth: 1,
                            lineWidth: 1,
                            lineColor: '#aaa',
                            tickWidth: 2,
                            tickColor: '#aaa',
                            title: {
                                text: ' '
                            }
                        },
                        tooltip: {
                            followPointer: true,
                            shared: true
                        },
                        //colors: ['#0099C6', '#FF9900', '#22AA99', '#329262', '#DC3912', '#5574A6', '#DD4477', '#3B3EAC', '#8B0707'],
                        colors: ['#00bcd4', '#F44336', '#ff9800', '#4caf50', '#9c27b0', '#17a886', '#b3b4b7', '#ec407a'],
                        series: series1
                    });
                }
            });
        }
    </script>
    <script type="text/javascript">
        function SmartfiLiveBoard_WithoutGroup() {
            var Fid = $('#ddldashboard_feders option:selected');
            var n = 0;
            var Fval = "";
            $(Fid).each(function (index, brand) {
                if (n === 0) {
                    Fval = $(this).val();
                }
                else {
                    Fval += "," + $(this).val();
                }
                n++;
            });
            var e = document.getElementById("ddlbenchmark_paramslst");
            var pData = [];
            pData[0] = Fval;
            pData[1] = $('#hdnCustomerID').val();
            pData[2] = $('#hdnCustomerDB').val();
            pData[3] = $('#hdnFeedersID').val();
            pData[4] = $('#hdnFeedersName').val();
            pData[5] = $('#hdnParameterID').val();
            pData[6] = $('#hdnParamName').val();
            pData[7] = $('#hdnparamKMG').val();
            pData[8] = $('#hdnParamAlias').val();
            pData[9] = $('#hdnparamDecimals').val();
            pData[10] = $('#hdnCstEBUnitrate').val();
            pData[11] = $('#hdnCstDGUnitrate').val();
            pData[12] = $('#hdnUpldtime').val();
            pData[13] = $('#hdnBillingcycledate').val();
            pData[14] = $('#hdnGroupIDs').val();
            pData[15] = $('#hdnGroupNames').val();
            pData[16] = $("#benchmarkvalue_thre").val();
            pData[17] = e.options[e.selectedIndex].value;
            pData[18] = e.options[e.selectedIndex].text;
            pData[19] = $("#hdnCurrencyType").val();
            var jsonData = JSON.stringify({ pData: pData });
            $.ajax({
                type: "POST",
                url: "WebFCMAPI/smartfiFCM_dashboards.asmx/Smartdashboard_onload_WithoutGroup",
                data: jsonData,
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (r) {
                    r = r.d;

                    var data = [];
                    var data1 = [];
                    var data2 = [];
                    var data3 = [];
                    var dataN = [];
                    var dataN1 = [];
                    var series1 = [];
                    var series2 = [];
                    var series3 = [];
                    var dashbrdebdgdateD = [];
                    var dashbrdebwhdate = [];
                    var dashbrdebwhcst = [];
                    var dashbrdebdgdate = [];
                    var dashbrdebdgcst = [];
                    if (r.length == 0) {
                        var ems = document.getElementById("ddldashboard_feders");
                        $('#<%=lbldashboardtitle.ClientID %>').html(ems.options[ems.selectedIndex].text + " --- (No Data Found Today)");
                        $('#CFODashboard_MainChart').highcharts().destroy();
                        $('#CFODashboard_ChartOne').highcharts().destroy();
                        $('#CFODashboard_ChartTwo').highcharts().destroy();

                        $('#CEODashboard_ChartOne').highcharts().destroy();

                        $('#CEODashboard_ChartFour').highcharts().destroy();
                    }
                    var dashbrdebdgdateD = [];
                    var dashbrdebwhdate = [];
                    var dashbrdebwhcst = [];
                    var dashbrdebdgdate = [];
                    var dashbrdebdgcst = [];
                    var dataTdayDate = [];
                    var dataTdayEB = [];
                    var dataTdayDG = [];
                    var dataTdayEBcst = [];
                    var dataTdayDGcst = [];
                    var dataTdayEBPerc = [];
                    var dataTdayDGPerc = [];
                    var dataTdayEBSign = [];
                    var dataTdayDGSign = [];
                    dataTdayDate = r[0].Datetime.split("!");
                    dataTdayEB = r[0].EBValue.split("!");
                    dataTdayDG = r[0].DGValue.split("!");
                    dataTdayEBcst = r[0].EBcost.split("!");
                    dataTdayDGcst = r[0].DGcost.split("!");
                    dataTdayEBPerc = r[0].EBPerc.split("!");
                    dataTdayDGPerc = r[0].DGPerc.split("!");
                    dataTdayEBSign = r[0].EBsign.split("!");
                    dataTdayDGSign = r[0].DGsign.split("!");
                    $('#loadingmsg, #loadingover').addClass('hide');
                    for (var i = 0; i < dataTdayEB.length; i++) {
                        if (i == 0) {
                            $('#<%=CEODB_lbl_todayconsumption.ClientID %>').html(dataTdayEB[i]);
                            $("#lbl_todayconsumption_value").text(dataTdayEB[i]);
                            $('#lbl_todaygeneration_value').html(dataTdayDG[i]);
                            if ($('#hdnCurrencyType').val() == 0) {
                                $('#<%=CEODB_lbl_todayconsumptioncost.ClientID %>').html(dataTdayEBcst[i] + " INR");
                            }
                            else {
                                $('#<%=CEODB_lbl_todayconsumptioncost.ClientID %>').html(dataTdayEBcst[i] + " AED");
                            }

                            $('#<%=CEODB_lbl_todaygeneration.ClientID %>').html(dataTdayDG[i]);


                            $('#<%=CFODB_h_todayCost.ClientID %>').html(dataTdayEB[i]);
                            $('#<%=CFODB_h_todayCost_exp.ClientID %>').html(dataTdayDG[i]);
                            $('#<%=CFODB_h_todayPercentage.ClientID %>').html(dataTdayEBPerc[i]);
                            $('#<%=CFODB_h_todayPercentage_exp.ClientID %>').html(dataTdayDGPerc[i]);

                            if (dataTdayEBSign[i] == "0") {
                                $('#id_i_tday_import').removeClass('icon-green fa fa-caret-up');
                                $('#id_i_tday_import').addClass('icon-red fa fa-caret-down');
                            }
                            else {
                                $('#id_i_tday_import').removeClass('icon-red fa fa-caret-down');
                                $('#id_i_tday_import').addClass('icon-green fa fa-caret-up');
                            }
                            if (dataTdayDGSign[i] == "0") {
                                $('#id_i_tday_export').removeClass('icon-green fa fa-caret-up');
                                $('#id_i_tday_export').addClass('icon-red fa fa-caret-down');
                            }
                            else {
                                $('#id_i_tday_export').removeClass('icon-red fa fa-caret-down');
                                $('#id_i_tday_export').addClass('icon-green fa fa-caret-up');
                            }
                        }
                        else if (i == 1) {
                            $('#<%=CFODB_h_Yesterday.ClientID %>').html(dataTdayEB[i]);
                            $('#<%=CFODB_h_Yesterday_exp.ClientID %>').html(dataTdayDG[i]);
                            $('#<%=CFODB_h_YesterdayPercentage.ClientID %>').html(dataTdayEBPerc[i]);
                            $('#<%=CFODB_h_YesterdayPercentage_exp.ClientID %>').html(dataTdayDGPerc[i]);
                            if (dataTdayEBSign[i] == "0") {
                                $('#id_i_yestdy_import').removeClass('icon-green fa fa-caret-up');
                                $('#id_i_yestdy_import').addClass('icon-red fa fa-caret-down');
                            }
                            else {
                                $('#id_i_yestdy_import').removeClass('icon-red fa fa-caret-down');
                                $('#id_i_yestdy_import').addClass('icon-green fa fa-caret-up');
                            }
                            if (dataTdayDGSign[i] == "0") {
                                $('#id_i_ystd_export').removeClass('icon-green fa fa-caret-up');
                                $('#id_i_ystd_export').addClass('icon-red fa fa-caret-down');
                            }
                            else {
                                $('#id_i_ystd_export').removeClass('icon-red fa fa-caret-down');
                                $('#id_i_ystd_export').addClass('icon-green fa fa-caret-up');
                            }
                        }
                        else if (i == 2) {
                            $('#<%=CFODB_h_ThisMonth.ClientID %>').html(dataTdayEB[i]);
                            $('#<%=CFODB_h_ThisMonth_exp.ClientID %>').html(dataTdayDG[i]);
                            $('#<%=CFODB_h_ThisMonthPercentage.ClientID %>').html(dataTdayEBPerc[i]);
                            $('#<%=CFODB_h_ThisMonthPercentage_exp.ClientID %>').html(dataTdayDGPerc[i]);
                            if (dataTdayEBSign[i] == "0") {
                                $('#id_i_this_mnth_import').removeClass('icon-green fa fa-caret-up');
                                $('#id_i_this_mnth_import').addClass('icon-red fa fa-caret-down');
                            }
                            else {
                                $('#id_i_this_mnth_import').removeClass('icon-red fa fa-caret-down');
                                $('#id_i_this_mnth_import').addClass('icon-green fa fa-caret-up');
                            }
                            if (dataTdayDGSign[i] == "0") {
                                $('#id_i_ths_mnth_export').removeClass('icon-green fa fa-caret-up');
                                $('#id_i_ths_mnth_export').addClass('icon-red fa fa-caret-down');
                            }
                            else {
                                $('#id_i_ths_mnth_export').removeClass('icon-red fa fa-caret-down');
                                $('#id_i_ths_mnth_export').addClass('icon-green fa fa-caret-up');
                            }
                        }
                        else if (i == 3) {
                            $('#<%=CFODB_h_LastMonth.ClientID %>').html(dataTdayEB[i]);
                            $('#<%=CFODB_h_LastMonth_exp.ClientID %>').html(dataTdayDG[i]);
                            $('#<%=CFODB_h_LastMonthPercentage.ClientID %>').html(dataTdayEBPerc[i]);
                            $('#<%=CFODB_h_LastMonthPercentage_exp.ClientID %>').html(dataTdayDGPerc[i]);
                            if (dataTdayEBSign[i] == "0") {
                                $('#id_i_lst_mnth_import').removeClass('icon-green fa fa-caret-up');
                                $('#id_i_lst_mnth_import').addClass('icon-red fa fa-caret-down');
                            }
                            else {
                                $('#id_i_lst_mnth_import').removeClass('icon-red fa fa-caret-down');
                                $('#id_i_lst_mnth_import').addClass('icon-green fa fa-caret-up');
                            }
                            if (dataTdayDGSign[i] == "0") {
                                $('#id_i_lst_mnth').removeClass('icon-green fa fa-caret-up');
                                $('#id_i_lst_mnth').addClass('icon-red fa fa-caret-down');
                            }
                            else {
                                $('#id_i_lst_mnth').removeClass('icon-red fa fa-caret-down');
                                $('#id_i_lst_mnth').addClass('icon-green fa fa-caret-up');
                            }
                            break;
                        }

                    }


                    var kmgparamType = r[0].paramtype;
                    var kmgparamBenchType = r[0].paramtypek;
                    for (var i in r) {
                        var kwserie = new Array(r[i].Namekw, r[i].Valuekw);
                        var kwserieval = new Array(r[i].Namekw);
                        dataN.push(kwserieval);
                        data1.push(kwserie);

                    }
                    series1.push({
                        name: kmgparamType,
                        data: data1
                    });




                    funDashbrd(series1, dataN, "");




                }
            });

        }
    </script>
   
    
   
   
   
    <script type="text/javascript">
        function LoadHistorianTable() {
            var Fid = $('#ddlhistorianfeeders option:selected');
            var n = 0;
            var Fval = "", Fname = "";
            $(Fid).each(function (index, brand) {
                if (n === 0) {
                    Fval = $(this).val();
                    Fname = $(this).text();
                }
                else {
                    Fval += "," + $(this).val();
                    Fname += "," + $(this).val();
                }
                n++;
            });

            var Pid = $('#ddlhistorianparams option:selected');
            var p = 0;
            var Pval = "", Pname = "";
            $(Pid).each(function (index, brand) {
                if (p === 0) {
                    Pval = $(this).val();
                    Pname = $(this).text();
                }
                else {
                    Pval += "," + $(this).val();
                    Pname += "," + $(this).text();
                }
                p++;
            });
            var e = document.getElementById("ddlhistorianparamvsfeeder");
            var Ordr = document.getElementById("ddltypeofcharthistorianOrdr");
            var pData = [];
            pData[0] = Fval;
            pData[1] = $('#hdnCustomerID').val();
            pData[2] = $('#hdnCustomerDB').val();
            pData[3] = Fval;
            pData[4] = Fname;
            pData[5] = Pval;
            pData[6] = Pname;
            pData[7] = $('#hdnParameterID').val();
            pData[8] = $('#hdnParamName').val();
            pData[9] = $('#hdnparamKMG').val();
            pData[10] = $('#hdnParamAlias').val();
            pData[11] = $('#hdnparamDecimals').val();
            pData[12] = $('#hdnUpldtime').val();
            pData[13] = e.options[e.selectedIndex].value;
            pData[14] = $('#dtp_historian').val();
            pData[15] = $('#historian_todate').val();
            pData[16] = "2";
            pData[17] = $('#hdntrinityfeeders').val();
            pData[18] = $('#hdnFederEnable').val();
            pData[19] = $('#hdnReporteneble').val();
            pData[20] = $('#hdnFeedersName').val();
            pData[21] = $('#hdnFeedersID').val();
            pData[22] = Ordr.options[Ordr.selectedIndex].value;
            var jsonData = JSON.stringify({ pData: pData });
            $.ajax({
                type: "POST",
                url: "WebFCMAPI/smartfiFCM_loghistorydata.asmx/historian_tablechart",
                data: jsonData,
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (r) {
                    r = r.d;
                    $('#loadingmsg, #loadingover').addClass('hide');
                    var data = [];
                    var data1 = [];
                    var data2 = [];
                    var data3 = [];
                    var data4 = [];
                    var data5 = [];
                    var data6 = [];
                    var data7 = [];
                    var data8 = [];
                    var data9 = [];
                    var data10 = [];
                    var data11 = [];
                    var data12 = [];
                    var data13 = [];
                    var data14 = [];
                    var data15 = [];
                    var data16 = [];
                    var data17 = [];
                    var data18 = [];
                    var data19 = [];
                    var data20 = [];
                    var data21 = [];
                    var Names = [];
                    var series = [];
                    var ParamName = []; var listData = [];
                    var serprm = []; var prNames;
                    var table = $("<table class='fixed-header-column-one table'/>");
                    var row = $(table[0].insertRow(-1));
                    alert(r[0].prmName);
                    var bk1 = r[0].prmName;
                    ParamName = bk1.split(",");
                    alert(bk1);
                    var forParamCheck;
                    for (var i = 0; i < ParamName.length; i++) {
                        var headerCell;
                        if (ParamName == (i - 1)) {
                            headerCell = $("<tr/><th/><thead/>");
                        }
                        else {
                            headerCell = $("<th />");
                        }
                        forParamCheck = ParamName[i];
                        headerCell.html(ParamName[i]);
                        row.append(headerCell);
                        alert(forParamCheck);
                    }


                    for (var i in r) {
                        var bk = r[i].Value;
                        ParamName = bk.split(",");
                        row = $(table[0].insertRow(-1));
                        for (var j = 0; j < ParamName.length; j++) {

                            var cell = $("<td />");
                            if (j == 0) {
                                cell.html(r[i].Name);
                                row.append(cell);
                                cell = $("<td />");
                                cell.html(ParamName[j + 1]);
                                row.append(cell);
                            }
                            else {
                                cell.html(ParamName[j + 1]);
                            }
                            row.append(cell);

                            if (j == 0) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[1]));
                                data.push(serie);
                            }
                            else if (j == 1) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[2]));
                                data1.push(serie);
                            }
                            else if (j == 2) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[3]));
                                data2.push(serie);
                            }
                            else if (j == 3) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[4]));
                                data3.push(serie);
                            }
                            else if (j == 4) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[5]));
                                data4.push(serie);
                            }
                            else if (j == 5) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[6]));
                                data5.push(serie);
                            }
                            else if (j == 6) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[7]));
                                data6.push(serie);
                            }
                            else if (j == 7) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[8]));
                                data7.push(serie);
                            }
                            else if (j == 8) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[9]));
                                data8.push(serie);
                            }
                            else if (j == 9) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[10]));
                                data9.push(serie);
                            }
                            else if (j == 10) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[11]));
                                data10.push(serie);
                            }
                            else if (j == 11) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[12]));
                                data11.push(serie);
                            }
                            else if (j == 12) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[13]));
                                data12.push(serie);
                            }
                            else if (j == 13) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[14]));
                                data13.push(serie);
                            }
                            else if (j == 14) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[15]));
                                data14.push(serie);
                            }
                            else if (j == 15) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[16]));
                                data15.push(serie);
                            }
                            else if (j == 16) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[17]));
                                data16.push(serie);
                            }
                            else if (j == 17) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[18]));
                                data17.push(serie);
                            }
                            else if (j == 18) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[19]));
                                data18.push(serie);
                            }
                            else if (j == 19) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[20]));
                                data19.push(serie);
                            }
                            else if (j == 20) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[21]));
                                data20.push(serie);
                            }
                            else if (j == 21) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[22]));
                                data21.push(serie);
                            }
                        }
                        Names.push(r[i].NameHour);
                    }
                    var dtSl = table.html();


                    dtSl = dtSl.replace('<tbody><tr><th>Log Date / Time', '<table class="fixed-header-column-one table"><thead><tr><th>  Log Date / Time');
                    dtSl = dtSl.replace(forParamCheck + '</th></tr>', forParamCheck + '</th></tr></thead><tbody>');
                    var dvTable1 = $("#tblhistoriandiv");
                    dvTable1.html("");
                    dvTable1.append(dtSl + "</table>");

                    var spDate = [];
                    spDate = $('#dtp_historian').val().split("-");
                    var customerName = $('#hdnCstName').val();
                    var CustomerAddr = $('#hdnCstName').val();
                    var CustomerID = $('#hdnCustomerID').val();
                    var ep = document.getElementById("ddlhistorianfeeders");
                    var en = document.getElementById("ddlhistorianparams");
                    var img = document.createElement('img');
                    img.src = "Images/CustomerLogo/Customer" + CustomerID + ".png";
                    var tab_text = "<table><tr><th colspan='2' align='center'><font size='6'> <img src=" + img.src + ">" + "</font></th><th colspan='2' align='center'> Historian Data </th></tr>";
                    if (e.options[e.selectedIndex].value == 0) {
                        tab_text += "<tr><th>         </th><th>       </th><th>      </th> <th>  </th> <th colspan='2' align='left'style='border:1px solid black;' >Feeder Name  :</th> <th colspan='2' align='left' style='border:1px solid black;'>" + ep.options[ep.selectedIndex].text + "</th></tr>";
                    }
                    else {
                        tab_text += "<tr><th>         </th><th>       </th><th>      </th> <th>  </th> <th colspan='2' align='left'style='border:1px solid black;' >Parameter Name  :</th> <th colspan='2' align='left' style='border:1px solid black;'>" + en.options[en.selectedIndex].text + "</th></tr>";
                    }
                    tab_text += "<tr  ><td colspan='3' align='left' style='border:1px solid black; border-collapse:collapse;'>" + customerName + "</td> <td>  </td> <td colspan='2' align='left' style='border:1px solid black; border-collapse:collapse;'>From Date:-</td> <td colspan='2' align='left' style='border:1px solid black;border-collapse:collapse;'>" + r[0].xlFrmDate + "</td></tr>";
                    tab_text += "<tr  ><th colspan='3' align='left' style='border:1px solid black; border-collapse:collapse;'> " + CustomerAddr + "</th><td>  </td> <td colspan='2' align='left' style='border:1px solid black;border-collapse:collapse;'>To Date:-</td> <td colspan='2' align='left' style='border:1px solid black;border-collapse:collapse;'>" + r[0].xlToDate + "</td></tr>";

                    tab_text += "</table>";
                    var dtSl = $('#tblhistoriandiv').html();
                    var count1 = (dtSl.match(/tr/g) || []).length;
                    dtSl = dtSl.replace('<table border="1">', '<table border="2px">');
                    var ig;
                    for (ig = 0; ig < count1; ig++) {
                        dtSl = dtSl.replace('<th>', '<th bgcolor="gray" align="center"><font size="4" color="white">');
                        dtSl = dtSl.replace('</th>', '</font></th>');
                        dtSl = dtSl.replace('<tr>', '<tr align="center">');
                    }
                    tab_text += dtSl;
                    $('#hdnhistoriantable').val(tab_text);
                    $('.fixed-header-column-one tbody').scroll(function (e) {
                        $('.fixed-header-column-one thead').css("left", -$(".fixed-header-column-one tbody").scrollLeft());
                        $('.fixed-header-column-one thead th:nth-child(1)').css("left", $(".fixed-header-column-one tbody").scrollLeft());
                        $('.fixed-header-column-one tbody td:nth-child(1)').css("left", $(".fixed-header-column-one tbody").scrollLeft());
                    });
                    var bk = r[0].prmName
                    ParamName = bk.split(",");
                    for (var j = 0; j < ParamName.length; j++) {
                        if (j == 1) {
                            series.push({ name: ParamName[j], data: data });
                        }
                        else if (j == 2) {
                            series.push({ name: ParamName[j], data: data1 });
                        }
                        else if (j == 3) {
                            series.push({ name: ParamName[j], data: data2 });
                        }
                        else if (j == 4) {
                            series.push({ name: ParamName[j], data: data3 });
                        }
                        else if (j == 5) {
                            series.push({ name: ParamName[j], data: data4 });
                        }
                        else if (j == 6) {
                            series.push({ name: ParamName[j], data: data5 });
                        }
                        else if (j == 7) {
                            series.push({ name: ParamName[j], data: data6 });
                        }
                        else if (j == 8) {
                            series.push({ name: ParamName[j], data: data7 });
                        }
                        else if (j == 9) {
                            series.push({ name: ParamName[j], data: data8 });
                        }
                        else if (j == 10) {
                            series.push({ name: ParamName[j], data: data9 });
                        }
                        else if (j == 11) {
                            series.push({ name: ParamName[j], data: data10 });
                        }
                        else if (j == 12) {
                            series.push({ name: ParamName[j], data: data11 });
                        }
                        else if (j == 13) {
                            series.push({ name: ParamName[j], data: data12 });
                        }
                        else if (j == 14) {
                            series.push({ name: ParamName[j], data: data13 });
                        }
                        else if (j == 15) {
                            series.push({ name: ParamName[j], data: data14 });
                        }
                        else if (j == 16) {
                            series.push({ name: ParamName[j], data: data15 });
                        }
                        else if (j == 17) {
                            series.push({ name: ParamName[j], data: data16 });
                        }
                        else if (j == 18) {
                            series.push({ name: ParamName[j], data: data17 });
                        }
                        else if (j == 19) {
                            series.push({ name: ParamName[j], data: data18 });
                        }
                        else if (j == 20) {
                            series.push({ name: ParamName[j], data: data19 });
                        }
                    }

                    var e2 = document.getElementById("ddltypeofcharthistorian");

                    if (e2.options[e2.selectedIndex].value == 0) {

                        DreawChart(series, Names, "");
                    }
                    else if (e2.options[e2.selectedIndex].value == 1) {
                        DreawChartColumn(series, Names, "");
                    }
                    else if (e2.options[e2.selectedIndex].value == 2) {
                        DreawChartArea(series, Names, "");
                    }
                }
            });
            function DreawChart(series, series2, chrtTtl) {
                $('#HistorianChartOne').highcharts({
                    chart: {
                        type: 'spline',
                        backgroundColor: 'transparent',
                        animation: Highcharts.svg,
                        zoomType: 'x',
                        resetZoomButton: {
                            position: {
                                align: 'right',
                                x: 5,
                                y: -5
                            }
                        }
                    },
                    credits: {
                        enabled: false
                    },
                    exporting: { enabled: true },
                    plotOptions: {
                        series: {
                            turboThreshold: 10000,
                            animation: {
                                duration: 1200
                            },
                            shadow: false, dataLabels: { style: { textShadow: false } },
                            marker: {
                                enabled: true,
                                symbol: 'circle',
                                radius: 0
                            }
                        }
                    },
                    title: {
                        text: chrtTtl,
                        style: {
                            fontSize: '15px',
                            fontFamily: 'Roboto',
                            fontWeight: '300'
                        },
                    },
                    xAxis: {
                        gridLineWidth: 0,
                        labels: {
                            formatter: function () {
                                return series2[this.value];
                            },
                            rotation: -90,
                        },
                        style: {
                            fontFamily: 'Roboto',
                            fontWeight: '300'
                        }

                    },
                    yAxis: {
                        gridLineDashStyle: 'ShortDot',
                        gridLineColor: '#aaa',
                        gridLineWidth: 1,
                        lineWidth: 1,
                        lineColor: '#aaa',
                        tickWidth: 2,
                        tickColor: '#aaa',
                        title: {
                            text: ' '
                        }
                    },
                    tooltip: {
                        followPointer: true,
                        shared: true
                    },
                    //colors: ['#0099C6', '#FF9900', '#22AA99', '#329262', '#DC3912', '#5574A6', '#DD4477', '#3B3EAC', '#8B0707'],
                    colors: ['#00bcd4', '#F44336', '#ff9800', '#4caf50', '#9c27b0', '#17a886', '#b3b4b7', '#ec407a'],
                    series: series
                });
            }
            function DreawChartColumn(series, series2, chrtTtl) {
                $('#HistorianChartOne').highcharts({
                    chart: {
                        type: 'column',
                        backgroundColor: 'transparent',
                        animation: Highcharts.svg,
                        zoomType: 'x',
                        resetZoomButton: {
                            position: {
                                align: 'right',
                                x: 5,
                                y: -5
                            }
                        }
                    },
                    credits: {
                        enabled: false
                    },
                    exporting: { enabled: true },
                    plotOptions: {
                        series: {
                            turboThreshold: 10000,
                            animation: {
                                duration: 1200
                            },
                            shadow: false, dataLabels: { style: { textShadow: false } },
                            marker: {
                                enabled: true,
                                symbol: 'circle',
                                radius: 0
                            }
                        }
                    },
                    title: {
                        text: chrtTtl,
                        style: {
                            fontSize: '15px', fontFamily: 'Roboto',
                            fontWeight: '300'
                        },
                    },
                    xAxis: {
                        gridLineWidth: 0,
                        labels: {
                            formatter: function () {
                                return series2[this.value];
                            },
                            rotation: -90,
                        },
                        style: {
                            fontFamily: 'Roboto',
                            fontWeight: '300'
                        }

                    },
                    yAxis: {
                        gridLineDashStyle: 'ShortDot',
                        gridLineColor: '#aaa',
                        gridLineWidth: 1,
                        lineWidth: 1,
                        lineColor: '#aaa',
                        tickWidth: 2,
                        tickColor: '#aaa',
                        title: {
                            text: ' '
                        }
                    },
                    tooltip: {
                        followPointer: true,
                        shared: true
                    },
                    colors: ['#00bcd4', '#F44336', '#ff9800', '#4caf50', '#9c27b0', '#17a886', '#b3b4b7', '#ec407a'],
                    series: series
                });

            }

            function DreawChartArea(series, series2, chrtTtl) {
                $('#HistorianChartOne').highcharts({
                    chart: {
                        type: 'areaspline',
                        backgroundColor: 'transparent',
                        animation: Highcharts.svg,
                        zoomType: 'x',
                        resetZoomButton: {
                            position: {
                                align: 'right',
                                x: 5,
                                y: -5
                            }
                        }
                    },
                    credits: {
                        enabled: false
                    },
                    exporting: { enabled: true },
                    plotOptions: {
                        series: {
                            turboThreshold: 10000,
                            animation: {
                                duration: 1200
                            },
                            shadow: false, dataLabels: { style: { textShadow: false } },
                            marker: {
                                enabled: true,
                                symbol: 'circle',
                                radius: 0
                            }
                        }
                    },
                    title: {
                        text: chrtTtl,
                        style: {
                            fontSize: '15px', fontFamily: 'Roboto',
                            fontWeight: '300'
                        },
                    },
                    xAxis: {
                        gridLineWidth: 0,
                        labels: {
                            formatter: function () {
                                return series2[this.value];
                            },
                            rotation: -90,
                        },
                        style: {
                            fontFamily: 'Roboto',
                            fontWeight: '300'
                        }

                    },
                    yAxis: {
                        gridLineDashStyle: 'ShortDot',
                        gridLineColor: '#aaa',
                        gridLineWidth: 1,
                        lineWidth: 1,
                        lineColor: '#aaa',
                        tickWidth: 2,
                        tickColor: '#aaa',
                        title: {
                            text: ' '
                        }
                    },
                    tooltip: {
                        followPointer: true,
                        shared: true
                    },
                    colors: ['#00bcd4', '#F44336', '#ff9800', '#4caf50', '#9c27b0', '#17a886', '#b3b4b7', '#ec407a'],
                    series: series
                });

            }

        }
    </script>
    <script type="text/javascript">
        var tableToExcel = (function () {
            var uri = 'data:application/vnd.ms-excel;base64,'
                , template = '<html xmlns:o="urn:schemas-microsoft-com:office:office" xmlns:x="urn:schemas-microsoft-com:office:excel" xmlns="http://www.w3.org/TR/REC-html40"><head><!--[if gte mso 9]><xml><x:ExcelWorkbook><x:ExcelWorksheets><x:ExcelWorksheet><x:Name>{worksheet}</x:Name><x:WorksheetOptions><x:DisplayGridlines/></x:WorksheetOptions></x:ExcelWorksheet></x:ExcelWorksheets></x:ExcelWorkbook></xml><![endif]--><meta http-equiv="content-type" content="text/plain; charset=UTF-8"/></head><body><table>{table}</table></body></html>'
                , base64 = function (s) { return window.btoa(unescape(encodeURIComponent(s))) }
                , format = function (s, c) { return s.replace(/{(\w+)}/g, function (m, p) { return c[p]; }) }
            return function (table, name) {
                if (!table.nodeType) table = document.getElementById(table)
                var ctx;
                if ($('#hdn_selected_tab').val() == "historianMinmax") {
                    if ($('#hdnminmaxtable').val() == null || $('#hdnminmaxtable').val() == "") {
                        alert("Table is not generated");
                    }
                    else {
                        ctx = { worksheet: name || 'Worksheet', table: $('#hdnminmaxtable').val() }
                    }
                }
                else {
                    if ($('#hdnhistoriantable').val() == null || $('#hdnhistoriantable').val() == "") {
                        alert("Table is not generated");
                    }
                    else {
                        ctx = { worksheet: name || 'Worksheet', table: $('#hdnhistoriantable').val() }
                    }
                }
                window.location.href = uri + base64(format(template, ctx))
            }
        })()
    </script>
    <script type="text/javascript">
        var tableToExcelReport = (function () {
            var uri = 'data:application/vnd.ms-excel;base64,'
                , template = '<html xmlns:o="urn:schemas-microsoft-com:office:office" xmlns:x="urn:schemas-microsoft-com:office:excel" xmlns="http://www.w3.org/TR/REC-html40"><head><!--[if gte mso 9]><xml><x:ExcelWorkbook><x:ExcelWorksheets><x:ExcelWorksheet><x:Name>{worksheet}</x:Name><x:WorksheetOptions><x:DisplayGridlines/></x:WorksheetOptions></x:ExcelWorksheet></x:ExcelWorksheets></x:ExcelWorkbook></xml><![endif]--><meta http-equiv="content-type" content="text/plain; charset=UTF-8"/></head><body><table>{table}</table></body></html>'
                , base64 = function (s) { return window.btoa(unescape(encodeURIComponent(s))) }
                , format = function (s, c) { return s.replace(/{(\w+)}/g, function (m, p) { return c[p]; }) }
            return function (table, name) {
                if (!table.nodeType) table = document.getElementById(table)
                var ctx;
                if ($('#hdnreportstable').val() == null || $('#hdnreportstable').val() == "") {
                    alert("Table is not generated");
                }
                else {
                    ctx = { worksheet: name || 'Worksheet', table: $('#hdnreportstable').val() }
                }
                var selected = $("#uldropdownreports li.active a").attr('id');
                if (selected == 'attrEnergyReport_Group') {
                    exportTableToExcel();
                }
                else {
                    window.location.href = uri + base64(format(template, ctx))
                }

            }
        })()

        function exportTableToExcel() {
            var downloadLink;
            var dataType = 'application/vnd.ms-excel';
            var tableSelect = document.getElementById("tablereport");
            var tableHTML = tableSelect.outerHTML.replace(/ /g, '%20');
            var filename = "";
            // Specify file name
            filename = filename ? filename + '.xls' : 'Group_Report.xls';

            // Create download link element
            downloadLink = document.createElement("a");

            document.body.appendChild(downloadLink);

            if (navigator.msSaveOrOpenBlob) {
                var blob = new Blob(['\ufeff', tableHTML], {
                    type: dataType
                });
                navigator.msSaveOrOpenBlob(blob, filename);
            } else {
                // Create a link to the file
                downloadLink.href = 'data:' + dataType + ', ' + tableHTML;

                // Setting the file name
                downloadLink.download = filename;

                //triggering the function
                downloadLink.click();
            }
        }
    </script>
    <script type="text/javascript">
        function LoadHistorianTableMinmax() {
            var Fid = $('#ddlhistorianfeeders option:selected');
            var n = 0;
            var Fval = "", Fname = "";
            $(Fid).each(function (index, brand) {
                if (n === 0) {
                    Fval = $(this).val();
                    Fname = $(this).text();
                }
                else {
                    Fval += "," + $(this).val();
                    Fname += "," + $(this).val();
                }
                n++;
            });

            var Pid = $('#ddlhistorianparams option:selected');
            var p = 0;
            var Pval = "", Pname = "";
            $(Pid).each(function (index, brand) {
                if (p === 0) {
                    Pval = $(this).val();
                    Pname = $(this).text();
                }
                else {
                    Pval += "," + $(this).val();
                    Pname += "," + $(this).text();
                }
                p++;
            });
            var e = document.getElementById("ddlhistorianparamvsfeeder");
            var pData = [];
            pData[0] = Fval;
            pData[1] = $('#hdnCustomerID').val();
            pData[2] = $('#hdnCustomerDB').val();
            pData[3] = Fval;
            pData[4] = Fname;
            pData[5] = Pval;
            pData[6] = Pname;
            pData[7] = $('#hdnParameterID').val();
            pData[8] = $('#hdnParamName').val();
            pData[9] = $('#hdnparamKMG').val();
            pData[10] = $('#hdnParamAlias').val();
            pData[11] = $('#hdnparamDecimals').val();
            pData[12] = $('#hdnUpldtime').val();
            pData[13] = e.options[e.selectedIndex].value;
            pData[14] = $('#dtp_historian').val();
            pData[15] = $('#historian_todate').val();
            pData[16] = "2";
            pData[17] = $('#hdntrinityfeeders').val();
            pData[18] = $('#hdnFederEnable').val();
            pData[19] = $('#hdnReporteneble').val();
            pData[20] = $('#hdnFeedersName').val();
            var jsonData = JSON.stringify({ pData: pData });
            $.ajax({
                type: "POST",
                url: "WebAPI/smartfi_loghistorydata.asmx/historian_tableMinmax",
                data: jsonData,
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (r) {
                    r = r.d;
                    var data = [];
                    var data1 = [];
                    var data2 = [];
                    var data3 = [];
                    var data4 = [];
                    var data5 = [];
                    var data6 = [];
                    var data7 = [];
                    var data8 = [];
                    var data9 = [];
                    var data10 = [];
                    var data11 = [];
                    var data12 = [];
                    var data13 = [];
                    var data14 = [];
                    var data15 = [];
                    var data16 = [];
                    var data17 = [];
                    var data18 = [];
                    var data19 = [];
                    var data20 = [];
                    var data21 = [];
                    var data = [];
                    var Names = [];
                    var series = [];
                    var ParamName = []; var listData = [];
                    var serprm = []; var prNames;
                    var table = $("<table class='fixed-header-column-one table'/>");
                    var row = $(table[0].insertRow(-1));
                    var bk1 = r[0].prmName;
                    ParamName = bk1.split(",");
                    var forParamCheck;
                    for (var i = 0; i < ParamName.length; i++) {
                        var headerCell;
                        if (ParamName == (i - 1)) {
                            headerCell = $("<tr/><th/><thead/>");
                        }
                        else {
                            headerCell = $("<th/>");
                        }
                        forParamCheck = ParamName[i];
                        headerCell.html(ParamName[i]);
                        row.append(headerCell);
                    }
                    for (var i in r) {
                        var bk = r[i].Value;
                        ParamName = bk.split(",");
                        row = $(table[0].insertRow(-1));
                        for (var j = 0; j < ParamName.length; j++) {

                            var cell = $("<td />");
                            if (j == 0) {
                                cell.html(r[i].Name);
                                row.append(cell);
                                cell = $("<td />");
                                cell.html(ParamName[j + 1]);
                                row.append(cell);
                            }
                            else {
                                cell.html(ParamName[j + 1]);
                            }
                            row.append(cell);
                        }
                    }
                    var dtSl = table.html();
                    dtSl = dtSl.replace('<tbody><tr><th>Parameter', '<table class="fixed-header-column-one table"><thead><tr><th>  Parameter');
                    dtSl = dtSl.replace('Min. Time</th></tr>', 'Min. Time</th></tr></thead><tbody>');
                    var dvTable1 = $("#tablehistorianminmax");
                    dvTable1.html("");
                    dvTable1.append(dtSl + "</table>");


                    var customerName = $('#hdnCstName').val();
                    var CustomerAddr = $('#hdnCstName').val();
                    var CustomerID = $('#hdnCustomerID').val();
                    var img = document.createElement('img');
                    img.src = "Images/CustomerLogo/Customer" + CustomerID + ".png";
                    var tab_text = "<table><tr><th colspan='2' align='center'><font size='6'> <img src=" + img.src + ">" + "</font></th><th colspan='2' align='center'> Historian Minmax Table </th></tr>";
                    tab_text += "<tr  ><th>         </th><th>       </th><th>      </th> <th>  </th> </tr>";
                    tab_text += "<tr  ><td colspan='3' align='left' style='border:1px solid black; border-collapse:collapse;'>" + customerName + "</td> <td>  </td> <td colspan='2' align='left' style='border:1px solid black; border-collapse:collapse;'>From Date:-</td> <td colspan='2' align='left' style='border:1px solid black;border-collapse:collapse;'>" + $('#dtp_historian').val() + "</td></tr>";
                    tab_text += "</table>";
                    var dtSl2 = $('#tablehistorianminmax').html();
                    var count1 = (dtSl2.match(/tr/g) || []).length;
                    dtSl2 = dtSl2.replace('<table border="1">', '<table border="2px">');
                    var ig;
                    for (ig = 0; ig < count1; ig++) {
                        dtSl2 = dtSl2.replace('<th>', '<th bgcolor="gray" align="center"><font size="4" color="white">');
                        dtSl2 = dtSl2.replace('</th>', '</font></th>');
                        dtSl2 = dtSl2.replace('<tr>', '<tr align="center">');
                    }
                    tab_text += dtSl2;
                    $('#hdnminmaxtable').val(tab_text);

                    $('.fixed-header-column-one tbody').scroll(function (e) {
                        $('.fixed-header-column-one thead').css("left", -$(".fixed-header-column-one tbody").scrollLeft());
                        $('.fixed-header-column-one thead th:nth-child(1)').css("left", $(".fixed-header-column-one tbody").scrollLeft());
                        $('.fixed-header-column-one tbody td:nth-child(1)').css("left", $(".fixed-header-column-one tbody").scrollLeft());
                    });

                    $('#loadingmsg, #loadingover').addClass('hide');

                }
            });
        }
    </script>
    <script type="text/javascript">
        $(document).ready(function () {
            $("#btnGenerate_Historian").on('click', function (e) {
                $('#loadingmsg, #loadingover').removeClass('hide');

                var status = navigator.onLine;
                //--check
                if (status == true) {
                    var e1 = document.getElementById("ddlhistorianparamvsfeeder");
                    var Fid = $('#ddlhistorianfeeders option:selected');
                    var n = 0;
                    var Fval = "", Fname = "";
                    $(Fid).each(function (index, brand) {
                        if (n === 0) {
                            Fval = $(this).val();
                            Fname = $(this).text();
                        }
                        else {
                            Fval += "," + $(this).val();
                            Fname += "," + $(this).val();
                        }
                        n++;
                    });
                    var Pid = $('#ddlhistorianparams option:selected');
                    var p = 0;
                    var Pval = "", Pname = "";
                    $(Pid).each(function (index, brand) {
                        if (p === 0) {
                            Pval = $(this).val();
                            Pname = $(this).text();
                        }
                        else {
                            Pval += "," + $(this).val();
                            Pname += "," + $(this).text();
                        }
                        p++;
                    });

                    if ($('#hdn_selected_tab').val() == "historianMinmax") {
                        if (n == 0) {
                            swal({
                                title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Please select atleast one feeder to generate minmax</b>',
                                allowOutsideClick: true,
                                html: true
                            },
                                function () {
                                    $('#loadingmsg, #loadingover').addClass('hide');
                                });
                            return;
                        }
                        if (p == 0) {
                            swal({
                                title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Please select atleast one parameter minmax</b>',
                                //text: 'Hi',
                                //type: 'success',
                                allowOutsideClick: true,
                                html: true
                            },
                                function () {
                                    $('#loadingmsg, #loadingover').addClass('hide');
                                });
                            return;
                        }
                        LoadHistorianTableMinmax();
                    }
                    else {
                        if (n == 0) {
                            swal({
                                title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Please select atleast one feeder to generate chart and table</b>',
                                //text: 'Hi',
                                //type: 'success',
                                allowOutsideClick: true,
                                html: true
                            },
                                function () {
                                    $('#loadingmsg, #loadingover').addClass('hide');
                                });
                            return;
                        }
                        if (p == 0) {
                            swal({
                                title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Please select atleast one parameter chart and table</b>',
                                //text: 'Hi',
                                //type: 'success',
                                allowOutsideClick: true,
                                html: true
                            },
                                function () {
                                    $('#loadingmsg, #loadingover').addClass('hide');
                                });
                            return;
                        }
                        if (e1.options[e1.selectedIndex].value == 0 && n >= 21) {
                            swal({
                                title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Feeders should not be greater than 20 chart and table</b>',
                                //text: 'Hi',
                                //type: 'success',
                                allowOutsideClick: true,
                                html: true
                            },
                                function () {
                                    $('#loadingmsg, #loadingover').addClass('hide');
                                });
                            return;
                        }
                        if (e1.options[e1.selectedIndex].value == 0 && p >= 21) {
                            swal({
                                title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Parameters should not be greater than 20 chart and table</b>',
                                //text: 'Hi',
                                //type: 'success',
                                allowOutsideClick: true,
                                html: true
                            },
                                function () {
                                    $('#loadingmsg, #loadingover').addClass('hide');
                                });
                            return;
                        }
                        LoadHistorianTable();
                    }
                    e.preventDefault();
                }
                else if (status == false) {
                    swal({
                        title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">There is no internet connection. Please try again later.</b>',
                        //text: 'Hi',
                        type: 'warning',
                        allowOutsideClick: true,
                        html: true
                    },
                        function () {
                            $('#loadingmsg, #loadingover').addClass('hide');
                        });
                }
                //--/.check
            });
        });
    </script>
    <script type="text/javascript">
        $(document).ready(function () {
            $("#btnhistorianprint").on('click', function (e) {
                var e1 = document.getElementById("ddlhistorianparamvsfeeder");
                var Fid = $('#ddlhistorianfeeders option:selected');
                var n = 0;
                var Fval = "", Fname = "";
                $(Fid).each(function (index, brand) {
                    if (n === 0) {
                        Fval = $(this).val();
                        Fname = $(this).text();
                    }
                    else {
                        Fval += "," + $(this).val();
                        Fname += "," + $(this).val();
                    }
                    n++;
                });
                var Pid = $('#ddlhistorianparams option:selected');
                var p = 0;
                var Pval = "", Pname = "";
                $(Pid).each(function (index, brand) {
                    if (p === 0) {
                        Pval = $(this).val();
                        Pname = $(this).text();
                    }
                    else {
                        Pval += "," + $(this).val();
                        Pname += "," + $(this).text();
                    }
                    p++;
                });

                if ($('#hdn_selected_tab').val() == "historianMinmax") {
                    if (n == 0) {
                        swal({
                            title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Please select atleast one feeder to generate minmax</b>',
                            allowOutsideClick: true,
                            html: true
                        },
                            function () {
                                $('#loadingmsg, #loadingover').addClass('hide');
                            });
                        return;
                    }
                    if (p == 0) {
                        swal({
                            title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Please select atleast one parameter minmax</b>',
                            //text: 'Hi',
                            //type: 'success',
                            allowOutsideClick: true,
                            html: true
                        },
                            function () {
                                $('#loadingmsg, #loadingover').addClass('hide');
                            });
                        return;
                    }
                    LoadHistorianTableMinmax();
                }
                else {
                    if (n == 0) {
                        swal({
                            title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Please select atleast one feeder to generate chart and table</b>',
                            //text: 'Hi',
                            //type: 'success',
                            allowOutsideClick: true,
                            html: true
                        },
                            function () {
                                $('#loadingmsg, #loadingover').addClass('hide');
                            });
                        return;
                    }
                    if (p == 0) {
                        swal({
                            title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Please select atleast one parameter chart and table</b>',
                            //text: 'Hi',
                            //type: 'success',
                            allowOutsideClick: true,
                            html: true
                        },
                            function () {
                                $('#loadingmsg, #loadingover').addClass('hide');
                            });
                        return;
                    }
                    if (e1.options[e1.selectedIndex].value == 0 && n >= 21) {
                        swal({
                            title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Feeders should not be greater than 20 chart and table</b>',
                            //text: 'Hi',
                            //type: 'success',
                            allowOutsideClick: true,
                            html: true
                        },
                            function () {
                                $('#loadingmsg, #loadingover').addClass('hide');
                            });
                        return;
                    }
                    if (e1.options[e1.selectedIndex].value == 0 && p >= 21) {
                        swal({
                            title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Parameters should not be greater than 20 chart and table</b>',
                            //text: 'Hi',
                            //type: 'success',
                            allowOutsideClick: true,
                            html: true
                        },
                            function () {
                                $('#loadingmsg, #loadingover').addClass('hide');
                            });
                        return;
                    }

                    var dtSl = "<html><body>" + $('#hdnhistoriantable').val() + "</body></html>";

                    dtSl = dtSl.replace('<table class="fixed-header-column-one table"><thead><tr align="center"><th bgcolor="gray" align="center"><font size="4" color="white">  Log Date / Time', '<table style="border:2px solid #eee;  font-family:Roboto; font-weight:300;"><thead ><tr style="background-color:#999; color:#fff;"><th style="min-width:130px; text-align:center;">  Log Date / Time');

                    var count1 = (dtSl.match(/tr/g) || []).length;
                    var ig = 0;
                    for (ig = 0; ig < count1; ig++) {
                        dtSl = dtSl.replace('<th>', '<th style="min-width:100px; text-align:center;">');
                        dtSl = dtSl.replace('<tr>', '<tr style="text-align:center;">');
                    }

                    var oldstr = document.body.innerHTML;
                    document.body.innerHTML = dtSl;
                    window.print();
                }
                e.preventDefault();
            });
        });
    </script>
    <script type="text/javascript">
        function ReportsData(typeofreprt) {
            var Fid = $('#ddlhistorianfeeders option:selected');
            var n = 0;
            var Fval = "", Fname = "";
            $(Fid).each(function (index, brand) {
                if (n === 0) {
                    Fval = $(this).val();
                    Fname = $(this).text();
                }
                else {
                    Fval += "," + $(this).val();
                    Fname += "," + $(this).val();
                }
                n++;
            });
            var parametersnd;
            var Pid;
            var p = 0;
            var Pval = "", Pname = "";
            var e = document.getElementById("ddlReports_Parameter");
            if (typeofreprt == 0 || typeofreprt == 1 || typeofreprt == 2) {
                Pid = $('#ddlhistorianparams option:selected');
                $(Pid).each(function (index, brand) {
                    if (p === 0) {
                        Pval = $(this).val();
                        Pname = $(this).text();
                    }
                    else {
                        Pval += "," + $(this).val();
                        Pname += "," + $(this).text();
                    }
                    p++;
                });
            }
            else {
                Pid = $('#ddlReports_Parameter option:selected');
                $(Pid).each(function (index, brand) {
                    if (p === 0) {
                        Pval = $(this).val();
                        Pname = $(this).text();
                    }
                    else {
                        Pval += "," + $(this).val();
                        Pname += "," + $(this).text();
                    }
                    p++;
                });
            }
            var e1 = document.getElementById("ddlminutewiseType");
            var e4 = document.getElementById("ddlshifttime_one");
            var e5 = document.getElementById("ddlshifttime_two");
            var e6 = document.getElementById("ddlshifttime_three");
            var e7 = document.getElementById("ddlshifttime_four");
            var e8 = document.getElementById("ddlshifttime_five");
            var e9 = document.getElementById("ddlshifttime_six");
            var Ordr = document.getElementById("ddltypeofcharthistorianOrdr");
            var pData = [];
            pData[0] = Fval;
            pData[1] = $('#hdnCustomerID').val();
            pData[2] = $('#hdnCustomerDB').val();
            pData[3] = Fval;
            pData[4] = Fname;
            pData[5] = Pval;
            pData[6] = Pname;
            pData[7] = $('#hdnParameterID').val();
            pData[8] = $('#hdnParamName').val();
            pData[9] = $('#hdnparamKMG').val();
            pData[10] = $('#hdnParamAlias').val();
            pData[11] = $('#hdnparamDecimals').val();
            pData[12] = $('#hdnUpldtime').val();
            pData[13] = e.options[e.selectedIndex].value;
            pData[14] = $('#dtp_report_fromtodate').val();
            pData[15] = $('#dtpto_logbook_hourly').val();
            pData[16] = "2";
            pData[17] = $('#hdntrinityfeeders').val();
            pData[18] = $('#hdnFederEnable').val();
            pData[19] = $('#hdnReporteneble').val();
            pData[20] = $('#hdnFeedersName').val();
            pData[21] = e1.options[e1.selectedIndex].value;
            pData[22] = typeofreprt;
            pData[23] = $('#hdnGroupIDs').val();
            pData[24] = $('#hdnGroupNames').val();
            pData[25] = e4.options[e4.selectedIndex].text;
            pData[26] = e5.options[e5.selectedIndex].text;
            pData[27] = e6.options[e6.selectedIndex].text;
            pData[28] = e7.options[e7.selectedIndex].text;
            pData[29] = e8.options[e8.selectedIndex].text;
            pData[30] = e9.options[e9.selectedIndex].text;
            pData[31] = Ordr.options[Ordr.selectedIndex].value;
            var jsonData = JSON.stringify({ pData: pData });
            $.ajax({
                type: "POST",
                url: "WebFCMAPI/smartfiFCM_reports.asmx/reporttable",
                data: jsonData,
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (r) {
                    r = r.d;
                    $('#loadingmsg, #loadingover').addClass('hide');
                    var data = [];
                    var data1 = [];
                    var data2 = [];
                    var data3 = [];
                    var data4 = [];
                    var data5 = [];
                    var data6 = [];
                    var data7 = [];
                    var data8 = [];
                    var data9 = [];
                    var data10 = [];
                    var data11 = [];
                    var data12 = [];
                    var data13 = [];
                    var data14 = [];
                    var data15 = [];
                    var data16 = [];
                    var data17 = [];
                    var data18 = [];
                    var data19 = [];
                    var data20 = [];
                    var data21 = [];
                    var datagrp = [];
                    var groupNamef;
                    var Names = [];
                    var series = [];
                    var ParamName = []; var listData = [];
                    var serprm = []; var prNames;
                    var table = $("<table class='fixed-header-column-one table'/>");
                    var row = $(table[0].insertRow(-1));
                    var shiftVal = [];
                    var bk1 = r[0].prmName;
                    ParamName = bk1.split(",");
                    var forParamCheck;
                    for (var i = 0; i < ParamName.length; i++) {
                        var headerCell;
                        if (ParamName == (i - 1)) {
                            headerCell = $("<tr/><th/><thead/>");
                        }
                        else {
                            headerCell = $("<th />");
                        }
                        forParamCheck = ParamName[i];
                        headerCell.html(ParamName[i]);
                        row.append(headerCell);
                    }
                    var lengtcde = r.length;
                    for (var i in r) {
                        var bk = r[i].Value;
                        ParamName = bk.split(",");
                        row = $(table[0].insertRow(-1));
                        for (var j = 0; j < ParamName.length; j++) {
                            var cell = $("<td />");
                            if (j == 0) {
                                cell.html(r[i].Name);
                                row.append(cell);
                                cell = $("<td />");
                                cell.html(ParamName[j + 1]);
                                row.append(cell);
                            }
                            else {
                                cell.html(ParamName[j + 1]);
                            }
                            row.append(cell);



                            if (j == 0) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[1]));
                                data.push(serie);
                            }
                            else if (j == 1) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[2]));
                                data1.push(serie);
                            }
                            else if (j == 2) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[3]));
                                data2.push(serie);
                                if (typeofreprt == 6 && lengtcde - 1 == i) {
                                    var seriee = new Array("Shift 1", parseFloat(ParamName[3]));
                                    shiftVal.push(seriee);
                                }

                            }
                            else if (j == 3) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[4]));
                                data3.push(serie);
                                if (typeofreprt == 7) {
                                    if (ParamName[1].length !== 0) {
                                        groupNamef = ParamName[1];
                                    }
                                    if (ParamName[4].length !== 0) {


                                        var seriee = new Array(groupNamef, parseFloat(ParamName[4]));
                                        datagrp.push(seriee);
                                    }
                                }
                                else if (typeofreprt == 6 && lengtcde - 1 == i) {
                                    var seriee = new Array("Shift 2", parseFloat(ParamName[4]));
                                    shiftVal.push(seriee);
                                }
                            }
                            else if (j == 4) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[5]));
                                data4.push(serie);
                                if (typeofreprt == 6 && lengtcde - 1 == i) {
                                    var seriee = new Array("Shift 3", parseFloat(ParamName[5]));
                                    shiftVal.push(seriee);
                                }
                            }
                            else if (j == 5) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[6]));
                                data5.push(serie);

                            }
                            else if (j == 6) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[7]));
                                data6.push(serie);
                            }
                            else if (j == 7) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[8]));
                                data7.push(serie);
                            }
                            else if (j == 8) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[9]));
                                data8.push(serie);
                            }
                            else if (j == 9) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[10]));
                                data9.push(serie);
                            }
                            else if (j == 10) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[11]));
                                data10.push(serie);
                            }
                            else if (j == 11) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[12]));
                                data11.push(serie);
                            }
                            else if (j == 12) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[13]));
                                data12.push(serie);
                            }
                            else if (j == 13) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[14]));
                                data13.push(serie);
                            }
                            else if (j == 14) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[15]));
                                data14.push(serie);
                            }
                            else if (j == 15) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[16]));
                                data15.push(serie);
                            }
                            else if (j == 16) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[17]));
                                data16.push(serie);
                            }
                            else if (j == 17) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[18]));
                                data17.push(serie);
                            }
                            else if (j == 18) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[19]));
                                data18.push(serie);
                            }
                            else if (j == 19) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[20]));
                                data19.push(serie);
                            }
                            else if (j == 20) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[21]));
                                data20.push(serie);
                            }
                            else if (j == 21) {
                                var serie = new Array(r[i].Name, parseFloat(ParamName[22]));
                                data21.push(serie);
                            }
                        }
                        Names.push(r[i].NameHour);
                    }

                    var dtSl = table.html();
                    dtSl = dtSl.replace('<tbody><tr><th>Log Date / Time', '<table class="fixed-header-column-one table"><thead><tr><th>  Log Date / Time');
                    dtSl = dtSl.replace(forParamCheck + '</th></tr>', forParamCheck + '</th></tr></thead><tbody>');
                    var dvTable1 = $("#tablereport");
                    dvTable1.html("");
                    dvTable1.append(dtSl + "</table>");

                    var spDate = [];
                    spDate = $('#dtp_report_fromtodate').val().split("-");
                    var customerName = $('#hdnCstName').val();
                    var CustomerAddr = $('#hdnCstName').val();
                    var CustomerID = $('#hdnCustomerID').val();
                    var en = document.getElementById("ddlReports_Parameter");
                    var img = document.createElement('img');
                    img.src = "Images/CustomerLogo/Customer" + CustomerID + ".png";
                    var tab_text = "";
                    if (typeofreprt == 0) {
                        tab_text = "<table><tr><th colspan='2' align='center'><font size='6'> <img src=" + img.src + ">" + "</font></th><th colspan='2' align='center'> LogBook Report </th></tr>";
                    }
                    else if (typeofreprt == 1) {
                        tab_text = "<table><tr><th colspan='2' align='center'><font size='6'> <img src=" + img.src + ">" + "</font></th><th colspan='2' align='center'> Mintute Wise Paremeter Report </th></tr>";
                    }
                    else if (typeofreprt == 2) {
                        tab_text = "<table><tr><th colspan='2' align='center'><font size='6'> <img src=" + img.src + ">" + "</font></th><th colspan='2' align='center'> Mintute Wise Feeder Report </th></tr>";
                    }
                    else if (typeofreprt == 3) {
                        tab_text = "<table><tr><th colspan='2' align='center'><font size='6'> <img src=" + img.src + ">" + "</font></th><th colspan='2' align='center'> Daily Energy Report </th></tr>";
                    }
                    else if (typeofreprt == 4) {
                        tab_text = "<table><tr><th colspan='2' align='center'><font size='6'> <img src=" + img.src + ">" + "</font></th><th colspan='2' align='center'> Monthly Energy Report </th></tr>";
                    }
                    else if (typeofreprt == 5) {
                        tab_text = "<table><tr><th colspan='2' align='center'><font size='6'> <img src=" + img.src + ">" + "</font></th><th colspan='2' align='center'> Hourly Wise Report </th></tr>";
                    }
                    else if (typeofreprt == 6) {
                        tab_text = "<table><tr><th colspan='2' align='center'><font size='6'> <img src=" + img.src + ">" + "</font></th><th colspan='2' align='center'> Shift Energy Report </th></tr>";
                    }
                    else if (typeofreprt == 7) {
                        tab_text = "<table><tr><th colspan='2' align='center'><font size='6'> <img src=" + img.src + ">" + "</font></th><th colspan='2' align='center'> Group Energy Report </th></tr>";
                    }
                    else if (typeofreprt == 8) {
                        tab_text = "<table><tr><th colspan='2' align='center'><font size='6'> <img src=" + img.src + ">" + "</font></th><th colspan='2' align='center'> Feeder Comparision Report </th></tr>";
                    }
                    else if (typeofreprt == 9) {
                        tab_text = "<table><tr><th colspan='2' align='center'><font size='6'> <img src=" + img.src + ">" + "</font></th><th colspan='2' align='center'> EB / DG Report </th></tr>";
                    }
                    tab_text += "<tr><th>         </th><th>       </th><th>      </th> <th>  </th> <th colspan='2' align='left'style='border:1px solid black;' >Parameter Name  :</th> <th colspan='2' align='left' style='border:1px solid black;'>" + en.options[en.selectedIndex].text + "</th></tr>";
                    tab_text += "<tr  ><td colspan='3' align='left' style='border:1px solid black; border-collapse:collapse;'>" + customerName + "</td> <td>  </td> <td colspan='2' align='left' style='border:1px solid black; border-collapse:collapse;'>From Date:-</td> <td colspan='2' align='left' style='border:1px solid black;border-collapse:collapse;'>" + r[0].xlFrmDate + "</td></tr>";
                    tab_text += "<tr  ><th colspan='3' align='left' style='border:1px solid black; border-collapse:collapse;'> " + CustomerAddr + "</th><td>  </td> <td colspan='2' align='left' style='border:1px solid black;border-collapse:collapse;'>To Date:-</td> <td colspan='2' align='left' style='border:1px solid black;border-collapse:collapse;'>" + r[0].xlToDate + "</td></tr>";

                    tab_text += "</table>";
                    var dtSl = $('#tablereport').html();
                    var count1 = (dtSl.match(/tr/g) || []).length;
                    dtSl = dtSl.replace('<table border="1">', '<table border="2px">');
                    var ig;
                    for (ig = 0; ig < count1; ig++) {
                        dtSl = dtSl.replace('<th>', '<th bgcolor="gray" align="center"><font size="4" color="white">');
                        dtSl = dtSl.replace('</th>', '</font></th>');
                        dtSl = dtSl.replace('<tr>', '<tr align="center">');
                    }
                    tab_text += dtSl;
                    $('#hdnreportstable').val(tab_text);
                    $('.fixed-header-column-one tbody').scroll(function (e) {
                        $('.fixed-header-column-one thead').css("left", -$(".fixed-header-column-one tbody").scrollLeft());
                        $('.fixed-header-column-one thead th:nth-child(1)').css("left", $(".fixed-header-column-one tbody").scrollLeft());
                        $('.fixed-header-column-one tbody td:nth-child(1)').css("left", $(".fixed-header-column-one tbody").scrollLeft());
                    });
                    var bk = r[0].prmName
                    ParamName = bk.split(",");
                    for (var j = 0; j < ParamName.length; j++) {
                        if (j == 1) {
                            series.push({ name: ParamName[j], data: data });
                        }
                        else if (j == 2) {
                            series.push({ name: ParamName[j], data: data1 });
                        }
                        else if (j == 3) {
                            series.push({ name: ParamName[j], data: data2 });
                        }
                        else if (j == 4) {
                            series.push({ name: ParamName[j], data: data3 });
                        }
                        else if (j == 5) {
                            series.push({ name: ParamName[j], data: data4 });
                        }
                        else if (j == 6) {
                            series.push({ name: ParamName[j], data: data5 });
                        }
                        else if (j == 7) {
                            series.push({ name: ParamName[j], data: data6 });
                        }
                        else if (j == 8) {
                            series.push({ name: ParamName[j], data: data7 });
                        }
                        else if (j == 9) {
                            series.push({ name: ParamName[j], data: data8 });
                        }
                        else if (j == 10) {
                            series.push({ name: ParamName[j], data: data9 });
                        }
                        else if (j == 11) {
                            series.push({ name: ParamName[j], data: data10 });
                        }
                        else if (j == 12) {
                            series.push({ name: ParamName[j], data: data11 });
                        }
                        else if (j == 13) {
                            series.push({ name: ParamName[j], data: data12 });
                        }
                        else if (j == 14) {
                            series.push({ name: ParamName[j], data: data13 });
                        }
                        else if (j == 15) {
                            series.push({ name: ParamName[j], data: data14 });
                        }
                        else if (j == 16) {
                            series.push({ name: ParamName[j], data: data15 });
                        }
                        else if (j == 17) {
                            series.push({ name: ParamName[j], data: data16 });
                        }
                        else if (j == 18) {
                            series.push({ name: ParamName[j], data: data17 });
                        }
                        else if (j == 19) {
                            series.push({ name: ParamName[j], data: data18 });
                        }
                        else if (j == 20) {
                            series.push({ name: ParamName[j], data: data19 });
                        }
                    }

                    var e2 = document.getElementById("ddltypeofchartreport");
                    if (typeofreprt == 7) {

                        groupDashboardReport(datagrp, r[0].chartTitle, "");
                    }
                    else if (typeofreprt == 6) {

                        groupDashboardReport(shiftVal, r[0].chartTitle, "");
                    }
                    else {
                        if (e2.options[e2.selectedIndex].value == 0) {

                            DreawChartReport(series, Names, r[0].chartTitle);
                        }
                        else if (e2.options[e2.selectedIndex].value == 1) {
                            DreawChartColumnReport(series, Names, r[0].chartTitle);
                        }
                        else if (e2.options[e2.selectedIndex].value == 2) {
                            DreawChartAreaReport(series, Names, r[0].chartTitle);
                        }
                    }
                }
            });
            function DreawChartReport(series, series2, chrtTtl) {
                $('#chartreport').highcharts({
                    chart: {
                        type: 'spline',
                        backgroundColor: 'transparent',
                        animation: Highcharts.svg,
                        zoomType: 'x',
                        resetZoomButton: {
                            position: {
                                align: 'right',
                                x: 5,
                                y: -5
                            }
                        }
                    },
                    credits: {
                        enabled: false
                    },
                    exporting: { enabled: true },
                    plotOptions: {
                        series: {
                            turboThreshold: 10000,
                            animation: false,
                            shadow: false, dataLabels: { style: { textShadow: false } },
                            marker: {
                                enabled: true,
                                symbol: 'circle',
                                radius: 0
                            }
                        }
                    },
                    title: {
                        text: chrtTtl,
                        style: {
                            fontSize: '15px'
                        },
                    },
                    xAxis: {
                        allowDecimals: true,
                        gridLineWidth: 1,
                        labels: {
                            formatter: function () {
                                return series2[this.value];
                            },
                            rotation: -90,
                        },

                    },
                    tooltip: {
                        followPointer: true,
                        shared: true
                    },
                    colors: ['#0099C6', '#FF9900', '#22AA99', '#329262', '#DC3912', '#5574A6', '#DD4477', '#3B3EAC', '#8B0707'],
                    series: series
                });
            }
            function DreawChartColumnReport(series, series2, chrtTtl) {
                $('#chartreport').highcharts({
                    chart: {
                        type: 'column',
                        backgroundColor: 'transparent',
                        animation: Highcharts.svg,
                        zoomType: 'x',
                        resetZoomButton: {
                            position: {
                                align: 'right',
                                x: 5,
                                y: -5
                            }
                        }
                    },
                    credits: {
                        enabled: false
                    },
                    exporting: { enabled: true },
                    plotOptions: {
                        series: {
                            turboThreshold: 10000,
                            animation: false,
                            shadow: false, dataLabels: { style: { textShadow: false } },
                            marker: {
                                enabled: true,
                                symbol: 'circle',
                                radius: 0
                            }
                        }
                    },
                    title: {
                        text: chrtTtl,
                        style: {
                            fontSize: '15px'
                        },
                    },
                    xAxis: {
                        gridLineWidth: 1,
                        labels: {
                            formatter: function () {
                                return series2[this.value];
                            },
                            rotation: -90,
                        },

                    },
                    tooltip: {
                        followPointer: true,
                        shared: true
                    },
                    colors: ['#0099C6', '#FF9900', '#22AA99', '#329262', '#DC3912', '#5574A6', '#DD4477', '#3B3EAC', '#8B0707'],
                    series: series
                });

            }

            function DreawChartAreaReport(series, series2, chrtTtl) {
                $('#chartreport').highcharts({
                    chart: {
                        type: 'areaspline',
                        backgroundColor: 'transparent',
                        animation: Highcharts.svg,
                        zoomType: 'x',
                        resetZoomButton: {
                            position: {
                                align: 'right',
                                x: 5,
                                y: -5
                            }
                        }
                    },
                    credits: {
                        enabled: false
                    },
                    exporting: { enabled: true },
                    plotOptions: {
                        series: {
                            turboThreshold: 10000,
                            animation: false,
                            shadow: false, dataLabels: { style: { textShadow: false } },
                            marker: {
                                enabled: true,
                                symbol: 'circle',
                                radius: 0
                            }
                        }
                    },
                    title: {
                        text: chrtTtl,
                        style: {
                            fontSize: '15px'
                        },
                    },
                    xAxis: {
                        gridLineWidth: 1,
                        labels: {
                            formatter: function () {
                                return series2[this.value];
                            },
                            rotation: -90,
                        },

                    },
                    tooltip: {
                        followPointer: true,
                        shared: true
                    },
                    colors: ['#0099C6', '#FF9900', '#22AA99', '#329262', '#DC3912', '#5574A6', '#DD4477', '#3B3EAC', '#8B0707'],
                    series: series
                });

            }

        }
    </script>
    

   

    <script type="text/javascript">
        function getMinmaxScrolledChart(typeofreprt, typeDate) {
            var Fid = $('#ddldashboard_feders option:selected');
            var n = 0;
            var Fval = "", Fname = "";
            $(Fid).each(function (index, brand) {
                if (n === 0) {
                    Fval = $(this).val();
                    Fname = $(this).text();
                }
                else {
                    Fval += "," + $(this).val();
                    Fname += "," + $(this).val();
                }
                n++;
            });
            var parametersnd;
            var Pid;
            var p = 0;
            var Pval = "", Pname = "";
            var e = document.getElementById("ddlparameter_hookview");
            if (typeofreprt == 0 || typeofreprt == 1 || typeofreprt == 2) {
                Pid = $('#ddlparameter_hookview option:selected');
                $(Pid).each(function (index, brand) {
                    if (p === 0) {
                        Pval = $(this).val();
                        Pname = $(this).text();
                    }
                    else {
                        Pval += "," + $(this).val();
                        Pname += "," + $(this).text();
                    }
                    p++;
                });
            }
            else {
                Pid = $('#ddlparameter_hookview option:selected');
                $(Pid).each(function (index, brand) {
                    if (p === 0) {
                        Pval = $(this).val();
                        Pname = $(this).text();
                    }
                    else {
                        Pval += "," + $(this).val();
                        Pname += "," + $(this).text();
                    }
                    p++;
                });
            }
            var pData = [];
            pData[0] = Fval;
            pData[1] = $('#hdnCustomerID').val();
            pData[2] = $('#hdnCustomerDB').val();
            pData[3] = Fval;
            pData[4] = Fname;
            pData[5] = Pval;
            pData[6] = Pname;
            pData[7] = $('#hdnParameterID').val();
            pData[8] = $('#hdnParamName').val();
            pData[9] = $('#hdnparamKMG').val();
            pData[10] = $('#hdnParamAlias').val();
            pData[11] = $('#hdnparamDecimals').val();
            pData[12] = $('#hdnUpldtime').val();
            pData[13] = e.options[e.selectedIndex].value;
            pData[14] = $('#lbl_cal_monthname').text();
            pData[15] = $('#lbl_cal_monthname').text();
            pData[16] = "2";
            pData[17] = $('#hdntrinityfeeders').val();
            pData[18] = $('#hdnFederEnable').val();
            pData[19] = $('#hdnReporteneble').val();
            pData[20] = $('#hdnFeedersName').val();
            pData[21] = typeDate;

            var jsonData = JSON.stringify({ pData: pData });
            $.ajax({
                type: "POST",
                url: "ensmartloadingservices/ensmart_calender_chart.asmx/ensmart_calender_Minmax",
                data: jsonData,
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (r) {
                    r = r.d;
                    if (r.length === 0) {
                        $('#lblhookviewmaxTime').text("--:--");
                        $('#lblhookviewManval').text("--");

                        $('#lblhookviewminTime').text("--:--");
                        $('#lblhookviewMinval').text("--");

                        $('#lblhookviewLastupdTime').text("--:--");
                        $('#lblhookviewLastUpdval').text("--");
                        $('#lbl_minmax_fullscreen').text("--");
                    }
                    else {
                        $('#lbl_minmax_fullscreen').text(r[0].Tile);
                        $('#lblhookviewmaxTime').text(r[0].Name);
                        $('#lblhookviewManval').text(r[0].Value);

                        $('#lblhookviewminTime').text(r[1].Name);
                        $('#lblhookviewMinval').text(r[1].Value);

                        $('#lblhookviewLastupdTime').text(r[2].Name);
                        $('#lblhookviewLastUpdval').text(r[2].Value);
                    }
                }
            });
        }
    </script>

    <script type="text/javascript">
        function groupDashboardReport(series, titlename, Kmgtype) {
            Highcharts.chart('chartreport', {
                chart: {
                    plotBackgroundColor: null,
                    plotBorderWidth: null,
                    plotShadow: false,
                    type: 'pie',
                    backgroundColor: 'transparent',
                    options3d: {
                        enabled: true,
                        alpha: 45,
                        beta: 0
                    }
                },
                title: {
                    text: ' '
                },
                credits: { enabled: false },
                exporting: { enabled: true },
                tooltip: {
                    pointFormat: '{series.name}: <b>{point.percentage:.1f}%</b>'
                },
                plotOptions: {
                    pie: {
                        allowPointSelect: true,
                        cursor: 'pointer',
                        depth: 40,
                        showInLegend: true,
                        dataLabels: {
                            enabled: false,
                            format: '{point.name}'
                        }
                    }
                },
                legend: {
                    enabled: true,
                    allowDecimals: true,
                    layout: 'vertical',
                    align: 'left',
                    color: '#aaa',
                    itemStyle: { fontFamily: 'Roboto', fontWeight: '300', 'font-size': '20px', color: '#000000' },
                    verticalAlign: 'middle',
                    labelFormatter: function () {
                        return this.name + ': Units : ' + this.y;
                    }
                },
                //colors:['#5485BC', '#AA8C30', '#5C9384', '#981A37', '#FCB319','#86A033', '#614931', '#00526F', '#594266', '#cb6828', '#aaaaab', '#a89375'],

                colors: ['#00bcd4', '#F44336', '#ff9800', '#4caf50', '#9c27b0', '#17a886', '#b3b4b7', '#ec407a'],
                series: [{
                    type: 'pie',
                    name: 'Group',
                    data: series,
                    center: ['50%'],
                }]
            });
            $('#CEODashboard_ChartTwo').highcharts().reflow();
        }
    </script>
    <script type="text/javascript">
        $(document).ready(function () {
            $("#btnReport_Generate").on('click', function (e) {
                $('#loadingmsg, #loadingover').removeClass('hide');

                var status = navigator.onLine;
                //--check
                if (status == true) {
                    var e1 = document.getElementById("ddlhistorianparamvsfeeder");
                    var Fid = $('#ddlhistorianfeeders option:selected');
                    var n = 0;
                    var Fval = "", Fname = "";
                    $(Fid).each(function (index, brand) {
                        if (n === 0) {
                            Fval = $(this).val();
                            Fname = $(this).text();
                        }
                        else {
                            Fval += "," + $(this).val();
                            Fname += "," + $(this).val();
                        }
                        n++;
                    });
                    var Pid = $('#ddlhistorianparams option:selected');
                    var p = 0;
                    var Pval = "", Pname = "";
                    $(Pid).each(function (index, brand) {
                        if (p === 0) {
                            Pval = $(this).val();
                            Pname = $(this).text();
                        }
                        else {
                            Pval += "," + $(this).val();
                            Pname += "," + $(this).text();
                        }
                        p++;
                    });

                    var selected = $("#uldropdownreports li.active a").attr('id');



                    if (selected == "attrLogReportHourly") {
                        if (n == 0) {
                            swal({
                                title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Please select atleast one feeder to generate minmax</b>',
                                allowOutsideClick: true,
                                html: true
                            },
                                function () {
                                    $('#loadingmsg, #loadingover').addClass('hide');
                                });
                            return;
                        }
                        ReportsData(0);
                    }
                    else if (selected == "attrLogReportMinutewiseParam") {
                        if (n == 0) {
                            swal({
                                title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Please select atleast one feeder to generate minmax</b>',
                                allowOutsideClick: true,
                                html: true
                            },
                                function () {
                                    $('#loadingmsg, #loadingover').addClass('hide');
                                });
                            return;
                        }
                        if (p == 0) {
                            swal({
                                title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Please select atleast one parameter minmax</b>',
                                allowOutsideClick: true,
                                html: true
                            },
                                function () {
                                    $('#loadingmsg, #loadingover').addClass('hide');
                                });
                            return;
                        }
                        ReportsData(1);
                    }
                    else if (selected == "attrLogReportMinutewiseFeeder") {
                        if (n == 0) {
                            swal({
                                title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Please select atleast one feeder to generate minmax</b>',
                                allowOutsideClick: true,
                                html: true
                            },
                                function () {
                                    $('#loadingmsg, #loadingover').addClass('hide');
                                });
                            return;
                        }
                        if (p == 0) {
                            swal({
                                title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Please select atleast one parameter minmax</b>',
                                allowOutsideClick: true,
                                html: true
                            },
                                function () {
                                    $('#loadingmsg, #loadingover').addClass('hide');
                                });
                            return;
                        }
                        ReportsData(2);
                    }
                    else if (selected == "attrEnergyReport_Daily") {
                        if (n == 0) {
                            swal({
                                title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Please select atleast one feeder to generate minmax</b>',
                                allowOutsideClick: true,
                                html: true
                            },
                                function () {
                                    $('#loadingmsg, #loadingover').addClass('hide');
                                });
                            return;
                        }
                        ReportsData(3);
                    }
                    else if (selected == "attrEnergyReport_Monthly") {
                        if (n == 0) {
                            swal({
                                title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Please select atleast one feeder to generate minmax</b>',
                                allowOutsideClick: true,
                                html: true
                            },
                                function () {
                                    $('#loadingmsg, #loadingover').addClass('hide');
                                });
                            return;
                        }
                        ReportsData(4);
                    }
                    else if (selected == "attrEnergyReport_MinutesHourReport") {
                        if (n == 0) {
                            swal({
                                title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Please select atleast one feeder to generate minmax</b>',
                                allowOutsideClick: true,
                                html: true
                            },
                                function () {
                                    $('#loadingmsg, #loadingover').addClass('hide');
                                });
                            return;
                        }
                        ReportsData(5);
                    }
                    else if (selected == "attrEnergyReport_Shift") {
                        ReportsData(6);
                    }
                    else if (selected == "attrEnergyReport_Group") {

                        ReportsData(7);
                    }
                    else if (selected == "attrEnergyReport_FeederComparision") {
                        ReportsData(8);
                    }
                    else if (selected == "attrEnergyReport_EBDG") {
                        ReportsData(9);
                    }
                    else if (selected == "attrAnalysisReport_Alarms") {
                        ReportsData(10);
                    }
                    e.preventDefault();

                }
                else if (status == false) {
                    swal({
                        title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">There is no internet connection. Please try again later.</b>',
                        //text: 'Hi',
                        type: 'warning',
                        allowOutsideClick: true,
                        html: true
                    },
                        function () {
                            $('#loadingmsg, #loadingover').addClass('hide');
                        });
                }
                //--/.check
            });
        });
    </script>

   <script type="text/javascript">    
       $(document).ready(function SingleWindow() {
           $("#btnanalysis_generate_singlewindow").on('click', function (e) {
               $('#loadingmsg, #loadingover').removeClass('hide');

               var status = navigator.onLine;
               //--check
               if (status == true) {
                   e.preventDefault();
                   var e = document.getElementById("ddl_singlewindow_feeder");
                   var e1 = document.getElementById("ddl_singlewindow_parameter");
                   var pData = [];
                   pData[0] = e.options[e.selectedIndex].value;
                   pData[1] = $('#hdnCustomerID').val();
                   pData[2] = $('#hdnCustomerDB').val();
                   pData[3] = e.options[e.selectedIndex].value;
                   pData[4] = e.options[e.selectedIndex].text;
                   pData[5] = e1.options[e1.selectedIndex].value;
                   pData[6] = e1.options[e1.selectedIndex].text;
                   pData[7] = $('#hdnParameterID').val();
                   pData[8] = $('#hdnParamName').val();
                   pData[9] = $('#hdnparamKMG').val();
                   pData[10] = $('#hdnParamAlias').val();
                   pData[11] = $('#hdnparamDecimals').val();
                   pData[12] = $('#hdnUpldtime').val();
                   pData[13] = $('#dtp_report_analysiswindowone').val();
                   pData[14] = $('#hdntrinityfeeders').val();
                   pData[15] = $('#hdnFederEnable').val();
                   pData[16] = $('#hdnReporteneble').val();
                   pData[17] = $('#hdnFeedersName').val();

                   var jsonData = JSON.stringify({ pData: pData });
                   $.ajax({
                       type: "POST",
                       url: "ensmartloadingservices/analysis_WindowCharts.asmx/GetSinglWindow",
                       data: jsonData,
                       contentType: "application/json; charset=utf-8",
                       dataType: "json",
                       success: function (r) {
                           $('#loadingmsg, #loadingover').addClass('hide');
                           r = r.d;
                           var MeterName;
                           var ParamName = [];
                           var chartTitle;
                           var data = [];
                           var data1 = [];
                           var series = [];

                           MeterName = e1.options[e1.selectedIndex].text;
                           if (r.length === 0) {

                               DreawChart(series, data, "No Data Found");
                           }
                           else {
                               for (var i in r) {
                                   var serie = new Array(r[i].prMName);
                                   chartTitle = serie;
                                   break;
                               }
                               for (var i in r) {
                                   var serie = new Array(r[i].Name);
                                   data.push(serie);
                               }
                               for (var i in r) { var serie = new Array(r[i].Name, r[i].Value); data1.push(serie); }
                               series.push({
                                   name: MeterName,
                                   data: data1
                               });
                               DreawChart(series, data, chartTitle);
                           }
                       }
                   });
               }
               else if (status == false) {
                   swal({
                       title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">There is no internet connection. Please try again later.</b>',
                       //text: 'Hi',
                       type: 'warning',
                       allowOutsideClick: true,
                       html: true
                   },
                       function () {
                           $('#loadingmsg, #loadingover').addClass('hide');
                       });
               }
               //--/.check

           });



           function DreawChart(series, series2, titlsnm) {
               $('#divChartAnalysis_SingleWindow').highcharts({
                   chart: {
                       plotBackgroundColor: null,
                       plotBorderWidth: null,
                       plotShadow: false,
                       type: 'areaspline',
                       animation: Highcharts.svg,
                       reflow: true,
                       redraw: true,
                       zoomType: 'x',
                       resetZoomButton: {
                           position: {
                               align: 'right',
                               x: 5,
                               y: -5
                           }
                       }
                   },
                   credits: {
                       enabled: false
                   },
                   plotOptions: {
                       series: {
                           turboThreshold: 10000,
                           animation: false,
                           shadow: false, dataLabels: { style: { textShadow: false } },
                           marker: {
                               enabled: true,
                               symbol: 'circle',
                               radius: 0,
                           }
                       }
                   },
                   title: {
                       text: titlsnm,
                       style: {
                           fontSize: '15px'
                       },
                   },
                   xAxis: {
                       lineColor: '#777',
                       tickColor: '#777',
                       labels: {
                           formatter: function () {
                               return this.value; // clean, unformatted number for year
                           },
                           style: {
                               color: '#777'
                           }
                       }

                   },
                   yAxis: {
                       title: null,
                       gridLineDashStyle: 'ShortDot',
                       showEmpty: false,
                       lineColor: '#777',
                       tickColor: '#777',
                       labels: {
                           style: {
                               color: '#777'
                           }
                       }
                   },
                   tooltip: {
                       followPointer: true,
                       shared: true
                   },
                   colors: ['#4caf50'],
                   series: series
               });
           }


       });
   </script>

   <script type="text/javascript">    
       $(document).ready(function FourWindow() {
           $("#btnanalysis_generate_fourwindow").on('click', function (e) {
               $('#loadingmsg, #loadingover').removeClass('hide');

               var status = navigator.onLine;
               //--check
               if (status == true) {
                   var strFrds;
                   var strchkd;
                   var isVisible = $('#ddlFeedervsParam_FourWindow').is(':visible');

                   var paramVsFeeder;
                   if (isVisible === true) {
                       if ($("#ddlFeedervsParam_FourWindow option:selected").val() == 2) {
                           strFrds = $("#ddl_fourwindow_feeder_one option:selected").val();
                           strFrds += "," + $("#ddl_fourwindow_feeder_two option:selected").val();
                           strFrds += "," + $("#ddl_fourwindow_feeder_three option:selected").val();
                           strFrds += "," + $("#ddl_fourwindow_feeder_four option:selected").val();
                           strchkd = $("#ddlFeedervsParam_FourWindow option:selected").val();
                           paramVsFeeder = 0;
                       }
                       else {
                           strFrds = $("#ddlFeeders_FourWindow_Top option:selected").val();
                           strchkd = $("#ddl_fourwindow_parameter_one option:selected").val();
                           strchkd += "," + $("#ddl_fourwindow_parameter_two option:selected").val();
                           strchkd += "," + $("#ddl_fourwindow_parameter_three option:selected").val();
                           strchkd += "," + $("#ddl_fourwindow_parameter_four option:selected").val();
                           paramVsFeeder = 1;
                       }
                   }
                   else {
                       strFrds = $("#ddlFeeders_FourWindow_Top option:selected").val();
                       strchkd = $("#ddl_fourwindow_parameter_one option:selected").val();
                       strchkd += "," + $("#ddl_fourwindow_parameter_two option:selected").val();
                       strchkd += "," + $("#ddl_fourwindow_parameter_three option:selected").val();
                       strchkd += "," + $("#ddl_fourwindow_parameter_four option:selected").val();
                       paramVsFeeder = 0;
                   }

                   e.preventDefault();
                   var pData = [];
                   pData[0] = paramVsFeeder;
                   pData[1] = $('#hdnCustomerID').val();
                   pData[2] = $('#hdnCustomerDB').val();
                   pData[3] = strFrds;
                   pData[4] = strFrds;
                   pData[5] = strchkd;
                   pData[6] = strchkd;
                   pData[7] = $('#hdnParameterID').val();
                   pData[8] = $('#hdnParamName').val();
                   pData[9] = $('#hdnparamKMG').val();
                   pData[10] = $('#hdnParamAlias').val();
                   pData[11] = $('#hdnparamDecimals').val();
                   pData[12] = $('#hdnUpldtime').val();
                   pData[13] = $('#dtp_report_analysiswindowfour').val();
                   pData[14] = $('#hdntrinityfeeders').val();
                   pData[15] = $('#hdnFeedersName').val();
                   pData[16] = $('#hdnReporteneble').val();
                   pData[17] = $('#hdnFederEnable').val();
                   var jsonData = JSON.stringify({ pData: pData });
                   $.ajax({
                       type: "POST",
                       url: "ensmartloadingservices/analysis_WindowCharts.asmx/GetFourWindow",
                       data: jsonData,
                       contentType: "application/json; charset=utf-8",
                       dataType: "json",
                       success: function (r) {
                           $('#loadingmsg, #loadingover').addClass('hide');
                           r = r.d;
                           var MeterName;
                           var ParamName = [];
                           var titls = [];
                           var chartTitle;
                           var chartTitles1;
                           var data = [];
                           var data1 = [];
                           var data2 = [];
                           var data3 = [];
                           var data4 = [];
                           var series = [];
                           var series1 = [];
                           var series2 = [];
                           var series3 = [];
                           var series4 = [];
                           if (r.length === 1) {
                               var serie = new Array(r[0].prTitls);
                               $('#lblanalysisfourchart').text(serie);
                               $('#lblanalysisfourchart').css({ 'font-weight': 'bold' });
                               $('#lblanalysisfourchart').css("color", "red");
                               DreawChart(series, data, "No Data Found");
                               DreawChart1(series, data, "No Data Found");
                               DreawChart2(series, data, "No Data Found");
                               DreawChart3(series, data, "No Data Found");
                           }
                           else {

                               for (var i in r) {
                                   var serie = new Array(r[i].prMName);
                                   var serie1 = new Array(r[i].prTitls);
                                   chartTitle = serie;
                                   chartTitles1 = "1";
                                   chartTitles1 += "," + serie1;
                                   break;
                               }
                               for (var i in r) {
                                   var serie = new Array(r[i].Name);
                                   data.push(serie);
                               }
                               ParamName = chartTitles1.split(",");
                               for (var i in r) { var serie = new Array(r[i].Name, r[i].Value); data1.push(serie); }
                               for (var i in r) { var serie = new Array(r[i].Name, r[i].Value1); data2.push(serie); }
                               for (var i in r) { var serie = new Array(r[i].Name, r[i].Value2); data3.push(serie); }
                               for (var i in r) { var serie = new Array(r[i].Name, r[i].Value3); data4.push(serie); }
                               series1.push({
                                   name: ParamName[1],
                                   data: data1
                               });

                               series2.push({
                                   name: ParamName[2],
                                   data: data2
                               });

                               series3.push({
                                   name: ParamName[3],
                                   data: data3
                               });

                               series4.push({
                                   name: ParamName[4],
                                   data: data4
                               });
                               DreawChart(series1, data, " ");
                               DreawChart1(series2, data, " ");
                               DreawChart2(series3, data, " ");
                               DreawChart3(series4, data, " ");
                           }
                       }
                   });

               }
               else if (status == false) {
                   swal({
                       title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">There is no internet connection. Please try again later.</b>',
                       //text: 'Hi',
                       type: 'warning',
                       allowOutsideClick: true,
                       html: true
                   },
                       function () {
                           $('#loadingmsg, #loadingover').addClass('hide');
                       });
               }
               //--/.check


           });
           function DreawChart(series1, data, titlsnm) {
               $('#div_analysis_fourwindow_chartone').highcharts({
                   chart: {
                       defaultSeriesType: 'spline',
                       backgroundColor: 'transparent'
                   },
                   credits: {
                       enabled: false
                   },
                   plotOptions: {
                       series: {
                           turboThreshold: 10000,
                           animation: false,
                           shadow: false, dataLabels: { style: { textShadow: false } },
                           marker: {
                               enabled: true,
                               symbol: 'circle',
                               radius: 0
                           }
                       }
                   },
                   exporting: { enabled: true },
                   title: {
                       text: '',
                   },

                   xAxis: {
                       lineColor: '#eaeaea',
                       tickColor: '#eaeaea',
                       labels: {
                           formatter: function () {
                               return this.value; // clean, unformatted number for year
                           },
                           style: {
                               color: '#fafafa'
                           }
                       }
                   },
                   yAxis: {
                       title: null,
                       gridLineDashStyle: 'ShortDot',
                       showEmpty: false,
                       lineColor: '#eaeaea',
                       tickColor: '#eaeaea',
                       labels: {
                           style: {
                               color: '#fafafa'
                           }
                       }
                   },

                   tooltip: {
                       followPointer: true,
                       shared: true
                   },
                   colors: ['#fafafa'],
                   series: series1
               });
           }
           function DreawChart1(series2, data, titlsnm) {
               $('#div_analysis_fourwindow_charttwo').highcharts({
                   chart: {
                       defaultSeriesType: 'spline',
                       backgroundColor: 'transparent'
                   },
                   credits: {
                       enabled: false
                   },
                   plotOptions: {
                       series: {
                           turboThreshold: 10000,
                           animation: false,
                           shadow: false, dataLabels: { style: { textShadow: false } },
                           marker: {
                               enabled: true,
                               symbol: 'circle',
                               radius: 0
                           }
                       }
                   },
                   exporting: { enabled: true },
                   title: {
                       text: '',
                   },

                   xAxis: {
                       lineColor: '#eaeaea',
                       tickColor: '#eaeaea',
                       labels: {
                           formatter: function () {
                               return this.value; // clean, unformatted number for year
                           },
                           style: {
                               color: '#fafafa'
                           }
                       }

                   },
                   yAxis: {
                       title: null,
                       gridLineDashStyle: 'ShortDot',
                       showEmpty: false,
                       lineColor: '#eaeaea',
                       tickColor: '#eaeaea',
                       labels: {
                           style: {
                               color: '#fafafa'
                           }
                       }
                   },
                   tooltip: {
                       followPointer: true,
                       shared: true
                   },
                   colors: ['#fafafa'],
                   series: series2
               });
           }
           function DreawChart2(series3, data, titlsnm) {
               $('#div_analysis_fourwindow_chartthree').highcharts({
                   chart: {
                       defaultSeriesType: 'spline',
                       backgroundColor: 'transparent'
                   },
                   credits: {
                       enabled: false
                   },
                   plotOptions: {
                       series: {
                           turboThreshold: 10000,
                           animation: false,
                           shadow: false, dataLabels: { style: { textShadow: false } },
                           marker: {
                               enabled: true,
                               symbol: 'circle',
                               radius: 0
                           }
                       }
                   },
                   exporting: { enabled: true },
                   title: {
                       text: '',
                   },

                   xAxis: {
                       lineColor: '#eaeaea',
                       tickColor: '#eaeaea',
                       labels: {
                           formatter: function () {
                               return this.value; // clean, unformatted number for year
                           },
                           style: {
                               color: '#fafafa'
                           }
                       }

                   },
                   yAxis: {
                       title: null,
                       gridLineDashStyle: 'ShortDot',
                       showEmpty: false,
                       lineColor: '#eaeaea',
                       tickColor: '#eaeaea',
                       labels: {
                           style: {
                               color: '#fafafa'
                           }
                       }
                   },
                   tooltip: {
                       followPointer: true,
                       shared: true
                   },
                   colors: ['#fafafa'],
                   series: series3
               });
           }
           function DreawChart3(series4, data, titlsnm) {
               $('#div_analysis_fourwindow_chartfour').highcharts({
                   chart: {
                       defaultSeriesType: 'spline',
                       backgroundColor: 'transparent'
                   },
                   credits: {
                       enabled: false
                   },
                   plotOptions: {
                       series: {
                           turboThreshold: 10000,
                           animation: false,
                           shadow: false, dataLabels: { style: { textShadow: false } },
                           marker: {
                               enabled: true,
                               symbol: 'circle',
                               radius: 0
                           }
                       }
                   },
                   exporting: { enabled: true },
                   title: {
                       text: '',
                   },

                   xAxis: {
                       lineColor: '#eaeaea',
                       tickColor: '#eaeaea',
                       labels: {
                           formatter: function () {
                               return this.value; // clean, unformatted number for year
                           },
                           style: {
                               color: '#fafafa'
                           }
                       }
                   },
                   yAxis: {
                       title: null,
                       gridLineDashStyle: 'ShortDot',
                       showEmpty: false,
                       lineColor: '#eaeaea',
                       tickColor: '#eaeaea',
                       labels: {
                           style: {
                               color: '#fafafa'
                           }
                       }
                   },
                   tooltip: {
                       followPointer: true,
                       shared: true
                   },
                   colors: ['#fafafa'],
                   series: series4
               });
           }
       });
   </script>

   <script type="text/javascript">    
       $(document).ready(function EightWindow() {
           $("#btnanalysis_generate_eightwindow").on('click', function (e) {
               $('#loadingmsg, #loadingover').removeClass('hide');

               var status = navigator.onLine;
               //--check
               if (status == true) {
                   var strFrds;
                   var strchkd;
                   var isVisible = $('#ddlFeedervsParam_EightWindow').is(':visible');
                   var paramVsFeeder;
                   if (isVisible === true) {
                       if ($("#ddlFeedervsParam_EightWindow option:selected").val() == 1) {
                           strFrds = $("#ddl_eightwindow_feeder_one option:selected").val();
                           strFrds += "," + $("#ddl_eightwindow_feeder_two option:selected").val();
                           strFrds += "," + $("#ddl_eightwindow_feeder_three option:selected").val();
                           strFrds += "," + $("#ddl_eightwindow_feeder_four option:selected").val();
                           strFrds += "," + $("#ddl_eightwindow_feeder_five option:selected").val();
                           strFrds += "," + $("#ddl_eightwindow_feeder_six option:selected").val();
                           strFrds += "," + $("#ddl_eightwindow_feeder_seven option:selected").val();
                           strFrds += "," + $("#ddl_eightwindow_feeder_eight option:selected").val();
                           strchkd = $("#ddl_eightwindow_parameter option:selected").val();
                           paramVsFeeder = 0;
                       }
                       else {
                           strFrds = $("#ddl_eightwindow_feeder option:selected").val();
                           strchkd = $("#ddl_eightwindow_parameter_one option:selected").val();
                           strchkd += "," + $("#ddl_eightwindow_parameter_two option:selected").val();
                           strchkd += "," + $("#ddl_eightwindow_parameter_three option:selected").val();
                           strchkd += "," + $("#ddl_eightwindow_parameter_four option:selected").val();
                           strchkd += "," + $("#ddl_eightwindow_parameter_five option:selected").val();
                           strchkd += "," + $("#ddl_eightwindow_parameter_six option:selected").val();
                           strchkd += "," + $("#ddl_eightwindow_parameter_seven option:selected").val();
                           strchkd += "," + $("#ddl_eightwindow_parameter_eight option:selected").val();
                           paramVsFeeder = 1;
                       }

                   }
                   else {
                       strFrds = $("#ddl_eightwindow_feeder option:selected").val();
                       strchkd = $("#ddl_eightwindow_parameter_one option:selected").val();
                       strchkd += "," + $("#ddl_eightwindow_parameter_two option:selected").val();
                       strchkd += "," + $("#ddl_eightwindow_parameter_three option:selected").val();
                       strchkd += "," + $("#ddl_eightwindow_parameter_four option:selected").val();
                       strchkd += "," + $("#ddl_eightwindow_parameter_five option:selected").val();
                       strchkd += "," + $("#ddl_eightwindow_parameter_six option:selected").val();
                       strchkd += "," + $("#ddl_eightwindow_parameter_seven option:selected").val();
                       strchkd += "," + $("#ddl_eightwindow_parameter_eight option:selected").val();
                       paramVsFeeder = 0;
                   }
                   e.preventDefault();
                   var pData = [];
                   pData[0] = paramVsFeeder;
                   pData[1] = $('#hdnCustomerID').val();
                   pData[2] = $('#hdnCustomerDB').val();
                   pData[3] = strFrds;
                   pData[4] = strFrds;
                   pData[5] = strchkd;
                   pData[6] = strchkd;
                   pData[7] = $('#hdnParameterID').val();
                   pData[8] = $('#hdnParamName').val();
                   pData[9] = $('#hdnparamKMG').val();
                   pData[10] = $('#hdnParamAlias').val();
                   pData[11] = $('#hdnparamDecimals').val();
                   pData[12] = $('#hdnUpldtime').val();
                   pData[13] = $('#dtp_report_analysiswindoweight').val();
                   pData[14] = $('#hdntrinityfeeders').val();
                   pData[15] = $('#hdnFeedersName').val();
                   pData[16] = $('#hdnReporteneble').val();
                   pData[17] = $('#hdnFederEnable').val();
                   var jsonData = JSON.stringify({ pData: pData });
                   $.ajax({
                       type: "POST",
                       url: "ensmartloadingservices/analysis_WindowCharts.asmx/GetEightWindow",
                       data: jsonData,
                       contentType: "application/json; charset=utf-8",
                       dataType: "json",
                       success: function (r) {
                           $('#loadingmsg, #loadingover').addClass('hide');
                           r = r.d;
                           var MeterName;
                           var ParamName = [];
                           var titls = [];
                           var chartTitle;
                           var chartTitles1;
                           var data = [];
                           var data1 = [];
                           var data2 = [];
                           var data3 = [];
                           var data4 = [];
                           var data5 = [];
                           var data6 = [];
                           var data7 = [];
                           var data8 = [];
                           var series = [];
                           var series1 = [];
                           var series2 = [];
                           var series3 = [];
                           var series4 = [];
                           var series5 = [];
                           var series6 = [];
                           var series7 = [];
                           var series8 = [];

                           if (r.length === 1) {
                               var serie = new Array(r[0].prTitls);
                               $('#lblanalysiseightchart').text(serie);
                               $('#lblanalysiseightchart').css({ 'font-weight': 'bold' });
                               $('#lblanalysiseightchart').css("color", "red");
                               DreawChart(series, data, "No Data Found");
                               DreawChart1(series, data, "No Data Found");
                               DreawChart2(series, data, "No Data Found");
                               DreawChart3(series, data, "No Data Found");
                               DreawChart4(series, data, "No Data Found");
                               DreawChart5(series, data, "No Data Found");
                               DreawChart6(series, data, "No Data Found");
                               DreawChart7(series, data, "No Data Found");
                           }
                           else {
                               $('#lblanalysiseightchart').text(" ");
                               for (var i in r) {
                                   var serie = new Array(r[i].prMName);
                                   var serie1 = new Array(r[i].prTitls);
                                   chartTitle = serie;
                                   chartTitles1 = "1";
                                   chartTitles1 += "," + serie1;
                                   break;
                               }
                               for (var i in r) {
                                   var serie = new Array(r[i].Name);
                                   data.push(serie);
                               }
                               ParamName = chartTitles1.split(",");
                               for (var i in r) { var serie = new Array(r[i].Name, r[i].Value); data1.push(serie); }
                               for (var i in r) { var serie = new Array(r[i].Name, r[i].Value1); data2.push(serie); }
                               for (var i in r) { var serie = new Array(r[i].Name, r[i].Value2); data3.push(serie); }
                               for (var i in r) { var serie = new Array(r[i].Name, r[i].Value3); data4.push(serie); }
                               for (var i in r) { var serie = new Array(r[i].Name, r[i].Value4); data5.push(serie); }
                               for (var i in r) { var serie = new Array(r[i].Name, r[i].Value5); data6.push(serie); }
                               for (var i in r) { var serie = new Array(r[i].Name, r[i].Value6); data7.push(serie); }
                               for (var i in r) { var serie = new Array(r[i].Name, r[i].Value7); data8.push(serie); }

                               series1.push({
                                   name: ParamName[1],
                                   data: data1
                               });

                               series2.push({
                                   name: ParamName[2],
                                   data: data2
                               });

                               series3.push({
                                   name: ParamName[3],
                                   data: data3
                               });

                               series4.push({
                                   name: ParamName[4],
                                   data: data4
                               });
                               series5.push({
                                   name: ParamName[5],
                                   data: data5
                               });
                               series6.push({
                                   name: ParamName[6],
                                   data: data6
                               });
                               series7.push({
                                   name: ParamName[7],
                                   data: data7
                               });
                               series8.push({
                                   name: ParamName[8],
                                   data: data8
                               });

                               DreawChart(series1, data, " ");
                               DreawChart1(series2, data, " ");
                               DreawChart2(series3, data, " ");
                               DreawChart3(series4, data, " ");
                               DreawChart4(series5, data, " ");
                               DreawChart5(series6, data, " ");
                               DreawChart6(series7, data, " ");
                               DreawChart7(series8, data, " ");
                           }
                       }
                   });

               }
               else if (status == false) {
                   swal({
                       title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">There is no internet connection. Please try again later.</b>',
                       //text: 'Hi',
                       type: 'warning',
                       allowOutsideClick: true,
                       html: true
                   },
                       function () {
                           $('#loadingmsg, #loadingover').addClass('hide');
                       });
               }
               //--/.check

           });
           function DreawChart(series1, data, titlsnm) {
               $('#div_analysis_eightwindow_chartone').highcharts({
                   chart: {
                       defaultSeriesType: 'spline',
                       backgroundColor: 'transparent'
                   },
                   credits: {
                       enabled: false
                   },
                   plotOptions: {
                       series: {
                           turboThreshold: 10000,
                           animation: false,
                           shadow: false, dataLabels: { style: { textShadow: false } },
                           marker: {
                               enabled: true,
                               symbol: 'circle',
                               radius: 0
                           }
                       }
                   },
                   exporting: { enabled: true },
                   title: {
                       text: '',
                   },

                   xAxis: {
                       lineColor: '#eaeaea',
                       tickColor: '#eaeaea',
                       labels: {
                           formatter: function () {
                               return this.value; // clean, unformatted number for year
                           },
                           style: {
                               color: '#fafafa'
                           }
                       }
                   },
                   yAxis: {
                       title: null,
                       gridLineDashStyle: 'ShortDot',
                       showEmpty: false,
                       lineColor: '#eaeaea',
                       tickColor: '#eaeaea',
                       labels: {
                           style: {
                               color: '#fafafa'
                           }
                       }
                   },
                   tooltip: {
                       followPointer: true,
                       shared: true
                   },
                   colors: ['#fafafa'],
                   series: series1
               });
           }
           function DreawChart1(series2, data, titlsnm) {
               $('#div_analysis_eightwindow_charttwo').highcharts({
                   chart: {
                       defaultSeriesType: 'spline',
                       backgroundColor: 'transparent'
                   },
                   credits: {
                       enabled: false
                   },
                   plotOptions: {
                       series: {
                           turboThreshold: 10000,
                           animation: false,
                           shadow: false, dataLabels: { style: { textShadow: false } },
                           marker: {
                               enabled: true,
                               symbol: 'circle',
                               radius: 0
                           }
                       },

                       exporting: { enabled: true },
                       title: {
                           text: '',
                       },

                       xAxis: {
                           lineColor: '#eaeaea',
                           tickColor: '#eaeaea',
                           labels: {
                               formatter: function () {
                                   return this.value; // clean, unformatted number for year
                               },
                               style: {
                                   color: '#fafafa'
                               }
                           }
                       },
                       yAxis: {
                           title: null,
                           gridLineDashStyle: 'ShortDot',
                           showEmpty: false,
                           lineColor: '#eaeaea',
                           tickColor: '#eaeaea',
                           labels: {
                               style: {
                                   color: '#fafafa'
                               }
                           }
                       },
                       tooltip: {
                           followPointer: true,
                           shared: true
                       },
                       colors: ['#fafafa'],
                       series: series2
                   });
           }
           function DreawChart2(series3, data, titlsnm) {
               $('#div_analysis_eightwindow_chartthree').highcharts({
                   chart: {
                       defaultSeriesType: 'spline',
                       backgroundColor: 'transparent'
                   },
                   credits: {
                       enabled: false
                   },
                   plotOptions: {
                       series: {
                           turboThreshold: 10000,
                           animation: false,
                           shadow: false, dataLabels: { style: { textShadow: false } },
                           marker: {
                               enabled: true,
                               symbol: 'circle',
                               radius: 0
                           }
                       }
                   },
                   exporting: { enabled: false },
                   title: {
                       text: '',
                   },

                   xAxis: {
                       lineColor: '#eaeaea',
                       tickColor: '#eaeaea',
                       labels: {
                           formatter: function () {
                               return this.value; // clean, unformatted number for year
                           },
                           style: {
                               color: '#fafafa'
                           }
                       }
                   },
                   yAxis: {
                       title: null,
                       gridLineDashStyle: 'ShortDot',
                       showEmpty: false,
                       lineColor: '#eaeaea',
                       tickColor: '#eaeaea',
                       labels: {
                           style: {
                               color: '#fafafa'
                           }
                       }
                   },
                   tooltip: {
                       followPointer: true,
                       shared: true
                   },
                   colors: ['#fafafa'],
                   series: series3
               });
           }
           function DreawChart3(series4, data, titlsnm) {
               $('#div_analysis_eightwindow_chartfour').highcharts({
                   chart: {
                       defaultSeriesType: 'spline',
                       backgroundColor: 'transparent'
                   },
                   credits: {
                       enabled: false
                   },
                   plotOptions: {
                       series: {
                           turboThreshold: 10000,
                           animation: false,
                           shadow: false, dataLabels: { style: { textShadow: false } },
                           marker: {
                               enabled: true,
                               symbol: 'circle',
                               radius: 0
                           }
                       }
                   },
                   exporting: { enabled: true },
                   title: {
                       text: '',
                   },

                   xAxis: {
                       lineColor: '#eaeaea',
                       tickColor: '#eaeaea',
                       labels: {
                           formatter: function () {
                               return this.value; // clean, unformatted number for year
                           },
                           style: {
                               color: '#fafafa'
                           }
                       }
                   },
                   yAxis: {
                       title: null,
                       gridLineDashStyle: 'ShortDot',
                       showEmpty: false,
                       lineColor: '#eaeaea',
                       tickColor: '#eaeaea',
                       labels: {
                           style: {
                               color: '#fafafa'
                           }
                       }
                   },
                   tooltip: {
                       followPointer: true,
                       shared: true
                   },
                   colors: ['#fafafa'],
                   series: series4
               });
           }
           function DreawChart4(series5, data, titlsnm) {
               $('#div_analysis_eightwindow_chartfive').highcharts({
                   chart: {
                       defaultSeriesType: 'spline',
                       backgroundColor: 'transparent'
                   },
                   credits: {
                       enabled: false
                   },
                   plotOptions: {
                       series: {
                           turboThreshold: 10000,
                           animation: false,
                           shadow: false, dataLabels: { style: { textShadow: false } },
                           marker: {
                               enabled: true,
                               symbol: 'circle',
                               radius: 0
                           }
                       }
                   },
                   exporting: { enabled: false },
                   title: {
                       text: '',
                   },

                   xAxis: {
                       lineColor: '#eaeaea',
                       tickColor: '#eaeaea',
                       labels: {
                           formatter: function () {
                               return this.value; // clean, unformatted number for year
                           },
                           style: {
                               color: '#fafafa'
                           }
                       }

                   },
                   yAxis: {
                       title: null,
                       gridLineDashStyle: 'ShortDot',
                       showEmpty: false,
                       lineColor: '#eaeaea',
                       tickColor: '#eaeaea',
                       labels: {
                           style: {
                               color: '#fafafa'
                           }
                       }
                   },
                   tooltip: {
                       followPointer: true,
                       shared: true
                   },
                   colors: ['#fafafa'],
                   series: series5
               });
           }
           function DreawChart5(series6, data, titlsnm) {
               $('#div_analysis_eightwindow_chartsix').highcharts({
                   chart: {
                       defaultSeriesType: 'spline',
                       backgroundColor: 'transparent'
                   },
                   credits: {
                       enabled: false
                   },
                   plotOptions: {
                       series: {
                           turboThreshold: 10000,
                           animation: false,
                           shadow: false, dataLabels: { style: { textShadow: false } },
                           marker: {
                               enabled: true,
                               symbol: 'circle',
                               radius: 0
                           }
                       }
                   },
                   exporting: { enabled: false },
                   title: {
                       text: '',
                   },

                   xAxis: {
                       lineColor: '#eaeaea',
                       tickColor: '#eaeaea',
                       labels: {
                           formatter: function () {
                               return this.value; // clean, unformatted number for year
                           },
                           style: {
                               color: '#fafafa'
                           }
                       }
                   },
                   yAxis: {
                       title: null,
                       gridLineDashStyle: 'ShortDot',
                       showEmpty: false,
                       lineColor: '#eaeaea',
                       tickColor: '#eaeaea',
                       labels: {
                           style: {
                               color: '#fafafa'
                           }
                       }
                   },
                   tooltip: {
                       followPointer: true,
                       shared: true
                   },
                   colors: ['#fafafa'],
                   series: series6
               });
           }
           function DreawChart6(series7, data, titlsnm) {
               $('#div_analysis_eightwindow_chartseven').highcharts({
                   chart: {
                       defaultSeriesType: 'spline',
                       backgroundColor: 'transparent'
                   },
                   credits: {
                       enabled: false
                   },
                   plotOptions: {
                       series: {
                           turboThreshold: 10000,
                           animation: false,
                           shadow: false, dataLabels: { style: { textShadow: false } },
                           marker: {
                               enabled: true,
                               symbol: 'circle',
                               radius: 0
                           }
                       }
                   },
                   exporting: { enabled: false },
                   title: {
                       text: '',
                   },

                   xAxis: {
                       lineColor: '#eaeaea',
                       tickColor: '#eaeaea',
                       labels: {
                           formatter: function () {
                               return this.value; // clean, unformatted number for year
                           },
                           style: {
                               color: '#fafafa'
                           }
                       }

                   },
                   yAxis: {
                       title: null,
                       gridLineDashStyle: 'ShortDot',
                       showEmpty: false,
                       lineColor: '#eaeaea',
                       tickColor: '#eaeaea',
                       labels: {
                           style: {
                               color: '#fafafa'
                           }
                       }
                   },
                   tooltip: {
                       followPointer: true,
                       shared: true
                   },
                   colors: ['#fafafa'],
                   series: series7
               });
           }
           function DreawChart7(series8, data, titlsnm) {
               $('#div_analysis_eightwindow_charteight').highcharts({
                   chart: {
                       defaultSeriesType: 'spline',
                       backgroundColor: 'transparent'
                   },
                   credits: {
                       enabled: false
                   },
                   plotOptions: {
                       series: {
                           turboThreshold: 10000,
                           animation: false,
                           shadow: false, dataLabels: { style: { textShadow: false } },
                           marker: {
                               enabled: true,
                               symbol: 'circle',
                               radius: 0
                           }
                       }
                   },
                   exporting: { enabled: false },
                   title: {
                       text: '',
                   },

                   xAxis: {
                       lineColor: '#eaeaea',
                       tickColor: '#eaeaea',
                       labels: {
                           formatter: function () {
                               return this.value; // clean, unformatted number for year
                           },
                           style: {
                               color: '#fafafa'
                           }
                       }
                   },
                   yAxis: {
                       title: null,
                       gridLineDashStyle: 'ShortDot',
                       showEmpty: false,
                       lineColor: '#eaeaea',
                       tickColor: '#eaeaea',
                       labels: {
                           style: {
                               color: '#fafafa'
                           }
                       }
                   },
                   tooltip: {
                       followPointer: true,
                       shared: true
                   },
                   colors: ['#fafafa'],
                   series: series8
               });
           }
       });
   </script>

    <!-- Alerts / SMS content starts here -->
    <script type="text/javascript">
        $(document).ready(function () {
            $('#btnadd_smsalerts').click(function () {
                $("#select_SMSAlarms").prop('selectedIndex', 0);
                $("#dtpalarms_smsstartingat").val('23:30');
                $("#dtpalarms_datastartingat").val('00:00');
                $('#chkSMS_Enable').prop('checked', false);
                $('#txtSMS_mobilenumbers').val('');
                $('#chkSMS_EmailEnable').prop('checked', false);
                $('#txtSMS_tomailaddress').val('');
                $('#txtSMS_ccmailaddress').val('');
                $("#ddlSMS_FeederSelect").prop('selectedIndex', 0);
                $("#ddlSMS_ParameterSelect").prop('selectedIndex', 0);
                $("#ddlSMS_ParamConsumValue").prop('selectedIndex', 0);
                $('#txtSMS_ParamConsumText').val('100');
                $("#lblSMSAlerts_SaveUpdate").empty();
                $("#lblSMSAlerts_SaveUpdate").html("Insert");
                var selectedvalue = $("#select_SMSAlarms").val();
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
        });
    </script>
   
    <script type="text/javascript">
        $(document).ready(function () {
            //--------Button onload starts here -------//

            $("#attrAlarms").click(function () {
                var AlertsSMSData = [];
                AlertsSMSData[0] = $('#hdnCustomerID').val();
                var jsonData = JSON.stringify({ AlertsSMSData: AlertsSMSData });
                $.ajax({
                    type: "POST",
                    contentType: "application/json; charset=utf-8",
                    url: "WebFCMAPI/Smartloadinginfo.asmx/Select_Billinglabel",
                    data: jsonData,
                    dataType: "json",
                    success: function (result) {
                        var data = result.d;
                        //table_alarmsSMS
                        var tr;
                        $('#table_alarmsSMS').empty();
                        $('#table_alarmsSMS').prepend('<thead><tr><th class="hide">SMS ID</th><th>SMS Name</th><th>Description</th><th>Last Sent Time</th><th>Mobile Number</th><th>Actions</th></tr></thead>');
                        for (var i = 0; i < data.length; i++) {
                            //console.log(data[i]);
                            tr = $('<tr id="tr_btnalertsms" style="border-top:1px solid #ddd; padding:15px 0; font-size:14px;"/>');
                            tr.append("<td class='hide rowsms_id'>" + data[i].get_smsid + "</td>");
                            tr.append("<td class='rowsms_name' style='padding:10px;'>" + data[i].get_smsname + "</td>");
                            tr.append("<td style='padding:10px;'>" + data[i].get_description + "</td>");
                            tr.append("<td style='padding:10px;'>" + data[i].get_datetime + "</td>");
                            tr.append("<td style='padding:10px;'>" + data[i].get_mobilenumber + "</td>");
                            tr.append("<td id='tdbutton_alertssms' class='td-actions text-right'><input style='font-size:16px;' rel='tooltip' type='button' class='btn btn-success btnAlarms_smsedit material-icons' value='&#xe3c9;' title='Edit'/><input rel='tooltip' type='button' style='margin-left:4px; font-size:16px;' class='btnAlarms_smsdelete btn btn-danger material-icons' title='Delete' value='&#xe5cd;'/></td>");
                            $('#table_alarmsSMS').append(tr);
                            $('#table_alarmsSMS').addClass('table');
                        }
                    }
                });
            });
            //-----------/. Button onload ends here ----------------//
        });
    </script>
    <!-- SMS Alerts edit button starts here-->
    <script type="text/javascript">
        $(document).on('click', '#tdbutton_alertssms .btnAlarms_smsedit', function () {
            var $row = $(this).closest("tr");
            var $rowid = $row.find(".rowsms_id").text();
            var $smsname = $row.find(".rowsms_name").text();
            var customerid = $('#hdnCustomerID').val();
            $('#txt_SMSAlerts_smsid').val($rowid);
            var AlertsSMSData = [];
            AlertsSMSData[0] = customerid;
            AlertsSMSData[1] = $rowid;
            AlertsSMSData[2] = $smsname;
            var jsonData = JSON.stringify({ AlertsSMSData: AlertsSMSData });
            $.ajax({
                type: "POST",
                contentType: "application/json; charset=utf-8",
                url: "WebFCMAPI/Smartloadinginfo.asmx/Edit_Billinglabel",
                data: jsonData,
                dataType: "json",
                success: function (result) {
                    var data = result.d;
                    //table_alarmsSMS
                    $('#SMSModal').modal('show');
                    $("#select_SMSAlarms").prop('selectedIndex', data[0].alarmtypeid);
                    $("#dtpalarms_smsstartingat").val(data[0].smsstartingat);
                    $("#dtpalarms_datastartingat").val(data[0].datastartingat);
                    $('#chkSMS_Enable').prop('checked', data[0].smsenable);
                    $('#txtSMS_mobilenumbers').val(data[0].mobilenumber);
                    $('#chkSMS_EmailEnable').prop('checked', data[0].emailenable);
                    $('#txtSMS_tomailaddress').val(data[0].tomailaddress);
                    $('#txtSMS_ccmailaddress').val(data[0].ccmailaddress);
                    $("#ddlSMS_FeederSelect").prop('selectedIndex', data[0].selectfeeder);
                    $("#ddlSMS_ParameterSelect").prop('selectedIndex', data[0].selectparameter);
                    $("#ddlSMS_ParamConsumValue").prop('selectedIndex', data[0].selecttype);
                    $('#txtSMS_ParamConsumText').val(data[0].selectvalue);
                    if (data[0].mobilenumber !== null) {
                        $('#txtSMS_mobilenumbers').parent('div').removeClass('is-empty');
                    }
                    if (data[0].tomailaddress !== null) {
                        $('#txtSMS_tomailaddress').parent('div').removeClass('is-empty');
                    }
                    if (data[0].ccmailaddress !== null) {
                        $('#txtSMS_ccmailaddress').parent('div').removeClass('is-empty');
                    }
                    var selectedvalue = $("#select_SMSAlarms").val();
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
                    $("#lblSMSAlerts_SaveUpdate").empty();
                    $("#lblSMSAlerts_SaveUpdate").html("Update");
                }
            });

        });
    </script>
    <!--/. SMS Alerts edit button ends here -->
    <!-- SMS Alerts delete button starts here -->
    <script type="text/javascript">
        $(document).on('click', '#tdbutton_alertssms .btnAlarms_smsdelete', function () {
            var $row = $(this).closest("tr");
            var $rowid = $row.find(".rowsms_id").text();
            var $smsname = $row.find(".rowsms_name").text();
            var customerid = $('#hdnCustomerID').val();
            $('#txt_SMSAlerts_smsid').val($rowid);
            var AlertsSMSData = [];
            AlertsSMSData[0] = customerid;
            AlertsSMSData[1] = $rowid;
            AlertsSMSData[2] = $smsname;
            var jsonData = JSON.stringify({ AlertsSMSData: AlertsSMSData });

            swal({
                title: "Are you sure do you want to delete?",
                type: "error",
                confirmButtonClass: "btn btn-danger",
                confirmButtonText: "Yes",
                showCancelButton: true
            },
                function () {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "WebFCMAPI/Smartloadinginfo.asmx/Delete_Billinglabel",
                        data: jsonData,
                        dataType: "json",
                        success: function (result) {

                            swal({
                                title: 'SMS',
                                text: 'Data deleted Successfully.',
                                type: 'success',
                                allowOutsideClick: true,
                                html: true
                            },
                                function () {
                                    //-----------------refresh the table SMS/Alerts starts here-------------------//
                                    var AlertsSMSData = [];
                                    AlertsSMSData[0] = $('#hdnCustomerID').val();
                                    var jsonData = JSON.stringify({ AlertsSMSData: AlertsSMSData });
                                    $.ajax({
                                        type: "POST",
                                        contentType: "application/json; charset=utf-8",
                                        url: "WebFCMAPI/Smartloadinginfo.asmx/Select_Billinglabel",
                                        data: jsonData,
                                        dataType: "json",
                                        success: function (result) {
                                            var data = result.d;
                                            var tr;
                                            $('#table_alarmsSMS').empty();
                                            $('#table_alarmsSMS').prepend('<thead><tr><th class="hide">SMS ID</th><th>SMS Name</th><th>Description</th><th>Last Sent Time</th><th>Mobile Number</th><th>Actions</th></tr></thead>');
                                            for (var i = 0; i < data.length; i++) {
                                                tr = $('<tr id="tr_btnalertsms" style="border-top:1px solid #ddd; padding:15px 0; font-size:14px;"/>');
                                                tr.append("<td class='hide rowsms_id'>" + data[i].get_smsid + "</td>");
                                                tr.append("<td class='rowsms_name' style='padding:10px;'>" + data[i].get_smsname + "</td>");
                                                tr.append("<td style='padding:10px;'>" + data[i].get_description + "</td>");
                                                tr.append("<td style='padding:10px;'>" + data[i].get_datetime + "</td>");
                                                tr.append("<td style='padding:10px;'>" + data[i].get_mobilenumber + "</td>");
                                                tr.append("<td id='tdbutton_alertssms' class='td-actions text-right'><input style='font-size:16px;' rel='tooltip' type='button' class='btn btn-success btnAlarms_smsedit material-icons' value='&#xe3c9;' title='Edit'/><input rel='tooltip' type='button' style='margin-left:4px; font-size:16px;' class='btn btn-danger btnAlarms_smsdelete material-icons' title='Delete' value='&#xe5cd;'/></td>");
                                                $('#table_alarmsSMS').append(tr);
                                                $('#table_alarmsSMS').addClass('table');
                                            }
                                        }
                                    });
                                    //-----------------/.refresh the table SMS/Alerts ends here-------------------//
                                });


                        }
                    });
                });
        });
    </script>
    <!--/. SMS Alerts delete button ends here -->
    <!--/. Alerts / SMS content ends here -->

    <!-- Honeycomb/Distribution loss script starts here -->
    

    <script type="text/javascript">
        function honeycombchart(V1, V2) {
            Highcharts.chart('divHoneycomb_Chart', {
                chart: {
                    type: 'tilemap',
                    inverted: true,
                    height: '60%'
                },

                title: {
                    text: null
                },

                xAxis: {
                    visible: false
                },

                yAxis: {
                    visible: false

                },
                credits: { enabled: false },
                exporting: { enabled: false },
                colorAxis: {
                    dataClasses: [{
                        from: -5,
                        color: '#fff',
                        name: ''
                    }, {
                        from: 0,
                        color: '#dae8da',
                        name: '0'
                    }, {
                        from: 1,
                        to: 500,
                        color: '#ff9800',
                        name: '< 500'
                    }, {
                        from: 501,
                        to: 1000,
                        color: '#4caf50',
                        name: '501 - 1000'
                    }, {
                        from: 1000,
                        color: '#f44336',
                        name: '1000 >'
                    }]
                },

                tooltip: {
                    headerFormat: '',
                    pointFormat: '<b style="font-family:Roboto;font-weight:300;text-align:left"> {point.name}</b>'
                },

                plotOptions: {
                    series: {
                        //tileShape: 'circle',
                        dataLabels: {
                            enabled: true,
                            format: '{point.hc-a2}',
                            color: '#000000',
                            style: {
                                fontFamily: 'Roboto',
                                fontWeight: '500',
                                textOutline: false
                            }
                        }
                    }
                },

                series: [{
                    name: '',
                    data: V1
                }]
            });

        }
    </script>
    <!--/. Honeycomb/Distribution loss script ends here -->
    <!-- Select distribution loss script starts here -->
    <script type="text/javascript">
        $(document).ready(function () {
            $('#ddldistrubutionloss_singlefeeder').change(function () {
                var MainFeederID = $('#ddldistrubutionloss_singlefeeder').val();
                var MainFeederName = $('#ddldistrubutionloss_singlefeeder :selected').text();
                var CustomerDB = $('#hdnCustomerDB').val();
                var DistributionLossData = [];
                DistributionLossData[0] = MainFeederID;
                DistributionLossData[1] = MainFeederName;
                DistributionLossData[2] = CustomerDB;
                var jsonData = JSON.stringify({ DistributionLossData: DistributionLossData });
                //---------ajax 
                $.ajax({
                    type: "POST",
                    contentType: "application/json; charset=utf-8",
                    url: "ensmartloadingservices/ensmart_matrix.asmx/Select_DistributionLoss",
                    data: jsonData,
                    dataType: "json",
                    success: function (result) {
                        data = result.d;
                        var feederid_list = data[0].subgroupfeederid;
                        var feederid_array = feederid_list.split(',');
                        $('#ddldistrubutionloss_multifeeder').select2('val', feederid_array, true);
                    }
                });
                //------/.ajax
            });
            //-----------------------------------//
            $('#i_dist_loss_modal').click(function () {
                var MainFeederID = $('#ddldistrubutionloss_singlefeeder').val();
                var MainFeederName = $('#ddldistrubutionloss_singlefeeder :selected').text();
                var CustomerDB = $('#hdnCustomerDB').val();
                var DistributionLossData = [];
                DistributionLossData[0] = MainFeederID;
                DistributionLossData[1] = MainFeederName;
                DistributionLossData[2] = CustomerDB;
                var jsonData = JSON.stringify({ DistributionLossData: DistributionLossData });
                //---------ajax 
                $.ajax({
                    type: "POST",
                    contentType: "application/json; charset=utf-8",
                    url: "ensmartloadingservices/ensmart_matrix.asmx/Select_DistributionLoss",
                    data: jsonData,
                    dataType: "json",
                    success: function (result) {
                        data = result.d;
                        var feederid_list = data[0].subgroupfeederid;
                        var feederid_array = feederid_list.split(',');
                        $('#ddldistrubutionloss_multifeeder').select2('val', feederid_array, true);
                    }
                });
                //------/.ajax
            });
            //-----------------------------//
        });
    </script>
    <!--/. select distribution loss script ends here -->
    <!-- Save distribution loss script starts here -->
    <script type="text/javascript">
        $(document).ready(function () {
            $('#btnSaveModal_distributionloss').click(function () {
                var selMulti = $.map($('#ddldistrubutionloss_multifeeder :selected'), function (el, i) {
                    return $(el).text();
                });
                var selMulti_ID = $.map($('#ddldistrubutionloss_multifeeder :selected'), function (el_id, i_id) {
                    return $(el_id).val();
                });
                var MainFeederID = $('#ddldistrubutionloss_singlefeeder').val();
                var MainFeederName = $('#ddldistrubutionloss_singlefeeder :selected').text();
                var GroupFeederName = selMulti.join(",");
                var GroupFeederID = selMulti_ID.join(",");
                var DistributionLossData = [];
                DistributionLossData[0] = MainFeederID;
                DistributionLossData[1] = MainFeederName;
                DistributionLossData[2] = GroupFeederName;
                DistributionLossData[3] = GroupFeederID;
                DistributionLossData[4] = $('#hdnCustomerDB').val();
                var jsonData = JSON.stringify({ DistributionLossData: DistributionLossData });
                //console.log(jsonData);
                $.ajax({
                    type: "POST",
                    contentType: "application/json; charset=utf-8",
                    url: "ensmartloadingservices/ensmart_matrix.asmx/Save_DistributionLoss",
                    data: jsonData,
                    dataType: "json",
                    success: function (result) {
                        swal({
                            title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Data saved successfully.</b>',
                            type: 'success',
                            allowOutsideClick: true,
                            html: true
                        });
                    }
                });
                // console.log($('#ddldistrubutionloss_multifeeder').val());
            });
        });
    </script>
    <!--/. Save distribution loss script ends here -->
    <!-- Shift onload script starts here -->
    <script type="text/javascript">
        $(document).ready(function () {
            $('#btnShift_modal').click(function () {
                var ShiftData = [];
                ShiftData[0] = $('#hdnCustomerID').val();
                var jsonData = JSON.stringify({ ShiftData: ShiftData });
                //---------ajax 
                $.ajax({
                    type: "POST",
                    contentType: "application/json; charset=utf-8",
                    url: "ensmartloadingservices/ensmart_reports.asmx/Select_ShiftData",
                    data: jsonData,
                    dataType: "json",
                    success: function (result) {
                        data = result.d;
                        $('#ddlshifttime_one').val(data[0].shift_one);
                        $('#ddlshifttime_two').val(data[0].shift_two);
                        $('#ddlshifttime_three').val(data[0].shift_two);
                        $('#ddlshifttime_four').val(data[0].shift_three);
                        $('#ddlshifttime_five').val(data[0].shift_three);
                        $('#ddlshifttime_six').val(data[0].shift_one);
                    }
                });
                //---------ajax
            });
        });
        $(document).ready(function () {
            $('#attrEnergyReport_Shift').click(function () {
                var ShiftData = [];
                ShiftData[0] = $('#hdnCustomerID').val();
                var jsonData = JSON.stringify({ ShiftData: ShiftData });
                //---------ajax 
                $.ajax({
                    type: "POST",
                    contentType: "application/json; charset=utf-8",
                    url: "ensmartloadingservices/ensmart_reports.asmx/Select_ShiftData",
                    data: jsonData,
                    dataType: "json",
                    success: function (result) {
                        data = result.d;
                        $('#ddlshifttime_one').val(data[0].shift_one);
                        $('#ddlshifttime_two').val(data[0].shift_two);
                        $('#ddlshifttime_three').val(data[0].shift_two);
                        $('#ddlshifttime_four').val(data[0].shift_three);
                        $('#ddlshifttime_five').val(data[0].shift_three);
                        $('#ddlshifttime_six').val(data[0].shift_one);
                    }
                });
                //---------ajax
            });
        });
    </script>
    <!--/. shift onload script ends here -->
    <!-- shift save time interval script starts here -->
    <script type="text/javascript">
        $(document).ready(function () {
            $('#btnSetShiftTime').click(function () {


                var status = navigator.onLine;
                //--check
                if (status == true) {
                    var ShiftData = [];
                    ShiftData[0] = $('#hdnCustomerID').val();
                    ShiftData[1] = $('#ddlshifttime_one').val();
                    ShiftData[2] = $('#ddlshifttime_two').val();
                    ShiftData[3] = $('#ddlshifttime_three').val();
                    ShiftData[4] = $('#ddlshifttime_four').val();
                    ShiftData[5] = $('#ddlshifttime_five').val();
                    ShiftData[6] = $('#ddlshifttime_six').val();
                    var jsonData = JSON.stringify({ ShiftData: ShiftData });
                    //---------ajax 
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "ensmartloadingservices/ensmart_reports.asmx/Save_ShiftData",
                        data: jsonData,
                        dataType: "json",
                        success: function (result) {
                            data = result.d;
                            $('#modal_shifttime').modal('hide');
                        }
                    });
                    //---------ajax
                }
                else if (status == false) {
                    swal({
                        title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">There is no internet connection. Please try again later.</b>',
                        //text: 'Hi',
                        type: 'warning',
                        allowOutsideClick: true,
                        html: true
                    },
                        function () {
                            $('#loadingmsg, #loadingover').addClass('hide');
                        });
                }
                //--/.check
            });
        });
    </script>
    <!--/. shift save time interval script ends here -->
        <!-- customer profile script starts here -->
    <script type="text/javascript">
        $(document).ready(function () {

           




           

            $('#attrCustomerProfile').click(function () {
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
                        $('#txtCustProf_CompanyName').val(data[0].companyname);
                        $('#txtCustProf_USerName').val(data[0].username);
                        $('#wizardPicturePreview').attr('src', data[0].userimage);
                        $('#txtCustProf_CustomerAddress').val(data[0].customeraddress);
                        $('#txtCustProf_EmailID').val(data[0].emailid);
                        $('#txtCustProf_MobileNumber').val(data[0].mobilenumber);
                        $('#txtCustProf_InstalledOn').val(data[0].installedon);
                        $('#txtCustProf_ExpiredOn').val(data[0].expiredon);
                        $('#txtCustProf_Latitude').val(data[0].latitude);
                        $('#txtCustProf_Longitude').val(data[0].longitude);
                        $('#txtCustProf_kwhUnitRate').val(data[0].kwhunitrate);
                        $('#txtCustProf_DGunitRate').val(data[0].dgunitrate);
                        $('#txtCustProf_BillingCycleDate').val(data[0].billingcycledate);
                        $('#txtCustProf_BillingStartingTime').val(data[0].billingstartingtime);

                        $('#txtCustProf_CompanyName').parent('div').removeClass('is-empty');
                        $('#txtCustProf_USerName').parent('div').removeClass('is-empty');
                        //$('#txtCustProf_CustomerAddress').parent('div').removeClass('is-empty');
                        //$('#txtCustProf_EmailID').parent('div').removeClass('is-empty');
                        //$('#txtCustProf_MobileNumber').parent('div').removeClass('is-empty');
                        $('#txtCustProf_InstalledOn').parent('div').removeClass('is-empty');
                        $('#txtCustProf_ExpiredOn').parent('div').removeClass('is-empty');
                        $('#txtCustProf_Latitude').parent('div').removeClass('is-empty');
                        $('#txtCustProf_Longitude').parent('div').removeClass('is-empty');
                        //$('#txtCustProf_kwhUnitRate').parent('div').removeClass('is-empty');
                        //$('#txtCustProf_DGunitRate').parent('div').removeClass('is-empty');
                        $('#txtCustProf_BillingCycleDate').parent('div').removeClass('is-empty');
                        $('#txtCustProf_BillingStartingTime').parent('div').removeClass('is-empty');
                        $('#loadingmsg, #loadingover').addClass('hide');
                    }
                });
                //---------ajax

                //---------Meter table onload
                var FeederDetails = [];
                FeederDetails[0] = $('#hdnCustomerID').val();
                var jsonData = JSON.stringify({ FeederDetails: FeederDetails });
                $.ajax({
                    type: "POST",
                    contentType: "application/json; charset=utf-8",
                    url: "WebAPI/feedersOnload.asmx/Select_FeederDetails",
                    data: jsonData,
                    dataType: "json",
                    success: function (result) {
                        var data = result.d;
                        //table_alarmsSMS
                        var tr;
                        $('#table_feederdetails').empty();
                        $('#table_feederdetails').prepend('<thead><tr><th>Device ID</th><th>GPRS Gateway ID</th><th>Meter Name</th></tr></thead>');
                        for (var i = 0; i < data.length; i++) {
                            //console.log(data[i]);
                            tr = $('<tr id="tr_btnalertsms" style="border-top:1px solid #ddd; padding:8px 0; font-size:14px;"/>');
                            tr.append("<td class='rowsms_name' style='padding:4px;'>" + data[i].meterid + "</td>");
                            tr.append("<td style='padding:4px;'>" + data[i].mactelid + "</td>");                           
                            tr.append("<td style='padding:4px;'><input type='text' id='txtCustProf_Device" + data[i].meterid + "' class='form - control' disabled  value='" + data[i].metername + "' </td>");
                            tr.append("<td style='padding:4px; width:200px;'><input type='button' id='btnDevEdit" + data[i].meterid + "'   value='Edit' class='btn btn-rose' onclick='edit_row(" + data[i].meterid + ");'> <input type='button' id='btnDevSave" + data[i].meterid + "' value='Save' class='btn btn-success' style='display: none;' onclick='save_row(" + data[i].meterid + ")'> </td>");
                            $('#table_feederdetails').append(tr);
                            $('#table_feederdetails').addClass('table');
                        }
                    }
                });
                //--------/.Meter table onload

            });

            //---save import and export rate 
            $('#btnCustProf_Update').click(function () {
                var CustomerProfileData = [];
                CustomerProfileData[0] = $('#hdnCustomerID').val();
                CustomerProfileData[1] = $('#txtCustProf_kwhUnitRate').val();
                CustomerProfileData[2] = $('#txtCustProf_DGunitRate').val();
                CustomerProfileData[3] = $('#txtCustProf_BillingCycleDate').val();
                CustomerProfileData[4] = $('#txtCustProf_BillingStartingTime').val();
                CustomerProfileData[5] = $('#txt_img_binarydata').val();
                CustomerProfileData[6] = $('#txtCustProf_EmailID').val();
                var jsonData = JSON.stringify({ CustomerProfileData: CustomerProfileData });

                //--ajax
                $.ajax({
                    type: "POST",
                    contentType: "application/json; charset=utf-8",
                    url: "WebFCMAPI/Smartloadinginfo.asmx/Update_CustomerData",
                    data: jsonData,
                    dataType: "json",
                    success: function (result) {
                        data = result.d;
                        //console.log('data saved successfully');
                        swal({
                            title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Data updated successfully.</b>',
                            type: 'success',
                            allowOutsideClick: true,
                            html: true
                        });
                    }
                });
                //--ajax

            });
            //---/.save import and export rate
        });

    </script>
    <!--/. customer profile script ends here -->
    <script type="text/javascript">
        function UpdateDeviceDetails(id, nameV) {
            var DeviceData = [];
            DeviceData[0] = $('#hdnCustomerID').val();
            DeviceData[1] = id;
            DeviceData[2] = nameV;

            var jsonData = JSON.stringify({ DeviceData: DeviceData });

            //--ajax
            $.ajax({
                type: "POST",
                contentType: "application/json; charset=utf-8",
                url: "WebAPI/feedersOnload.asmx/Save_normalupdateD",
                data: jsonData,
                dataType: "json",
                success: function (result) {
                    data = result.d;
                   
                    if (data == "1") {
                        swal({
                            title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">No Duplicates Nulls not Allowed.!</b>',
                            type: 'warning',
                            allowOutsideClick: true,
                            html: true
                        });
                    }                    
                    else {
                        swal({
                            title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Data updated successfully.</b>',
                            type: 'success',
                            allowOutsideClick: true,
                            html: true
                        });
                    }
                    
                }
            });
            //--ajax

        }

        function edit_row(number) {
            var disabled = document.getElementById("txtCustProf_Device" + number).disabled;
            if (disabled) {
                document.getElementById("txtCustProf_Device" + number).disabled = false;
                document.getElementById("btnDevSave" + number).style.display = "block";
                document.getElementById("btnDevEdit" + number).style.display = "none";
            }
            else {
                document.getElementById("txtCustProf_Device" + number).disabled = true;
                document.getElementById("btnDevEdit" + number).style.display = "block";
                document.getElementById("btnDevSave" + number).style.display = "none";
            }


        }

        function save_row(number) {
            var enabled = document.getElementById("txtCustProf_Device" + number).enabled;
            if (enabled) {
                document.getElementById("txtCustProf_Device" + number).disabled = false;
                document.getElementById("btnDevSave" + number).style.display = "none";
                document.getElementById("btnDevEdit" + number).style.display = "block";

            }
            else {
                document.getElementById("txtCustProf_Device" + number).disabled = true;
                document.getElementById("btnDevEdit" + number).style.display = "block";
                document.getElementById("btnDevSave" + number).style.display = "none";
            }
            var xV = document.getElementById("txtCustProf_Device" + number).value;
            UpdateDeviceDetails(number, xV);
        }
    </script>
    <!-- change password script starts here -->
    <script type="text/javascript">
        $(document).ready(function () {
            $('#btnmodal_changepassword').click(function () {
                $('#txtchangepwd_customername').val($('#txtCustProf_CompanyName').val());
                $('#txtchangepwd_username').val($('#txtCustProf_USerName').val());
                $('#txtchangepwd_customername').parent('div').removeClass('is-empty');
                $('#txtchangepwd_username').parent('div').removeClass('is-empty');
                $('#txtchangepwd_newpassword').val('');
                $('#txtchangepwd_confirmpassword').val('');
                $('#txtchangepwd_currentpassword').val('');
            });

            //---------pwd change
            $('#btnChangePassword').click(function () {
                var CustomerProfileData = [];
                CustomerProfileData[0] = $('#hdnCustomerID').val();
                CustomerProfileData[1] = $('#txtchangepwd_username').val();
                CustomerProfileData[2] = $('#txtchangepwd_currentpassword').val();
                CustomerProfileData[3] = $('#txtchangepwd_newpassword').val();
                CustomerProfileData[4] = $('#txtchangepwd_confirmpassword').val();
                var jsonData = JSON.stringify({ CustomerProfileData: CustomerProfileData });

                //---------ajax 
                $.ajax({
                    type: "POST",
                    contentType: "application/json; charset=utf-8",
                    url: "WebFCMAPI/Smartloadinginfo.asmx/Save_NewPassword",
                    data: jsonData,
                    dataType: "json",
                    success: function (result) {
                        data = result.d;
                        if (data[0].VerifyPassword == "error") {
                            swal({
                                title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Please enter valid password.</b>',
                                type: 'error',
                                allowOutsideClick: true,
                                html: true
                            });
                        }
                        else if (data[0].VerifyPassword == "success") {
                            swal({
                                title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">Your password has been changed successfully.</b>',
                                type: 'success',
                                allowOutsideClick: true,
                                html: true
                            },
                                function () {
                                    $('#modal_ChangePassword').modal('hide');
                                });
                        }
                    }
                });
                //---------ajax

            });
            //---------/.pwd change
        });
    </script>
    <!--/. change password script ends here -->
    <!-- forecast settings script starts here -->
    <script type="text/javascript">
        $(document).ready(function () {
            //--------Button onload starts here -------//
            $("#i_forecastsettings_modal").click(function () {
                var ForecastSettings = [];
                ForecastSettings[0] = $('#hdnCustomerID').val();
                var jsonData = JSON.stringify({ ForecastSettings: ForecastSettings });
                $.ajax({
                    type: "POST",
                    contentType: "application/json; charset=utf-8",
                    url: "ensmartloadingservices/feedersOnload.asmx/Select_Forecast_Settings",
                    data: jsonData,
                    dataType: "json",
                    success: function (result) {
                        var data = result.d;
                        //table_alarmsSMS
                        var tr;
                        $('#table_forecastsettings').empty();
                        $('#table_forecastsettings').prepend('<thead style="display:block; background: white; margin:0px; cell-spacing:0px; left:0px;"><tr><th style="width:100px;">Meter ID</th><th style="width:250px;">Meter Name</th><th style="width:200px;">Sanction Demand</th></tr></thead><tbody style="display:block; overflow:auto; height:45vh;"/>');
                        for (var i = 0; i < data.length; i++) {
                            //console.log(data[i]);
                            tr = $('<tr id="tr_btnalertsms" style="border-top:1px solid #ddd; padding:8px 0; font-size:14px;"/>');
                            tr.append("<td class='rowsms_name' style='padding:4px; width:100px;'>" + data[i].meterid + "</td>");
                            tr.append("<td style='padding:4px; width:250px;'>" + data[i].metername + "</td>");
                            tr.append("<td style='padding:4px; width:200px;'><input type='text' style='border:1px solid #eee;' value='" + data[i].sanctiondemand + "'/> </td>");
                            $('#table_forecastsettings').append(tr);
                            $('#table_forecastsettings').addClass('table');
                        }
                    }
                });
            });
            //-----------/. Button onload ends here ----------------//
        });
    </script>
    <!--/. forecast settings script ends here -->
    <!--save forecast settings -->
    <script type="text/javascript">
        $(document).on('click', '#btnSave_forecastsettings', function () {

            var status = navigator.onLine;
            //--check
            if (status == true) {
                var table = $("#table_forecastsettings tbody");
                var HTMLtbl =
                {
                    getData: function (table) {
                        var data = [];
                        table.find('tr').each(function (i) { //.not(':first')
                            var cols = [];
                            var $tds = $(this).find('td'),
                                meterid = $tds.eq(0).text(),
                                //metername = $tds.eq(1).text(),
                                sanctiondemand = $tds.eq(2).find('input').val();
                            cols.push(meterid, sanctiondemand);
                            data.push(cols);
                        });
                        return data;
                    }
                }

                var datatwo = HTMLtbl.getData(table);
                var ForecastSettings = [];
                ForecastSettings[0] = $('#hdnCustomerID').val();
                ForecastSettings[1] = "'" + datatwo + "'";
                var jsonData = JSON.stringify({ ForecastSettings: ForecastSettings });
                console.log(jsonData);
                //--ajax
                $.ajax({
                    type: "POST",
                    contentType: "application/json; charset=utf-8",
                    url: "ensmartloadingservices/feedersOnload.asmx/Save_Forecast_Settings",
                    data: jsonData,
                    dataType: "json",
                    success: function (result) {
                        var data = result.d;
                        $('#divmodal_forecastsettings').modal('hide');
                    }
                });
                //---ajax
            }
            else if (status == false) {
                swal({
                    title: '<b style="font-size:20px; font-family:Roboto; font-weight:400;">There is no internet connection. Please try again later.</b>',
                    //text: 'Hi',
                    type: 'warning',
                    allowOutsideClick: true,
                    html: true
                },
                    function () {
                        $('#loadingmsg, #loadingover').addClass('hide');
                    });
            }
            //--/.check

        });
    </script>
    <!--/. save forecast settings -->

    <!-- Realtime/alarms script starts here -->
    <script type="text/javascript">
        function Alarms_Occured() {
            //---------Meter table onload
            var AlarmsDetails = [];
            AlarmsDetails[0] = $('#hdnCustomerID').val();
            var jsonData = JSON.stringify({ AlarmsDetails: AlarmsDetails });
            $.ajax({
                type: "POST",
                contentType: "application/json; charset=utf-8",
                url: "WebFCMAPI/Smartloadinginfo.asmx/Select_AlarmsOccured",
                data: jsonData,
                dataType: "json",
                success: function (result) {
                    var data = result.d;
                    //table_alarmsSMS
                    var tr;
                    $('#divAlarmsMinmax_Table').empty();
                    $('#divAlarmsMinmax_Table').prepend('<thead><tr><th>Feeder</th><th>Parameter</th><th>Value</th><th>Status</th><th>Logtime</th><th>Message</th></tr></thead>');
                    for (var i = 1; i < data.length; i++) {
                        var highorlowvalue;
                        if (data[i].highorlow == true) {
                            highorlowvalue = 'High';
                        }
                        else if (data[i].highorlow == false) {
                            highorlowvalue = 'Low';
                        }
                        //console.log(data[i]);
                        tr = $('<tr style="border-top:1px solid #ddd; padding:8px 0; font-size:14px;"/>');
                        tr.append("<td style='padding:4px;'>" + data[i].metername + "</td>");
                        tr.append("<td style='padding:4px;'>" + data[i].paramname + "</td>");
                        tr.append("<td style='padding:4px;'>" + data[i].value + " </td>");
                        tr.append("<td style='padding:4px;'>" + highorlowvalue + "</td>");
                        tr.append("<td style='padding:4px;'>" + data[i].logtime + "</td>");
                        tr.append("<td style='padding:4px;'>" + data[i].alarm_message + " </td>");
                        $('#divAlarmsMinmax_Table').append(tr);
                        $('#divAlarmsMinmax_Table').addClass('table');
                    }

                    if (data[0].notificationcount == 0) {
                        $('#notification_minmax span').addClass('hide');
                        $('#notification_dropdown').addClass('hide');
                        $('.notification').addClass('hide');
                    }
                    else if (data[0].notificationcount == 1) {
                        $('#notification_dropdown, #notification_minmax span, .notification, #li_notify_one').removeClass('hide');
                        $('.notification').text(data[0].notificationcount);

                        $('#notification_feederone').text(data[1].metername);
                        $('#notification_logtimeone').text(data[1].logtime);
                    }
                    else if (data[0].notificationcount == 2) {
                        $('#notification_dropdown, #notification_minmax span, .notification, #li_notify_one, #li_notify_two').removeClass('hide');
                        $('.notification').text(data[0].notificationcount);

                        $('#notification_feederone').text(data[1].metername);
                        $('#notification_logtimeone').text(data[1].logtime);

                        $('#notification_feedertwo').text(data[2].metername);
                        $('#notification_logtimetwo').text(data[2].logtime);
                    }
                    else if (data[0].notificationcount == 3) {
                        $('#notification_dropdown, #notification_minmax span, .notification, #li_notify_one, #li_notify_two, #li_notify_three').removeClass('hide');
                        $('.notification').text(data[0].notificationcount);

                        $('#notification_feederone').text(data[1].metername);
                        $('#notification_logtimeone').text(data[1].logtime);

                        $('#notification_feedertwo').text(data[2].metername);
                        $('#notification_logtimetwo').text(data[2].logtime);

                        $('#notification_feederthree').text(data[3].metername);
                        $('#notification_logtimethree').text(data[3].logtime);
                    }
                    else if (data[0].notificationcount == 4) {
                        $('#notification_dropdown, #notification_minmax span, .notification, #li_notify_one, #li_notify_two, #li_notify_three, #li_notify_four').removeClass('hide');
                        $('.notification').text(data[0].notificationcount);

                        $('#notification_feederone').text(data[1].metername);
                        $('#notification_logtimeone').text(data[1].logtime);

                        $('#notification_feedertwo').text(data[2].metername);
                        $('#notification_logtimetwo').text(data[2].logtime);

                        $('#notification_feederthree').text(data[3].metername);
                        $('#notification_logtimethree').text(data[3].logtime);

                        $('#notification_feederfour').text(data[4].metername);
                        $('#notification_logtimefour').text(data[4].logtime);
                    }
                    else if (data[0].notificationcount == 5) {
                        $('#notification_dropdown, #notification_minmax span, .notification, #li_notify_one, #li_notify_two, #li_notify_three, #li_notify_four, #li_notify_five').removeClass('hide');
                        $('.notification').text(data[0].notificationcount);

                        $('#notification_feederone').text(data[1].metername);
                        $('#notification_logtimeone').text(data[1].logtime);

                        $('#notification_feedertwo').text(data[2].metername);
                        $('#notification_logtimetwo').text(data[2].logtime);

                        $('#notification_feederthree').text(data[3].metername);
                        $('#notification_logtimethree').text(data[3].logtime);

                        $('#notification_feederfour').text(data[4].metername);
                        $('#notification_logtimefour').text(data[4].logtime);

                        $('#notification_feederfive').text(data[5].metername);
                        $('#notification_logtimefive').text(data[5].logtime);
                    }
                    else {
                        $('#notification_dropdown, #notification_minmax span, .notification, #li_notify_one, #li_notify_two, #li_notify_three, #li_notify_four, #li_notify_five, #li_notify_divider, #li_notify_six').removeClass('hide');
                        $('.notification').text('5+');

                        $('#notification_feederone').text(data[1].metername);
                        $('#notification_logtimeone').text(data[1].logtime);

                        $('#notification_feedertwo').text(data[2].metername);
                        $('#notification_logtimetwo').text(data[2].logtime);

                        $('#notification_feederthree').text(data[3].metername);
                        $('#notification_logtimethree').text(data[3].logtime);

                        $('#notification_feederfour').text(data[4].metername);
                        $('#notification_logtimefour').text(data[4].logtime);

                        $('#notification_feederfive').text(data[5].metername);
                        $('#notification_logtimefive').text(data[5].logtime);
                    }
                }
            });
            //--------/.Meter table onload
        }
    </script>
    <!--/.realtime/alarms script ends here -->
     <!-- calendar view script starts here -->
    <script type="text/javascript">
        function fullscreenDrat(data, typeofparam) {
            Highcharts.chart('div_hookviewchart_fullscreen', {
                chart: {
                    zoomType: 'x',
                    backgroundColor: 'transparent'
                },
                title: null,
                exporting: { enabled: false },
                yAxis: {
                    title: null,
                    tickWidth: 2,
                    tickColor: '#aaa',
                    gridLineDashStyle: 'ShortDot',
                    gridLineColor: '#aaa',
                    lineColor: '#aaa',
                    lineWidth: 1,
                    labels: { enabled: true }
                },
                xAxis: {
                    title: null,
                    allowDecimals: true,
                    lineColor: '#aaa',
                    tickColor: '#aaa',
                    labels: { enabled: true }
                },
                legend: {
                    enabled: false
                },
                credits: { enabled: false },
                plotOptions: {
                    area: {
                        fillColor: {
                            linearGradient: {
                                x1: 0,
                                y1: 0,
                                x2: 0,
                                y2: 1
                            },
                            stops: [
                                [0, Highcharts.getOptions().colors[0]],
                                [1, Highcharts.Color(Highcharts.getOptions().colors[0]).setOpacity(0).get('rgba')]
                            ]
                        },
                        marker: {
                            radius: 2
                        },
                        lineWidth: 1,
                        states: {
                            hover: {
                                lineWidth: 1
                            }
                        },
                        threshold: null
                    }
                },

                series: [{
                    type: 'area',
                    name: typeofparam,
                    data: data
                }]
            });

        }
    </script>
    <!-- calendar view script ends here -->
</head>
<body class="bootstrap-collapse perfect-scrollbar-on sidebar-mini" onload="Alarms_Occured();">
<!-- loading starts here -->
<div id='loadingmsg' style="line-height:0px" class="hide">
        <div class="cube-wrapper">
                       
                <img src="img/sidebar/ensmartlogo.png" / style=" width:100px; height:100px;">
           
            <span class="loading" data-name="Loading">En-Smartifying</span>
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
                    
                      <li class="dropdown hide">
                           <a class="dropdown-toggle" data-toggle="dropdown" href="">
                               
                                <i class="material-icons hide">notifications</i>
                                    <span class="notification"></span>
                                      <p class="hidden-lg hidden-md">
                                       Notifications
                                    <b class="caret"></b>
                                </p>
                                <div class="ripple-container"></div>
                            </a>
                            <ul id="notification_dropdown" class="dropdown-menu hide" style="height:inherit; overflow:inherit;">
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
                            <a id="attrget_app" runat="server" class="text-danger" href="" onclick="ReportFor()">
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
           
                <form class="navbar-form navbar-right" >
                 <div id="ReportsName" class="dropdown hide" style="width:222px; float:right;">
                                    <button style="min-width:220px;"  id="btnreportsdropdownmenu" class="dropdown-toggle btn btn-primary btn-round btn-block" data-toggle="dropdown" href="#" aria-expanded="false">
                                        <b  class="caret"></b>
                                    <div class="ripple-container"></div></button>
                                    <ul id="uldropdownreports" class="dropdown-menu dropdown-menu-left" style="height:430px;">
                                    <!-- Logbook report control starts here -->
                                     <li class="divider"></li>
                                        <li class="dropdown-header">Log Book</li>
                                         <li class="divider"></li>
                                      <%--  <li id="liLogReportHourly" class="active">
                                            <a id="attrLogReportHourly">Hourly</a>
                                        </li>--%>
                                        <li id="liLogReportMinutewiseParam">
                                            <a id="attrLogReportMinutewiseParam">Historical-Parameter</a>
                                        </li>
                                        <li id="liLogReportMinutewiseFeeder">
                                            <a id="attrLogReportMinutewiseFeeder">Historical-Instrument</a>
                                        </li>
                                    <li class="divider"></li>
                                    <!-- Logbook report control ends here -->    
                                    <!-- Energy report control starts here -->
                                    
                                        <li class="dropdown-header">Utility Reports</li>
                                         <li class="divider"></li>
                                        <li id="liEnergyReport_Daily">
                                            <a id="attrEnergyReport_Daily">Daily</a>
                                        </li>
                                        <li id="liEnergyReport_Monthly">
                                            <a id="attrEnergyReport_Monthly">Yearly-Monthwise</a>
                                        </li>
                                        <li id="liEnergyReport_MinutesHourReport">
                                            <a id="attrEnergyReport_MinutesHourReport">15/30/60 Minutes</a>
                                        </li>
                                     <%--   <li id="liEnergyReport_Shift">
                                            <a id="attrEnergyReport_Shift">Shift</a>
                                        </li>--%>
                                        <li id="liEnergyReport_Group">
                                            <a id="attrEnergyReport_Group">Group</a>
                                        </li>
                                      <%--  <li id="liEnergyReport_FeederComparision">
                                            <a id="attrEnergyReport_FeederComparision">Feeder Comparision</a>
                                        </li>--%>
                                       <%-- <li id="liEnergyReport_EBDG">
                                            <a id="attrEnergyReport_EBDG">EB/DG</a>
                                        </li>--%>
                                 <%--   <li class="divider"></li>
                                    <!-- Energy report control ends here -->  
                                    <!-- Analysis report control starts here -->
                                    
                                        <li class="dropdown-header">Alarms</li>
                                         <li class="divider"></li>
                                        <li id="liAnalysisReport_Alarms">
                                            <a id="attrAnalysisReport_Alarms">Alarms</a>
                                        </li>--%>
                                    <!-- Analysis report control ends here -->  
                                    </ul>
                                </div>
                  
                  <div id="div_param_feeder" class="hide" style="width:500px; float:right; height:50px; margin-top:-9px; text-align:right;">
                  <select name="Feeders" id="ddlhistorianfeeders" multiple="multiple" class="dropdown-toggle" placeholder="Select Feeder" style="color:red;">
	            	  
	            </select>

                 <select name="Feeders" id="ddlhistorianparams" multiple="multiple" class="dropdown-toggle" placeholder="Select Feeder" style="color:cornflowerblue">
	            	 
	            </select>
                </div>
                 <select id="ddldashboard_feders" class="dropdown-toggle btn btn-primary btn-round  badge-blue" style="padding:10px;">
                 </select>
                </form>
            </div>
        </div>
        
    </div>
</nav>
</app-navbar-cmp>
        <div class="sidebar" data-active-color="white" data-background-color="blue" data-image="img/sidebar/sidebar-1.jpg">
            <app-sidebar-cmp>

        <div class="logo">
            <div class="logo-normal">
                <a class="simple-text" href="#" style="font-size:26px;">
                EnSmart
                
                </a>
                <small style="font-size:12px; position:absolute; bottom:0; right:80px;">Utility</small>
            </div>
            <div class="logo-img">
                <img src="img/sidebar/ensmartlogo.png">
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
                                <%--</li><li id="lidb2" routerlinkactive="hide">
                                    <a id="attr_cfodashboard" href="#smartdivAnalyzeBoard" class="nav-link js-scroll-trigger hide">
                                        <span class="sidebar-mini"><i class="material-icons">view_day</i></span>
                                        <span class="sidebar-normal">Analyze</span>
                                    </a>
                                </li><li id="lidb3" routerlinkactive="hide">
                                    <a id="attr_forecast" href="#divForecast">
                                        <span class="sidebar-mini"><i class="material-icons">lightbulb_outline</i></span>
                                        <span class="sidebar-normal">Projection</span>
                                    </a>
                                </li>--%>
                              
                                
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
                                <%--<li id="lirealtime2" routerlinkactive="hide">
                                    <a id="attr_realtime_scadalive" href="#divScadaLive">
                                        <span class="sidebar-mini"><i class="material-icons">ondemand_video</i></span>
                                        <span class="sidebar-normal">Scada Live</span>
                                    </a>
                                </li>--%><li id="lirealtime3" routerlinkactive="active">
                                    <a id="attr_realtime_lcdview" href="#divLCD">
                                        <span class="sidebar-mini"><i class="material-icons">perm_device_information</i></span>
                                        <span class="sidebar-normal">Device View</span>
                                    </a>
                                </li>
                               <%-- <li id="lirealtime4" routerlinkactive="hide">
                                    <a id="attr_realtime_minmax" href="#divAlarmsMinmax">
                                        <span class="sidebar-mini">S & G</span>
                                        <span class="sidebar-normal">Steam & Gas</span>
                                    </a>
                                </li>--%>
                            </ul>
                        </div>
                    </li>

                    <li routerlinkactive="active">
                    <a data-toggle="collapse" id="attrHistorian" href="#liHistorian">
                            <i class="material-icons">grid_on</i>
                            <p>Steam & Gas</p>
                        </a>
                    </li><li routerlinkactive="active">
                    <a id="attrReports" data-toggle="collapse" href="#liReports">
                            <i class="material-icons">description</i>
                            <p>Report's</p>
                        </a>
                    </li>
                 <%--   <li routerlinkactive="hide">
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
                                                    <input id="txtCustProf_CompanyName" class="form-control" value="Company Name" disabled type="text" style="font-family:Roboto; font-weight:300;"/>
                                                </div>
                                            </div>
                                            <div class="input-group">
                                                <span class="input-group-addon">
                                                    <i class="material-icons"><i class="fa fa-user"></i></i>
                                                </span>
                                                <div class="form-group label-floating">
                                                    <input id="txtCustProf_USerName" class="form-control" value="username" disabled type="text" style="font-family:Roboto; font-weight:300;"/>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
            
                                <div class="row">
                                    <div class="col-md-10 col-sm-offset-1">
                                        <div class="form-group label-floating is-empty">
                                            <label class="control-label"><i class="fa fa-address-card"></i> Address</label>
                                            <input id="txtCustProf_CustomerAddress" class="form-control"  value="" type="text"/>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-md-10 col-sm-offset-1">
                                        <div class="form-group label-floating is-empty">
                                            <label class="control-label"><i class="fa fa-envelope"></i> Mail Info</label>
                                            <input id="txtCustProf_EmailID" class="form-control"  value="" type="text"/>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-md-10 col-sm-offset-1">
                                        <div class="form-group label-floating is-empty">
                                            <label class="control-label"><i class="fa fa-mobile"></i> Mobile Number</label>
                                            <input id="txtCustProf_MobileNumber" class="form-control" value="" type="text"/>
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
                            
                                <div class="row">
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
                                        <div class="col-md-3 hide" >
                                            <div class="form-group label-floating is-empty">
                                            <label class="control-label"><i class="fa fa-calendar-o"></i> Billing Cycle Date</label>
                                            <input id="txtCustProf_BillingCycleDate" class="form-control" value="" type="text"/>
                                        </div>
                                       </div>
                                       <div class="col-md-3 hide">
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
                                       <th>Meter ID</th>
                                       <th>Gateway ID</th>
                                       <th>Meter Name</th>
                                       <th>Action</th>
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
                <div class="col-lg-4 col-md-6 col-sm-6">
                    <div class="card card-stats">
                        <div class="card-header" data-background-color="green">
                            <i class="material-icons">flash_on</i>
                        </div>
                        <div class="card-content">
                            <p class="category" style="font-size:20px;">Today'S Totalizer</p>
                            <label class="card-title" id="CEODB_lbl_todayconsumption" runat="server" style="font-size:20px;">--</label>
                        </div>
                        <div class="card-footer">
                            <div class="stats" onmouseover="tooltip.pop(this, '#divtodayconsumption_getinfo');">
                                <i class="material-icons text-danger">info</i>
                                <a  href="#">Today Info...</a>
                            </div>
                        </div>
                    </div>
                </div>
                    <div style="display: none;">
                       <div id="divtodayconsumption_getinfo" style="width: 240px;">
                            <div style="width:240px; text-align:center; background-color:#f9f9f9; margin-bottom:4px;">
                                <h4 style="padding:0; margin:0;">Today'S Totalizer</h4>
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
                <div class="col-lg-4 col-md-6 col-sm-6">
                    <div class="card card-stats">
                        <div class="card-header" data-background-color="red">
                           <i class="fa fa-money" style="font-size:30px;"></i>
                        </div>
                        <div class="card-content">
                            <p class="category"  style="font-size:20px;">Yesterday'S Totalizer</p>
                            <label class="card-title" id="CEODB_lbl_todayconsumptioncost" runat="server" style="font-size:20px;">--</label>
                        </div>
                        <div class="card-footer">
                            <div class="stats" onmouseover="tooltip.pop(this, '#divtodaygeneration_getinfo1');">
                                <i class="material-icons">info</i> <a href="#">Yesterday'S Info...</a>
                            </div>
                        </div>
                    </div>
                </div>
                <div style="display: none;">
                       <div id="divtodaygeneration_getinfo1" style="width: 240px;">
                            <div style="width:240px; text-align:center; background-color:#f9f9f9; margin-bottom:4px;">
                                <h4 style="padding:0; margin:0;">Yesterday Totalizer</h4>
                            </div>
                           <div style="width: 90px; text-align: right; float: left; background:#fff;">
                               <label style="color: #000;">
                                   Starts From :</label>
                           </div>
                           <div style="width: 150px; float: right; background:#fff;">
                               <label id="lbl_todaygeneration_from1" style="color: #000; font-weight: 300;">
                                    </label>
                           </div>
                           <br />
                           <div style="width: 90px; text-align: right; float: left; background:#fff;">
                               <label style="color: #000;">
                                   To :</label>
                           </div>
                           <div style="width: 150px; float: right; background:#fff;">
                               <label id="lbl_todaygeneration_to1" style="color: #000; font-weight: 300;">
                                    </label>
                           </div>
                       </div>
                  </div>
                <div class="col-lg-4 col-md-3 col-sm-3">
                    <div class="card card-stats" style="background-color:deepskyblue">                       
                        <div class="card-content">
                             <label class="card-title pull-left" id="CEODB_lbl_todaygeneration" runat="server" style="font-size:30px; color:white;">--</label>
                       
                            <p class="category pull-right" style="font-size:18px; color:white;">Live Flowrate</p>
                            
                        
                        </div>
                        
                    </div>
                </div>

            <div class="col-lg-4 col-md-3 col-sm-3" style="margin-top:-42px;">
                    <div class="card card-stats" style="background-color:#4caf50;">
                        
                        <div class="card-content">
                            <label class="card-title pull-left" id="Label1" runat="server" style="font-size:30px; color:white;">--</label>
                            <p class="category pull-right" style="font-size:16px; color:white">Live Totalizer Counter</p>
                             
                        
                        </div>
                        
                    </div>
                </div>
                <div style="display: none;">
                       <div id="divtodaygeneration_getinfo" style="width: 240px;">
                            <div style="width:240px; text-align:center; background-color:#f9f9f9; margin-bottom:4px;">
                                <h4 style="padding:0; margin:0;">Today Generation</h4>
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
                        <h4 class="card-title">Last 31 Days Totalizer</h4>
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
                        <h4 class="card-title">Today Group Totalizer</h4>
                    </div>
                </div>
            </div>
        </div>

        <div class="row">
        
            <div class="col-md-12">
                <div class="card card-chart">
                    <div class="card-header dbchart" data-background-color="black" data-header-animation="false" style="min-height:40vh; background-color:#fff;">
                        <div class="ct-chart" id="Div1">
                            <div id="CEODashboard_ChartFour" style="min-width: 100%; height: 39vh; margin: 0 auto; border-radius:7px;"></div>
                        </div>
                    </div>
                    <div class="card-content" style="padding-bottom:25px;">
                        <h4 style="padding-top:15px;" class="card-title">Today's Flowrate & Totalizer</h4>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!--/. CEO Dashboard content ends here -->

    <!-- CFO Dashboard content starts here -->
    <section class="tab-pane hide" id="smartdivAnalyzeBoard"  style="min-height:90vh; padding-top:70px;">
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
                                <label id="CFODB_h_todayPercentage" runat="server" /></h4>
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
                                 <label id="CFODB_h_ThisMonthPercentage" runat="server"/></h4>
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
                                 <label id="CFODB_h_YesterdayPercentage" runat="server"/></h4>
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
                                <label id="CFODB_h_LastMonthPercentage" runat="server"/></h4>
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
                            For every minute of a day.</p>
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
                             Total hours of a day.</p>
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
                            Total hours of a day.</p>
                    </div>
                </div>
            </div>
            </div>
    </section>
    <!--/. CFO Dashboard content ends here -->

    <!-- Forecast content starts here -->
   <section class="tab-pane hide" id="divForecast" style="min-height:90vh; padding-top:70px;">
   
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
   <h4>Forecast</h4></div>
   <div class="col-md-6 text-right">
  <div style="position:absolute; right:60px; top:-5px;">
        <i id="i_forecastsettings_modal" style="cursor:pointer; float:right; font-size:22px; margin-top:18px; margin-left:8px;" data-target="#divmodal_forecastsettings" 
                                                                 data-toggle="modal" class="fa fa-cogs"></i>
         <select id="ddlselectforcastFeeders" class="dropdown-toggle btn btn-primary btn-round" runat="server"
                 style=" padding:8px; float:right; width:180px; text-align:center;"></select>
                        </div>
   </div>
   </div>
   <div id="divForecast_One" class="col-md-3">
        <div class="alert-success alert col-forecast">
               <label id="lblForecast_FeederName_One">--</label>
                <div>
                    <label id="lblForecast_FirstValue_one">--</label><br />
                    <label id="lblForecast_SecondValue_one">(--)</label>
                </div>              
        </div>
   </div>
   <div  id="divForecast_Two" class="col-md-3">
        <div class="alert-danger alert col-forecast">
               <label id="lblForecast_FeederName_Two">-</label>
                <div>
                    <label id="lblForecast_FirstValue_two">--</label><br />
                    <label id="lblForecast_SecondValue_two">(--)</label>
                </div>              
        </div>
   </div>
   <div  id="divForecast_Three" class="col-md-3">
        <div class="alert-warning alert col-forecast">
               <label id="lblForecast_FeederName_Three">--</label>
                <div>
                    <label id="lblForecast_FirstValue_three">--</label><br />
                    <label id="lblForecast_SecondValue_three">(--)</label>
                </div>              
        </div>
   </div>
   <div  id="divForecast_Four" class="col-md-3">
        <div class="alert-grey alert col-forecast">
               <label id="lblForecast_FeederName_Four">--</label>
                <div>
                    <label id="lblForecast_FirstValue_four">--</label><br />
                    <label id="lblForecast_SecondValue_four">(--)</label>
                </div>              
        </div>
   </div>
   </div>
   <div class="row">
    <div  id="divForecast_Five" class="col-md-3">
        <div class="alert-danger alert col-forecast">
               <label id="lblForecast_FeederName_Five">--</label>
                <div>
                    <label id="lblForecast_FirstValue_five">--</label><br />
                    <label id="lblForecast_SecondValue_five">(--)</label>
                </div>              
        </div>
   </div>
   <div  id="divForecast_Six" class="col-md-3">
        <div class="alert-success alert col-forecast">
               <label id="lblForecast_FeederName_Six">--</label>
                <div>
                    <label id="lblForecast_FirstValue_six">--</label><br />
                    <label id="lblForecast_SecondValue_six">(--)</label>
                </div>              
        </div>
   </div>
   <div  id="divForecast_Seven" class="col-md-3">
        <div class="alert-success alert col-forecast">
               <label id="lblForecast_FeederName_Seven">--</label>
                <div>
                    <label id="lblForecast_FirstValue_seven">--</label><br />
                    <label id="lblForecast_SecondValue_seven">(--)</label>
                </div>              
        </div>
   </div>
   <div  id="divForecast_Eight" class="col-md-3">
        <div class="alert-warning alert col-forecast">
               <label id="lblForecast_FeederName_Eight">--</label>
                <div>
                    <label id="lblForecast_FirstValue_eight">--</label><br />
                    <label id="lblForecast_SecondValue_eight">(--)</label>
                </div>              
        </div>
   </div>
   </div>
   <div class="row">
    <div  id="divForecast_Nine" class="col-md-3">
        <div class="alert-danger alert col-forecast">
               <label id="lblForecast_FeederName_Nine">--</label>
                <div>
                    <label id="lblForecast_FirstValue_nine">--</label><br />
                    <label id="lblForecast_SecondValue_nine">(--)</label>
                </div>              
        </div>
   </div>
   <div  id="divForecast_Ten" class="col-md-3">
        <div class="alert-success alert col-forecast">
               <label id="lblForecast_FeederName_Ten">--</label>
                <div>
                    <label id="lblForecast_FirstValue_ten">--</label><br />
                    <label id="lblForecast_SecondValue_ten">(--)</label>
                </div>              
        </div>
   </div>
   <div  id="divForecast_Eleven" class="col-md-3">
        <div class="alert-success alert col-forecast">
               <label id="lblForecast_FeederName_Eleven">--</label>
                <div>
                    <label id="lblForecast_FirstValue_eleven">--</label><br />
                    <label id="lblForecast_SecondValue_eleven">(--)</label>
                </div>              
        </div>
   </div>
   <div  id="divForecast_Twelve" class="col-md-3">
        <div class="alert-success alert col-forecast">
               <label id="lblForecast_FeederName_Twelve">--</label>
                <div>
                    <label id="lblForecast_FirstValue_twelve">--</label><br />
                    <label id="lblForecast_SecondValue_twelve">(--)</label>
                </div>              
        </div>
   </div>
   </div>
   <div class="row">
    <div  id="divForecast_Thirteen" class="col-md-3">
        <div class="alert-success alert col-forecast">
               <label id="lblForecast_FeederName_Thirteen">--</label>
                <div>
                    <label id="lblForecast_FirstValue_thirteen">--</label><br />
                    <label id="lblForecast_SecondValue_thirteen">(--)</label>
                </div>              
        </div>
   </div>
   <div  id="divForecast_Fourteen" class="col-md-3">
        <div class="alert-danger alert col-forecast">
               <label id="lblForecast_FeederName_Fourteen">--</label>
                <div>
                    <label id="lblForecast_FirstValue_fourteen">--</label><br />
                    <label id="lblForecast_SecondValue_fourteen">(--)</label>
                </div>              
        </div>
   </div>
   <div  id="divForecast_Fifteen" class="col-md-3">
        <div class="alert-success alert col-forecast">
               <label id="lblForecast_FeederName_Fifteen">--</label>
                <div>
                    <label id="lblForecast_FirstValue_fifteen">--</label><br />
                    <label id="lblForecast_SecondValue_fifteen">(--)</label>
                </div>              
        </div>
   </div>
   <div  id="divForecast_Sixteen" class="col-md-3">
        <div class="alert-warning alert col-forecast">
               <label id="lblForecast_FeederName_Sixteen">--</label>
                <div>
                    <label id="lblForecast_FirstValue_sixteen">--</label><br />
                    <label id="lblForecast_SecondValue_sixteen">(--)</label>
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
                    Live Matrix</h4>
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
   <section class="tab-pane hide" id="divScadaLive" style="min-height:90vh; padding-top:70px;">
   <h4>Scada Live</h4>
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
                <h4>Instrument View</h4>
            </div>
            <div class="col-md-8 text-right">
            <select id="ddl_ensmart_lcd_params" runat="server" class="dropdown-toggle btn btn-primary btn-round hide" style="padding:10px; min-width:100px;">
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
        <div class="col-md-3 hide" style="padding-right: 40px;">
            <div class="form-control-wrapper">
            <i id="focus_dtp_historian" class="material-icons" style="position:absolute; cursor:pointer; right:15px; bottom:15px;">date_range</i>
            <input type="text" class="form-control floating-label" id="dtp_historian" placeholder="Select Date Range:"/>
            </div>
        </div>
        <div class="col-md-8 hide">
        <div class="col-md-1" style="padding-top:20px;">
        <input type="button" class="btn btn-success btn-round btn-fab btn-fab-mini material-icons" value="&#xe037;" id="btnGenerate_Historian"/>
   </div>
        <div class="col-md-3">
            <div class="form-control-wrapper">
                <select class="form-control floating-label" id="ddlhistorianparamvsfeeder" placeholder="Select">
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

            
             <div class="col-md-1" style="padding-top:20px;">
            <input type="button" class="btn btn-default btn-round btn-fab btn-fab-mini material-icons" value="&#xe8ad;" id="btnhistorianprint"/>
                </div>
                <div class="col-md-1" style="padding-top:20px;">
            <input type="button" class="btn btn-success btn-round btn-fab btn-fab-mini material-icons" value="&#xe3e0;" id="btnhistorian_exportto_excel" onclick="tableToExcel('tblhistoriandiv', 'Historian Table')"/>
                </div>
        </div>
        </div>
     </div>
    </div>
    <div class="col-md-12" style="padding-top: 0; padding-bottom: 0; margin-top: 0; margin-bottom: 0;">
        <div class="card" style="margin:10px 0;">
            <div class="card-content" style="min-height: 62vh;">
                <ul class="nav nav-pills nav-pills-warning">
                    <li class="active"><a id="historiantab1" data-toggle="tab" href="#historianChart">Gas</a>
                    </li>
                    <li class=""><a id="historiantab2" data-toggle="tab" href="#historianTable">Steam</a>
                    </li>
                   <%-- <li class=""><a id="historiantab3" data-toggle="tab" href="#historianMinmax">Minmax</a>
                    </li>--%>
                </ul>
                <div class="tab-content">
                    <div class="tab-pane active" id="historianChart">
                       
                               <div class="row">
                               <div class="col-md-12">
                               <div class="content table-responsive"> 
                               <table id="tblmatrixdashboardGas"class="fixed-header-column table">
                                </table>
                               </div>
                               </div>
                               </div>
                        
                    </div>
                    <div class="tab-pane" id="historianTable">
                  
                               <div class="row">
                               <div class="col-md-12">
                               <div class="content table-responsive"> 
                               <table id="tblmatrixdashboardSteam"class="fixed-header-column table">
                               </table>
                               </div>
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
                   <option Value="6">Totalizer</option>
                               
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
            <div class="col-md-3">
                <div class="form-control-wrapper">
                    <select class="form-control floating-label" id="ddltypeofcharthistorianOrdr" placeholder="Order">
                    <option Value="0">Ascending</option>
                    <option Value="1">Descending</option>                   
                </select>
                </div>
            </div>
        
                <div class="col-md-1" style="padding-top:20px;">
            <input type="button" class="btn btn-success btn-round btn-fab btn-fab-mini material-icons" value="&#xe3e0;" id="btnexcelexportreports" onclick="regularReport()"/>
                </div>

                 <div class="col-md-1 hide" id="shiftdivcontent" style="padding-top:20px;">
                    <input type="button" data-target="#modal_shifttime" data-toggle="modal" class="btn btn-success btn-round btn-fab btn-fab-mini material-icons" value="&#xe916;" id="btnShift_modal" />
                </div>

            

        </div>
         <div class="col-md-12 hide" id="notesforMultipleinstru">
            <div class="form-control-wrapper" style="font-size:14px; color:red;" >
                Note:
                1. Historical Instrument - Select Multiple Instruments and Any one Parameter
                2. Historical Parameters - Select Multiple Parameters of Anyone Meter.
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
            2021
           
                        <a href=http://ensmarttechnologies.com/" style="color:orangered;">EnSmart</a>. All rights reserved.
       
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
               
                $('#CEODashboard_ChartFour').highcharts().reflow();
                $('#CFODashboard_MainChart').highcharts().reflow();
                $('#CFODashboard_ChartOne').highcharts().reflow();
                $('#CFODashboard_ChartTwo').highcharts().reflow();
               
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
            ensmart_realtimematrixSteamGas();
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
            $('#notesforMultipleinstru').addClass('hide');
            $('#ddlhistorianfeeders').parent('span').removeClass('hide');
        });

        $('#attrLogReportMinutewiseParam').click(function () {
            $('#uldropdownreports #liLogReportMinutewiseParam').addClass('active').siblings().removeClass('active');
            $('#divreport_Minutewise').addClass('hide');
            $('#divreportParameter').addClass('hide');
            $('#ddlhistorianparams').parent('span').removeClass('hide');
            $('#hdn_selected_tab').val($(this).attr('id'));
            $('#shiftdivcontent').addClass('hide');
            $('#notesforMultipleinstru').removeClass('hide');
            $('#ddlhistorianfeeders').parent('span').removeClass('hide');
        });

        $('#attrLogReportMinutewiseFeeder').click(function () {
            $('#uldropdownreports #liLogReportMinutewiseFeeder').addClass('active').siblings().removeClass('active');
            $('#divreport_Minutewise').addClass('hide');
            $('#divreportParameter').addClass('hide');
            $('#ddlhistorianparams').parent('span').removeClass('hide');
            $('#hdn_selected_tab').val($(this).attr('id'));
            $('#shiftdivcontent').addClass('hide');
            $('#notesforMultipleinstru').removeClass('hide');
            $('#ddlhistorianfeeders').parent('span').removeClass('hide');
        });

        $('#attrEnergyReport_Daily').click(function () {
            $('#uldropdownreports #liEnergyReport_Daily').addClass('active').siblings().removeClass('active');
            $('#divreport_Minutewise').addClass('hide');
            $('#ddlhistorianparams').parent('span').removeClass('hide');
            $('#divreportParameter').removeClass('hide');
            $('#hdn_selected_tab').val($(this).attr('id'));
            $('#shiftdivcontent').addClass('hide');
            $('#notesforMultipleinstru').addClass('hide');
            $('#ddlhistorianfeeders').parent('span').removeClass('hide');
        });

        $('#attrEnergyReport_Monthly').click(function () {
            $('#uldropdownreports #liEnergyReport_Monthly').addClass('active').siblings().removeClass('active');
            $('#divreport_Minutewise').addClass('hide');
            $('#ddlhistorianparams').parent('span').removeClass('hide');
            $('#divreportParameter').removeClass('hide');
            $('#hdn_selected_tab').val($(this).attr('id'));
            $('#shiftdivcontent').addClass('hide');
            $('#notesforMultipleinstru').addClass('hide');
            $('#ddlhistorianfeeders').parent('span').removeClass('hide');
        });

        $('#attrEnergyReport_MinutesHourReport').click(function () {
            $('#uldropdownreports #liEnergyReport_MinutesHourReport').addClass('active').siblings().removeClass('active');
            $('#divreport_Minutewise').removeClass('hide');
            $('#divreportParameter').removeClass('hide');
            $('#ddlhistorianparams').parent('span').removeClass('hide');
            $('#hdn_selected_tab').val($(this).attr('id'));
            $('#shiftdivcontent').addClass('hide');
            $('#notesforMultipleinstru').addClass('hide');
            $('#ddlhistorianfeeders').parent('span').removeClass('hide');
        });

        $('#attrEnergyReport_Shift').click(function () {
            $('#uldropdownreports #liEnergyReport_Shift').addClass('active').siblings().removeClass('active');
            $('#divreport_Minutewise').addClass('hide');
            $('#divreportParameter').removeClass('hide');
            $('#ddlhistorianparams').parent('span').addClass('hide');
            $('#hdn_selected_tab').val($(this).attr('id'));
            $('#shiftdivcontent').removeClass('hide');
            $('#notesforMultipleinstru').addClass('hide');
            $('#ddlhistorianfeeders').parent('span').removeClass('hide');
        });

        $('#attrEnergyReport_Group').click(function () {
            $('#uldropdownreports #liEnergyReport_Group').addClass('active').siblings().removeClass('active');
            $('#divreport_Minutewise').addClass('hide');
            $('#ddlhistorianparams').parent('span').addClass('hide');
            $('#ddlhistorianfeeders').parent('span').addClass('hide');
            $('#divreportParameter').removeClass('hide');
            $('#hdn_selected_tab').val($(this).attr('id'));
            $('#shiftdivcontent').addClass('hide');
            $('#notesforMultipleinstru').addClass('hide');
        });

        $('#attrEnergyReport_FeederComparision').click(function () {
            $('#uldropdownreports #liEnergyReport_FeederComparision').addClass('active').siblings().removeClass('active');
            $('#divreport_Minutewise').addClass('hide');
            $('#divreportParameter').removeClass('hide');
            $('#ddlhistorianparams').parent('span').addClass('hide');
            $('#hdn_selected_tab').val($(this).attr('id'));
            $('#shiftdivcontent').addClass('hide');
            $('#notesforMultipleinstru').addClass('hide');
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
            document.getElementById('imglivepathCust').src = "img/CustomerLogo/CustomerLogo/Customer" + $('#hdnCustomerID').val() + ".png";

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
        $("#lbl_todayconsumption_to").text(moment().startOf().format('DD-MM-YYYY')+ ' 23:59');


        $("#lbl_todaygeneration_from1").html(moment().add(-1, 'days').format('DD-MM-YYYY') + ' 00:00');
        $("#lbl_todaygeneration_to1").html(moment().add(-1, 'days').format('DD-MM-YYYY') + ' 23:59');
        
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
            getMinmaxScrolledChart(1, $('.chart-label > label:nth-child(1)').text());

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
            getMinmaxScrolledChart(1, previousdate);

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
            getMinmaxScrolledChart(1, nextdate);
        });
        //--/.btn right click
    });
</script>
<!--/. chart full screen script ends here -->
</html>
