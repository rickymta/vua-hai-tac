package gameData.fight
{
   import game.manager.XmlManager;
   
   public class TeamsXMLData
   {
      
      public var teamMapXML:XML;
      
      public var armyMapXML:XML;
      
      protected var teamMap:Object;
      
      protected var armyMap:Object;
      
      public const TAG_NAME:String = "name";
      
      public const TAG_WIN_NEED:String = "vitorCondition";
      
      public const TAG_ICONBIG:String = "iconBig";
      
      public const TAG_ICONSMALL:String = "iconSmall";
      
      public const TAG_TEAM_MODEL:String = "model";
      
      public const TAG_MONSTER_SQUADID:String = "monstersquadID";
      
      public const TAG_FORMATION_ID:String = "formID";
      
      public const TAG_FORMATION_INFO:String = "monsterID";
      
      private var lastArmyIndexXML:XML;
      
      private var lastTeamIndexXML:XML;
      
      public function TeamsXMLData()
      {
         super();
      }
      
      public function ini() : void
      {
      }
      
      public function dispose() : void
      {
      }
      
      public function indexSmallTeamXML(param1:uint) : XMLList
      {
         var id:uint = param1;
         return XmlManager.prisonSmall.children().(@id == id);
      }
      
      public function getTeamName(param1:uint) : String
      {
         var value:String = null;
         var id:uint = param1;
         if(this.lastArmyIndexXML == null || uint(this.lastArmyIndexXML.@id) != id)
         {
            this.lastArmyIndexXML = XmlManager.armyConf.(@id == id);
         }
         value = this.lastArmyIndexXML["@" + this.TAG_NAME];
         return value;
      }
      
      public function getWinNeed(param1:uint) : String
      {
         var value:String = null;
         var id:uint = param1;
         if(this.lastArmyIndexXML == null || uint(this.lastArmyIndexXML.@id) != id)
         {
            this.lastArmyIndexXML = XmlManager.armyConf.(@id == id);
         }
         value = this.lastArmyIndexXML["@" + this.TAG_WIN_NEED];
         return value;
      }
      
      public function getIconBig(param1:uint) : String
      {
         var value:String = null;
         var id:uint = param1;
         if(this.lastArmyIndexXML == null || uint(this.lastArmyIndexXML.@id) != id)
         {
            this.lastArmyIndexXML = XmlManager.armyConf.(@id == id);
         }
         value = this.lastArmyIndexXML["@" + this.TAG_ICONBIG];
         return value;
      }
      
      public function getIconSmall(param1:uint) : String
      {
         var value:String = null;
         var id:uint = param1;
         if(this.lastArmyIndexXML == null || uint(this.lastArmyIndexXML.@id) != id)
         {
            this.lastArmyIndexXML = XmlManager.armyConf.(@id == id);
         }
         value = this.lastArmyIndexXML["@" + this.TAG_ICONSMALL];
         return value;
      }
      
      public function getTeamModel(param1:uint) : String
      {
         var value:String = null;
         var id:uint = param1;
         if(this.lastArmyIndexXML == null || uint(this.lastArmyIndexXML.@id) != id)
         {
            this.lastArmyIndexXML = XmlManager.armyConf.(@id == id);
         }
         value = this.lastArmyIndexXML["@" + this.TAG_TEAM_MODEL];
         return value;
      }
      
      public function getMonstersquadID(param1:uint) : String
      {
         var value:String = null;
         var id:uint = param1;
         if(this.lastArmyIndexXML == null || uint(this.lastArmyIndexXML.@id) != id)
         {
            this.lastArmyIndexXML = XmlManager.armyConf.(@id == id);
         }
         value = this.lastArmyIndexXML["@" + this.TAG_MONSTER_SQUADID];
         return value;
      }
      
      public function getFormationid(param1:uint) : String
      {
         var value:String = null;
         var id:uint = param1;
         if(this.lastTeamIndexXML == null || uint(this.lastTeamIndexXML.@id) != id)
         {
            this.lastTeamIndexXML = XmlManager.teamConfigXML.(@id == id);
         }
         value = this.lastTeamIndexXML["@" + this.TAG_FORMATION_ID];
         return value;
      }
      
      public function getFormationInfo(param1:uint) : Array
      {
         var value:String = null;
         var id:uint = param1;
         if(this.lastTeamIndexXML == null || uint(this.lastTeamIndexXML.@id) != id)
         {
            this.lastTeamIndexXML = XmlManager.teamConfigXML.(@id == id);
         }
         value = this.lastTeamIndexXML["@" + this.TAG_FORMATION_INFO];
         return value.split(",");
      }
   }
}

