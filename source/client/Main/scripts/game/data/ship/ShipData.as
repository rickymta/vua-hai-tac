package game.data.ship
{
   import flash.utils.Dictionary;
   import game.data.BindableData;
   import game.data.MainData;
   import game.items.framework.interfaces.IShipEquipmentInterface;
   import game.items.framework.items.ItemFactory;
   import game.items.framework.items.ShipEquipment;
   import game.modules.ship.TemplateBoat;
   import game.net.NetConst;
   import game.rooms.RoomsLib;
   import game.rooms.framework.rooms.Room;
   import game.rooms.framework.rooms.RoomFactory;
   import mx.events.PropertyChangeEvent;
   
   public class ShipData extends BindableData
   {
      
      private var _uid:int;
      
      private var _boat_id:int;
      
      private var _boat_type:int;
      
      private var _cannon_item_id:int;
      
      private var _wallpiece_item_id:int;
      
      private var _figurehead_item_id:int;
      
      private var _sails_item_id:int;
      
      private var _armour_item_id:int;
      
      private var _cabin_id_lv:Object;
      
      private var _va_boat_info:Object;
      
      private var _list_info:Object;
      
      private var _all_design:Array;
      
      private var _now_design:Array;
      
      private var _now_skill:Array;
      
      private var _status:int;
      
      private var _item:Object;
      
      private var _lifeMax:uint;
      
      private var _lifeCurrent:int;
      
      private var _phyicAttackPoint:int;
      
      private var _phyicDefensePoint:int;
      
      private var _killChance:int;
      
      private var _hitRate:int;
      
      private var _dodge:int;
      
      private var _roomClassMap:Dictionary;
      
      private var _roomMap:Dictionary;
      
      private var _shipEquipments:Dictionary;
      
      private var _equipment:ShipEquipmentsList;
      
      private const PROPERTY_LIFE:int = 1;
      
      private const PROPERTY_ATTACK:int = 2;
      
      private const PROPERTY_DEFEND:int = 3;
      
      private const PROPERTY_KILL:int = 4;
      
      private const PROPERTY_DOGE:int = 5;
      
      private const PROPERTY_HIT:int = 6;
      
      private var _equipChangeFlag:Boolean;
      
      public function ShipData()
      {
         super();
         this._roomClassMap = new Dictionary();
         this._roomMap = new Dictionary();
         this._shipEquipments = new Dictionary();
         this._equipment = new ShipEquipmentsList();
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_SAILBOAT;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc3_:String = null;
         var _loc2_:Object = param1["boat"];
         for(_loc3_ in _loc2_)
         {
            this[_loc3_] = _loc2_[_loc3_];
         }
         this.item = param1.item;
         this.refreshPropertyValue();
      }
      
      public function getRefitBoatType() : int
      {
         return this._boat_type + 1;
      }
      
      public function refreshPropertyValue() : void
      {
         var _loc1_:int = MainData.getInstance().groupData.roleModle.level;
         var _loc2_:Number = Number(TemplateBoat.instance.getlifePLByID(this._boat_type));
         var _loc3_:Number = Number(TemplateBoat.instance.getboatBaseLifeByID(this._boat_type));
         var _loc4_:Number = this.getAllEquipAddtionValue(this.PROPERTY_LIFE);
         this._lifeMax = Math.floor(_loc3_ + _loc2_ * _loc1_) + _loc4_;
         var _loc5_:Number = Number(TemplateBoat.instance.getFTPLByID(this._boat_type));
         var _loc6_:Number = Number(TemplateBoat.instance.getbaseFTByID(this._boat_type));
         var _loc7_:Number = this.getAllEquipAddtionValue(this.PROPERTY_KILL);
         this._killChance = Math.floor(_loc6_ + _loc5_ * _loc1_) + _loc7_;
         var _loc8_:Number = Number(TemplateBoat.instance.getHRPLByID(this._boat_type));
         var _loc9_:Number = Number(TemplateBoat.instance.getbaseHRByID(this._boat_type));
         var _loc10_:Number = this.getAllEquipAddtionValue(this.PROPERTY_HIT);
         this._hitRate = Math.floor(_loc9_ + _loc8_ * _loc1_) + _loc10_;
         var _loc11_:Number = Number(TemplateBoat.instance.getDodPLByID(this._boat_type));
         var _loc12_:Number = Number(TemplateBoat.instance.getbaseDodByID(this._boat_type));
         var _loc13_:Number = this.getAllEquipAddtionValue(this.PROPERTY_DOGE);
         this._dodge = Math.floor(_loc12_ + _loc11_ * _loc1_) + _loc13_;
         var _loc14_:Number = Number(TemplateBoat.instance.getbasePhyAttByID(this._boat_type));
         var _loc15_:Number = Number(TemplateBoat.instance.getphyAttPLByID(this._boat_type));
         var _loc16_:Number = Number(TemplateBoat.instance.getphyAttRateByID(this._boat_type));
         var _loc17_:Number = Number(TemplateBoat.instance.getphyAttRatePLByID(this._boat_type));
         var _loc18_:Number = this.getAllEquipAddtionValue(this.PROPERTY_ATTACK);
         this._phyicAttackPoint = Math.floor((_loc14_ + _loc1_ * _loc15_ + _loc18_) * (1 + _loc16_ + _loc1_ * _loc17_));
         var _loc19_:Number = Number(TemplateBoat.instance.getbasePhyDefByID(this._boat_type));
         var _loc20_:Number = Number(TemplateBoat.instance.getphyDefPLByID(this._boat_type));
         var _loc21_:Number = Number(TemplateBoat.instance.getphyDefRateByID(this._boat_type));
         var _loc22_:Number = Number(TemplateBoat.instance.getphyDefRatePLByID(this._boat_type));
         var _loc23_:Number = this.getAllEquipAddtionValue(this.PROPERTY_DEFEND);
         this._phyicDefensePoint = Math.floor((_loc19_ + _loc1_ * _loc20_ + _loc23_) * (1 + _loc21_ + _loc1_ * _loc22_));
      }
      
      private function getAllEquipAddtionValue(param1:uint) : Number
      {
         var _loc3_:Array = null;
         var _loc4_:ShipEquipment = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:Number = 0;
         if(this._equipment.hasEquip)
         {
            _loc3_ = this.equipsList;
            _loc5_ = int(_loc3_.length);
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               _loc4_ = _loc3_[_loc6_];
               switch(param1)
               {
                  case this.PROPERTY_ATTACK:
                     _loc2_ += _loc4_.basePhyAtt;
                     break;
                  case this.PROPERTY_DEFEND:
                     _loc2_ += _loc4_.basePhyDef;
                     break;
                  case this.PROPERTY_DOGE:
                     _loc2_ += _loc4_.baseDod;
                     break;
                  case this.PROPERTY_HIT:
                     _loc2_ += _loc4_.baseHR;
                     break;
                  case this.PROPERTY_KILL:
                     _loc2_ += _loc4_.baseFT;
                     break;
                  case this.PROPERTY_LIFE:
                     _loc2_ += _loc4_.baseLife;
               }
               _loc6_++;
            }
         }
         return _loc2_;
      }
      
      public function getRoomByRoomClass(param1:int) : Room
      {
         if(this._roomClassMap[param1])
         {
            return this._roomClassMap[param1];
         }
         return null;
      }
      
      public function getRoomByRoomID(param1:int) : Room
      {
         if(this._roomMap[param1])
         {
            return this._roomMap[param1];
         }
         return null;
      }
      
      public function getSailors() : Array
      {
         var _loc2_:Room = null;
         var _loc1_:Array = [];
         for each(_loc2_ in this._roomMap)
         {
            if(_loc2_.templete.roomClass == RoomsLib.SAILOR_ROOM)
            {
               _loc1_.push(_loc2_);
            }
         }
         return _loc1_;
      }
      
      public function getAllRoom() : Dictionary
      {
         return this._roomMap;
      }
      
      public function getEquipAt(param1:int) : ShipEquipment
      {
         return this._equipment.getEquipmenAt(param1);
      }
      
      public function setEquipAt(param1:ShipEquipment, param2:int) : void
      {
         this._equipment.setEquipmentAt(param1,param2);
         this.equipmentChange = !this.equipmentChange;
         this.refreshPropertyValue();
      }
      
      public function getShipEquipByEquipID(param1:int) : ShipEquipment
      {
         return this._shipEquipments[param1];
      }
      
      public function get equipmentChange() : Boolean
      {
         return this._equipChangeFlag;
      }
      
      private function set _165216990equipmentChange(param1:Boolean) : void
      {
         this._equipChangeFlag = !this._equipChangeFlag;
      }
      
      public function get hasEquipment() : Boolean
      {
         if(this._equipment != null)
         {
            return this._equipment.hasEquip;
         }
         return false;
      }
      
      public function get equipsList() : Array
      {
         if(this._equipment != null)
         {
            return this._equipment.equipsList;
         }
         return [];
      }
      
      public function get lifeMax() : uint
      {
         return this._lifeMax;
      }
      
      public function get lifeCurrent() : int
      {
         return this._lifeCurrent;
      }
      
      public function get phyicAttackPoint() : int
      {
         return this._phyicAttackPoint;
      }
      
      public function get phyicDefensePoint() : int
      {
         return this._phyicDefensePoint;
      }
      
      public function get killChance() : int
      {
         return this._killChance;
      }
      
      public function get hitRate() : int
      {
         return this._hitRate;
      }
      
      public function get dodge() : int
      {
         return this._dodge;
      }
      
      public function get boadName() : String
      {
         return TemplateBoat.instance.getboatNameByID(this._boat_type);
      }
      
      public function get taskID() : String
      {
         return TemplateBoat.instance.taskID(this._boat_type);
      }
      
      private function set va_boat_info(param1:Object) : void
      {
         var _loc2_:String = null;
         for(_loc2_ in param1)
         {
            this[_loc2_] = param1[_loc2_];
         }
      }
      
      private function set cabin_id_lv(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:Object = null;
         for(_loc2_ in param1)
         {
            _loc3_ = param1[_loc2_];
            _loc3_.id = _loc2_;
            this.addRoom(_loc3_);
         }
      }
      
      public function addRoom(param1:Object) : void
      {
         var _loc2_:Room = RoomFactory.creatRoom(param1);
         if(!_loc2_)
         {
            return;
         }
         this._roomClassMap[_loc2_.templete.roomClass] = _loc2_;
         this._roomMap[_loc2_.id] = _loc2_;
      }
      
      public function set item(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:ShipEquipment = null;
         var _loc4_:IShipEquipmentInterface = null;
         this._item = param1;
         for(_loc2_ in this._item)
         {
            if(Boolean(this._item[_loc2_]) && Boolean(this._item[_loc2_].hasOwnProperty("item_template_id")) && Boolean(this._item[_loc2_].hasOwnProperty("item_id")))
            {
               _loc3_ = ItemFactory.creatItem(this._item[_loc2_],true) as ShipEquipment;
               if(_loc3_ != null)
               {
                  _loc4_ = _loc3_.template as IShipEquipmentInterface;
                  if(_loc4_)
                  {
                     this._equipment.setEquipmentAt(_loc3_,_loc4_.type);
                     this.equipmentChange = !this.equipmentChange;
                  }
               }
            }
         }
      }
      
      public function get list_info() : Object
      {
         return this._list_info;
      }
      
      public function set list_info(param1:Object) : void
      {
         this._list_info = param1;
      }
      
      public function get wallpiece_item_id() : int
      {
         return this._wallpiece_item_id;
      }
      
      public function set wallpiece_item_id(param1:int) : void
      {
         this._wallpiece_item_id = param1;
      }
      
      public function set status(param1:int) : void
      {
         this._status = param1;
      }
      
      public function get all_design() : Array
      {
         return this._all_design;
      }
      
      public function set all_design(param1:Array) : void
      {
         this._all_design = param1;
      }
      
      public function get now_skill() : Array
      {
         return this._now_skill;
      }
      
      public function set now_skill(param1:Array) : void
      {
         this._now_skill = param1;
      }
      
      public function get now_design() : Array
      {
         return this._now_design;
      }
      
      public function set now_design(param1:Array) : void
      {
         this._now_design = param1;
      }
      
      public function get item() : Object
      {
         return this._item;
      }
      
      public function get uid() : int
      {
         return this._uid;
      }
      
      public function set uid(param1:int) : void
      {
         this._uid = param1;
      }
      
      public function get boat_id() : int
      {
         return this._boat_id;
      }
      
      public function set boat_id(param1:int) : void
      {
         this._boat_id = param1;
      }
      
      public function get boat_type() : int
      {
         return this._boat_type;
      }
      
      public function set boat_type(param1:int) : void
      {
         this._boat_type = param1;
      }
      
      public function get cannon_item_id() : int
      {
         return this._cannon_item_id;
      }
      
      public function set cannon_item_id(param1:int) : void
      {
         this._cannon_item_id = param1;
      }
      
      public function get figurehead_item_id() : int
      {
         return this._figurehead_item_id;
      }
      
      public function set figurehead_item_id(param1:int) : void
      {
         this._figurehead_item_id = param1;
      }
      
      public function get sails_item_id() : int
      {
         return this._sails_item_id;
      }
      
      public function set sails_item_id(param1:int) : void
      {
         this._sails_item_id = param1;
      }
      
      public function get armour_item_id() : int
      {
         return this._armour_item_id;
      }
      
      public function set armour_item_id(param1:int) : void
      {
         this._armour_item_id = param1;
      }
      
      override public function getOpenSwitchEnums() : Array
      {
         return [6];
      }
      
      [Bindable(event="propertyChange")]
      public function set equipmentChange(param1:Boolean) : void
      {
         var _loc2_:Object = this.equipmentChange;
         if(_loc2_ !== param1)
         {
            this._165216990equipmentChange = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"equipmentChange",_loc2_,param1));
            }
         }
      }
   }
}

