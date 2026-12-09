package game.data.pet
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.Environment;
   import game.data.MainData;
   import game.data.tech.AffixType;
   import game.manager.XmlManager;
   import game.rooms.RoomManager;
   import game.rooms.RoomsLib;
   import game.rooms.framework.rooms.PetRoom;
   import game.rooms.framework.rooms.Room;
   import game.rooms.framework.templates.Template_PetRoom;
   import game.xmlParsers.upgrade.UpgradeManager;
   import util.time.TimeManager;
   
   public class PetData extends EventDispatcher
   {
      
      public static const Q_POW:int = 1;
      
      public static const Q_SEN:int = 2;
      
      public static const Q_INT:int = 3;
      
      public static const Q_PHY:int = 4;
      
      private var _baseData:XML;
      
      private var _id:String;
      
      private var _isfollow:Boolean;
      
      private var _lv:int;
      
      private var _exp:int;
      
      private var _train_start_time:int;
      
      private var _know_points:int;
      
      private var _skillList:Array = [];
      
      private var _nature_skill:PetSkillData;
      
      private var _grow_up_exp:int;
      
      private var _grow_up_lv:int;
      
      private var _talent_lv:int;
      
      private var _talent_lose_times:int;
      
      private var _in_warehouse:Boolean;
      
      private var timer:Timer;
      
      public var pow_cur:int;
      
      public var pow_add:int;
      
      public var sen_cur:int;
      
      public var sen_add:int;
      
      public var int_cur:int;
      
      public var int_add:int;
      
      public var phy_cur:int;
      
      public var phy_add:int;
      
      public var transfer_times:int;
      
      public var be_transfer_times:int;
      
      private var skillUP:XML;
      
      private var _lock:int;
      
      public function PetData(param1:XML)
      {
         super();
         this._skillList = [];
         this.timer = new Timer(1000);
         this.timer.addEventListener(TimerEvent.TIMER,this.timerChange_Handler);
         this._baseData = param1;
         this.train_start_time = this._train_start_time;
         this.know_points = this.base_comprehend;
         this.skillUP = XmlManager.pet_skill_up[this.petModel];
      }
      
      public function updateBaseData(param1:XML) : void
      {
         var _loc5_:int = 0;
         var _loc2_:Array = this.canLearnSkills;
         this._baseData = param1;
         var _loc3_:int = int(this._skillList.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _loc2_.indexOf(PetSkillData(this._skillList[_loc4_]).id.toString());
            if(_loc5_ != -1)
            {
               PetSkillData(this._skillList[_loc4_]).setInfo(PetSkillManager.instance.getPetSkillByID(this.canLearnSkills[_loc5_]));
            }
            _loc4_++;
         }
      }
      
      private function timerChange_Handler(param1:TimerEvent) : void
      {
         var _loc4_:PetRoom = null;
         if(this._lv == MainData.getInstance().groupData.roleModle.level)
         {
            return;
         }
         var _loc2_:int = int(TimeManager.getInstance().getTime() / 1000) - this._train_start_time;
         var _loc3_:int = Environment.PET_TRAIN_GAP;
         if(_loc2_ % _loc3_ == 0 && _loc2_ != 0)
         {
            _loc4_ = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.PET_ROOM) as PetRoom;
            this.exp += Template_PetRoom(_loc4_.templete).exp_param * _loc4_.level;
         }
      }
      
      public function setData(param1:Object) : void
      {
         var key:String = null;
         var data:Object = param1;
         this.lv = data.lv;
         for(key in data)
         {
            try
            {
               this[key] = data[key];
            }
            catch(e:Error)
            {
               trace("该节点不存在");
            }
         }
         if(Boolean(data.tid) && this.tid != data.tid)
         {
            this.updateBaseData(PetManager.instance.getPetBaseData(data.tid));
         }
         if(!data.talent_lv)
         {
            this.talent_lv = 1;
         }
      }
      
      public function get beHeritageNum() : int
      {
         var _loc1_:Room = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.PET_ROOM);
         return Template_PetRoom(_loc1_.templete).transfer_times - this.be_transfer_times;
      }
      
      public function get heritageNum() : int
      {
         var _loc1_:Room = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.PET_ROOM);
         return Template_PetRoom(_loc1_.templete).be_transfer_times - this.transfer_times;
      }
      
      public function get skillList() : Array
      {
         return this._skillList;
      }
      
      public function getSkillDataBySKillID(param1:int) : PetSkillData
      {
         var _loc2_:int = 0;
         while(_loc2_ < this._skillList.length)
         {
            if(PetSkillData(this._skillList[_loc2_]).id == param1)
            {
               break;
            }
            _loc2_++;
         }
         return PetSkillData(this._skillList[_loc2_]);
      }
      
      public function getNatural_skill() : PetSkillData
      {
         return this._nature_skill;
      }
      
      public function set skill_info(param1:Object) : void
      {
         var _loc2_:String = null;
         while(this.skillList.length)
         {
            this._skillList.pop();
         }
         for(_loc2_ in param1)
         {
            this._skillList.push(new PetSkillData(param1[_loc2_]));
         }
      }
      
      public function set qualifications(param1:Object) : void
      {
         this.pow_cur = param1.pow.cur;
         this.pow_add = param1.pow.add;
         this.sen_cur = param1.sen.cur;
         this.sen_add = param1.sen.add;
         this.int_cur = param1.int.cur;
         this.int_add = param1.int.add;
         this.phy_cur = param1.phy.cur;
         this.phy_add = param1.phy.add;
      }
      
      public function addSkill(param1:PetSkillData) : void
      {
         this._skillList.push(param1);
      }
      
      public function getLockSkillNum() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         while(_loc2_ < this._skillList.length)
         {
            if(PetSkillData(this._skillList[_loc2_]).lock == 1)
            {
               _loc1_++;
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function lockSkill(param1:int) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this._skillList.length)
         {
            if(PetSkillData(this._skillList[_loc2_]).id == param1)
            {
               PetSkillData(this._skillList[_loc2_]).lock = 1;
               break;
            }
            _loc2_++;
         }
      }
      
      public function unlockSkill(param1:int) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this._skillList.length)
         {
            if(PetSkillData(this._skillList[_loc2_]).id == param1)
            {
               PetSkillData(this._skillList[_loc2_]).lock = 0;
               break;
            }
            _loc2_++;
         }
      }
      
      public function getPetAddValueByPropertyID(param1:int) : Number
      {
         var _loc6_:PetSkillData = null;
         var _loc2_:int = int(this._skillList.length);
         var _loc3_:Number = 0;
         var _loc4_:uint = 0;
         while(_loc4_ < _loc2_)
         {
            _loc6_ = this._skillList[_loc4_];
            if(_loc6_.lv != 0)
            {
               _loc3_ += _loc6_.getPropertyValueByID(param1) * _loc6_.lv;
            }
            _loc4_++;
         }
         var _loc5_:PetSkillData = this._nature_skill;
         if(_loc5_)
         {
            _loc3_ += _loc5_.getPropertyValueByID(param1);
         }
         return _loc3_;
      }
      
      public function rebornPet(param1:int = 0) : void
      {
         while(this._skillList.length > 0)
         {
            this._skillList.pop();
         }
         this._exp = 0;
         this._lv = 1;
         this._skillList = this._skillList.concat(this.getInitSkill());
         this._know_points = this.base_comprehend + param1;
      }
      
      public function getInitSkill() : Array
      {
         var _loc1_:Array = [];
         var _loc2_:uint = 0;
         while(_loc2_ < this.initSkillSlot)
         {
            if(Boolean(this.initSkills[_loc2_]) && this.initSkills[_loc2_] > 0)
            {
               _loc1_.push(new PetSkillData({
                  "id":this.initSkills[_loc2_],
                  "lv":this.initSkillLv[_loc2_],
                  "lock":0
               }));
            }
            else
            {
               _loc1_.push(new PetSkillData({
                  "id":0,
                  "lv":0,
                  "lock":0
               }));
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function resetPet(param1:int) : void
      {
         this.know_points = param1;
         var _loc2_:Array = [];
         var _loc3_:uint = 0;
         while(_loc3_ < this.skillList.length)
         {
            if(this.skillList[_loc3_])
            {
               if(PetSkillData(this.skillList[_loc3_]).lock)
               {
                  _loc2_.push(this.skillList[_loc3_]);
               }
            }
            _loc3_++;
         }
         this._skillList = _loc2_.concat(this.getInitSkill());
      }
      
      public function get know_points() : int
      {
         return this._know_points;
      }
      
      public function set know_points(param1:int) : void
      {
         this._know_points = param1;
      }
      
      public function get train_start_time() : int
      {
         return this._train_start_time;
      }
      
      public function set train_start_time(param1:int) : void
      {
         var _loc2_:Date = null;
         if(param1 != 0)
         {
            _loc2_ = TimeManager.setTimezoneOffset(param1 * 1000);
            this._train_start_time = _loc2_.time / 1000;
         }
         else
         {
            this._train_start_time = 0;
         }
         if(param1 != 0)
         {
            this.timer.start();
         }
         else
         {
            this.timer.stop();
            this.timer.reset();
         }
      }
      
      public function get exp() : int
      {
         return this._exp;
      }
      
      public function set exp(param1:int) : void
      {
         var _loc4_:int = 0;
         if(this._exp == param1)
         {
            return;
         }
         this._exp = param1;
         var _loc2_:Room = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.PET_ROOM);
         if(!_loc2_ || this._lv == 0)
         {
            return;
         }
         var _loc3_:int = int(this._baseData.@expUpgradeID);
         while(true)
         {
            _loc4_ = UpgradeManager.instance.getNeedExpBylevel(_loc3_,this._lv + 1);
            if(this.lv == MainData.getInstance().groupData.roleModle.level)
            {
               this._exp = 0;
               this.lv = MainData.getInstance().groupData.roleModle.level;
               break;
            }
            if(_loc4_ > this._exp)
            {
               break;
            }
            this._lv += 1;
            this._exp -= _loc4_;
            this._know_points += this.lv % Template_PetRoom(_loc2_.templete).LvperKnowPoints == 0 ? this.grow_comprehend : 0;
         }
         MainData.getInstance().petGroupData.dispatchEvent(new DataEvent(Event.CHANGE,false,false,this.id.toString()));
      }
      
      public function get lv() : int
      {
         return this._lv;
      }
      
      public function set lv(param1:int) : void
      {
         this._lv = param1;
      }
      
      public function get id() : String
      {
         return this._id;
      }
      
      public function set id(param1:String) : void
      {
         this._id = param1;
      }
      
      public function get isfollow() : Boolean
      {
         return this._isfollow;
      }
      
      public function set isfollow(param1:Boolean) : void
      {
         this._isfollow = param1;
      }
      
      public function canHeritage() : Boolean
      {
         return this.grow_up_lv > 0;
      }
      
      public function getAfterHeritageAllValue(param1:int, param2:int) : int
      {
         if(param1 <= param2)
         {
            return param2;
         }
         var _loc3_:Number = Template_PetRoom(RoomManager.instance.getRoomTemplate(RoomsLib.PET_ROOM)).heritage_qualityRate / 10000;
         var _loc4_:Number = 0;
         var _loc5_:Number = 0;
         var _loc6_:Number = 0;
         var _loc7_:Number = 0;
         if(param1 < this.pet_quality_upValue * 5)
         {
            _loc4_ = param1;
         }
         else if(param1 < this.pet_quality_upValue * 10)
         {
            _loc4_ = this.pet_quality_upValue * 5 + (param1 - this.pet_quality_upValue * 5) * 2;
         }
         else if(param1 < this.pet_quality_upValue * 15)
         {
            _loc4_ = this.pet_quality_upValue * 15 + (param1 - this.pet_quality_upValue * 10) * 3;
         }
         else if(param1 < this.pet_quality_upValue * 20)
         {
            _loc4_ = this.pet_quality_upValue * 30 + (param1 - this.pet_quality_upValue * 15) * 4;
         }
         else
         {
            _loc4_ = this.pet_quality_upValue * 50 + (param1 - this.pet_quality_upValue * 20) * 5;
         }
         _loc4_ *= _loc3_;
         if(param2 < this.pet_quality_upValue * 5)
         {
            _loc5_ = param2;
         }
         else if(param2 < this.pet_quality_upValue * 10)
         {
            _loc5_ = this.pet_quality_upValue * 5 + (param2 - this.pet_quality_upValue * 5) * 2;
         }
         else if(param2 < this.pet_quality_upValue * 15)
         {
            _loc5_ = this.pet_quality_upValue * 15 + (param2 - this.pet_quality_upValue * 10) * 3;
         }
         else if(param2 < this.pet_quality_upValue * 20)
         {
            _loc5_ = this.pet_quality_upValue * 30 + (param2 - this.pet_quality_upValue * 15) * 4;
         }
         else
         {
            _loc5_ = this.pet_quality_upValue * 50 + (param2 - this.pet_quality_upValue * 20) * 5;
         }
         _loc6_ = _loc4_ + _loc5_;
         if(_loc6_ < this.pet_quality_upValue * 5)
         {
            _loc7_ = _loc6_;
         }
         else if(_loc6_ < this.pet_quality_upValue * 15)
         {
            _loc7_ = this.pet_quality_upValue * 5 + (_loc6_ - this.pet_quality_upValue * 5) / 2;
         }
         else if(_loc6_ < this.pet_quality_upValue * 30)
         {
            _loc7_ = this.pet_quality_upValue * 10 + (_loc6_ - this.pet_quality_upValue * 15) / 3;
         }
         else if(_loc6_ < this.pet_quality_upValue * 50)
         {
            _loc7_ = this.pet_quality_upValue * 15 + (_loc6_ - this.pet_quality_upValue * 30) / 4;
         }
         else
         {
            _loc7_ = this.pet_quality_upValue * 20 + (_loc6_ - this.pet_quality_upValue * 50) / 5;
         }
         if(param1 > Math.floor(_loc7_))
         {
            return Math.floor(_loc7_);
         }
         return param1;
      }
      
      public function getAfterHighHeritageAllValue(param1:int, param2:int) : int
      {
         if(param1 <= param2)
         {
            return param2;
         }
         var _loc3_:Number = 1;
         var _loc4_:Number = 0;
         var _loc5_:Number = 0;
         var _loc6_:Number = 0;
         var _loc7_:Number = 0;
         if(param1 < this.pet_quality_upValue * 5)
         {
            _loc4_ = param1;
         }
         else if(param1 < this.pet_quality_upValue * 10)
         {
            _loc4_ = this.pet_quality_upValue * 5 + (param1 - this.pet_quality_upValue * 5) * 2;
         }
         else if(param1 < this.pet_quality_upValue * 15)
         {
            _loc4_ = this.pet_quality_upValue * 15 + (param1 - this.pet_quality_upValue * 10) * 3;
         }
         else if(param1 < this.pet_quality_upValue * 20)
         {
            _loc4_ = this.pet_quality_upValue * 30 + (param1 - this.pet_quality_upValue * 15) * 4;
         }
         else
         {
            _loc4_ = this.pet_quality_upValue * 50 + (param1 - this.pet_quality_upValue * 20) * 5;
         }
         _loc4_ *= _loc3_;
         if(param2 < this.pet_quality_upValue * 5)
         {
            _loc5_ = param2;
         }
         else if(param2 < this.pet_quality_upValue * 10)
         {
            _loc5_ = this.pet_quality_upValue * 5 + (param2 - this.pet_quality_upValue * 5) * 2;
         }
         else if(param2 < this.pet_quality_upValue * 15)
         {
            _loc5_ = this.pet_quality_upValue * 15 + (param2 - this.pet_quality_upValue * 10) * 3;
         }
         else if(param2 < this.pet_quality_upValue * 20)
         {
            _loc5_ = this.pet_quality_upValue * 30 + (param2 - this.pet_quality_upValue * 15) * 4;
         }
         else
         {
            _loc5_ = this.pet_quality_upValue * 50 + (param2 - this.pet_quality_upValue * 20) * 5;
         }
         _loc6_ = _loc4_ + _loc5_;
         if(_loc6_ < this.pet_quality_upValue * 5)
         {
            _loc7_ = _loc6_;
         }
         else if(_loc6_ < this.pet_quality_upValue * 15)
         {
            _loc7_ = this.pet_quality_upValue * 5 + (_loc6_ - this.pet_quality_upValue * 5) / 2;
         }
         else if(_loc6_ < this.pet_quality_upValue * 30)
         {
            _loc7_ = this.pet_quality_upValue * 10 + (_loc6_ - this.pet_quality_upValue * 15) / 3;
         }
         else if(_loc6_ < this.pet_quality_upValue * 50)
         {
            _loc7_ = this.pet_quality_upValue * 15 + (_loc6_ - this.pet_quality_upValue * 30) / 4;
         }
         else
         {
            _loc7_ = this.pet_quality_upValue * 20 + (_loc6_ - this.pet_quality_upValue * 50) / 5;
         }
         if(param1 > Math.floor(_loc7_))
         {
            return Math.floor(_loc7_);
         }
         return param1;
      }
      
      public function getHeritageExpAndLv(param1:Number) : Array
      {
         var _loc8_:int = 0;
         var _loc2_:Number = Template_PetRoom(RoomManager.instance.getRoomTemplate(RoomsLib.PET_ROOM)).heritage_expRate / 10000;
         var _loc3_:Number = Math.floor(param1 * _loc2_);
         var _loc4_:Number = this._exp + _loc3_;
         var _loc5_:int = this._lv;
         var _loc6_:Room = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.PET_ROOM);
         var _loc7_:int = int(this._baseData.@expUpgradeID);
         while(true)
         {
            _loc8_ = UpgradeManager.instance.getNeedExpBylevel(_loc7_,_loc5_ + 1);
            if(_loc5_ == MainData.getInstance().groupData.roleModle.level)
            {
               _loc3_ = this._exp + _loc3_ - _loc4_;
               break;
            }
            if(_loc8_ > _loc4_)
            {
               _loc4_ = 0;
               break;
            }
            _loc5_ += 1;
            _loc4_ -= _loc8_;
         }
         return [_loc3_,_loc5_ - this._lv,_loc4_];
      }
      
      public function getHighHeritageExpAndLv(param1:Number) : Array
      {
         var _loc8_:int = 0;
         var _loc2_:Number = 1;
         var _loc3_:Number = Math.floor(param1 * _loc2_);
         var _loc4_:Number = _loc3_;
         var _loc5_:int = 1;
         var _loc6_:Room = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.PET_ROOM);
         var _loc7_:int = int(this._baseData.@expUpgradeID);
         while(true)
         {
            _loc8_ = UpgradeManager.instance.getNeedExpBylevel(_loc7_,_loc5_ + 1);
            if(_loc5_ == MainData.getInstance().groupData.roleModle.level)
            {
               _loc3_ = this._exp + _loc3_ - _loc4_;
               break;
            }
            if(_loc8_ > _loc4_)
            {
               _loc4_ = 0;
               break;
            }
            _loc5_ += 1;
            _loc4_ -= _loc8_;
         }
         return [_loc3_ - this.getAllExp(),_loc5_ - this._lv,_loc4_];
      }
      
      public function getHeritageGrowExpAndGrowLv(param1:int, param2:int) : Array
      {
         var rate:Number;
         var addExp:int;
         var heri_grow_exp:int;
         var heri_grow_lv:int;
         var growExpList:XMLList;
         var petGrowID:int;
         var xml:XML = null;
         var needValue:int = 0;
         var value:int = param1;
         var lv:int = param2;
         var curAllGrowExp:int = this.getAllGrowExp();
         if(value <= curAllGrowExp)
         {
            return [0,0];
         }
         rate = Template_PetRoom(RoomManager.instance.getRoomTemplate(RoomsLib.PET_ROOM)).heritage_growExpRate / 10000;
         addExp = Math.floor(value * rate);
         if(curAllGrowExp + addExp > value)
         {
            addExp = value - curAllGrowExp;
         }
         heri_grow_exp = this._grow_up_exp + addExp;
         heri_grow_lv = this._grow_up_lv;
         growExpList = XmlManager.getXml("pet_growup").children();
         petGrowID = this.petUpID;
         while(true)
         {
            xml = growExpList.(@id == petGrowID)[0];
            needValue = int(xml.@upNeedValue);
            if(!xml || heri_grow_exp < needValue)
            {
               break;
            }
            if(xml.@upNeedLv > lv)
            {
               break;
            }
            heri_grow_lv += 1;
            heri_grow_exp -= needValue;
            petGrowID = int(xml.@upedPetID);
         }
         return [addExp,heri_grow_lv - this._grow_up_lv];
      }
      
      public function getHighHeritageGrowExpAndGrowLv(param1:int, param2:int) : Array
      {
         var rate:Number;
         var addExp:int;
         var heri_grow_exp:int;
         var heri_grow_lv:int;
         var growExpList:XMLList;
         var petGrowID:int;
         var xml:XML = null;
         var needValue:int = 0;
         var value:int = param1;
         var lv:int = param2;
         var curAllGrowExp:int = this.getAllGrowExp();
         if(value <= curAllGrowExp)
         {
            return [0,0];
         }
         rate = 1;
         addExp = Math.floor(value * rate);
         if(curAllGrowExp + addExp > value)
         {
            addExp = value - curAllGrowExp;
         }
         heri_grow_exp = this._grow_up_exp + addExp;
         heri_grow_lv = this._grow_up_lv;
         growExpList = XmlManager.getXml("pet_growup").children();
         petGrowID = this.petUpID;
         while(true)
         {
            xml = growExpList.(@id == petGrowID)[0];
            needValue = int(xml.@upNeedValue);
            if(!xml || heri_grow_exp < needValue)
            {
               break;
            }
            if(xml.@upNeedLv > lv)
            {
               break;
            }
            heri_grow_lv += 1;
            heri_grow_exp -= needValue;
            petGrowID = int(xml.@upedPetID);
         }
         return [addExp,heri_grow_lv - this._grow_up_lv];
      }
      
      public function getAllExp() : Number
      {
         var _loc5_:int = 0;
         var _loc1_:Room = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.PET_ROOM);
         if(!_loc1_ || this._lv == 0)
         {
            return this._exp;
         }
         var _loc2_:int = int(this._baseData.@expUpgradeID);
         var _loc3_:Number = this._exp;
         var _loc4_:* = this._lv;
         while(_loc4_ > 0)
         {
            _loc5_ = UpgradeManager.instance.getNeedExpBylevel(_loc2_,_loc4_);
            _loc3_ += _loc5_;
            _loc4_--;
         }
         return _loc3_;
      }
      
      public function getAllPetExp() : Number
      {
         var _loc5_:int = 0;
         var _loc1_:Room = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.PET_ROOM);
         if(!_loc1_ || this._lv == 0)
         {
            return this._exp;
         }
         var _loc2_:int = int(this._baseData.@expUpgradeID);
         var _loc3_:Number = this._exp;
         var _loc4_:* = this._lv;
         while(_loc4_ > 0)
         {
            _loc5_ = UpgradeManager.instance.getNeedExpBylevel(_loc2_,_loc4_);
            _loc3_ += _loc5_;
            _loc4_--;
         }
         return _loc3_;
      }
      
      public function getUpgradePetExp() : Number
      {
         var _loc5_:int = 0;
         var _loc1_:Room = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.PET_ROOM);
         if(!_loc1_ || this._lv == 0)
         {
            return this._exp;
         }
         var _loc2_:int = int(this._baseData.@expUpgradeID);
         var _loc3_:Number = 0;
         var _loc4_:* = this.levelMax;
         while(_loc4_ > 0)
         {
            _loc5_ = UpgradeManager.instance.getNeedExpBylevel(_loc2_,_loc4_);
            _loc3_ += _loc5_;
            _loc4_--;
         }
         return _loc3_;
      }
      
      public function getAllGrowExp() : int
      {
         var growExpList:XMLList = XmlManager.getXml("pet_growup").children();
         return int(growExpList.(@id == petUpID).@grow_allExp) + this._grow_up_exp;
      }
      
      public function getCostItemID() : int
      {
         return Template_PetRoom(RoomManager.instance.getRoomTemplate(RoomsLib.PET_ROOM)).costItems_heritage.split("|")[0];
      }
      
      public function getCostItemNum() : int
      {
         return Template_PetRoom(RoomManager.instance.getRoomTemplate(RoomsLib.PET_ROOM)).costItems_heritage.split("|")[1];
      }
      
      public function getCostGold() : int
      {
         return Template_PetRoom(RoomManager.instance.getRoomTemplate(RoomsLib.PET_ROOM)).cost_gold;
      }
      
      public function getPetMaxQualityInfoByType(param1:int, param2:int = 0) : int
      {
         param2 += this._grow_up_lv;
         var _loc3_:int = 0;
         switch(param1)
         {
            case Q_POW:
               _loc3_ = this.str_qualityRate;
               break;
            case Q_SEN:
               _loc3_ = this.agi_qualityRate;
               break;
            case Q_INT:
               _loc3_ = this.int_qualityRate;
               break;
            case Q_PHY:
               _loc3_ = this.body_qualityRate;
         }
         return (this.pet_quality_baseValue + this.pet_quality_upValue * param2) * _loc3_ / 10000;
      }
      
      public function getPetMaxQualityInfo() : int
      {
         return this.lv * this.pet_quality_upValue + this.pet_quality_baseValue;
      }
      
      public function getCostFoodNum() : int
      {
         var _loc4_:Array = null;
         var _loc1_:int = this.pow_cur + this.int_cur + this.sen_cur + this.phy_cur;
         var _loc2_:int = int(this.strenFoods.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = String(this.strenFoods[_loc3_]).split("|");
            if(_loc1_ <= _loc4_[0])
            {
               return _loc4_[1];
            }
            _loc3_++;
         }
         return 0;
      }
      
      public function isFreshing() : Boolean
      {
         return Boolean(this.pow_add || this.int_add || this.sen_add || this.phy_add);
      }
      
      public function get grow_up_lv() : int
      {
         return this._grow_up_lv;
      }
      
      public function get grow_up_exp() : int
      {
         return this._grow_up_exp;
      }
      
      public function set grow_up_exp(param1:int) : void
      {
         this._grow_up_exp = param1;
      }
      
      public function set grow_up_lv(param1:int) : void
      {
         this._grow_up_lv = param1;
      }
      
      public function commitFreshData() : void
      {
         this.pow_cur += this.pow_add;
         this.sen_cur += this.sen_add;
         this.int_cur += this.int_add;
         this.phy_cur += this.phy_add;
         this.pow_cur < 0 && (this.pow_cur = 0);
         this.sen_cur < 0 && (this.sen_cur = 0);
         this.int_cur < 0 && (this.int_cur = 0);
         this.phy_cur < 0 && (this.phy_cur = 0);
         this.pow_add = 0;
         this.sen_add = 0;
         this.int_add = 0;
         this.phy_add = 0;
      }
      
      public function rollBackFresh() : void
      {
         this.pow_add = 0;
         this.sen_add = 0;
         this.int_add = 0;
         this.phy_add = 0;
      }
      
      public function getPetaQualityaddValueByPropertyID(param1:int) : Number
      {
         switch(param1)
         {
            case AffixType.type1:
               return int(this._baseData.@life_rate) * this.phy_cur / 10000;
            case AffixType.type6:
               return int(this._baseData.@att_rate) * this.pow_cur / 10000;
            case AffixType.type7:
               return int(this._baseData.@att_rate) * this.sen_cur / 10000;
            case AffixType.type8:
               return int(this._baseData.@att_rate) * this.int_cur / 10000;
            case AffixType.type9:
               return int(this._baseData.@def_rate) * this.pow_cur / 10000;
            case AffixType.type10:
               return int(this._baseData.@def_rate) * this.sen_cur / 10000;
            case AffixType.type11:
               return int(this._baseData.@def_rate) * this.int_cur / 10000;
            default:
               return 0;
         }
      }
      
      public function get canUp() : Boolean
      {
         return this.grow_up_exp >= this.getPetNextGrowNeedValue() && this.lv >= this.getPetGrowNeedLv();
      }
      
      public function getPetNextGrowNeedValue() : int
      {
         return XmlManager.getXml("pet_growup").children().(@id == petUpID).@upNeedValue;
      }
      
      public function getPetGrowNeedLv() : int
      {
         return XmlManager.getXml("pet_growup").children().(@id == petUpID).@upNeedLv;
      }
      
      public function getPetGrowedPetID() : int
      {
         return XmlManager.getXml("pet_growup").children().(@id == petUpID).@upedPetID;
      }
      
      public function get tid() : int
      {
         return this._baseData.@id;
      }
      
      public function get name() : String
      {
         return this._baseData.@name;
      }
      
      public function get type() : String
      {
         return this._baseData.@type;
      }
      
      public function get icon() : String
      {
         return this._baseData.@icon;
      }
      
      public function get description() : String
      {
         return this._baseData.@description;
      }
      
      public function get action_tempID() : String
      {
         return this._baseData.@action_tempID;
      }
      
      public function get halfBody() : String
      {
         return this._baseData.@halfBody;
      }
      
      public function get body() : String
      {
         return this._baseData.@body;
      }
      
      public function get base_sellValue() : int
      {
         return this._baseData.@base_sellValue;
      }
      
      public function get reset_needID() : int
      {
         return this._baseData.@reset_needID;
      }
      
      public function get reset_needLv() : int
      {
         return this._baseData.@reset_needLv;
      }
      
      public function get quality() : int
      {
         return this._baseData.@quality;
      }
      
      public function get base_comprehend() : int
      {
         return this._baseData.@base_comprehend;
      }
      
      public function get grow_comprehend() : int
      {
         return this._baseData.@grow_comprehend;
      }
      
      public function get maxSkillLv() : int
      {
         return this._baseData.@maxSkillLv;
      }
      
      public function get maxExp() : int
      {
         return this._baseData.@exp;
      }
      
      public function get natural_skills() : int
      {
         if(this.talent_lv == 1)
         {
            return this._baseData.@natural_skills;
         }
         return int(this.skillUP.attribute("idLevel_" + this.talent_lv));
      }
      
      public function get initSkills() : Array
      {
         return String(this._baseData.@initSkills).split(",");
      }
      
      public function get initSkillLv() : Array
      {
         return String(this._baseData.@initSkillLv).split(",");
      }
      
      public function get canLearnSkills() : Array
      {
         return String(this._baseData.@canLearnSkills).split(",");
      }
      
      public function get maxSkillSlot() : int
      {
         return this._baseData.@maxSkillSlot;
      }
      
      public function get initSkillSlot() : int
      {
         return this._baseData.@initSkillSlot;
      }
      
      public function get str_qualityRate() : int
      {
         return this._baseData.@str_qualityRate;
      }
      
      public function get agi_qualityRate() : int
      {
         return this._baseData.@agi_qualityRate;
      }
      
      public function get int_qualityRate() : int
      {
         return this._baseData.@int_qualityRate;
      }
      
      public function get body_qualityRate() : int
      {
         return this._baseData.@body_qualityRate;
      }
      
      public function get petUpID() : int
      {
         return this._baseData.@petUpID;
      }
      
      public function get pet_quality_baseValue() : int
      {
         return this._baseData.@pet_quality_baseValue;
      }
      
      public function get pet_quality_upValue() : int
      {
         return this._baseData.@pet_quality_upValue;
      }
      
      public function get strenFoods() : Array
      {
         return String(this._baseData.@strenFoods).split(",");
      }
      
      public function get expUpgradeID() : int
      {
         return int(this._baseData.@expUpgradeID);
      }
      
      public function get in_warehouse() : Boolean
      {
         return this._in_warehouse;
      }
      
      public function set in_warehouse(param1:Boolean) : void
      {
         this._in_warehouse = param1;
      }
      
      public function get canChangeEgg() : Boolean
      {
         return Boolean(int(this._baseData.@canRevived));
      }
      
      public function get levelMax() : int
      {
         return int(this._baseData.@levelmax);
      }
      
      public function get costGold() : int
      {
         return int(this._baseData.@costGold);
      }
      
      public function get getEgg() : int
      {
         return int(this._baseData.@getEgg);
      }
      
      public function get petModel() : int
      {
         return int(this._baseData.@modelId);
      }
      
      public function get petUIoffset() : Array
      {
         return String(this._baseData.@petUIoffset).split(",");
      }
      
      public function get talent_lv() : int
      {
         return this._talent_lv;
      }
      
      public function set talent_lv(param1:int) : void
      {
         this._talent_lv = param1;
         var _loc2_:int = this.natural_skills;
         if(_loc2_ == 0)
         {
            return;
         }
         if(this._nature_skill)
         {
            this._nature_skill.lv = param1;
            this._nature_skill.setInfo(PetSkillManager.instance.getPetSkillByID(_loc2_.toString()));
         }
         this._nature_skill = new PetSkillData({
            "id":_loc2_,
            "lv":this.talent_lv
         });
      }
      
      public function get talent_lose_times() : int
      {
         return this._talent_lose_times;
      }
      
      public function set talent_lose_times(param1:int) : void
      {
         this._talent_lose_times = param1;
      }
      
      public function get lock() : int
      {
         return this._lock;
      }
      
      public function set lock(param1:int) : void
      {
         this._lock = param1;
      }
      
      public function clone() : PetData
      {
         var _loc1_:PetData = new PetData(this._baseData);
         _loc1_.lv = this.lv;
         _loc1_.grow_up_lv = this.grow_up_lv + 1;
         _loc1_.talent_lv = this.talent_lv;
         _loc1_._talent_lose_times = this.talent_lose_times;
         _loc1_.getNatural_skill().lv = this.getNatural_skill().lv;
         return _loc1_;
      }
   }
}

