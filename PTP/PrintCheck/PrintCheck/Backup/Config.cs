using System;
using System.Data;
using System.IO;

namespace ConfigXML
{
	/// <summary>
	/// Summary description for Config.
	/// </summary>
	public class Config
	{
		private DataSet DS;
		private string fSetupFileName;
		public Config(string SetupFileName)
		{
			//
			// TODO: Add constructor logic here
			//
			DS=new DataSet();
			fSetupFileName=SetupFileName;
			if(File.Exists(fSetupFileName))
			{
				DS.ReadXml(SetupFileName);
			};
		}
		public string ReadParam(string Section,string ParamName)
		{
			if(DS.Tables[Section]!=null)
			{
				DataRow dRow=DS.Tables[Section].Rows.Find(ParamName);
				if(dRow!=null) 
				{
					return dRow["ParValue"].ToString();
				}
				else
				{
					return "";
				}

					}
			else
			{
				return "";
			};
		}
		public void WriteParam(string Section,string ParamName,string ParValue)
		{
			if(DS.Tables[Section]==null)
			{
				DataTable tSection=new DataTable(Section);
				DataColumn[] key=new DataColumn[1];
				DataColumn dc=new DataColumn("ParName",System.Type.GetType("System.String"));
				tSection.Columns.Add(dc);
				key[0]=dc;
				dc=new DataColumn("ParValue",System.Type.GetType("System.String"));
				tSection.Columns.Add(dc);
				tSection.PrimaryKey=key;
				DS.Tables.Add(tSection);
			};
			DataRow dRow=DS.Tables[Section].Rows.Find(ParamName);
			if(dRow==null) 
			{
				dRow=DS.Tables[Section].NewRow();
				dRow["ParName"]=ParamName;
				dRow["ParValue"]=ParValue;
				DS.Tables[Section].Rows.Add(dRow);
			}
			else
			{
				dRow["ParName"]=ParamName;
				dRow["ParValue"]=ParValue;
			};
			DS.WriteXml(fSetupFileName,XmlWriteMode.WriteSchema);

		}
	}
}
