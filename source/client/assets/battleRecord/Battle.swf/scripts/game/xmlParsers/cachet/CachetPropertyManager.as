package game.xmlParsers.cachet
{
   import flash.utils.Dictionary;
   import game.manager.XmlManager;
   
   public class CachetPropertyManager
   {
      
      private static var _instance:CachetPropertyManager;
      
      private var _xml:XML;
      
      private var cachetDic:Dictionary;
      
      public function CachetPropertyManager()
      {
         super();
         this._xml = XmlManager.getXml("cachet");
         this.cachetDic = new Dictionary();
      }
      
      public static function get instance() : CachetPropertyManager
      {
         _instance = _instance || new CachetPropertyManager();
         return _instance;
      }
      
      public function getPropertyStarById(param1:int) : int
      {
         var _loc2_:XML = this.getXMLBySealID(param1);
         return int(_loc2_.@star_lv);
      }
      
      public function getPropertyScoreById(param1:int) : int
      {
         var _loc2_:XML = this.getXMLBySealID(param1);
         return int(_loc2_.@score_property);
      }
      
      public function getPropertyValueById(param1:int) : int
      {
         var _loc2_:XML = this.getXMLBySealID(param1);
         return Math.floor(int(_loc2_.@noun_addRate) / 100);
      }
      
      public function getPropertyHeroId(param1:int) : int
      {
         var _loc2_:XML = this.getXMLBySealID(param1);
         return int(_loc2_.@bindHero);
      }
      
      public function getPropertyQuality(param1:int) : int
      {
         var _loc2_:XML = this.getXMLBySealID(param1);
         return int(_loc2_.@quality);
      }
      
      public function getXMLBySealID(param1:int) : XML
      {
         var sealID:int = param1;
         if(!this.cachetDic[sealID])
         {
            this.cachetDic[sealID] = this._xml.children().(@id == sealID)[0];
         }
         return this.cachetDic[sealID];
      }
   }
}

