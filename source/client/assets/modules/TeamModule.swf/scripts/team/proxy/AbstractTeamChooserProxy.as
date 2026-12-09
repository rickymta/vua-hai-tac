package team.proxy
{
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class AbstractTeamChooserProxy extends Proxy
   {
      
      protected var lastActivityInfo:Array;
      
      private var _page:int = 1;
      
      public var lastOpenPage:int = 1;
      
      private var _roomID:int;
      
      private var _lastFlag:Boolean;
      
      public function AbstractTeamChooserProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      public function get lastFlag() : Boolean
      {
         return this._lastFlag;
      }
      
      public function set lastFlag(param1:Boolean) : void
      {
         this._lastFlag = param1;
      }
      
      public function get page() : int
      {
         return this._page;
      }
      
      public function set page(param1:int) : void
      {
         this._page = param1;
      }
      
      public function get roomID() : int
      {
         return this._roomID;
      }
      
      public function enterTeamRoom(param1:int, param2:Boolean = false, param3:int = 0) : void
      {
         this._roomID = param1;
         this._lastFlag = param2;
      }
      
      public function get ifRobot() : Boolean
      {
         return true;
      }
   }
}

