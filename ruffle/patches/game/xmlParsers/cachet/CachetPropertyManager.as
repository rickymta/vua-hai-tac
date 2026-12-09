package game.xmlParsers.cachet
{
   import flash.utils.Dictionary;
   import game.manager.XmlManager;
   
   public class CachetPropertyManager
   {
      
      private static var _instance:CachetPropertyManager;
      
      private var _xml:XML;
      
      private var cachetDic:Dictionary;

      private var indexed:Boolean = false;
      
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
         var node:XML = null;
         var n:Number = NaN;
         var sealID:int = param1;
         // Ruffle patch: the original ran the E4X filter _xml.children().(@id == sealID)
         // on every cache miss (and again for every id that does not exist). Under Ruffle
         // each run scans the whole cachet.xml slowly; with treasures this made the login
         // hero list take more than a minute. Same lookup (first node whose numeric id
         // equals sealID, as E4X == does), from an index built once.
         if(!this.indexed)
         {
            this.cachetDic = new Dictionary();
            for each(node in this._xml.children())
            {
               if(node.@id.length() > 0)
               {
                  n = Number(String(node.@id));
                  if(!isNaN(n) && n == int(n) && this.cachetDic[int(n)] === undefined)
                  {
                     this.cachetDic[int(n)] = node;
                  }
               }
            }
            this.indexed = true;
         }
         return this.cachetDic[sealID];
      }
   }
}

