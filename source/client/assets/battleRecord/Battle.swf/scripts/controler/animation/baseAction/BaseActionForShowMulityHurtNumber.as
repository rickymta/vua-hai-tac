package controler.animation.baseAction
{
   import controler.BattleConstNames;
   import controler.EventBrige;
   import controler.animation.ADT.DefenseADT;
   import controler.animation.EVENT_NAME;
   import customEvent.PlayerPropertyChange;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public class BaseActionForShowMulityHurtNumber extends BaseAction implements IIgnorable
   {
      
      private var _data:DefenseADT;
      
      private var _list:Vector.<BaseActionForShowHurtValue>;
      
      private var _historyList:Vector.<BaseActionForShowHurtValue>;
      
      private var _angry:Array;
      
      private var _total:uint;
      
      private var _counter:uint;
      
      public function BaseActionForShowMulityHurtNumber(param1:DefenseADT, param2:Array = null)
      {
         this._data = param1;
         this._angry = param2;
         super();
      }
      
      override public function start() : void
      {
         if(this._data)
         {
            this._counter = 0;
            this._list = new Vector.<BaseActionForShowHurtValue>();
            this._historyList = new Vector.<BaseActionForShowHurtValue>();
            this._total = this._data.attackKindsNumber;
            if(this._data.normalDamage != 0)
            {
               if(this._data.fatal)
               {
                  this.pushOne(this._data.uid,this._data.normalDamage,BattleConstNames.KILL_INDEX);
               }
               else
               {
                  this.pushOne(this._data.uid,this._data.normalDamage,BattleConstNames.PHYSICAL_INDEX);
               }
            }
            if(this._data.fireDamage != 0)
            {
               this.pushOne(this._data.uid,this._data.fireDamage,BattleConstNames.FIRE_INDEX);
            }
            if(this._data.windDamage != 0)
            {
               this.pushOne(this._data.uid,this._data.windDamage,BattleConstNames.WIND_INDEX);
            }
            if(this._data.waterDamage != 0)
            {
               this.pushOne(this._data.uid,this._data.waterDamage,BattleConstNames.WATER_INDEX);
            }
            if(this._data.thuderDamage != 0)
            {
               this.pushOne(this._data.uid,this._data.thuderDamage,BattleConstNames.THUDER_INDEX);
            }
            this.runNext();
         }
         else
         {
            this.dispatchCompleteEvent();
         }
      }
      
      private function sendAngryEvt() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:uint = 0;
         var _loc3_:Object = null;
         var _loc4_:PlayerPropertyChange = null;
         if(this._angry)
         {
            _loc1_ = this._angry.length;
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               _loc3_ = this._angry[_loc2_];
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
      
      private function pushOne(param1:uint, param2:int, param3:int) : void
      {
         var _loc4_:BaseActionForShowHurtValue = new BaseActionForShowHurtValue(param1,param2,null,null,param3);
         _loc4_.reacallFunction = this.onPrend;
         this._list.push(_loc4_);
      }
      
      protected function onEnd(param1:Event) : void
      {
         ++this._counter;
         param1.stopImmediatePropagation();
         (param1.target as EventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_END,this.onEnd);
         (param1.target as BaseActionForShowHurtValue).dispose();
         if(this._counter >= this._total)
         {
            this.dispatchCompleteEvent();
         }
      }
      
      protected function onPrend() : void
      {
         this.runNext();
      }
      
      private function runNext() : void
      {
         var _loc1_:BaseActionForShowHurtValue = null;
         if(this._list.length > 0)
         {
            _loc1_ = this._list[0];
            this._list.shift();
            _loc1_.addEventListener(EVENT_NAME.BASE_ACTION_END,this.onEnd);
            _loc1_.start();
            this._historyList.push(_loc1_);
         }
      }
      
      override public function dispose() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:uint = 0;
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         this._data = null;
         if(Boolean(this._list) && this._list.length > 0)
         {
            _loc1_ = this._list.length;
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               this._list[_loc2_].removeEventListener(EVENT_NAME.BASE_ACTION_END,this.onEnd);
               this._list[_loc2_].dispose();
               _loc2_++;
            }
            this._list.length = 0;
         }
         if(Boolean(this._historyList) && this._historyList.length > 0)
         {
            _loc3_ = this._historyList.length;
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               this._historyList[_loc4_].removeEventListener(EVENT_NAME.BASE_ACTION_END,this.onEnd);
               this._historyList[_loc4_].dispose();
               _loc4_++;
            }
            this._historyList.length = 0;
         }
      }
   }
}

