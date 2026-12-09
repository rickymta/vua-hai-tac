package peakedness.mvc.mediator
{
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.battle.BattleModuleParams;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.data.skill.HeroSkillInfoADT;
   import game.events.PageNavigatorEvent;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.copy.Monstersquad;
   import gameData.PeakednessGiftInfoADT;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import peakedness.mvc.command.PeakednessFormationCommand;
   import peakedness.mvc.command.PeakednessMainCommand;
   import peakedness.mvc.proxy.PeakednessFormationProxy;
   import peakedness.mvc.proxy.PeakednessMainProxy;
   import peakedness.mvc.view.PeakednessFormationWindow;
   import peakedness.mvc.view.win.BossInfoMCOfTowerFight;
   import peakedness.mvc.view.win.FormationBattleSlot;
   import peakedness.mvc.view.win.FormationSlot;
   import util.Globalization;
   import util.openModule;
   
   public class PeakednessFormationMeaiator extends PirateMediator
   {
      
      public static const NAME:String = "peakedness.mvc.mediator.PeakednessFormationMeaiator";
      
      private var _data:Object;
      
      public function PeakednessFormationMeaiator(param1:PeakednessFormationWindow = null)
      {
         super(NAME,param1);
         this.view.showHander = this.showHander;
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new PeakednessFormationProxy());
         facade.registerCommand(NoticeConst.CS_PEAKEDNESS_FORMATION_GETINFO,PeakednessFormationCommand);
         facade.registerCommand(NoticeConst.CS_PEAKEDNESS_FORMATION_SETFORMATION,PeakednessFormationCommand);
         facade.registerCommand(NoticeConst.CS_PEAKEDNESS_MAIN_DOBATTLE,PeakednessMainCommand);
         facade.registerCommand(NoticeConst.CS_PEAKEDNESS_MAIN_GETCHECKPOINTINFO,PeakednessMainCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(PeakednessFormationProxy.NAME);
         facade.removeCommand(NoticeConst.CS_PEAKEDNESS_FORMATION_GETINFO);
         facade.removeCommand(NoticeConst.CS_PEAKEDNESS_FORMATION_SETFORMATION);
         facade.removeCommand(NoticeConst.CS_PEAKEDNESS_MAIN_DOBATTLE);
         facade.removeCommand(NoticeConst.CS_PEAKEDNESS_MAIN_GETCHECKPOINTINFO);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_PEAKEDNESS_FORMATION_GETINFO,NoticeConst.SC_PEAKEDNESS_FORMATION_SETFORMATION,NoticeConst.SC_PEAKEDNESS_FORMATION_REFRESHHERO,NoticeConst.SC_PEAKEDNESS_MAIN_GETCHECKPOINTINFO,NoticeConst.SC_PEAKEDNESS_FORMATION_SAVE,NoticeConst.SC_PEAKEDNESS_MAIN_DOBATTLE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Dictionary = null;
         var _loc5_:BattleModuleParams = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Boolean = false;
         var _loc9_:ModuleParams = null;
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_PEAKEDNESS_FORMATION_GETINFO:
               this.initData(_loc2_);
               this.initMyFormationData(_loc2_);
               break;
            case NoticeConst.SC_PEAKEDNESS_FORMATION_REFRESHHERO:
               this.initFormationData(_loc2_);
               this.initListData();
               break;
            case NoticeConst.SC_PEAKEDNESS_FORMATION_SETFORMATION:
               sendNotification(NoticeConst.CS_PEAKEDNESS_MAIN_GETINFO);
               sendNotification(NoticeConst.CS_PEAKEDNESS_FORMATION_GETINFO);
               break;
            case NoticeConst.SC_PEAKEDNESS_MAIN_GETCHECKPOINTINFO:
               this.initBattleData(_loc2_);
               break;
            case NoticeConst.SC_PEAKEDNESS_FORMATION_SAVE:
               _loc3_ = int(_loc2_.isEnemy);
               if(_loc3_ == 1)
               {
                  this.onSaveFormationHandler(null);
               }
               else if(_loc3_ == -1)
               {
                  this.onSaveBtnHandler(null);
               }
               else
               {
                  _loc4_ = this.view.battleWin.myFormationComp.formationSlots;
                  if(this.hasMainHero(_loc4_))
                  {
                     sendNotification(NoticeConst.CS_PEAKEDNESS_FORMATION_SETFORMATION,{"formation":_loc4_});
                  }
                  else
                  {
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("expeditionWorld.60"),
                        "textFormat":TextFormatLib.format_0x00FF00_14px
                     });
                  }
               }
               break;
            case NoticeConst.SC_PEAKEDNESS_MAIN_DOBATTLE:
               sendNotification(NoticeConst.CS_PEAKEDNESS_MAIN_GETINFO);
               _loc5_ = new BattleModuleParams();
               _loc5_.battleString = _loc2_.fight_ret;
               _loc5_.isChallenged = true;
               _loc6_ = int(XmlManager.mountain_challengeXml.mountain_challenge.@vip_num);
               _loc7_ = int(MainData.getInstance().userData.vip);
               _loc8_ = Boolean(this.view.skipMovieCB.isCheck) && _loc7_ >= _loc6_;
               if(_loc8_)
               {
                  _loc9_ = new ModuleParams(ModuleName.module_battle_result,ModuleParams.act_Open,_loc5_);
                  _loc9_.isCenter = true;
                  _loc9_.isModel = false;
                  sendNotification(NoticeConst.HANDLE_MODULE,_loc9_);
                  sendNotification(NoticeConst.BATTLE_PLAY_END);
               }
               else
               {
                  sendNotification(NoticeConst.ENTER_BATTLE,_loc5_);
               }
               this.view.close();
         }
      }
      
      private function initMyFormationData(param1:Object) : void
      {
         var _loc2_:Dictionary = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:HeroDetailData = null;
         var _loc6_:int = 0;
         this.view.battleWin.myFormationComp.updateDragable(true);
         if(param1)
         {
            _loc2_ = new Dictionary();
            _loc3_ = param1.formation;
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc5_ = null;
               _loc6_ = int(_loc3_[_loc4_]);
               if(_loc6_)
               {
                  _loc5_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc6_);
                  _loc2_[_loc6_] = _loc5_;
                  if(Boolean(this.view.hirePersonSolt.hero) && this.view.hirePersonSolt.hero.hid == _loc6_)
                  {
                     _loc2_[_loc6_] = this.view.hirePersonSolt.hero;
                  }
               }
               _loc4_++;
            }
            this.view.battleWin.myFormationComp.updateData(_loc3_,_loc2_);
         }
      }
      
      protected function onClickSlotEvent(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:HeroSkillInfoADT = null;
         var _loc5_:PeakednessGiftInfoADT = null;
         var _loc6_:Array = null;
         var _loc2_:FormationBattleSlot = param1.currentTarget as FormationBattleSlot;
         if(_loc2_.hero)
         {
            _loc3_ = int(_loc2_.hero.hid);
            if(this.view.formationComp.bossInfoPane)
            {
               PopUpCenter.removePopUp(BossInfoMCOfTowerFight.NAME);
               this.view.formationComp.bossInfoPane = null;
            }
            this.view.formationComp.bossInfoPane = this.view.formationComp.bossInfoPane || new BossInfoMCOfTowerFight();
            _loc4_ = new HeroSkillInfoADT();
            _loc4_.htid = _loc3_;
            _loc4_.killSkill.id = uint(HeroDataUtil.indexHeroKillSkillInfoADT(_loc3_).id);
            _loc4_.nomalSkill.id = uint(HeroDataUtil.indexHeroNormalSkillInfoADT(_loc3_).id);
            _loc5_ = new PeakednessGiftInfoADT();
            _loc5_.ini(_loc3_,HeroDataUtil.getHeroLevel(_loc3_),null,null,null,0,false);
            _loc6_ = [];
            if(_loc4_.nomalSkill.id != 0)
            {
               _loc6_.push(_loc4_.nomalSkill);
            }
            if(_loc4_.killSkill.id != 0)
            {
               _loc6_.push(_loc4_.killSkill);
            }
            this.view.formationComp.bossInfoPane.setData(_loc3_,HeroDataUtil.indexHeroNameBytid(_loc3_),HeroDataUtil.indexHeroLevel(_loc3_),HeroDataUtil.indexHeroDesc(_loc3_),_loc6_,HeroDataUtil.indexHeroDevilApple(_loc3_),_loc5_);
            PopUpCenter.addPopUp(BossInfoMCOfTowerFight.NAME,this.view.formationComp.bossInfoPane,true);
         }
      }
      
      private function initFormationData(param1:Object) : void
      {
         var _loc7_:String = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:HeroDetailData = param1.hero;
         var _loc3_:Dictionary = this.view.formationComp.formationSlots;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:HeroDetailData = param1.currHero;
         for(_loc7_ in _loc3_)
         {
            if(_loc3_[_loc7_].hero != null)
            {
               if(_loc2_)
               {
                  _loc8_ = int(HeroDataUtil.indexHeroModelID(_loc3_[_loc7_].hero.htid));
                  _loc9_ = int(HeroDataUtil.indexHeroModelID(_loc2_.htid));
                  if(_loc8_ == _loc9_)
                  {
                     _loc5_++;
                  }
               }
               _loc4_++;
            }
         }
         if(_loc5_ > 1)
         {
            for(_loc7_ in _loc3_)
            {
               if(_loc3_[_loc7_].hero != null && _loc3_[_loc7_].hero.hid == _loc2_.hid)
               {
                  (_loc3_[_loc7_] as FormationSlot).clearInfo();
                  (_loc3_[_loc7_] as FormationSlot).addItem(_loc6_,true,true,true);
               }
            }
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("peakedness.7"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
         if(_loc4_ > 5)
         {
            for(_loc7_ in _loc3_)
            {
               if(_loc3_[_loc7_].hero != null && _loc3_[_loc7_].hero.hid == _loc2_.hid)
               {
                  (_loc3_[_loc7_] as FormationSlot).clearInfo();
               }
            }
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("peakedness.8"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      private function initData(param1:Object) : void
      {
         this.view.heroListSprite.setData(MainData.getInstance().groupData.list);
         this.view.formationComp.updateDragable(true);
         this.initHireData(param1);
         this.initFormation(param1);
         this.initListData();
      }
      
      private function initHireData(param1:Object) : void
      {
         var _loc2_:Object = null;
         var _loc3_:HeroDetailData = null;
         if(param1.battleinfo["length"] == null)
         {
            _loc2_ = param1.battleinfo;
            _loc2_.curHp = _loc2_.maxHp;
            _loc3_ = new HeroDetailData(_loc2_);
            this.view.hirePersonSolt.setItem(_loc3_,true,true,true);
         }
      }
      
      private function initFormation(param1:Object) : void
      {
         var _loc2_:Dictionary = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:HeroDetailData = null;
         var _loc6_:int = 0;
         if(param1)
         {
            _loc2_ = new Dictionary();
            _loc3_ = param1.formation;
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc5_ = null;
               _loc6_ = int(_loc3_[_loc4_]);
               if(_loc6_)
               {
                  _loc5_ = MainData.getInstance().groupData.getHeroDataByHeroID(_loc6_);
                  _loc2_[_loc6_] = _loc5_;
                  if(Boolean(this.view.hirePersonSolt.hero) && this.view.hirePersonSolt.hero.hid == _loc6_)
                  {
                     _loc2_[_loc6_] = this.view.hirePersonSolt.hero;
                  }
               }
               _loc4_++;
            }
            this.view.formationComp.updateData(_loc3_,_loc2_);
         }
      }
      
      private function initListData() : void
      {
         var _loc3_:String = null;
         var _loc1_:Dictionary = this.view.formationComp.formationSlots;
         var _loc2_:Array = [];
         for(_loc3_ in _loc1_)
         {
            if(_loc1_[_loc3_].hero != null)
            {
               _loc2_.push(_loc1_[_loc3_].hero);
            }
         }
         this.view.heroListSprite.clearIcon(_loc2_);
         for(_loc3_ in _loc1_)
         {
            if(_loc1_[_loc3_].hero != null)
            {
               if(Boolean(this.view.hirePersonSolt.hero) && _loc1_[_loc3_].hero.hid == this.view.hirePersonSolt.hero.hid)
               {
                  this.view.hirePersonSolt.dragable = false;
                  break;
               }
               this.view.hirePersonSolt.dragable = true;
            }
         }
      }
      
      private function showHander(param1:Object) : void
      {
         this._data = param1;
         checkDataAvialable(this.showCallBack);
      }
      
      private function showCallBack() : void
      {
         this.removeEvent();
         this.initEvent();
         if(this._data)
         {
            sendNotification(NoticeConst.CS_PEAKEDNESS_MAIN_GETCHECKPOINTINFO,this._data);
            this.view.tabBar.setTabVisible(0,true);
            this.view.tabBar.selectedIndex = 0;
         }
         else
         {
            this.view.tabBar.setTabVisible(0,false);
            this.view.tabBar.selectedIndex = 1;
         }
         sendNotification(NoticeConst.CS_PEAKEDNESS_FORMATION_GETINFO);
      }
      
      private function removeEvent() : void
      {
         var _loc2_:String = null;
         this.view.hireBtn.removeEventListener(MouseEvent.CLICK,this.onHireHandler);
         var _loc1_:Dictionary = this.view.battleWin.formationComp.formationSlots;
         for(_loc2_ in _loc1_)
         {
            _loc1_[_loc2_].removeEventListener(MouseEvent.CLICK,this.onClickSlotEvent);
         }
         this.view.battleWin.btn_startBattle.removeEventListener(MouseEvent.CLICK,this.onStartBattleEvent);
      }
      
      private function initEvent() : void
      {
         var _loc2_:String = null;
         this.view.hireBtn.addEventListener(MouseEvent.CLICK,this.onHireHandler);
         var _loc1_:Dictionary = this.view.battleWin.formationComp.formationSlots;
         for(_loc2_ in _loc1_)
         {
            _loc1_[_loc2_].addEventListener(MouseEvent.CLICK,this.onClickSlotEvent);
         }
         this.view.battleWin.btn_startBattle.addEventListener(MouseEvent.CLICK,this.onStartBattleEvent);
         this.view.heroListSprite.btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
      }
      
      protected function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.initListData();
      }
      
      protected function onSaveFormationHandler(param1:MouseEvent) : void
      {
         var _loc5_:String = null;
         var _loc6_:HeroDetailData = null;
         var _loc2_:PeakednessMainProxy = facade.retrieveProxy(PeakednessMainProxy.NAME) as PeakednessMainProxy;
         var _loc3_:Array = new Array();
         var _loc4_:Dictionary = this.view.battleWin.formationComp.formationSlots;
         for(_loc5_ in _loc4_)
         {
            _loc6_ = (_loc4_[_loc5_] as FormationBattleSlot).hero;
            _loc3_.push(_loc6_ == null ? 0 : _loc6_.htid);
         }
         _loc2_.monsterIDs[this.view.battleWin.level] = _loc3_;
      }
      
      protected function onStartBattleEvent(param1:MouseEvent) : void
      {
         var challenge_num_bought:int = 0;
         var challengeXml:XMLList = null;
         var goldArr:Array = null;
         var gold:int = 0;
         var str:String = null;
         var event:MouseEvent = param1;
         var proxy:PeakednessMainProxy = facade.retrieveProxy(PeakednessMainProxy.NAME) as PeakednessMainProxy;
         var data:Object = proxy.getData();
         if(Boolean(data) && proxy.isHasFormation())
         {
            if(data.challenge_num_rest > 0)
            {
               sendNotification(NoticeConst.CS_PEAKEDNESS_MAIN_DOBATTLE,{
                  "formation":this.view.battleWin.formationComp.formationSlots,
                  "type":this.view.battleWin.level,
                  "difficult":this.view.battleWin.selectedIndex
               });
            }
            else
            {
               challenge_num_bought = int(data.challenge_num_bought);
               challengeXml = XmlManager.mountain_challengeXml.mountain_challenge;
               goldArr = String(challengeXml[0].@ChallengeNumCost).split(",");
               challenge_num_bought = Math.min(goldArr.length - 1,challenge_num_bought);
               gold = int(goldArr[challenge_num_bought].split("|")[1]);
               str = StringUtil.substitute(Globalization.getString("peakedness.4"),gold);
               PopUpCenter.confirmWin2(str,function():void
               {
                  if(MainData.getInstance().userData.gold_num >= gold)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.CS_PEAKEDNESS_MAIN_BUYCHALLENGETIMES,{"challenge_num_bought":challenge_num_bought});
                  }
                  else
                  {
                     PopUpCenter.confirmWin2(Globalization.getString("peakedness.17"),null,null,Globalization.getString("Globalization.37"),Globalization.getString("Globalization.38"),true);
                  }
               },null,Globalization.getString("Globalization.37"),Globalization.getString("Globalization.38"),true);
            }
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("peakedness.5"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      private function initBattleData(param1:Object) : void
      {
         var itemID:int = 0;
         var monsters:Monstersquad = null;
         var heroDic:Dictionary = null;
         var heros:Array = null;
         var proxy:PeakednessMainProxy = null;
         var i:int = 0;
         var type:int = 0;
         var xml:XMLList = null;
         var str:String = null;
         var obj:Object = null;
         var data:HeroDetailData = null;
         var body:Object = param1;
         if(body)
         {
            itemID = int(body.teamId);
            monsters = CopyManager.getMonstersquad(itemID);
            heroDic = new Dictionary();
            heros = [];
            this.view.battleWin.level = body.level;
            proxy = facade.retrieveProxy(PeakednessMainProxy.NAME) as PeakednessMainProxy;
            for each(i in monsters.monsterID)
            {
               heros.push(i);
               if(i)
               {
                  obj = new Object();
                  obj.hid = obj.htid = i;
                  obj.level = HeroDataUtil.indexHeroLevel(i);
                  data = new HeroDetailData(obj);
                  data.curHp = data.maxHp;
                  heroDic[i] = data;
               }
            }
            if(proxy.monsterIDs[this.view.battleWin.level] != null)
            {
               heros = proxy.monsterIDs[this.view.battleWin.level];
            }
            else
            {
               proxy.monsterIDs[this.view.battleWin.level] = heros;
            }
            type = int(body.winType);
            xml = XmlManager.mountain_battle_conditionXml.children().(@id == type);
            str = xml.attribute("describe");
            this.view.battleWin.tf_condition.text = StringUtil.substitute(Globalization.getString("peakedness.9"),str);
            this.view.battleWin.formationComp.updateData(heros,heroDic);
            this.view.battleWin.setTipData();
         }
      }
      
      protected function onHireHandler(param1:MouseEvent) : void
      {
         openModule(ModuleName.HIRE_HERO_MODULE);
      }
      
      protected function onSaveBtnHandler(param1:MouseEvent) : void
      {
         var _loc2_:Dictionary = this.view.formationComp.formationSlots;
         if(this.hasMainHero(_loc2_))
         {
            sendNotification(NoticeConst.CS_PEAKEDNESS_FORMATION_SETFORMATION,{"formation":_loc2_});
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("peakedness.65"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      private function hasMainHero(param1:Dictionary) : Boolean
      {
         var _loc2_:String = null;
         var _loc3_:int = 0;
         for(_loc2_ in param1)
         {
            if(param1[_loc2_].hero != null)
            {
               _loc3_ = int(param1[_loc2_].hero.htid);
               if(_loc3_ >= 11001 && _loc3_ <= 11006)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function get view() : PeakednessFormationWindow
      {
         return viewComponent as PeakednessFormationWindow;
      }
   }
}

