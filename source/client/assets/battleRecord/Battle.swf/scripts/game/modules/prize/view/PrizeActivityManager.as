package game.modules.prize.view
{
   public class PrizeActivityManager
   {
      
      private static var _instance:PrizeActivityManager;
      
      private var _prizeList:Array;
      
      public function PrizeActivityManager()
      {
         super();
         this._prizeList = [];
      }
      
      public static function getInstance() : PrizeActivityManager
      {
         return _instance = _instance || new PrizeActivityManager();
      }
      
      public function get prizeList() : Array
      {
         return this._prizeList;
      }
      
      public function initXML(param1:XML) : void
      {
         var _loc4_:Prize = null;
         var _loc2_:XMLList = param1.open_prize;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length())
         {
            param1 = _loc2_[_loc3_] as XML;
            _loc4_ = new Prize();
            _loc4_.belly = param1.@belly;
            _loc4_.content = param1.@content;
            _loc4_.description = param1.@description;
            _loc4_.execution = param1.@execution;
            _loc4_.experience = param1.@experience;
            _loc4_.gold = param1.@gold;
            _loc4_.id = param1.@id;
            _loc4_.imgID = param1.@imgUrl;
            _loc4_.itemnums = param1.@itemnum;
            _loc4_.items = param1.@item;
            _loc4_.maxGift = param1.@maxGift;
            _loc4_.name = param1.@name;
            _loc4_.prestige = param1.@prestige;
            _loc4_.require = param1.@require;
            this._prizeList.push(_loc4_);
            _loc3_ += 1;
         }
      }
   }
}

