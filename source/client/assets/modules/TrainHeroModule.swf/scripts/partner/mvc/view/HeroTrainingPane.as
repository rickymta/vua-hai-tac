package partner.mvc.view
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.Environment;
   import game.data.MainData;
   import game.data.group.HeroData;
   import game.data.group.TrainingHeroData;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.events.PageNavigatorEvent;
   import game.manager.XmlManager;
   import mmo.ext.color.ColorLib;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISprite;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import partner.mvc.mc.HeroTrainingRoomMC;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class HeroTrainingPane extends UISprite implements IDropable
   {
      
      public static const OPENT_RAINING_SLOT:String = "openTrainSlot";
      
      public static const STOPTRAIN:String = "stopTrain";
      
      public static const RAPID:String = "rapid";
      
      public static const RAPID_TEN:String = "rapid_ten";
      
      public static const RAPIDBYGOLD:String = "rapidByGold";
      
      public static const SELECT_TRAINSLOT:String = "selectTrainSlot";
      
      public static const CHANGE_MODEL:String = "changeTrainModel";
      
      public static const CONTINUE_TRAIN:String = "continueTrain";
      
      public static const CLEARTRAINCD:String = "clearTrainCD";
      
      public static const UNFREEZE:String = "UNFREEZE";
      
      private const PAGE_PER_NUM:uint = 3;
      
      private var space:uint = 2;
      
      private var maxSlot:int;
      
      private var canUseSlot:int;
      
      public var _paneMC:HeroTrainingRoomMC;
      
      private var infoMCLists:Array;
      
      private var currentPage:uint;
      
      private var _heroesDataList:Array;
      
      private var _selectHero:int;
      
      private var _selectedMCPos:int = -1;
      
      private var timer:Timer;
      
      private var _second:Number;
      
      public var upgradeLvArr:Array = [];
      
      public var isCanUpgradeLvB:Boolean = false;
      
      public var nextLvGrade:int;
      
      public var nextLvTime:int;
      
      public var nextLvCost:int;
      
      public function HeroTrainingPane()
      {
         super();
         this._paneMC = new HeroTrainingRoomMC();
         addChild(this._paneMC);
         this.infoMCLists = [];
         this._heroesDataList = [];
         this._paneMC.btn_goldUpgrade.setToolTip(Globalization.getString("trainHero.1"));
         this.timer = new Timer(1000);
         this.timer.addEventListener(TimerEvent.TIMER,this.timerChange_Handler);
         this._paneMC.pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePage_Handler);
         this._paneMC.btn_cd.addEventListener(MouseEvent.CLICK,this.clearCDTime_Handler);
         this._paneMC.btn_goldUpgrade.addEventListener(MouseEvent.CLICK,this.rapidByGold_Handler);
         this._paneMC.btn_upgrade.addEventListener(MouseEvent.CLICK,this.rapid_Handler);
         this._paneMC.btn_upgrade_ten.addEventListener(MouseEvent.CLICK,this.rapid_ten_Handler);
         this.initPetTrainingList();
         this.initTrainRoomXml();
      }
      
      private function initTrainRoomXml() : void
      {
         var upgradeStr:String = null;
         var upgradeArr:Array = null;
         var t:int = 0;
         var curArr:Array = null;
         upgradeStr = XmlManager.trainHeroRoomXml.children().(@id == 3).attribute("upgrade");
         upgradeArr = upgradeStr.split(",");
         t = 0;
         while(t < upgradeArr.length)
         {
            curArr = String(upgradeArr[t]).split("|");
            this.upgradeLvArr.push(curArr);
            t++;
         }
      }
      
      private function rapid_ten_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent(RAPID_TEN,false,false,this._selectHero.toString()));
      }
      
      private function rapid_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent(RAPID,false,false,this._selectHero.toString()));
      }
      
      private function rapidByGold_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent(RAPIDBYGOLD,false,false,this._selectHero.toString()));
      }
      
      private function clearCDTime_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(CLEARTRAINCD));
      }
      
      private function changePage_Handler(param1:PageNavigatorEvent) : void
      {
         this.currentPage = param1.currentPage;
         this.refreshPageData(this._heroesDataList,this.currentPage);
      }
      
      private function refreshPageData(param1:Array, param2:uint) : void
      {
         var _loc5_:uint = 0;
         var _loc6_:TrainingHeroData = null;
         var _loc7_:HeroTrainingPosition = null;
         var _loc3_:uint = 0;
         this.hideTrainPositions();
         var _loc4_:uint = 0;
         while(_loc4_ < this.PAGE_PER_NUM)
         {
            _loc5_ = (param2 - 1) * this.PAGE_PER_NUM + _loc4_;
            _loc6_ = param1[_loc5_];
            _loc7_ = this.infoMCLists[_loc4_];
            _loc7_.resetInfo();
            if(_loc6_)
            {
               if(int(_loc6_.id) == this._selectHero)
               {
                  _loc7_.filters = [FilterLib.glow_inner_0xFF9900];
               }
               else
               {
                  _loc7_.filters = [];
               }
               _loc7_.visible = true;
               _loc7_.name = _loc6_.id.toString();
               HeroTrainingPosition(_loc7_).setData(_loc6_);
            }
            else
            {
               _loc7_.filters = [];
               if(_loc5_ <= this.canUseSlot - 1)
               {
                  HeroTrainingPosition(_loc7_).setTrainingPositionState(HeroTrainingPosition.STATE_OPEN_NONE);
                  _loc7_.visible = true;
               }
               else
               {
                  if(Environment.MAX_HERO_TRAINSLOT == this.canUseSlot)
                  {
                     return;
                  }
                  if(_loc3_ == 0)
                  {
                     _loc7_.visible = true;
                     HeroTrainingPosition(_loc7_).setTrainingPositionState(HeroTrainingPosition.STATE_UNOPEN);
                     _loc3_++;
                  }
               }
            }
            _loc4_++;
         }
      }
      
      private function hideTrainPositions() : void
      {
         var _loc1_:HeroTrainingPosition = null;
         for each(_loc1_ in this.infoMCLists)
         {
            _loc1_.visible = false;
         }
      }
      
      private function initPetTrainingList() : void
      {
         var _loc2_:HeroTrainingPosition = null;
         this._paneMC.heroPosList.lineMaxChildrenNumber = 1;
         this._paneMC.heroPosList.rowMaxChildrenNumber = this.PAGE_PER_NUM;
         this._paneMC.heroPosList.lineSpace = this.space;
         var _loc1_:uint = 0;
         while(_loc1_ < this.PAGE_PER_NUM)
         {
            _loc2_ = new HeroTrainingPosition();
            _loc2_.setTrainingPositionState(0);
            this._paneMC.heroPosList.addChild(_loc2_);
            this.infoMCLists.push(_loc2_);
            _loc2_.addEventListener(HeroTrainingPosition.CLICK_OVER,this.cancelTraining_Handler);
            _loc2_.addEventListener(HeroTrainingPosition.CLICK_TRAIN,this.trainHero_Handler);
            _loc2_.addEventListener(HeroTrainingPosition.CLICK_OPEN,this.openTrainingPosition_Handler);
            _loc2_.addEventListener(HeroTrainingPosition.CLICK_UPDATE,this.changeTrainModel_Handler);
            _loc2_.addEventListener(MouseEvent.CLICK,this.selectTrainSlot_Handler);
            _loc1_++;
         }
      }
      
      private function changeTrainModel_Handler(param1:DataEvent) : void
      {
         dispatchEvent(new DataEvent(CHANGE_MODEL,false,false,param1.data));
      }
      
      private function trainHero_Handler(param1:DataEvent) : void
      {
         dispatchEvent(new DataEvent(CONTINUE_TRAIN,false,false,param1.data));
      }
      
      private function selectTrainSlot_Handler(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         param1.stopImmediatePropagation();
         _loc2_ = this._selectedMCPos % 3;
         this._selectedMCPos > -1 && (this.infoMCLists[_loc2_].filters = []);
         _loc2_ = this.infoMCLists.indexOf(param1.currentTarget);
         this._selectedMCPos = this.PAGE_PER_NUM * (this.currentPage - 1) + _loc2_;
         if(this._heroesDataList[this._selectedMCPos])
         {
            this.infoMCLists[_loc2_].filters = [FilterLib.glow_inner_0xFF9900];
            this._selectHero = int(TrainingHeroData(this._heroesDataList[this._selectedMCPos]).id);
            dispatchEvent(new DataEvent(SELECT_TRAINSLOT,false,false,this._selectHero.toString()));
         }
         else
         {
            this._selectHero = 0;
         }
      }
      
      private function openTrainingPosition_Handler(param1:Event) : void
      {
         dispatchEvent(new Event(OPENT_RAINING_SLOT));
      }
      
      private function cancelTraining_Handler(param1:DataEvent) : void
      {
         dispatchEvent(new DataEvent(STOPTRAIN,false,false,param1.data));
      }
      
      public function setData(param1:Array, param2:int, param3:int, param4:Boolean) : void
      {
         this.maxSlot = param2;
         this.canUseSlot = param3;
         this._paneMC.txt_posNum.text = param3 + "/" + param2;
         this._heroesDataList = param1;
         this.currentPage = 1;
         this._paneMC.btn_goldUpgrade.visible = param4;
         this._paneMC.txt_costGold.visible = param4;
         if(param4)
         {
            this._paneMC.btn_upgrade_ten.x = this._paneMC.btn_upgrade.x = 152;
         }
         else
         {
            this._paneMC.btn_upgrade_ten.x = this._paneMC.btn_upgrade.x = 202;
         }
         if(param3 == Environment.MAX_HERO_TRAINSLOT)
         {
            this._paneMC.pageBtn.init(this.currentPage,Math.ceil(param3 / this.PAGE_PER_NUM));
         }
         else
         {
            this._paneMC.pageBtn.init(this.currentPage,Math.ceil((param3 + 1) / this.PAGE_PER_NUM));
         }
         this.refreshPageData(this._heroesDataList,this.currentPage);
      }
      
      public function updateTraingHero(param1:Array, param2:int, param3:int) : void
      {
         if(this._heroesDataList.length < param1.length)
         {
            this.currentPage = Math.ceil(param1.length / this.PAGE_PER_NUM);
         }
         this._heroesDataList = param1;
         this.canUseSlot = param3;
         this._paneMC.txt_posNum.text = param3 + "/" + param2;
         this._paneMC.pageBtn.init(this.currentPage,Math.ceil((param3 + 1) / this.PAGE_PER_NUM));
         this.refreshPageData(this._heroesDataList,this.currentPage);
      }
      
      public function updateHeroInfo(param1:int, param2:Boolean = false) : void
      {
         var _loc4_:int = 0;
         var _loc5_:uint = 0;
         var _loc3_:HeroTrainingPosition = this._paneMC.heroPosList.getChildByName(param1.toString()) as HeroTrainingPosition;
         if(_loc3_)
         {
            _loc4_ = this.infoMCLists.indexOf(_loc3_);
            _loc5_ = (this.currentPage - 1) * this.PAGE_PER_NUM + _loc4_;
            if(Boolean(this._heroesDataList[_loc5_]) && TrainingHeroData(this._heroesDataList[_loc5_]).id == param1)
            {
               HeroTrainingPosition(_loc3_).setData(this._heroesDataList[_loc5_],param2);
            }
         }
      }
      
      public function setRapidData(param1:Object) : void
      {
         this._paneMC.txt_costFood.text = param1.cost_resources;
         this._paneMC.txt_getExp.text = param1.get_exp;
         this._paneMC.txt_getTenExp.text = String(int(param1.get_exp) * 10);
         this._paneMC.txt_costGold.text = StringUtil.substitute(Globalization.getString("trainHero.4"),param1.cost_gold);
         this.updataCDTimeColor(param1.cd_rapid);
         this._second = param1.cd_time;
         var _loc2_:int = this._second - TimeManager.getInstance().getTime() / 1000;
         if(_loc2_ > 0)
         {
            this._paneMC.txt_costTime.text = CountTimer.formatTime(_loc2_,CountTimer.showType_hour_minutes_seconds);
            this.timer.reset();
            this.timer.start();
            this._paneMC.btn_cd.visible = true;
         }
         else
         {
            this.timer.stop();
            this._paneMC.txt_costTime.text = "00:00:00";
            this._paneMC.btn_cd.visible = false;
         }
         var _loc3_:int = int(MainData.getInstance().groupData.roleModle.level);
         var _loc4_:int = int(this.upgradeLvArr[0][0]);
         var _loc5_:int = int(this.upgradeLvArr[this.upgradeLvArr.length - 1][0]);
         var _loc6_:int = int(MainData.getInstance().trainHeroGroup.cd_upgrade);
         var _loc7_:String = "";
         this.isCanUpgradeLvB = true;
         if(_loc3_ < _loc4_)
         {
            this._paneMC.btn_utnLvUp.filters = [FilterLib.enbaleFilter];
            _loc7_ = StringUtil.substitute(Globalization.getString("peakKingFight.16"),_loc4_,int(this.upgradeLvArr[0][2]) / 3600);
            this._paneMC.btn_utnLvUp.setToolTip(_loc7_);
            this.isCanUpgradeLvB = false;
            return;
         }
         if(_loc6_ >= _loc5_)
         {
            this._paneMC.btn_utnLvUp.filters = [FilterLib.enbaleFilter];
            this._paneMC.btn_utnLvUp.setToolTip(Globalization.getString("peakKingFight.35"));
            this.isCanUpgradeLvB = false;
            return;
         }
         var _loc8_:int = 0;
         while(_loc8_ < this.upgradeLvArr.length)
         {
            if(_loc8_ == 0)
            {
               if(_loc6_ < int(this.upgradeLvArr[0][0]))
               {
                  this.nextLvCost = int(this.upgradeLvArr[_loc8_][1]);
                  this.nextLvGrade = int(this.upgradeLvArr[_loc8_][0]);
                  this.nextLvTime = int(this.upgradeLvArr[_loc8_][2]);
                  _loc7_ = StringUtil.substitute(Globalization.getString("peakKingFight.16"),this.nextLvGrade,this.nextLvTime / 3600);
                  this._paneMC.btn_utnLvUp.setToolTip(_loc7_);
                  if(_loc3_ >= int(this.upgradeLvArr[0][0]))
                  {
                     this.isCanUpgradeLvB = true;
                     this._paneMC.btn_utnLvUp.filters = [];
                  }
                  else
                  {
                     this._paneMC.btn_utnLvUp.filters = [FilterLib.enbaleFilter];
                     this.isCanUpgradeLvB = false;
                  }
                  return;
               }
            }
            else if(_loc8_ == this.upgradeLvArr.length - 1)
            {
               if(_loc6_ < int(this.upgradeLvArr[_loc8_][0]))
               {
                  this.nextLvCost = int(this.upgradeLvArr[_loc8_][1]);
                  this.nextLvGrade = int(this.upgradeLvArr[_loc8_][0]);
                  this.nextLvTime = int(this.upgradeLvArr[_loc8_][2]);
                  _loc7_ = StringUtil.substitute(Globalization.getString("peakKingFight.16"),this.nextLvGrade,this.nextLvTime / 3600);
                  this._paneMC.btn_utnLvUp.setToolTip(_loc7_);
                  if(_loc3_ >= int(this.upgradeLvArr[_loc8_][0]))
                  {
                     this.isCanUpgradeLvB = true;
                     this._paneMC.btn_utnLvUp.filters = [];
                  }
                  else
                  {
                     this._paneMC.btn_utnLvUp.filters = [FilterLib.enbaleFilter];
                     this.isCanUpgradeLvB = false;
                  }
                  return;
               }
            }
            else if(_loc6_ >= int(this.upgradeLvArr[_loc8_][0]) && _loc6_ < int(this.upgradeLvArr[_loc8_ + 1][0]))
            {
               this.nextLvCost = int(this.upgradeLvArr[_loc8_ + 1][1]);
               this.nextLvGrade = int(this.upgradeLvArr[_loc8_ + 1][0]);
               this.nextLvTime = int(this.upgradeLvArr[_loc8_ + 1][2]);
               _loc7_ = StringUtil.substitute(Globalization.getString("peakKingFight.16"),this.nextLvGrade,this.nextLvTime / 3600);
               this._paneMC.btn_utnLvUp.setToolTip(_loc7_);
               if(_loc3_ >= int(this.upgradeLvArr[_loc8_ + 1][0]))
               {
                  this.isCanUpgradeLvB = true;
                  this._paneMC.btn_utnLvUp.filters = [];
               }
               else
               {
                  this._paneMC.btn_utnLvUp.filters = [FilterLib.enbaleFilter];
                  this.isCanUpgradeLvB = false;
               }
               return;
            }
            _loc8_++;
         }
      }
      
      public function updataCDTimeColor(param1:Boolean) : void
      {
         if(param1)
         {
            this._paneMC.txt_costTime.textColor = ColorLib.color_FFB932;
         }
         else
         {
            this._paneMC.txt_costTime.textColor = ColorLib.red;
         }
      }
      
      private function timerChange_Handler(param1:TimerEvent) : void
      {
         var _loc2_:int = this._second - TimeManager.getInstance().getTime() / 1000;
         if(_loc2_ <= 0)
         {
            this.timer.stop();
            this.timer.reset();
            this._paneMC.txt_costTime.text = "00:00:00";
            this._paneMC.btn_cd.visible = false;
            dispatchEvent(new Event(UNFREEZE));
         }
         else
         {
            this._paneMC.txt_costTime.text = CountTimer.formatTime(_loc2_,CountTimer.showType_hour_minutes_seconds);
         }
      }
      
      public function get selectHero() : int
      {
         return this._selectHero;
      }
      
      public function set selectHero(param1:int) : void
      {
         if(this._selectHero == param1)
         {
            return;
         }
         this._selectHero = param1;
         var _loc2_:int = this._selectedMCPos % 3;
         this._selectedMCPos > -1 && (this.infoMCLists[_loc2_].filters = []);
      }
      
      public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         var _loc4_:int = 0;
         switch(param1)
         {
            case DragManager.DROP:
               _loc4_ = int(HeroData(param2.sourceSp.getData().hero).hid);
               dispatchEvent(new DataEvent(HeroPanel.TRAINING_HERO,false,false,_loc4_.toString()));
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
   }
}

