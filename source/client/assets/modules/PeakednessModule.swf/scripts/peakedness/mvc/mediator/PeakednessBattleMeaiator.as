package peakedness.mvc.mediator
{
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import game.data.PirateMediator;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.data.skill.HeroSkillInfoADT;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.copy.Monstersquad;
   import gameData.PeakednessGiftInfoADT;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import peakedness.mvc.command.PeakednessMainCommand;
   import peakedness.mvc.proxy.PeakednessFormationProxy;
   import peakedness.mvc.view.PeakednessBattleWindow;
   import peakedness.mvc.view.win.BossInfoMCOfTowerFight;
   import peakedness.mvc.view.win.FormationBattleSlot;
   import util.Globalization;
   
   public class PeakednessBattleMeaiator extends PirateMediator
   {
      
      public static const NAME:String = "peakedness.mvc.mediator.PeakednessBattleMeaiator";
      
      private var _data:Object;
      
      public function PeakednessBattleMeaiator(param1:PeakednessBattleWindow = null)
      {
         super(NAME,param1);
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new PeakednessFormationProxy());
         facade.registerCommand(NoticeConst.CS_PEAKEDNESS_MAIN_DOBATTLE,PeakednessMainCommand);
         facade.registerCommand(NoticeConst.CS_PEAKEDNESS_MAIN_GETCHECKPOINTINFO,PeakednessMainCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(PeakednessFormationProxy.NAME);
         facade.removeCommand(NoticeConst.CS_PEAKEDNESS_MAIN_DOBATTLE);
         facade.removeCommand(NoticeConst.CS_PEAKEDNESS_MAIN_GETCHECKPOINTINFO);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_PEAKEDNESS_MAIN_GETCHECKPOINTINFO];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_PEAKEDNESS_MAIN_GETCHECKPOINTINFO:
               this.initData(_loc2_);
         }
      }
      
      private function showHander(param1:Object) : void
      {
         this._data = param1;
         checkDataAvialable(this.showCallBack);
      }
      
      private function showCallBack() : void
      {
         this.initEvent();
         sendNotification(NoticeConst.CS_PEAKEDNESS_MAIN_GETCHECKPOINTINFO,this._data);
      }
      
      private function initEvent() : void
      {
         var _loc2_:String = null;
         var _loc1_:Dictionary = this.view.formationComp.formationSlots;
         for(_loc2_ in _loc1_)
         {
            _loc1_[_loc2_].addEventListener(MouseEvent.CLICK,this.onClickSlotEvent);
         }
         this.view.btn_startBattle.addEventListener(MouseEvent.CLICK,this.onStartBattleEvent);
      }
      
      protected function onStartBattleEvent(param1:MouseEvent) : void
      {
         if(Boolean(this._data) && Boolean(this._data.isFormation))
         {
            if(this._data.challenge_num > 0)
            {
               sendNotification(NoticeConst.CS_PEAKEDNESS_MAIN_DOBATTLE,{
                  "formation":this.view.formationComp.formationSlots,
                  "type":this.view.level,
                  "difficult":this.view.tabBar.selectedIndex
               });
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("peakedness.4"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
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
      
      protected function onClickSlotEvent(param1:MouseEvent) : void
      {
         var _loc2_:FormationBattleSlot = param1.currentTarget as FormationBattleSlot;
         var _loc3_:int = int(_loc2_.hero.hid);
         if(this.view.formationComp.bossInfoPane)
         {
            PopUpCenter.removePopUp(BossInfoMCOfTowerFight.NAME);
            this.view.formationComp.bossInfoPane = null;
         }
         this.view.formationComp.bossInfoPane = this.view.formationComp.bossInfoPane || new BossInfoMCOfTowerFight();
         var _loc4_:HeroSkillInfoADT = new HeroSkillInfoADT();
         _loc4_.htid = _loc3_;
         _loc4_.killSkill.id = uint(HeroDataUtil.indexHeroKillSkillInfoADT(_loc3_).id);
         _loc4_.nomalSkill.id = uint(HeroDataUtil.indexHeroNormalSkillInfoADT(_loc3_).id);
         var _loc5_:PeakednessGiftInfoADT = new PeakednessGiftInfoADT();
         _loc5_.ini(_loc3_,HeroDataUtil.getHeroLevel(_loc3_),null,null,null,0,false);
         var _loc6_:Array = [];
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
      
      private function initData(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Monstersquad = null;
         var _loc4_:Dictionary = null;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:Object = null;
         var _loc8_:HeroDetailData = null;
         if(param1)
         {
            _loc2_ = int(param1.teamId);
            _loc3_ = CopyManager.getMonstersquad(_loc2_);
            _loc4_ = new Dictionary();
            _loc5_ = [];
            this.view.level = param1.level;
            for each(_loc6_ in _loc3_.monsterID)
            {
               _loc5_.push(_loc6_);
               if(_loc6_)
               {
                  _loc7_ = new Object();
                  _loc7_.hid = _loc7_.htid = _loc6_;
                  _loc7_.level = HeroDataUtil.indexHeroLevel(_loc6_);
                  _loc8_ = new HeroDetailData(_loc7_);
                  _loc8_.curHp = _loc8_.maxHp;
                  _loc4_[_loc6_] = _loc8_;
               }
            }
            this.view.formationComp.updateData(_loc5_,_loc4_);
         }
      }
      
      public function get view() : PeakednessBattleWindow
      {
         return viewComponent as PeakednessBattleWindow;
      }
   }
}

