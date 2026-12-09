package user.proxy.achievement
{
   public class ModelAchievementFinish
   {
      
      private var _id:int;
      
      private var _isShow:Boolean;
      
      private var _isGet:Boolean;
      
      private var _getTime:Number;
      
      private var _va_a_info:Object;
      
      public function ModelAchievementFinish(param1:int, param2:Number, param3:Object, param4:Boolean = false, param5:Boolean = false)
      {
         super();
         this._id = param1;
         this._isShow = param4;
         this._isGet = param5;
         this._getTime = param2;
         this._va_a_info = param3;
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function set id(param1:int) : void
      {
         this._id = param1;
      }
      
      public function get isShow() : Boolean
      {
         return this._isShow;
      }
      
      public function set isShow(param1:Boolean) : void
      {
         this._isShow = param1;
      }
      
      public function get isGet() : Boolean
      {
         return this._isGet;
      }
      
      public function set isGet(param1:Boolean) : void
      {
         this._isGet = param1;
      }
      
      public function get getTime() : Number
      {
         return this._getTime;
      }
      
      public function set getTime(param1:Number) : void
      {
         this._getTime = param1;
      }
      
      public function get va_a_info() : Object
      {
         return this._va_a_info;
      }
      
      public function set va_a_info(param1:Object) : void
      {
         this._va_a_info = param1;
      }
   }
}

