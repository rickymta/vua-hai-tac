package game.guildScience
{
   import game.manager.XmlManager;
   
   public class GuildScienceManager
   {
      
      private static var _instance:GuildScienceManager;
      
      private var _scienceXML:XML;
      
      public function GuildScienceManager()
      {
         super();
         this._scienceXML = XmlManager.getXml("guildScience");
      }
      
      public static function get instance() : GuildScienceManager
      {
         _instance = _instance || new GuildScienceManager();
         return _instance;
      }
      
      public function getScienceInfoByID(param1:int) : String
      {
         var scienceID:int = param1;
         return this._scienceXML.children().(@id == scienceID).@desc;
      }
      
      public function getScienceIconByID(param1:int) : String
      {
         var scienceID:int = param1;
         return this._scienceXML.children().(@id == scienceID).@icon;
      }
      
      public function getScienceNameByID(param1:int) : String
      {
         var scienceID:int = param1;
         return this._scienceXML.children().(@id == scienceID).@name;
      }
      
      public function getScienceById(param1:int) : XMLList
      {
         var scienceID:int = param1;
         return this._scienceXML.children().(@id == scienceID);
      }
   }
}

