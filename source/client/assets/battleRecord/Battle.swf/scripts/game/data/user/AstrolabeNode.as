package game.data.user
{
   public class AstrolabeNode
   {
      
      private var _id:int;
      
      private var _level:int = 0;
      
      private var _state:int = 0;
      
      private var _init:Boolean = false;
      
      private var _trayID:int;
      
      private var _x:int = 0;
      
      private var _y:int = 0;
      
      public function AstrolabeNode(param1:int, param2:int, param3:int = 0, param4:int = 0)
      {
         super();
         this._id = param1;
         this._level = param3;
         this._state = param4;
         this._trayID = param2;
      }
      
      public function set trayID(param1:int) : void
      {
         this._trayID = param1;
      }
      
      public function get y() : int
      {
         return this._y;
      }
      
      public function set y(param1:int) : void
      {
         this._y = param1;
      }
      
      public function get x() : int
      {
         return this._x;
      }
      
      public function set x(param1:int) : void
      {
         this._x = param1;
      }
      
      public function get state() : int
      {
         return this._state;
      }
      
      public function set state(param1:int) : void
      {
         this._state = param1;
      }
      
      public function get level() : int
      {
         return this._level;
      }
      
      public function set level(param1:int) : void
      {
         this._level = param1;
         if(this._level > 0)
         {
            this._state = AstrolabeConst.HAD_ACTIVE;
         }
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function set id(param1:int) : void
      {
         this._id = param1;
      }
      
      public function get trayID() : int
      {
         return this._trayID;
      }
   }
}

