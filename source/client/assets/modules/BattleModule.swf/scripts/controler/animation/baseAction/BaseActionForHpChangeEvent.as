package controler.animation.baseAction
{
   import controler.BattleConstNames;
   import controler.EventBrige;
   import customEvent.PlayerPropertyChange;
   
   public class BaseActionForHpChangeEvent extends BaseAction
   {
      
      private var _uid:uint;
      
      private var _hp:int;
      
      private var _rageInfo:Object;
      
      public function BaseActionForHpChangeEvent(param1:uint, param2:int, param3:Array = null)
      {
         super();
         this._uid = param1;
         this._hp = param2;
         this._rageInfo = param3;
      }
      
      override public function start() : void
      {
         var _loc1_:PlayerPropertyChange = new PlayerPropertyChange();
         _loc1_.uid = this._uid;
         _loc1_.changeValue = this._hp;
         _loc1_.changePropertyType = BattleConstNames.HP_CHANGE;
         EventBrige.instance.dispatchEvent(_loc1_);
         this.sendAngryEvt();
         this.dispatchCompleteEvent();
      }
      
      private function sendAngryEvt() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:uint = 0;
         var _loc3_:Object = null;
         var _loc4_:PlayerPropertyChange = null;
         if(this._rageInfo)
         {
            _loc1_ = uint(this._rageInfo.length);
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               _loc3_ = this._rageInfo[_loc2_];
               if(_loc3_.hasOwnProperty("change") && _loc3_.change != 0 && _loc3_.hasOwnProperty("uid"))
               {
                  _loc4_ = new PlayerPropertyChange();
                  _loc4_.uid = _loc3_.uid;
                  _loc4_.changeValue = _loc3_.change;
                  _loc4_.changePropertyType = BattleConstNames.RAGE_CHANGE;
                  EventBrige.instance.dispatchEvent(_loc4_);
               }
               _loc2_++;
            }
         }
      }
      
      public function get hp() : int
      {
         return this._hp;
      }
      
      public function set hp(param1:int) : void
      {
         this._hp = param1;
      }
      
      public function get uid() : uint
      {
         return this._uid;
      }
      
      public function set uid(param1:uint) : void
      {
         this._uid = param1;
      }
   }
}

