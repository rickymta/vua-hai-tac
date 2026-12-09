package game.data.pet
{
   import game.data.BindableData;
   import game.net.NetConst;
   import mx.events.PropertyChangeEvent;
   import util.time.TimeManager;
   
   public class PetGroupData extends BindableData
   {
      
      private var _uid:int;
      
      private var _cd_time:int;
      
      private var _cd_status:String;
      
      private var _pet_slots:int;
      
      private var _train_slots:int;
      
      private var _cur_pet:int;
      
      private var _va_pet_info:Object;
      
      private var _petList:Array;
      
      private var _rapid_times:int;
      
      private var _status:int;
      
      private var _warehouse_slots:int;
      
      private var _cur_show_pet:int;
      
      private var _is_show_pet:int;
      
      private var _rapid_date:int;
      
      private var _curPet:PetData;
      
      private var _1335479020delPet:PetData;
      
      public function PetGroupData()
      {
         super();
         this._petList = [];
      }
      
      public function set uid(param1:int) : void
      {
         this._uid = param1;
      }
      
      public function get rapid_date() : int
      {
         return this._rapid_date;
      }
      
      public function set rapid_date(param1:int) : void
      {
         this._rapid_date = param1;
      }
      
      public function set va_pet_info(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:PetData = null;
         for(_loc2_ in param1)
         {
            _loc3_ = PetManager.instance.getPetDataByTempID(param1[_loc2_].tid);
            _loc3_.setData(param1[_loc2_]);
            this.addPet(_loc3_);
         }
      }
      
      public function get petList() : Array
      {
         return this._petList;
      }
      
      public function set petList(param1:Array) : void
      {
         this._petList = param1;
      }
      
      public function getTakePetList() : Array
      {
         return this._petList.filter(this.filterPetFun);
      }
      
      private function filterPetFun(param1:PetData, param2:int, param3:Array) : Boolean
      {
         return !param1.in_warehouse;
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_PET_GETUSERPETINFO;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:Date = null;
         for(_loc2_ in param1)
         {
            if(_loc2_ == "cd_time")
            {
               _loc3_ = TimeManager.setTimezoneOffset(param1[_loc2_] * 1000);
               this[_loc2_] = _loc3_.time / 1000;
            }
            else
            {
               this[_loc2_] = param1[_loc2_];
            }
         }
         this._curPet = this.getPetDataByPetID(this._cur_pet.toString());
      }
      
      public function get cur_show_pet() : int
      {
         return this._cur_show_pet;
      }
      
      public function set cur_show_pet(param1:int) : void
      {
         this._cur_show_pet = param1;
      }
      
      public function get is_show_pet() : int
      {
         return this._is_show_pet;
      }
      
      public function set is_show_pet(param1:int) : void
      {
         this._is_show_pet = param1;
      }
      
      override public function get bindalbeProperties() : Array
      {
         return super.bindalbeProperties.concat("cd_time","delPet");
      }
      
      public function addPet(param1:PetData) : void
      {
         if(!this.checkHasPet(int(param1.id)))
         {
            this.petList.push(param1);
         }
      }
      
      public function checkHasPet(param1:int) : Boolean
      {
         var _loc2_:int = int(this.petList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this.petList[_loc3_].id == param1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function removePet(param1:PetData) : void
      {
         this.petList.splice(this.petList.indexOf(param1),1);
         this.delPet = param1;
      }
      
      public function getPetDataByPetID(param1:String) : PetData
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.petList.length)
         {
            if(this.petList[_loc2_].id == param1)
            {
               break;
            }
            _loc2_++;
         }
         return this.petList[_loc2_];
      }
      
      public function getTrainingPetsData() : Array
      {
         var _loc1_:Array = new Array();
         var _loc2_:int = 0;
         while(_loc2_ < this.petList.length)
         {
            if(PetData(this.petList[_loc2_]))
            {
               if(PetData(this.petList[_loc2_]).train_start_time != 0)
               {
                  _loc1_.push(this.petList[_loc2_]);
               }
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function getTrainingPetNum() : int
      {
         return this.getTrainingPetsData().length;
      }
      
      public function get cd_time() : int
      {
         return this._cd_time;
      }
      
      private function set _622760939cd_time(param1:int) : void
      {
         this._cd_time = param1;
      }
      
      public function get cd_status() : String
      {
         return this._cd_status;
      }
      
      public function isFreeze() : Boolean
      {
         return this.cd_status == "B";
      }
      
      public function set cd_status(param1:String) : void
      {
         this._cd_status = param1;
      }
      
      public function get pet_slots() : int
      {
         return this._pet_slots;
      }
      
      public function set pet_slots(param1:int) : void
      {
         this._pet_slots = param1;
      }
      
      public function get train_slots() : int
      {
         return this._train_slots;
      }
      
      public function set train_slots(param1:int) : void
      {
         this._train_slots = param1;
      }
      
      public function get cur_pet() : int
      {
         return this._cur_pet;
      }
      
      public function set cur_pet(param1:int) : void
      {
         this._cur_pet = param1;
         this._curPet = this.getPetDataByPetID(param1.toString());
      }
      
      public function get rapid_times() : int
      {
         return this._rapid_times;
      }
      
      public function set rapid_times(param1:int) : void
      {
         this._rapid_times = param1;
      }
      
      override public function getOpenSwitchEnums() : Array
      {
         return [16];
      }
      
      public function set status(param1:int) : void
      {
         this._status = param1;
      }
      
      public function get warehouse_slots() : int
      {
         return this._warehouse_slots;
      }
      
      public function set warehouse_slots(param1:int) : void
      {
         this._warehouse_slots = param1;
      }
      
      public function get curPet() : PetData
      {
         return this._curPet;
      }
      
      [Bindable(event="propertyChange")]
      public function get delPet() : PetData
      {
         return this._1335479020delPet;
      }
      
      public function set delPet(param1:PetData) : void
      {
         var _loc2_:Object = this._1335479020delPet;
         if(_loc2_ !== param1)
         {
            this._1335479020delPet = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"delPet",_loc2_,param1));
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
   }
}

