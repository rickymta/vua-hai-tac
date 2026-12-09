package game.data.user
{
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.CheckIsToday;
   import game.Environment;
   import game.data.BindableData;
   import game.data.MainData;
   import game.data.group.HeroData;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketDataEvent;
   import game.ns.hpq_ns;
   import game.rooms.RoomManager;
   import game.rooms.RoomsLib;
   import game.rooms.framework.rooms.Room;
   import game.rooms.framework.templates.Template_HospitalRoom;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import mx.events.PropertyChangeEvent;
   import util.NameTools;
   import util.time.TimeManager;
   
   public class UserData extends BindableData
   {
      
      public var isFirstGame:Boolean;
      
      public var execution_time:Number;
      
      private var _1450120976curSeaPort:int = 2;
      
      private var _moveCdTimes:Number = 0;
      
      public var show_vip:int;
      
      public var uid:int;
      
      private var _uname:String;
      
      public var utid:int;
      
      public var birthday:Number;
      
      private var _116765vip:int;
      
      private var _506361563group_id:int;
      
      public var guild_id:int;
      
      public var guild_name:String;
      
      private var _569324914cur_formation:int;
      
      public var recruit_num:int;
      
      public var watch_num:int;
      
      public var currentBagGrids:int;
      
      private var _833909859belly_num:Number;
      
      private var _2036738855gold_num:Number;
      
      public var isAntiAddiction:int;
      
      public var isFirst:Boolean = true;
      
      public var reward_point:int;
      
      public var gift_cash:int;
      
      public var food_num:int;
      
      private var _557669770prestige_num:int;
      
      private var _68448049experience_num:int;
      
      public var designation:int;
      
      public var fashion:int;
      
      public var horse:int;
      
      public var elvesinfo:Object;
      
      public var _blood_package:int;
      
      public var atk_value:int;
      
      public var last_x:int;
      
      public var last_y:int;
      
      public var last_salary_time:Number;
      
      public var isWantedReceived:Boolean;
      
      private var _110371416title:int;
      
      public var show_title_id:int;
      
      private var _84813082arena_cdtime:Number;
      
      private var _658294625can_arena_num:int;
      
      private var _va_user:Object;
      
      private var _freeSendGoldTotalTime:int;
      
      private var _freeSendGoldUsedTime:int;
      
      private var _fressSendGoldLeftTime:int;
      
      private var _canSendGoldTotalTime:int = 10;
      
      private var _canSendGoldUsedTime:int;
      
      private var _canSendGoldLeftTime:int;
      
      private var _groupSwitchFree:int;
      
      private var _groupSwitchGold:int;
      
      private var _goodwillInheritUsedTime:uint;
      
      private var _goodwillInheritMaxTime:uint;
      
      private var _goodwillLastInheritTime:uint;
      
      private var _401142068_blueSoul:int;
      
      private var _155748718_purpleSoul:int;
      
      private var _578026007_greenSoul:int;
      
      private var _1111873141show_dress:int;
      
      public var dress:Array;
      
      private var _imageDress:Array;
      
      public var create_time:Number;
      
      public var all_servers:Array;
      
      private var _autoJoinTeamLock:Boolean = false;
      
      public var strongWorldFightRank:int;
      
      public var openBlackShopId:int;
      
      public var isCloseBlackShopMC:int;
      
      public var redPaperOpenEndTimeStr:String;
      
      private var _exp_num:uint;
      
      private var _cur_execution:int;
      
      public var last_place_type:int;
      
      public var last_town_id:int;
      
      public var today_buy_execution_num:int;
      
      private var _fight_cdtime:int;
      
      private var _291965410protect_cdtime:int;
      
      private var _654513362practice_last_time:int;
      
      public var image_id:int;
      
      public var ban_chat_time:Number;
      
      private var timer:Timer;
      
      private var _1042145841vassal_execution:int = 0;
      
      private var _408967474copy_execution:int = 0;
      
      private var _897749031resource_execution:int = 0;
      
      private var _2091271711attack_execution:int = 0;
      
      public var login_time:Number;
      
      public var online_accum_time:Number;
      
      private var _1021421323charge_gold:int;
      
      public var opclient_reward:int;
      
      public var chunpu_opclient_reward:int;
      
      private var _81262291gem_exp:int;
      
      public var init_vipgold:int;
      
      private var times:int = 0;
      
      private var _lastAutoJoinTeamTime:Date = new Date();
      
      private var _rideId:int;
      
      private var _showRide:Boolean;
      
      public function UserData()
      {
         super();
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_USER_UPDATE_USER,this.updateUserHandler);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_USER_SUPPLY_SOURCE,this.supplyUserHandler);
         this.timer = new Timer(60000);
         this.timer.addEventListener(TimerEvent.TIMER,this.timerChange_Handler);
      }
      
      public function get showRide() : Boolean
      {
         return this._showRide;
      }
      
      public function set showRide(param1:Boolean) : void
      {
         this._showRide = param1;
      }
      
      public function get rideId() : int
      {
         return this._rideId;
      }
      
      public function set rideId(param1:int) : void
      {
         this._rideId = param1;
      }
      
      public function get autoJoinTeamLock() : Boolean
      {
         return this._autoJoinTeamLock || new Date().getTime() - this._lastAutoJoinTeamTime.getTime() < 500;
      }
      
      public function set autoJoinTeamLock(param1:Boolean) : void
      {
         this._autoJoinTeamLock = param1;
         if(!param1)
         {
            this._lastAutoJoinTeamTime = new Date();
         }
      }
      
      public function set moveCdTimes(param1:Number) : void
      {
         this._moveCdTimes = TimeManager.setTimezoneOffset(param1 * 1000).time / 1000;
      }
      
      public function get moveCdTimes() : Number
      {
         return this._moveCdTimes;
      }
      
      public function get uname() : String
      {
         return this._uname;
      }
      
      public function set uname(param1:String) : void
      {
         this._uname = NameTools.filterName(param1);
      }
      
      public function set purpleSoul(param1:int) : void
      {
         this._purpleSoul = param1;
      }
      
      public function get purpleSoul() : int
      {
         return this._purpleSoul;
      }
      
      public function set greenSoul(param1:int) : void
      {
         this._greenSoul = param1;
      }
      
      public function set blueSoul(param1:int) : void
      {
         this._blueSoul = param1;
      }
      
      public function set va_user(param1:Object) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         this._va_user = param1;
         if(Boolean(this._va_user) && this._va_user.hasOwnProperty("goodwill"))
         {
            if(this._va_user["goodwill"].hasOwnProperty("num_by_gold"))
            {
               this._canSendGoldUsedTime = this._va_user["goodwill"]["num_by_gold"];
            }
            if(this._va_user["goodwill"].hasOwnProperty("num_free"))
            {
               this._freeSendGoldUsedTime = this._va_user["goodwill"]["num_free"];
            }
            if(this._va_user["goodwill"].hasOwnProperty("heritage"))
            {
               this._goodwillInheritUsedTime = this._va_user["goodwill"]["heritage"]["num"];
               this._goodwillInheritMaxTime = this._va_user["goodwill"]["heritage"]["cfg_gold_num"];
               this._goodwillLastInheritTime = this._va_user["goodwill"]["heritage"]["time"];
            }
         }
         if(Boolean(this._va_user) && Boolean(this._va_user.group_info))
         {
            this._groupSwitchFree = this._va_user.group_info.free_transfer;
            this._groupSwitchGold = this._va_user.group_info.gold_transfer;
         }
         if(Boolean(this._va_user) && Boolean(this._va_user.dress))
         {
            this.dress = [];
            for each(_loc2_ in this._va_user.dress)
            {
               this.dress.push(_loc2_);
            }
         }
         if(Boolean(this._va_user) && Boolean(this._va_user.imageDress))
         {
            this._imageDress = [];
            for each(_loc3_ in this._va_user.imageDress)
            {
               this._imageDress.push(_loc3_);
            }
         }
         if(Boolean(this._va_user) && this._va_user.hasOwnProperty("rideid"))
         {
            this._rideId = this._va_user.rideid;
         }
         if(Boolean(this._va_user) && this._va_user.hasOwnProperty("showride"))
         {
            this._showRide = this._va_user.showride != 0;
         }
      }
      
      public function set imageDress(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         if(!param1)
         {
            return;
         }
         if(this._imageDress)
         {
            this._imageDress.length = 0;
         }
         else
         {
            this._imageDress = [];
         }
         for each(_loc2_ in param1)
         {
            if(_loc2_ != 0)
            {
               _loc3_ = {};
               _loc3_.template_id = _loc2_;
               this._imageDress.push(_loc3_);
            }
         }
      }
      
      public function get imageDress() : Array
      {
         return this._imageDress ? this._imageDress : [];
      }
      
      public function preciouseCanInherit() : Boolean
      {
         return this._goodwillInheritUsedTime < this._goodwillInheritMaxTime;
      }
      
      public function bloodPackageFull() : Boolean
      {
         return this.blood_package >= this.max_blood_package;
      }
      
      private function set _1330382593blood_package(param1:int) : void
      {
         if(param1 < 0)
         {
            return;
         }
         this._blood_package = param1;
      }
      
      public function get blood_package() : int
      {
         return this._blood_package;
      }
      
      public function get cur_execution() : int
      {
         return this._cur_execution;
      }
      
      private function set _1961736153cur_execution(param1:int) : void
      {
         if(param1 < 0)
         {
            return;
         }
         this._cur_execution = param1;
      }
      
      [Bindable(event="propertyChange")]
      public function get fight_cdtime() : int
      {
         if(this._fight_cdtime < TimeManager.getInstance().getTime() / 1000)
         {
            this._fight_cdtime = TimeManager.getInstance().getTime() / 1000;
         }
         return this._fight_cdtime;
      }
      
      private function set _168716733fight_cdtime(param1:int) : void
      {
         this._fight_cdtime = param1;
      }
      
      override public function get bindalbeProperties() : Array
      {
         return super.bindalbeProperties.concat("uid","cur_formation","curSeaPort","belly_num","gold_num","currentTownID","exp_num","level","blood_package","cur_execution","fight_cdtime","protect_cdtime","prestige_num","experience_num","vip","group_id","arena_cdtime","practice_last_time","vassal_execution","copy_execution","resource_execution","attack_execution","title","can_arena_num","_blueSoul","_purpleSoul","_greenSoul","charge_gold","gem_exp","show_dress");
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_USER_GET_USER;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:Date = null;
         for(_loc2_ in param1)
         {
            if(_loc2_ == "last_salary_time" || _loc2_ == "arena_cdtime" || _loc2_ == "fight_cdtime" || _loc2_ == "execution_time" || _loc2_ == "ban_chat_time")
            {
               _loc3_ = TimeManager.setTimezoneOffset(param1[_loc2_] * 1000);
               this[_loc2_] = _loc3_.time / 1000;
            }
            else if(this.hasOwnProperty(_loc2_))
            {
               this[_loc2_] = param1[_loc2_];
            }
         }
         this.isWantedReceived = CheckIsToday.isTodayUse(this.last_salary_time * 1000);
         this.timer.start();
         this.times = int((TimeManager.getInstance().getTime() / 1000 - this.execution_time) / 1800);
         this.getGoodWillFreeTimeData();
      }
      
      private function supplyUserHandler(param1:SocketDataEvent) : void
      {
         this.blood_package = param1.data.blood_package;
         this.vassal_execution = param1.data.vassal_execution;
         this.copy_execution = param1.data.copy_execution;
         this.resource_execution = param1.data.resource_execution;
         this.attack_execution = param1.data.attack_execution;
         MainData.getInstance().groupData.xinChunGe();
      }
      
      private function timerChange_Handler(param1:TimerEvent) : void
      {
         var _loc2_:int = int((TimeManager.getInstance().getTime() / 1000 - this.execution_time) / 1800);
         if(this.times < _loc2_)
         {
            if(this.cur_execution < Environment.MAX_EXECUTION)
            {
               this.cur_execution += 1;
            }
            ++this.times;
         }
      }
      
      private function updateUserHandler(param1:SocketDataEvent) : void
      {
         this.parseProtoData(param1.data);
      }
      
      public function get max_blood_package() : int
      {
         var _loc1_:Number = NaN;
         var _loc2_:Room = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.HOSPITAL_ROOM);
         var _loc3_:Template_HospitalRoom = RoomManager.instance.getRoomTemplate(RoomsLib.HOSPITAL_ROOM) as Template_HospitalRoom;
         var _loc4_:HeroData = MainData.getInstance().groupData.roleModle;
         if(_loc2_)
         {
            _loc1_ = _loc3_.maxBloodRate * (_loc2_.level + 1) + (_loc4_.level + 4) * Environment.BLOOD_USER_MAXBLOODRATE;
         }
         else
         {
            _loc1_ = _loc3_.maxBloodRate + (_loc4_.level + 4) * Environment.BLOOD_USER_MAXBLOODRATE;
         }
         return Math.ceil(_loc1_);
      }
      
      public function setMaxBloodPackage() : void
      {
         this.blood_package = this.max_blood_package;
      }
      
      public function getAddGoodwillCostGold() : uint
      {
         if(this._fressSendGoldLeftTime > 0)
         {
            return 0;
         }
         return 10 + 10 * this._canSendGoldUsedTime;
      }
      
      public function getAddGoodwillValue() : uint
      {
         return 1000;
      }
      
      override public function getOpenSwitchEnums() : Array
      {
         return [];
      }
      
      protected function getGoodWillFreeTimeData() : void
      {
         var _loc1_:VIPData = VIPManager.instance.getVIPDataByVIP(this.vip);
         if(_loc1_)
         {
            this._freeSendGoldTotalTime = _loc1_.getFreeSendGiftTime();
         }
         this._fressSendGoldLeftTime = this._freeSendGoldTotalTime - this._freeSendGoldUsedTime;
         this._canSendGoldLeftTime = this._canSendGoldTotalTime - this._canSendGoldUsedTime;
         if(this._fressSendGoldLeftTime < 0)
         {
            this._fressSendGoldLeftTime = 0;
         }
         if(this._canSendGoldLeftTime < 0)
         {
            this._canSendGoldLeftTime = 0;
         }
      }
      
      public function get fressSendGoldLeftTime() : int
      {
         return this._fressSendGoldLeftTime;
      }
      
      public function get canSendGoldLeftTime() : int
      {
         return this._canSendGoldLeftTime;
      }
      
      public function get canSendGoldUsedTime() : int
      {
         return this._canSendGoldUsedTime;
      }
      
      public function set canSendGoldUsedTime(param1:int) : void
      {
         this._canSendGoldUsedTime = param1;
      }
      
      public function set canSendGoldLeftTime(param1:int) : void
      {
         if(param1 < 0)
         {
            param1 = 0;
         }
         this._canSendGoldLeftTime = param1;
      }
      
      public function get freeSendGoldUsedTime() : int
      {
         return this._freeSendGoldUsedTime;
      }
      
      public function set freeSendGoldUsedTime(param1:int) : void
      {
         if(param1 < 0)
         {
            param1 = 0;
         }
         this._freeSendGoldUsedTime = param1;
      }
      
      public function set fressSendGoldLeftTime(param1:int) : void
      {
         if(param1 < 0)
         {
            param1 = 0;
         }
         this._fressSendGoldLeftTime = param1;
      }
      
      public function get goodwillInheritUsedTime() : uint
      {
         return this._goodwillInheritUsedTime;
      }
      
      public function set goodwillInheritUsedTime(param1:uint) : void
      {
         this._goodwillInheritUsedTime = param1;
      }
      
      public function get goodwillLastInheritTime() : uint
      {
         return this._goodwillLastInheritTime;
      }
      
      public function get goodwillInheritMaxTime() : uint
      {
         return this._goodwillInheritMaxTime;
      }
      
      public function get groupSwitchFree() : int
      {
         return this._groupSwitchFree;
      }
      
      public function get groupSwitchGold() : int
      {
         return this._groupSwitchGold;
      }
      
      public function set groupSwitchFree(param1:int) : void
      {
         this._groupSwitchFree = param1;
      }
      
      public function set groupSwitchGold(param1:int) : void
      {
         this._groupSwitchGold = param1;
      }
      
      public function send() : void
      {
         this.hpq_ns::initData();
      }
      
      [Bindable(event="propertyChange")]
      public function get curSeaPort() : int
      {
         return this._1450120976curSeaPort;
      }
      
      public function set curSeaPort(param1:int) : void
      {
         var _loc2_:Object = this._1450120976curSeaPort;
         if(_loc2_ !== param1)
         {
            this._1450120976curSeaPort = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"curSeaPort",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get vip() : int
      {
         return this._116765vip;
      }
      
      public function set vip(param1:int) : void
      {
         var _loc2_:Object = this._116765vip;
         if(_loc2_ !== param1)
         {
            this._116765vip = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"vip",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get group_id() : int
      {
         return this._506361563group_id;
      }
      
      public function set group_id(param1:int) : void
      {
         var _loc2_:Object = this._506361563group_id;
         if(_loc2_ !== param1)
         {
            this._506361563group_id = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"group_id",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get cur_formation() : int
      {
         return this._569324914cur_formation;
      }
      
      public function set cur_formation(param1:int) : void
      {
         var _loc2_:Object = this._569324914cur_formation;
         if(_loc2_ !== param1)
         {
            this._569324914cur_formation = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cur_formation",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get belly_num() : Number
      {
         return this._833909859belly_num;
      }
      
      public function set belly_num(param1:Number) : void
      {
         var _loc2_:Object = this._833909859belly_num;
         if(_loc2_ !== param1)
         {
            this._833909859belly_num = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"belly_num",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get gold_num() : Number
      {
         return this._2036738855gold_num;
      }
      
      public function set gold_num(param1:Number) : void
      {
         var _loc2_:Object = this._2036738855gold_num;
         if(_loc2_ !== param1)
         {
            this._2036738855gold_num = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"gold_num",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get prestige_num() : int
      {
         return this._557669770prestige_num;
      }
      
      public function set prestige_num(param1:int) : void
      {
         var _loc2_:Object = this._557669770prestige_num;
         if(_loc2_ !== param1)
         {
            this._557669770prestige_num = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"prestige_num",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get experience_num() : int
      {
         return this._68448049experience_num;
      }
      
      public function set experience_num(param1:int) : void
      {
         var _loc2_:Object = this._68448049experience_num;
         if(_loc2_ !== param1)
         {
            this._68448049experience_num = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"experience_num",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get title() : int
      {
         return this._110371416title;
      }
      
      public function set title(param1:int) : void
      {
         var _loc2_:Object = this._110371416title;
         if(_loc2_ !== param1)
         {
            this._110371416title = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"title",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get arena_cdtime() : Number
      {
         return this._84813082arena_cdtime;
      }
      
      public function set arena_cdtime(param1:Number) : void
      {
         var _loc2_:Object = this._84813082arena_cdtime;
         if(_loc2_ !== param1)
         {
            this._84813082arena_cdtime = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"arena_cdtime",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get can_arena_num() : int
      {
         return this._658294625can_arena_num;
      }
      
      public function set can_arena_num(param1:int) : void
      {
         var _loc2_:Object = this._658294625can_arena_num;
         if(_loc2_ !== param1)
         {
            this._658294625can_arena_num = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"can_arena_num",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get _blueSoul() : int
      {
         return this._401142068_blueSoul;
      }
      
      public function set _blueSoul(param1:int) : void
      {
         var _loc2_:Object = this._401142068_blueSoul;
         if(_loc2_ !== param1)
         {
            this._401142068_blueSoul = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_blueSoul",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get _purpleSoul() : int
      {
         return this._155748718_purpleSoul;
      }
      
      public function set _purpleSoul(param1:int) : void
      {
         var _loc2_:Object = this._155748718_purpleSoul;
         if(_loc2_ !== param1)
         {
            this._155748718_purpleSoul = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_purpleSoul",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get _greenSoul() : int
      {
         return this._578026007_greenSoul;
      }
      
      public function set _greenSoul(param1:int) : void
      {
         var _loc2_:Object = this._578026007_greenSoul;
         if(_loc2_ !== param1)
         {
            this._578026007_greenSoul = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_greenSoul",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get show_dress() : int
      {
         return this._1111873141show_dress;
      }
      
      public function set show_dress(param1:int) : void
      {
         var _loc2_:Object = this._1111873141show_dress;
         if(_loc2_ !== param1)
         {
            this._1111873141show_dress = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"show_dress",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function set blood_package(param1:int) : void
      {
         var _loc2_:Object = this.blood_package;
         if(_loc2_ !== param1)
         {
            this._1330382593blood_package = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"blood_package",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function set cur_execution(param1:int) : void
      {
         var _loc2_:Object = this.cur_execution;
         if(_loc2_ !== param1)
         {
            this._1961736153cur_execution = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cur_execution",_loc2_,param1));
            }
         }
      }
      
      public function set fight_cdtime(param1:int) : void
      {
         var _loc2_:Object = this.fight_cdtime;
         if(_loc2_ !== param1)
         {
            this._168716733fight_cdtime = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"fight_cdtime",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get protect_cdtime() : int
      {
         return this._291965410protect_cdtime;
      }
      
      public function set protect_cdtime(param1:int) : void
      {
         var _loc2_:Object = this._291965410protect_cdtime;
         if(_loc2_ !== param1)
         {
            this._291965410protect_cdtime = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"protect_cdtime",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get practice_last_time() : int
      {
         return this._654513362practice_last_time;
      }
      
      public function set practice_last_time(param1:int) : void
      {
         var _loc2_:Object = this._654513362practice_last_time;
         if(_loc2_ !== param1)
         {
            this._654513362practice_last_time = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"practice_last_time",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get vassal_execution() : int
      {
         return this._1042145841vassal_execution;
      }
      
      public function set vassal_execution(param1:int) : void
      {
         var _loc2_:Object = this._1042145841vassal_execution;
         if(_loc2_ !== param1)
         {
            this._1042145841vassal_execution = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"vassal_execution",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get copy_execution() : int
      {
         return this._408967474copy_execution;
      }
      
      public function set copy_execution(param1:int) : void
      {
         var _loc2_:Object = this._408967474copy_execution;
         if(_loc2_ !== param1)
         {
            this._408967474copy_execution = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"copy_execution",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get resource_execution() : int
      {
         return this._897749031resource_execution;
      }
      
      public function set resource_execution(param1:int) : void
      {
         var _loc2_:Object = this._897749031resource_execution;
         if(_loc2_ !== param1)
         {
            this._897749031resource_execution = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"resource_execution",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get attack_execution() : int
      {
         return this._2091271711attack_execution;
      }
      
      public function set attack_execution(param1:int) : void
      {
         var _loc2_:Object = this._2091271711attack_execution;
         if(_loc2_ !== param1)
         {
            this._2091271711attack_execution = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"attack_execution",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get charge_gold() : int
      {
         return this._1021421323charge_gold;
      }
      
      public function set charge_gold(param1:int) : void
      {
         var _loc2_:Object = this._1021421323charge_gold;
         if(_loc2_ !== param1)
         {
            this._1021421323charge_gold = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"charge_gold",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get gem_exp() : int
      {
         return this._81262291gem_exp;
      }
      
      public function set gem_exp(param1:int) : void
      {
         var _loc2_:Object = this._81262291gem_exp;
         if(_loc2_ !== param1)
         {
            this._81262291gem_exp = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"gem_exp",_loc2_,param1));
            }
         }
      }
   }
}

