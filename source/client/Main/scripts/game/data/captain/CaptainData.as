package game.data.captain
{
   import flash.utils.Dictionary;
   import game.Environment;
   import game.data.BindableData;
   import game.net.NetConst;
   import mx.events.PropertyChangeEvent;
   import util.time.TimeManager;
   
   public class CaptainData extends BindableData
   {
      
      private var _uid:int;
      
      private var _sail_times:int;
      
      private var _sail_date:int;
      
      private var _cd_time:int;
      
      private var _fatigue:int;
      
      private var _gold_sail_times:int;
      
      private var _gold_sail_date:int;
      
      private var _question_ids:Dictionary;
      
      private var _785525487changed_question:Array;
      
      public var keyValues:Array;
      
      public function CaptainData()
      {
         super();
         this._question_ids = new Dictionary();
         this.keyValues = [];
      }
      
      public function get question_ids() : Dictionary
      {
         return this._question_ids;
      }
      
      public function set va_sail_info(param1:Object) : void
      {
         var _loc2_:String = null;
         this._question_ids = new Dictionary();
         this.keyValues = [];
         for(_loc2_ in param1.question_ids)
         {
            if(param1.question_ids[_loc2_])
            {
               this._question_ids[_loc2_] = param1.question_ids[_loc2_];
               this.keyValues.push(_loc2_);
            }
         }
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_CAPTAIN_GETUSERCAPTAININFO;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:* = undefined;
         for(_loc2_ in param1)
         {
            if(this.hasOwnProperty(_loc2_))
            {
               this[_loc2_] = param1[_loc2_];
            }
         }
      }
      
      public function get fatigue() : int
      {
         return this._fatigue;
      }
      
      private function set _1076518201fatigue(param1:int) : void
      {
         if(param1 > Environment.maxFatugie)
         {
            this._fatigue = Environment.maxFatugie;
         }
         else if(param1 < 0)
         {
            this._fatigue = 0;
         }
         else
         {
            this._fatigue = param1;
         }
      }
      
      public function get cd_time() : int
      {
         return this._cd_time;
      }
      
      private function set _622760939cd_time(param1:int) : void
      {
         var _loc2_:Date = TimeManager.setTimezoneOffset(param1 * 1000);
         this._cd_time = _loc2_.time / 1000;
      }
      
      public function get sail_times() : int
      {
         return this._sail_times;
      }
      
      private function set _2145865352sail_times(param1:int) : void
      {
         this._sail_times = param1;
      }
      
      public function get gold_sail_times() : int
      {
         return this._gold_sail_times;
      }
      
      private function set _2014612151gold_sail_times(param1:int) : void
      {
         this._gold_sail_times = param1;
      }
      
      override public function get bindalbeProperties() : Array
      {
         return super.bindalbeProperties.concat("changed_question","sail_times","cd_time","fatigue","gold_sail_times");
      }
      
      override public function getOpenSwitchEnums() : Array
      {
         return [6];
      }
      
      [Bindable(event="propertyChange")]
      public function get changed_question() : Array
      {
         return this._785525487changed_question;
      }
      
      public function set changed_question(param1:Array) : void
      {
         var _loc2_:Object = this._785525487changed_question;
         if(_loc2_ !== param1)
         {
            this._785525487changed_question = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"changed_question",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function set fatigue(param1:int) : void
      {
         var _loc2_:Object = this.fatigue;
         if(_loc2_ !== param1)
         {
            this._1076518201fatigue = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"fatigue",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function set cd_time(param1:int) : void
      {
         var _loc2_:Object = this.cd_time;
         if(_loc2_ !== param1)
         {
            this._622760939cd_time = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cd_time",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function set sail_times(param1:int) : void
      {
         var _loc2_:Object = this.sail_times;
         if(_loc2_ !== param1)
         {
            this._2145865352sail_times = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sail_times",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function set gold_sail_times(param1:int) : void
      {
         var _loc2_:Object = this.gold_sail_times;
         if(_loc2_ !== param1)
         {
            this._2014612151gold_sail_times = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"gold_sail_times",_loc2_,param1));
            }
         }
      }
   }
}

