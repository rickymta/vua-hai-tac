package game.data.spirit
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.data.tech.AffixType;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.rooms.RoomManager;
   import game.rooms.RoomsLib;
   import game.rooms.framework.rooms.Room;
   import game.rooms.framework.templates.Template_PetRoom;
   import game.xmlParsers.upgrade.UpgradeManager;
   import org.puremvc.as3.patterns.facade.Facade;
   import util.time.TimeManager;
   
   public class SpiritData extends EventDispatcher
   {
      
      public static const Q_POW:int = 1;
      
      public static const Q_SEN:int = 2;
      
      public static const Q_INT:int = 3;
      
      public static const Q_PHY:int = 4;
      
      private var _baseData:XML;
      
      private var _isfollow:Boolean;
      
      private var _train_start_time:int;
      
      private var _know_points:int;
      
      private var _skillList:Array;
      
      private var _nature_skill:SpiritNatureSkillData;
      
      private var _grow_up_exp:int;
      
      private var _grow_up_lv:int;
      
      private var _talent_lv:int;
      
      private var _talent_lose_times:int;
      
      private var _uid:String;
      
      private var _exp:int;
      
      private var _level:int;
      
      private var _isEquip:Boolean;
      
      private var _cave_status:Boolean;
      
      private var _forest_status:int;
      
      private var _elfTid:int;
      
      private var _rewardList:Array;
      
      private var _rewardtime:Number;
      
      private var _starttime:Number;
      
      private var _whoEquiped:String = "";
      
      private var _owner:int;
      
      private var _startHunt_T:Timer;
      
      private var _start_countdown:Number;
      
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
      
      public function SpiritData(param1:String, param2:XML, param3:Object = null)
      {
         super();
         this._uid = param1;
         this._skillList = [];
         this._rewardList = [];
         this._baseData = param2;
         this._startHunt_T = new Timer(1000);
         this._startHunt_T.addEventListener(TimerEvent.TIMER,this.timerChange_Handler);
         this.setData(param3);
      }
      
      private function timerChange_Handler(param1:TimerEvent = null) : void
      {
         if(this.start_countdown <= 0)
         {
            this._startHunt_T.reset();
            Facade.getInstance().sendNotification(NoticeConst.SPIRIT_START_HUNT,this.uid);
         }
         else
         {
            Facade.getInstance().sendNotification(NoticeConst.SPIRIT_START_HUNT_TIMER,this.uid);
         }
         --this.start_countdown;
      }
      
      public function setData(param1:Object) : void
      {
         var key:String = null;
         var data:Object = param1;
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
      
      public function getSkillDataBySKillID(param1:int) : SpiritNatureSkillData
      {
         var _loc2_:int = 0;
         while(_loc2_ < this._skillList.length)
         {
            if(SpiritNatureSkillData(this._skillList[_loc2_]).id == param1)
            {
               break;
            }
            _loc2_++;
         }
         return SpiritNatureSkillData(this._skillList[_loc2_]);
      }
      
      public function getNatural_skill() : SpiritNatureSkillData
      {
         if(!this._nature_skill)
         {
            return null;
         }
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
            this._skillList.push(new SpiritNatureSkillData(param1[_loc2_]));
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
      
      public function addSkill(param1:SpiritNatureSkillData) : void
      {
         this._skillList.push(param1);
      }
      
      public function lockSkill(param1:int) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this._skillList.length)
         {
            if(SpiritNatureSkillData(this._skillList[_loc2_]).id == param1)
            {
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
            if(SpiritNatureSkillData(this._skillList[_loc2_]).id == param1)
            {
               break;
            }
            _loc2_++;
         }
      }
      
      public function getPetAddValueByPropertyID(param1:int) : Number
      {
         var _loc6_:SpiritNatureSkillData = null;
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
         var _loc5_:SpiritNatureSkillData = this._nature_skill;
         if(_loc5_)
         {
            _loc3_ += _loc5_.getPropertyValueByID(param1);
         }
         return _loc3_;
      }
      
      public function get know_points() : int
      {
         return this._know_points;
      }
      
      public function set know_points(param1:int) : void
      {
         this._know_points = param1;
      }
      
      public function get uid() : String
      {
         return this._uid;
      }
      
      public function get exp() : int
      {
         return this._exp;
      }
      
      public function set exp(param1:int) : void
      {
         var _loc3_:int = 0;
         if(this._exp == param1)
         {
            return;
         }
         this._exp = param1;
         if(this._level == 0)
         {
            return;
         }
         var _loc2_:int = int(this._baseData.@expUpgradeID);
         while(true)
         {
            _loc3_ = UpgradeManager.instance.getNeedExpBylevel(_loc2_,this._level + 1);
            if(this.level == MainData.getInstance().groupData.roleModle.level)
            {
               this._exp = 0;
               this.level = MainData.getInstance().groupData.roleModle.level;
               break;
            }
            if(_loc3_ > this._exp)
            {
               break;
            }
            this._level += 1;
            this._exp -= _loc3_;
         }
         MainData.getInstance().spiritGroupData.dispatchEvent(new DataEvent(Event.CHANGE,false,false,this.id.toString()));
      }
      
      public function get level() : int
      {
         return this._level;
      }
      
      public function set level(param1:int) : void
      {
         this._level = param1;
      }
      
      public function get id() : String
      {
         return this._baseData.@id;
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
      
      public function getAllExp() : Number
      {
         var _loc4_:int = 0;
         if(this._level == 0)
         {
            return this._exp;
         }
         var _loc1_:int = int(this._baseData.@expUpgradeID);
         var _loc2_:Number = this._exp;
         var _loc3_:* = this._level;
         while(_loc3_ > 0)
         {
            _loc4_ = UpgradeManager.instance.getNeedExpBylevel(_loc1_,_loc3_);
            _loc2_ += _loc4_;
            _loc3_--;
         }
         return _loc2_;
      }
      
      public function getAllPetExp() : Number
      {
         var _loc5_:int = 0;
         var _loc1_:Room = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.PET_ROOM);
         if(!_loc1_ || this._level == 0)
         {
            return this._exp;
         }
         var _loc2_:int = int(this._baseData.@expUpgradeID);
         var _loc3_:Number = this._exp;
         var _loc4_:* = this._level;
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
         return this.grow_up_exp >= this.getPetNextGrowNeedValue() && this.level >= this.getPetGrowNeedLv();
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
      
      public function get tid() : String
      {
         return this._baseData.@id;
      }
      
      public function get name() : String
      {
         return this._baseData.@name;
      }
      
      public function get sort() : String
      {
         return this._baseData.@sort;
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
      
      public function get quality() : int
      {
         return this._baseData.@quality;
      }
      
      public function get release_Value() : String
      {
         return this._baseData.@release_Value;
      }
      
      public function get base_property() : Array
      {
         return String(this._baseData.@base_property).split(",");
      }
      
      public function get grow_property() : Array
      {
         return String(this._baseData.@grow_property).split(",");
      }
      
      public function get extra_pro_need_level() : Array
      {
         return String(this._baseData.@extra_pro_need_level).split("|");
      }
      
      public function get natural_skills_id() : int
      {
         return this._baseData.@natural_skills_id;
      }
      
      public function get extra_property_num() : Array
      {
         return String(this._baseData.@extra_property_num).split("|");
      }
      
      public function get get_const_property() : Array
      {
         return String(this._baseData.@get_const_property).split(",");
      }
      
      public function get expUpgradeID() : int
      {
         return this._baseData.@expUpgradeID;
      }
      
      public function get normal_grow() : int
      {
         return this._baseData.@normal_grow;
      }
      
      public function get normal_grow_exp() : int
      {
         return this._baseData.@normal_grow_exp;
      }
      
      public function get gold_grow() : int
      {
         return this._baseData.@gold_grow;
      }
      
      public function get gold_grow_exp() : int
      {
         return this._baseData.@gold_grow_exp;
      }
      
      public function get petUpID() : int
      {
         return this._baseData.@petUpID;
      }
      
      public function get item_grow() : Array
      {
         return String(this._baseData.@item_grow).split(",");
      }
      
      public function get item_grow_exp() : Array
      {
         return String(this._baseData.@item_grow_exp).split(",");
      }
      
      public function get reset_time() : int
      {
         return this._baseData.@reset_time;
      }
      
      public function get cave_status() : Boolean
      {
         return this._cave_status;
      }
      
      public function set cave_status(param1:Boolean) : void
      {
         this._cave_status = param1;
      }
      
      public function get forest_status() : int
      {
         return this._forest_status;
      }
      
      public function set forest_status(param1:int) : void
      {
         this._forest_status = param1;
      }
      
      public function set huntInfo(param1:Object) : void
      {
         var key:String = null;
         var data:Object = param1;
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
      }
      
      public function get isEquip() : Boolean
      {
         return this._isEquip;
      }
      
      public function set isEquip(param1:Boolean) : void
      {
         this._isEquip = param1;
      }
      
      public function get talent_lv() : int
      {
         return this._talent_lv;
      }
      
      public function set talent_lv(param1:int) : void
      {
         this._talent_lv = param1;
         var _loc2_:int = this.natural_skills_id;
         if(_loc2_ == 0)
         {
            return;
         }
         if(this._nature_skill)
         {
            this._nature_skill.lv = param1;
            this._nature_skill.setInfo(SpiritNatureSkillManager.instance.getPetSkillByID(_loc2_.toString()));
         }
         this._nature_skill = new SpiritNatureSkillData({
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
      
      public function get rewardList() : Array
      {
         return this._rewardList;
      }
      
      public function set rewardItem(param1:Object) : void
      {
         var _loc3_:String = null;
         var _loc2_:Array = [];
         for(_loc3_ in param1)
         {
            _loc2_.push([int(_loc3_),param1[_loc3_]]);
         }
         this._rewardList = _loc2_;
      }
      
      public function get rewardtime() : Number
      {
         return this._rewardtime;
      }
      
      public function set rewardtime(param1:Number) : void
      {
         this._rewardtime = param1;
      }
      
      public function get starttime() : Number
      {
         return this._starttime;
      }
      
      public function set starttime(param1:Number) : void
      {
         this._starttime = param1;
         var _loc2_:Number = TimeManager.getInstance().getTime() / 1000;
         var _loc3_:Number = this._starttime + this.reset_time;
         this.start_countdown = int(_loc3_ - _loc2_);
         if(this.start_countdown < 0)
         {
            this.start_countdown = 0;
         }
         this.timerChange_Handler();
         if(this.start_countdown > 0)
         {
            this._startHunt_T.start();
         }
      }
      
      public function get isHunting() : Boolean
      {
         var _loc1_:Number = TimeManager.getInstance().getTime() / 1000;
         var _loc2_:Number = this.starttime + this.reset_time;
         return !this.cave_status && _loc1_ >= _loc2_;
      }
      
      public function get petUIoffset() : Array
      {
         return String(this._baseData.@petUIoffset).split(",");
      }
      
      public function get canReward() : Boolean
      {
         var _loc1_:Number = (TimeManager.setTimezoneOffset(this.rewardtime * 1000).time - TimeManager.getInstance().getTime()) / 1000;
         return _loc1_ <= 0;
      }
      
      public function get whoEquiped() : String
      {
         return this._whoEquiped;
      }
      
      public function set whoEquiped(param1:String) : void
      {
         this._whoEquiped = param1;
      }
      
      public function get owner() : int
      {
         return this._owner;
      }
      
      public function set owner(param1:int) : void
      {
         this._owner = param1;
      }
      
      public function get start_countdown() : Number
      {
         return this._start_countdown;
      }
      
      public function set start_countdown(param1:Number) : void
      {
         this._start_countdown = param1;
      }
      
      public function dispose() : void
      {
         this._startHunt_T && this._startHunt_T.stop();
         this._startHunt_T = null;
      }
      
      public function clone() : SpiritData
      {
         var _loc1_:SpiritData = new SpiritData(this._uid,this._baseData);
         _loc1_.level = this.level;
         _loc1_.grow_up_lv = this.grow_up_lv + 1;
         _loc1_.talent_lv = this.talent_lv;
         _loc1_._talent_lose_times = this.talent_lose_times;
         _loc1_.getNatural_skill().lv = this.getNatural_skill().lv;
         return _loc1_;
      }
   }
}

