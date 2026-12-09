package game.data.user
{
   import flash.utils.Dictionary;
   import game.data.BindableData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.manager.XmlManager;
   import game.net.NetConst;
   
   public class UserAstrolabeData extends BindableData
   {
      
      private var _stone:int = 0;
      
      private var _currentViewTrayId:int = 0;
      
      private var _goldCount:int = 0;
      
      private var _bellyCount:int = 0;
      
      private var _activeSkill:Boolean = false;
      
      private var _mainMaxLevel:int = 11;
      
      private var _currentTrayId:int = 0;
      
      private var _couldTake:Boolean = false;
      
      private var _attrs:Vector.<Vector.<String>>;
      
      private var _attrByID:Dictionary;
      
      private var _mainLevel:int = 1;
      
      private const _trays:Dictionary = new Dictionary();
      
      private const _starts:Dictionary = new Dictionary();
      
      private var _mainAddAll:Dictionary;
      
      private var _giftAddAll:Dictionary;
      
      private var _mainIDGroupAll:Array;
      
      private var _mainAddAllConfig:Dictionary;
      
      private var _giftAddAllConfig:Dictionary;
      
      private var _giftFac:Dictionary;
      
      private var _giftNameInfo:Dictionary;
      
      private var _alertAgainNo:Array;
      
      public function UserAstrolabeData()
      {
         super();
         this.parseXml();
      }
      
      public function get currentViewTrayId() : int
      {
         return this._currentViewTrayId;
      }
      
      public function set currentViewTrayId(param1:int) : void
      {
         this._currentViewTrayId = param1;
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_ASTROLABE_INIT;
      }
      
      override public function getOpenSwitchEnums() : Array
      {
         return [OpenSwitchEnum.step40];
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         this.parseInit(param1);
         this._initAll();
      }
      
      private function _initAll() : void
      {
         this._initStarConfig();
         this._initMainStar();
         this.initCurrentGift(String(this._currentTrayId));
      }
      
      public function parseInit(param1:Object) : void
      {
         var _loc2_:AstrolabeNode = null;
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc3_:Object = param1.cons_lev;
         var _loc4_:Object = param1.cons_status;
         var _loc5_:Object = param1.ast_status;
         this._couldTake = param1.can_get_exp != 0;
         this.bellyCount = param1.belly_count;
         this.goldCount = param1.vip_count;
         this.stone = param1.stone_num;
         this.activeSkill = param1.skill_stat == AstrolabeConst.SKILL_ACTIVE;
         this.mainLevel = param1.basic_ast_lev;
         this.currentTrayId = param1.talent_ast_id;
         if(_loc3_)
         {
            for(_loc6_ in _loc3_)
            {
               _loc2_ = this.starts[_loc6_];
               _loc2_.level = _loc3_[_loc6_];
            }
         }
         if(_loc4_)
         {
            for(_loc7_ in _loc4_)
            {
               _loc2_ = this.starts[_loc7_];
               _loc2_.state = _loc4_[_loc7_];
            }
         }
         if(_loc5_)
         {
            for(_loc8_ in _loc5_)
            {
               _loc2_ = this.trays[_loc8_][0] as AstrolabeNode;
               _loc2_.state = _loc5_[_loc8_];
            }
         }
      }
      
      private function _initStarConfig() : void
      {
         var _loc3_:Vector.<String> = null;
         var _loc4_:XML = null;
         var _loc7_:* = 0;
         var _loc8_:Array = null;
         var _loc9_:XML = null;
         var _loc10_:int = 0;
         var _loc11_:* = 0;
         var _loc12_:* = 0;
         var _loc14_:XML = null;
         var _loc15_:* = 0;
         var _loc17_:XML = null;
         var _loc1_:XMLList = XmlManager.starattri.starattri;
         var _loc2_:int = _loc1_.length();
         this._attrs = new Vector.<Vector.<String>>(_loc2_,true);
         this._attrByID = new Dictionary();
         var _loc5_:int = 0;
         while(_loc5_ < _loc2_)
         {
            _loc4_ = _loc1_[_loc5_];
            _loc3_ = Vector.<String>([String(_loc4_.@ID),String(_loc4_.@name),String(_loc4_.@rate),String(_loc4_.@factor),String(_loc4_.@br),String(_loc4_.@decimal),String(_loc4_.@order)]);
            _loc3_.fixed = true;
            this._attrs[_loc5_] = _loc3_;
            this._attrByID[_loc3_[0]] = _loc3_;
            _loc5_++;
         }
         var _loc6_:XMLList = XmlManager.starts.stars;
         this._mainAddAllConfig = new Dictionary();
         this._giftAddAllConfig = new Dictionary();
         _loc7_ = int(_loc6_.length() - 1);
         while(_loc7_ > -1)
         {
            _loc9_ = _loc6_[_loc7_];
            _loc10_ = _loc9_.attributes().length();
            _loc8_ = [];
            _loc11_ = _loc10_;
            while(_loc11_ > 0)
            {
               if(Boolean(_loc9_.attribute("astAttr" + _loc11_).length()) && String(_loc9_.attribute("astAttr" + _loc11_)) != "")
               {
                  _loc8_[_loc8_.length] = [String(_loc9_.attribute("astAttr" + _loc11_)),String(_loc9_.attribute("astAttr" + _loc11_ + "Value"))];
               }
               _loc11_--;
            }
            if(int(_loc9_.@isMain))
            {
               this._mainAddAllConfig[String(_loc9_.@astId)] = _loc8_;
            }
            else
            {
               this._giftAddAllConfig[String(_loc9_.@astId)] = _loc8_;
            }
            _loc7_--;
         }
         var _loc13_:XMLList = XmlManager.stargift.stargift;
         this._giftFac = new Dictionary();
         _loc12_ = int(_loc13_.length() - 1);
         while(_loc12_ > -1)
         {
            _loc14_ = _loc13_[_loc12_];
            this._giftFac[String(_loc14_.@giftID)] = [String(_loc14_.@phyattFac),String(_loc14_.@phydefFac),String(_loc14_.@ultattFac),String(_loc14_.@ultdefFac),String(_loc14_.@magattFac),String(_loc14_.@magdefFac)];
            _loc12_--;
         }
         this._giftNameInfo = new Dictionary();
         var _loc16_:XMLList = XmlManager.trayDower.trayDower;
         _loc15_ = int(_loc16_.length() - 1);
         while(_loc15_ > -1)
         {
            _loc17_ = _loc16_[_loc15_];
            this._giftNameInfo[String(_loc17_.@giftastID)] = [String(_loc17_.@name),String(_loc17_.@info)];
            _loc15_--;
         }
      }
      
      private function _initMainStar() : void
      {
         var _loc3_:int = 0;
         var _loc4_:* = 0;
         var _loc5_:Array = null;
         this._mainAddAll = new Dictionary();
         var _loc1_:XMLList = XmlManager.trayMain.trayMain;
         var _loc2_:int = _loc1_.length();
         this._mainIDGroupAll = [];
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc5_ = String(_loc1_[_loc3_].@mainIDGroup).split(",");
            this._mainIDGroupAll = this._mainIDGroupAll.concat(_loc5_);
            _loc3_++;
         }
         if(this._mainLevel)
         {
            _loc4_ = int(this._mainLevel - 1);
            while(_loc4_ > -1)
            {
               this.mainAttrAdd = this._mainIDGroupAll[_loc4_];
               _loc4_--;
            }
         }
      }
      
      public function set mainAttrAdd(param1:String) : void
      {
         this._attrAdd(param1,this._mainAddAllConfig,this._mainAddAll);
      }
      
      public function initCurrentGift(param1:String) : void
      {
         var _loc2_:* = 0;
         var _loc3_:Vector.<AstrolabeNode> = null;
         var _loc4_:AstrolabeNode = null;
         if(this._giftAddAll == null)
         {
            this._giftAddAll = new Dictionary();
         }
         if(int(param1) > 1)
         {
            this._giftAddAll[String(param1)] = new Dictionary();
            _loc3_ = this._trays[param1];
            _loc2_ = int(_loc3_.length - 1);
            while(_loc2_ > -1)
            {
               _loc4_ = _loc3_[_loc2_];
               if(_loc4_.level)
               {
                  this._attrAdd(String(_loc4_.id),this._giftAddAllConfig,this._giftAddAll[String(param1)],_loc4_.level);
               }
               _loc2_--;
            }
         }
      }
      
      public function set giftAttrAdd(param1:AstrolabeNode) : void
      {
         this._attrAdd(String(param1.id),this._giftAddAllConfig,this._giftAddAll[String(param1.trayID)]);
      }
      
      private function _attrAdd(param1:String, param2:Dictionary, param3:Dictionary, param4:int = 1) : void
      {
         var _loc7_:* = 0;
         var _loc8_:String = null;
         var _loc9_:Number = NaN;
         var _loc10_:Dictionary = null;
         var _loc11_:Number = NaN;
         var _loc5_:Array = param2[param1];
         var _loc6_:int = int(_loc5_.length);
         _loc7_ = int(_loc6_ - 1);
         while(_loc7_ > -1)
         {
            if(int(_loc8_) == 4)
            {
               1 + 1;
            }
            _loc8_ = _loc5_[_loc7_][0];
            _loc9_ = Number(_loc5_[_loc7_][1]) * param4;
            _loc10_ = param3["dicValues"];
            if(!_loc10_)
            {
               param3["dicValues"] = _loc10_ = new Dictionary();
            }
            _loc11_ = _loc10_[_loc8_] ? Number(_loc10_[_loc8_]) : 0;
            if(param3[_loc8_])
            {
               param3[_loc8_] = this.getfiniteDecimals((_loc11_ + _loc9_) / Number(this._attrByID[_loc8_][3]),Number(this._attrByID[_loc8_][5]));
            }
            else
            {
               param3[_loc8_] = this.getfiniteDecimals(_loc9_ / Number(this._attrByID[_loc8_][3]),Number(this._attrByID[_loc8_][5]));
            }
            _loc11_ += _loc9_;
            _loc10_[_loc8_] = _loc11_;
            _loc7_--;
         }
      }
      
      private function parseXml() : void
      {
         var _loc1_:XML = null;
         var _loc2_:AstrolabeNode = null;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc5_:Array = null;
         var _loc6_:Vector.<AstrolabeNode> = null;
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         var _loc10_:Array = null;
         this._mainMaxLevel = 0;
         for each(_loc1_ in XmlManager.trayMain.children())
         {
            _loc3_ = String(_loc1_.@mainIDGroup).split(",");
            this._mainMaxLevel += _loc3_.length;
         }
         for each(_loc1_ in XmlManager.starts.children())
         {
            if(int(_loc1_.@isMain) != 1)
            {
               _loc2_ = new AstrolabeNode(_loc1_.@astId,_loc1_.@trayId);
               this.starts[_loc2_.id] = _loc2_;
            }
         }
         for each(_loc1_ in XmlManager.trayDower.children())
         {
            if(_loc1_.@giftGroupID.toString() != "")
            {
               _loc4_ = _loc1_.@giftGroupID.toString().split(",");
               _loc5_ = _loc1_.@point.toString().split(",");
               _loc6_ = new Vector.<AstrolabeNode>();
               this.trays[int(_loc1_.@giftastID)] = _loc6_;
               for(_loc7_ in _loc4_)
               {
                  _loc8_ = _loc4_[_loc7_];
                  _loc9_ = _loc5_[_loc7_];
                  _loc10_ = String(_loc9_).split("|");
                  _loc2_ = this.starts[int(_loc8_)];
                  _loc2_.x = _loc10_[0];
                  _loc2_.y = _loc10_[1];
                  _loc6_.push(_loc2_);
               }
            }
         }
      }
      
      public function hadOpenDower() : Boolean
      {
         var _loc1_:Vector.<AstrolabeNode> = null;
         for each(_loc1_ in this._trays)
         {
            if(_loc1_.length)
            {
               if(_loc1_[0].state != AstrolabeConst.NOT_ACTIVE)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function get isMaxLevel() : Boolean
      {
         return this._mainMaxLevel == this._mainLevel;
      }
      
      public function updateStarts(param1:Object) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:AstrolabeNode = null;
         if(param1)
         {
            for(_loc2_ in param1)
            {
               _loc3_ = this.starts[_loc2_];
               _loc3_.state = param1[_loc2_];
            }
         }
      }
      
      public function updateTrays(param1:Object) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:AstrolabeNode = null;
         if(param1)
         {
            for(_loc2_ in param1)
            {
               _loc3_ = this.trays[_loc2_][0];
               _loc3_.state = param1[_loc2_];
            }
         }
      }
      
      public function updateStartsLevel(param1:Object) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:AstrolabeNode = null;
         if(param1)
         {
            for(_loc2_ in param1)
            {
               _loc3_ = this.starts[_loc2_];
               _loc3_.level = param1[_loc2_];
            }
         }
      }
      
      public function resetStartsToZero(param1:Object) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:AstrolabeNode = null;
         if(param1)
         {
            for(_loc2_ in param1)
            {
               _loc3_ = this.starts[_loc2_];
               _loc3_.level = 0;
            }
         }
      }
      
      public function get mainLevel() : int
      {
         return this._mainLevel;
      }
      
      public function set mainLevel(param1:int) : void
      {
         this._mainLevel = param1;
      }
      
      public function get starts() : Dictionary
      {
         return this._starts;
      }
      
      public function get trays() : Dictionary
      {
         return this._trays;
      }
      
      public function get currentTrayId() : int
      {
         return this._currentTrayId;
      }
      
      public function set currentTrayId(param1:int) : void
      {
         this._currentTrayId = param1;
      }
      
      public function get activeSkill() : Boolean
      {
         return this._activeSkill;
      }
      
      public function set activeSkill(param1:Boolean) : void
      {
         this._activeSkill = param1;
      }
      
      public function get bellyCount() : int
      {
         return this._bellyCount;
      }
      
      public function set bellyCount(param1:int) : void
      {
         this._bellyCount = param1;
      }
      
      public function get goldCount() : int
      {
         return this._goldCount;
      }
      
      public function set goldCount(param1:int) : void
      {
         this._goldCount = param1;
      }
      
      public function get stone() : int
      {
         return this._stone;
      }
      
      public function set stone(param1:int) : void
      {
         this._stone = param1;
      }
      
      public function get mainMaxLevel() : int
      {
         return this._mainMaxLevel;
      }
      
      public function set mainMaxLevel(param1:int) : void
      {
         this._mainMaxLevel = param1;
      }
      
      public function get attrs() : Vector.<Vector.<String>>
      {
         return this._attrs;
      }
      
      public function get couldTake() : Boolean
      {
         return this._couldTake;
      }
      
      public function set couldTake(param1:Boolean) : void
      {
         this._couldTake = param1;
      }
      
      public function get attrByID() : Dictionary
      {
         return this._attrByID;
      }
      
      public function get mainAddAll() : Dictionary
      {
         return this._mainAddAll;
      }
      
      public function getfiniteDecimals(param1:Number, param2:int, param3:Boolean = true) : String
      {
         var _loc5_:String = null;
         var _loc7_:* = 0;
         if(param1 == 6.9 || param1 == 6.8)
         {
            1 + 1;
         }
         var _loc4_:Array = String(param1).split(".");
         var _loc6_:String = _loc4_[0];
         if(_loc4_.length == 2)
         {
            _loc5_ = String(_loc4_[1]).substr(0,param2);
            if(param3)
            {
               _loc7_ = int(_loc5_.length - 1);
               while(_loc7_ > -1)
               {
                  if(_loc5_.charAt(_loc7_) != "0")
                  {
                     break;
                  }
                  _loc5_ = _loc5_.slice(0,_loc7_);
                  _loc7_--;
               }
            }
            if(_loc5_.length)
            {
               _loc6_ += "." + _loc5_;
            }
         }
         return _loc6_;
      }
      
      public function get mainIDGroupAll() : Array
      {
         return this._mainIDGroupAll;
      }
      
      public function get giftAddAll() : Dictionary
      {
         return this._giftAddAll;
      }
      
      public function get giftFac() : Dictionary
      {
         return this._giftFac;
      }
      
      public function get giftNameInfo() : Dictionary
      {
         return this._giftNameInfo;
      }
      
      public function getAlertAgainNo(param1:String) : Boolean
      {
         var alertAgainNoFun:Function = null;
         var onlyName:String = param1;
         alertAgainNoFun = function(param1:*, param2:int, param3:Array):Boolean
         {
            return param1 == onlyName;
         };
         var againNo:Boolean = this._alertAgainNo.some(alertAgainNoFun);
         return againNo;
      }
      
      public function setAlertAgainNo(param1:String) : void
      {
         if(this._alertAgainNo == null)
         {
            this._alertAgainNo = [];
         }
         this._alertAgainNo[this._alertAgainNo.length] = param1;
      }
      
      public function get alertAgainNo() : Array
      {
         return this._alertAgainNo;
      }
   }
}

