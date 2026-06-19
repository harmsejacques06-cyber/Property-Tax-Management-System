unit dmPAT_DB_U;

interface

uses
  System.SysUtils, System.Classes, Data.DB, Data.Win.ADODB;

type
  TdmPAT_DB = class(TDataModule)
    procedure DataModuleCreate(Sender: TObject);
    procedure runSQL(sStatement: string);
    procedure runGetDistinctSQL(sDistinctStatement: string);
  private
    { Private declarations }
  public
    { Public declarations }
    // Connection and table variables
    conDM_PAT_DB: TADOConnection;

    tblProperties: TADOTable;
    dsProperties: TDataSource;

    tblCitizens: TADOTable;
    dsCitizens: TDataSource;

    tblPropertyTransfer: TADOTable;
    dsPropertyTransfer: TDataSource;

    tblDeedsDates: TADOTable;
    dsDeedsDates: TDataSource;

    tblDeedsOfficeTax: TADOTable;
    dsDeedsOfficeTax: TDataSource;

    tblTransferDutyDate: TADOTable;
    dsTransferDutyDate: TDataSource;

    tblTransferDutyTax: TADOTable;
    dsTransferDutyTax: TDataSource;

    // Query Variables
    qryA: TADOQuery;
    dsQryA: TDataSource;

    qryGetDistinct: TADOQuery;
    dsQryGetDistinct: TDataSource;
  end;

var
  dmPAT_DB: TdmPAT_DB;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}
{ TdmPAT_DB }

procedure TdmPAT_DB.DataModuleCreate(Sender: TObject);
begin
  // Create and set connection
  conDM_PAT_DB := TADOConnection.Create(dmPAT_DB);
  conDM_PAT_DB.ConnectionString :=
    'Provider=Microsoft.Jet.OLEDB.4.0;Data Source=' +
    ExtractFilePath(ParamStr(0)) + 'PAT_DB.MDB;Persist Security Info=False';
  conDM_PAT_DB.LoginPrompt := false;

  // Create and set tables and datasources
  tblProperties := TADOTable.Create(dmPAT_DB);
  dsProperties := TDataSource.Create(dmPAT_DB);

  tblCitizens := TADOTable.Create(dmPAT_DB);
  dsCitizens := TDataSource.Create(dmPAT_DB);

  tblPropertyTransfer := TADOTable.Create(dmPAT_DB);
  dsPropertyTransfer := TDataSource.Create(dmPAT_DB);

  tblDeedsDates := TADOTable.Create(dmPAT_DB);
  dsDeedsDates := TDataSource.Create(dmPAT_DB);

  tblDeedsOfficeTax := TADOTable.Create(dmPAT_DB);
  dsDeedsOfficeTax := TDataSource.Create(dmPAT_DB);

  tblTransferDutyDate := TADOTable.Create(dmPAT_DB);
  dsTransferDutyDate := TDataSource.Create(dmPAT_DB);

  tblTransferDutyTax := TADOTable.Create(dmPAT_DB);
  dsTransferDutyTax := TDataSource.Create(dmPAT_DB);

  // Create Query
  qryA := TADOQuery.Create(dmPAT_DB);
  dsQryA := TDataSource.Create(dmPAT_DB);

  qryGetDistinct := TADOQuery.Create(dmPAT_DB);
  dsQryGetDistinct := TDataSource.Create(dmPAT_DB);

  // Assign table connections and table names
  tblProperties.Connection := conDM_PAT_DB;
  tblProperties.TableName := 'tblProperties';

  tblCitizens.Connection := conDM_PAT_DB;
  tblCitizens.TableName := 'tblCitizens';

  tblPropertyTransfer.Connection := conDM_PAT_DB;
  tblPropertyTransfer.TableName := 'tblPropertyTransfer';

  tblDeedsDates.Connection := conDM_PAT_DB;
  tblDeedsDates.TableName := 'tblDeedsDates';

  tblDeedsOfficeTax.Connection := conDM_PAT_DB;
  tblDeedsOfficeTax.TableName := 'tblDeedsOfficeTax';

  tblTransferDutyDate.Connection := conDM_PAT_DB;
  tblTransferDutyDate.TableName := 'tblTransferDutyDate';

  tblTransferDutyTax.Connection := conDM_PAT_DB;
  tblTransferDutyTax.TableName := 'tblTransferDutyTax';

  dsProperties.DataSet := tblProperties;
  dsCitizens.DataSet := tblCitizens;
  dsPropertyTransfer.DataSet := tblPropertyTransfer;
  dsDeedsDates.DataSet := tblDeedsDates;
  dsDeedsOfficeTax.DataSet := tblDeedsOfficeTax;
  dsTransferDutyDate.DataSet := tblTransferDutyDate;
  dsTransferDutyTax.DataSet := tblTransferDutyTax;

  tblProperties.Open;
  tblCitizens.Open;
  tblPropertyTransfer.Open;
  tblDeedsDates.Open;
  tblDeedsOfficeTax.Open;
  tblTransferDutyDate.Open;
  tblTransferDutyTax.Open;

  // Assign Query Connection
  qryA.Connection := conDM_PAT_DB;
  qryGetDistinct.Connection := conDM_PAT_DB;

  // Connect data source to Query
  dsQryA.DataSet := qryA;
  dsQryGetDistinct.DataSet := qryGetDistinct;

  // Open connection
  dmPAT_DB.conDM_PAT_DB.Open;
end;

procedure TdmPAT_DB.runGetDistinctSQL(sDistinctStatement: string);
begin
  qryGetDistinct.Close;
  qryGetDistinct.SQL.Text := sDistinctStatement;
  qryGetDistinct.Open;
end;

procedure TdmPAT_DB.runSQL(sStatement: string);
begin
  qryA.Close;
  qryA.SQL.Text := sStatement;
  qryA.Open;
end;

end.
