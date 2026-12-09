package game.modules.union.proxys
{
   import game.CheckIsToday;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.time.TimeManager;
   
   public class MemberInfoProxy extends Proxy
   {
      
      public static const NAME:String = "guildScience.mvc.proxy.MemberInfoProxy";
      
      public static const NONE:int = 0;
      
      public static const PRESIDENT:int = 1;
      
      public static const VICE_PRESIDENT:int = 2;
      
      private var _isNone:Boolean;
      
      private var _day_belly_num:int;
      
      private var _last_belly_time:Number;
      
      public function MemberInfoProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function get isNone() : Boolean
      {
         return this._isNone;
      }
      
      public function setRoleType(param1:Object) : void
      {
         this._isNone = Boolean(param1.role_type == NONE);
         this._day_belly_num = param1.day_belly_num;
         this.last_belly_time = param1.last_belly_time;
         if(!CheckIsToday.isTodayUse(this._last_belly_time * 1000))
         {
            this._day_belly_num = 0;
         }
      }
      
      public function get day_belly_num() : int
      {
         if(!CheckIsToday.isTodayUse(this._last_belly_time * 1000))
         {
            this._day_belly_num = 0;
         }
         return this._day_belly_num;
      }
      
      public function set day_belly_num(param1:int) : void
      {
         this._day_belly_num = param1;
      }
      
      public function set last_belly_time(param1:Number) : void
      {
         var _loc2_:Date = TimeManager.setTimezoneOffset(param1 * 1000);
         this._last_belly_time = _loc2_.time / 1000;
      }
   }
}

