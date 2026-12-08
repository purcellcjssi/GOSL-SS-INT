USE [DBSentp];
GO

BEGIN

  DECLARE @v_path	varchar(255);
  DECLARE @v_label  varchar(255);


  DELETE FROM dbo.batch_parameters
  WHERE (batch_parameter_key = 'GHR_EMPLOYEE_EVENTS');


  -- Set dev or prod path
  IF (@@SERVERNAME IN ('VENUSRD', 'FORTRD'))
    SET @v_path ='C:\FTP_DATA\DATA\DEV\Load\';
  ELSE
    SET @v_path ='C:\FTP_DATA\DATA\PRD\Load\';

  IF (@@SERVERNAME = 'VENUSRD')
    SET @v_label ='VENUS';
  ELSE
    SET @v_label ='GANYMEDE';

  INSERT [dbo].[batch_parameters]
  (
    [batch_parameter_key]
  , [batch_parameter_1]
  , [batch_parameter_2]
  , [batch_parameter_3]
  , [batch_parameter_4]
  , [batch_parameter_5]
  , [batch_parameter_6]
  , [batch_parameter_7]
  , [batch_parameter_8]
  , [batch_parameter_9]
  , [batch_parameter_10]
  , [batch_parameter_11]
  , [batch_parameter_12]
  , [chgstamp]
  )
  VALUES
  (N'GHR_BANKINFO_EVENTS', N'', N'TAB', @v_path + 'bankinfo_SS_'  + @v_label + '.txt', N'hrpn', N'ghr_bankinfo_events', N'35', N'DBS', N'usp_bank_cleanup_tbl', N'', @v_path + 'Loaded', N'', N'M', 3)
  ,(N'GHR_EMPLOYEE_EVENTS', N'', N'TAB', @v_path + 'Interface_SS_' + @v_label + '.txt', N'hrpn', N'ghr_employee_events', N'51', N'DBS', N'usp_cleanup_tbl'     , N'', @v_path + 'Loaded', N'', N'M', 2);

END
GO
