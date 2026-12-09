package game.data.group
{
   import flash.events.Event;
   import game.data.BindableData;
   import game.net.NetConst;
   import mx.events.PropertyChangeEvent;
   import util.time.TimeManager;
   
   public class TrainingHeroGroupData extends BindableData
   {
      
      public var uid:int;
      
      private var _cd_time:int;
      
      private var _1453998480cd_status:String;
      
      private var _1831863614train_slots:int;
      
      public var rapid_times:int;
      
      public var addExp:Object;
      
      public var rapid_date:int;
      
      private var va_train_info:Object;
      
      private var _trainHeroList:Array;
      
      public var status:int;
      
      private var _641737810changeTrainHero:Array;
      
      public var cd_upgrade:int;
      
      public function TrainingHeroGroupData()
      {
         super();
         this._trainHeroList = [];
      }
      
      private function heroTrainOverHandler(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         this.changeTrainHero = [-1,param1.currentTarget];
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_TRAIN_GETUSER_TRAININFO;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         var _loc4_:Date = null;
         var _loc5_:TrainingHeroData = null;
         for(_loc2_ in param1)
         {
            if(_loc2_ == "cd_time")
            {
               _loc4_ = TimeManager.setTimezoneOffset(param1[_loc2_] * 1000);
               this[_loc2_] = _loc4_.time / 1000;
            }
            else
            {
               this[_loc2_] = param1[_loc2_];
            }
         }
         for(_loc3_ in this.va_train_info)
         {
            _loc5_ = new TrainingHeroData(this.va_train_info[_loc3_]);
            _loc5_.addEventListener("HeroTrainOver",this.heroTrainOverHandler);
            this.addTrainHero(_loc5_,false);
         }
      }
      
      public function get trainNum() : int
      {
         var _loc1_:int = int(this._trainHeroList.length);
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         while(_loc3_ < _loc1_)
         {
            if(!TrainingHeroData(this._trainHeroList[_loc3_]).isTrainOver())
            {
               _loc2_++;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function addTrainHero(param1:TrainingHeroData, param2:Boolean = true) : void
      {
         if(Boolean(this.addExp) && Boolean(this.addExp[param1.id]))
         {
            param1.heroData.exp += this.addExp[param1.id];
         }
         this._trainHeroList.push(param1);
         param2 && (this.changeTrainHero = [1,param1.id]);
      }
      
      public function removeTrainHero(param1:TrainingHeroData) : void
      {
         var _loc2_:int = this._trainHeroList.indexOf(param1);
         param1.delEvent();
         this._trainHeroList.splice(_loc2_,1);
         this.changeTrainHero = [-1,param1.id];
      }
      
      public function isFreeze() : Boolean
      {
         return this.cd_status == "B";
      }
      
      public function checkTimeOver() : void
      {
         var _loc1_:int = this.cd_time - TimeManager.getInstance().getTime() / 1000;
         if(_loc1_ <= 0)
         {
            this.cd_status = "F";
         }
      }
      
      public function get trainHeroList() : Array
      {
         return this._trainHeroList;
      }
      
      public function getTrainHeroByHeroID(param1:int) : TrainingHeroData
      {
         var _loc2_:uint = 0;
         while(_loc2_ < this._trainHeroList.length)
         {
            if(this._trainHeroList[_loc2_].id == param1)
            {
               return this._trainHeroList[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }
      
      public function updateTrainHero(param1:TrainingHeroData, param2:Number, param3:Number, param4:Number) : void
      {
         param1.train_last_time = param3;
         param1.train_end_time = param4;
         param1.train_mode = param2;
         this.changeTrainHero = [0,param1.id];
      }
      
      override public function get bindalbeProperties() : Array
      {
         return ["cd_time","cd_status","changeTrainHero","train_slots"];
      }
      
      override public function getOpenSwitchEnums() : Array
      {
         return [9];
      }
      
      [Bindable(event="propertyChange")]
      public function get cd_time() : int
      {
         return this._cd_time;
      }
      
      private function set _622760939cd_time(param1:int) : void
      {
         this._cd_time = param1;
      }
      
      [Bindable(event="propertyChange")]
      public function get cd_status() : String
      {
         return this._1453998480cd_status;
      }
      
      public function set cd_status(param1:String) : void
      {
         var _loc2_:Object = this._1453998480cd_status;
         if(_loc2_ !== param1)
         {
            this._1453998480cd_status = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cd_status",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get train_slots() : int
      {
         return this._1831863614train_slots;
      }
      
      public function set train_slots(param1:int) : void
      {
         var _loc2_:Object = this._1831863614train_slots;
         if(_loc2_ !== param1)
         {
            this._1831863614train_slots = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"train_slots",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get changeTrainHero() : Array
      {
         return this._641737810changeTrainHero;
      }
      
      public function set changeTrainHero(param1:Array) : void
      {
         var _loc2_:Object = this._641737810changeTrainHero;
         if(_loc2_ !== param1)
         {
            this._641737810changeTrainHero = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"changeTrainHero",_loc2_,param1));
            }
         }
      }
      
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
   }
}

