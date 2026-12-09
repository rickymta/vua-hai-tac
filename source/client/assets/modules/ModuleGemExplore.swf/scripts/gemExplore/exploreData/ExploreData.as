package gemExplore.exploreData
{
   import game.manager.XmlManager;
   import gemExplore.view.ui.ExploreGemMainUI;
   
   public class ExploreData
   {
      
      private static var _instance:ExploreData;
      
      private var _exploreInfo:Array = [];
      
      public function ExploreData()
      {
         super();
      }
      
      public static function get instance() : ExploreData
      {
         return _instance = _instance || new ExploreData();
      }
      
      public function getExploreInfoById(param1:int) : Array
      {
         var exploreInfo:XMLList = null;
         var sceneNum:Array = null;
         var length:int = 0;
         var exploreNames:Array = null;
         var sceneIcon:Array = null;
         var exploreSpend:Array = null;
         var i:int = 0;
         var sceneInfo:Object = null;
         var exploreId:int = param1;
         exploreInfo = XmlManager.gemExplore.tan_suo.(@id == exploreId);
         if(exploreInfo.length() == 0)
         {
            return [];
         }
         sceneNum = exploreInfo.@droptableId.split(",");
         length = int(sceneNum.length);
         this._exploreInfo.length = length;
         exploreNames = exploreInfo.@exploreName.split(",");
         sceneIcon = exploreInfo.@icons.split(",");
         exploreSpend = exploreInfo.@spend.split(",");
         i = 0;
         while(i < length)
         {
            sceneInfo = {};
            sceneInfo.pos = i;
            sceneInfo.name = exploreNames[i];
            sceneInfo.icon = sceneIcon[i];
            sceneInfo.spend = exploreSpend[i];
            this._exploreInfo[i] = sceneInfo;
            i++;
         }
         return this._exploreInfo;
      }
      
      public function getSpendByPos(param1:int) : Number
      {
         var _loc2_:int = int(this._exploreInfo.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._exploreInfo[_loc3_].pos == param1)
            {
               return this._exploreInfo[_loc3_].spend;
            }
            _loc3_++;
         }
         return 0;
      }
      
      public function getSceneNameByPos(param1:int) : String
      {
         var _loc2_:int = int(this._exploreInfo.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._exploreInfo[_loc3_].pos == param1)
            {
               return this._exploreInfo[_loc3_].name;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getExploreIntroInfo() : Array
      {
         var _loc8_:Object = null;
         var _loc1_:XMLList = XmlManager.exploreIntro.intro;
         var _loc2_:Array = _loc1_.@dropIds.split(",");
         var _loc3_:Array = _loc1_.@sceneName.split(",");
         var _loc4_:Array = _loc1_.@sceneDesc.split(",");
         var _loc5_:Array = _loc1_.@Icons.split(",");
         var _loc6_:Array = [];
         var _loc7_:int = 0;
         while(_loc7_ < ExploreGemMainUI.SCENE_MAX)
         {
            _loc8_ = {};
            _loc8_.iconUrl = _loc5_[_loc7_];
            _loc8_.sceneName = _loc3_[_loc7_];
            _loc8_.dropIds = _loc2_[_loc7_].split("|");
            _loc8_.sceneDesc = _loc4_[_loc7_];
            _loc6_.push(_loc8_);
            _loc7_++;
         }
         return _loc6_;
      }
      
      public function getExchangedGemByLevel(param1:int = 6) : Array
      {
         var _loc5_:XML = null;
         var _loc6_:Object = null;
         var _loc2_:XMLList = XmlManager.gemExchange.gemExchange;
         var _loc3_:int = _loc2_.length();
         var _loc4_:Array = [];
         for each(_loc5_ in _loc2_)
         {
            if(param1 == int(_loc5_.@exchangeLevel))
            {
               _loc6_ = {};
               _loc6_.tempId = int(_loc5_.@id);
               _loc6_.level = int(_loc5_.@level);
               _loc6_.num = int(_loc5_.@Num);
               _loc6_.needPoint = int(_loc5_.@needPoint);
               if(String(_loc5_.@needGemId) != "")
               {
                  _loc6_.needGemIdArr = String(_loc5_.@needGemId).split(",");
               }
               _loc6_.needGemLevel = int(_loc5_.@needGemLevel);
               _loc6_.needGemCream = int(_loc5_.@needEssence);
               _loc4_.push(_loc6_);
            }
         }
         return _loc4_;
      }
   }
}

