package game.xmlParsers.talksEvent
{
   public class Award
   {
      
      private static var _instance:Award = null;
      
      public static const BELLY:String = "belly";
      
      public static const GOLD:String = "gold";
      
      public static const FATIGUE:String = "fatigue";
      
      public static const PRESTIGE:String = "prestige";
      
      public static const EXPERIENCE:String = "experience";
      
      public static const SUCCESS:String = "success";
      
      public static const ITEMID:String = "itemId";
      
      public static const ITEMNUM:String = "itemNum";
      
      public static const HEROID:String = "heroId";
      
      private var fields:Array = null;
      
      private var _belly:int = 0;
      
      private var _gold:int = 0;
      
      private var _fatigue:int = 0;
      
      private var _prestige:int = 0;
      
      private var _experience:int = 0;
      
      private var _success:int = 0;
      
      private var _item_id:int = 0;
      
      private var _itemNum:int = 0;
      
      private var _heroId:String = "";
      
      public function Award()
      {
         super();
         this.fields = [BELLY,GOLD,FATIGUE,PRESTIGE,EXPERIENCE,SUCCESS,ITEMID,ITEMNUM,HEROID];
      }
      
      public static function get instance() : Award
      {
         return _instance = _instance || new Award();
      }
      
      public function get belly() : int
      {
         return this._belly;
      }
      
      public function set belly(param1:int) : void
      {
         this._belly = param1;
      }
      
      public function get gold() : int
      {
         return this._gold;
      }
      
      public function set gold(param1:int) : void
      {
         this._gold = param1;
      }
      
      public function get fatigue() : int
      {
         return this._fatigue;
      }
      
      public function set fatigue(param1:int) : void
      {
         this._fatigue = param1;
      }
      
      public function get prestige() : int
      {
         return this._prestige;
      }
      
      public function set prestige(param1:int) : void
      {
         this._prestige = param1;
      }
      
      public function get experience() : int
      {
         return this._experience;
      }
      
      public function set experience(param1:int) : void
      {
         this._experience = param1;
      }
      
      public function get success() : int
      {
         return this._success;
      }
      
      public function set success(param1:int) : void
      {
         this._success = param1;
      }
      
      public function get itemId() : int
      {
         return this._item_id;
      }
      
      public function set itemId(param1:int) : void
      {
         this._item_id = param1;
      }
      
      public function get itemNum() : int
      {
         return this._itemNum;
      }
      
      public function set itemNum(param1:int) : void
      {
         this._itemNum = param1;
      }
      
      public function get heroId() : String
      {
         return this._heroId;
      }
      
      public function set heroId(param1:String) : void
      {
         this._heroId = param1;
      }
      
      public function getExistAwardItems() : Array
      {
         var _loc2_:String = null;
         var _loc1_:Array = new Array();
         for each(_loc2_ in this.fields)
         {
            if(this[_loc2_] is String)
            {
               if(this[_loc2_] != "")
               {
                  _loc1_.push({
                     "name":_loc2_,
                     "value":this[_loc2_]
                  });
               }
            }
            else if(this[_loc2_] != 0)
            {
               _loc1_.push({
                  "name":_loc2_,
                  "value":this[_loc2_]
               });
            }
         }
         return _loc1_;
      }
      
      public function clearAll() : void
      {
         this._belly = 0;
         this._gold = 0;
         this._fatigue = 0;
         this._experience = 0;
         this._heroId = "";
         this._item_id = 0;
         this._prestige = 0;
         this._success = 0;
         this._itemNum = 0;
      }
   }
}

