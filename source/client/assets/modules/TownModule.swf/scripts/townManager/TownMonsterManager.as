package townManager
{
   import game.manager.XmlManager;
   
   public class TownMonsterManager
   {
      
      public static const PIRATE_ARENA_AUTO_TIME_DELAY:int = 2000;
      
      public function TownMonsterManager()
      {
         super();
      }
      
      public static function getGuildDefendBossModelId(param1:int) : GuildDefendData
      {
         var xml:XML = null;
         var guildBoss:XML = null;
         var data:GuildDefendData = null;
         var monsterId:int = param1;
         xml = XmlManager.getXml("guildboss_team").children().(@monstersquadID == monsterId)[0];
         if(!xml)
         {
            return null;
         }
         guildBoss = XmlManager.getXml("guildboss").children()[0];
         data = new GuildDefendData();
         data.modelId = int(xml.@model);
         data.name = xml.@name;
         data.info = xml.@info;
         data.tx = int(guildBoss.@tx);
         data.ty = int(guildBoss.@ty);
         return data;
      }
   }
}

