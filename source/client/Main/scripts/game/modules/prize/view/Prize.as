package game.modules.prize.view
{
   public class Prize
   {
      
      private var _name:String;
      
      private var _imgID:String;
      
      private var _id:String;
      
      private var _belly:int;
      
      private var _experience:int;
      
      private var _description:String;
      
      private var _content:String;
      
      private var _require:String;
      
      private var _execution:int;
      
      private var _prestige:int;
      
      private var _gold:int;
      
      private var _items:String;
      
      private var _itemnums:String;
      
      private var _maxGift:int;
      
      private var _currentGift:int;
      
      private var _canReceive:int;
      
      public function Prize()
      {
         super();
      }
      
      public function get canReceive() : int
      {
         return this._canReceive;
      }
      
      public function set canReceive(param1:int) : void
      {
         this._canReceive = param1;
      }
      
      public function get currentGift() : int
      {
         return this._currentGift;
      }
      
      public function set currentGift(param1:int) : void
      {
         this._currentGift = param1;
      }
      
      public function get itemnums() : String
      {
         return this._itemnums;
      }
      
      public function set itemnums(param1:String) : void
      {
         this._itemnums = param1;
      }
      
      public function get experience() : int
      {
         return this._experience;
      }
      
      public function set experience(param1:int) : void
      {
         this._experience = param1;
      }
      
      public function get belly() : int
      {
         return this._belly;
      }
      
      public function set belly(param1:int) : void
      {
         this._belly = param1;
      }
      
      public function get id() : String
      {
         return this._id;
      }
      
      public function set id(param1:String) : void
      {
         this._id = param1;
      }
      
      public function get maxGift() : int
      {
         return this._maxGift;
      }
      
      public function set maxGift(param1:int) : void
      {
         this._maxGift = param1;
      }
      
      public function get items() : String
      {
         return this._items;
      }
      
      public function set items(param1:String) : void
      {
         this._items = param1;
      }
      
      public function get gold() : int
      {
         return this._gold;
      }
      
      public function set gold(param1:int) : void
      {
         this._gold = param1;
      }
      
      public function get prestige() : int
      {
         return this._prestige;
      }
      
      public function set prestige(param1:int) : void
      {
         this._prestige = param1;
      }
      
      public function get execution() : int
      {
         return this._execution;
      }
      
      public function set execution(param1:int) : void
      {
         this._execution = param1;
      }
      
      public function get require() : String
      {
         return this._require;
      }
      
      public function set require(param1:String) : void
      {
         this._require = param1;
      }
      
      public function get content() : String
      {
         return this._content;
      }
      
      public function set content(param1:String) : void
      {
         this._content = param1;
      }
      
      public function get description() : String
      {
         return this._description;
      }
      
      public function set description(param1:String) : void
      {
         this._description = param1;
      }
      
      public function get imgID() : String
      {
         return this._imgID;
      }
      
      public function set imgID(param1:String) : void
      {
         this._imgID = param1;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function set name(param1:String) : void
      {
         this._name = param1;
      }
   }
}

