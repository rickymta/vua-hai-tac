package game.data.group
{
   import flash.events.Event;
   import game.clientTrace;
   import game.data.BindableData;
   import game.data.MainData;
   import game.data.formation.FormationData;
   import game.data.openSwitch.OpenSwitchData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.items.framework.items.ElementItem;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.Item;
   import game.items.framework.items.TreasureItem;
   import game.manager.XmlManager;
   import game.modules.user.mediator.HeroesPropertyMediator;
   import game.modules.user.model.FightingCapacityChangeADT;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.net.NetConst;
   import game.ns.hpq_ns;
   import game.xmlParsers.underGround.UnderGroundBidXmlManager;
   import mmo.Config;
   import mmo.ui.control.PopUpCenter;
   import mx.events.PropertyChangeEvent;
   import util.openModule;
   
   public class GroupData extends BindableData
   {
      
      private var _changedHero:HeroDetailData;
      
      private var _list:Array = [];
      
      private var _roleModle:HeroDetailData;
      
      private var _maxRecruitHeroData:HeroMaxRecruitHeroData;
      
      private var _allHeroesfightingCapacity:uint;
      
      public const baseHeroMaxNum:uint = 10;
      
      private var _numUnavailable:uint;
      
      public var maxHeroNum:int = 10;
      
      public function GroupData()
      {
         super();
      }
      
      [Bindable(event="propertyChange")]
      public function get changedHero() : HeroDetailData
      {
         return this._changedHero;
      }
      
      private function set _1651168050changedHero(param1:HeroDetailData) : void
      {
         this._changedHero = param1;
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_HEROS_GETRECRUITHEROES;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:HeroDetailData = null;
         while(this._list.length)
         {
            this._list.pop();
         }
         for(_loc2_ in param1)
         {
            _loc3_ = new HeroDetailData(param1[_loc2_],null,false);
            this.addHero(_loc3_);
            _loc3_.refreshData();
         }
         this.checkDenpendsData();
         if(this._roleModle == null)
         {
            Config.clientDebug && PopUpCenter.alertWin("GroupData->后端问题->没有主角模型::bug id : 2012-2-6 15:56:06");
         }
      }
      
      public function get list() : Array
      {
         return this._list.slice();
      }
      
      public function get idList() : Vector.<uint>
      {
         var _loc1_:Vector.<uint> = new Vector.<uint>();
         var _loc2_:int = int(this._list.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_.push((this._list[_loc3_] as HeroDetailData).hid);
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function get htidList() : Vector.<uint>
      {
         var _loc1_:Vector.<uint> = new Vector.<uint>();
         var _loc2_:int = int(this._list.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_.push((this._list[_loc3_] as HeroDetailData).htid);
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function get heroListWithoutRoleHero() : Array
      {
         var _loc1_:Array = this._list.slice();
         _loc1_.splice(_loc1_.indexOf(this.roleModle),1);
         return _loc1_;
      }
      
      public function getHeroidList(param1:uint, param2:uint) : Vector.<uint>
      {
         var _loc3_:Vector.<uint> = new Vector.<uint>();
         var _loc4_:int = int(this._list.length);
         var _loc5_:uint = 0;
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            if(_loc6_ >= param1 && _loc6_ <= param1 - 1 + param2)
            {
               _loc3_.push((this._list[_loc6_] as HeroDetailData).hid);
            }
            _loc6_++;
         }
         return _loc3_;
      }
      
      public function getHeroidObjectList(param1:uint, param2:uint) : Vector.<Object>
      {
         var _loc3_:Vector.<Object> = new Vector.<Object>();
         var _loc4_:int = int(this._list.length);
         var _loc5_:uint = 0;
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            if(_loc6_ >= param1 && _loc6_ <= param1 - 1 + param2)
            {
               _loc3_.push((this._list[_loc6_] as HeroDetailData).hid);
            }
            _loc6_++;
         }
         return _loc3_;
      }
      
      public function getHerohtidList(param1:uint, param2:uint) : Vector.<Object>
      {
         var _loc3_:Vector.<Object> = new Vector.<Object>();
         var _loc4_:int = int(this._list.length);
         var _loc5_:uint = 0;
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            if(_loc6_ >= param1 && _loc6_ <= param1 - 1 + param2)
            {
               _loc3_.push((this._list[_loc6_] as HeroDetailData).htid);
            }
            _loc6_++;
         }
         return _loc3_;
      }
      
      public function getHeroList(param1:uint, param2:uint) : Vector.<HeroDetailData>
      {
         var _loc3_:Vector.<HeroDetailData> = new Vector.<HeroDetailData>();
         var _loc4_:int = int(this._list.length);
         var _loc5_:uint = 0;
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            if(_loc6_ >= param1 && _loc6_ <= param1 - 1 + param2)
            {
               _loc3_.push(this._list[_loc6_]);
            }
            _loc6_++;
         }
         return _loc3_;
      }
      
      public function swapHeors(param1:int, param2:int) : void
      {
         var _loc3_:* = this._list[param1];
         this._list[param1] = this._list[param2];
         this._list[param2] = _loc3_;
      }
      
      public function swapHeorEquipWithClass(param1:uint, param2:uint, param3:int) : void
      {
         var _loc6_:Equipment = null;
         var _loc7_:Equipment = null;
         var _loc4_:HeroDetailData = this.getHeroDataByHeroID(param1);
         var _loc5_:HeroDetailData = this.getHeroDataByHeroID(param2);
         if(Boolean(_loc4_) && Boolean(_loc5_))
         {
            _loc6_ = _loc4_.getEquipmentAt(param3) as Equipment;
            _loc7_ = _loc5_.getEquipmentAt(param3) as Equipment;
            _loc4_.setEquipmentAt(_loc7_,param3);
            _loc5_.setEquipmentAt(_loc6_,param3);
         }
      }
      
      public function swapHeorTreasureWithClass(param1:uint, param2:uint, param3:int) : void
      {
         var _loc6_:TreasureItem = null;
         var _loc7_:TreasureItem = null;
         var _loc4_:HeroDetailData = this.getHeroDataByHeroID(param1);
         var _loc5_:HeroDetailData = this.getHeroDataByHeroID(param2);
         if(Boolean(_loc4_) && Boolean(_loc5_))
         {
            _loc6_ = _loc4_.getTreasureAt(param3) as TreasureItem;
            _loc7_ = _loc5_.getTreasureAt(param3) as TreasureItem;
            _loc4_.setTreasureAt(_loc7_,param3);
            _loc5_.setTreasureAt(_loc6_,param3);
         }
      }
      
      public function swapHeorElementWithClass(param1:uint, param2:uint, param3:int) : void
      {
         var _loc6_:ElementItem = null;
         var _loc7_:ElementItem = null;
         var _loc4_:HeroDetailData = this.getHeroDataByHeroID(param1);
         var _loc5_:HeroDetailData = this.getHeroDataByHeroID(param2);
         if(Boolean(_loc4_) && Boolean(_loc5_))
         {
            _loc6_ = _loc4_.getElementAt(param3) as ElementItem;
            _loc7_ = _loc5_.getElementAt(param3) as ElementItem;
            _loc4_.setElementAt(_loc7_,param3);
            _loc5_.setElementAt(_loc6_,param3);
         }
      }
      
      public function getNextHeroSlotIndex() : uint
      {
         return this.maxHeroNum - this.baseHeroMaxNum;
      }
      
      public function swapHeorAllEquip(param1:uint, param2:uint) : void
      {
         var _loc5_:int = 0;
         var _loc3_:HeroDetailData = this.getHeroDataByHeroID(param1);
         var _loc4_:HeroDetailData = this.getHeroDataByHeroID(param2);
         _loc3_.releaseBind();
         _loc4_.releaseBind();
         if(Boolean(_loc3_) && Boolean(_loc4_))
         {
            _loc5_ = 1;
            while(_loc5_ <= 8)
            {
               this.swapHeorEquipWithClass(param1,param2,_loc5_);
               _loc5_++;
            }
         }
      }
      
      public function swapHeorAllTreasure(param1:uint, param2:uint) : void
      {
         var _loc5_:int = 0;
         var _loc3_:HeroDetailData = this.getHeroDataByHeroID(param1);
         var _loc4_:HeroDetailData = this.getHeroDataByHeroID(param2);
         _loc3_.releaseBind();
         _loc4_.releaseBind();
         if(Boolean(_loc3_) && Boolean(_loc4_))
         {
            _loc5_ = 1;
            while(_loc5_ <= 6)
            {
               this.swapHeorTreasureWithClass(param1,param2,_loc5_);
               _loc5_++;
            }
         }
      }
      
      public function swapHeorAllElement(param1:uint, param2:uint) : void
      {
         var _loc5_:int = 0;
         var _loc3_:HeroDetailData = this.getHeroDataByHeroID(param1);
         var _loc4_:HeroDetailData = this.getHeroDataByHeroID(param2);
         _loc3_.releaseBind();
         _loc4_.releaseBind();
         if(Boolean(_loc3_) && Boolean(_loc4_))
         {
            _loc5_ = 1;
            while(_loc5_ <= 8)
            {
               this.swapHeorElementWithClass(param1,param2,_loc5_);
               _loc5_++;
            }
         }
      }
      
      public function xinChunGe() : void
      {
         var _loc3_:HeroDetailData = null;
         this.reCaculateAllHeroData();
         var _loc1_:int = int(this.list.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = this.list[_loc2_];
            _loc3_.curHp = _loc3_.maxHp;
            _loc2_++;
         }
      }
      
      public function isEquipCanExchange(param1:uint, param2:uint, param3:int) : Boolean
      {
         var _loc6_:game.items.framework.items.Item = null;
         var _loc7_:game.items.framework.items.Item = null;
         var _loc4_:HeroDetailData = this.getHeroDataByHeroID(param1);
         var _loc5_:HeroDetailData = this.getHeroDataByHeroID(param2);
         if(Boolean(_loc4_) && Boolean(_loc5_))
         {
            _loc6_ = _loc4_.getEquipmentAt(param3);
            _loc7_ = _loc5_.getEquipmentAt(param3);
         }
         return this.checkItemCanChange(_loc6_,_loc7_,_loc4_,_loc5_);
      }
      
      public function isTreasureCanExchange(param1:uint, param2:uint, param3:int) : Boolean
      {
         var _loc6_:game.items.framework.items.Item = null;
         var _loc7_:game.items.framework.items.Item = null;
         var _loc4_:HeroDetailData = this.getHeroDataByHeroID(param1);
         var _loc5_:HeroDetailData = this.getHeroDataByHeroID(param2);
         if(Boolean(_loc4_) && Boolean(_loc5_))
         {
            _loc6_ = _loc4_.getTreasureAt(param3);
            _loc7_ = _loc5_.getTreasureAt(param3);
         }
         return this.checkItemCanChange(_loc6_,_loc7_,_loc4_,_loc5_);
      }
      
      public function isAllEquipCanExchange(param1:uint, param2:uint) : Boolean
      {
         if(this.isEquipCanExchange(param1,param2,1) && this.isEquipCanExchange(param1,param2,2) && this.isEquipCanExchange(param1,param2,3) && this.isEquipCanExchange(param1,param2,4) && this.isEquipCanExchange(param1,param2,5) && this.isEquipCanExchange(param1,param2,6) && this.isEquipCanExchange(param1,param2,7) && this.isEquipCanExchange(param1,param2,8))
         {
            return true;
         }
         return false;
      }
      
      public function isElementCanExchange(param1:uint, param2:uint, param3:int) : Boolean
      {
         var _loc6_:game.items.framework.items.Item = null;
         var _loc7_:game.items.framework.items.Item = null;
         var _loc4_:HeroDetailData = this.getHeroDataByHeroID(param1);
         var _loc5_:HeroDetailData = this.getHeroDataByHeroID(param2);
         if(Boolean(_loc4_) && Boolean(_loc5_))
         {
            _loc6_ = _loc4_.getElementAt(param3);
            _loc7_ = _loc5_.getElementAt(param3);
         }
         return this.checkItemCanChange(_loc6_,_loc7_,_loc4_,_loc5_);
      }
      
      public function isAllTreasureCanExchange(param1:uint, param2:uint) : Boolean
      {
         if(this.isTreasureCanExchange(param1,param2,1) && this.isTreasureCanExchange(param1,param2,2) && this.isTreasureCanExchange(param1,param2,3) && this.isTreasureCanExchange(param1,param2,4) && this.isTreasureCanExchange(param1,param2,5) && this.isTreasureCanExchange(param1,param2,6))
         {
            return true;
         }
         return false;
      }
      
      public function isAllElementCanExchange(param1:uint, param2:uint) : Boolean
      {
         if(this.isElementCanExchange(param1,param2,1) && this.isElementCanExchange(param1,param2,2) && this.isElementCanExchange(param1,param2,3) && this.isElementCanExchange(param1,param2,4) && this.isElementCanExchange(param1,param2,5) && this.isElementCanExchange(param1,param2,6) && this.isElementCanExchange(param1,param2,7) && this.isElementCanExchange(param1,param2,8))
         {
            return true;
         }
         return false;
      }
      
      public function indexHeroByid(param1:uint) : HeroDetailData
      {
         var _loc2_:int = int(this._list.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if((this._list[_loc3_] as HeroDetailData).hid == param1)
            {
               return this._list[_loc3_] as HeroDetailData;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function reCaculateAllHeroData() : void
      {
         var _loc3_:HeroDetailData = null;
         var _loc1_:int = int(this.list.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = this.list[_loc2_];
            _loc3_.refreshData();
            _loc2_++;
         }
      }
      
      public function refreshHeroDataByIDList(param1:Vector.<uint>) : void
      {
         var _loc4_:uint = 0;
         var _loc5_:HeroDetailData = null;
         var _loc2_:int = int(param1.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = param1[_loc3_];
            _loc5_ = this.indexHeroByid(_loc4_);
            if(_loc5_)
            {
               _loc5_.refreshData();
            }
            _loc3_++;
         }
      }
      
      public function removeHeroByid(param1:uint) : void
      {
         var _loc2_:HeroDetailData = this.indexHeroByid(param1);
         this.removeHero(_loc2_);
      }
      
      public function removeHero(param1:HeroDetailData) : void
      {
         var _loc2_:int = 0;
         if(Boolean(param1) && !param1.isRole)
         {
            _loc2_ = this._list.indexOf(param1);
            if(_loc2_ != -1)
            {
               this._list.splice(_loc2_,1)[0];
               if(this.changedHero == param1)
               {
                  this.changedHero = null;
               }
               else
               {
                  this.changedHero = param1;
               }
               return;
            }
            throw new Error("指定的HeroData不在当前Group中");
         }
         Config.clientDebug && PopUpCenter.alertWin("GroupData->前端问题->不能移除主角数据" + param1.hid + "," + param1.name + "::bug id : 2012-2-6 15:40:05");
         throw new Error("GroupData->前端问题->不能移除主角数据" + param1.hid + "," + param1.name + "::bug id : 2012-2-6 15:40:05");
      }
      
      public function hasHero(param1:HeroDetailData) : Boolean
      {
         return this._list.indexOf(param1) != -1;
      }
      
      public function hasHeroByHtid(param1:uint) : Boolean
      {
         return this.indexHeroByHtid(param1) != null;
      }
      
      public function hasAllHero(param1:uint) : Boolean
      {
         var xml:XML = null;
         var afterHtid:int = 0;
         var i:int = 0;
         var data:HeroDetailData = null;
         var htid:uint = param1;
         var len:uint = this.list.length;
         xml = XmlManager.soulTransferConfig.children().(@needHeroTid == htid)[0];
         afterHtid = xml == null ? 0 : int(xml.@afterTransferTid);
         i = 0;
         while(i < len)
         {
            data = this._list[i] as HeroDetailData;
            if(data)
            {
               if(data.htid == htid || data.htid == afterHtid)
               {
                  return true;
               }
            }
            i++;
         }
         return false;
      }
      
      public function indexHeroByHtid(param1:uint) : HeroDetailData
      {
         var _loc3_:HeroDetailData = null;
         var _loc5_:HeroDetailData = null;
         var _loc2_:uint = this.list.length;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = this._list[_loc4_] as HeroDetailData;
            if((Boolean(_loc5_)) && param1 == _loc5_.htid)
            {
               _loc3_ = _loc5_;
               break;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public function addHero(param1:HeroDetailData) : void
      {
         if(this.checkHasHero(param1.htid))
         {
            return;
         }
         this._list.push(param1);
         if(this.changedHero == param1)
         {
            this.changedHero = null;
         }
         else
         {
            this.changedHero = param1;
         }
         if(Boolean(this.changedHero) && this.changedHero.isRole)
         {
            this._roleModle = this.changedHero;
         }
      }
      
      private function checkItemCanChange(param1:game.items.framework.items.Item, param2:game.items.framework.items.Item, param3:HeroData, param4:HeroData) : Boolean
      {
         var _loc5_:int = 1;
         var _loc6_:int = 1;
         var _loc7_:int = 999;
         var _loc8_:int = 999;
         if(!param1 && !param2)
         {
            return true;
         }
         if(param1)
         {
            _loc5_ = int(param1.template["lvLimit"]);
            _loc7_ = int(param1.template["equip_needRebirthNum"]);
         }
         if(param2)
         {
            _loc6_ = int(param2.template["lvLimit"]);
            _loc8_ = int(param2.template["equip_needRebirthNum"]);
         }
         if((_loc5_ <= param4.level || _loc7_ <= param4.rebirthNum) && (_loc6_ <= param3.level || _loc8_ <= param3.rebirthNum))
         {
            return true;
         }
         return false;
      }
      
      private function checkHasHero(param1:int) : Boolean
      {
         var _loc2_:int = int(this._list.length);
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            if(HeroDetailData(this._list[_loc3_]).htid == param1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      protected function checkDenpendsData() : void
      {
         var _loc2_:BindableData = null;
         var _loc1_:Array = this.filterDateSourceByOpenSwitch(this.dependsDataList());
         for each(_loc2_ in _loc1_)
         {
            if(!_loc2_.available)
            {
               ++this._numUnavailable;
               _loc2_.addEventListener(BindableData.AVAILABLE,this.onAvailable);
               _loc2_.hpq_ns::initData();
            }
         }
      }
      
      private function onAvailable(param1:Event) : void
      {
         param1.target.removeEventListener(BindableData.AVAILABLE,this.onAvailable);
         if(--this._numUnavailable == 0)
         {
            this.onDependsDataComplete();
         }
      }
      
      private function filterDateSourceByOpenSwitch(param1:Array) : Array
      {
         var _loc3_:BindableData = null;
         var _loc2_:Array = [];
         for each(_loc3_ in param1)
         {
            if(this.checkOpenSwitchEnum(_loc3_))
            {
               _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
      
      private function checkOpenSwitchEnum(param1:BindableData) : Boolean
      {
         var _loc4_:int = 0;
         var _loc2_:OpenSwitchData = MainData.getInstance().openSwitchData;
         var _loc3_:Array = param1.getOpenSwitchEnums();
         for each(_loc4_ in _loc3_)
         {
            if(!_loc2_.isAlreadyOpen(_loc4_))
            {
               return false;
            }
         }
         return true;
      }
      
      private function onDependsDataComplete() : void
      {
         var _loc4_:HeroDetailData = null;
         var _loc5_:FightingCapacityChangeADT = null;
         var _loc1_:uint = this._list.length;
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc4_ = this.list[_loc2_];
            _loc4_.refreshData();
            _loc2_++;
         }
         openModule(ModuleName.module_UserInfoBox);
         var _loc3_:HeroesPropertyMediator = AppFacade.instance.retrieveMediator(HeroesPropertyMediator.NAME) as HeroesPropertyMediator;
         if(_loc3_)
         {
            _loc3_.fightingCapacityOldValue = this.caculateAllHeroesfightingCapacity();
            _loc5_ = new FightingCapacityChangeADT();
            _loc5_.changeTo = this._allHeroesfightingCapacity;
            _loc5_.useAnimation = true;
            AppFacade.instance.sendNotification(NoticeConst.FIGHT_CAPACITY_CHANGE,_loc5_);
         }
         AppFacade.instance.sendNotification(NoticeConst.GROUP_DATA_INI_COMPLETE);
      }
      
      public function numHeros() : int
      {
         return this._list.length;
      }
      
      public function getHeroDataByHeroID(param1:int) : HeroDetailData
      {
         var _loc2_:int = 0;
         while(_loc2_ < this._list.length)
         {
            if(this._list[_loc2_].hid == param1)
            {
               return this._list[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }
      
      public function addExpToAllHero(param1:Number) : void
      {
      }
      
      public function addExpToRecruitedHero(param1:Number) : void
      {
      }
      
      public function addExpToUnrecruitedHero(param1:Number) : void
      {
      }
      
      public function addExpTo(param1:uint, param2:Number, param3:uint) : void
      {
         var _loc5_:Boolean = false;
         var _loc4_:HeroDetailData = this.getHeroDataByHeroID(param1);
         if(_loc4_)
         {
            _loc4_.exp = param2;
            if(param3 != _loc4_.level)
            {
               _loc4_.level = param3;
            }
         }
      }
      
      public function caculateAllHeroesfightingCapacity() : uint
      {
         var _loc2_:HeroDetailData = null;
         var _loc3_:FormationData = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:uint = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc1_:uint = 0;
         clientTrace(MainData.getInstance().userData.available);
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(4) && MainData.getInstance().ownFormationsData.available)
         {
            _loc3_ = MainData.getInstance().ownFormationsData.getFormationDataByID(MainData.getInstance().userData.cur_formation);
            _loc4_ = int(_loc3_.heroList.length);
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               _loc6_ = uint(_loc3_.heroList[_loc5_]);
               _loc2_ = this.indexHeroByid(_loc6_);
               if(_loc2_)
               {
                  _loc1_ += _loc2_.fightingCapacity;
               }
               _loc5_++;
            }
         }
         else
         {
            _loc7_ = int(this.list.length);
            _loc8_ = 0;
            while(_loc8_ < _loc7_)
            {
               _loc2_ = this._list[_loc8_] as HeroDetailData;
               if(_loc2_)
               {
                  _loc1_ += _loc2_.fightingCapacity;
               }
               _loc8_++;
            }
         }
         this._allHeroesfightingCapacity = _loc1_;
         return _loc1_;
      }
      
      public function addExpValue(param1:uint, param2:Number, param3:uint) : void
      {
         var _loc4_:HeroDetailData = this.getHeroDataByHeroID(param1);
         if(_loc4_)
         {
            _loc4_.exp += param2;
            if(param3 != 0)
            {
               _loc4_.level += param3;
            }
         }
      }
      
      public function addRoleHeroExpTo(param1:Number, param2:uint) : void
      {
         if(this.roleModle)
         {
            this.addExpTo(this.roleModle.hid,param1,param2);
         }
      }
      
      public function addRoleHeroExpValue(param1:Number, param2:uint) : void
      {
         if(this.roleModle)
         {
            this.addExpValue(this.roleModle.hid,param1,param2);
         }
      }
      
      override public function get bindalbeProperties() : Array
      {
         return super.bindalbeProperties.concat(["changedHero"]);
      }
      
      public function get roleModle() : HeroDetailData
      {
         return this._roleModle;
      }
      
      override public function getOpenSwitchEnums() : Array
      {
         return [];
      }
      
      override public function dependsDataList() : Array
      {
         if(this._maxRecruitHeroData == null)
         {
            this._maxRecruitHeroData = new HeroMaxRecruitHeroData();
         }
         var _loc1_:Array = [MainData.getInstance().petGroupData,MainData.getInstance().techData,this._maxRecruitHeroData,MainData.getInstance().astrolabeData,MainData.getInstance().titeList,MainData.getInstance().fashionRoomData,MainData.getInstance().petDeputyData,MainData.getInstance().copetRoomData,MainData.getInstance().unionSkillData,MainData.getInstance().packPassWordLockData,MainData.getInstance().peakFightData];
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step4))
         {
            _loc1_.push(MainData.getInstance().ownFormationsData);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step16))
         {
            _loc1_.push(MainData.getInstance().petRoomData);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step56))
         {
            _loc1_.push(MainData.getInstance().seaSoulData);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step57))
         {
            _loc1_.push(MainData.getInstance().rideDecorationData);
            _loc1_.push(MainData.getInstance().rideHouseData);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step54))
         {
            _loc1_.push(MainData.getInstance().manlyData);
         }
         if(UnderGroundBidXmlManager.instance.isInActivie())
         {
            _loc1_.push(MainData.getInstance().underGroundData);
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step63))
         {
            _loc1_.push(MainData.getInstance().spiritGroupData);
            _loc1_.push(MainData.getInstance().spiritBookData);
         }
         return _loc1_;
      }
      
      public function openHeroSlotAt(param1:uint) : void
      {
         if(this._maxRecruitHeroData)
         {
            this._maxRecruitHeroData.extendMaxRecruitHeroNum(param1);
         }
      }
      
      public function get allHeroesfightingCapacity() : uint
      {
         return this._allHeroesfightingCapacity;
      }
      
      public function get canPreciouseInheritHeroes() : Vector.<HeroDetailData>
      {
         var _loc4_:HeroDetailData = null;
         var _loc1_:Vector.<HeroDetailData> = new Vector.<HeroDetailData>();
         var _loc2_:int = int(this.list.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this.list[_loc3_];
            if(!_loc4_.isRole)
            {
               _loc1_.push(_loc4_);
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function get canBePreciouseInheritHeroes() : Vector.<HeroDetailData>
      {
         var _loc4_:HeroDetailData = null;
         var _loc1_:Vector.<HeroDetailData> = new Vector.<HeroDetailData>();
         var _loc2_:int = int(this.list.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this.list[_loc3_];
            if(!_loc4_.isRole)
            {
               _loc1_.push(_loc4_);
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function get hasHeroCanPreciouseInherit() : Boolean
      {
         var _loc3_:HeroDetailData = null;
         var _loc1_:int = int(this.list.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = this.list[_loc2_];
            if(!_loc3_.heritage && !_loc3_.isRole)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function refreshOnFormation() : void
      {
         var _loc1_:Array = null;
         var _loc2_:HeroDetailData = null;
         var _loc3_:FormationData = null;
         var _loc4_:uint = 0;
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(4) && MainData.getInstance().ownFormationsData.available)
         {
            _loc3_ = MainData.getInstance().ownFormationsData.getFormationDataByID(MainData.getInstance().userData.cur_formation);
            _loc1_ = _loc3_.heroList;
         }
         if(!_loc1_)
         {
            this.reCaculateAllHeroData();
            return;
         }
         for each(_loc2_ in this.list)
         {
            _loc4_ = uint(_loc2_.hid);
            _loc2_ = this.indexHeroByid(_loc4_);
            if(_loc1_.indexOf(_loc2_.hid) != -1)
            {
               _loc2_.refreshData();
            }
            else
            {
               _loc2_.isNeedUpdate = true;
            }
         }
      }
      
      public function set changedHero(param1:HeroDetailData) : void
      {
         var _loc2_:Object = this.changedHero;
         if(_loc2_ !== param1)
         {
            this._1651168050changedHero = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"changedHero",_loc2_,param1));
            }
         }
      }
   }
}

