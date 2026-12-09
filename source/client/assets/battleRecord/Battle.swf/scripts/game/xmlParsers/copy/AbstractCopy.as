package game.xmlParsers.copy
{
   public class AbstractCopy
   {
      
      protected var _protoData:XML;
      
      public var visited:Boolean;
      
      public function AbstractCopy()
      {
         super();
      }
      
      public function get type() : String
      {
         return this._protoData.@type;
      }
      
      public function get id() : int
      {
         return this._protoData.@id;
      }
      
      public function get name() : String
      {
         return this._protoData.@name;
      }
      
      public function get info() : String
      {
         return this._protoData.@info;
      }
      
      public function get ui() : String
      {
         return this._protoData.@ui;
      }
      
      public function get awardBeLi() : int
      {
         return this._protoData.@awardBeLi;
      }
      
      public function get awardExperience() : int
      {
         return this._protoData.@awardExperience;
      }
      
      public function get awardItem() : String
      {
         return this._protoData.@awardItem;
      }
      
      public function get thum() : String
      {
         return this._protoData.@thum;
      }
      
      public function get level() : String
      {
         return this._protoData.@level;
      }
      
      public function get armies() : Array
      {
         var _loc1_:Array = [];
         var _loc2_:int = int(this._protoData.@numArmies);
         var _loc3_:int = 1;
         while(_loc3_ <= _loc2_)
         {
            _loc1_.push(this._protoData.attribute("army_" + _loc3_).toString());
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function get chooserID() : int
      {
         return 0;
      }
      
      public function get bgm() : String
      {
         return this._protoData.@bgm;
      }
      
      public function get talkID() : int
      {
         return this._protoData.@talkID;
      }
   }
}

