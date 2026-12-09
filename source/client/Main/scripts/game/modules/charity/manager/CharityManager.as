package game.modules.charity.manager
{
   public class CharityManager
   {
      
      private static var _instance:CharityManager;
      
      private var _charityList:Array;
      
      private var _charity:int;
      
      public function CharityManager()
      {
         super();
      }
      
      public static function getInstance() : CharityManager
      {
         return _instance = _instance || new CharityManager();
      }
      
      public function get charity() : int
      {
         return this._charity;
      }
      
      public function set charity(param1:int) : void
      {
         this._charity = param1;
      }
      
      public function setData(param1:XML) : void
      {
         var _loc5_:Charity = null;
         this._charityList = [];
         var _loc2_:XMLList = XMLList(param1.valuereturn);
         var _loc3_:int = _loc2_.length();
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = new Charity(XML(_loc2_[_loc4_]));
            this._charityList.push(_loc5_);
            _loc4_++;
         }
      }
      
      public function activityList() : Array
      {
         var _loc1_:Array = [];
         var _loc2_:int = int(this._charityList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if((this._charityList[_loc3_] as Charity).isActive)
            {
               _loc1_.push(this._charityList[_loc3_]);
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function canReceiveList() : Array
      {
         var _loc1_:Array = [];
         var _loc2_:int = int(this._charityList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if((this._charityList[_loc3_] as Charity).canReceive)
            {
               _loc1_.push(this._charityList[_loc3_]);
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function canReceive() : Boolean
      {
         return Boolean(this.canReceiveList().length);
      }
      
      public function isActivity() : Boolean
      {
         return Boolean(this.activityList().length);
      }
   }
}

