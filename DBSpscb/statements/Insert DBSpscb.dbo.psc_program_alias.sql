USE [DBSpscb];
GO

BEGIN

  DECLARE @v_path	varchar(255);


  DELETE FROM dbo.psc_program_alias
  WHERE (psc_program_alias IN ('AUDITBNK'
                              , 'AUDITRPT'
                              , 'DOWNLOAD'
                              , 'EVENT'
                              , 'EVENT2'
                              , 'INTEBANK'
                              , 'INTERFACE'
                              , 'REPORT'
                              , 'SAVEXTV'
                              , 'SENDAUDIT'
                              , 'SENDFILE'
                              , 'SSFORT'
                              , 'SSVENUS'
                              , 'UPDBANK'
                              , 'UPLOAD'
                ));


  -- Set path
  IF (@@SERVERNAME IN ('VENUSRD', 'FORTRD'))
    SET @v_path ='C:\FTP_DATA\EXEDEV\';
  ELSE
    SET @v_path ='C:\FTP_DATA\EXEPRD\';



  INSERT [dbo].[psc_program_alias] ([psc_key], [psc_pgm_name], [psc_window_id], [psc_pgm_op_sys], [psc_dbs_prog_sw], [psc_owner], [psc_access], [chgstamp])
  VALUES
    (N'AUDITBNK'	, @v_path + 'Batch\AUDITBANK.BAT'				    , N'', N'', 0, N'DBS'		, N'PUBLIC', 2)
  , (N'AUDITRPT'	, @v_path + 'Batch\AUDITRPT.BAT'				    , N'', N'', 0, N'DBS'		, N'PUBLIC', 11)
  , (N'DOWNLOAD'	, @v_path + 'CSHCMInterface\Interface.bat'	, N'', N'', 0, N'DBS'		, N'PUBLIC', 1)
  , (N'EVENT'	  	, @v_path + 'Batch\EVENT.bat'					      , N'', N'', 0, N'JGROSS', N'PUBLIC', 1)
  , (N'EVENT2'	  , @v_path + 'Batch\EVENT2.bat'				      , N'', N'', 0, N'JGROSS', N'PUBLIC', 1)
  , (N'INTEBANK'	, @v_path + 'Batch\INTEBANK.BAT'				    , N'', N'', 0, N'DBS'		, N'PUBLIC', 2)
  , (N'INTERFACE'	, @v_path + 'Batch\INTERFACE.BAT'				    , N'', N'', 0, N'DBS'		, N'PUBLIC', 4)
  , (N'REPORT'	  , @v_path + 'Batch\SendReport.bat'			    , N'', N'', 0, N'DBS'		, N'PUBLIC', 1)
  , (N'SAVEXTV'  	, @v_path + 'Batch\SAVE_EXTRACTV.bat'			  , N'', N'', 0, N'DBS'		, N'PUBLIC', 2)
  , (N'SENDAUDIT'	, @v_path + 'Batch\SendAudit.bat'				    , N'', N'', 0, N'DBS'		, N'PUBLIC', 1)
  , (N'SENDFILE'	, @v_path + 'Batch\SENDFILE.bat'				    , N'', N'', 0, N'JGROSS', N'PUBLIC', 1)
  , (N'SSFORT'	  , @v_path + 'Batch\SSFORT.BAT'				      , N'', N'', 0, N'DBS'		, N'PUBLIC', 2)
  , (N'SSVENUS'	  , @v_path + 'Batch\SSVENUS.BAT'				      , N'', N'', 0, N'DBS'		, N'PUBLIC', 2)
  , (N'UPDBANK'	  , @v_path + 'BATCH\UPDBANK.bat'				      , N'', N'', 0, N'DBS'		, N'PUBLIC', 2)
  , (N'UPLOAD'	  , @v_path + 'BATCH\UPLOAD_GOSL.bat'		      , N'', N'', 0, N'JGROSS', N'PUBLIC', 5);


END
GO